extends Node
class_name CharacterRigAdapter

const CEL_SHADER := preload("res://shaders/cel_toon.gdshader")
const OUTLINE_SHADER := preload("res://shaders/ink_outline.gdshader")

@export_group("Rig & Animation")
@export var rigged_model_scene: PackedScene
@export var shared_animation_library: AnimationLibrary
@export var visual_root_path: NodePath = NodePath("../VisualRoot")
@export var hide_greybox_on_rig_load: bool = true
@export var hidden_mesh_names: PackedStringArray = PackedStringArray()
@export var auto_normalize_height: bool = true
@export var target_height: float = 1.82
@export var model_yaw_offset_deg: float = 180.0
@export var locomotion_blend_speed: float = 10.0

@export_group("Split Hybrid Cel Materials")
@export var apply_cel_shader: bool = true
@export var albedo_texture_override: Texture2D
@export var cel_shadow_tint: Color = Color(0.54, 0.44, 0.36, 1.0)
@export var cel_highlight_tint: Color = Color(1.16, 1.10, 1.00, 1.0)
@export var cel_outline_color: Color = Color(0.12, 0.09, 0.07, 1.0)
@export var cel_outline_width: float = 0.012
@export var role_accent_color: Color = Color(0.247, 0.663, 0.961, 1.0)

@export_group("Bone Attachments")
@export var chest_core_path: NodePath = NodePath("../VisualRoot/ChestCore")
@export var chest_core_offset: Vector3 = Vector3(0.0, 0.02, 0.14)
@export var veil_node_path: NodePath
@export var veil_offset: Vector3 = Vector3(0.22, -0.18, -0.06)
@export var veil_rotation_deg: Vector3 = Vector3(4.0, -20.0, -8.0)

var _rig_active: bool = false
var _visual_root: Node3D = null
var _rig_instance: Node3D = null
var _skeleton: Skeleton3D = null
var _anim_player: AnimationPlayer = null
var _anim_tree: AnimationTree = null
var _state_playback: AnimationNodeStateMachinePlayback = null
var _sockets: Dictionary = {}
var _action_states: Dictionary = {}
var _resolved_animations: Dictionary = {}
var _current_blend: float = 0.0
var _has_blend_space: bool = false
var _chest_core: Node3D = null
var _veil_node: Node3D = null


func _ready() -> void:
	if rigged_model_scene == null:
		_rig_active = false
		return

	_visual_root = get_node_or_null(visual_root_path) as Node3D
	if _visual_root == null:
		push_warning("CharacterRigAdapter: VisualRoot not found at %s" % str(visual_root_path))
		return

	if not chest_core_path.is_empty():
		_chest_core = get_node_or_null(chest_core_path) as Node3D
	if not veil_node_path.is_empty():
		_veil_node = get_node_or_null(veil_node_path) as Node3D

	if hide_greybox_on_rig_load:
		_hide_greybox_children()

	var inst := rigged_model_scene.instantiate()
	if not (inst is Node3D):
		push_warning("CharacterRigAdapter: rigged_model_scene root must inherit Node3D")
		if inst != null:
			inst.queue_free()
		return

	_rig_instance = inst as Node3D
	_rig_instance.name = "RiggedModel"
	_visual_root.add_child(_rig_instance)
	_rig_instance.rotation_degrees.y = model_yaw_offset_deg

	_hide_named_meshes(_rig_instance)

	if auto_normalize_height:
		_normalize_rig_height()

	if apply_cel_shader:
		var mat_cache: Dictionary = {}
		_apply_cel_to_subtree(_rig_instance, mat_cache)

	_skeleton = _find_first_skeleton(_rig_instance)
	if _skeleton != null:
		_create_socket("ChestCoreSocket", PackedStringArray(["UpperChest", "Chest", "chest", "Spine2", "mixamorig:Spine2", "Spine1", "Spine"]))
		_create_socket("RightHandSocket", PackedStringArray(["RightHand", "mixamorig:RightHand", "handslot.r", "hand.r", "hand_r", "Hand_R", "R_Hand"]))
		_create_socket("LeftHandSocket", PackedStringArray(["LeftHand", "mixamorig:LeftHand", "handslot.l", "hand.l", "hand_l", "Hand_L", "L_Hand"]))
		_create_socket("HeadSocket", PackedStringArray(["Head", "mixamorig:Head", "head"]))
		_create_socket("VeilSocket", PackedStringArray(["UpperChest", "Neck", "RightShoulder", "chest", "Chest", "Spine2"]))

	call_deferred("_finalize_attachments")
	_setup_animations()
	_rig_active = true


