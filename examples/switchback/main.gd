extends Node3D
## Switchback: three laps of a hilly loop against five CPU drivers. W/S or the arrows drive, A/D steer, Space is
## the handbrake (hold it into a bend to drift), R puts the car back on the road, Tab lets the autopilot drive,
## Enter starts a new race once this one is over. Each checkpoint gate tops up the clock; let it run out and the
## race is over. Somewhere past the downtown street a dirt road leaves to the right, behind the trees.
##
## AdaRace owns the world and the race: the terrain and road meshes, the scenery's places, the cars' physics and
## drivers, gates, laps and places. This script builds the scene from it, puts the cars where it says, reads the
## keys, and draws the HUD.
##
## Run with "-- --selftest" to race all six cars on autopilot faster than real time and check the race, the world
## and the rules, then quit; it prints EXAMPLE PASS. Run with "-- --demo" to watch the autopilot drive.

const CAR_SCALE := 1.7
const CAR_MODELS: Array[String] = ["race-future", "race", "sedan-sports", "hatchback-sports", "suv-luxury", "race"]
const CAR_TINTS: Array[Color] = [Color.WHITE, Color(1, 0.6, 0.6), Color.WHITE, Color.WHITE, Color.WHITE,
		Color(0.6, 0.8, 1)]
const WHEELS: Array[String] = ["wheel-front-left", "wheel-front-right", "wheel-back-left", "wheel-back-right"]
## Scenery by AdaRace.prop_kind: tree, pine, rock, house, shop, windmill, water tower, cone. Houses and shops have
## six models each, picked by prop_variant.
const PROP_SCENES: Array[String] = ["props/tree", "props/tree-pine", "props/rocks-large", "suburban/building-type-%s",
		"commercial/building-%s", "industrial/windmill", "industrial/water-tower", "cars/cone"]
const VARIANTS := "abcdef"
const ROAD_HALF_WIDTH := 7.0

@onready var race: AdaRace = $Race
var cars: Array[Node3D] = []
var wheels: Array = []  # Per car, its four wheel nodes (or none).
var smoke: Array[CPUParticles3D] = []
var gate_materials: Array[StandardMaterial3D] = []
var camera: Camera3D
var steer := 0.0
var hud: Label
var clock: Label
var banner: Label
var banner_time := 0.0
var minimap: Control
var outline_main := PackedVector2Array()
var outline_cut := PackedVector2Array()
var last_time_left := 0.0
var autopilot := "--demo" in OS.get_cmdline_user_args()


func _ready() -> void:
	race.process_physics_priority = -1  # Step the race before this script reads it.
	if "--selftest" in OS.get_cmdline_user_args():
		_self_test.call_deferred()
		return
	_build_world()
	_build_cars()
	_build_hud()
	race.checkpoint.connect(_on_checkpoint)
	race.lap_started.connect(_on_lap)
	race.finished.connect(_on_finished)
	race.time_up.connect(func() -> void: _announce("TIME UP\nEnter: race again", 999.0))
	_start(int(Time.get_unix_time_from_system()) % 100000)


func _start(seed_value: int) -> void:
	race.new_race(seed_value, 3)
	race.set_autopilot(autopilot)
	last_time_left = race.time_left
	banner_time = 0.0
	_place_cars()
	for car in cars:
		car.reset_physics_interpolation()
	_follow(1.0)
	camera.reset_physics_interpolation()


# ---------------------------------------------------------------------------------------------------------------------
# The scene


