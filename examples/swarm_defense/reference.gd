extends RefCounted
## The rules of src/swarm_simulation.adb in GDScript, step for step and random number for random number, with the
## same methods, properties and signals as AdaSwarm, so main.gd can run the game on either. GDScript floats are 64-bit
## where the Ada uses 32-bit Float, so the two drift apart over time; the self-test checks they agree over the first
## second.

signal wave_started(wave: int)
signal game_over(score: int)

const WIDTH := 1280.0
const HEIGHT := 720.0
const MAX_DRONES := 4000
const MAX_BULLETS := 1024
const FULL_HEALTH := 100
const BEACON := Vector2(WIDTH / 2.0, HEIGHT / 2.0)

const NEIGHBOUR_RADIUS := 28.0
const PERSONAL_SPACE := 14.0
const MOST_NEIGHBOURS := 24
const CHASE_RADIUS := 180.0
const BEACON_RADIUS := 36.0
const PLAYER_RADIUS := 20.0
const HIT_RADIUS := 12.0
const BLAST_RADIUS := 36.0
const BULLET_SPEED := 800.0
const BULLET_LIFE := 1.2
const SPAWN_PER_STEP := 12

const CELL := 32.0
const COLUMNS := 40
const ROWS := 24  # Integer (720.0 / 32.0) + 1 in the Ada: the conversion rounds 22.5 up to 23.

var positions := PackedVector2Array()
var velocities := PackedVector2Array()
var dead := PackedByteArray()
var bullet_positions := PackedVector2Array()
var bullet_velocities := PackedVector2Array()
var bullet_life := PackedFloat64Array()
var bullet_dead := PackedByteArray()
var heads := PackedInt32Array()  # Spatial hash: the first drone in each cell, then next; -1 ends a list.
var next := PackedInt32Array()

var player_position := Vector2(WIDTH / 2.0, HEIGHT / 2.0 + 140.0)
var beacon_health := FULL_HEALTH
var score := 0
var wave := 0
var to_spawn := 0
var rest := 1.5
var seed_value := 1
var over := false
var drones: int:
	get:
		return positions.size()
var bullets: int:
	get:
		return bullet_positions.size()


func _init(game_seed: int) -> void:
	seed_value = game_seed if game_seed != 0 else 1
	heads.resize(COLUMNS * ROWS)


## xorshift32, as in the Ada.
func _random() -> int:
	var s := seed_value
	s ^= (s << 13) & 0xFFFFFFFF
	s ^= s >> 17
	s ^= (s << 5) & 0xFFFFFFFF
	seed_value = s
	return s


func _uniform() -> float:
	return float(_random() % 10001) / 10000.0


static func _normal(p: Vector2) -> Vector2:
	return Vector2.ZERO if p.length_squared() < 1.0e-6 else p * (1.0 / p.length())


func _max_speed() -> float:
	return minf(220.0, 90.0 + 12.0 * wave)


static func _cell_of(p: Vector2) -> int:
	return clampi(int(floorf(p.y / CELL)), 0, ROWS - 1) * COLUMNS + clampi(int(floorf(p.x / CELL)), 0, COLUMNS - 1)


func _build_hash() -> void:
	heads.fill(-1)
	next.resize(positions.size())
	for i in positions.size():
		var c := _cell_of(positions[i])
		next[i] = heads[c]
		heads[c] = i


## The live drones in the cells around p, in the order the Ada visits them.
func _around(p: Vector2) -> PackedInt32Array:
	var found := PackedInt32Array()
	var centre := _cell_of(p)
	var column := centre % COLUMNS
	var row := centre / COLUMNS
	for r in range(maxi(0, row - 1), mini(ROWS - 1, row + 1) + 1):
		for c in range(maxi(0, column - 1), mini(COLUMNS - 1, column + 1) + 1):
			var j := heads[r * COLUMNS + c]
			while j != -1:
				if dead[j] == 0:
					found.append(j)
				j = next[j]
	return found


func _spawn() -> void:
	for _i in SPAWN_PER_STEP:
		if to_spawn == 0 or positions.size() == MAX_DRONES:
			break
		var along := _uniform()
		var p: Vector2
		match _random() % 4:
			0:
				p = Vector2(along * WIDTH, -16.0)
			1:
				p = Vector2(along * WIDTH, HEIGHT + 16.0)
			2:
				p = Vector2(-16.0, along * HEIGHT)
			_:
				p = Vector2(WIDTH + 16.0, along * HEIGHT)
		positions.append(p)
		velocities.append(_normal(BEACON - p) * _max_speed())
		dead.append(0)
		to_spawn -= 1


func spawn_now(count: int) -> void:
	to_spawn += clampi(count, 0, MAX_DRONES)
	while to_spawn > 0 and positions.size() < MAX_DRONES:
		_spawn()


func _blast(p: Vector2) -> void:
	for j in _around(p):
		if (positions[j] - p).length_squared() < BLAST_RADIUS * BLAST_RADIUS:
			dead[j] = 1
			score += 1


func _move_bullets(dt: float) -> void:
	for i in bullet_positions.size():
		var p := bullet_positions[i] + bullet_velocities[i] * dt
		bullet_positions[i] = p
		bullet_life[i] -= dt
		if bullet_life[i] <= 0.0 or p.x < 0.0 or p.x > WIDTH or p.y < 0.0 or p.y > HEIGHT:
			bullet_dead[i] = 1
			continue
		var hit := false
		for j in _around(p):
			if (positions[j] - p).length_squared() < HIT_RADIUS * HIT_RADIUS:
				hit = true
				break
		if hit:
			_blast(p)
			bullet_dead[i] = 1


