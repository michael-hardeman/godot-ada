extends Node3D
## Switchback: three laps of a hilly loop against five CPU drivers. Pick the track and a class (left and right),
## then one of the class's cars (left and right to look, Enter to race); every car in the race is of that class. W/S or the arrows drive, A/D steer, Space is the handbrake (hold it into a bend to drift),
## R puts the car back on the road, Tab lets the autopilot drive, Enter starts a new race once this one is over and
## Escape goes back to the cars. Each checkpoint gate tops up the clock; let it run out and the
## race is over. Past the suburb a road leaves to the left and dives under a bridge. Downtown the road loops
## and jumps over itself: fall short and you drive the loop again. After the chicane a dirt road leaves to the
## right, behind the trees.
##
## AdaRace owns the world and the race: the terrain and road meshes, the scenery's places, the cars' physics and
## drivers, gates, laps and places. This script builds the scene from it, puts the cars where it says, reads the
## keys, and draws the HUD.
##
## Run with "-- --selftest" to race each class on autopilot faster than real time and check the race, the world
## and the rules, then quit; it prints EXAMPLE PASS. Run with "-- --demo" to watch the autopilot drive. With RECORD
## on, each race you drive is logged to recordings/ (not the autopilot's): every car's place and speed 30 times a
## second, the player's pedals, and the times the player passes each gate.

const CAR_SCALE := 1.7
const RECORD := false  # log the player's races to recordings/, for tuning the CPU drivers
## By AdaRace model number: what each car looks like and is called.
const MODEL_FILES: Array[String] = ["hatchback-sports", "sedan-sports", "race", "race-future", "suv-luxury", "van"]
const MODEL_NAMES: Array[String] = ["Hatchback", "Sedan Sport", "Racer", "Future", "SUV", "Van"]
const MODEL_BLURBS: Array[String] = [
	"Jumps off the line and darts through the bends, but runs out of breath on the straights.",
	"Good at everything, best at nothing.",
	"Fast and sure-footed, with brakes that need an early foot.",
	"A touch quicker than the Racer everywhere but the corners, where its tyres let go first.",
	"Slow to get going, but it stops on a coin and lets you brake late.",
	"Nimbler than the SUV and better off the line, but the first to run out of speed."]
## By car number. The CPU drivers get better from car 1 to car 5 (Race_Simulation.TALENT).
const RACER_NAMES: Array[String] = ["You", "Gus Gravel", "Roxy Skidmore", "Nico Redline", "Dash Calloway", "Vera Torque"]
const PODIUM_COLORS: Array[Color] = [Color(1, 0.8, 0.25), Color(0.78, 0.82, 0.88), Color(0.85, 0.55, 0.3)]
## By a model's class number (model_stats), fastest first.
const CLASS_NAMES: Array[String] = ["A", "B", "C"]
## The first car of a model on the grid keeps its own paint, and the others are painted these to tell them apart.
const TWIN_TINTS: Array[Color] = [Color(1, 0.55, 0.55), Color(0.55, 0.75, 1)]
const TRACK_NAME := "Switchback Loop"
const TRACK_BLURB := "Three laps of a hilly loop: crests that throw you into the air, a downtown street, and a dirt\nshortcut behind the trees for those who can find it."
const WHEELS: Array[String] = ["wheel-front-left", "wheel-front-right", "wheel-back-left", "wheel-back-right"]
## Scenery by AdaRace.prop_kind: tree, pine, rock, house, shop, windmill, water tower. Houses and shops have
## six models each, picked by prop_variant.
const PROP_SCENES: Array[String] = ["props/tree", "props/tree-pine", "props/rocks-large", "suburban/building-type-%s",
		"commercial/building-%s", "industrial/windmill", "industrial/water-tower"]
## Things to knock about, by AdaRace.loose_kind: cone, box, tyre.
const LOOSE_SCENES: Array[String] = ["cars/cone", "cars/box", "cars/debris-tire"]
const VARIANTS := "abcdef"
const ROAD_HALF_WIDTH := 7.0

@onready var race: AdaRace = $Race
var cars: Array[Node3D] = []
var loose: Array[Node3D] = []  # By AdaRace number, the things to knock about.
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
var standings: PanelContainer  # The player's place, between the racers just ahead and just behind.
var standing_rows: Array = []  # Its three rows, each a place, a name and a gap label.
var results: PanelContainer  # The top three, once the player's race is over.
var results_title: Label
var results_own: Label
var podium: Array = []  # By place, the name, car and time labels over its step.
var outline_main := PackedVector2Array()
var outline_cut := PackedVector2Array()
var outline_under := PackedVector2Array()
var last_time_left := 0.0
var autopilot := "--demo" in OS.get_cmdline_user_args()
var recording: FileAccess  # The race being logged.
var car_root: Node3D
var chosen_model := 1
var menu_layer: CanvasLayer
var menu_stage := ""  # "track", "car", or "" while racing.
var orbit := 0.0
var car_name: Label
var car_blurb: Label
var stat_bars: Array[ProgressBar] = []
var class_buttons: Array[Button] = []
var class_cars: Label


func _ready() -> void:
	race.process_physics_priority = -1  # Step the race before this script reads it.
	if "--selftest" in OS.get_cmdline_user_args():
		_self_test.call_deferred()
		return
	_build_world()
	car_root = Node3D.new()
	add_child(car_root)
	_build_hud()
	_build_menu()
	race.checkpoint.connect(_on_checkpoint)
	race.lap_started.connect(_on_lap)
	race.finished.connect(_on_finished)
	race.time_up.connect(func() -> void: _show_results("TIME UP"))
	if autopilot:
		chosen_model = randi() % race.models
		_start(_new_seed())
	else:
		_show_menu("track")


