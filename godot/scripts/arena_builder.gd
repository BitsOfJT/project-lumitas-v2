extends Node3D
class_name ArenaBuilder

@export var arena_radius: float = 30.0
@export var wall_segments: int = 60

const KALEIDO_SHADER := preload("res://shaders/kaleidoscope_floor.gdshader")
const CEL_SHADER := preload("res://shaders/cel_toon.gdshader")
const OUTLINE_SHADER := preload("res://shaders/ink_outline.gdshader")


func _ready() -> void:
	_build_arena()


func _make_cel_material(
	base: Color,
	shadow: Color,
	highlight: Color,
	rim: Color,
	rim_strength: float = 0.14,
	outline_width: float = 0.024
) -> ShaderMaterial:
	var mat := ShaderMaterial.new()
	mat.shader = CEL_SHADER
	mat.set_shader_parameter("base_color", base)
	mat.set_shader_parameter("shadow_color", shadow)
	mat.set_shader_parameter("highlight_color", highlight)
	mat.set_shader_parameter("rim_color", rim)
	mat.set_shader_parameter("rim_strength", rim_strength)
	mat.set_shader_parameter("specular_strength", 0.10)

	if outline_width > 0.0:
		var outline := ShaderMaterial.new()
		outline.shader = OUTLINE_SHADER
		outline.set_shader_parameter("outline_color", Color(0.18, 0.18, 0.19, 1.0))
		outline.set_shader_parameter("outline_width", outline_width)
		mat.next_pass = outline

	return mat


func _build_arena() -> void:
	# Neutral stone-grey architectural stone for the outer ring wall and pillars
	var wall_stone_mat := _make_cel_material(
		Color(0.47, 0.48, 0.49),
		Color(0.28, 0.30, 0.33),
		Color(0.61, 0.62, 0.62),
		Color(0.72, 0.72, 0.70),
		0.12,
		0.022
	)
	var coping_stone_mat := _make_cel_material(
		Color(0.55, 0.55, 0.54),
		Color(0.35, 0.36, 0.38),
		Color(0.69, 0.69, 0.67),
		Color(0.78, 0.77, 0.74),
		0.10,
		0.018
	)
	var pillar_stone_mat := _make_cel_material(
		Color(0.52, 0.52, 0.51),
		Color(0.32, 0.33, 0.35),
		Color(0.66, 0.66, 0.64),
		Color(0.76, 0.75, 0.72),
		0.14,
		0.024
	)
	var rock_mat := _make_cel_material(
		Color(0.44, 0.45, 0.45),
		Color(0.26, 0.28, 0.30),
		Color(0.58, 0.58, 0.56),
		Color(0.68, 0.68, 0.65),
		0.12,
		0.028
	)

	_build_floor_disc()
	_build_stone_ring_wall(wall_stone_mat, coping_stone_mat)
	_build_landmark_props(pillar_stone_mat, coping_stone_mat, rock_mat)


func _build_floor_disc() -> void:
	var floor_body := StaticBody3D.new()
	floor_body.name = "ArenaFloor"
	add_child(floor_body)

	var disc_mesh := CylinderMesh.new()
	disc_mesh.top_radius = arena_radius
	disc_mesh.bottom_radius = arena_radius + 0.65
	disc_mesh.height = 0.5
	disc_mesh.radial_segments = 96
	disc_mesh.rings = 1

	var floor_mat := ShaderMaterial.new()
	floor_mat.shader = KALEIDO_SHADER
	floor_mat.set_shader_parameter("arena_radius", arena_radius)

	var floor_mi := MeshInstance3D.new()
	floor_mi.name = "LimestoneKaleidoscopeDisc"
	floor_mi.mesh = disc_mesh
	floor_mi.material_override = floor_mat
	floor_mi.position = Vector3(0.0, -0.25, 0.0)
	floor_body.add_child(floor_mi)

	var col := CollisionShape3D.new()
	var col_shape := CylinderShape3D.new()
	col_shape.radius = arena_radius + 1.2
	col_shape.height = 0.5
	col.shape = col_shape
	col.position = Vector3(0.0, -0.25, 0.0)
	floor_body.add_child(col)


