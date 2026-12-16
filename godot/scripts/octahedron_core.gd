@tool
extends MeshInstance3D
class_name OctahedronCore

const CEL_SHADER := preload("res://shaders/cel_toon.gdshader")
const OUTLINE_SHADER := preload("res://shaders/ink_outline.gdshader")

@export var core_color: Color = Color(0.247, 0.663, 0.961, 1.0):
	set(value):
		core_color = value
		_rebuild_core()

@export var emission_strength: float = 1.35:
	set(value):
		emission_strength = value
		_rebuild_core()

@export var radius: float = 0.12:
	set(value):
		radius = value
		_rebuild_core()

@export var half_height: float = 0.175:
	set(value):
		half_height = value
		_rebuild_core()

@export var spin_speed: float = 1.25
@export var bob_amplitude: float = 0.018
@export var bob_speed: float = 2.6
@export var phase_offset: float = 0.0
@export var bob_enabled: bool = true

var _base_y: float = 0.0
var _time: float = 0.0


func _ready() -> void:
	_base_y = position.y
	_rebuild_core()


func set_base_position(pos: Vector3) -> void:
	position = pos
	_base_y = pos.y


func _process(delta: float) -> void:
	if Engine.is_editor_hint():
		return
	_time += delta
	rotation.y = phase_offset + _time * spin_speed
	if bob_enabled:
		position.y = _base_y + sin(_time * bob_speed + phase_offset) * bob_amplitude


func _rebuild_core() -> void:
	mesh = _create_octahedron_mesh(radius, half_height)

	var mat := ShaderMaterial.new()
	mat.shader = CEL_SHADER
	mat.set_shader_parameter("base_color", core_color)
	mat.set_shader_parameter("shadow_color", core_color.darkened(0.45))
	mat.set_shader_parameter("highlight_color", core_color.lightened(0.32))
	mat.set_shader_parameter("rim_color", core_color.lightened(0.25))
	mat.set_shader_parameter("rim_strength", 0.45)
	mat.set_shader_parameter("specular_strength", 0.35)
	mat.set_shader_parameter("emission_color", core_color)
	mat.set_shader_parameter("emission_strength", emission_strength)

	var outline := ShaderMaterial.new()
	outline.shader = OUTLINE_SHADER
	outline.set_shader_parameter("outline_color", core_color.darkened(0.72))
	outline.set_shader_parameter("outline_width", 0.008)
	mat.next_pass = outline

	material_override = mat


static func _create_octahedron_mesh(r: float, hh: float) -> ArrayMesh:
	var top := Vector3(0.0, hh, 0.0)
	var bot := Vector3(0.0, -hh, 0.0)
	var n := Vector3(0.0, 0.0, -r)
	var s := Vector3(0.0, 0.0, r)
	var e := Vector3(r, 0.0, 0.0)
	var w := Vector3(-r, 0.0, 0.0)

	# 8 flat-shaded triangular faces wound clockwise from outside (Godot front-face winding)
	var tris: Array[Array] = [
		[top, n, e],
		[top, e, s],
		[top, s, w],
		[top, w, n],
		[bot, e, n],
		[bot, s, e],
		[bot, w, s],
		[bot, n, w],
	]

	var st := SurfaceTool.new()
	st.begin(Mesh.PRIMITIVE_TRIANGLES)
	for tri in tris:
		var a: Vector3 = tri[0]
		var b: Vector3 = tri[1]
		var c: Vector3 = tri[2]
		var normal := (c - a).cross(b - a).normalized()
		st.set_normal(normal)
		st.add_vertex(a)
		st.set_normal(normal)
		st.add_vertex(b)
		st.set_normal(normal)
		st.add_vertex(c)
	return st.commit()