func _new_seed() -> int:
	return int(Time.get_unix_time_from_system()) % 100000


## A new race on the grid with the chosen car, and the cars built to match.
func _grid(seed_value: int) -> void:
	race.new_race(seed_value, 3, chosen_model)
	_build_cars()
	_place_cars()
	for node in cars + loose:
		node.reset_physics_interpolation()


func _start(seed_value: int) -> void:
	_record_start(seed_value)
	_show_menu("")
	_grid(seed_value)
	race.set_physics_process(true)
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
	for i in race.loose_count():
		var item: Node3D = _model(LOOSE_SCENES[race.loose_kind(i)]).instantiate()
		add_child(item)
		loose.append(item)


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
	for car in cars:
		car.free()
	cars.clear()
	wheels.clear()
	smoke.clear()
	var seen := {}  # By model, how many are on the grid so far.
	for i in race.cars:
		var car := Node3D.new()
		var kind: int = race.car_state(i)["model"]
		var model: Node3D = _model("cars/" + MODEL_FILES[kind]).instantiate()
		model.scale = Vector3.ONE * CAR_SCALE
		car.add_child(model)
		var found: Array[Node3D] = []
		for wheel_name in WHEELS:
			var wheel := model.find_child(wheel_name, true, false) as Node3D
			if wheel != null:
				found.append(wheel)
		wheels.append(found)
		var twin: int = seen.get(kind, 0)
		seen[kind] = twin + 1
		if twin > 0:
			for mesh: MeshInstance3D in model.find_children("*", "MeshInstance3D", true, false):
				var tint := StandardMaterial3D.new()
				tint.albedo_color = TWIN_TINTS[(twin - 1) % TWIN_TINTS.size()]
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
		car_root.add_child(car)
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
	for i in race.moved_loose():
		loose[i].transform = race.loose_transform(i)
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
	if menu_stage != "":
		_orbit(delta)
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
	_record(throttle, Input.is_key_pressed(KEY_SPACE))
	last_time_left = race.time_left  # So that at the next gate the difference is what the gate added.
	_place_cars()
	_follow(1.0 - exp(-6.0 * delta))


func _unhandled_key_input(event: InputEvent) -> void:
	var key := event as InputEventKey
	if key == null or not key.pressed or key.echo or menu_stage != "":
		return
	match key.keycode:
		KEY_ESCAPE:
			race.set_physics_process(false)
			_grid(_new_seed())
			_show_menu("car")
		KEY_R:
			race.reset_player()
		KEY_TAB:
			autopilot = not autopilot
			race.set_autopilot(autopilot)
		KEY_ENTER, KEY_KP_ENTER:
			if race.phase == AdaRace.FINISHED or race.phase == AdaRace.TIME_UP:
				_start(_new_seed())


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


## The HUD and the menu are laid out for 1280 by 720 and scale with the window; a window of another shape shows more
## at the sides or the top and bottom, so each piece is anchored to the edge it belongs to.
func _build_hud() -> void:
	var layer := CanvasLayer.new()
	add_child(layer)
	hud = _label(26, HORIZONTAL_ALIGNMENT_LEFT)
	hud.position = Vector2(24, 16)
	layer.add_child(hud)
	clock = _label(54, HORIZONTAL_ALIGNMENT_CENTER)
	layer.add_child(clock)
	clock.set_anchors_and_offsets_preset(Control.PRESET_TOP_WIDE)
	clock.offset_top = 10.0
	banner = _label(64, HORIZONTAL_ALIGNMENT_CENTER)
	banner.vertical_alignment = VERTICAL_ALIGNMENT_CENTER
	layer.add_child(banner)
	banner.set_anchors_and_offsets_preset(Control.PRESET_FULL_RECT)
	banner.offset_bottom = -60.0  # A little above the middle, clear of the car.
	minimap = Control.new()
	minimap.custom_minimum_size = Vector2(200, 200)
	minimap.draw.connect(_draw_minimap)
	layer.add_child(minimap)
	minimap.set_anchors_and_offsets_preset(Control.PRESET_BOTTOM_RIGHT, Control.PRESET_MODE_MINSIZE, 20)
	_build_standings(layer)
	_build_results(layer)
	outline_main = race.road_outline(0)
	outline_cut = race.road_outline(1)
	outline_under = race.road_outline(2)


func _dark_panel(margin: float) -> PanelContainer:
	var panel := PanelContainer.new()
	var style := StyleBoxFlat.new()
	style.bg_color = Color(0.05, 0.06, 0.09, 0.82)
	style.set_corner_radius_all(10)
	style.set_content_margin_all(margin)
	panel.add_theme_stylebox_override("panel", style)
	return panel


func _build_standings(layer: CanvasLayer) -> void:
	standings = _dark_panel(10)
	layer.add_child(standings)
	standings.position = Vector2(20, 146)
	var grid := GridContainer.new()
	grid.columns = 3
	grid.add_theme_constant_override("h_separation", 14)
	standings.add_child(grid)
	for row in 3:
		var labels: Array[Label] = []
		for width: float in [44.0, 160.0, 70.0]:
			var label := _label(26 if row == 1 else 20, HORIZONTAL_ALIGNMENT_LEFT)
			label.custom_minimum_size = Vector2(width, 0)
			label.modulate = Color(1, 0.85, 0.3) if row == 1 else Color.WHITE
			grid.add_child(label)
			labels.append(label)
		labels[2].horizontal_alignment = HORIZONTAL_ALIGNMENT_RIGHT
		standing_rows.append(labels)


