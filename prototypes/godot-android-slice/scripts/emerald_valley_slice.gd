extends Node3D
## Disposable geometry-first comparison slice. No production assets or legacy pipeline.
## Coordinates follow the blueprint: X east, Z south, Y up; metres; world origin NW.
## Detailed prototype window: central village around PLA-001 (1000m E, 1000m S).

const WORLD_SIZE := 2000.0
const SLICE_MIN := Vector2(650.0, 650.0)
const SLICE_MAX := Vector2(1450.0, 1400.0)
const PLAYER_EYE := 5.0

var camera: Camera3D
var yaw := 0.0
var pitch := -0.32
var move_speed := 24.0
var dragging := false
var last_pointer := Vector2.ZERO
var touch_points: Dictionary = {}
var hud_label: Label

func _ready() -> void:
	_build_environment()
	_build_ground()
	_build_waterways_and_coast()
	_build_harbour_facilities()
	_build_village_core()
	_build_routes()
	_build_greenery()
	_build_camera()
	_build_hud()

func _build_environment() -> void:
	var world_env := WorldEnvironment.new()
	var env := Environment.new()
	env.background_mode = Environment.BG_SKY
	env.sky = Sky.new()
	env.sky.sky_material = ProceduralSkyMaterial.new()
	env.ambient_light_source = Environment.AMBIENT_SOURCE_SKY
	env.ambient_light_energy = 0.65
	env.tonemap_mode = Environment.TONE_MAPPER_FILMIC
	world_env.environment = env
	add_child(world_env)

	var sun := DirectionalLight3D.new()
	sun.rotation_degrees = Vector3(-48.0, -32.0, 0.0)
	sun.light_energy = 1.15
	sun.shadow_enabled = true
	add_child(sun)

func _mat(color: Color, roughness := 0.88) -> StandardMaterial3D:
	var m := StandardMaterial3D.new()
	m.albedo_color = color
	m.roughness = roughness
	return m

func _box(parent: Node3D, name: String, pos: Vector3, size: Vector3, material: Material, solid := false) -> MeshInstance3D:
	var mesh := BoxMesh.new()
	mesh.size = size
	var instance := MeshInstance3D.new()
	instance.name = name
	instance.mesh = mesh
	instance.position = pos
	instance.material_override = material
	parent.add_child(instance)
	if solid:
		var body := StaticBody3D.new()
		body.name = name + "_COL"
		body.position = pos
		var shape := CollisionShape3D.new()
		var box_shape := BoxShape3D.new()
		box_shape.size = size
		shape.shape = box_shape
		body.add_child(shape)
		parent.add_child(body)
	return instance

func _ground_patch(name: String, center: Vector2, size: Vector2, material: Material) -> void:
	_box(self, name, Vector3(center.x - 1000.0, -0.35, center.y - 1000.0), Vector3(size.x, 0.7, size.y), material, true)

func _terrain_height(x: float, z: float) -> float:
	# Broad authored landform proxies: northern ridge, western/eastern shoulders,
	# low central village terrace and a southern coastal descent.
	var northern_ridge := 155.0 * exp(-pow((z + 900.0) / 245.0, 2.0))
	var western_shoulder := 72.0 * exp(-pow((x + 720.0) / 310.0, 2.0) - pow((z + 120.0) / 560.0, 2.0))
	var eastern_shoulder := 68.0 * exp(-pow((x - 720.0) / 330.0, 2.0) - pow((z + 80.0) / 570.0, 2.0))
	var coastal_descent := -0.10 * maxf(z, 0.0)
	var central_terrace := 3.0 * exp(-pow(x / 420.0, 2.0) - pow(z / 360.0, 2.0))
	return maxf(-2.0, northern_ridge + western_shoulder + eastern_shoulder + coastal_descent + central_terrace)

