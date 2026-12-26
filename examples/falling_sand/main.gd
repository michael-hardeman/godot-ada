extends Control
## The falling-sand UI: paint with the mouse, pick a material, compare Ada's step with the same rules in GDScript.
## Run with -- --selftest to check that the Ada and GDScript simulations agree, then quit; with -- --benchmark to time
## them on the starting scene at three world sizes.

const SandReference = preload("res://reference.gd")

const MATERIALS := {"Sand": SandReference.SAND, "Water": SandReference.WATER, "Oil": SandReference.OIL,
		"Wood": SandReference.WOOD, "Wall": SandReference.WALL, "Fire": SandReference.FIRE}

@onready var sandbox: AdaSandbox = $Sandbox
var brush := SandReference.SAND
var radius := 6
var stats: Label
var comparison: Label
var hud: PanelContainer


func _ready() -> void:
	if "--selftest" in OS.get_cmdline_user_args():
		_self_test()
		return
	if "--benchmark" in OS.get_cmdline_user_args():
		_benchmark()
		return
	theme = Theme.new()
	var font := FontFile.new()  # Loaded at run time: a fresh checkout has no imported copy.
	font.load_dynamic_font("res://assets/kenvector_future.ttf")
	theme.default_font = font
	theme.default_font_size = 14
	_build_hud()
	_scene_start()


func _build_hud() -> void:
	hud = PanelContainer.new()
	hud.position = Vector2(10, 10)
	add_child(hud)
	var rows := VBoxContainer.new()
	hud.add_child(rows)
	var title := Label.new()
	title.text = "Falling sand - simulated in Ada"
	rows.add_child(title)
	var buttons := HBoxContainer.new()
	rows.add_child(buttons)
	var group := ButtonGroup.new()
	for name in MATERIALS:
		var button := Button.new()
		button.text = name
		button.toggle_mode = true
		button.button_group = group
		button.button_pressed = MATERIALS[name] == brush
		button.pressed.connect(func() -> void: brush = MATERIALS[name])
		buttons.add_child(button)
	var size_row := HBoxContainer.new()
	rows.add_child(size_row)
	var size_label := Label.new()
	size_label.text = "Brush"
	size_row.add_child(size_label)
	var slider := HSlider.new()
	slider.min_value = 1
	slider.max_value = 30
	slider.value = radius
	slider.custom_minimum_size = Vector2(160, 0)
	slider.value_changed.connect(func(value: float) -> void: radius = int(value))
	size_row.add_child(slider)
	var actions := HBoxContainer.new()
	rows.add_child(actions)
	for action in [["Clear", _clear], ["Pause", func() -> void: sandbox.paused = not sandbox.paused],
			["Compare with GDScript", _compare]]:
		var button := Button.new()
		button.text = action[0]
		button.pressed.connect(action[1])
		actions.add_child(button)
	stats = Label.new()
	rows.add_child(stats)
	comparison = Label.new()
	comparison.text = "Left: paint   Right: erase"
	rows.add_child(comparison)


## A little world to start from: a floor, a wooden shelf with oil on it, sand and water above.
func _scene_start() -> void:
	var w: int = sandbox.world_width
	var h: int = sandbox.world_height
	for x in range(0, w, 4):
		sandbox.paint(x, h - 2, 3, SandReference.WALL)
	for x in range(w / 2 - 60, w / 2 + 60, 3):
		sandbox.paint(x, h - 90, 2, SandReference.WOOD)
	sandbox.paint(w / 2, h - 100, 12, SandReference.OIL)
	sandbox.paint(w / 2, h - 94, 2, SandReference.FIRE)
	sandbox.paint(w / 4, 60, 30, SandReference.SAND)
	sandbox.paint(3 * w / 4, 60, 30, SandReference.WATER)


func _clear() -> void:
	sandbox.reset(sandbox.world_width, sandbox.world_height, Time.get_ticks_usec())


## Painting is on the physics tick, as the stepping is, so a brush lays down as much per second at any frame rate.
func _physics_process(_delta: float) -> void:
	if stats == null:
		return
	var buttons := Input.get_mouse_button_mask()
	if buttons != 0 and not hud.get_global_rect().has_point(get_global_mouse_position()):
		var cell := sandbox.get_local_mouse_position() / sandbox.size \
				* Vector2(sandbox.world_width, sandbox.world_height)
		var kind := brush if buttons & MOUSE_BUTTON_MASK_LEFT else SandReference.EMPTY
		sandbox.paint(int(cell.x), int(cell.y), radius, kind)