func _build_world() -> void:
	var environment := Environment.new()
	var sky_material := ProceduralSkyMaterial.new()
	sky_material.sky_top_color = Color(0.32, 0.5, 0.82)
	sky_material.sky_horizon_color = Color(0.72, 0.8, 0.9)
	sky_material.ground_horizon_color = Color(0.6, 0.66, 0.6)
	var sky := Sky.new()
	sky.sky_material = sky_material
	environment.background_mode = Environment.BG_SKY
	environment.sky = sky
	environment.ambient_light_source = Environment.AMBIENT_SOURCE_SKY
	environment.ambient_light_energy = 0.45
	environment.tonemap_mode = Environment.TONE_MAPPER_AGX
	environment.fog_enabled = true
	environment.fog_light_color = Color(0.72, 0.8, 0.9)
	environment.fog_density = 0.0008
	var world_environment := WorldEnvironment.new()
	world_environment.environment = environment
	add_child(world_environment)

	var sun := DirectionalLight3D.new()
	sun.rotation_degrees = Vector3(-52, 35, 0)
	sun.light_energy = 0.95
	sun.shadow_enabled = true
	sun.directional_shadow_max_distance = 220.0
	add_child(sun)

	add_child(_surface(0, 0.95))
	add_child(_surface(1, 0.75))
	_build_props()
	_build_gates()
	camera = Camera3D.new()
	camera.fov = 72.0
	camera.far = 1500.0
	add_child(camera)
	camera.make_current()


## The terrain (0) or the roads (1) as a mesh coloured by its vertices.
func _surface(which: int, roughness: float) -> MeshInstance3D:
	var mesh := ArrayMesh.new()
	mesh.add_surface_from_arrays(Mesh.PRIMITIVE_TRIANGLES, race.mesh_arrays(which))
	var material := StandardMaterial3D.new()
	material.vertex_color_use_as_albedo = true
	material.vertex_color_is_srgb = true  # AdaRace gives them as picked, not linear.
	material.roughness = roughness
	mesh.surface_set_material(0, material)
	var instance := MeshInstance3D.new()
	instance.mesh = mesh
	return instance


func _model(path: String) -> PackedScene:
	return load("res://assets/%s.glb" % path)


func _build_props() -> void:
	var scenes := {}
	for i in race.prop_count():
		var kind := race.prop_kind(i)
		var path := PROP_SCENES[kind]
		if "%s" in path:
			path = path % VARIANTS[race.prop_variant(i)]
		if not scenes.has(path):
			scenes[path] = _model(path)
		var prop: Node3D = scenes[path].instantiate()
		prop.transform = race.prop_transform(i)
		add_child(prop)


func _build_gates() -> void:
	for gate in race.gates:
		var frame := Node3D.new()
		frame.transform = race.gate_transform(gate)
		var material := StandardMaterial3D.new()
		material.albedo_color = Color.WHITE
		gate_materials.append(material)
		for side in [-1.0, 1.0]:
			frame.add_child(_box(Vector3(0.6, 7.0, 0.6), Vector3(side * (ROAD_HALF_WIDTH + 1.2), 3.5, 0), material))
		frame.add_child(_box(Vector3(2 * ROAD_HALF_WIDTH + 3.0, 1.4, 0.4), Vector3(0, 7.0, 0), material))
		var label := Label3D.new()
		label.text = "START / FINISH" if gate == 0 else "CHECKPOINT"
		label.font_size = 96
		label.pixel_size = 0.012
		label.modulate = Color(0.1, 0.1, 0.1)
		label.position = Vector3(0, 7.0, -0.25)
		label.rotation_degrees = Vector3(0, 180, 0)  # Read from the approach, which looks along +Z.
		frame.add_child(label)
		add_child(frame)


func _box(size: Vector3, position: Vector3, material: Material) -> MeshInstance3D:
	var box := BoxMesh.new()
	box.size = size
	var instance := MeshInstance3D.new()
	instance.mesh = box
	instance.position = position
	instance.material_override = material
	return instance