## The top three on a podium, second and third either side of the first.
func _build_results(layer: CanvasLayer) -> void:
	results = _dark_panel(24)
	results.visible = false
	layer.add_child(results)
	results.set_anchors_and_offsets_preset(Control.PRESET_CENTER)
	results.grow_horizontal = Control.GROW_DIRECTION_BOTH
	results.grow_vertical = Control.GROW_DIRECTION_BOTH
	var box := VBoxContainer.new()
	box.add_theme_constant_override("separation", 14)
	results.add_child(box)
	results_title = _label(52, HORIZONTAL_ALIGNMENT_CENTER)
	box.add_child(results_title)
	var steps := HBoxContainer.new()
	steps.alignment = BoxContainer.ALIGNMENT_CENTER
	steps.add_theme_constant_override("separation", 6)
	box.add_child(steps)
	podium.resize(3)
	for place: int in [2, 1, 3]:
		var column := VBoxContainer.new()
		column.alignment = BoxContainer.ALIGNMENT_END
		column.custom_minimum_size = Vector2(210, 0)
		steps.add_child(column)
		var labels: Array[Label] = []
		for size: int in [24, 17, 20]:
			var label := _label(size, HORIZONTAL_ALIGNMENT_CENTER)
			column.add_child(label)
			labels.append(label)
		podium[place - 1] = labels
		var step := PanelContainer.new()
		var style := StyleBoxFlat.new()
		style.bg_color = PODIUM_COLORS[place - 1]
		style.corner_radius_top_left = 6
		style.corner_radius_top_right = 6
		step.add_theme_stylebox_override("panel", style)
		step.custom_minimum_size = Vector2(0, [150, 105, 75][place - 1])
		var number := _label(48, HORIZONTAL_ALIGNMENT_CENTER)
		number.text = str(place)
		number.vertical_alignment = VERTICAL_ALIGNMENT_CENTER
		step.add_child(number)
		column.add_child(step)
	results_own = _label(22, HORIZONTAL_ALIGNMENT_CENTER)
	results_own.modulate = Color(1, 0.85, 0.3)
	box.add_child(results_own)
	var hint := _label(20, HORIZONTAL_ALIGNMENT_CENTER)
	hint.text = "Enter: race again    Esc: cars"
	box.add_child(hint)


func _show_results(title: String) -> void:
	results_title.text = title
	banner_time = 0.0
	results.visible = true
	_update_results(_by_place())


## Car numbers, first place first.
func _by_place() -> Array[int]:
	var order: Array[int] = []
	order.resize(race.cars)
	for car in race.cars:
		order[race.car_state(car)["place"] - 1] = car
	return order


## Cars still racing when the player is done show the place they hold, until they finish.
func _update_results(order: Array[int]) -> void:
	for place in 3:
		var state: Dictionary = race.car_state(order[place])
		var labels: Array = podium[place]
		labels[0].text = RACER_NAMES[order[place]]
		labels[0].modulate = Color(1, 0.85, 0.3) if order[place] == 0 else Color.WHITE
		labels[1].text = MODEL_NAMES[state["model"]]
		labels[2].text = _time(state["finish_time"]) if state["finished"] else "still racing"
	var own: Dictionary = race.car_state(0)
	results_own.visible = own["place"] > 3 or not own["finished"]
	results_own.text = "You: %s of %d  %s" % [_ordinal(own["place"]), race.cars,
			_time(own["finish_time"]) if own["finished"] else "did not finish"]


func _update_standings(order: Array[int]) -> void:
	var place := order.find(0)
	var here: Vector3 = race.car_state(0)["position"]
	for row in 3:
		var at := place + row - 1
		var labels: Array = standing_rows[row]
		for label: Label in labels:
			label.text = ""
		if at < 0 or at >= order.size():
			continue
		labels[0].text = _ordinal(at + 1)
		labels[1].text = RACER_NAMES[order[at]]
		if row != 1:
			var state: Dictionary = race.car_state(order[at])
			labels[2].text = "done" if state["finished"] else "%d m" % roundi(here.distance_to(state["position"]))


func _ordinal(n: int) -> String:
	return str(n) + (["th", "st", "nd", "rd"][n] if n < 4 else "th")


func _process(delta: float) -> void:
	if hud == null or menu_stage != "":
		return
	var player: Dictionary = race.car_state(0)
	var speed: float = player["speed"] * 3.6
	hud.text = "LAP %d/%d\n%s\n%d km/h" % [player["lap"], race.laps,
			_time(player["finish_time"] if player["finished"] else race.race_time), int(speed)]
	var order := _by_place()
	standings.visible = not results.visible
	if results.visible:
		_update_results(order)
	else:
		_update_standings(order)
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


## Start a new log of the race, if recording: a CSV with a header and a row every second physics frame.
func _record_start(seed_value: int) -> void:
	if recording != null:
		recording.close()
		recording = null
	if not RECORD or autopilot or "--selftest" in OS.get_cmdline_user_args():
		return
	DirAccess.make_dir_recursive_absolute(ProjectSettings.globalize_path("res://recordings"))
	# Godot would import the logs as translations.
	FileAccess.open("res://recordings/.gdignore", FileAccess.WRITE)
	var stamp := Time.get_datetime_string_from_system().replace(":", "-")
	recording = FileAccess.open("res://recordings/%s-%s.csv" % [stamp, MODEL_NAMES[chosen_model].to_lower()],
			FileAccess.WRITE)
	var header := ["time", "throttle", "steer", "handbrake"]
	for car in race.cars:
		for field in ["x", "y", "z", "speed", "gates", "air"]:
			header.append("%s%d" % [field, car])
	recording.store_line("# car %s, seed %d" % [MODEL_NAMES[chosen_model], seed_value])
	recording.store_line(",".join(header))