func is_rig_active() -> bool:
	return _rig_active


func update_locomotion(speed_ratio: float, delta: float) -> void:
	if not _rig_active or _anim_tree == null or not _has_blend_space:
		return
	var target_blend := clampf(speed_ratio, 0.0, 1.0)
	_current_blend = lerpf(_current_blend, target_blend, 1.0 - exp(-locomotion_blend_speed * delta))
	_anim_tree.set("parameters/Locomotion/blend_position", _current_blend)


func trigger_action(action_name: String) -> bool:
	if not _rig_active or _state_playback == null:
		return false
	var key := action_name.strip_edges().to_lower()
	if not _action_states.has(key):
		return false
	var state_sn: StringName = _action_states[key]
	_state_playback.travel(state_sn)
	return true


func get_socket(socket_name: String) -> BoneAttachment3D:
	if _sockets.has(socket_name):
		return _sockets[socket_name] as BoneAttachment3D
	return null


func get_skeleton() -> Skeleton3D:
	return _skeleton


func get_resolved_animations() -> Dictionary:
	return _resolved_animations.duplicate()


func get_socket_names() -> PackedStringArray:
	var names := PackedStringArray()
	for k in _sockets.keys():
		names.append(str(k))
	return names


func _hide_greybox_children() -> void:
	if _visual_root == null:
		return
	for child in _visual_root.get_children():
		if child == _chest_core or child == _veil_node:
			continue
		if child.name == "RiggedModel":
			continue
		if child is Node3D:
			(child as Node3D).visible = false


func _hide_named_meshes(node: Node) -> void:
	if hidden_mesh_names.is_empty():
		return
	if node is Node3D and node.name in hidden_mesh_names:
		(node as Node3D).visible = false
	for child in node.get_children():
		_hide_named_meshes(child)


func _normalize_rig_height() -> void:
	if _rig_instance == null:
		return
	var meshes: Array[MeshInstance3D] = []
	_collect_meshes(_rig_instance, meshes)
	if meshes.is_empty():
		return

	var has_bounds := false
	var combined := AABB()

	for mi in meshes:
		if mi.mesh == null:
			continue
		var rel_xform := Transform3D.IDENTITY
		var visible_in_rig := true
		var cur: Node = mi
		while cur != null and cur != _rig_instance:
			if cur is Node3D:
				var n3 := cur as Node3D
				if not n3.visible:
					visible_in_rig = false
					break
				rel_xform = n3.transform * rel_xform
			cur = cur.get_parent()
		if not visible_in_rig:
			continue

		var aabb := mi.mesh.get_aabb()
		if aabb.size.length_squared() <= 0.00001:
			continue

		var p := aabb.position
		var sz := aabb.size
		var corners: Array[Vector3] = [
			p,
			p + Vector3(sz.x, 0.0, 0.0),
			p + Vector3(0.0, sz.y, 0.0),
			p + Vector3(0.0, 0.0, sz.z),
			p + Vector3(sz.x, sz.y, 0.0),
			p + Vector3(sz.x, 0.0, sz.z),
			p + Vector3(0.0, sz.y, sz.z),
			p + sz,
		]
		for corner in corners:
			var pt := rel_xform * corner
			if not has_bounds:
				combined = AABB(pt, Vector3.ZERO)
				has_bounds = true
			else:
				combined = combined.expand(pt)

	if not has_bounds:
		return

	var root_y_scale := maxf(absf(_rig_instance.scale.y), 0.0001)
	var height := combined.size.y * root_y_scale
	var min_y := combined.position.y * root_y_scale
	if height > 0.05 and height < 500.0:
		var scale_factor := target_height / height
		_rig_instance.scale *= scale_factor
		_rig_instance.position.y -= min_y * scale_factor


func _collect_meshes(node: Node, out: Array[MeshInstance3D]) -> void:
	if node is MeshInstance3D:
		out.append(node as MeshInstance3D)
	for child in node.get_children():
		_collect_meshes(child, out)