func _build_cars() -> void:
	for i in race.cars:
		var car := Node3D.new()
		var model: Node3D = _model("cars/" + CAR_MODELS[i]).instantiate()
		model.scale = Vector3.ONE * CAR_SCALE
		car.add_child(model)
		var found: Array[Node3D] = []
		for wheel_name in WHEELS:
			var wheel := model.find_child(wheel_name, true, false) as Node3D
			if wheel != null:
				found.append(wheel)
		wheels.append(found)
		if CAR_TINTS[i] != Color.WHITE:
			for mesh: MeshInstance3D in model.find_children("*", "MeshInstance3D", true, false):
				var tint := StandardMaterial3D.new()
				tint.albedo_color = CAR_TINTS[i]
				tint.albedo_texture = load("res://assets/cars/Textures/colormap.png")
				mesh.material_override = tint
		var particles := CPUParticles3D.new()
		particles.amount = 48
		particles.lifetime = 1.1
		particles.emitting = false
		particles.local_coords = false
		particles.position = Vector3(0, 0.3, -1.8)
		particles.direction = Vector3(0, 1, -0.5)
		particles.initial_velocity_min = 0.5
		particles.initial_velocity_max = 2.0
		particles.gravity = Vector3(0, 1.2, 0)
		particles.scale_amount_min = 1.0
		particles.scale_amount_max = 2.4
		var puff := QuadMesh.new()
		puff.size = Vector2(1, 1)
		var puff_material := StandardMaterial3D.new()
		puff_material.billboard_mode = BaseMaterial3D.BILLBOARD_ENABLED
		puff_material.transparency = BaseMaterial3D.TRANSPARENCY_ALPHA
		puff_material.shading_mode = BaseMaterial3D.SHADING_MODE_UNSHADED
		puff_material.vertex_color_use_as_albedo = true
		puff.material = puff_material
		particles.mesh = puff
		var fade := Gradient.new()
		fade.set_color(0, Color(0.85, 0.85, 0.85, 0.55))
		fade.set_color(1, Color(0.85, 0.85, 0.85, 0.0))
		particles.color_ramp = fade
		car.add_child(particles)
		smoke.append(particles)
		add_child(car)
		cars.append(car)


func _place_cars() -> void:
	for i in cars.size():
		var state: Dictionary = race.car_state(i)
		cars[i].transform = state["transform"]
		var turn: float = state["wheel_turn"]
		var steer_angle: float = state["steer"]
		var found: Array = wheels[i]
		for w in found.size():
			var wheel: Node3D = found[w]
			wheel.rotation = Vector3(turn, steer_angle if w < 2 else 0.0, 0)
		smoke[i].emitting = state["drift"] > 0.3 and not state["airborne"] and state["speed"] > 8.0
	for gate in gate_materials.size():
		var next := gate == race.next_gate and race.phase == AdaRace.RACING
		gate_materials[gate].albedo_color = Color(1, 0.85, 0.1) if next else Color(0.92, 0.92, 0.95)
		gate_materials[gate].emission_enabled = next
		gate_materials[gate].emission = Color(1, 0.7, 0.0)


## The chase camera: behind and above the player's car, eased by Weight, never under the ground.
func _follow(weight: float) -> void:
	var car := race.car_transform(0)
	var forward := Vector3(car.basis.z.x, 0, car.basis.z.z).normalized()
	var wanted := car.origin - forward * 10.0 + Vector3.UP * 4.0
	wanted.y = maxf(wanted.y, race.ground_height(wanted.x, wanted.z) + 1.5)
	camera.position = camera.position.lerp(wanted, weight)
	camera.look_at(car.origin + forward * 5.0 + Vector3.UP * 1.2)


func _physics_process(delta: float) -> void:
	if camera == null:
		return
	var throttle := 0.0
	if Input.is_key_pressed(KEY_W) or Input.is_key_pressed(KEY_UP):
		throttle += 1.0
	if Input.is_key_pressed(KEY_S) or Input.is_key_pressed(KEY_DOWN):
		throttle -= 1.0
	var wanted_steer := 0.0
	if Input.is_key_pressed(KEY_D) or Input.is_key_pressed(KEY_RIGHT):
		wanted_steer += 1.0
	if Input.is_key_pressed(KEY_A) or Input.is_key_pressed(KEY_LEFT):
		wanted_steer -= 1.0
	steer = move_toward(steer, wanted_steer, delta * 5.0)
	race.set_controls(throttle, steer, Input.is_key_pressed(KEY_SPACE))
	_place_cars()
	_follow(1.0 - exp(-6.0 * delta))


func _unhandled_key_input(event: InputEvent) -> void:
	var key := event as InputEventKey
	if key == null or not key.pressed or key.echo:
		return
	match key.keycode:
		KEY_R:
			race.reset_player()
		KEY_TAB:
			autopilot = not autopilot
			race.set_autopilot(autopilot)
		KEY_ENTER, KEY_KP_ENTER:
			if race.phase == AdaRace.FINISHED or race.phase == AdaRace.TIME_UP:
				_start(int(Time.get_unix_time_from_system()) % 100000)


