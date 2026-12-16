extends Node3D

@onready var tank: PlayerController = $Tank
@onready var healer: Node3D = $Healer
@onready var conduit: Node3D = $Conduit
@onready var iso_camera: IsoCamera = $IsoCamera


func _ready() -> void:
	var user_args := OS.get_cmdline_user_args()
	if "--headless-smoke" in user_args:
		_run_headless_smoke()
	elif "--capture-shots" in user_args:
		_run_screenshot_capture()


func _run_headless_smoke() -> void:
	for _i in range(8):
		await get_tree().physics_frame

	# Verify full 360+ orbit, zoom clamping, and camera-relative Tank WASD movement
	iso_camera.orbit_by_deg(480.0, true)
	var yaw_after_orbit := iso_camera.get_orbit_yaw_deg()

	iso_camera.set_zoom_distance(1.0, true)
	var dist_min := iso_camera.get_zoom_distance()
	var pitch_admire := iso_camera.get_current_pitch_deg()

	iso_camera.set_zoom_distance(120.0, true)
	var dist_max := iso_camera.get_zoom_distance()
	var pitch_far := iso_camera.get_current_pitch_deg()

	# Rotate +120 deg and verify Tank forward input moves along camera forward
	iso_camera.set_orbit_yaw_deg(iso_camera.default_yaw_deg + 120.0, true)
	iso_camera.set_zoom_distance(iso_camera.default_distance, true)
	var expected_forward := -iso_camera.global_basis.z
	expected_forward.y = 0.0
	expected_forward = expected_forward.normalized()

	var pos_before := tank.global_position
	tank.set_scripted_move_input(Vector2(0.0, -1.0))
	for _i in range(12):
		await get_tree().physics_frame
	tank.set_scripted_move_input(Vector2.ZERO)
	var move_delta := tank.global_position - pos_before
	move_delta.y = 0.0
	var cam_rel_dot := move_delta.normalized().dot(expected_forward) if move_delta.length_squared() > 0.0001 else -1.0

	if not is_equal_approx(dist_min, iso_camera.min_distance) or not is_equal_approx(dist_max, iso_camera.max_distance):
		push_error("Camera zoom clamping failed: min=%.2f max=%.2f" % [dist_min, dist_max])
		get_tree().quit(1)
		return
	if absf(pitch_far - iso_camera.pitch_deg) > 0.5:
		push_error("Camera overview pitch drifted: far=%.2f expected=%.2f" % [pitch_far, iso_camera.pitch_deg])
		get_tree().quit(1)
		return
	if cam_rel_dot < 0.99:
		push_error("Tank camera-relative movement mismatch: dot=%.4f" % cam_rel_dot)
		get_tree().quit(1)
		return

	if not _verify_character_rig("Tank", tank, false):
		get_tree().quit(1)
		return
	if not _verify_character_rig("Healer", healer, false):
		get_tree().quit(1)
		return
	if not _verify_character_rig("Conduit", conduit, true):
		get_tree().quit(1)
		return

	for combat_action in ["Attack", "Block", "BlockBreak", "Lunge", "Cast"]:
		if not tank.play_combat_action(combat_action):
			push_error("Tank failed to trigger combat action '%s'" % combat_action)
			get_tree().quit(1)
			return

	print(
		"SMOKE_OK tank=%s healer=%s conduit=%s yaw=%.1f zoom=[%.1f,%.1f] pitch_admire=%.1f pitch_far=%.1f cam_rel_dot=%.4f"
		% [
			str(tank.global_position),
			str(healer.global_position),
			str(conduit.global_position),
			yaw_after_orbit,
			dist_min,
			dist_max,
			pitch_admire,
			pitch_far,
			cam_rel_dot,
		]
	)
	get_tree().quit(0)