func _apply_cel_to_subtree(node: Node, cache: Dictionary) -> void:
	if node is MeshInstance3D:
		var mi := node as MeshInstance3D
		if mi.material_override is BaseMaterial3D:
			mi.material_override = _convert_to_cel_material(mi.material_override as BaseMaterial3D, cache)
		if mi.mesh != null:
			for surf_idx in range(mi.mesh.get_surface_count()):
				var active_mat := mi.get_active_material(surf_idx)
				if active_mat is BaseMaterial3D:
					mi.set_surface_override_material(surf_idx, _convert_to_cel_material(active_mat as BaseMaterial3D, cache))

	for child in node.get_children():
		_apply_cel_to_subtree(child, cache)


func _convert_to_cel_material(src: BaseMaterial3D, cache: Dictionary) -> ShaderMaterial:
	if cache.has(src):
		return cache[src] as ShaderMaterial

	var outline := ShaderMaterial.new()
	outline.shader = OUTLINE_SHADER
	outline.set_shader_parameter("outline_color", cel_outline_color)
	outline.set_shader_parameter("outline_width", cel_outline_width)

	var mat := ShaderMaterial.new()
	mat.shader = CEL_SHADER
	mat.next_pass = outline
	mat.set_shader_parameter("base_color", src.albedo_color)
	mat.set_shader_parameter("shadow_tint", cel_shadow_tint)
	mat.set_shader_parameter("highlight_tint", cel_highlight_tint)
	mat.set_shader_parameter("rim_color", Color(0.98, 0.86, 0.52, 1.0).lerp(role_accent_color, 0.15))
	mat.set_shader_parameter("rim_strength", 0.24)
	mat.set_shader_parameter("specular_strength", 0.20)

	var tex: Texture2D = albedo_texture_override if albedo_texture_override != null else src.albedo_texture
	if tex != null:
		mat.set_shader_parameter("use_albedo_texture", true)
		mat.set_shader_parameter("albedo_texture", tex)
	else:
		mat.set_shader_parameter("use_albedo_texture", false)
		mat.set_shader_parameter("shadow_color", src.albedo_color.darkened(0.45))
		mat.set_shader_parameter("highlight_color", src.albedo_color.lightened(0.32))

	if src.normal_enabled and src.normal_texture != null:
		mat.set_shader_parameter("use_normal_map", true)
		mat.set_shader_parameter("normal_texture", src.normal_texture)
		mat.set_shader_parameter("normal_depth", src.normal_scale)

	if src.emission_enabled:
		mat.set_shader_parameter("emission_color", src.emission)
		mat.set_shader_parameter("emission_strength", src.emission_energy_multiplier)
		if src.emission_texture != null:
			mat.set_shader_parameter("use_emission_texture", true)
			mat.set_shader_parameter("emission_texture", src.emission_texture)

	cache[src] = mat
	return mat


func _find_first_skeleton(node: Node) -> Skeleton3D:
	if node is Skeleton3D:
		return node as Skeleton3D
	for child in node.get_children():
		var found := _find_first_skeleton(child)
		if found != null:
			return found
	return null


func _find_first_anim_player(node: Node) -> AnimationPlayer:
	if node is AnimationPlayer:
		return node as AnimationPlayer
	for child in node.get_children():
		var found := _find_first_anim_player(child)
		if found != null:
			return found
	return null


func _create_socket(socket_name: String, candidates: PackedStringArray) -> BoneAttachment3D:
	if _skeleton == null:
		return null
	var matched_bone := _find_bone_name(_skeleton, candidates)
	if matched_bone.is_empty():
		return null
	var att := BoneAttachment3D.new()
	att.name = socket_name
	att.bone_name = matched_bone
	_skeleton.add_child(att)
	_sockets[socket_name] = att
	return att


func _find_bone_name(skel: Skeleton3D, candidates: PackedStringArray) -> String:
	var bone_count := skel.get_bone_count()
	for cand in candidates:
		if skel.find_bone(cand) != -1:
			return cand

	for cand in candidates:
		var cand_low := cand.to_lower()
		for idx in range(bone_count):
			var bname := skel.get_bone_name(idx)
			if bname.to_lower() == cand_low:
				return bname

	for cand in candidates:
		var cand_low := cand.to_lower()
		for idx in range(bone_count):
			var bname := skel.get_bone_name(idx)
			if bname.to_lower().contains(cand_low):
				return bname

	return ""