# ---------------------------------------------------------------------------------------------------------------------
# The HUD


func _label(size: int, align: HorizontalAlignment) -> Label:
	var label := Label.new()
	var settings := LabelSettings.new()
	settings.font_size = size
	settings.outline_size = maxi(4, size / 6)
	settings.outline_color = Color(0, 0, 0, 0.8)
	label.label_settings = settings
	label.horizontal_alignment = align
	return label


func _build_hud() -> void:
	var layer := CanvasLayer.new()
	add_child(layer)
	hud = _label(26, HORIZONTAL_ALIGNMENT_LEFT)
	hud.position = Vector2(24, 16)
	layer.add_child(hud)
	clock = _label(54, HORIZONTAL_ALIGNMENT_CENTER)
	clock.position = Vector2(440, 10)
	clock.size = Vector2(400, 70)
	layer.add_child(clock)
	banner = _label(64, HORIZONTAL_ALIGNMENT_CENTER)
	banner.position = Vector2(240, 230)
	banner.size = Vector2(800, 200)
	layer.add_child(banner)
	minimap = Control.new()
	minimap.position = Vector2(1280 - 220, 720 - 220)
	minimap.size = Vector2(200, 200)
	minimap.draw.connect(_draw_minimap)
	layer.add_child(minimap)
	outline_main = race.road_outline(0)
	outline_cut = race.road_outline(1)


func _ordinal(n: int) -> String:
	return str(n) + (["th", "st", "nd", "rd"][n] if n < 4 else "th")


func _process(delta: float) -> void:
	if hud == null:
		return
	var player: Dictionary = race.car_state(0)
	var speed: float = player["speed"] * 3.6
	hud.text = "LAP %d/%d\n%s of %d\n%s\n%d km/h" % [player["lap"], race.laps, _ordinal(player["place"]),
			race.cars, _time(race.race_time), int(speed)]
	clock.text = "%d" % ceili(race.time_left)
	clock.modulate = Color(1, 0.3, 0.3) if race.time_left < 5.0 else Color.WHITE
	banner_time -= delta
	match race.phase:
		AdaRace.COUNTDOWN:
			banner.text = str(ceili(race.countdown))
			banner_time = 0.8
		AdaRace.RACING:
			if race.race_time < 0.8:
				banner.text = "GO!"
				banner_time = 0.8 - race.race_time
			elif race.wrong_way:
				banner.text = "WRONG WAY"
				banner_time = 0.1
	banner.visible = banner_time > 0.0
	minimap.queue_redraw()


func _time(seconds: float) -> String:
	return "%d:%05.2f" % [int(seconds) / 60, fmod(seconds, 60.0)]


func _announce(text: String, seconds: float) -> void:
	banner.text = text
	banner_time = seconds


func _on_checkpoint(gate: int, time_left: float) -> void:
	if gate != 0:
		_announce("CHECKPOINT\n+%.1f s" % (time_left - last_time_left), 1.2)
	last_time_left = time_left


func _on_lap(lap: int) -> void:
	if lap > 1:
		_announce("FINAL LAP" if lap == race.laps else "LAP %d" % lap, 1.5)


func _on_finished(place: int, time: float) -> void:
	_announce("%s PLACE\n%s\nEnter: race again" % [_ordinal(place).to_upper(), _time(time)], 999.0)