func _verify_character_rig(label: String, char_node: Node3D, require_veil: bool) -> bool:
	var adapter := char_node.get_node_or_null("RigAdapter") as CharacterRigAdapter
	if adapter == null or not adapter.is_rig_active():
		push_error("%s RigAdapter missing or inactive" % label)
		return false

	var skel := adapter.get_skeleton()
	if skel == null or skel.get_bone_count() <= 0:
		push_error("%s missing Skeleton3D or zero bones" % label)
		return false

	var req_sockets := ["ChestCoreSocket", "RightHandSocket", "LeftHandSocket", "HeadSocket"]
	if require_veil:
		req_sockets.append("VeilSocket")
	for sock_name in req_sockets:
		if adapter.get_socket(sock_name) == null:
			push_error("%s missing BoneAttachment3D socket '%s'" % [label, sock_name])
			return false

	var anims := adapter.get_resolved_animations()
	if not anims.has("idle") or not anims.has("run"):
		push_error("%s missing required locomotion clips (resolved=%s)" % [label, str(anims)])
		return false

	var chest_sock := adapter.get_socket("ChestCoreSocket")
	var core := chest_sock.get_node_or_null("ChestCore") as Node3D
	if core == null:
		push_error("%s ChestCore not reparented under ChestCoreSocket" % label)
		return false

	var core_rel := core.global_position - char_node.global_position
	if core_rel.y < 0.65 or core_rel.y > 1.45:
		push_error("%s ChestCore height out of range: core_rel=%s" % [label, str(core_rel)])
		return false

	print(
		"RIG_OK %s bones=%d idle=%s run=%s core_rel=%s sockets=%s"
		% [
			label,
			skel.get_bone_count(),
			str(anims.get("idle", "")),
			str(anims.get("run", "")),
			str(core_rel),
			str(adapter.get_socket_names()),
		]
	)
	return true


func _run_screenshot_capture() -> void:
	# Ensure screenshots directory exists
	var shots_dir := ProjectSettings.globalize_path("res://screenshots")
	DirAccess.make_dir_recursive_absolute(shots_dir)

	# Warm up Metal Forward+ pipeline and shader compilation
	await get_tree().create_timer(1.2).timeout
	for _i in range(16):
		await get_tree().process_frame

	# Shot A: Whole arena overview from game camera height (isometric 49 deg)
	iso_camera.set_target(tank, true)
	iso_camera.set_pitch_override(-1.0)
	iso_camera.look_at_height = 0.0
	iso_camera.set_orbit_yaw_deg(45.0, true)
	iso_camera.set_zoom_distance(82.0, true)
	await _settle_and_save("res://screenshots/shot_a_arena_overview.png")

	# Shot B: All three characters in one frame, clearly readable
	iso_camera.set_target(tank, true)
	iso_camera.look_at_height = 0.85
	iso_camera.set_pitch_override(42.0)
	iso_camera.set_orbit_yaw_deg(45.0, true)
	iso_camera.set_zoom_distance(9.8, true)
	await _settle_and_save("res://screenshots/shot_b_all_three.png")

	# Shot C1: Tank close-up (admire zoom)
	iso_camera.set_pitch_override(-1.0)
	iso_camera.look_at_height = 0.96
	iso_camera.set_target(tank, true)
	iso_camera.set_orbit_yaw_deg(38.0, true)
	iso_camera.set_zoom_distance(3.65, true)
	await _settle_and_save("res://screenshots/shot_c_tank_closeup.png")

	# Shot C2: Healer close-up (admire zoom)
	iso_camera.look_at_height = 0.94
	iso_camera.set_target(healer, true)
	iso_camera.set_orbit_yaw_deg(50.0, true)
	iso_camera.set_zoom_distance(3.65, true)
	await _settle_and_save("res://screenshots/shot_c_healer_closeup.png")

	# Shot C3: Conduit close-up (admire zoom)
	iso_camera.look_at_height = 0.94
	iso_camera.set_target(conduit, true)
	iso_camera.set_orbit_yaw_deg(40.0, true)
	iso_camera.set_zoom_distance(3.65, true)
	await _settle_and_save("res://screenshots/shot_c_conduit_closeup.png")

	print("CAPTURE_OK saved 5 PNG screenshots to %s" % shots_dir)
	get_tree().quit(0)


func _settle_and_save(res_path: String) -> void:
	for _i in range(10):
		await get_tree().process_frame
	await RenderingServer.frame_post_draw
	_save_viewport_png(res_path)


func _save_viewport_png(res_path: String) -> void:
	var img := get_viewport().get_texture().get_image()
	var abs_path := ProjectSettings.globalize_path(res_path)
	var err := img.save_png(abs_path)
	if err == OK:
		print("SAVED_PNG: %s (%dx%d)" % [abs_path, img.get_width(), img.get_height()])
	else:
		push_error("Failed to save PNG %s (err=%d)" % [abs_path, err])
