extends RefCounted
## The rules of src/sand_simulation.adb in GDScript, step for step and random number for random number, so both
## give the same grid. The game times one against the other; the self-test checks they agree.

enum { EMPTY, WALL, WOOD, SAND, WATER, OIL, FIRE, SMOKE }

const NEIGHBOURS: Array[Vector2i] = [Vector2i(0, -1), Vector2i(1, 0), Vector2i(0, 1), Vector2i(-1, 0)]

var width: int
var height: int
var cells := PackedByteArray()
var life := PackedByteArray()
var stamp := PackedByteArray()
var seed_value: int
var tick := 0
var steps := 0


func _init(world_width: int, world_height: int, world_seed: int) -> void:
	width = world_width
	height = world_height
	cells.resize(width * height)
	life.resize(width * height)
	stamp.resize(width * height)
	seed_value = world_seed if world_seed != 0 else 1


## xorshift32, as in the Ada.
func _random() -> int:
	var s := seed_value
	s ^= (s << 13) & 0xFFFFFFFF
	s ^= s >> 17
	s ^= (s << 5) & 0xFFFFFFFF
	seed_value = s
	return s


func _side() -> int:
	return 1 if (_random() & 1) == 1 else -1


func _at(x: int, y: int) -> int:
	if x < 0 or x >= width or y < 0 or y >= height:
		return WALL
	return cells[y * width + x]


func paint(x: int, y: int, radius: int, kind: int) -> void:
	var sprinkle := kind == SAND or kind == WATER or kind == OIL
	for dy in range(-radius, radius + 1):
		for dx in range(-radius, radius + 1):
			var px := x + dx
			var py := y + dy
			if dx * dx + dy * dy <= radius * radius and px >= 0 and px < width and py >= 0 and py < height \
					and (not sprinkle or (px + py) % 2 == 0):
				var c := py * width + px
				cells[c] = kind
				life[c] = 60 if kind == FIRE else (30 if kind == SMOKE else 0)


func _move(c: int, n: int) -> void:
	var kind := cells[n]
	var left := life[n]
	cells[n] = cells[c]
	life[n] = life[c]
	cells[c] = kind
	life[c] = left
	stamp[n] = tick


func _try(x: int, y: int, dx: int, dy: int, into: int, also: int = EMPTY) -> bool:
	var target := _at(x + dx, y + dy)
	if target == into or target == also:
		_move(y * width + x, (y + dy) * width + x + dx)
		return true
	return false


func _sinks(x: int, y: int) -> bool:
	var target := _at(x, y)
	return target == EMPTY or target == WATER or target == OIL


func _sand(x: int, y: int) -> void:
	var c := y * width + x
	if _sinks(x, y + 1):
		_move(c, c + width)
		return
	var d := _side()
	if _sinks(x + d, y + 1):
		_move(c, c + width + d)
	elif _sinks(x - d, y + 1):
		_move(c, c + width - d)


const REACH := 4


func _spread(x: int, y: int, dy: int) -> void:
	var d := _side()
	if _try(x, y, d, dy, EMPTY) or _try(x, y, -d, dy, EMPTY):
		return
	for side in [d, -d]:
		var count := 0
		while count < REACH and _at(x + side * (count + 1), y) == EMPTY:
			count += 1
		if count > 0:
			_move(y * width + x, y * width + x + side * count)
			return


func _liquid(x: int, y: int, kind: int) -> void:
	if _try(x, y, 0, 1, EMPTY, OIL if kind == WATER else EMPTY):
		return
	_spread(x, y, 1)


func _fire(x: int, y: int) -> void:
	var c := y * width + x
	life[c] = (life[c] - 1) & 0xFF
	for n in NEIGHBOURS:
		if _at(x + n.x, y + n.y) == WATER:
			cells[c] = SMOKE
			life[c] = 20
			return
	for n in NEIGHBOURS:
		var kind := _at(x + n.x, y + n.y)
		if (kind == WOOD or kind == OIL) and _random() % 100 < (10 if kind == WOOD else 40):
			var target := (y + n.y) * width + x + n.x
			cells[target] = FIRE
			life[target] = 30 + _random() % 20
			stamp[target] = tick
	if life[c] == 0:
		cells[c] = SMOKE
		life[c] = 10 + _random() % 20
	elif _at(x, y - 1) == EMPTY and (_random() & 3) == 0:
		_move(c, c - width)


func _smoke(x: int, y: int) -> void:
	var c := y * width + x
	life[c] = (life[c] - 1) & 0xFF
	if life[c] == 0:
		cells[c] = EMPTY
		return
	if _try(x, y, 0, -1, EMPTY):
		return
	_spread(x, y, -1)


func step() -> void:
	tick = tick % 255 + 1
	steps += 1
	var left_to_right := steps % 2 == 1
	var first := 0 if left_to_right else width - 1
	var last := width if left_to_right else -1
	var direction := 1 if left_to_right else -1
	for y in range(height - 1, -1, -1):
		var row := y * width
		for x in range(first, last, direction):
			var c := row + x
			var kind := cells[c]
			# Most cells are empty, wall or wood, which never move: skip them first. An if chain, as match tests
			# its patterns one by one and costs several times more per cell.
			if kind <= WOOD or stamp[c] == tick:
				continue
			if kind == SAND:
				_sand(x, y)
			elif kind == WATER or kind == OIL:
				_liquid(x, y, kind)
			elif kind == FIRE:
				_fire(x, y)
			else:
				_smoke(x, y)
