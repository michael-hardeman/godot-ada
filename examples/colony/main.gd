extends Control
## The colony's screen: a sidebar of tools and figures beside the map. The simulation, the tile map's cells and the
## workers are all AdaColony's; this script draws the tile atlas, turns clicks into build and demolish calls, and
## saves and loads through the state property.
##
## Run with "-- --selftest" to build a production chain through the Ada methods, run it for ten minutes of game time
## and check the books, then save, load and compare. It prints EXAMPLE PASS. Run with "-- --demo" to start with that
## chain built and three minutes in.

const TILE := 16
const SAVE_PATH := "user://colony.save"
const TOOLS: Array[String] = ["Road", "Belt", "Lumber_Camp", "Mine", "Sawmill", "Smelter", "Workshop", "Market",
		"Stockpile", "House", "Demolish"]
const KEYS: Array[String] = ["Q", "W", "E", "A", "S", "D", "F", "G", "Z", "X", "C"]
const ARROWS: Array[String] = ["↑", "→", "↓", "←"]
const GOODS: Array[String] = ["log", "ore", "plank", "iron", "tool"]
const HELP := "Left click: build (drag for roads and belts)   Right click: demolish   R: turn belts\n" \
		+ "Space: pause   1-4: speed   F5: save   F9: load"

@onready var colony: AdaColony = $Field/Colony
@onready var field: Node2D = $Field
@onready var cursor: Node2D = $Field/Cursor

var tool := "Road"
var facing := 1  # east
var hover := Vector2i(-1, -1)
var message := ""
var buttons: Dictionary[String, Button] = {}
var figures: Label
var info: Label
var tools_sold := 0


func _ready() -> void:
	var tiles := _make_tileset()
	$Field/Ground.tile_set = tiles
	$Field/Built.tile_set = tiles
	colony.new_colony(int(Time.get_unix_time_from_system()) % 100000)
	colony.attach($Field/Ground, $Field/Built)
	colony.tools_sold.connect(func(count: int) -> void: tools_sold = count)
	cursor.draw.connect(_draw_cursor)
	_make_sidebar()
	if "--selftest" in OS.get_cmdline_user_args():
		_selftest.call_deferred()
	elif "--demo" in OS.get_cmdline_user_args():
		_demo()


# ---------------------------------------------------------------------------------------------------------------------
# The tile atlas, drawn pixel by pixel: terrains in row 0 (in AdaColony's order), road and the four belts in row 1,
# buildings in row 2. Each tile gets its own random speckle from a fixed seed, so the art is the same every run.

var _art := RandomNumberGenerator.new()


func _make_tileset() -> TileSet:
	_art.seed = 2024
	var image := Image.create_empty(TILE * 8, TILE * 3, false, Image.FORMAT_RGBA8)
	var terrain_painters: Array[Callable] = [_grass, _forest, _stump, _ore, _rock, _water]
	for i in terrain_painters.size():
		terrain_painters[i].call(image, i * TILE, 0)
	_road(image, 0, TILE)
	for d in 4:
		_belt(image, (d + 1) * TILE, TILE, d)
	var building_painters: Array[Callable] = [_lumber, _mine, _sawmill, _smelter, _workshop, _market, _stockpile,
			_house]
	for i in building_painters.size():
		building_painters[i].call(image, i * TILE, 2 * TILE)
	var source := TileSetAtlasSource.new()
	source.texture = ImageTexture.create_from_image(image)
	source.texture_region_size = Vector2i(TILE, TILE)
	for i in terrain_painters.size():
		source.create_tile(Vector2i(i, 0))
	for i in 5:
		source.create_tile(Vector2i(i, 1))
	for i in building_painters.size():
		source.create_tile(Vector2i(i, 2))
	var tiles := TileSet.new()
	tiles.tile_size = Vector2i(TILE, TILE)
	tiles.add_source(source, 0)
	return tiles


