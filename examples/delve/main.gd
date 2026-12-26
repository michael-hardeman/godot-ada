extends Control
## Delve's screen around the map: the sidebar, the message log, menus, and the keys. The game itself, and the map,
## are the AdaDelve node (src/delve-screen.adb); this script only asks it for what to show and tells it what to do.
##
## Run with "-- --selftest" to let the autopilot win three games through the Ada methods and print EXAMPLE PASS.

const COLUMNS := 100
const ROWS := 34
const CELL := Vector2(12, 20)
const ORIGIN := Vector2(40, 20)          # top left of the 100 by 34 cell screen
const SIDEBAR := 20                      # columns
const MESSAGE_LINES := 3                 # rows above the map
const FONT_SIZE := 16

const TEXT := Color8(200, 200, 200)
const DIM := Color8(120, 120, 120)
const PANEL := Color8(10, 10, 15)
const BOX := Color8(20, 15, 25)

const DIRECTIONS := {
	"h": Vector2i.LEFT, "j": Vector2i.DOWN, "k": Vector2i.UP, "l": Vector2i.RIGHT,
	"y": Vector2i(-1, -1), "u": Vector2i(1, -1), "b": Vector2i(-1, 1), "n": Vector2i(1, 1),
	"4": Vector2i.LEFT, "2": Vector2i.DOWN, "8": Vector2i.UP, "6": Vector2i.RIGHT,
	"7": Vector2i(-1, -1), "9": Vector2i(1, -1), "1": Vector2i(-1, 1), "3": Vector2i(1, 1),
}
const KEY_DIRECTIONS := {
	KEY_LEFT: Vector2i.LEFT, KEY_DOWN: Vector2i.DOWN, KEY_UP: Vector2i.UP, KEY_RIGHT: Vector2i.RIGHT,
	KEY_HOME: Vector2i(-1, -1), KEY_PAGEUP: Vector2i(1, -1), KEY_END: Vector2i(-1, 1), KEY_PAGEDOWN: Vector2i(1, 1),
	KEY_KP_4: Vector2i.LEFT, KEY_KP_2: Vector2i.DOWN, KEY_KP_8: Vector2i.UP, KEY_KP_6: Vector2i.RIGHT,
	KEY_KP_7: Vector2i(-1, -1), KEY_KP_9: Vector2i(1, -1), KEY_KP_1: Vector2i(-1, 1), KEY_KP_3: Vector2i(1, 1),
}
const HELP := [
	"Move or attack   hjkl yubn, arrow keys, number pad",
	"Rest             z  .  5",
	"Explore          x",
	"Travel to stairs >",
	"Pick up          g  ,",
	"Inventory        i",
	"Use an item      a",
	"Equip / remove   e",
	"Drop             d",
	"Quit             Q",
	"",
	"Walk into a staircase to take it. Walk into a monster to attack it.",
	"Find the Sunstone Amulet on depth 10 and escape up the stairs.",
]

@onready var map: Control = $Map
@onready var overlay: Control = $Overlay
var font: Font
# An open menu: {title, options: [{key, label, color, action}]}; an option with no key is a line of text.
var menu = null


func _ready() -> void:
	font = ThemeDB.fallback_font
	map.changed.connect(queue_redraw)
	map.changed.connect(overlay.queue_redraw)
	map.need_target.connect(_choose_target)
	overlay.draw.connect(_draw_overlay)
	if "--selftest" in OS.get_cmdline_user_args():
		_selftest.call_deferred()
	else:
		map.new_game(int(Time.get_unix_time_from_system()))


# -- Drawing -------------------------------------------------------------------------------------------------------

func _at(column: float, row: float) -> Vector2:
	return ORIGIN + Vector2(column * CELL.x, row * CELL.y)


func _put(canvas: CanvasItem, column: float, row: int, text: String, color: Color) -> float:
	var ascent := font.get_ascent(FONT_SIZE)
	var top := (CELL.y - ascent - font.get_descent(FONT_SIZE)) / 2.0 + ascent
	canvas.draw_string(font, _at(column, row) + Vector2(0, top), text, HORIZONTAL_ALIGNMENT_LEFT, -1, FONT_SIZE, color)
	return font.get_string_size(text, HORIZONTAL_ALIGNMENT_LEFT, -1, FONT_SIZE).x / CELL.x


