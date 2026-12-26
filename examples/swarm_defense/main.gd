extends Node2D
## Hold the beacon. WASD moves, the mouse aims, the left button fires; R restarts after the beacon falls, Tab restarts
## on the other engine. AdaSwarm runs the drones and bullets, or reference.gd does the same in GDScript; this script
## runs the ship, the HUD and the sound.
## Run with -- --selftest for an autopilot game that checks the swarm, then quits; with -- --benchmark to time the Ada
## and GDScript swarms at 500 to 4000 drones.

const SwarmReference = preload("res://reference.gd")
const SHIP_SPEED := 320.0
const FIRE_INTERVAL := 0.09

@onready var swarm: AdaSwarm = $Swarm
@onready var drone_mesh: MultiMesh = $Swarm/Drones.multimesh
@onready var bullet_mesh: MultiMesh = $Swarm/Bullets.multimesh
var sim: Object  # The game being played: swarm, or reference.
var reference: SwarmReference  # The GDScript swarm, when it is the one playing.
var drone_buffer := PackedFloat32Array()
var bullet_buffer := PackedFloat32Array()
var gdscript_step_usec := 0
var gdscript_draw_usec := 0
@onready var player: Sprite2D = $Player
@onready var beacon: Sprite2D = $Beacon
var cooldown := 0.0
var hud: Label
var banner: Label
var health_bar: ProgressBar
var banner_time := 0.0
var sounds := {}


func _ready() -> void:
	$Background.texture = _texture("darkPurple.png")
	beacon.texture = _texture("shield_gold.png")
	player.texture = _texture("playerShip1_blue.png")
	$Swarm/Drones.texture = _texture("enemyRed1.png")
	$Swarm/Bullets.texture = _texture("laserBlue01.png")
	swarm.attach(drone_mesh, bullet_mesh)
	drone_buffer.resize(SwarmReference.MAX_DRONES * 8)
	bullet_buffer.resize(SwarmReference.MAX_BULLETS * 8)
	if "--selftest" in OS.get_cmdline_user_args():
		_self_test()
		return
	if "--benchmark" in OS.get_cmdline_user_args():
		_benchmark()
		return
	for name in ["sfx_laser1", "sfx_lose", "sfx_zap"]:
		var stream := AudioStreamPlayer.new()
		stream.stream = AudioStreamOggVorbis.load_from_file("res://assets/%s.ogg" % name)
		stream.max_polyphony = 4
		add_child(stream)
		sounds[name] = stream
	sounds["sfx_laser1"].volume_db = -14.0
	_build_hud()
	_play(false, 1)


## Start a new game on the GDScript swarm or the Ada one.
func _play(gdscript: bool, game_seed: int) -> void:
	if sim != null:
		sim.wave_started.disconnect(_on_wave_started)
		sim.game_over.disconnect(_on_game_over)
	swarm.restart(game_seed)
	swarm.set_physics_process(not gdscript)
	reference = SwarmReference.new(game_seed) if gdscript else null
	sim = reference if gdscript else swarm
	sim.wave_started.connect(_on_wave_started)
	sim.game_over.connect(_on_game_over)
	sim.player_position = player.position
	health_bar.max_value = sim.beacon_health
	banner_time = 0.0


## Loaded from the file at run time, as is everything in assets/: a fresh checkout has no imported copies.
func _texture(file: String) -> Texture2D:
	return ImageTexture.create_from_image(Image.load_from_file("res://assets/" + file))


func _build_hud() -> void:
	var layer := CanvasLayer.new()
	add_child(layer)
	var theme := Theme.new()
	var font := FontFile.new()
	font.load_dynamic_font("res://assets/kenvector_future.ttf")
	theme.default_font = font
	theme.default_font_size = 18
	var box := VBoxContainer.new()
	box.position = Vector2(16, 12)
	box.theme = theme
	layer.add_child(box)
	hud = Label.new()
	box.add_child(hud)
	health_bar = ProgressBar.new()
	health_bar.max_value = swarm.beacon_health
	health_bar.custom_minimum_size = Vector2(260, 14)
	health_bar.show_percentage = false
	box.add_child(health_bar)
	banner = Label.new()
	banner.theme = theme
	banner.add_theme_font_size_override("font_size", 40)
	banner.horizontal_alignment = HORIZONTAL_ALIGNMENT_CENTER
	banner.size = Vector2(1280, 60)
	banner.position = Vector2(0, 200)
	layer.add_child(banner)


func _on_wave_started(wave: int) -> void:
	banner.text = "Wave %d" % wave
	banner_time = 2.0
	sounds["sfx_zap"].play()


func _on_game_over(score: int) -> void:
	banner.text = "Beacon lost - %d drones downed\nPress R to play again" % score
	banner_time = INF
	sounds["sfx_lose"].play()