func _fill(image: Image, x: int, y: int, w: int, h: int, color: Color) -> void:
	image.fill_rect(Rect2i(x, y, w, h), color)


func _speckle(image: Image, x: int, y: int, base: Color, spread: float) -> void:
	for py in TILE:
		for px in TILE:
			image.set_pixel(x + px, y + py, base.lightened(_art.randf_range(-spread, spread)) \
					if _art.randf() < 0.5 else base.darkened(_art.randf_range(0.0, spread)))


func _disc(image: Image, cx: float, cy: float, r: float, color: Color) -> void:
	for py in range(int(cy - r), int(cy + r) + 1):
		for px in range(int(cx - r), int(cx + r) + 1):
			if Vector2(px + 0.5, py + 0.5).distance_to(Vector2(cx, cy)) <= r:
				image.set_pixel(px, py, color)


func _grass(image: Image, x: int, y: int) -> void:
	_speckle(image, x, y, Color(0.33, 0.6, 0.28), 0.08)


func _forest(image: Image, x: int, y: int) -> void:
	_grass(image, x, y)
	_fill(image, x + 7, y + 10, 2, 5, Color(0.4, 0.26, 0.12))
	_disc(image, x + 8, y + 7, 6.0, Color(0.13, 0.38, 0.17))
	_disc(image, x + 7, y + 6, 3.5, Color(0.2, 0.5, 0.22))


func _stump(image: Image, x: int, y: int) -> void:
	_grass(image, x, y)
	_disc(image, x + 8, y + 9, 3.0, Color(0.45, 0.3, 0.15))
	_disc(image, x + 8, y + 9, 1.5, Color(0.7, 0.55, 0.32))


func _ore(image: Image, x: int, y: int) -> void:
	_speckle(image, x, y, Color(0.45, 0.42, 0.4), 0.1)
	for i in 6:
		_fill(image, x + _art.randi_range(1, 13), y + _art.randi_range(1, 13), 2, 2, Color(0.85, 0.5, 0.25))


func _rock(image: Image, x: int, y: int) -> void:
	_speckle(image, x, y, Color(0.3, 0.3, 0.32), 0.12)
	_fill(image, x + 2, y + 3, 6, 4, Color(0.42, 0.42, 0.45))
	_fill(image, x + 8, y + 9, 6, 5, Color(0.38, 0.38, 0.4))


func _water(image: Image, x: int, y: int) -> void:
	_speckle(image, x, y, Color(0.18, 0.35, 0.65), 0.05)
	for row in [4, 11]:
		_fill(image, x + 2 + row % 3, y + row, 5, 1, Color(0.45, 0.62, 0.9))


func _road(image: Image, x: int, y: int) -> void:
	_speckle(image, x, y, Color(0.62, 0.52, 0.36), 0.1)


func _belt(image: Image, x: int, y: int, direction: int) -> void:
	var belt := Image.create_empty(TILE, TILE, false, Image.FORMAT_RGBA8)
	belt.fill(Color(0.2, 0.2, 0.23))
	belt.fill_rect(Rect2i(0, 0, TILE, 2), Color(0.45, 0.45, 0.5))
	belt.fill_rect(Rect2i(0, TILE - 2, TILE, 2), Color(0.45, 0.45, 0.5))
	for start in [2, 9]:  # two chevrons pointing east
		for i in 4:
			belt.set_pixel(start + i, 4 + i, Color(0.95, 0.75, 0.2))
			belt.set_pixel(start + i, 11 - i, Color(0.95, 0.75, 0.2))
	for turn in (direction + 3) % 4:  # turn the east-facing belt to face north, east, south or west
		belt.rotate_90(CLOCKWISE)
	image.blit_rect(belt, Rect2i(0, 0, TILE, TILE), Vector2i(x, y))