func _draw() -> void:
	draw_rect(Rect2(Vector2.ZERO, size), Color.BLACK)
	draw_rect(Rect2(_at(0, 0), Vector2(SIDEBAR, ROWS) * CELL), PANEL)
	_put(self, 1, 1, "Delve", Color.YELLOW)
	_put(self, 1, 2, "Depth %d of 10" % map.depth, DIM)
	var creatures: Array = map.creatures()
	var row := 4
	row = _creature_panel(creatures[0], row)
	_put(self, 1, row - 1, "Defense %d" % map.defense, DIM)
	if map.hunger != "":
		_put(self, 1, row, map.hunger, Color.ORANGE)
		row += 1
	for status in map.statuses():
		_put(self, 1, row, status, Color8(120, 170, 255))
		row += 1
	row += 1
	for creature in creatures.slice(1):
		if row >= ROWS - 4:
			break
		row = _creature_panel(creature, row)
	_put(self, 1, ROWS - 2, "Turn %d" % map.turn, DIM)
	var messages: Array = map.messages(MESSAGE_LINES)
	for i in messages.size():
		var line: Array = messages[i]
		var color: Color = line[1] if line[2] else line[1] * Color(0.6, 0.6, 0.6)
		_put(self, SIDEBAR, MESSAGE_LINES - messages.size() + i, line[0], color)
	_put(self, SIDEBAR, ROWS - 1, "hjkl move  z rest  x explore  > stairs  i pack  a use  ? help  Q quit", DIM)


# A creature's name and health bar: [glyph, color, name, state, hp, max_hp]. Returns the next free row.
func _creature_panel(creature: Array, row: int) -> int:
	_put(self, 1, row, creature[0], creature[1])
	var width := _put(self, 3, row, creature[2], TEXT)
	if creature[3] != "":
		_put(self, 4 + width, row, "(%s)" % creature[3], DIM)
	var bar := Rect2(_at(1, row + 1), Vector2(SIDEBAR - 2, 1) * CELL)
	draw_rect(bar, Color8(40, 15, 15))
	draw_rect(Rect2(bar.position, Vector2(bar.size.x * clampf(float(creature[4]) / creature[5], 0, 1), bar.size.y)),
		Color8(140, 30, 30))
	var label := "Health %d/%d" % [creature[4], creature[5]]
	var label_width: float = font.get_string_size(label, HORIZONTAL_ALIGNMENT_LEFT, -1, FONT_SIZE).x / CELL.x
	_put(self, 1 + (SIDEBAR - 2 - label_width) / 2.0, row + 1, label, Color.WHITE)
	return row + 3


func _draw_overlay() -> void:
	if map.over:
		var title := "Victory!" if map.won else "You die..."
		var color := Color.YELLOW if map.won else Color8(230, 90, 90)
		_box(["%s" % title, "", map.epitaph,
			"Deepest level %d. %d kills in %d turns." % [map.deepest, map.kills, map.turn], "",
			"Press Enter to play again."], color)
	if menu != null:
		var lines := [menu.title, ""]
		for option in menu.options:
			lines.append(option.label if option.key == "" else "%s) %s" % [option.key, option.label])
		lines.append_array(["", "Escape to cancel"])
		_box(lines, TEXT)


# Lines of text centred over the map in a box.
func _box(lines: Array, color: Color) -> void:
	var width := 0.0
	for line in lines:
		width = maxf(width, font.get_string_size(line, HORIZONTAL_ALIGNMENT_LEFT, -1, FONT_SIZE).x / CELL.x)
	width = ceilf(width) + 4
	var height := lines.size() + 2
	var column := SIDEBAR + floorf((COLUMNS - SIDEBAR - width) / 2)
	var row := MESSAGE_LINES + floori((ROWS - MESSAGE_LINES - height) / 2.0)
	overlay.draw_rect(Rect2(_at(column, row), Vector2(width, height) * CELL), BOX)
	for i in lines.size():
		_put(overlay, column + 2, row + 1 + i, lines[i], color)


# -- Menus ---------------------------------------------------------------------------------------------------------

func _open(title: String, options: Array, empty: String) -> void:
	if options.is_empty():
		map.say(empty)
		return
	menu = {title = title, options = options}
	overlay.queue_redraw()


func _close() -> void:
	menu = null
	overlay.queue_redraw()


func _letter(index: int) -> String:
	return char("a".unicode_at(0) + index)


# The pack items the filter accepts, each choosing action(index).
func _item_menu(title: String, filter: Callable, action: Callable, empty: String) -> void:
	var options := []
	var pack: Array = map.pack()
	for i in pack.size():
		if filter.call(pack[i]):
			options.append({key = _letter(i), label = pack[i][0], color = pack[i][1], action = action.bind(i)})
	_open(title, options, empty)


func _item_actions(index: int) -> void:
	var item: Array = map.pack()[index]
	var options := []
	if item[4]:
		options.append({key = "e", label = "remove" if item[5] else "equip", color = TEXT, action = map.equip.bind(index)})
	if item[3]:
		var verb: String = {"!": "drink", "?": "read"}.get(item[2], "eat")
		options.append({key = "a", label = verb, color = TEXT, action = map.use_item.bind(index)})
	options.append({key = "d", label = "drop", color = TEXT, action = map.drop.bind(index)})
	_open(item[0], options, "")


func _choose_target(index: int) -> void:
	var options := []
	var pack: Array = map.pack()
	for target in map.targets(index):
		options.append({key = _letter(target), label = pack[target][0], color = pack[target][1],
			action = map.use_on.bind(index, target)})
	_open("Choose an item.", options, "You have nothing it would work on.")