## Firing is on the physics tick, with the swarm, so the fire rate is the same at any frame rate. AdaSwarm steps itself
## after this, as a child; the GDScript swarm is stepped here.
func _physics_process(delta: float) -> void:
	if hud == null:
		return
	cooldown = maxf(cooldown - delta, 0.0)
	if Input.is_mouse_button_pressed(MOUSE_BUTTON_LEFT) and cooldown <= 0.0 and not sim.over:
		cooldown = FIRE_INTERVAL
		var aim := get_global_mouse_position() - player.position
		sim.fire(player.position + aim.normalized() * 30.0, aim)
		sounds["sfx_laser1"].play()
	if reference != null:
		var start := Time.get_ticks_usec()
		reference.step_game(delta)
		gdscript_step_usec = Time.get_ticks_usec() - start
		start = Time.get_ticks_usec()
		reference.draw(drone_mesh, bullet_mesh, drone_buffer, bullet_buffer)
		gdscript_draw_usec = Time.get_ticks_usec() - start


func _unhandled_input(event: InputEvent) -> void:
	if hud != null and event is InputEventKey and event.pressed and not event.echo and event.keycode == KEY_TAB:
		_play(reference == null, Time.get_ticks_usec())


func _process(delta: float) -> void:
	if hud == null:
		return
	var move := Input.get_vector(&"ui_left", &"ui_right", &"ui_up", &"ui_down")
	move += Vector2(float(Input.is_key_pressed(KEY_D)) - float(Input.is_key_pressed(KEY_A)),
			float(Input.is_key_pressed(KEY_S)) - float(Input.is_key_pressed(KEY_W)))
	player.position = (player.position + move.limit_length(1.0) * SHIP_SPEED * delta).clamp(Vector2(20, 20),
			Vector2(1260, 700))
	var aim := get_global_mouse_position() - player.position
	player.rotation = aim.angle() + PI / 2.0
	sim.player_position = player.position
	if sim.over and Input.is_key_pressed(KEY_R):
		_play(reference != null, Time.get_ticks_usec())
	beacon.rotation += delta
	beacon.modulate = Color.WHITE.lerp(Color.RED, 1.0 - float(sim.beacon_health) / health_bar.max_value)
	banner_time -= delta
	banner.visible = banner_time > 0.0
	health_bar.value = sim.beacon_health
	var timing := "Ada step %.2f ms" % (swarm.step_usec / 1000.0) if reference == null else \
			"GDScript step %.2f ms + draw %.2f ms" % [gdscript_step_usec / 1000.0, gdscript_draw_usec / 1000.0]
	hud.text = "Wave %d   Score %d   Drones %d   %d fps\n%s   (Tab: switch engine)" % [sim.wave, sim.score, sim.drones,
			Engine.get_frames_per_second(), timing]


## An autopilot circles the beacon shooting at the nearest drone for three waves, then stops and lets the beacon fall.
## Stepped by hand at 60 Hz, faster than real time.
func _self_test() -> void:
	swarm.set_physics_process(false)
	var failures: Array[String] = []
	var waves: Array[int] = []
	var scores: Array[int] = []
	swarm.wave_started.connect(func(wave: int) -> void: waves.append(wave))
	swarm.game_over.connect(func(score: int) -> void: scores.append(score))
	swarm.restart(7)
	var most_drones := 0
	var drawn_ok := true
	var tick := 0
	while swarm.wave < 3 and tick < 60 * 180 and not swarm.over:
		var angle := tick / 60.0 * 0.8
		var ship := Vector2(640, 360) + Vector2(cos(angle), sin(angle)) * 110.0
		swarm.player_position = ship
		if tick % 5 == 0 and swarm.drones > 0:
			swarm.fire(ship, swarm.nearest_drone(ship) - ship)
		swarm.step_game(1.0 / 60.0)
		most_drones = maxi(most_drones, swarm.drones)
		var mesh: MultiMesh = $Swarm/Drones.multimesh
		if mesh.visible_instance_count != swarm.drones:
			drawn_ok = false
		elif swarm.drones > 0 and not Rect2(-40, -40, 1360, 800).has_point(mesh.get_instance_transform_2d(0).origin):
			drawn_ok = false
		tick += 1
	if swarm.wave < 3:
		failures.append("the autopilot reached wave %d of 3 (beacon %d)" % [swarm.wave, swarm.beacon_health])
	if waves != [1, 2, 3]:
		failures.append("wave_started said %s" % [waves])
	if most_drones < 200:
		failures.append("at most %d drones flew at once" % most_drones)
	if swarm.score < 200:
		failures.append("the autopilot downed only %d drones" % swarm.score)
	if not drawn_ok:
		failures.append("the drone MultiMesh did not match the swarm")
	_check_reference(failures)
	var start := tick
	while not swarm.over and tick - start < 60 * 300:
		swarm.step_game(1.0 / 60.0)
		tick += 1
	if not swarm.over or swarm.beacon_health != 0:
		failures.append("the undefended beacon still stands at %d" % swarm.beacon_health)
	if scores != [swarm.score]:
		failures.append("game_over said %s for score %d" % [scores, swarm.score])
	print("waves %s, score %d, at most %d drones, %d ticks" % [waves, swarm.score, most_drones, tick])
	for failure in failures:
		print("EXAMPLE FAIL: ", failure)
	print("EXAMPLE PASS" if failures.is_empty() else "EXAMPLE FAIL")
	get_tree().quit(0 if failures.is_empty() else 1)