func _process(_delta: float) -> void:
	if stats == null:
		return
	stats.text = "%d fps   Ada step: %.2f ms   %dx%d cells" % [Engine.get_frames_per_second(),
			sandbox.step_usec / 1000.0 / sandbox.steps_per_tick, sandbox.world_width, sandbox.world_height]


## Time three steps of the current world in Ada and in GDScript.
func _compare() -> void:
	var reference := SandReference.new(sandbox.world_width, sandbox.world_height, 1)
	reference.cells = sandbox.get_cells()
	reference.life = sandbox.get_lives()
	var start := Time.get_ticks_usec()
	for i in 3:
		reference.step()
	var gdscript := (Time.get_ticks_usec() - start) / 3000.0
	start = Time.get_ticks_usec()
	for i in 3:
		sandbox.step_world()
	var ada := (Time.get_ticks_usec() - start) / 3000.0
	comparison.text = "Per step: Ada %.2f ms, GDScript %.1f ms (%.0fx)" % [ada, gdscript, gdscript / maxf(ada, 0.001)]


## The same world in Ada and in GDScript, step by step: the grids must stay identical, and sand and water must not
## appear or vanish.
func _self_test() -> void:
	var failures: Array[String] = []
	var w := 160
	var h := 90
	sandbox.paused = true
	sandbox.reset(w, h, 12345)
	var reference := SandReference.new(w, h, 12345)
	var strokes := []
	for x in range(0, w, 3):
		strokes.append([x, h - 1, 2, SandReference.WALL])
	strokes += [[40, 20, 12, SandReference.SAND],
			[110, 25, 12, SandReference.WATER], [80, 60, 8, SandReference.WOOD], [80, 50, 6, SandReference.OIL],
			[76, 66, 3, SandReference.FIRE], [130, 70, 5, SandReference.SAND], [20, 80, 6, SandReference.OIL],
			[20, 62, 6, SandReference.WATER]]
	for s in strokes:
		sandbox.paint(s[0], s[1], s[2], s[3])
		reference.paint(s[0], s[1], s[2], s[3])
	var sand: int = sandbox.count(SandReference.SAND)
	var water: int = sandbox.count(SandReference.WATER)
	var wood: int = sandbox.count(SandReference.WOOD)
	var smoke_seen := false
	for i in 400:
		sandbox.step_world()
		reference.step()
		if sandbox.get_cells() != reference.cells or sandbox.get_lives() != reference.life:
			failures.append("the Ada and GDScript worlds differ after step %d" % (i + 1))
			break
		smoke_seen = smoke_seen or sandbox.count(SandReference.SMOKE) > 0
	if sandbox.count(SandReference.SAND) != sand:
		failures.append("sand went from %d to %d" % [sand, sandbox.count(SandReference.SAND)])
	if sandbox.count(SandReference.WATER) != water:
		failures.append("water went from %d to %d" % [water, sandbox.count(SandReference.WATER)])
	if not smoke_seen or sandbox.count(SandReference.WOOD) >= wood:
		failures.append("the fire burned nothing")
	if sand == 0 or water == 0:
		failures.append("the strokes painted nothing")
	for failure in failures:
		print("EXAMPLE FAIL: ", failure)
	print("EXAMPLE PASS" if failures.is_empty() else "EXAMPLE FAIL")
	get_tree().quit(0 if failures.is_empty() else 1)


## The starting scene, settled for 30 steps, then 10 steps timed in Ada and in GDScript from the same cells.
func _benchmark() -> void:
	sandbox.paused = true
	print("world | Ada step | GDScript step | GDScript/Ada")
	for world in [Vector2i(320, 180), Vector2i(640, 360), Vector2i(1280, 720)]:
		sandbox.reset(world.x, world.y, 1)
		_scene_start()
		for i in 30:
			sandbox.step_world()
		var reference := SandReference.new(world.x, world.y, 1)
		reference.cells = sandbox.get_cells()
		reference.life = sandbox.get_lives()
		var start := Time.get_ticks_usec()
		for i in 10:
			sandbox.step_world()
		var ada := (Time.get_ticks_usec() - start) / 10000.0
		start = Time.get_ticks_usec()
		for i in 10:
			reference.step()
		var gdscript := (Time.get_ticks_usec() - start) / 10000.0
		print("%dx%d | %.2f ms | %.1f ms | %.0fx" % [world.x, world.y, ada, gdscript, gdscript / ada])
	get_tree().quit()