func _building(image: Image, x: int, y: int, wall: Color, roof: Color) -> void:
	_fill(image, x, y, TILE, TILE, Color(0, 0, 0, 0))
	_fill(image, x + 1, y + 1, 14, 14, Color(0.1, 0.1, 0.1))
	_fill(image, x + 2, y + 2, 12, 12, wall)
	_fill(image, x + 2, y + 2, 12, 4, roof)


func _lumber(image: Image, x: int, y: int) -> void:
	_building(image, x, y, Color(0.55, 0.38, 0.2), Color(0.25, 0.45, 0.2))
	for i in 3:
		_fill(image, x + 4, y + 8 + i * 2, 8, 1, Color(0.35, 0.22, 0.1))


func _mine(image: Image, x: int, y: int) -> void:
	_building(image, x, y, Color(0.4, 0.38, 0.36), Color(0.3, 0.28, 0.26))
	_disc(image, x + 8, y + 11, 3.5, Color(0.05, 0.05, 0.05))


func _sawmill(image: Image, x: int, y: int) -> void:
	_building(image, x, y, Color(0.8, 0.65, 0.4), Color(0.5, 0.35, 0.2))
	_disc(image, x + 8, y + 10, 3.5, Color(0.75, 0.78, 0.82))
	_disc(image, x + 8, y + 10, 1.0, Color(0.3, 0.3, 0.3))


func _smelter(image: Image, x: int, y: int) -> void:
	_building(image, x, y, Color(0.45, 0.25, 0.2), Color(0.3, 0.15, 0.12))
	_fill(image, x + 5, y + 8, 6, 5, Color(1.0, 0.55, 0.1))
	_fill(image, x + 6, y + 9, 4, 3, Color(1.0, 0.85, 0.3))


func _workshop(image: Image, x: int, y: int) -> void:
	_building(image, x, y, Color(0.5, 0.55, 0.62), Color(0.3, 0.33, 0.4))
	_fill(image, x + 4, y + 8, 8, 2, Color(0.15, 0.15, 0.18))
	_fill(image, x + 6, y + 10, 4, 3, Color(0.15, 0.15, 0.18))


func _market(image: Image, x: int, y: int) -> void:
	_building(image, x, y, Color(0.9, 0.85, 0.7), Color(0.8, 0.2, 0.2))
	for i in range(0, 12, 4):
		_fill(image, x + 2 + i, y + 2, 2, 4, Color(0.95, 0.95, 0.95))
	_disc(image, x + 8, y + 10, 2.5, Color(1.0, 0.84, 0.2))


func _stockpile(image: Image, x: int, y: int) -> void:
	_building(image, x, y, Color(0.6, 0.5, 0.35), Color(0.6, 0.5, 0.35))
	_fill(image, x + 3, y + 3, 5, 5, Color(0.75, 0.6, 0.35))
	_fill(image, x + 8, y + 7, 5, 5, Color(0.75, 0.6, 0.35))
	_fill(image, x + 3, y + 9, 4, 4, Color(0.7, 0.55, 0.3))


func _house(image: Image, x: int, y: int) -> void:
	_building(image, x, y, Color(0.85, 0.8, 0.7), Color(0.7, 0.25, 0.2))
	_fill(image, x + 7, y + 10, 3, 4, Color(0.4, 0.25, 0.15))


# ---------------------------------------------------------------------------------------------------------------------
# The sidebar