func _draw_minimap() -> void:
	var scale := minimap.size.x / race.map_size
	var to_map := func(point: Vector2) -> Vector2: return (point + Vector2.ONE * race.map_size / 2.0) * scale
	minimap.draw_rect(Rect2(Vector2.ZERO, minimap.size), Color(0, 0, 0, 0.35))
	var main := PackedVector2Array()
	for point in outline_main:
		main.append(to_map.call(point))
	main.append(main[0])
	minimap.draw_polyline(main, Color(0.9, 0.9, 0.9), 3.0)
	var cut := PackedVector2Array()
	for point in outline_cut:
		cut.append(to_map.call(point))
	minimap.draw_polyline(cut, Color(0.75, 0.55, 0.35), 2.0)
	var next := race.gate_transform(race.next_gate).origin
	minimap.draw_circle(to_map.call(Vector2(next.x, next.z)), 5.0, Color(1, 0.85, 0.1))
	for i in range(race.cars - 1, -1, -1):
		var p: Vector3 = race.car_state(i)["position"]
		minimap.draw_circle(to_map.call(Vector2(p.x, p.z)), 5.0 if i == 0 else 3.5,
				Color.WHITE if i == 0 else Color(1, 0.35, 0.3))


# ---------------------------------------------------------------------------------------------------------------------
# The self-test

var failures: Array[String] = []


func _check(ok: bool, what: String) -> void:
	if not ok:
		failures.append(what)


func _steps(seconds: float, dt: float) -> void:
	for i in roundi(seconds / dt):
		race.step_race(dt)


func _self_test() -> void:
	race.set_physics_process(false)
	_check_world()
	_check_race()
	_check_frame_rate()
	_check_rules()
	for failure in failures:
		print("EXAMPLE FAIL: ", failure)
	print("EXAMPLE PASS" if failures.is_empty() else "EXAMPLE FAIL")
	get_tree().quit(0 if failures.is_empty() else 1)


func _check_world() -> void:
	var terrain: Array = race.mesh_arrays(0)
	var road: Array = race.mesh_arrays(1)
	var vertices: PackedVector3Array = terrain[Mesh.ARRAY_VERTEX]
	var indices: PackedInt32Array = terrain[Mesh.ARRAY_INDEX]
	_check(terrain.size() == Mesh.ARRAY_MAX and vertices.size() == 257 * 257 and indices.size() == 256 * 256 * 6,
			"terrain arrays: %d slots, %d vertices, %d indices" % [terrain.size(), vertices.size(), indices.size()])
	var off := 0.0
	for i in range(0, vertices.size(), 997):
		off = maxf(off, absf(vertices[i].y - race.ground_height(vertices[i].x, vertices[i].z)))
	_check(off < 0.01, "the terrain mesh strays %.3f m from ground_height" % off)
	var road_vertices: PackedVector3Array = road[Mesh.ARRAY_VERTEX]
	var road_indices: PackedInt32Array = road[Mesh.ARRAY_INDEX]
	var road_colors: PackedColorArray = road[Mesh.ARRAY_COLOR]
	var biggest := 0
	for index in road_indices:
		biggest = maxi(biggest, index)
	_check(road_indices.size() % 3 == 0 and biggest < road_vertices.size() and road_colors.size() == road_vertices.size(),
			"road arrays: %d indices up to %d, %d vertices" % [road_indices.size(), biggest, road_vertices.size()])
	# Every road triangle faces up: Godot's front faces wind clockwise seen from the front.
	var down := 0
	for t in range(0, road_indices.size(), 3):
		var a := road_vertices[road_indices[t]]
		var normal := (road_vertices[road_indices[t + 1]] - a).cross(road_vertices[road_indices[t + 2]] - a)
		if normal.y > 0.0:
			down += 1
	_check(down == 0, "%d road triangles face down" % down)
	var main := race.road_outline(0)
	_check(main.size() > 400 and main[0].distance_to(main[main.size() - 1]) < 4.0,
			"the main road: %d points, ends %.1f m apart" % [main.size(), main[0].distance_to(main[main.size() - 1])])
	var cut := race.road_outline(1)
	_check(_nearest(main, cut[0]) < 1.0 and _nearest(main, cut[cut.size() - 1]) < 1.0,
			"the shortcut leaves and rejoins the main road")
	var counts := {}
	for i in race.prop_count():
		counts[race.prop_kind(i)] = counts.get(race.prop_kind(i), 0) + 1
	_check(counts.get(3, 0) >= 8 and counts.get(4, 0) >= 8 and counts.get(5, 0) == 1 and counts.get(6, 0) == 1
			and counts.get(0, 0) + counts.get(1, 0) > 200, "scenery: %s" % counts)
	_check(AdaRace.COUNTDOWN == 0 and AdaRace.RACING == 1 and AdaRace.TIME_UP == 3,
			"the Phase enum's constants")
	# The car's transform: +Z of the model along its heading, Godot's columns from Ada's rows.
	race.new_race(1, 3)
	var car := race.car_transform(0)
	var heading: float = race.car_state(0)["heading"]
	_check(Vector2(car.basis.z.x, car.basis.z.z).normalized().distance_to(Vector2(sin(heading), cos(heading))) < 0.01
			and car.basis.y.y > 0.9 and car.origin.distance_to(race.car_state(0)["position"]) < 0.01,
			"car_transform's basis %s for heading %.2f" % [car.basis, heading])
	print("world: %d road points, %d shortcut points, %d props" % [main.size(), cut.size(), race.prop_count()])