func _record(throttle: float, handbrake: bool) -> void:
	if recording == null or race.phase != AdaRace.RACING or Engine.get_physics_frames() % 2 != 0:
		return
	var row := ["%.3f" % race.race_time, "%.0f" % throttle, "%.2f" % steer, "1" if handbrake else "0"]
	for car in race.cars:
		var state: Dictionary = race.car_state(car)
		var p: Vector3 = state["position"]
		row.append_array(["%.2f" % p.x, "%.2f" % p.y, "%.2f" % p.z, "%.2f" % state["speed"], str(state["gates"]),
				"1" if state["airborne"] else "0"])
	recording.store_line(",".join(row))


func _on_checkpoint(gate: int, time_left: float) -> void:
	if recording != null:
		recording.store_line("# gate %d at %.3f s" % [gate, race.race_time])
		recording.flush()
	if gate != 0:
		_announce("CHECKPOINT\n+%.1f s" % (time_left - last_time_left), 1.2)
	last_time_left = time_left


func _on_lap(lap: int) -> void:
	if lap > 1:
		_announce("FINAL LAP" if lap == race.laps else "LAP %d" % lap, 1.5)


func _on_finished(place: int, time: float) -> void:
	if recording != null:
		recording.store_line("# finished %d at %.3f s" % [place, time])
		recording.flush()
	_show_results("%s PLACE" % _ordinal(place).to_upper())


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
	var under := PackedVector2Array()
	for point in outline_under:
		under.append(to_map.call(point))
	minimap.draw_polyline(under, Color(0.75, 0.45, 0.95), 2.0)
	var next := race.gate_transform(race.next_gate).origin
	minimap.draw_circle(to_map.call(Vector2(next.x, next.z)), 5.0, Color(1, 0.85, 0.1))
	for i in range(race.cars - 1, -1, -1):
		var p: Vector3 = race.car_state(i)["position"]
		minimap.draw_circle(to_map.call(Vector2(p.x, p.z)), 5.0 if i == 0 else 3.5,
				Color.WHITE if i == 0 else Color(1, 0.35, 0.3))


# ---------------------------------------------------------------------------------------------------------------------
# The menu: the track, then the car, over the start grid with the camera circling the player's car.


func _build_menu() -> void:
	menu_layer = CanvasLayer.new()
	add_child(menu_layer)


func _show_menu(stage: String) -> void:
	menu_stage = stage
	for child in menu_layer.get_children():
		menu_layer.remove_child(child)
		child.queue_free()  # Not free: the button pressed may be one of them.
	stat_bars.clear()
	class_buttons.clear()
	for item: CanvasItem in [hud, clock, minimap, standings]:
		item.visible = stage == ""
	results.visible = false
	if stage != "":
		banner.visible = false
		race.set_physics_process(false)
		if cars.is_empty():
			_grid(_new_seed())
	match stage:
		"track":
			_track_menu()
		"car":
			_car_menu()


## A panel in the lower part of the screen, under a title, holding the menu's controls.
func _panel(title: String) -> VBoxContainer:
	var heading := _label(64, HORIZONTAL_ALIGNMENT_CENTER)
	heading.text = "SWITCHBACK"
	menu_layer.add_child(heading)
	heading.set_anchors_and_offsets_preset(Control.PRESET_TOP_WIDE)
	heading.offset_top = 40.0
	var panel := _dark_panel(22)
	menu_layer.add_child(panel)
	panel.custom_minimum_size = Vector2(700, 0)
	panel.set_anchors_and_offsets_preset(Control.PRESET_CENTER_BOTTOM)
	panel.grow_vertical = Control.GROW_DIRECTION_BEGIN
	panel.grow_horizontal = Control.GROW_DIRECTION_BOTH
	panel.offset_bottom = -24.0
	var box := VBoxContainer.new()
	box.add_theme_constant_override("separation", 12)
	panel.add_child(box)
	var caption := _label(30, HORIZONTAL_ALIGNMENT_CENTER)
	caption.text = title
	box.add_child(caption)
	return box


func _button(text: String, on_press: Callable) -> Button:
	var button := Button.new()
	button.text = text
	button.add_theme_font_size_override("font_size", 24)
	button.pressed.connect(on_press)
	return button


func _track_menu() -> void:
	var box := _panel("Choose a track")
	var track := _button(TRACK_NAME, func() -> void: _show_menu("car"))
	track.custom_minimum_size = Vector2(0, 64)
	box.add_child(track)
	var blurb := _label(18, HORIZONTAL_ALIGNMENT_CENTER)
	blurb.text = TRACK_BLURB
	box.add_child(blurb)
	var row := HBoxContainer.new()
	row.alignment = BoxContainer.ALIGNMENT_CENTER
	row.add_theme_constant_override("separation", 16)
	box.add_child(row)
	var group := ButtonGroup.new()
	for number in CLASS_NAMES.size():
		var button := _button("Class " + CLASS_NAMES[number], func() -> void: _pick_class(number))
		button.toggle_mode = true
		button.button_group = group
		button.focus_mode = Control.FOCUS_NONE  # Left and right pick; Enter stays on the track.
		button.custom_minimum_size = Vector2(150, 0)
		var chosen := StyleBoxFlat.new()
		chosen.bg_color = Color(1, 0.78, 0.2)
		chosen.set_corner_radius_all(4)
		button.add_theme_stylebox_override("pressed", chosen)
		button.add_theme_stylebox_override("hover_pressed", chosen)
		button.add_theme_color_override("font_pressed_color", Color(0.1, 0.1, 0.1))
		button.add_theme_color_override("font_hover_pressed_color", Color(0.1, 0.1, 0.1))
		row.add_child(button)
		class_buttons.append(button)
	class_cars = _label(18, HORIZONTAL_ALIGNMENT_CENTER)
	box.add_child(class_cars)
	_show_class()
	track.grab_focus.call_deferred()