func _build_ground() -> void:
	# One continuous 2 km terrain mesh. Coarse far-field geometry is refined near the village.
	var divisions := 80
	var vertices := PackedVector3Array()
	var indices := PackedInt32Array()
	for z_index in divisions + 1:
		for x_index in divisions + 1:
			var x := -WORLD_SIZE * 0.5 + WORLD_SIZE * float(x_index) / float(divisions)
			var z := -WORLD_SIZE * 0.5 + WORLD_SIZE * float(z_index) / float(divisions)
			vertices.append(Vector3(x, _terrain_height(x, z) - 3.0, z))
	for z_index in divisions:
		for x_index in divisions:
			var a := z_index * (divisions + 1) + x_index
			var b := a + 1
			var c := a + divisions + 1
			var d := c + 1
			indices.append_array(PackedInt32Array([a, c, b, b, c, d]))
	var arrays := []
	arrays.resize(Mesh.ARRAY_MAX)
	arrays[Mesh.ARRAY_VERTEX] = vertices
	arrays[Mesh.ARRAY_INDEX] = indices
	var terrain_mesh := ArrayMesh.new()
	terrain_mesh.add_surface_from_arrays(Mesh.PRIMITIVE_TRIANGLES, arrays)
	var terrain := MeshInstance3D.new()
	terrain.name = "Continuous_2km_Terrain"
	terrain.mesh = terrain_mesh
	terrain.material_override = _mat(Color(0.34, 0.46, 0.31))
	add_child(terrain)
	var terrain_body := StaticBody3D.new()
	terrain_body.name = "Terrain_Collision"
	var terrain_collision := CollisionShape3D.new()
	var terrain_shape := ConcavePolygonShape3D.new()
	terrain_shape.set_faces(terrain_mesh.get_faces())
	terrain_collision.shape = terrain_shape
	terrain_body.add_child(terrain_collision)
	add_child(terrain_body)



func _build_waterways_and_coast() -> void:
	var water := _mat(Color(0.10, 0.39, 0.53), 0.24)
	var shallow := _mat(Color(0.25, 0.56, 0.62), 0.3)
	var sand := _mat(Color(0.78, 0.68, 0.49), 0.95)
	var river_points := [
		Vector2(-180, -660), Vector2(-300, -470), Vector2(-430, -160),
		Vector2(-260, 40), Vector2(-80, 170), Vector2(160, 300),
		Vector2(280, 430), Vector2(120, 570), Vector2(-140, 700), Vector2(-400, 720)
	]
	for i in river_points.size() - 1:
		_water_segment("Freshwater_%02d" % i, river_points[i], river_points[i + 1], 16.0 if i < 3 else 24.0, water)
	# A widened lower estuary and protected harbour basin sit west of the separate public bay.
	_box(self, "Estuary_Basin", Vector3(-285, -0.05, 650), Vector3(190, 0.22, 115), water)
	_box(self, "Harbour_Basin", Vector3(-405, -0.08, 735), Vector3(180, 0.24, 125), water)
	_box(self, "Harbour_Inner_Shallows", Vector3(-360, 0.02, 690), Vector3(105, 0.12, 52), shallow)
	# The sheltered public bay and beach are east of the harbour; no beach lies in the ship channel.
	_box(self, "Sheltered_Bay", Vector3(690, -0.12, 930), Vector3(560, 0.22, 145), water)
	_box(self, "Beach_Shallow_Water", Vector3(700, -0.015, 855), Vector3(410, 0.12, 35), shallow)
	_box(self, "Main_Public_Beach", Vector3(700, 0.02, 825), Vector3(390, 0.22, 48), sand)
	_box(self, "Quiet_Shoreline", Vector3(900, 0.015, 865), Vector3(185, 0.18, 28), sand)
	_box(self, "Coastal_Headland", Vector3(930, 15, 745), Vector3(95, 30, 130), _mat(Color(0.28, 0.39, 0.27)))
	# A simple public promenade follows the coast, separate from the harbour working area.
	_box(self, "RTE-14_Coastal_Approach", Vector3(520, 0.08, 770), Vector3(300, 0.16, 5.0), _mat(Color(0.68, 0.60, 0.46)))
	_box(self, "RTE-15_Beach_Walk", Vector3(790, 0.08, 850), Vector3(300, 0.16, 4.0), _mat(Color(0.68, 0.60, 0.46)))