static func _nearest(points: PackedVector2Array, to: Vector2) -> float:
	var best := INF
	for point in points:
		best = minf(best, point.distance_to(to))
	return best


## All six on autopilot for three laps, stepped at 60 Hz.
func _check_race() -> void:
	var checkpoints: Array[int] = []
	var laps: Array[int] = []
	var finishes: Array = []
	var on_checkpoint := func(gate: int, _left: float) -> void: checkpoints.append(gate)
	var on_lap := func(lap: int) -> void: laps.append(lap)
	var on_finished := func(place: int, time: float) -> void: finishes.append([place, time])
	race.checkpoint.connect(on_checkpoint)
	race.lap_started.connect(on_lap)
	race.finished.connect(on_finished)
	race.new_race(7, 3)
	race.set_autopilot(true)
	var start := Time.get_ticks_usec()
	var ticks := 0
	var airborne_seen := false
	while not race.all_finished and ticks < 60 * 600:
		race.step_race(1.0 / 60.0)
		airborne_seen = airborne_seen or race.car_state(ticks % race.cars)["airborne"]
		ticks += 1
	var usec := Time.get_ticks_usec() - start
	race.set_autopilot(false)
	race.checkpoint.disconnect(on_checkpoint)
	race.lap_started.disconnect(on_lap)
	race.finished.disconnect(on_finished)
	_check(race.all_finished, "after %d s, not every car finished" % (ticks / 60))
	var places := []
	var by_place := {}
	for i in race.cars:
		places.append(race.car_state(i)["place"])
		by_place[race.car_state(i)["place"]] = race.car_state(i)["finish_time"]
	places.sort()
	_check(places == [1, 2, 3, 4, 5, 6], "places %s" % [places])
	for place in range(2, 7):
		_check(by_place.get(place, 0.0) >= by_place.get(place - 1, INF), "place %d finished before place %d" %
				[place, place - 1])
	var expected: Array[int] = []
	for lap in 3:
		for gate in 8:
			expected.append(gate)
	_check(checkpoints == expected, "checkpoint said %s" % [checkpoints])
	_check(laps == [1, 2, 3], "lap_started said %s" % [laps])
	_check(finishes.size() == 1 and finishes[0][0] == race.car_state(0)["place"]
			and absf(finishes[0][1] - race.car_state(0)["finish_time"]) < 0.001, "finished said %s" % [finishes])
	_check(airborne_seen and race.longest_flight > 0.8, "the longest flight was %.2f s" % race.longest_flight)
	_check(race.shortcuts_taken >= 3, "the shortcut was taken %d times" % race.shortcuts_taken)
	_check(race.rescues <= 3, "stuck cars were put back %d times" % race.rescues)
	var times := []
	for i in race.cars:
		times.append("%.1f" % race.car_state(i)["finish_time"])
	print("race: finish times %s, places %s, flight %.2f s, drift %.2f s, %d shortcuts, %d rescues, %.3f ms a 1/60 s step" %
			[times, places, race.longest_flight, race.longest_drift, race.shortcuts_taken, race.rescues,
			usec / 1000.0 / ticks])