func _make_sidebar() -> void:
	var panel := VBoxContainer.new()
	panel.position = Vector2(1044, 8)
	panel.size = Vector2(228, 704)
	add_child(panel)
	var grid := GridContainer.new()
	grid.columns = 2
	panel.add_child(grid)
	for i in TOOLS.size():
		var name := TOOLS[i]
		var button := Button.new()
		button.toggle_mode = true
		button.focus_mode = Control.FOCUS_NONE
		button.custom_minimum_size = Vector2(108, 0)
		button.add_theme_font_size_override("font_size", 12)
		var price: String = colony.cost(name).trim_suffix(".00") if name != "Demolish" else ""
		button.text = "%s %s%s" % [KEYS[i], name.replace("_", " "), (" " + price) if price != "" else ""]
		button.pressed.connect(_choose.bind(name))
		grid.add_child(button)
		buttons[name] = button
	var speeds := HBoxContainer.new()
	panel.add_child(speeds)
	for s in [0, 1, 2, 4]:
		var button := Button.new()
		button.text = "Pause" if s == 0 else "%d×" % s
		button.focus_mode = Control.FOCUS_NONE
		button.pressed.connect(func() -> void: colony.speed = s)
		speeds.add_child(button)
	var files := HBoxContainer.new()
	panel.add_child(files)
	for pair in [["Save", _save], ["Load", _load], ["New", _new]]:
		var button := Button.new()
		button.text = pair[0]
		button.focus_mode = Control.FOCUS_NONE
		button.pressed.connect(pair[1])
		files.add_child(button)
	figures = Label.new()
	figures.add_theme_font_size_override("font_size", 13)
	panel.add_child(figures)
	info = Label.new()
	info.autowrap_mode = TextServer.AUTOWRAP_WORD
	info.custom_minimum_size = Vector2(224, 0)
	info.add_theme_font_size_override("font_size", 12)
	info.add_theme_color_override("font_color", Color(0.8, 0.85, 0.7))
	panel.add_child(info)
	var help := Label.new()
	help.text = HELP
	help.position = Vector2(8, 682)
	help.add_theme_font_size_override("font_size", 12)
	help.add_theme_color_override("font_color", Color(0.6, 0.6, 0.6))
	add_child(help)
	_choose("Road")


func _choose(name: String) -> void:
	tool = name
	for key in buttons:
		buttons[key].button_pressed = key == name


func _process(_delta: float) -> void:
	var prices: PackedStringArray = colony.prices()
	var sold: PackedInt64Array = colony.goods("sold")
	var seconds: int = colony.tick / 60
	var text := "Money  %s\nTime   %d:%02d   speed %s\nWorkers %d\nTools sold %d\n\nPrices\n" % [
			colony.money, seconds / 60, seconds % 60, "paused" if colony.speed == 0 else "%d×" % colony.speed,
			colony.workers, tools_sold]
	for i in GOODS.size():
		text += "  %-6s %7s   sold %d\n" % [GOODS[i], prices[i], sold[i]]
	text += "\nTick %d µs" % colony.step_usec
	figures.text = text
	var hovered := ""
	if hover.x >= 0:
		hovered = colony.describe(hover)
	info.text = "%s%s\n\n%s" % [tool.replace("_", " "), (" " + ARROWS[facing]) if tool == "Belt" else "",
			hovered if message == "" else message + "\n" + hovered]
	cursor.queue_redraw()


func _draw() -> void:
	draw_rect(Rect2(Vector2.ZERO, size), Color(0.1, 0.11, 0.12))
	draw_rect(Rect2(field.position - Vector2(2, 2), Vector2(64 * TILE + 4, 40 * TILE + 4)), Color(0.3, 0.3, 0.3),
			false, 2.0)
	draw_string(get_theme_default_font(), Vector2(8, 28), "Colony", HORIZONTAL_ALIGNMENT_LEFT, -1, 20)


func _draw_cursor() -> void:
	if hover.x < 0:
		return
	var color := Color(1, 0.3, 0.3, 0.8) if tool == "Demolish" else Color(1, 1, 1, 0.8)
	cursor.draw_rect(Rect2(Vector2(hover * TILE), Vector2(TILE, TILE)), color, false, 1.0)
	if tool == "Belt":
		var centre := Vector2(hover * TILE) + Vector2(TILE / 2.0, TILE / 2.0)
		var way: Vector2 = [Vector2.UP, Vector2.RIGHT, Vector2.DOWN, Vector2.LEFT][facing]
		cursor.draw_line(centre, centre + way * 7.0, color, 2.0)