func _finalize_attachments() -> void:
	if _chest_core != null:
		var chest_socket := get_socket("ChestCoreSocket")
		if chest_socket != null:
			_reparent_to_socket(_chest_core, chest_socket, chest_core_offset, Vector3.ZERO)
			if _chest_core is OctahedronCore:
				var core := _chest_core as OctahedronCore
				core.bob_enabled = false
				core.set_base_position(core.position)
			elif _chest_core.has_method("set_base_position"):
				_chest_core.call("set_base_position", _chest_core.position)

	if _veil_node != null:
		var veil_socket := get_socket("VeilSocket")
		if veil_socket != null:
			_reparent_to_socket(_veil_node, veil_socket, veil_offset, veil_rotation_deg)


func _reparent_to_socket(node: Node3D, socket: BoneAttachment3D, local_offset: Vector3, local_rot_deg: Vector3) -> void:
	if node == null or socket == null:
		return
	var orig_scale := node.scale
	var old_parent := node.get_parent()
	if old_parent != null:
		old_parent.remove_child(node)
	socket.add_child(node)

	var sock_basis := socket.global_transform.basis
	var sx := maxf(sock_basis.x.length(), 0.001)
	var sy := maxf(sock_basis.y.length(), 0.001)
	var sz := maxf(sock_basis.z.length(), 0.001)
	var inv_scale := Vector3(1.0 / sx, 1.0 / sy, 1.0 / sz)

	node.scale = orig_scale * inv_scale
	node.position = local_offset * inv_scale
	node.rotation_degrees = local_rot_deg


func _setup_animations() -> void:
	if _rig_instance == null:
		return

	_resolved_animations.clear()
	_action_states.clear()

	_anim_player = _find_first_anim_player(_rig_instance)
	if _anim_player == null:
		_anim_player = AnimationPlayer.new()
		_anim_player.name = "AnimationPlayer"
		_rig_instance.add_child(_anim_player)

	if shared_animation_library != null and not _anim_player.has_animation_library(&"shared"):
		_anim_player.add_animation_library(&"shared", shared_animation_library)

	var anim_list := _anim_player.get_animation_list()
	var idle_anim := _find_matching_animation(anim_list, PackedStringArray(["idle", "idle_b", "unarmed_idle", "breathing", "stand"]))
	var walk_anim := _find_matching_animation(anim_list, PackedStringArray(["walking_a", "walking_b", "walk"]), PackedStringArray(["backwards", "strafe"]))
	var run_anim := _find_matching_animation(anim_list, PackedStringArray(["running_a", "running_b", "run", "jog", "sprint"]), PackedStringArray(["backwards", "strafe"]))

	if idle_anim.is_empty():
		idle_anim = _first_usable_animation(anim_list)

	if idle_anim.is_empty():
		return

	_resolved_animations["idle"] = idle_anim
	if not walk_anim.is_empty():
		_resolved_animations["walk"] = walk_anim
	if not run_anim.is_empty():
		_resolved_animations["run"] = run_anim

	_set_loop_linear(idle_anim)
	_set_loop_linear(walk_anim)
	_set_loop_linear(run_anim)

	var sm := AnimationNodeStateMachine.new()
	var loco_bs := AnimationNodeBlendSpace1D.new()
	loco_bs.blend_mode = AnimationNodeBlendSpace1D.BLEND_MODE_INTERPOLATED
	loco_bs.min_space = 0.0
	loco_bs.max_space = 1.0

	var idle_node := AnimationNodeAnimation.new()
	idle_node.animation = StringName(idle_anim)
	loco_bs.add_blend_point(idle_node, 0.0)

	var has_walk := not walk_anim.is_empty() and walk_anim != idle_anim
	var has_run := not run_anim.is_empty() and run_anim != idle_anim

	if has_walk and has_run and walk_anim != run_anim:
		var walk_node := AnimationNodeAnimation.new()
		walk_node.animation = StringName(walk_anim)
		loco_bs.add_blend_point(walk_node, 0.45)

		var run_node := AnimationNodeAnimation.new()
		run_node.animation = StringName(run_anim)
		loco_bs.add_blend_point(run_node, 1.0)
	elif has_run:
		var run_node := AnimationNodeAnimation.new()
		run_node.animation = StringName(run_anim)
		loco_bs.add_blend_point(run_node, 1.0)
	elif has_walk:
		var walk_node := AnimationNodeAnimation.new()
		walk_node.animation = StringName(walk_anim)
		loco_bs.add_blend_point(walk_node, 1.0)

	_has_blend_space = true
	sm.add_node(&"Locomotion", loco_bs, Vector2(260.0, 120.0))

	var start_tr := AnimationNodeStateMachineTransition.new()
	start_tr.advance_mode = AnimationNodeStateMachineTransition.ADVANCE_MODE_AUTO
	sm.add_transition(&"Start", &"Locomotion", start_tr)

	var action_defs := {
		"Attack": PackedStringArray(["1h_melee_attack_slice_diagonal", "1h_melee_attack_chop", "slash", "attack", "combo", "swing"]),
		"Block": PackedStringArray(["blocking", "block", "block_hold", "guard", "shield"]),
		"BlockBreak": PackedStringArray(["2h_melee_attack_chop", "1h_melee_attack_chop", "heavy", "overhead", "break", "slam"]),
		"Lunge": PackedStringArray(["1h_melee_attack_stab", "dodge_forward", "lunge", "dash", "thrust"]),
		"HitReact": PackedStringArray(["hit_a", "hit_b", "hit", "hurt", "impact", "stagger"]),
		"Cast": PackedStringArray(["spellcast_long", "spellcast_raise", "spellcast_shoot", "cast", "spell", "channel"]),
	}

	var action_idx := 0
	for state_name: String in action_defs.keys():
		var keywords: PackedStringArray = action_defs[state_name]
		var clip_name := _find_matching_animation(anim_list, keywords)
		if clip_name.is_empty():
			continue

		var act_node := AnimationNodeAnimation.new()
		act_node.animation = StringName(clip_name)
		var state_sn := StringName(state_name)
		sm.add_node(state_sn, act_node, Vector2(520.0, 40.0 + float(action_idx) * 70.0))
		action_idx += 1

		var enter_tr := AnimationNodeStateMachineTransition.new()
		enter_tr.advance_mode = AnimationNodeStateMachineTransition.ADVANCE_MODE_ENABLED
		enter_tr.xfade_time = 0.08
		sm.add_transition(&"Locomotion", state_sn, enter_tr)

		var exit_tr := AnimationNodeStateMachineTransition.new()
		exit_tr.advance_mode = AnimationNodeStateMachineTransition.ADVANCE_MODE_AUTO
		exit_tr.switch_mode = AnimationNodeStateMachineTransition.SWITCH_MODE_AT_END
		exit_tr.break_loop_at_end = true
		exit_tr.xfade_time = 0.12
		sm.add_transition(state_sn, &"Locomotion", exit_tr)

		_action_states[state_name.to_lower()] = state_sn
		_resolved_animations[state_name] = clip_name

	_anim_tree = AnimationTree.new()
	_anim_tree.name = "CharacterAnimationTree"
	_anim_tree.tree_root = sm
	_rig_instance.add_child(_anim_tree)
	_anim_tree.anim_player = _anim_tree.get_path_to(_anim_player)
	_anim_tree.active = true
	_state_playback = _anim_tree.get("parameters/playback") as AnimationNodeStateMachinePlayback