func _class_of(model: int) -> int:
	return race.model_stats(model)["class"]


func _class_models(number: int) -> Array[int]:
	var models: Array[int] = []
	for model in race.models:
		if _class_of(model) == number:
			models.append(model)
	return models


func _show_class() -> void:
	var number := _class_of(chosen_model)
	class_buttons[number].button_pressed = true
	var names: Array[String] = []
	for model in _class_models(number):
		names.append(MODEL_NAMES[model])
	class_cars.text = " or ".join(names)


## Race in class Number: the first of its cars, unless one is chosen already.
func _pick_class(number: int) -> void:
	if number != _class_of(chosen_model):
		chosen_model = _class_models(number)[0]
		_grid(_new_seed())
	_show_class()


func _car_menu() -> void:
	var box := _panel("Choose a class %s car" % CLASS_NAMES[_class_of(chosen_model)])
	var row := HBoxContainer.new()
	row.add_theme_constant_override("separation", 16)
	box.add_child(row)
	row.add_child(_button("  <  ", func() -> void: _pick(-1)))
	var middle := VBoxContainer.new()
	middle.size_flags_horizontal = Control.SIZE_EXPAND_FILL
	row.add_child(middle)
	row.add_child(_button("  >  ", func() -> void: _pick(1)))
	car_name = _label(34, HORIZONTAL_ALIGNMENT_CENTER)
	middle.add_child(car_name)
	car_blurb = _label(17, HORIZONTAL_ALIGNMENT_CENTER)
	car_blurb.autowrap_mode = TextServer.AUTOWRAP_WORD_SMART
	car_blurb.custom_minimum_size = Vector2(480, 48)
	middle.add_child(car_blurb)
	var grid := GridContainer.new()
	grid.columns = 2
	grid.add_theme_constant_override("h_separation", 14)
	middle.add_child(grid)
	for stat in ["Acceleration", "Top speed", "Handling", "Braking"]:
		var label := _label(18, HORIZONTAL_ALIGNMENT_RIGHT)
		label.text = stat
		grid.add_child(label)
		var bar := ProgressBar.new()
		bar.show_percentage = false
		bar.custom_minimum_size = Vector2(300, 18)
		bar.size_flags_vertical = Control.SIZE_SHRINK_CENTER
		var fill := StyleBoxFlat.new()
		fill.bg_color = Color(1, 0.78, 0.2)
		fill.set_corner_radius_all(4)
		bar.add_theme_stylebox_override("fill", fill)
		grid.add_child(bar)
		stat_bars.append(bar)
	var buttons := HBoxContainer.new()
	buttons.alignment = BoxContainer.ALIGNMENT_CENTER
	buttons.add_theme_constant_override("separation", 20)
	box.add_child(buttons)
	buttons.add_child(_button("Back", func() -> void: _show_menu("track")))
	var go := _button("  Race!  ", func() -> void: _start(_new_seed()))
	buttons.add_child(go)
	go.grab_focus.call_deferred()
	_show_car()


## The four bars, each scaled from the weakest car (a quarter full) to the strongest (full).
func _car_scores(model: int) -> Array[float]:
	var stats: Dictionary = race.model_stats(model)
	return [stats["engine"], stats["cruise"], (stats["grip"] + stats["steering"]) / 2.0, stats["brakes"]]


func _show_car() -> void:
	car_name.text = "< %s >" % MODEL_NAMES[chosen_model]
	car_blurb.text = MODEL_BLURBS[chosen_model]
	var scores := _car_scores(chosen_model)
	for stat in stat_bars.size():
		var low := INF
		var high := -INF
		for model in race.models:
			low = minf(low, _car_scores(model)[stat])
			high = maxf(high, _car_scores(model)[stat])
		stat_bars[stat].value = 25.0 + 75.0 * (scores[stat] - low) / maxf(high - low, 0.001)


func _pick(step: int) -> void:
	var models := _class_models(_class_of(chosen_model))
	chosen_model = models[posmod(models.find(chosen_model) + step, models.size())]
	_grid(_new_seed())
	_show_car()


func _input(event: InputEvent) -> void:
	var key := event as InputEventKey
	if key == null or not key.pressed or key.echo:
		return
	if menu_stage == "track":
		var step := 0
		match key.keycode:
			KEY_LEFT, KEY_A:
				step = -1
			KEY_RIGHT, KEY_D:
				step = 1
			_:
				return
		_pick_class(posmod(_class_of(chosen_model) + step, CLASS_NAMES.size()))
		get_viewport().set_input_as_handled()
	elif menu_stage == "car":
		match key.keycode:
			KEY_LEFT, KEY_A:
				_pick(-1)
			KEY_RIGHT, KEY_D:
				_pick(1)
			KEY_ESCAPE:
				_show_menu("track")
			_:
				return
		get_viewport().set_input_as_handled()