# ---------------------------------------------------------------------------------------------------------------------
# Input

func _cell_at(screen: Vector2) -> Vector2i:
	var local := screen - field.position
	var cell := Vector2i(floori(local.x / TILE), floori(local.y / TILE))
	var size_of: Vector2i = colony.map_size
	if cell.x < 0 or cell.y < 0 or cell.x >= size_of.x or cell.y >= size_of.y:
		return Vector2i(-1, -1)
	return cell


func _act(cell: Vector2i, demolish: bool) -> void:
	if cell.x < 0:
		return
	if demolish or tool == "Demolish":
		colony.demolish(cell)
		message = ""
	else:
		var why: String = colony.build(tool, cell, facing)
		message = "" if why == "" else "Cannot build: " + why


func _input(event: InputEvent) -> void:
	if event is InputEventMouseMotion:
		var motion := event as InputEventMouseMotion
		var cell := _cell_at(motion.position)
		if cell != hover and cell.x >= 0:
			if motion.button_mask & MOUSE_BUTTON_MASK_LEFT and tool in ["Road", "Belt", "Demolish"]:
				if tool == "Belt" and hover.x >= 0:  # dragging a belt lays it the way the mouse went
					var step := cell - hover
					if absi(step.x) + absi(step.y) == 1:
						facing = [Vector2i.UP, Vector2i.RIGHT, Vector2i.DOWN, Vector2i.LEFT].find(step)
				_act(cell, false)
			elif motion.button_mask & MOUSE_BUTTON_MASK_RIGHT:
				_act(cell, true)
		hover = cell
	elif event is InputEventMouseButton and event.pressed:
		var click := event as InputEventMouseButton
		var cell := _cell_at(click.position)
		if click.button_index == MOUSE_BUTTON_LEFT:
			_act(cell, false)
		elif click.button_index == MOUSE_BUTTON_RIGHT:
			_act(cell, true)
	elif event is InputEventKey and event.pressed and not event.echo:
		var key := (event as InputEventKey).keycode
		var index := KEYS.find(OS.get_keycode_string(key))
		if index >= 0:
			_choose(TOOLS[index])
		match key:
			KEY_R:
				facing = (facing + 1) % 4
			KEY_SPACE:
				colony.speed = 1 if colony.speed == 0 else 0
			KEY_1, KEY_2, KEY_3, KEY_4:
				colony.speed = [1, 2, 4, 8][key - KEY_1]
			KEY_F5:
				_save()
			KEY_F9:
				_load()


func _save() -> void:
	var file := FileAccess.open(SAVE_PATH, FileAccess.WRITE)
	if file == null:
		message = "Cannot save: %s" % error_string(FileAccess.get_open_error())
		return
	file.store_string(colony.state)
	message = "Saved."


func _load() -> void:
	if not FileAccess.file_exists(SAVE_PATH):
		message = "No save yet."
		return
	colony.state = FileAccess.get_file_as_string(SAVE_PATH)
	message = "Loaded." if colony.last_error == "" else "Cannot load: " + colony.last_error


func _new() -> void:
	colony.new_colony(randi() % 100000)
	colony.attach($Field/Ground, $Field/Built)
	message = "A new colony."


# ---------------------------------------------------------------------------------------------------------------------
# Self-test

func _fail(text: String) -> void:
	printerr("EXAMPLE FAIL: ", text)
	get_tree().quit(1)


func _cents(text: String) -> int:
	return roundi(float(text) * 100.0)