func _find_matching_animation(anim_list: PackedStringArray, keywords: PackedStringArray, exclude_substrings: PackedStringArray = PackedStringArray()) -> String:
	var usable: Array[String] = []
	for anim_name in anim_list:
		var low := anim_name.to_lower()
		if low == "reset" or low.ends_with("/reset"):
			continue
		var base_name := anim_name.get_file() if anim_name.contains("/") else anim_name
		var base_low := base_name.to_lower()
		var excluded := false
		for ex in exclude_substrings:
			if base_low.contains(ex.to_lower()):
				excluded = true
				break
		if not excluded:
			usable.append(anim_name)

	for kw in keywords:
		var kw_low := kw.to_lower()
		for anim_name in usable:
			var base_name := anim_name.get_file() if anim_name.contains("/") else anim_name
			if base_name.to_lower() == kw_low:
				return anim_name

	for kw in keywords:
		var kw_low := kw.to_lower()
		for anim_name in usable:
			var base_name := anim_name.get_file() if anim_name.contains("/") else anim_name
			if base_name.to_lower().contains(kw_low):
				return anim_name

	return ""


func _first_usable_animation(anim_list: PackedStringArray) -> String:
	for anim_name in anim_list:
		var low := anim_name.to_lower()
		if low == "reset" or low.ends_with("/reset"):
			continue
		return anim_name
	return ""


func _set_loop_linear(anim_name: String) -> void:
	if anim_name.is_empty() or _anim_player == null:
		return
	var anim := _anim_player.get_animation(StringName(anim_name))
	if anim != null:
		anim.loop_mode = Animation.LOOP_LINEAR