func _build_stone_ring_wall(wall_mat: ShaderMaterial, coping_mat: ShaderMaterial) -> void:
	var wall_root := StaticBody3D.new()
	wall_root.name = "StoneRingWall"
	add_child(wall_root)

	var wall_radius := arena_radius + 0.45
	var arc_len := (TAU * wall_radius) / float(wall_segments)
	var rng := RandomNumberGenerator.new()
	rng.seed = 4201

	var base_block := BoxMesh.new()
	base_block.size = Vector3(arc_len * 1.05, 1.35, 1.25)

	var coping_block := BoxMesh.new()
	coping_block.size = Vector3(arc_len * 1.02, 0.22, 1.42)

	var col_shape := BoxShape3D.new()
	col_shape.size = Vector3(arc_len * 1.08, 2.6, 1.3)

	for i in range(wall_segments):
		var angle := (TAU * float(i)) / float(wall_segments)
		var dir := Vector3(cos(angle), 0.0, sin(angle))
		var pos := dir * wall_radius

		# Keep default camera SE foreground edge gently lower for clean sightlines
		var south_east_factor := clampf(dir.dot(Vector3(0.707, 0.0, 0.707)), 0.0, 1.0)
		var height_scale := rng.randf_range(0.92, 1.12) * lerpf(1.0, 0.78, south_east_factor)

		var seg_mi := MeshInstance3D.new()
		seg_mi.name = "WallBlock_%02d" % i
		seg_mi.mesh = base_block
		seg_mi.material_override = wall_mat
		seg_mi.scale = Vector3(1.0, height_scale, rng.randf_range(0.96, 1.05))
		seg_mi.position = Vector3(pos.x, 0.675 * height_scale, pos.z)
		seg_mi.rotation.y = -angle + PI * 0.5
		wall_root.add_child(seg_mi)

		var cap_mi := MeshInstance3D.new()
		cap_mi.mesh = coping_block
		cap_mi.material_override = coping_mat
		cap_mi.position = Vector3(pos.x, 1.35 * height_scale + 0.10, pos.z)
		cap_mi.rotation.y = -angle + PI * 0.5
		wall_root.add_child(cap_mi)

		var col := CollisionShape3D.new()
		col.shape = col_shape
		col.position = Vector3(pos.x, 1.3, pos.z)
		col.rotation.y = -angle + PI * 0.5
		wall_root.add_child(col)


func _build_landmark_props(
	pillar_mat: ShaderMaterial,
	trim_mat: ShaderMaterial,
	rock_mat: ShaderMaterial
) -> void:
	# 5 asymmetric landmark props placed INSIDE the 30-unit ring (3 pillars + 2 rock outcrops)
	# Leaves the center clear for the three heroes and keeps the SE camera sightline open.
	var props_root := Node3D.new()
	props_root.name = "LandmarkProps"
	add_child(props_root)

	# 1. Tall intact landmark pillar (NW inner-mid)
	_add_landmark_pillar(props_root, "LandmarkPillar_NW", Vector3(-13.5, 0.0, -10.5), 5.6, 0.92, false, 0.35, pillar_mat, trim_mat)

	# 2. Weathered broken pillar with fallen stone drum beside it (NE mid)
	_add_landmark_pillar(props_root, "LandmarkPillar_NE", Vector3(12.5, 0.0, -14.0), 3.1, 0.85, true, -0.5, pillar_mat, trim_mat)

	# 3. Medium fluted pillar (ESE outer-mid)
	_add_landmark_pillar(props_root, "LandmarkPillar_ESE", Vector3(17.5, 0.0, 5.5), 4.4, 0.82, false, 1.1, pillar_mat, trim_mat)

	# 4. Asymmetric sculpted stone rock outcrop (WSW)
	_add_landmark_rock_cluster(props_root, "LandmarkRocks_WSW", Vector3(-17.0, 0.0, 8.0), 1.25, 1103, rock_mat)

	# 5. Low monolith & boulder cluster (NNW)
	_add_landmark_rock_cluster(props_root, "LandmarkRocks_NNW", Vector3(-4.0, 0.0, -20.5), 1.05, 2207, rock_mat)