## Circle the player's car on the grid.
func _orbit(delta: float) -> void:
	orbit += delta * 0.35
	var car := race.car_transform(0)
	var offset := Vector3(sin(orbit) * 9.0, 3.2, cos(orbit) * 9.0)
	camera.position = car.origin + offset
	camera.look_at(car.origin - Vector3.UP * 2.2)  # Below the car, so it shows above the menu.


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
	_check_classes()
	for model in [1, 3, 5]:  # One of each class.
		_check_race(model)
	_check_cars()
	_check_loose()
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
	# Every road triangle faces the way its normal points (up, but for the bridge's sides and underside):
	# Godot's front faces wind clockwise seen from the front.
	var road_normals: PackedVector3Array = road[Mesh.ARRAY_NORMAL]
	var down := 0
	var underneath := 0
	for t in range(0, road_indices.size(), 3):
		var a := road_vertices[road_indices[t]]
		var front := -(road_vertices[road_indices[t + 1]] - a).cross(road_vertices[road_indices[t + 2]] - a)
		if front.dot(road_normals[road_indices[t]]) < 0.0:
			down += 1
		if road_normals[road_indices[t]].y < -0.9:
			underneath += 1
	_check(down == 0, "%d road triangles face away from their normals" % down)
	_check(underneath >= 10, "the bridge has %d triangles underneath" % underneath)
	var main := race.road_outline(0)
	_check(main.size() > 400 and main[0].distance_to(main[main.size() - 1]) < 4.0,
			"the main road: %d points, ends %.1f m apart" % [main.size(), main[0].distance_to(main[main.size() - 1])])
	var cut := race.road_outline(1)
	_check(_nearest(main, cut[0]) < 3.0 and _nearest(main, cut[cut.size() - 1]) < 3.0,
			"the shortcut leaves and rejoins the main road")
	var under := race.road_outline(2)
	# It starts across a gully from the main road, reached by jumping a crest, and rejoins the main road.
	_check(under.size() > 25 and _nearest(main, under[0]) > 15.0 and _nearest(main, under[under.size() - 1]) < 3.0,
			"the underpass starts %.1f m from the main road and rejoins it %.1f m away"
			% [_nearest(main, under[0]), _nearest(main, under[under.size() - 1])])
	# Between them a gully, below both roads, so a car must jump across.
	var mouth := under[4]
	var beside := main[0]
	for point in main:
		if point.distance_to(mouth) < beside.distance_to(mouth):
			beside = point
	var gap := (mouth + beside) / 2.0
	var dip := minf(race.ground_height(mouth.x, mouth.y), race.ground_height(beside.x, beside.y)) - race.ground_height(gap.x, gap.y)
	_check(dip > 1.5, "the ground between the underpass's start and the main road is %.1f m below the lower" % dip)
	var counts := {}
	for i in race.prop_count():
		counts[race.prop_kind(i)] = counts.get(race.prop_kind(i), 0) + 1
	_check(counts.get(3, 0) >= 8 and counts.get(4, 0) >= 8 and counts.get(5, 0) == 1 and counts.get(6, 0) == 1
			and counts.get(0, 0) + counts.get(1, 0) > 200, "scenery: %s" % counts)
	_check(AdaRace.COUNTDOWN == 0 and AdaRace.RACING == 1 and AdaRace.TIME_UP == 3,
			"the Phase enum's constants")
	# The car's transform: +Z of the model along its heading, Godot's columns from Ada's rows.
	race.new_race(1, 3, 1)
	var car := race.car_transform(0)
	var heading: float = race.car_state(0)["heading"]
	_check(Vector2(car.basis.z.x, car.basis.z.z).normalized().distance_to(Vector2(sin(heading), cos(heading))) < 0.01
			and car.basis.y.y > 0.9 and car.origin.distance_to(race.car_state(0)["position"]) < 0.01,
			"car_transform's basis %s for heading %.2f" % [car.basis, heading])
	print("world: %d road points, %d shortcut points, %d props" % [main.size(), cut.size(), race.prop_count()])


## How far To is left of the closed line through Points (seen going from each point to the next), negative if right.
static func _left_of(points: PackedVector2Array, to: Vector2) -> float:
	var best := 0
	for i in points.size():
		if points[i].distance_squared_to(to) < points[best].distance_squared_to(to):
			best = i
	var along := (points[(best + 1) % points.size()] - points[best]).normalized()
	# Seen from above with x right and z down the screen, the left of a direction (x, z) is (z, -x).
	return (to - points[best]).dot(Vector2(along.y, -along.x))


static func _nearest(points: PackedVector2Array, to: Vector2) -> float:
	var best := INF
	for point in points:
		best = minf(best, point.distance_to(to))
	return best


## Whatever the player drives, the whole grid is of its class, three of each of the class's two models.
func _check_classes() -> void:
	var classes := []
	for model in race.models:
		classes.append(_class_of(model))
		race.new_race(1, 3, model)
		var counts := {}
		for i in race.cars:
			var kind: int = race.car_state(i)["model"]
			counts[kind] = counts.get(kind, 0) + 1
			_check(_class_of(kind) == _class_of(model), "a race in model %d has a model %d" % [model, kind])
		_check(race.car_state(0)["model"] == model and counts.values() == [3, 3], "the grid for model %d: %s" % [model, counts])
	# By model: hatchback, sedan, racer, future, SUV, van.
	_check(classes == [1, 1, 0, 0, 2, 2], "classes by model: %s" % [classes])