func _water_segment(label: String, a: Vector2, b: Vector2, width: float, material: Material) -> void:
	var delta := b - a
	var length := delta.length()
	var mid := (a + b) * 0.5
	var mesh := BoxMesh.new()
	mesh.size = Vector3(width, 0.22, length + 1.0)
	var node := MeshInstance3D.new()
	node.name = label
	node.mesh = mesh
	node.position = Vector3(mid.x, -0.12, mid.y)
	node.rotation.y = atan2(delta.x, delta.y)
	node.material_override = material
	add_child(node)

func _build_cafe_shell_wall(parent: Node3D, name: String, pos: Vector3, size: Vector3, material: Material) -> void:
	_box(parent, name, pos, size, material, true)

func _build_cafe(wall: Material, roof_mat: Material, wood: Material, glass: Material) -> void:
	var root := Node3D.new()
	root.name = "PLA-002_Cafe_Walkable_Interior"
	root.position = Vector3(-90, 0, -60)
	add_child(root)
	var floor_mat := _mat(Color(0.61, 0.52, 0.40))
	var inside_wall := _mat(Color(0.91, 0.84, 0.72))
	var dark_wood := _mat(Color(0.28, 0.19, 0.13))
	# Blueprint scale: 20 m × 15 m shell, 3.4 m clear interior height.
	_box(root, "Cafe_Floor_Collision", Vector3(0, 0.12, 0), Vector3(20, 0.24, 15), floor_mat, true)
	# North wall is split around a broad glazed opening; the gap is physically open.
	_build_cafe_shell_wall(root, "North_Wall_Left", Vector3(-6.5, 1.8, -7.35), Vector3(7.0, 3.6, 0.3), wall)
	_build_cafe_shell_wall(root, "North_Wall_Right", Vector3(6.5, 1.8, -7.35), Vector3(7.0, 3.6, 0.3), wall)
	_build_cafe_shell_wall(root, "West_Wall", Vector3(-9.85, 1.8, 0), Vector3(0.3, 3.6, 15), wall)
	_build_cafe_shell_wall(root, "East_Wall", Vector3(9.85, 1.8, 0), Vector3(0.3, 3.6, 15), wall)
	# South/front wall split around a 1.4 m clear public entrance.
	_build_cafe_shell_wall(root, "South_Wall_Left", Vector3(-5.35, 1.8, 7.35), Vector3(9.3, 3.6, 0.3), wall)
	_build_cafe_shell_wall(root, "South_Wall_Right", Vector3(5.35, 1.8, 7.35), Vector3(9.3, 3.6, 0.3), wall)
	_box(root, "South_Entry_Lintel", Vector3(0, 3.25, 7.35), Vector3(1.4, 0.3, 0.3), wall, true)
	# Roof is a separate render group so an interior camera can hide it later.
	_box(root, "Cafe_Roof_RenderOnly", Vector3(0, 3.85, 0), Vector3(21.2, 0.55, 16.2), roof_mat)
	_box(root, "Entry_Canopy", Vector3(0, 3.05, 8.6), Vector3(5.5, 0.35, 2.2), wood)
	# Glazing sits inside the north-wall aperture; the entrance remains a clear 1.4 m opening.
	_box(root, "North_Window_Glass", Vector3(0, 2.0, -7.18), Vector3(3.8, 1.55, 0.08), glass)
	# Interior counter, service hatch, seating and lighting props.
	_box(root, "Service_Counter", Vector3(0, 0.72, -4.2), Vector3(7.0, 1.2, 1.1), dark_wood, true)
	_box(root, "Back_Counter", Vector3(0, 0.55, -6.0), Vector3(8.0, 0.9, 0.6), inside_wall)
	for x in [-5.0, 5.0]:
		for z in [-1.0, 3.5]:
			_box(root, "Cafe_Table", Vector3(x, 0.85, z), Vector3(2.0, 0.16, 1.5), dark_wood, true)
			for dx in [-0.8, 0.8]:
				_box(root, "Cafe_Chair", Vector3(x + dx, 0.45, z + 1.15), Vector3(0.65, 0.9, 0.65), wood, true)
	_box(root, "Menu_Board", Vector3(-7.0, 2.4, -7.12), Vector3(3.2, 1.3, 0.12), dark_wood)


