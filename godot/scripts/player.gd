extends CharacterBody3D
class_name PlayerController

@export var move_speed: float = 7.4
@export var turn_speed: float = 14.0
@export var arena_limit: float = 28.6
@export var camera_path: NodePath

@export var idle_bob_amplitude: float = 0.020
@export var idle_breathe_scale_y: float = 0.015
@export var idle_breathe_scale_xz: float = 0.008
@export var idle_cycle_speed: float = 1.9

var _visual_root: Node3D
var _camera: Camera3D
var _rig_adapter: CharacterRigAdapter
var _time: float = 0.0
var _facing_dir: Vector3 = Vector3(0.7071, 0.0, 0.7071)
var _scripted_input: Vector2 = Vector2.ZERO


func _ready() -> void:
	if not camera_path.is_empty():
		_camera = get_node_or_null(camera_path) as Camera3D
	_visual_root = get_node_or_null("VisualRoot") as Node3D
	_rig_adapter = get_node_or_null("RigAdapter") as CharacterRigAdapter
	# Face the default isometric camera (+X, +Z) on load
	face_direction(Vector3(0.7071, 0.0, 0.7071))


func set_scripted_move_input(input_vec: Vector2) -> void:
	_scripted_input = input_vec


func play_combat_action(action_name: String) -> bool:
	if _rig_adapter != null and _rig_adapter.is_rig_active():
		return _rig_adapter.trigger_action(action_name)
	return false


func _unhandled_input(event: InputEvent) -> void:
	if event is InputEventKey:
		var key_ev := event as InputEventKey
		if key_ev.pressed and not key_ev.echo:
			match key_ev.keycode:
				KEY_1:
					play_combat_action("Attack")
				KEY_2:
					play_combat_action("Block")
				KEY_3:
					play_combat_action("BlockBreak")
				KEY_4:
					play_combat_action("Lunge")
				KEY_5:
					play_combat_action("Cast")


func face_direction(dir: Vector3) -> void:
	var flat := Vector3(dir.x, 0.0, dir.z)
	if flat.length_squared() < 0.0001:
		return
	_facing_dir = flat.normalized()
	if _visual_root != null:
		_visual_root.rotation.y = atan2(-_facing_dir.x, -_facing_dir.z)


func _process(delta: float) -> void:
	_time += delta
	if _rig_adapter != null and _rig_adapter.is_rig_active():
		if _visual_root != null:
			_visual_root.position = Vector3.ZERO
			_visual_root.scale = Vector3.ONE
		var speed_ratio := clampf(Vector2(velocity.x, velocity.z).length() / maxf(move_speed, 0.01), 0.0, 1.0)
		_rig_adapter.update_locomotion(speed_ratio, delta)
		return
	if _visual_root != null:
		var moving := Vector2(velocity.x, velocity.z).length() > 0.25
		if moving:
			var stride := absf(sin(_time * 9.5))
			_visual_root.position.y = stride * 0.055
			_visual_root.scale = Vector3.ONE
		else:
			var wave := sin(_time * idle_cycle_speed)
			var half_wave := 0.5 + 0.5 * wave
			_visual_root.position.y = half_wave * idle_bob_amplitude
			_visual_root.scale = Vector3(
				1.0 - wave * idle_breathe_scale_xz,
				1.0 + wave * idle_breathe_scale_y,
				1.0 - wave * idle_breathe_scale_xz
			)


func _physics_process(delta: float) -> void:
	var raw_input := Input.get_vector("move_left", "move_right", "move_forward", "move_back")
	if _scripted_input.length_squared() > 0.001:
		raw_input = _scripted_input.limit_length(1.0)

	var move_dir := Vector3.ZERO
	if raw_input.length_squared() > 0.001:
		var cam := _camera if _camera != null else get_viewport().get_camera_3d()
		if cam != null:
			var cam_right := cam.global_basis.x
			cam_right.y = 0.0
			cam_right = cam_right.normalized()

			var cam_forward := -cam.global_basis.z
			cam_forward.y = 0.0
			cam_forward = cam_forward.normalized()

			# Note: get_vector y is -1 for forward (W), +1 for back (S)
			move_dir = (cam_right * raw_input.x - cam_forward * raw_input.y).normalized()
		else:
			move_dir = Vector3(raw_input.x, 0.0, raw_input.y).normalized()

	velocity.x = move_dir.x * move_speed
	velocity.z = move_dir.z * move_speed
	velocity.y = 0.0
	move_and_slide()

	# Keep grounded & strictly inside the circular arena wall
	global_position.y = 0.0
	var radial := Vector2(global_position.x, global_position.z)
	if radial.length() > arena_limit:
		radial = radial.normalized() * arena_limit
		global_position.x = radial.x
		global_position.z = radial.y

	if move_dir.length_squared() > 0.001:
		_facing_dir = move_dir
		var target_yaw := atan2(-move_dir.x, -move_dir.z)
		if _visual_root != null:
			_visual_root.rotation.y = lerp_angle(_visual_root.rotation.y, target_yaw, 1.0 - exp(-turn_speed * delta))