func _conserved(c: AdaColony) -> String:
	var produced: PackedInt64Array = c.goods("produced")
	var consumed: PackedInt64Array = c.goods("consumed")
	var sold: PackedInt64Array = c.goods("sold")
	var lost: PackedInt64Array = c.goods("lost")
	var held: PackedInt64Array = c.goods("in_world")
	for g in GOODS.size():
		if produced[g] - consumed[g] - sold[g] - lost[g] != held[g]:
			return "%s: produced %d, consumed %d, sold %d, lost %d, but %d in the colony" % [GOODS[g], produced[g],
					consumed[g], sold[g], lost[g], held[g]]
	return ""


func _books_balance(c: AdaColony) -> bool:
	var books: PackedInt64Array = c.ledger()  # spent, income, wages, refunds
	return c.money_cents == 100000 - books[0] + books[1] - books[2] + books[3]


## A production chain beside the starting wood and ore vein: two lumber camps (one feeding a sawmill by belt), two
## mines, a smelter, a workshop, a market, a stockpile and three houses of workers, joined by a road.
func _starter_plan() -> Array:
	var plan: Array = []
	for x in range(26, 39):
		plan.append(["Road", Vector2i(x, 20), 1])
	plan.append_array([["Lumber_Camp", Vector2i(25, 18), 1], ["Belt", Vector2i(26, 18), 1],
			["Belt", Vector2i(27, 18), 1], ["Sawmill", Vector2i(28, 18), 1], ["Lumber_Camp", Vector2i(25, 22), 1],
			["Mine", Vector2i(41, 20), 1], ["Mine", Vector2i(40, 19), 1], ["Smelter", Vector2i(36, 18), 1],
			["Workshop", Vector2i(32, 18), 1], ["Market", Vector2i(32, 22), 1], ["Stockpile", Vector2i(30, 22), 1],
			["House", Vector2i(30, 16), 1], ["House", Vector2i(34, 16), 1], ["House", Vector2i(34, 22), 1]])
	return plan


func _demo() -> void:
	colony.new_colony(7)
	colony.attach($Field/Ground, $Field/Built)
	for order in _starter_plan():
		colony.build(order[0], order[1], order[2])
	colony.step_ticks(3 * 60 * 60)