func _add_landmark_pillar(
	parent: Node3D,
	pillar_name: String,
	pos: Vector3,
	shaft_height: float,
	shaft_radius: float,
	is_broken: bool,
	yaw: float,
	pillar_mat: ShaderMaterial,
	trim_mat: ShaderMaterial
) -> void:
	var pillar := StaticBody3D.new()
	pillar.name = pillar_name
	pillar.position = pos
	pillar.rotation.y = yaw
	parent.add_child(pillar)

	# Two-tier square plinth
	var lower_plinth := MeshInstance3D.new()
	var lower_mesh := BoxMesh.new()
	lower_mesh.size = Vector3(shaft_radius * 2.8, 0.45, shaft_radius * 2.8)
	lower_plinth.mesh = lower_mesh
	lower_plinth.material_override = trim_mat
	lower_plinth.position = Vector3(0.0, 0.225, 0.0)
	pillar.add_child(lower_plinth)

	var upper_plinth := MeshInstance3D.new()
	var upper_mesh := BoxMesh.new()
	upper_mesh.size = Vector3(shaft_radius * 2.35, 0.35, shaft_radius * 2.35)
	upper_plinth.mesh = upper_mesh
	upper_plinth.material_override = pillar_mat
	upper_plinth.position = Vector3(0.0, 0.625, 0.0)
	pillar.add_child(upper_plinth)

	# Fluted 12-sided shaft
	var shaft := MeshInstance3D.new()
	var shaft_mesh := CylinderMesh.new()
	shaft_mesh.top_radius = shaft_radius * 0.88
	shaft_mesh.bottom_radius = shaft_radius
	shaft_mesh.height = shaft_height
	shaft_mesh.radial_segments = 12
	shaft.mesh = shaft_mesh
	shaft.material_override = pillar_mat
	shaft.position = Vector3(0.0, 0.8 + shaft_height * 0.5, 0.0)
	pillar.add_child(shaft)

	# Carved stone collar ring
	var collar := MeshInstance3D.new()
	var collar_mesh := CylinderMesh.new()
	collar_mesh.top_radius = shaft_radius * 0.98
	collar_mesh.bottom_radius = shaft_radius * 0.98
	collar_mesh.height = 0.24
	collar_mesh.radial_segments = 12
	collar.mesh = collar_mesh
	collar.material_override = trim_mat
	collar.position = Vector3(0.0, 0.8 + minf(shaft_height * 0.72, 3.2), 0.0)
	pillar.add_child(collar)

	if is_broken:
		# Angled fractured top cap + fallen drum on the arena floor
		var cap := MeshInstance3D.new()
		var cap_mesh := CylinderMesh.new()
		cap_mesh.top_radius = shaft_radius * 0.78
		cap_mesh.bottom_radius = shaft_radius * 0.90
		cap_mesh.height = 0.45
		cap_mesh.radial_segments = 12
		cap.mesh = cap_mesh
		cap.material_override = trim_mat
		cap.position = Vector3(0.05, 0.8 + shaft_height + 0.14, -0.05)
		cap.rotation = Vector3(0.18, 0.25, -0.22)
		pillar.add_child(cap)

		var fallen_drum := MeshInstance3D.new()
		var drum_mesh := CylinderMesh.new()
		drum_mesh.top_radius = shaft_radius * 0.82
		drum_mesh.bottom_radius = shaft_radius * 0.86
		drum_mesh.height = 1.45
		drum_mesh.radial_segments = 12
		fallen_drum.mesh = drum_mesh
		fallen_drum.material_override = pillar_mat
		fallen_drum.position = Vector3(1.85, shaft_radius * 0.76, 1.15)
		fallen_drum.rotation = Vector3(PI * 0.5, 0.65, 0.08)
		pillar.add_child(fallen_drum)
	else:
		# Intact stepped stone capital
		var cap := MeshInstance3D.new()
		var cap_mesh := BoxMesh.new()
		cap_mesh.size = Vector3(shaft_radius * 2.35, 0.42, shaft_radius * 2.35)
		cap.mesh = cap_mesh
		cap.material_override = trim_mat
		cap.position = Vector3(0.0, 0.8 + shaft_height + 0.21, 0.0)
		pillar.add_child(cap)

	var col := CollisionShape3D.new()
	var col_shape := CylinderShape3D.new()
	col_shape.radius = shaft_radius * 1.45
	col_shape.height = shaft_height + 1.4
	col.shape = col_shape
	col.position = Vector3(0.0, (shaft_height + 1.4) * 0.5, 0.0)
	pillar.add_child(col)