func _build_harbour_facilities() -> void:
	var timber := _mat(Color(0.31, 0.22, 0.16))
	var stone := _mat(Color(0.62, 0.59, 0.51))
	var hull := _mat(Color(0.13, 0.20, 0.24), 0.42)
	var sail := _mat(Color(0.83, 0.79, 0.66))
	# Public quay and passenger terminal are kept apart from the working cargo dock.
	_box(self, "PLA-039_Public_Quay", Vector3(-235, 0.42, 650), Vector3(82, 0.8, 12), timber, true)
	_box(self, "PLA-040_Passenger_Terminal", Vector3(-330, 4.0, 735), Vector3(34, 8.0, 22), stone, true)
	_box(self, "Passenger_Terminal_Roof", Vector3(-330, 8.3, 735), Vector3(37, 0.8, 25), timber)
	_box(self, "PLA-041_Working_Dock", Vector3(-510, 0.35, 745), Vector3(70, 0.7, 10), timber, true)
	_box(self, "Cargo_Restricted_Barrier", Vector3(-465, 1.0, 700), Vector3(4, 2.0, 60), stone, true)
	# Simple readable boat silhouette, replaceable by a licensed glTF vessel later.
	_box(self, "Harbour_Boat_Hull", Vector3(-390, 1.1, 700), Vector3(28, 2.2, 7), hull)
	_box(self, "Harbour_Boat_Deck", Vector3(-390, 2.35, 700), Vector3(20, 0.35, 6), timber)
	_box(self, "Harbour_Boat_Cabin", Vector3(-394, 4.0, 700), Vector3(7, 3.0, 5), sail)
	_box(self, "Harbour_Boat_Mast", Vector3(-380, 7.0, 700), Vector3(0.35, 9.0, 0.35), timber)
	_box(self, "Harbour_Boat_Sail", Vector3(-381.5, 7.0, 700), Vector3(0.12, 6.0, 4.0), sail)
	# Brookside bridge connects the two banks at the atlas bridge/landing anchor.
	var bridge := _box(self, "PLA-008_Brookside_Bridge", Vector3(-405, 1.1, -155), Vector3(26, 0.65, 5.0), timber, true)
	bridge.rotation.y = 0.4
	_box(self, "Bridge_Railing_Left", Vector3(-405, 2.2, -160), Vector3(26, 1.7, 0.25), stone)
	_box(self, "Bridge_Railing_Right", Vector3(-405, 2.2, -150), Vector3(26, 1.7, 0.25), stone)

func _build_village_core() -> void:
	var stone := _mat(Color(0.70, 0.65, 0.54))
	var warm_plaster := _mat(Color(0.82, 0.75, 0.63))
	var pale_plaster := _mat(Color(0.88, 0.82, 0.71))
	var timber := _mat(Color(0.25, 0.17, 0.12))
	var roof := _mat(Color(0.31, 0.22, 0.19))
	var glass := _mat(Color(0.24, 0.43, 0.48), 0.22)
	var paving := _mat(Color(0.59, 0.55, 0.48))

	# PLA-001 — 70 x 60 m community square, anchor (1000,1000).
	_ground_patch("PLA-001_Community_Square", Vector2(1000, 1000), Vector2(70, 60), paving)
	_box(self, "Square_Fountain_Basin", Vector3(0, 0.12, 0), Vector3(8, 0.24, 6), stone)
	_box(self, "Fountain_Water", Vector3(0, 0.28, 0), Vector3(5.6, 0.08, 3.8), _mat(Color(0.25, 0.58, 0.64), 0.2))
	_box(self, "Square_Noticeboard", Vector3(-22, 2.1, -24), Vector3(4.2, 2.8, 0.35), timber, true)

	# PLA-002 — café, approach anchor (910,940); building offset into its site.
	_build_cafe(warm_plaster, roof, timber, glass)
	# PLA-003 — market court / street frontage.
	_building("PLA-003_Market_Hall", Vector2(1130, 920), Vector2(26, 18), 8.5, pale_plaster, roof, timber, glass, false)
	# PLA-004 — bakery, intimate shop-home scale.
	_building("PLA-004_Bakery", Vector2(890, 1070), Vector2(13, 11), 6.2, warm_plaster, roof, timber, glass, false)
	# PLA-005 — general shop.
	_building("PLA-005_General_Shop", Vector2(1110, 1090), Vector2(14, 12), 6.5, pale_plaster, roof, timber, glass, false)
	# PLA-006 — community room / notice point.
	_building("PLA-006_Community_Room", Vector2(1220, 1030), Vector2(20, 14), 7.0, stone, roof, timber, glass, false)
	# Small varied attached / courtyard homes create the settlement fabric between landmarks.
	_building("Home_Courtyard_A", Vector2(820, 900), Vector2(10, 13), 6.4, pale_plaster, roof, timber, glass, false)
	_building("Home_ShopHouse_B", Vector2(1010, 875), Vector2(9, 12), 6.1, warm_plaster, roof, timber, glass, false)
	_building("Home_Family_C", Vector2(1270, 900), Vector2(12, 14), 8.0, pale_plaster, roof, timber, glass, false)
	_building("Home_Attached_D", Vector2(840, 1125), Vector2(9, 11), 6.0, warm_plaster, roof, timber, glass, false)