## The GDScript port against the Ada: the same spawns, then a second of the same inputs. Their floats differ in width
## (64 against 32 bits), so positions start apart by a rounding error that grows; they are compared within 0.01 px
## for the first 20 steps, and the drone count, score and beacon health must stay equal for all 60.
func _check_reference(failures: Array[String]) -> void:
	var ada: AdaSwarm = AdaSwarm.new()
	var gdscript := SwarmReference.new(11)
	ada.attach(drone_mesh, bullet_mesh)
	ada.restart(11)
	ada.spawn_now(600)
	gdscript.spawn_now(600)
	var worst := _distance(ada.get_drone_positions(), gdscript.get_drone_positions())
	if worst > 0.001:
		failures.append("the GDScript swarm spawned %.4f px from the Ada one" % worst)
	for tick in 60:
		for game in [ada, gdscript]:
			game.player_position = Vector2(400, 300) + Vector2(tick * 2.0, 0)
			if tick % 6 == 0:
				game.fire(Vector2(640, 360), Vector2.from_angle(tick * 0.3))
			game.step_game(1.0 / 60.0)
		if ada.drones != gdscript.drones or ada.score != gdscript.score or ada.beacon_health != gdscript.beacon_health:
			failures.append("after %d steps the swarms differ: Ada %d drones, score %d; GDScript %d drones, score %d" % [
					tick + 1, ada.drones, ada.score, gdscript.drones, gdscript.score])
			break
		if tick < 20:
			worst = maxf(worst, _distance(ada.get_drone_positions(), gdscript.get_drone_positions()))
		if tick == 0:  # Both draw into the same MultiMeshes: the Ada in step_game, the GDScript here.
			var ada_buffer := drone_mesh.buffer.slice(0, ada.drones * 8)
			gdscript.draw(drone_mesh, bullet_mesh, drone_buffer, bullet_buffer)
			var gdscript_buffer := drone_mesh.buffer.slice(0, gdscript.drones * 8)
			var gap := INF if ada_buffer.size() != gdscript_buffer.size() else 0.0
			for i in mini(ada_buffer.size(), gdscript_buffer.size()):
				gap = maxf(gap, absf(ada_buffer[i] - gdscript_buffer[i]))
			if gap > 0.01:
				failures.append("the GDScript swarm draws %.4f away from the Ada one" % gap)
	if worst > 0.01:
		failures.append("the GDScript swarm drifted %.4f px from the Ada one in 20 steps" % worst)
	print("GDScript port: %d drones, score %d after 60 steps, as the Ada; at most %.5f px apart in the first 20" % [
			gdscript.drones, gdscript.score, worst])
	var waves: Array[int] = []
	var fresh := SwarmReference.new(3)
	fresh.wave_started.connect(func(wave: int) -> void: waves.append(wave))
	ada.restart(3)
	for tick in 150:  # The first wave starts after 1.5 s and spawns over the next half second.
		ada.step_game(1.0 / 60.0)
		fresh.step_game(1.0 / 60.0)
		if ada.drones != fresh.drones:
			failures.append("%d steps into a new game, Ada has %d drones, GDScript %d" % [tick + 1, ada.drones,
					fresh.drones])
			break
	if waves != [1] or fresh.drones == 0:
		failures.append("the GDScript swarm's first wave: %s, %d drones" % [waves, fresh.drones])
	ada.free()


## The largest distance between matching points; INF when the counts differ.
static func _distance(a: PackedVector2Array, b: PackedVector2Array) -> float:
	if a.size() != b.size():
		return INF
	var worst := 0.0
	for i in a.size():
		worst = maxf(worst, a[i].distance_to(b[i]))
	return worst


## Each swarm with the same drones for 60 steps of 1/60 s, step and draw timed apart.
func _benchmark() -> void:
	print("drones | Ada step | Ada step+draw | GDScript step | GDScript draw | GDScript/Ada (step+draw)")
	for count in [500, 1000, 2000, 4000]:
		swarm.set_physics_process(false)
		swarm.restart(5)
		swarm.spawn_now(count)
		var ada_step := 0
		var start := Time.get_ticks_usec()
		for tick in 60:
			swarm.step_game(1.0 / 60.0)
			ada_step += swarm.step_usec
		var ada_total := Time.get_ticks_usec() - start
		var gdscript := SwarmReference.new(5)
		gdscript.spawn_now(count)
		var gd_step := 0
		var gd_draw := 0
		for tick in 60:
			start = Time.get_ticks_usec()
			gdscript.step_game(1.0 / 60.0)
			gd_step += Time.get_ticks_usec() - start
			start = Time.get_ticks_usec()
			gdscript.draw(drone_mesh, bullet_mesh, drone_buffer, bullet_buffer)
			gd_draw += Time.get_ticks_usec() - start
		print("%6d | %5.2f ms | %10.2f ms | %10.2f ms | %10.2f ms | %.0fx" % [count, ada_step / 60000.0,
				ada_total / 60000.0, gd_step / 60000.0, gd_draw / 60000.0, float(gd_step + gd_draw) / ada_total])
	get_tree().quit()
