extends Node3D
class_name CharacterIdle

@export var visual_root_path: NodePath = NodePath("VisualRoot")
@export var bob_amplitude: float = 0.022
@export var breathe_scale_y: float = 0.016
@export var breathe_scale_xz: float = 0.008
@export var cycle_speed: float = 2.0
@export var phase_offset: float = 0.0

var _visual_root: Node3D
var _rig_adapter: CharacterRigAdapter
var _base_pos: Vector3 = Vector3.ZERO
var _time: float = 0.0


func _ready() -> void:
	_visual_root = get_node_or_null(visual_root_path) as Node3D
	_rig_adapter = get_node_or_null("RigAdapter") as CharacterRigAdapter
	if _visual_root != null:
		_base_pos = _visual_root.position


func _process(delta: float) -> void:
	if _rig_adapter != null and _rig_adapter.is_rig_active():
		_rig_adapter.update_locomotion(0.0, delta)
		return
	if _visual_root == null:
		return
	_time += delta
	var wave := sin(_time * cycle_speed + phase_offset)
	var half_wave := 0.5 + 0.5 * wave
	_visual_root.position.y = _base_pos.y + half_wave * bob_amplitude
	_visual_root.scale = Vector3(
		1.0 - wave * breathe_scale_xz,
		1.0 + wave * breathe_scale_y,
		1.0 - wave * breathe_scale_xz
	)