func _move_drones(dt: float) -> void:
	var top_speed := _max_speed()
	for i in positions.size():
		if dead[i] == 0:
			var p := positions[i]
			var v := velocities[i]
			var apart := Vector2.ZERO
			var heading := Vector2.ZERO
			var centre := Vector2.ZERO
			var neighbours := 0
			var seen := 0
			# The cells around p, walked in place as _around does: building its list for every drone costs more
			# than the flocking itself.
			var cell := _cell_of(p)
			var column := cell % COLUMNS
			var row := cell / COLUMNS
			for r in range(maxi(0, row - 1), mini(ROWS - 1, row + 1) + 1):
				for col in range(maxi(0, column - 1), mini(COLUMNS - 1, column + 1) + 1):
					var j := heads[r * COLUMNS + col]
					while j != -1 and seen < MOST_NEIGHBOURS:
						if dead[j] == 0:
							var offset := positions[j] - p
							var square := offset.length_squared()
							if j != i and square < NEIGHBOUR_RADIUS * NEIGHBOUR_RADIUS:
								neighbours += 1
								heading += velocities[j]
								centre += positions[j]
								if square < PERSONAL_SPACE * PERSONAL_SPACE:
									apart -= offset * (1.0 / maxf(square, 1.0))
							seen += 1
						j = next[j]
			var target := player_position if (player_position - p).length_squared() < CHASE_RADIUS * CHASE_RADIUS \
					else BEACON
			var steer := (_normal(target - p) * top_speed - v) * 2.0 + apart * 900.0
			if neighbours > 0:
				steer += (heading * (1.0 / neighbours) - v) * 0.5 + (centre * (1.0 / neighbours) - p) * 0.8
			v += steer * dt
			if v.length() > top_speed:
				v = _normal(v) * top_speed
			p += v * dt
			positions[i] = p
			velocities[i] = v
			if (p - BEACON).length_squared() < BEACON_RADIUS * BEACON_RADIUS:
				dead[i] = 1
				beacon_health -= 1
			elif (p - player_position).length_squared() < PLAYER_RADIUS * PLAYER_RADIUS:
				dead[i] = 1
		if beacon_health == 0:
			break


func _compact_drones() -> void:
	var kept := 0
	for i in positions.size():
		if dead[i] == 0:
			positions[kept] = positions[i]
			velocities[kept] = velocities[i]
			kept += 1
	positions.resize(kept)
	velocities.resize(kept)
	dead.resize(kept)
	dead.fill(0)


func _compact_bullets() -> void:
	var kept := 0
	for i in bullet_positions.size():
		if bullet_dead[i] == 0:
			bullet_positions[kept] = bullet_positions[i]
			bullet_velocities[kept] = bullet_velocities[i]
			bullet_life[kept] = bullet_life[i]
			kept += 1
	bullet_positions.resize(kept)
	bullet_velocities.resize(kept)
	bullet_life.resize(kept)
	bullet_dead.resize(kept)
	bullet_dead.fill(0)


func step_game(dt: float) -> void:
	if over:
		return
	var started := false
	if positions.is_empty() and to_spawn == 0:
		rest -= dt
		if rest <= 0.0:
			wave += 1
			to_spawn = 150 * wave + 50 * wave * wave
			rest = 2.5
			started = true
	_spawn()
	_build_hash()
	_move_bullets(dt)
	_move_drones(dt)
	_compact_drones()
	_compact_bullets()
	if started:
		wave_started.emit(wave)
	if beacon_health == 0:
		over = true
		game_over.emit(score)


func fire(origin: Vector2, direction: Vector2) -> void:
	var aim := _normal(direction)
	if over or aim.length_squared() == 0.0:
		return
	for turn in [-0.06, 0.0, 0.06]:
		if bullet_positions.size() == MAX_BULLETS:
			break
		bullet_positions.append(origin)
		bullet_velocities.append(Vector2(aim.x * cos(turn) - aim.y * sin(turn),
				aim.x * sin(turn) + aim.y * cos(turn)) * BULLET_SPEED)
		bullet_life.append(BULLET_LIFE)
		bullet_dead.append(0)


func nearest_drone(from: Vector2) -> Vector2:
	var best := from
	var square := INF
	for p in positions:
		if (p - from).length_squared() < square:
			square = (p - from).length_squared()
			best = p
	return best


func get_drone_positions() -> PackedVector2Array:
	return positions


## The MultiMesh TRANSFORM_2D data, as Swarm_Simulation.Fill_Drones and Fill_Bullets write it.
func draw(drone_mesh: MultiMesh, bullet_mesh: MultiMesh, drone_buffer: PackedFloat32Array,
		bullet_buffer: PackedFloat32Array) -> void:
	_fill(drone_buffer, positions, velocities, false)
	_fill(bullet_buffer, bullet_positions, bullet_velocities, true)
	drone_mesh.buffer = drone_buffer
	drone_mesh.visible_instance_count = positions.size()
	bullet_mesh.buffer = bullet_buffer
	bullet_mesh.visible_instance_count = bullet_positions.size()


static func _fill(buffer: PackedFloat32Array, at: PackedVector2Array, facing: PackedVector2Array, flip: bool) -> void:
	for i in at.size():
		var u := Vector2(0.0, 1.0) if facing[i].length_squared() < 1.0e-6 else _normal(facing[i])
		var y := -u if flip else u
		var f := i * 8
		buffer[f] = y.y
		buffer[f + 1] = y.x
		buffer[f + 2] = 0.0
		buffer[f + 3] = at[i].x
		buffer[f + 4] = -y.x
		buffer[f + 5] = y.y
		buffer[f + 6] = 0.0
		buffer[f + 7] = at[i].y