## All six on autopilot for three laps, stepped at 60 Hz, the player in Model.
func _check_race(model: int) -> void:
	var checkpoints: Array[int] = []
	var laps: Array[int] = []
	var finishes: Array = []
	var on_checkpoint := func(gate: int, _left: float) -> void: checkpoints.append(gate)
	var on_lap := func(lap: int) -> void: laps.append(lap)
	var on_finished := func(place: int, time: float) -> void: finishes.append([place, time])
	race.checkpoint.connect(on_checkpoint)
	race.lap_started.connect(on_lap)
	race.finished.connect(on_finished)
	race.new_race(7, 3, model)
	race.set_autopilot(true)
	var start := Time.get_ticks_usec()
	var ticks := 0
	var airborne_seen := false
	var main_road := race.road_outline(0)
	var lines: Array[float] = []  # Per CPU car, its mean distance left of the middle of the main road,
	var samples: Array[int] = []  # over this many samples.
	lines.resize(race.cars)
	samples.resize(race.cars)
	var last_places := []
	var passes := 0
	var wrong_ways: Array[Vector3] = []  # Where the player, on autopilot, was told it drove the wrong way.
	while not race.all_finished and ticks < 60 * 600:
		race.step_race(1.0 / 60.0)
		airborne_seen = airborne_seen or race.car_state(ticks % race.cars)["airborne"]
		ticks += 1
		if race.wrong_way and (wrong_ways.is_empty() or wrong_ways.back().distance_to(race.car_state(0)["position"]) > 20.0):
			wrong_ways.append(race.car_state(0)["position"])
		if ticks % 30 == 0 and race.phase == AdaRace.RACING:
			var places := []
			for i in race.cars:
				var state: Dictionary = race.car_state(i)
				places.append(state["place"])
				var p: Vector3 = state["position"]
				var off := _left_of(main_road, Vector2(p.x, p.z))
				if i > 0 and absf(off) < 8.0 and not state["airborne"]:
					lines[i] += off
					samples[i] += 1
			if not last_places.is_empty():
				for i in race.cars:
					if places[i] < last_places[i]:
						passes += 1
			last_places = places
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
	_check(race.underpasses_taken >= 1, "the underpass was taken %d times" % race.underpasses_taken)
	_check(race.jumps_made >= 3 * race.cars - 1 and race.jumps_missed == 0,
			"the downtown jump was made %d times and missed %d" % [race.jumps_made, race.jumps_missed])
	_check(race.bridge_over >= 1 and race.bridge_under >= 1 and race.bridge_strays == 0,
			"the bridge was driven over %d times, under %d, and %d cars were neither" %
			[race.bridge_over, race.bridge_under, race.bridge_strays])
	_check(race.rescues <= 3, "stuck cars were put back %d times" % race.rescues)
	var means := []
	for i in range(1, race.cars):
		means.append(snappedf(lines[i] / maxi(samples[i], 1), 0.01))
	_check(means.max() - means.min() > 1.5, "the CPU drivers keep to the same line: %s m left of the middle" % [means])
	_check(passes >= 15, "only %d passes in the race" % passes)
	_check(wrong_ways.is_empty(), "the autopilot was told it drove the wrong way at %s" % [wrong_ways])
	var times := []
	var fastest_cpu := INF
	for i in race.cars:
		times.append("%.1f" % race.car_state(i)["finish_time"])
		if i > 0:
			fastest_cpu = minf(fastest_cpu, race.car_state(i)["finish_time"])
	# The fastest CPU driver laps about as fast as a good player: 60 to 62 s a lap in class A or B, and the standing
	# start; class C is slower.
	_check(fastest_cpu < (205.0 if _class_of(model) == 2 else 190.0), "the fastest CPU driver took %.1f s for three laps" % fastest_cpu)
	print("class %s race: finish times %s, places %s, flight %.2f s, drift %.2f s, %d shortcuts, %d underpasses, %d jumps, %d rescues, %.3f ms a 1/60 s step" %
			[CLASS_NAMES[_class_of(model)], times, places, race.longest_flight, race.longest_drift, race.shortcuts_taken, race.underpasses_taken, race.jumps_made, race.rescues,
			usec / 1000.0 / ticks])
	print("race: %d passes, the CPU drivers' mean distance left of the middle %s m" % [passes, means])