func _selftest() -> void:
	colony.speed = 0
	colony.new_colony(7)
	colony.attach($Field/Ground, $Field/Built)
	var signalled: Array[int] = []
	colony.tools_sold.connect(func(count: int) -> void: signalled.append(count))

	var spent := 0
	for order in _starter_plan():
		var why: String = colony.build(order[0], order[1], order[2])
		if why != "":
			return _fail("could not build %s at %s: %s" % [order[0], order[1], why])
		spent += _cents(colony.cost(order[0]))
	if colony.money_cents != 100000 - spent:
		return _fail("building cost %d cents, but money went from 100000 to %d" % [spent, colony.money_cents])
	if colony.workers != 6:
		return _fail("three houses should hold 6 workers, not %d" % colony.workers)

	# Refused orders change nothing.
	var refusals: Array = [["Mine", Vector2i(33, 25), "mines go on ore"], ["House", Vector2i(28, 18),
			"something is already there"], ["House", Vector2i(64, 5), "off the map"],
			["Castle", Vector2i(33, 25), "unknown building"], ["Road", Vector2i(22, 18), "needs open ground"]]
	for refusal in refusals:
		var why: String = colony.build(refusal[0], refusal[1], 0)
		if why != refusal[2]:
			return _fail("building %s at %s should fail with \"%s\", not \"%s\"" % (refusal + [why]))
	if colony.money_cents != 100000 - spent:
		return _fail("a refused order cost money")

	# The tile map shows what the colony holds.
	var ground: TileMapLayer = $Field/Ground
	var built: TileMapLayer = $Field/Built
	if ground.get_cell_atlas_coords(Vector2i(42, 21)) != Vector2i(3, 0):
		return _fail("the ore vein at (42, 21) is drawn as %s" % ground.get_cell_atlas_coords(Vector2i(42, 21)))
	if built.get_cell_atlas_coords(Vector2i(28, 18)) != Vector2i(2, 2):
		return _fail("the sawmill is drawn as %s" % built.get_cell_atlas_coords(Vector2i(28, 18)))
	if built.get_cell_atlas_coords(Vector2i(26, 18)) != Vector2i(2, 1):
		return _fail("the east belt is drawn as %s" % built.get_cell_atlas_coords(Vector2i(26, 18)))

	# Ten minutes of game time.
	var start := Time.get_ticks_usec()
	for minute in 10:
		colony.step_ticks(3600)
		var broken := _conserved(colony)
		if broken != "":
			return _fail("after %d minutes, %s" % [minute + 1, broken])
		if not _books_balance(colony):
			return _fail("after %d minutes the books do not balance" % (minute + 1))
	var elapsed := (Time.get_ticks_usec() - start) / 1000
	var sold: PackedInt64Array = colony.goods("sold")
	if sold[4] < 50:
		return _fail("only %d tools sold in ten minutes" % sold[4])
	if colony.belt_deliveries < 100:
		return _fail("the belt delivered only %d logs" % colony.belt_deliveries)
	if colony.money_cents <= 100000:
		return _fail("the colony made no money: %s" % colony.money)
	if signalled.is_empty() or signalled[-1] != sold[4]:
		return _fail("tools_sold last said %s, but %d tools were sold" % [signalled.slice(-1), sold[4]])

	# Pulling down a busy building loses what it held, and the books still balance.
	var before: int = colony.money_cents
	if not colony.demolish(Vector2i(36, 18)):
		return _fail("could not demolish the smelter")
	if colony.money_cents != before + _cents(colony.cost("Smelter")) / 2:
		return _fail("demolishing the smelter refunded %d cents" % (colony.money_cents - before))
	if built.get_cell_source_id(Vector2i(36, 18)) != -1:
		return _fail("the demolished smelter is still drawn")
	colony.step_ticks(600)
	var broken_after := _conserved(colony)
	if broken_after != "":
		return _fail("after demolishing, " + broken_after)

	# Save, load into a second colony, run both: they must stay the same. Save with a log part-way along the belt,
	# so a save that forgot how far it had come would show.
	for wait in 600:
		if colony.describe(Vector2i(27, 18)).ends_with("carrying log"):
			break
		colony.step_ticks(1)
	colony.step_ticks(5)
	if not colony.describe(Vector2i(27, 18)).ends_with("carrying log"):
		return _fail("no log came along the belt to save mid-way: " + colony.describe(Vector2i(27, 18)))
	var saved: String = colony.state
	var copy := AdaColony.new()
	copy.speed = 0
	add_child(copy)
	copy.state = saved
	if copy.last_error != "":
		return _fail("loading the save failed: " + copy.last_error)
	if copy.state != saved:
		return _fail("a loaded colony saves differently")
	for tick in 30:
		colony.step_ticks(1)
		copy.step_ticks(1)
		if copy.state != colony.state:
			return _fail("the loaded colony ran differently from the original after %d ticks" % (tick + 1))
	colony.step_ticks(5000)
	copy.step_ticks(5000)
	if copy.state != colony.state:
		return _fail("the loaded colony ran differently from the original")

	# A damaged save is refused, and the colony is left as it was.
	var kept: String = copy.state
	var damaged := saved.substr(0, saved.length() / 2)
	print("(the next two errors are expected: the self-test loads a damaged save and a foreign one)")
	copy.state = damaged
	if copy.last_error == "" or copy.state != kept:
		return _fail("a damaged save was accepted")
	copy.state = saved.replace("COLONY 1", "COLONY 9")
	if copy.last_error != "not a colony save":
		return _fail("a save of another format gave \"%s\"" % copy.last_error)
	copy.queue_free()

	print("ten minutes of colony in %d ms: %d tools sold, %s in the bank" % [elapsed, sold[4], colony.money])
	print("EXAMPLE PASS")
	get_tree().quit(0)