## The same race at 30 and at 144 frames a second ends up the same: the race steps in fixed substeps.
func _check_frame_rate() -> void:
	var runs: Array = []
	for dt in [1.0 / 30.0, 1.0 / 144.0]:
		race.new_race(3, 1)
		race.set_autopilot(true)
		_steps(25.0, dt)
		race.set_autopilot(false)
		var state := []
		for i in race.cars:
			state.append([race.car_state(i)["position"], race.car_state(i)["gates"]])
		runs.append([race.race_time, state])
	var worst := 0.0
	var gates_match := true
	for i in race.cars:
		worst = maxf(worst, runs[0][1][i][0].distance_to(runs[1][1][i][0]))
		gates_match = gates_match and runs[0][1][i][1] == runs[1][1][i][1]
	_check(absf(runs[0][0] - runs[1][0]) < 0.02 and worst < 1.0 and gates_match,
			"30 against 144 fps: clocks %.3f and %.3f, cars up to %.2f m apart" % [runs[0][0], runs[1][0], worst])
	print("frame rate: 30 and 144 fps runs end %.3f m apart" % worst)


## The gates count only in order; the clock runs out; driving the wrong way says so; reset finds the road.
func _check_rules() -> void:
	var ups := [0]
	var on_up := func() -> void: ups[0] += 1
	race.time_up.connect(on_up)
	race.new_race(5, 3)
	_steps(3.1, 1.0 / 60.0)
	_check(race.phase == AdaRace.RACING, "the countdown ended in phase %d" % race.phase)
	_drive_through(2)
	_check(race.car_state(0)["gates"] == 0, "gate 2 counted before gates 0 and 1 (%d passed)" % race.car_state(0)["gates"])
	var before := race.time_left
	_drive_through(0)
	_check(race.car_state(0)["gates"] == 1 and race.time_left > before, "gate 0: %d passed, clock %.1f then %.1f" %
			[race.car_state(0)["gates"], before, race.time_left])
	var slides := [_slide(false), _slide(true)]
	_check(slides[1] > 0.5 and slides[1] > 2.0 * slides[0], "a hard turn slid %.2f, with the handbrake %.2f" % slides)
	var gate := race.gate_transform(3)
	race.place_car(0, gate.origin.x, gate.origin.z, atan2(-gate.basis.z.x, -gate.basis.z.z))
	race.set_controls(1.0, 0.0, false)
	_steps(1.5, 1.0 / 60.0)
	_check(race.wrong_way, "driving back down the road is not the wrong way")
	race.place_car(0, 0.0, 0.0, 0.0)
	race.reset_player()
	var p: Vector3 = race.car_state(0)["position"]
	_check(_nearest(race.road_outline(0), Vector2(p.x, p.z)) < 3.0, "reset_player left the car at %s" % p)
	race.set_controls(0.0, 0.0, false)
	_steps(40.0, 1.0 / 60.0)
	_check(race.phase == AdaRace.TIME_UP and ups[0] == 1 and race.time_left == 0.0,
			"an idle player: phase %d, time_up %d times, %.1f s left" % [race.phase, ups[0], race.time_left])
	race.time_up.disconnect(on_up)


## How far sideways the player slides, at most, turning hard at speed down the start straight.
func _slide(handbrake: bool) -> float:
	var gate := race.gate_transform(0)
	race.place_car(0, gate.origin.x, gate.origin.z, atan2(gate.basis.z.x, gate.basis.z.z))
	race.set_controls(1.0, 0.0, false)
	_steps(3.0, 1.0 / 60.0)
	race.set_controls(1.0, 1.0, handbrake)
	var most := 0.0
	for i in 40:
		race.step_race(1.0 / 60.0)
		most = maxf(most, race.car_state(0)["drift"])
	race.set_controls(0.0, 0.0, false)
	return most


## Put the player 12 m before gate Number, facing through it, and drive through.
func _drive_through(number: int) -> void:
	var gate := race.gate_transform(number)
	var start := gate.origin - gate.basis.z * 12.0
	race.place_car(0, start.x, start.z, atan2(gate.basis.z.x, gate.basis.z.z))
	race.set_controls(1.0, 0.0, false)
	_steps(2.0, 1.0 / 60.0)
	race.set_controls(0.0, 0.0, false)
