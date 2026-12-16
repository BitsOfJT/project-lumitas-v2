extends Camera3D
class_name IsoCamera

@export var target_path: NodePath
@export var default_yaw_deg: float = 45.0
# Isometric ~45-55 deg pitch at gameplay/overview distances, gently easing to admire angle up close
@export var pitch_deg: float = 49.0
@export var admire_pitch_deg: float = 24.0
@export var admire_blend_start: float = 10.5
@export var default_distance: float = 20.0
@export var min_distance: float = 3.6
@export var max_distance: float = 86.0
@export var look_at_height: float = 0.95

@export var follow_smoothness: float = 6.5
@export var orbit_smoothness: float = 10.0
@export var zoom_smoothness: float = 8.5

@export var mouse_orbit_sensitivity: float = 0.0055
@export var key_orbit_speed_deg: float = 115.0
@export var zoom_step_ratio: float = 0.14

var _target: Node3D
var _smoothed_target_pos: Vector3 = Vector3.ZERO
var _current_yaw: float = 0.0
var _target_yaw: float = 0.0
var _current_distance: float = 20.0
var _target_distance: float = 20.0
var _is_orbit_dragging: bool = false
var _pitch_override_deg: float = -1.0


func _ready() -> void:
	if not target_path.is_empty():
		_target = get_node_or_null(target_path) as Node3D
	_target_yaw = deg_to_rad(default_yaw_deg)
	_current_yaw = _target_yaw
	_target_distance = clampf(default_distance, min_distance, max_distance)
	_current_distance = _target_distance
	snap_to_target()


func _notification(what: int) -> void:
	if what == NOTIFICATION_APPLICATION_FOCUS_OUT or what == NOTIFICATION_WM_WINDOW_FOCUS_OUT:
		_is_orbit_dragging = false


func _unhandled_input(event: InputEvent) -> void:
	if event is InputEventMouseButton:
		var mb := event as InputEventMouseButton
		if mb.button_index == MOUSE_BUTTON_RIGHT:
			_is_orbit_dragging = mb.pressed
			get_viewport().set_input_as_handled()
			return

	if InputMap.has_action("camera_zoom_in") and event.is_action_pressed("camera_zoom_in"):
		var factor := 1.0
		if event is InputEventMouseButton and (event as InputEventMouseButton).factor > 0.0:
			factor = (event as InputEventMouseButton).factor
		_adjust_zoom(-factor)
		get_viewport().set_input_as_handled()
		return

	if InputMap.has_action("camera_zoom_out") and event.is_action_pressed("camera_zoom_out"):
		var factor := 1.0
		if event is InputEventMouseButton and (event as InputEventMouseButton).factor > 0.0:
			factor = (event as InputEventMouseButton).factor
		_adjust_zoom(factor)
		get_viewport().set_input_as_handled()
		return

	if event is InputEventMouseButton:
		var mb_wheel := event as InputEventMouseButton
		if mb_wheel.pressed:
			var factor := mb_wheel.factor if mb_wheel.factor > 0.0 else 1.0
			if mb_wheel.button_index == MOUSE_BUTTON_WHEEL_UP:
				_adjust_zoom(-factor)
				get_viewport().set_input_as_handled()
				return
			elif mb_wheel.button_index == MOUSE_BUTTON_WHEEL_DOWN:
				_adjust_zoom(factor)
				get_viewport().set_input_as_handled()
				return

	if event is InputEventMouseMotion and _is_orbit_dragging:
		var mm := event as InputEventMouseMotion
		_target_yaw -= mm.relative.x * mouse_orbit_sensitivity
		get_viewport().set_input_as_handled()


func _adjust_zoom(direction_steps: float) -> void:
	var step := maxf(0.8, _target_distance * zoom_step_ratio) * direction_steps
	_target_distance = clampf(_target_distance + step, min_distance, max_distance)


func _effective_pitch_deg(distance: float) -> float:
	if _pitch_override_deg > 0.0:
		return _pitch_override_deg
	if distance >= admire_blend_start or admire_blend_start <= min_distance:
		return pitch_deg
	var t := clampf((distance - min_distance) / (admire_blend_start - min_distance), 0.0, 1.0)
	t = t * t * (3.0 - 2.0 * t)
	return lerpf(admire_pitch_deg, pitch_deg, t)


func _compute_offset(yaw: float, distance: float) -> Vector3:
	var pitch_rad := deg_to_rad(_effective_pitch_deg(distance))
	var cos_pitch := cos(pitch_rad)
	var horiz := distance * cos_pitch
	var vert := distance * sin(pitch_rad)
	return Vector3(sin(yaw) * horiz, vert, cos(yaw) * horiz)


func _apply_camera_transform() -> void:
	var focus := _smoothed_target_pos + Vector3(0.0, look_at_height, 0.0)
	global_position = focus + _compute_offset(_current_yaw, _current_distance)
	look_at(focus, Vector3.UP)


func set_target(node: Node3D, immediate: bool = false) -> void:
	_target = node
	if immediate and _target != null:
		_smoothed_target_pos = _target.global_position
		_apply_camera_transform()


func set_pitch_override(override_deg: float) -> void:
	_pitch_override_deg = override_deg
	if _target != null:
		_apply_camera_transform()


func snap_to_target() -> void:
	if _target == null:
		return
	_smoothed_target_pos = _target.global_position
	_current_yaw = _target_yaw
	_current_distance = _target_distance
	_apply_camera_transform()


func set_orbit_yaw_deg(yaw_deg: float, immediate: bool = false) -> void:
	_target_yaw = deg_to_rad(yaw_deg)
	if immediate:
		_current_yaw = _target_yaw
		if _target != null:
			_apply_camera_transform()


func orbit_by_deg(delta_deg: float, immediate: bool = false) -> void:
	_target_yaw += deg_to_rad(delta_deg)
	if immediate:
		_current_yaw = _target_yaw
		if _target != null:
			_apply_camera_transform()


func set_zoom_distance(distance: float, immediate: bool = false) -> void:
	_target_distance = clampf(distance, min_distance, max_distance)
	if immediate:
		_current_distance = _target_distance
		if _target != null:
			_apply_camera_transform()


func get_orbit_yaw_deg() -> float:
	return rad_to_deg(_current_yaw)


func get_zoom_distance() -> float:
	return _current_distance


func get_current_pitch_deg() -> float:
	var focus := _smoothed_target_pos + Vector3(0.0, look_at_height, 0.0)
	var rel := global_position - focus
	var horiz := Vector2(rel.x, rel.z).length()
	return rad_to_deg(atan2(rel.y, horiz))


func _process(delta: float) -> void:
	if _target == null:
		return

	var orbit_axis := 0.0
	if InputMap.has_action("camera_orbit_left") and InputMap.has_action("camera_orbit_right"):
		orbit_axis = Input.get_axis("camera_orbit_right", "camera_orbit_left")
	if absf(orbit_axis) > 0.001:
		_target_yaw += orbit_axis * deg_to_rad(key_orbit_speed_deg) * delta

	var follow_w := 1.0 - exp(-follow_smoothness * delta)
	_smoothed_target_pos = _smoothed_target_pos.lerp(_target.global_position, follow_w)

	var orbit_w := 1.0 - exp(-orbit_smoothness * delta)
	_current_yaw = lerpf(_current_yaw, _target_yaw, orbit_w)

	var zoom_w := 1.0 - exp(-zoom_smoothness * delta)
	_current_distance = lerpf(_current_distance, _target_distance, zoom_w)

	_apply_camera_transform()