func _building(label: String, anchor: Vector2, footprint: Vector2, height: float, wall: Material, roof_mat: Material, wood: Material, glass: Material, detailed_collision: bool) -> void:
	var root := Node3D.new()
	root.name = label
	root.position = Vector3(anchor.x - 1000.0, 0.0, anchor.y - 1000.0)
	add_child(root)
	_box(root, "Walls", Vector3(0, height * 0.5, 0), Vector3(footprint.x, height, footprint.y), wall, detailed_collision)
	_box(root, "Roof", Vector3(0, height + 0.55, 0), Vector3(footprint.x + 1.2, 1.1, footprint.y + 1.2), roof_mat)
	# Street-facing porch/canopy and a readable entrance recess.
	_box(root, "Entry_Canopy", Vector3(0, height * 0.58, footprint.y * 0.5 + 1.0), Vector3(footprint.x * 0.55, 0.35, 2.0), wood)
	_box(root, "Door", Vector3(0, 1.05, footprint.y * 0.5 + 0.06), Vector3(1.15, 2.1, 0.16), wood)
	for side in [-1.0, 1.0]:
		_box(root, "Front_Window", Vector3(side * footprint.x * 0.28, height * 0.48, footprint.y * 0.5 + 0.12), Vector3(2.2, 1.65, 0.12), glass)
		_box(root, "Window_Sill", Vector3(side * footprint.x * 0.28, height * 0.32, footprint.y * 0.5 + 0.22), Vector3(2.55, 0.18, 0.35), wood)
	# Chimney and a simple roof ridge make silhouettes less repetitive.
	_box(root, "Chimney", Vector3(footprint.x * 0.28, height + 1.7, -footprint.y * 0.18), Vector3(1.1, 2.2, 1.2), wood)

func _build_routes() -> void:
	var road := _mat(Color(0.48, 0.43, 0.36))
	var path := _mat(Color(0.69, 0.62, 0.49))
	# Broad, pedestrian-first lanes around the central square; routes remain continuous beyond this slice.
	_box(self, "RTE-01_West_Lane", Vector3(-58, 0.02, -18), Vector3(110, 0.16, 5.5), road)
	_box(self, "RTE-05_Garden_Approach", Vector3(76, 0.03, -46), Vector3(115, 0.18, 4.2), path)
	_box(self, "RTE-07_Culture_Street", Vector3(105, 0.02, -4), Vector3(150, 0.16, 5.0), road)
	_box(self, "RTE-08_Residential_Lane", Vector3(-62, 0.02, 74), Vector3(125, 0.16, 4.2), path)
	_box(self, "RTE-11_South_Spine", Vector3(0, 0.02, 180), Vector3(5.0, 0.16, 180), road)