## Each car drives as its stats say, on the start straight: its speed after 2 s flat out from a standstill, then how
## fast it slows on the brakes (m/s each second, over 0.3 s; well inside the 8 s on the clock).
func _check_cars() -> void:
	var pull := []
	var stop := []
	for model in race.models:
		race.new_race(5, 3, model)
		_steps(3.1, 1.0 / 60.0)
		var gate := race.gate_transform(0)
		race.place_car(0, gate.origin.x, gate.origin.z, atan2(gate.basis.z.x, gate.basis.z.z))
		race.set_controls(1.0, 0.0, false)
		_steps(2.0, 1.0 / 60.0)
		var before: float = race.car_state(0)["speed"]
		pull.append(snappedf(before, 0.1))
		race.set_controls(-1.0, 0.0, false)
		_steps(0.3, 1.0 / 60.0)
		stop.append(snappedf((before - race.car_state(0)["speed"]) / 0.3, 0.1))
		race.set_controls(0.0, 0.0, false)
	# By model: hatchback, sedan, racer, future, SUV, van.
	_check(pull[3] > pull[2] and pull[2] > pull[1] and pull[0] > pull[1] and pull[1] > pull[5]
			and pull[5] > pull[4],
			"speed after 2 s by model: %s" % [pull])
	_check(stop[4] > stop[1] and stop[1] > stop[2], "braking by model: %s" % [stop])
	var cruise := []
	for model in race.models:
		cruise.append(snappedf(race.model_stats(model)["cruise"], 0.1))
	_check(cruise[3] > cruise[2] and cruise[2] > cruise[1] and cruise[1] > cruise[0]
			and cruise[1] > cruise[4] and cruise[4] > cruise[5], "cruise speeds by model: %s" % [cruise])
	print("cars: speed after 2 s %s m/s, braking %s m/s², cruise %s m/s" % [pull, stop, cruise])
	# A car parked on the bridge stays on its deck, over the underpass's road in the cutting below.
	var main := race.road_outline(0)
	var under := race.road_outline(2)
	var best := 12  # Clear of the ends, which run beside the main road.
	for i in range(12, under.size() - 12):
		if _nearest(main, under[i]) < _nearest(main, under[best]):
			best = i
	race.place_car(0, under[best].x, under[best].y, 0.0)
	_steps(1.0, 1.0 / 60.0)
	var parked: Vector3 = race.car_state(0)["position"]
	var floor := race.ground_height(parked.x, parked.z)
	_check(parked.y > floor + 5.0, "a car parked on the bridge sits %.1f m over the road under it" % (parked.y - floor))
	# The road over the bridge and its approaches is as high at its edges as in its middle, with no holes or bumps.
	var over := 0
	for i in main.size():
		if main[i].distance_to(under[best]) < main[over].distance_to(under[best]):
			over = i
	var bump := 0.0
	for i in range(over - 15, over + 15):
		var side := (main[i + 1] - main[i - 1]).normalized().orthogonal()
		race.place_car(0, main[i].x, main[i].y, 0.0)
		var middle: float = race.car_state(0)["position"].y
		for off in [-6.5, -4.0, 4.0, 6.5]:
			var at: Vector2 = main[i] + side * off
			race.place_car(0, at.x, at.y, 0.0)
			bump = maxf(bump, absf(race.car_state(0)["position"].y - middle))
	_check(bump < 0.3, "the road over the bridge is up to %.2f m out of level" % bump)
	# Houses have walls and roofs: a car dropped over one lands on its roof, and one driven at its front stops at it.
	var house := Transform3D()
	for i in race.prop_count():
		if race.prop_kind(i) == 3:
			house = race.prop_transform(i)
			break
	race.drop_car(0, house.origin + Vector3(0, 25, 0))
	_steps(2.0, 1.0 / 60.0)
	var on_roof: float = race.car_state(0)["position"].y - house.origin.y
	var front := house.basis.z.normalized()
	var start := house.origin + front * 20.0
	race.place_car(0, start.x, start.z, atan2(-front.x, -front.z))
	race.set_controls(1.0, 0.0, false)
	_steps(3.0, 1.0 / 60.0)
	race.set_controls(0.0, 0.0, false)
	var short: float = (race.car_state(0)["position"] - house.origin).dot(front)
	_check(on_roof > 5.0 and short > 3.0,
			"a car dropped on a house stops %.1f m over its base, and one driven at it %.1f m in front of its middle" % [on_roof, short])
	print("cars: on a house's roof %.1f m up, stopped %.1f m from its middle by its front wall" % [on_roof, short])


## The things to knock about stand still until hit, then fly, and settle on the ground; a new race puts them back.
func _check_loose() -> void:
	race.new_race(5, 3, 4)
	_steps(3.1, 1.0 / 60.0)
	var count: int = race.loose_count()
	_check(race.moved_loose().size() == count, "a new race does not say that everything moved")
	var by_kind := [0, 0, 0]
	var start: Array[Transform3D] = []
	for i in count:
		by_kind[race.loose_kind(i)] += 1
		start.append(race.loose_transform(i))
	_check(by_kind[0] >= 20 and by_kind[1] == 15 and by_kind[2] == 81, "cones, boxes and tyres: %s" % [by_kind])
	_steps(0.5, 1.0 / 60.0)
	_check(race.moved_loose().is_empty(), "some moved with no car near")
	# At the middle of the box wall, along the underpass.
	var box := by_kind[0] as int
	while race.loose_kind(box) != 1:
		box += 1
	var middle := (start[box].origin + start[box + 5].origin) / 2.0
	var ahead := start[box].basis.z.normalized()
	for item: Array in [[1, box, middle, ahead], [0, 0, (start[0].origin + start[5].origin) / 2.0, start[0].basis.z.normalized()]]:
		var from: Vector3 = item[2] - item[3] * 14.0
		race.place_car(0, from.x, from.z, atan2(item[3].x, item[3].z))
		race.set_controls(1.0, 0.0, false)
		_steps(2.5, 1.0 / 60.0)
		race.set_controls(-1.0, 0.0, false)
		_steps(1.0, 1.0 / 60.0)
		race.set_controls(0.0, 0.0, false)
	var far := 0.0
	var hit: PackedInt32Array = race.moved_loose()
	for i in hit:
		far = maxf(far, race.loose_transform(i).origin.distance_to(start[i].origin))
	_check(hit.size() >= 10 and far > 5.0, "a car through the boxes and cones moved %d, up to %.1f m" % [hit.size(), far])
	_steps(20.0, 1.0 / 60.0)
	race.moved_loose()
	_steps(0.5, 1.0 / 60.0)
	_check(race.moved_loose().size() <= 2, "%d are still moving 20 s later" % race.moved_loose().size())
	var sunk := 0.0
	for i in count:
		var at: Vector3 = race.loose_transform(i).origin
		sunk = maxf(sunk, race.ground_height(at.x, at.z) - at.y)
	_check(sunk < 0.5, "one lies %.2f m under the ground" % sunk)
	race.new_race(5, 3, 4)
	_check(race.loose_transform(box).is_equal_approx(start[box]), "a new race leaves the boxes where they fell")
	print("loose: %s cones, boxes and tyres; a car moved %d, up to %.1f m" % [by_kind, hit.size(), far])


## The same race at 30 and at 144 frames a second ends up the same: the race steps in fixed substeps.
func _check_frame_rate() -> void:
	var runs: Array = []
	for dt in [1.0 / 30.0, 1.0 / 144.0]:
		race.new_race(3, 1, 1)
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
	race.new_race(5, 3, 1)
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