func _add_landmark_rock_cluster(
	parent: Node3D,
	cluster_name: String,
	pos: Vector3,
	scale_mult: float,
	seed_val: int,
	rock_mat: ShaderMaterial
) -> void:
	var rng := RandomNumberGenerator.new()
	rng.seed = seed_val

	var cluster := StaticBody3D.new()
	cluster.name = cluster_name
	cluster.position = pos
	parent.add_child(cluster)

	var boulder_mesh := SphereMesh.new()
	boulder_mesh.radius = 1.0
	boulder_mesh.height = 1.5
	boulder_mesh.radial_segments = 7
	boulder_mesh.rings = 3

	var spire_mesh := PrismMesh.new()
	spire_mesh.size = Vector3(1.7, 2.5, 1.4)

	# Main broad limestone boulder
	var main_rock := MeshInstance3D.new()
	main_rock.name = "MainBoulder"
	main_rock.mesh = boulder_mesh
	main_rock.material_override = rock_mat
	main_rock.scale = Vector3(1.9, 1.35, 1.55) * scale_mult
	main_rock.position = Vector3(0.0, 0.62 * scale_mult, 0.0)
	main_rock.rotation = Vector3(0.12, rng.randf_range(0.0, TAU), -0.14)
	cluster.add_child(main_rock)

	# Angled carved rock shard beside main boulder
	var shard := MeshInstance3D.new()
	shard.name = "RockSpire"
	shard.mesh = spire_mesh
	shard.material_override = rock_mat
	shard.scale = Vector3(1.05, 1.28, 1.05) * scale_mult
	shard.position = Vector3(1.15 * scale_mult, 1.05 * scale_mult, -0.65 * scale_mult)
	shard.rotation = Vector3(-0.18, 0.8, 0.24)
	cluster.add_child(shard)

	# Secondary low companion rock
	var side_rock := MeshInstance3D.new()
	side_rock.name = "SideBoulder"
	side_rock.mesh = boulder_mesh
	side_rock.material_override = rock_mat
	side_rock.scale = Vector3(1.15, 0.78, 1.05) * scale_mult
	side_rock.position = Vector3(-1.35 * scale_mult, 0.36 * scale_mult, 0.85 * scale_mult)
	side_rock.rotation = Vector3(-0.1, 1.4, 0.16)
	cluster.add_child(side_rock)

	var col := CollisionShape3D.new()
	var col_shape := CylinderShape3D.new()
	col_shape.radius = 2.1 * scale_mult
	col_shape.height = 2.6 * scale_mult
	col.shape = col_shape
	col.position = Vector3(0.0, 1.3 * scale_mult, 0.0)
	cluster.add_child(col)