func _build_greenery() -> void:
	var trunk := _mat(Color(0.30, 0.20, 0.13))
	var leaf_a := _mat(Color(0.20, 0.37, 0.25))
	var leaf_b := _mat(Color(0.30, 0.45, 0.28))
	var positions := [
		Vector2(950, 960), Vector2(1040, 955), Vector2(970, 1040), Vector2(1060, 1035),
		Vector2(780, 950), Vector2(850, 1000), Vector2(1180, 960), Vector2(1300, 1000),
		Vector2(900, 1170), Vector2(1150, 1160), Vector2(1320, 1130), Vector2(760, 1080)
	]
	for i in positions.size():
		var p: Vector2 = positions[i]
		var tree := Node3D.new()
		tree.name = "Tree_%02d" % i
		tree.position = Vector3(p.x - 1000.0, 0, p.y - 1000.0)
		add_child(tree)
		_box(tree, "Trunk", Vector3(0, 2.0, 0), Vector3(0.75, 4.0, 0.75), trunk)
		var crown := SphereMesh.new()
		crown.radius = 3.2 if i % 3 == 0 else 2.6
		crown.height = crown.radius * 2.0
		var crown_node := MeshInstance3D.new()
		crown_node.mesh = crown
		crown_node.position.y = 5.0
		crown_node.material_override = leaf_a if i % 2 == 0 else leaf_b
		tree.add_child(crown_node)

func _build_camera() -> void:
	camera = Camera3D.new()
	camera.name = "FreeExploreCamera"
	camera.position = Vector3(0, 115, 205)
	camera.current = true
	add_child(camera)
	camera.look_at(Vector3.ZERO, Vector3.UP)
	yaw = camera.rotation.y
	pitch = camera.rotation.x

func _build_hud() -> void:
	var layer := CanvasLayer.new()
	add_child(layer)
	hud_label = Label.new()
	hud_label.position = Vector2(22, 18)
	hud_label.add_theme_font_size_override("font_size", 18)
	hud_label.add_theme_color_override("font_color", Color(0.96, 0.94, 0.86))
	hud_label.text = "EMERALD VALLEY  /  PROTOTYPE SLICE\nDrag to look • WASD / arrows to move • Q/E up/down • +/- speed"
	layer.add_child(hud_label)

func _unhandled_input(event: InputEvent) -> void:
	if event is InputEventMouseButton:
		if event.button_index == MOUSE_BUTTON_LEFT:
			dragging = event.pressed
			last_pointer = event.position
		elif event.pressed and event.button_index == MOUSE_BUTTON_WHEEL_UP:
			move_speed = minf(move_speed * 1.2, 100.0)
		elif event.pressed and event.button_index == MOUSE_BUTTON_WHEEL_DOWN:
			move_speed = maxf(move_speed / 1.2, 4.0)
	elif event is InputEventMouseMotion and dragging:
		_rotate_camera(event.position - last_pointer)
		last_pointer = event.position
	elif event is InputEventScreenTouch:
		if event.pressed:
			touch_points[event.index] = event.position
		else:
			touch_points.erase(event.index)
	elif event is InputEventScreenDrag:
		_rotate_camera(event.relative)

func _rotate_camera(delta: Vector2) -> void:
	yaw -= delta.x * 0.003
	pitch = clampf(pitch - delta.y * 0.003, -1.25, -0.08)
	camera.rotation = Vector3(pitch, yaw, 0.0)

func _process(delta: float) -> void:
	if camera == null:
		return
	var input := Vector2(
		Input.get_action_strength("ui_right") - Input.get_action_strength("ui_left"),
		Input.get_action_strength("ui_down") - Input.get_action_strength("ui_up")
	)
	var direction := (camera.global_transform.basis * Vector3(input.x, 0, input.y)).normalized()
	if Input.is_key_pressed(KEY_W): direction += -camera.global_transform.basis.z
	if Input.is_key_pressed(KEY_S): direction += camera.global_transform.basis.z
	if Input.is_key_pressed(KEY_A): direction += -camera.global_transform.basis.x
	if Input.is_key_pressed(KEY_D): direction += camera.global_transform.basis.x
	if Input.is_key_pressed(KEY_Q): direction += Vector3.DOWN
	if Input.is_key_pressed(KEY_E): direction += Vector3.UP
	if Input.is_key_pressed(KEY_EQUAL) or Input.is_key_pressed(KEY_KP_ADD): move_speed = minf(move_speed + 18.0 * delta, 100.0)
	if Input.is_key_pressed(KEY_MINUS) or Input.is_key_pressed(KEY_KP_SUBTRACT): move_speed = maxf(move_speed - 18.0 * delta, 4.0)
	camera.position += direction.normalized() * move_speed * delta