# -- Keys ----------------------------------------------------------------------------------------------------------

func _unhandled_input(event: InputEvent) -> void:
	if not (event is InputEventKey and event.pressed):
		return
	get_viewport().set_input_as_handled()
	var key: InputEventKey = event
	var rune := char(key.unicode) if key.unicode > 0 else ""
	if map.auto_moving:
		map.stop()  # any key interrupts exploring or travelling
		return
	if menu != null:
		if key.keycode == KEY_ESCAPE:
			_close()
			return
		for option in menu.options:
			if option.key != "" and option.key == rune:
				_close()
				option.action.call()
				return
		return
	if map.over:
		if key.keycode in [KEY_ENTER, KEY_KP_ENTER]:
			map.new_game(int(Time.get_unix_time_from_system()))
			overlay.queue_redraw()
		elif rune == "Q" or key.keycode == KEY_ESCAPE:
			get_tree().quit()
		return
	var direction = DIRECTIONS.get(rune, KEY_DIRECTIONS.get(key.keycode))
	if direction != null:
		map.move(direction.x, direction.y)
		return
	match rune:
		"z", ".", "5":
			map.rest()
		"?":
			var lines := []
			for line in HELP:
				lines.append({key = "", label = line, color = TEXT, action = Callable()})
			_open("Commands", lines, "")
		"i":
			_item_menu("Your pack", func(_item): return true, _item_actions, "Your pack is empty.")
		"g", ",":
			map.pick_up()
		"a":
			_item_menu("Use what?", func(item): return item[3], map.use_item, "You have nothing to use.")
		"e":
			_item_menu("Equip what?", func(item): return item[4], map.equip, "You have nothing to equip.")
		"d":
			_item_menu("Drop what?", func(_item): return true, map.drop, "You have nothing to drop.")
		"x":
			map.explore()
		">":
			map.travel_to_stairs()
		"Q":
			get_tree().quit()


# -- Self-test -----------------------------------------------------------------------------------------------------

func _fail(message: String) -> void:
	printerr("EXAMPLE FAIL: ", message)
	get_tree().quit(1)


# The autopilot plays seed's game to the end through the Ada methods. Returns [won, turns, kills], or [] on failure.
func _bot_game(seed: int) -> Array:
	map.new_game(seed)
	map.bot_arm()
	var turns := 0
	while not map.over:
		if turns > 30000:
			_fail("seed %d: still playing after %d turns, on depth %d" % [seed, turns, map.depth])
			return []
		var error: String = map.bot_turn(true)
		if error != "":
			_fail("seed %d, turn %d: %s" % [seed, turns, error])
			return []
		turns += 1
	return [map.won, turns, map.kills]


func _selftest() -> void:
	var changes := [0]
	var endings := []
	map.changed.connect(func(): changes[0] += 1)
	map.game_over.connect(func(won): endings.append(won))
	var started := Time.get_ticks_msec()
	var results := []
	for seed in [1, 2, 3]:
		var result := _bot_game(seed)
		if result.is_empty():
			return
		if not result[0]:
			_fail("seed %d: the autopilot died: %s" % [seed, map.epitaph])
			return
		results.append(result)
		print("seed %d: won in %d turns, %d kills, deepest %d" % [seed, result[1], result[2], map.deepest])
	if endings != [true, true, true]:
		_fail("game_over signals: %s" % [endings])
		return
	if changes[0] < results[0][1]:
		_fail("only %d changed signals" % changes[0])
		return
	# The same seed must give the same game: level generation runs on several Ada tasks, and which finishes first
	# must never matter.
	var again := _bot_game(1)
	if again.is_empty():
		return
	if again != results[0]:
		_fail("seed 1 played differently the second time: %s, then %s" % [results[0], again])
		return
	# What the UI reads, on a fresh game.
	map.new_game(5)
	var pack: Array = map.pack()
	if pack.size() != 3 or pack[0][0] != "dagger (in hand)" or not pack[1][5] or not pack[2][3]:
		_fail("starting pack: %s" % [pack])
		return
	if map.creatures()[0][2] != "you" or map.depth != 1 or map.over:
		_fail("fresh game: %s" % [map.creatures()[0]])
		return
	if not map.messages(3)[-1][0].begins_with("Welcome"):
		_fail("messages: %s" % [map.messages(3)])
		return
	map.drop(2)
	if map.pack().size() != 2 or not map.messages(1)[0][0].begins_with("You drop"):
		_fail("drop: %s" % [map.messages(1)])
		return
	map.pick_up()
	if map.pack().size() != 3:
		_fail("pick up: %s" % [map.messages(1)])
		return
	print("autopilot won 3 games in %.1f s; seed 1 replays identically" % ((Time.get_ticks_msec() - started) / 1000.0))
	print("EXAMPLE PASS")
	get_tree().quit(0)
