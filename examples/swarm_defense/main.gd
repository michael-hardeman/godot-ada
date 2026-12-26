extends Node2D
## Hold the beacon. WASD moves, the mouse aims, the left button fires; R restarts after the beacon falls.
## AdaSwarm runs the drones and bullets; this script runs the ship, the HUD and the sound.
## Run with -- --selftest for an autopilot game that checks the swarm, then quits.

const SHIP_SPEED := 320.0
const FIRE_INTERVAL := 0.09

@onready var swarm: AdaSwarm = $Swarm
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
	swarm.attach($Swarm/Drones.multimesh, $Swarm/Bullets.multimesh)
	if "--selftest" in OS.get_cmdline_user_args():
		_self_test()
		return
	for name in ["sfx_laser1", "sfx_lose", "sfx_zap"]:
		var stream := AudioStreamPlayer.new()
		stream.stream = AudioStreamOggVorbis.load_from_file("res://assets/%s.ogg" % name)
		stream.max_polyphony = 4
		add_child(stream)
		sounds[name] = stream
	sounds["sfx_laser1"].volume_db = -14.0
	_build_hud()
	swarm.wave_started.connect(_on_wave_started)
	swarm.game_over.connect(_on_game_over)
	swarm.player_position = player.position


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
	swarm.player_position = player.position
	cooldown -= delta
	if Input.is_mouse_button_pressed(MOUSE_BUTTON_LEFT) and cooldown <= 0.0 and not swarm.over:
		cooldown = FIRE_INTERVAL
		swarm.fire(player.position + aim.normalized() * 30.0, aim)
		sounds["sfx_laser1"].play()
	if swarm.over and Input.is_key_pressed(KEY_R):
		swarm.restart(Time.get_ticks_usec())
		health_bar.max_value = swarm.beacon_health
		banner_time = 0.0
	beacon.rotation += delta
	beacon.modulate = Color.WHITE.lerp(Color.RED, 1.0 - float(swarm.beacon_health) / health_bar.max_value)
	banner_time -= delta
	banner.visible = banner_time > 0.0
	health_bar.value = swarm.beacon_health
	hud.text = "Wave %d   Score %d   Drones %d   Ada step %.2f ms   %d fps" % [swarm.wave, swarm.score, swarm.drones,
			swarm.step_usec / 1000.0, Engine.get_frames_per_second()]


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
