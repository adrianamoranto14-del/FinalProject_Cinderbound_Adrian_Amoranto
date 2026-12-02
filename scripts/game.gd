extends Node2D
# Emberfall Vale - main game script (Godot 4). Everything is built from code on top of the asset pack.

signal dlg_done

const TS = 32
const W = 800
const H = 480
const OW = 40
const OH = 26
const DW = 24
const DH = 22
const IMGS = ["body","ninja","sword","katana","grass","dungeon","dungeon_entrance","Shadow","slime","goblin","title","npc","npc2","shk","gui","bars","items","checkbox","torch","chest","fish","shop","cloak","hand","beam","spin","boomerang","smoke","explode","demon","reaper","mino","fdemon","nborne","dproj"]
const INV = ["heal", "mana", "apple", "gel", "ore", "stick", "key"]
const NAMES = {"heal": "Heal Potion", "mana": "Mana Potion", "apple": "Apple", "gel": "Slime Gel", "ore": "Goblin Ore", "stick": "Stick"}
const SAVE = "user://emberfall_save.json"
const BUILD = "build 3.2 - Cinderbound"
const SETTINGS_FILE = "user://emberfall_settings.cfg"
var FLOORS = [
	{},
	{"name": "The Magma Cellars", "amb": Color(0.30, 0.33, 0.50), "torch": Color(1.0, 0.62, 0.3), "sl": 10, "gb": 0, "fd": 0, "nb": 0, "el": 0.10},
	{"name": "The Goblin Warrens", "amb": Color(0.24, 0.38, 0.30), "torch": Color(0.6, 1.0, 0.45), "sl": 4, "gb": 8, "fd": 0, "nb": 0, "el": 0.14},
	{"name": "The Violet Catacombs", "amb": Color(0.34, 0.27, 0.50), "torch": Color(0.75, 0.5, 1.0), "sl": 0, "gb": 7, "fd": 6, "nb": 0, "el": 0.20},
	{"name": "The Ember Throne", "amb": Color(0.40, 0.22, 0.26), "torch": Color(1.0, 0.35, 0.25), "sl": 0, "gb": 0, "fd": 8, "nb": 7, "el": 0.25}]
var FMAPS = [
	{},
	{"rows": [
		"##############################",
		"##############################",
		"######t####t######t####t######",
		"###LLL.....................###",
		"###LLL..................>..###",
		"###.....p............p.....###",
		"###...........B............###",
		"###.....p............p.....###",
		"###.....................LLL###",
		"###.....................LLL###",
		"##############GG##############",
		"#####t###t####GG####t###t#####",
		"##b........................b##",
		"##.C.....S....ss....S.......##",
		"##............ss............##",
		"##..........................##",
		"##LLLL..LLLLLL..LLLLLL..LLLL##",
		"##LLLL..LLLLLL..LLLLLL..LLLL##",
		"##..........................##",
		"##....ss..............ss....##",
		"##...Sss...oo.........ssS...##",
		"##.........oo.....oo.......b##",
		"##bb..............oo.......b##",
		"##..........................##",
		"##############.E##############",
		"##############XX##############"
	], "arena": Rect2i(3, 3, 24, 7)},
	{"rows": [
		"##########t###t######t###t########",
		"########....................######",
		"######...k...............>...#####",
		"######.....S.....B......S....#####",
		"########.....................#####",
		"#######..k....S......S....k...####",
		"#######................#.....#####",
		"########.#.#.###GG##.#.#..########",
		"###########.####GG#######.########",
		"################..################",
		"#############t##..################",
		"###.#########.#....#t#############",
		"##..########...##.##.#######.#####",
		"##.....b#.b.......#.#..b.#.....b##",
		"##.C....#..p..........p..##.....##",
		"##..........o........o..........##",
		"##..k......p..........p..#...k.###",
		"##......#................#.....###",
		"##.b.S....#.#.#....###.#.#b.S...##",
		"##......#######ssss#######......##",
		"##.....########ssss########..#####",
		"######.#####..#....#.#############",
		"############.....$....############",
		"##############......##############",
		"###########...........############",
		"###########..##.EE....############",
		"#############........#############",
		"################XX################"
	], "arena": Rect2i(9, 2, 18, 4)},
	{"rows": [
		"################################",
		"############t######t############",
		"##########............##########",
		"#########...c..cc.>....#########",
		"########..S..........S..########",
		"########...p........p...########",
		"########.......B........########",
		"########..S..........S..########",
		"#########...cc.cc..c...#########",
		"##########............##########",
		"###############GG###############",
		"#######t####t##GG##t####t#######",
		"##............................##",
		"##.C........c......c..........##",
		"##..SSSSSSS..........SSSSSSS..##",
		"##..SSSSSSS..........SSSSSSS..##",
		"##c..........p....p..........c##",
		"##....oo......ssss......oo....##",
		"##............ssss............##",
		"##..SSSSSSS..........SSSSSSS..##",
		"##..SSSSSSS..........SSSSSSS..##",
		"##.c.........p....p.........c.##",
		"##............................##",
		"##............................##",
		"##.c........................c.##",
		"##b........b........b........b##",
		"###############E.###############",
		"###############XX###############"
	], "arena": Rect2i(9, 3, 14, 6)},
	{"rows": [
		"##############################",
		"#########t##t####t##t#########",
		"#####LLL..............LLL#####",
		"#####LLL.u....rr....u.LLL#####",
		"#####LLL......rr......LLL#####",
		"#####LLL.....Brr......LLL#####",
		"#####LLL......rr......LLL#####",
		"#####LLL..F...rr...F..LLL#####",
		"#####LLL......rr......LLL#####",
		"#####LLL....F.rr.F....LLL#####",
		"#####LLL......rr......LLL#####",
		"##############GG##############",
		"########t##t##GG##t##t########",
		"####LLL.......rr.......LLL####",
		"####LLLbS.....rr.....SbLLL####",
		"####LLL....ss.rr.......LLL####",
		"####LLL..p.ss.rr....p..LLL####",
		"####LLL.......rr.......LLL####",
		"####LLL.....F.rr.F.....LLL####",
		"####LLL.......rr.......LLL####",
		"####LLLb.p....rr....p..LLL####",
		"####LLL.......rr.......LLL####",
		"####LLL......FrrF......LLL####",
		"####LLL.......rr.......LLL####",
		"####LLL..p....rr.ss.p..LLL####",
		"####LLL.......rr.ss....LLL####",
		"####LLLCS.....rr.....SbLLL####",
		"####LLL....$..rr.......LLL####",
		"##############E.##############",
		"##############XX##############"
	], "arena": Rect2i(8, 3, 14, 7)}
]
var PAL = [
	{},
	{"face": Color("#2c3659"), "mortar": Color("#1a2140"), "hi": Color("#56639a"), "lo": Color("#141a33"), "cap": Color("#3b4673"), "caphi": Color("#8895c7"), "capsh": Color("#2a3358"), "side": Color("#222a4a"), "void": Color("#0b0f1e"), "void2": Color("#0e1326")},
	{"face": Color("#5b4330"), "mortar": Color("#3a2a1d"), "hi": Color("#8a6a48"), "lo": Color("#2a1c12"), "cap": Color("#7a5a3c"), "caphi": Color("#b08a60"), "capsh": Color("#4a3624"), "side": Color("#40301f"), "void": Color("#150e09"), "void2": Color("#1b120c")},
	{"face": Color("#3b2f5c"), "mortar": Color("#241b3d"), "hi": Color("#7a66b0"), "lo": Color("#1a1330"), "cap": Color("#4c3f78"), "caphi": Color("#9a85d0"), "capsh": Color("#2e2450"), "side": Color("#2b2248"), "void": Color("#0c0817"), "void2": Color("#100a1e")},
	{"face": Color("#3a1c22"), "mortar": Color("#240f14"), "hi": Color("#8a3b3b"), "lo": Color("#16090c"), "cap": Color("#52262d"), "caphi": Color("#b8564a"), "capsh": Color("#2e1318"), "side": Color("#32171c"), "void": Color("#100507"), "void2": Color("#1a090c")}]
var BOSSES = [
	{},
	{"name": "THE DEMON SLIME", "sub": "Guardian of the Cellars", "who": "Demon Slime", "hp": 24, "lines": ["Gloop... who dares wake me?", "I swallowed the last hero whole!", "Come closer... I am SO hungry!"]},
	{"name": "THE UNDEAD EXECUTIONER", "sub": "Reaper of the Warrens", "who": "Executioner", "hp": 34, "lines": ["Another neck for my scythe...", "The Warrens belong to the dead now.", "Kneel, little knight. Kneel!"]},
	{"name": "THE MINOTAUR", "sub": "Warden of the Catacombs", "who": "Minotaur", "hp": 42, "lines": ["GRRRAAAH! Fresh meat!", "No one leaves my labyrinth alive.", "Run if you like. I will hunt you down!"]},
	{"name": "MALGRATH", "sub": "The Ember Wizard", "who": "Malgrath", "hp": 56, "lines": ["Another fool seeks my crown?", "I have burned a hundred heroes to ash.", "Come, little knight... let the flames decide!"]}]
const MUS = {"title":"res://assets/music/waves.mp3","1":"res://assets/music/example_music_01.ogg","2":"res://assets/music/example_music_02.ogg","3":"res://assets/music/example_music_03.ogg"}

var T = {}
var F = {}
var P = {}
var st = "title"
var sel = 0
var t = 0.0
var sc = "over"
var dlg = null
var toast_s = ""
var toast_t = 0.0
var shop_sel = 0
var inv_sel = 0
var visits = 0
var floor_n = 1
var deepest = 0
var fl = []
var meteors = []
var hitstop = 0.0
var vol_master = 0.8
var vol_music = 0.7
var vol_sfx = 0.8
var opt_shake = true
var opt_text = true
var set_sel = 0
var set_from = "title"
var pause_sel = 0
var quest_mode = 1
var map_mode = 0
var help_mode = 0
var dark = 0.0
var has_save = false
var barrels = []
var spike_tiles = []
var lamp_lights = []
var shake = 0.0
var fade = 1.0
var bars = 0.0
var cap = ""
var cap_a = 0.0
var card = ""
var card2 = ""
var card_a = 0.0
var flash = 0.0
var cred_t = 0.0
var cam_free = false
var cur_music = ""
var seen = false
var boss_seen = false
var hint = ""
var cam
var hud
var mod_node
var music_player
var light_tex
var plight = null
var scene_nodes = []
var tlights = []
var p = {}
var Q = []
var en = []
var fx = []
var pops = []
var fb = []
var coins = []
var boss = null
var corpse = null
var chest = {"x": 3.0 * TS, "y": 12.0 * TS, "o": false}
var door = {"o": false, "k": 0.0}
var elder = {"x": 12.0 * TS + 16, "y": 11.0 * TS + 20}
var shopk = {"x": 10.0 * TS + 16, "y": 9.0 * TS + 26}
var mira = {"x": 21.0 * TS, "y": 18.0 * TS + 10}
var ow_path = {}
var ow_trees = {}
var ow_rocks = {}
var ow_pond = {}
var ow_deco = {}
var lamps = [Vector2i(6, 10), Vector2i(15, 10), Vector2i(6, 15), Vector2i(15, 15), Vector2i(29, 7), Vector2i(34, 7), Vector2i(19, 14), Vector2i(22, 14)]
var torch_tiles = []
var dgrid = []
var dw = 24
var dh = 22
var ar0 = Vector2.ZERO
var ar1 = Vector2.ZERO
var gate_tl = Vector2i(-1, -1)
var stairs_tl = Vector2i(-1, -1)
var spawn_pos = Vector2.ZERO
var shop_tl = Vector2i(-1, -1)
var shop_pos = Vector2.ZERO
var floor_sel = 0
var boss_pos = Vector2.ZERO
var fire_tiles = []
var lava_pts = []
var spawn_tiles = []
var obj_items = []

# ---------------------------------------------------------------- setup
func _ready():
	randomize()
	for k in IMGS: T[k] = load("res://assets/img/%s.png" % k)
	F["m5"] = load("res://assets/fonts/m5x7.ttf")
	F["ab"] = load("res://assets/fonts/abaddon_bold.ttf")
	T["dprops"] = load("res://assets/extra/dungeon_props.png")
	build_overworld()
	var g = Gradient.new()
	g.set_color(0, Color(1, 1, 1, 1))
	g.set_color(1, Color(1, 1, 1, 0))
	light_tex = GradientTexture2D.new()
	light_tex.gradient = g
	light_tex.fill = GradientTexture2D.FILL_RADIAL
	light_tex.fill_from = Vector2(0.5, 0.5)
	light_tex.fill_to = Vector2(1.0, 0.5)
	light_tex.width = 256
	light_tex.height = 256
	cam = Camera2D.new()
	cam.position_smoothing_enabled = true
	cam.position_smoothing_speed = 7.0
	add_child(cam)
	cam.make_current()
	mod_node = CanvasModulate.new()
	add_child(mod_node)
	music_player = AudioStreamPlayer.new()
	add_child(music_player)
	load_settings()
	setup_audio()
	var cl = CanvasLayer.new()
	cl.layer = 9
	add_child(cl)
	hud = Control.new()
	hud.set_script(load("res://scripts/hud.gd"))
	hud.g = self
	hud.size = Vector2(W, H)
	cl.add_child(hud)
	# cinematic colour-grade + vignette
	var cl2 = CanvasLayer.new()
	cl2.layer = 8
	add_child(cl2)
	var cr = ColorRect.new()
	cr.size = Vector2(W, H)
	cr.mouse_filter = Control.MOUSE_FILTER_IGNORE
	var sh = Shader.new()
	sh.code = "shader_type canvas_item;\nuniform sampler2D scr : hint_screen_texture, filter_linear_mipmap;\nvoid fragment(){ vec2 uv=SCREEN_UV; vec3 c=texture(scr,uv).rgb; float v=1.0-smoothstep(0.25,0.85,distance(uv,vec2(0.5))); c*=mix(0.5,1.0,v); c=mix(c,c*vec3(1.06,1.0,0.92),0.5); c=pow(c,vec3(0.96)); COLOR=vec4(c,1.0); }"
	var mat = ShaderMaterial.new()
	mat.shader = sh
	cr.material = mat
	cl2.add_child(cr)
	fade = 0.0
	reset_game()
	has_save = FileAccess.file_exists(SAVE)
	mus("title")

func reset_game():
	p = {"x": 112.0, "y": 408.0, "hp": 100, "mhp": 100, "mp": 60.0, "mmp": 60, "items": {"heal": 2, "mana": 1, "apple": 0, "gel": 0, "ore": 0, "stick": 0}, "xp": 0, "lv": 1, "coin": 0, "key": false, "sw": 0, "boom": false, "ninja": false, "katana": false, "dir": "r", "atk": 0.0, "cd": 0.0, "inv": 0.0, "fs": 0.0, "fr": -1, "did": true, "bm": null, "sta": 100.0, "sta_d": 0.0, "blk": false, "blk_t": 0.0, "roll": 0.0, "rv": Vector2.ZERO, "stun": 0.0}
	Q = [["Talk to the Elder", false], ["Slay the Demon Slime", false], ["Slay the Undead Executioner", false], ["Slay the Minotaur", false], ["Slay Malgrath", false]]
	chest.o = false
	door.o = false
	door.k = 0.0
	seen = false
	boss_seen = false
	fl = []
	for i in range(5):
		fl.append({"chest": false, "door": false, "dead": false, "seen": false})
	floor_n = 1
	deepest = 0
	boss = null

func _unhandled_input(ev):
	if ev is InputEventKey and ev.pressed and not ev.echo:
		if ev.physical_keycode == KEY_F11:
			var wm = DisplayServer.window_get_mode()
			DisplayServer.window_set_mode(DisplayServer.WINDOW_MODE_WINDOWED if wm == DisplayServer.WINDOW_MODE_FULLSCREEN else DisplayServer.WINDOW_MODE_FULLSCREEN)
		P[ev.physical_keycode] = true

func pr(k):
	return P.has(k)

func held(k):
	return Input.is_physical_key_pressed(k)

# ---------------------------------------------------------------- helpers
func setup_audio():
	for nm in ["Music", "SFX"]:
		if AudioServer.get_bus_index(nm) == -1:
			AudioServer.add_bus()
			var i = AudioServer.bus_count - 1
			AudioServer.set_bus_name(i, nm)
			AudioServer.set_bus_send(i, "Master")
	music_player.bus = "Music"
	apply_audio()

func apply_audio():
	var names = ["Master", "Music", "SFX"]
	var vols = [vol_master, vol_music, vol_sfx]
	for i in range(3):
		var bi = AudioServer.get_bus_index(names[i])
		if bi >= 0:
			AudioServer.set_bus_volume_db(bi, linear_to_db(maxf(vols[i], 0.0001)))
			AudioServer.set_bus_mute(bi, vols[i] <= 0.001)

func is_fullscreen():
	return DisplayServer.window_get_mode() == DisplayServer.WINDOW_MODE_FULLSCREEN

func toggle_fullscreen():
	DisplayServer.window_set_mode(DisplayServer.WINDOW_MODE_WINDOWED if is_fullscreen() else DisplayServer.WINDOW_MODE_FULLSCREEN)

func save_settings():
	var cf = ConfigFile.new()
	cf.set_value("audio", "master", vol_master)
	cf.set_value("audio", "music", vol_music)
	cf.set_value("audio", "sfx", vol_sfx)
	cf.set_value("game", "shake", opt_shake)
	cf.set_value("game", "text", opt_text)
	cf.set_value("video", "fullscreen", is_fullscreen())
	cf.save(SETTINGS_FILE)

func load_settings():
	var cf = ConfigFile.new()
	if cf.load(SETTINGS_FILE) != OK:
		return
	vol_master = clampf(float(cf.get_value("audio", "master", 0.8)), 0.0, 1.0)
	vol_music = clampf(float(cf.get_value("audio", "music", 0.7)), 0.0, 1.0)
	vol_sfx = clampf(float(cf.get_value("audio", "sfx", 0.8)), 0.0, 1.0)
	opt_shake = bool(cf.get_value("game", "shake", true))
	opt_text = bool(cf.get_value("game", "text", true))
	if bool(cf.get_value("video", "fullscreen", false)):
		DisplayServer.window_set_mode(DisplayServer.WINDOW_MODE_FULLSCREEN)

func update_settings():
	var n = 7
	if pr(KEY_W) or pr(KEY_UP):
		set_sel = (set_sel + n - 1) % n
		sfx("menu_focus", 0.5)
	if pr(KEY_S) or pr(KEY_DOWN):
		set_sel = (set_sel + 1) % n
		sfx("menu_focus", 0.5)
	var dx = int(pr(KEY_D) or pr(KEY_RIGHT)) - int(pr(KEY_A) or pr(KEY_LEFT))
	var act = pr(KEY_ENTER) or pr(KEY_SPACE) or pr(KEY_E)
	if dx != 0:
		if set_sel == 0:
			vol_master = clampf(snappedf(vol_master + dx * 0.1, 0.1), 0.0, 1.0)
			apply_audio()
			sfx("menu_focus", 0.6)
		elif set_sel == 1:
			vol_music = clampf(snappedf(vol_music + dx * 0.1, 0.1), 0.0, 1.0)
			apply_audio()
		elif set_sel == 2:
			vol_sfx = clampf(snappedf(vol_sfx + dx * 0.1, 0.1), 0.0, 1.0)
			apply_audio()
			sfx("item_pickup", 0.6)
		elif set_sel >= 3 and set_sel <= 5:
			act = true
	if act:
		if set_sel == 3:
			opt_shake = not opt_shake
			sfx("menu_focus", 0.5)
		elif set_sel == 4:
			opt_text = not opt_text
			sfx("menu_focus", 0.5)
		elif set_sel == 5:
			toggle_fullscreen()
			sfx("menu_focus", 0.5)
	if pr(KEY_ESCAPE) or (act and set_sel == 6):
		save_settings()
		st = set_from
		sfx("menu_select", 0.5)

func sfx(n, v = 0.6):
	var a = AudioStreamPlayer.new()
	a.stream = load("res://assets/sfx/%s.wav" % n)
	a.volume_db = linear_to_db(v)
	a.bus = "SFX"
	add_child(a)
	a.finished.connect(a.queue_free)
	a.play()

func mus(k):
	if cur_music == k:
		return
	cur_music = k
	if k == "":
		music_player.stop()
		return
	var s = load(MUS[k])
	s.loop = true
	music_player.stream = s
	music_player.volume_db = -9.0
	music_player.play()

func dist(a, b):
	return Vector2(a.x - b.x, a.y - b.y).length()

func wait(s):
	await get_tree().create_timer(s, true, false, true).timeout

func tween_to(prop, v, secs):
	var tw = create_tween()
	tw.tween_property(self, prop, v, secs)
	await tw.finished

func pan(pos, z, secs):
	cam_free = true
	cam.position_smoothing_enabled = false
	var tw = create_tween().set_parallel(true).set_trans(Tween.TRANS_SINE).set_ease(Tween.EASE_IN_OUT)
	tw.tween_property(cam, "position", pos, secs)
	tw.tween_property(cam, "zoom", Vector2(z, z), secs)
	await tw.finished

func cam_release():
	cam_free = false
	cam.position_smoothing_enabled = true
	cam.zoom = Vector2(1, 1)

func caption(s, secs):
	cap = s
	var tw = create_tween()
	tw.tween_property(self, "cap_a", 1.0, 0.6)
	tw.tween_interval(secs)
	tw.tween_property(self, "cap_a", 0.0, 0.6)
	await tw.finished

func title_card(a, b, secs):
	card = a
	card2 = b
	var tw = create_tween()
	tw.tween_property(self, "card_a", 1.0, 0.8)
	tw.tween_interval(secs)
	tw.tween_property(self, "card_a", 0.0, 0.8)
	await tw.finished

func say(n, lines):
	dlg = {"n": n, "l": lines, "i": 0, "c": 0.0, "back": st}
	st = "dlg"
	await dlg_done

func walk_to(x, speed = 80.0):
	p.dir = "r" if x > p.x else "l"
	while absf(p.x - x) > 3.0:
		var d = get_process_delta_time()
		p.x += signf(x - p.x) * speed * d
		p.fs += d * 8.0
		await get_tree().process_frame
	p.fs = 0.0

func notify(s):
	toast_s = s
	toast_t = 3.0

func done(i):
	if Q[i][1]:
		return
	Q[i][1] = true
	sfx("notification")
	notify("Quest complete: " + Q[i][0])

# ---------------------------------------------------------------- world
func rect_set(d, a0, b0, a1, b1):
	for b in range(b0, b1 + 1):
		for a in range(a0, a1 + 1):
			d[Vector2i(a, b)] = true

func near_path(a, b, r = 1):
	for j in range(b - r, b + r + 1):
		for i in range(a - r, a + r + 1):
			if ow_path.has(Vector2i(i, j)):
				return true
	return false

func build_overworld():
	ow_path.clear()
	ow_trees.clear()
	ow_rocks.clear()
	ow_pond.clear()
	ow_deco.clear()
	rect_set(ow_path, 2, 12, 32, 13)   # main road (2 wide)
	rect_set(ow_path, 31, 5, 32, 13)   # road up to the dungeon
	rect_set(ow_path, 7, 9, 14, 15)    # village plaza
	rect_set(ow_path, 20, 14, 21, 18)  # lane down to the pond
	var rng = RandomNumberGenerator.new()
	rng.seed = 11
	for b in range(OH):
		for a in range(OW):
			if a < 2 or b < 2 or a >= OW - 2 or b >= OH - 2:
				ow_trees[Vector2i(a, b)] = rng.randi() % 3
	for z in [Rect2i(3, 3, 8, 6), Rect2i(12, 3, 15, 4), Rect2i(34, 6, 4, 9), Rect2i(3, 17, 7, 6), Rect2i(27, 16, 10, 7), Rect2i(10, 19, 5, 4), Rect2i(25, 19, 4, 4), Rect2i(16, 7, 8, 4), Rect2i(34, 14, 3, 4)]:
		for b in range(z.position.y, z.end.y):
			for a in range(z.position.x, z.end.x):
				var k = Vector2i(a, b)
				if rng.randf() < 0.55 and not near_path(a, b) and not (a >= 28 and a <= 35 and b <= 6) and not (a >= 2 and a <= 6 and b >= 10 and b <= 15):
					ow_trees[k] = rng.randi() % 3
	for b in range(OH):
		for a in range(OW):
			var ex = (a + 0.5 - 21.0) / 4.2
			var ey = (b + 0.5 - 21.5) / 2.2
			if ex * ex + ey * ey <= 1.0:
				ow_pond[Vector2i(a, b)] = true
				ow_trees.erase(Vector2i(a, b))
	for r in [Vector2i(5, 17), Vector2i(17, 10), Vector2i(25, 8), Vector2i(27, 15), Vector2i(12, 18), Vector2i(34, 11), Vector2i(8, 6), Vector2i(23, 16), Vector2i(17, 15), Vector2i(26, 4)]:
		if not ow_path.has(r):
			ow_rocks[r] = true
			ow_trees.erase(r)
	for b in range(2, OH - 2):
		for a in range(2, OW - 2):
			var k = Vector2i(a, b)
			if ow_path.has(k) or ow_trees.has(k) or ow_rocks.has(k) or ow_pond.has(k):
				continue
			var q = rng.randf()
			if q < 0.07:
				ow_deco[k] = 1
			elif q < 0.11:
				ow_deco[k] = 2

func solid(x, y):
	var a = int(floor(x / TS))
	var b = int(floor(y / TS))
	if sc == "over":
		if a < 0 or b < 0 or a >= OW or b >= OH:
			return true
		var k = Vector2i(a, b)
		if ow_trees.has(k) or ow_rocks.has(k) or ow_pond.has(k):
			return true
		if a >= 30 and a <= 32 and b >= 2 and b <= 4:
			return true
		if b == 10 and a >= 9 and a <= 11:
			return true
		if barrel_at(a, b):
			return true
		return false
	return dsolid(a, b)

func cell(a, b):
	if b < 0 or b >= dh or a < 0 or a >= dw:
		return "#"
	return dgrid[b][a]

func dfloor(a, b):
	var c = cell(a, b)
	return c != "#" and c != "t"

func dsolid(a, b):
	var c = cell(a, b)
	if c == "#" or c == "t" or c == "p" or c == "S" or c == "o" or c == "k" or c == "u":
		return true
	if c == "G" and not door.o:
		return true
	if a == shop_tl.x and b == shop_tl.y:
		return true
	if stairs_open() and a >= stairs_tl.x and a <= stairs_tl.x + 1 and b >= stairs_tl.y and b <= stairs_tl.y + 1:
		return true
	return barrel_at(a, b)

func in_arena():
	return p.x > ar0.x - 10.0 and p.x < ar1.x + 10.0 and p.y > ar0.y - 10.0 and p.y < ar1.y + 10.0

func move_e(o, dx, dy, hw = 9.0, hh = 6.0):
	if not (solid(o.x + dx - hw, o.y - hh) or solid(o.x + dx + hw, o.y - hh) or solid(o.x + dx - hw, o.y + hh) or solid(o.x + dx + hw, o.y + hh)):
		o.x += dx
	if not (solid(o.x - hw, o.y + dy - hh) or solid(o.x + hw, o.y + dy - hh) or solid(o.x - hw, o.y + dy + hh) or solid(o.x + hw, o.y + dy + hh)):
		o.y += dy

func make_enemy(kind, x, y, elite = false):
	var hpv = int(ceil({"s": 3.0, "g": 5.0, "d": 4.0, "n": 8.0}[kind] * threat()))
	var e = {"at": 0.0, "dir": 1.0 if randf() < 0.5 else -1.0, "t": kind, "x": x, "y": y, "hp": hpv, "hm": hpv, "fl": 0.0, "vx": 0.0, "vy": 0.0, "tm": randf(), "bh": 0.0, "sc": threat(), "stun": 0.0, "el": elite}
	if elite:
		e.hp = int(e.hp * 2.2)
		e.hm = e.hp
	return e

func spawn_minions(n, kind, x, y):
	for i in range(n):
		var e = make_enemy(kind, x + randf_range(-40, 40), y + randf_range(-30, 30))
		e.vx = randf_range(-140, 140)
		e.vy = randf_range(-140, 140)
		en.append(e)

func stairs_open():
	return fl[floor_n].dead and floor_n < 4

func unlocked_floor():
	var n = 1
	while n < 4 and fl[n].dead:
		n += 1
	return n

func floor_label():
	if sc == "dun":
		return "Floor %d - %s" % [floor_n, FLOORS[floor_n].name]
	return "Emberfall Vale"

func load_map(n):
	var md = FMAPS[n]
	dgrid = []
	dh = md.rows.size()
	dw = md.rows[0].length()
	barrels.clear()
	spike_tiles.clear()
	torch_tiles.clear()
	fire_tiles.clear()
	lava_pts.clear()
	spawn_tiles.clear()
	gate_tl = Vector2i(-1, -1)
	stairs_tl = Vector2i(-1, -1)
	shop_tl = Vector2i(-1, -1)
	var lava_n = 0
	for b in range(dh):
		var row = ""
		for a in range(dw):
			var c = md.rows[b][a]
			var out = c
			if c == "b":
				barrels.append({"a": a, "b": b})
				out = "."
			elif c == "s" or c == "F":
				spike_tiles.append({"a": a, "b": b, "k": (int(a / 3) + int(b / 3)) % 3, "type": "spike" if c == "s" else "fire"})
				out = "."
			elif c == "C":
				chest.x = a * TS
				chest.y = b * TS
				out = "."
			elif c == "$":
				shop_tl = Vector2i(a, b)
				shop_pos = Vector2((a + 0.5) * TS, (b + 0.5) * TS + 8.0)
				out = "."
			elif c == "B":
				boss_pos = Vector2((a + 0.5) * TS, (b + 0.5) * TS)
				out = "."
			elif c == "E":
				spawn_pos = Vector2((a + 0.5) * TS, (b + 0.5) * TS)
				out = "."
			elif c == ">":
				stairs_tl = Vector2i(a, b)
				out = "."
			elif c == "t":
				torch_tiles.append(Vector2i(a, b))
			elif c == "k" or c == "u":
				fire_tiles.append(Vector2i(a, b))
			elif c == "G":
				if gate_tl.x < 0:
					gate_tl = Vector2i(a, b)
			elif c == "L":
				lava_n += 1
				if lava_n % 11 == 0:
					lava_pts.append(Vector2i(a, b))
			row += out
		dgrid.append(row)
	if lava_pts.size() > 14:
		lava_pts = lava_pts.slice(0, 14)
	var ar = md.arena
	ar0 = Vector2(ar.position.x * TS + 18.0, ar.position.y * TS + 18.0)
	ar1 = Vector2(ar.end.x * TS - 18.0, ar.end.y * TS - 18.0)
	var hz = {}
	for q in spike_tiles:
		hz[Vector2i(q.a, q.b)] = true
	for b in range(dh):
		for a in range(dw):
			var c2 = dgrid[b][a]
			if (c2 == "." or c2 == "r") and not ar.has_point(Vector2i(a, b)) and not hz.has(Vector2i(a, b)) and not barrel_at(a, b):
				if Vector2(a * TS, b * TS).distance_to(spawn_pos) > 220.0:
					spawn_tiles.append(Vector2i(a, b))

func make_boss(n):
	var bd = BOSSES[n]
	var hp = int(bd.hp * (1.0 + (threat() - 1.0) * 0.8))
	boss = {"kind": n, "name": bd.name, "x": boss_pos.x, "y": boss_pos.y, "hp": hp, "mh": hp, "tm": 2.0, "fl": 0.0, "on": boss_seen, "a": 1.0 if boss_seen else 0.0, "sub": "idle", "lt": 0.0, "zh": 0.0, "sx": 0.0, "sy": 0.0, "tx": 0.0, "ty": 0.0, "dx": 0.0, "dy": 0.0, "s1": false, "s2": false, "an": 0.0, "fp": false, "hh": 0}

func spawn():
	en.clear()
	fx.clear()
	fb.clear()
	coins.clear()
	meteors.clear()
	boss = null
	corpse = null
	var kinds = []
	var elp = 0.12
	if sc == "over":
		barrels.clear()
		spike_tiles.clear()
		for i in range(7):
			kinds.append("s")
		for i in range(3 if deepest >= 2 else 0):
			kinds.append("g")
		for q in [Vector2i(7, 10), Vector2i(7, 11), Vector2i(14, 10), Vector2i(14, 14), Vector2i(23, 11)]:
			barrels.append({"a": q.x, "b": q.y})
	else:
		var cfg = FLOORS[floor_n]
		elp = cfg.el
		for pair in [["s", "sl"], ["g", "gb"], ["d", "fd"], ["n", "nb"]]:
			for i in range(cfg.get(pair[1], 0)):
				kinds.append(pair[0])
	for kd in kinds:
		var e = make_enemy(kd, 0.0, 0.0, randf() < elp)
		if sc == "over":
			var k = 0
			while k < 80:
				e.x = randf_range(17, 37) * TS
				e.y = randf_range(3, 23) * TS
				k += 1
				if e.x > 28.0 * TS and e.y < 8.0 * TS:
					continue
				if not solid(e.x, e.y) and dist(e, p) >= 200.0:
					break
			if k >= 80:
				continue
		else:
			if spawn_tiles.size() == 0:
				continue
			var tt = spawn_tiles[randi() % spawn_tiles.size()]
			e.x = (tt.x + 0.5) * TS
			e.y = (tt.y + 0.5) * TS
		en.append(e)
	if sc == "dun" and not fl[floor_n].dead:
		make_boss(floor_n)

func add_light(pos, col, energy, scl):
	var l = PointLight2D.new()
	l.texture = light_tex
	l.position = pos
	l.color = col
	l.energy = energy
	l.texture_scale = scl
	add_child(l)
	scene_nodes.append(l)
	return l

func add_particles(col, w, h, amount, speed, dir = Vector2(0, -1), spread = 180.0):
	var pt = CPUParticles2D.new()
	pt.amount = amount
	pt.lifetime = 7.0
	pt.preprocess = 7.0
	pt.emission_shape = CPUParticles2D.EMISSION_SHAPE_RECTANGLE
	pt.emission_rect_extents = Vector2(w * TS / 2.0, h * TS / 2.0)
	pt.position = Vector2(w * TS / 2.0, h * TS / 2.0)
	pt.direction = dir
	pt.spread = spread
	pt.gravity = Vector2.ZERO
	pt.initial_velocity_min = speed * 0.4
	pt.initial_velocity_max = speed
	pt.scale_amount_min = 1.5
	pt.scale_amount_max = 3.0
	var g = Gradient.new()
	g.offsets = PackedFloat32Array([0.0, 0.5, 1.0])
	g.colors = PackedColorArray([Color(col.r, col.g, col.b, 0.0), col, Color(col.r, col.g, col.b, 0.0)])
	pt.color_ramp = g
	add_child(pt)
	scene_nodes.append(pt)

func build_scene():
	for n in scene_nodes:
		n.queue_free()
	scene_nodes.clear()
	tlights.clear()
	lamp_lights.clear()
	plight = null
	if sc == "over":
		mod_node.color = Color(0.93, 0.85, 0.76)
		add_particles(Color(1.0, 0.95, 0.5), OW, OH, 46, 8.0)
		for k in lamps:
			lamp_lights.append(add_light(Vector2(k.x * TS + 16, k.y * TS - 8), Color(1.0, 0.78, 0.42), 0.3, 1.25))
		add_light(Vector2(10.5 * TS, 8.6 * TS), Color(1.0, 0.7, 0.4), 0.45, 1.8)
		add_light(Vector2(31.5 * TS, 5.2 * TS), Color(0.7, 0.4, 1.0), 0.7, 1.8)
	else:
		var cfg = FLOORS[floor_n]
		mod_node.color = cfg.amb
		for k in torch_tiles:
			tlights.append(add_light(Vector2(k.x * TS + 16, k.y * TS + 22), cfg.torch, 1.3, 2.2))
		for k in fire_tiles:
			tlights.append(add_light(Vector2(k.x * TS + 16, k.y * TS + 8), Color(1.0, 0.6, 0.3), 1.1, 2.0))
		for k in lava_pts:
			add_light(Vector2(k.x * TS + 16, k.y * TS + 16), Color(1.0, 0.42, 0.12), 0.8, 1.9)
		var acx = (ar0.x + ar1.x) / 2.0
		var acy = (ar0.y + ar1.y) / 2.0
		if floor_n == 3:
			add_light(Vector2(acx, acy), Color(0.7, 0.4, 1.0), 1.0, 3.2)
		if floor_n == 4:
			add_light(Vector2(acx, ar0.y), Color(1.0, 0.3, 0.2), 0.9, 3.2)
		plight = add_light(Vector2(p.x, p.y), Color(0.9, 0.95, 1.0), 0.9, 2.6)
		if floor_n == 1:
			add_particles(Color(0.6, 0.75, 1.0), dw, dh, 30, 6.0)
			add_particles(Color(1.0, 0.5, 0.2), dw, dh, 30, 16.0)
		elif floor_n == 2:
			add_particles(Color(0.78, 0.66, 0.5), dw, dh, 40, 7.0)
			add_particles(Color(0.7, 1.0, 0.5), dw, dh, 22, 10.0)
		elif floor_n == 3:
			add_particles(Color(0.75, 0.55, 1.0), dw, dh, 40, 9.0)
			add_particles(Color(0.9, 0.95, 1.0), dw, dh, 20, 5.0)
		else:
			add_particles(Color(0.75, 0.72, 0.72), dw, dh, 60, 22.0, Vector2(0.25, 1.0), 25.0)
			add_particles(Color(1.0, 0.4, 0.15), dw, dh, 34, 18.0)

func go(s, pos, quiet = false, fn = 1):
	sc = s
	if s == "dun":
		floor_n = fn
		load_map(fn)
		pos = spawn_pos
		deepest = maxi(deepest, fn)
		chest.o = fl[fn].chest
		door.o = fl[fn].door
		door.k = 4.0 if door.o else 0.0
		boss_seen = fl[fn].seen
	p.x = pos.x
	p.y = pos.y
	spawn()
	build_scene()
	mus("3" if (s == "dun" and boss != null and boss_seen) else ("1" if s == "over" else "2"))
	cam.limit_left = 0
	cam.limit_top = 0
	cam.limit_right = (OW if s == "over" else dw) * TS
	cam.limit_bottom = (OH if s == "over" else dh) * TS
	cam.position = Vector2(p.x, p.y)
	cam.reset_smoothing()
	if quiet:
		return
	fade = 1.0
	tween_to("fade", 0.0, 0.7)
	save_game()
	if s == "dun":
		title_card("FLOOR %d" % fn, FLOORS[fn].name, 1.2)
		if not seen and fn == 1:
			seen = true
			sfx("dungeon_discovery", 0.7)
			say("???", ["A cold wind blows from the depths...", "Find the KEY, open the iron gate, and survive."])

# ---------------------------------------------------------------- game flow + cutscenes
func new_game():
	reset_game()
	intro()

func intro():
	st = "cine"
	fade = 1.0
	bars = 0.0
	cap_a = 0.0
	go("over", Vector2(112, 408), true)
	cam_free = true
	cam.position_smoothing_enabled = false
	cam.position = Vector2(31.5 * TS, 6.0 * TS)
	tween_to("bars", 1.0, 0.9)
	tween_to("fade", 0.0, 2.2)
	await caption("Long ago, the Vale of Emberfall knew only peace...", 3.0)
	pan(Vector2(elder.x, elder.y), 1.0, 3.2)
	await caption("Until the Wizard Malgrath woke beneath the old dungeon.", 3.0)
	await caption("Now, a lone traveler walks the dusty road...", 2.0)
	await pan(Vector2(p.x, p.y), 1.6, 1.6)
	await title_card("CINDERBOUND", "Chapter I  -  The Four Guardians", 2.0)
	pan(Vector2(330, 392), 1.3, 3.0)
	await walk_to(345.0, 70.0)
	await say("Elder", ["Ah... a traveler with a sword at last!", "Malgrath sleeps beneath that old dungeon, up the north-east road.", "Goblins and slimes guard it. Find the KEY in the chest,", "open the iron gate, and end his fire for good."])
	done(0)
	await tween_to("bars", 0.0, 0.7)
	await pan(Vector2(p.x, p.y), 1.0, 0.8)
	cam_release()
	st = "play"
	say("Guide", ["WASD move  -  SPACE spin-slash  -  F boomerang  -  E interact", "Visit the shopkeeper if you need gear. Good luck!"])

func boss_intro():
	var bd = BOSSES[boss.kind]
	boss_seen = true
	fl[floor_n].seen = true
	st = "cine"
	mus("")
	tween_to("bars", 1.0, 0.8)
	create_tween().tween_property(mod_node, "color", FLOORS[floor_n].amb.lerp(Color(0.5, 0.2, 0.25), 0.45), 1.6)
	await pan(Vector2(boss.x, boss.y + 20.0), 1.5, 2.0)
	shake = 0.7
	sfx("boss_beam", 0.7)
	await tween_to("boss_alpha", 1.0, 1.4)
	flash = 0.8
	tween_to("flash", 0.0, 0.6)
	await say(bd.who, bd.lines)
	await title_card(bd.name, bd.sub, 1.6)
	mus("3")
	await pan(Vector2(p.x, p.y), 1.0, 1.2)
	cam_release()
	await tween_to("bars", 0.0, 0.6)
	boss.on = true
	st = "play"

var boss_alpha = 0.0:
	set(v):
		boss_alpha = v
		if boss != null:
			boss.a = v
func ending():
	st = "cine"
	mus("")
	Engine.time_scale = 0.3
	await wait(1.8)
	Engine.time_scale = 1.0
	await tween_to("flash", 1.0, 0.6)
	sfx("level_up_jingle", 0.8)
	fade = 1.0
	flash = 0.0
	bars = 0.0
	cred_t = 0.0
	st = "win"
	tween_to("fade", 0.0, 1.5)
	await wait(1.0)
	mus("title")

func damage_p(amt):
	p.hp -= amt
	pops.append({"x": p.x, "y": p.y - 40.0, "s": "-%d" % amt, "t": 0.8})
	if p.hp <= 0:
		p.hp = 0
		st = "dead"
		sfx("exhausted")
		mus("")

func hurt_p(d, src = null):
	if p.inv > 0.0 or p.roll > 0.0 or st != "play":
		return ""
	var amt = int(ceil(d * (1.0 + (threat() - 1.0) * 0.5)))
	if p.blk and src != null:
		var to = Vector2(src.x - p.x, src.y - p.y).normalized()
		var fv = {"d": Vector2(0, 1), "u": Vector2(0, -1), "l": Vector2(-1, 0), "r": Vector2(1, 0)}[p.dir]
		if to.dot(fv) > -0.1:
			shake = 0.15
			p.inv = 0.45
			if p.blk_t < 0.2:
				sfx("catch")
				sfx("hit_00", 0.5)
				p.mp = minf(float(p.mmp), p.mp + 10.0)
				p.sta = minf(100.0, p.sta + 15.0)
				pops.append({"x": p.x, "y": p.y - 48.0, "s": "PARRY!", "t": 1.0})
				fx.append({"n": "smoke", "x": p.x + fv.x * 20.0, "y": p.y - 8.0 + fv.y * 20.0, "w": 72.0, "fs": 64, "fr": 6, "t": 0.0, "sp": 14.0})
				hitstop = 0.08
				return "perfect"
			var cost = amt * 0.7
			if p.sta >= cost:
				p.sta -= cost
				p.sta_d = 0.8
				sfx("hit_00", 0.6)
				damage_p(int(ceil(amt * 0.2)))
				return "block"
			p.sta = 0.0
			p.stun = 0.9
			p.blk = false
			pops.append({"x": p.x, "y": p.y - 48.0, "s": "GUARD BREAK", "t": 1.0})
			sfx("error")
			amt = int(ceil(amt * 0.6))
	p.inv = 1.1
	shake = 0.3
	sfx("hit_01")
	sfx("hm_" if randf() < 0.5 else "huwh", 0.5)
	damage_p(amt)
	return "hit"

func hurt_e(e, d, fx_, fy_):
	if e.has("mh") and e.a < 0.45:
		return
	e.hp -= d
	e.fl = 0.18
	hitstop = 0.04
	sfx("hit_00", 0.5)
	var a = atan2(e.y - fy_, e.x - fx_)
	if not e.has("mh"):
		e.vx = cos(a) * 220.0
		e.vy = sin(a) * 220.0
	pops.append({"x": e.x, "y": e.y - 30.0, "s": "-%d" % d, "t": 0.8})
	if e.hp > 0:
		return
	fx.append({"n": "smoke", "x": e.x, "y": e.y, "w": 64.0, "fs": 64, "fr": 6, "t": 0.0, "sp": 12.0})
	if e.has("mh"):
		sfx("boss_destroy")
		for i in range(7):
			fx.append({"n": "explode", "x": e.x + randf_range(-60, 60), "y": e.y + randf_range(-60, 60), "w": 128.0, "fs": 128, "fr": 8, "t": -i * 0.18, "sp": 12.0})
		for i in range(8 + floor_n * 3):
			coins.append({"x": e.x + randf_range(-50, 50), "y": e.y + randf_range(-50, 50), "v": 5})
		if e.kind <= 3:
			corpse = {"kind": e.kind, "x": e.x, "y": e.y, "t": 0.0, "fp": e.fp}
		boss = null
		fl[floor_n].dead = true
		done(floor_n)
		for m in en:
			fx.append({"n": "smoke", "x": m.x, "y": m.y, "w": 64.0, "fs": 64, "fr": 6, "t": 0.0, "sp": 12.0})
		en.clear()
		fb.clear()
		meteors.clear()
		add_item("heal")
		add_item("mana")
		if floor_n >= 4:
			ending()
		else:
			notify("The stairs to floor %d are open!" % (floor_n + 1))
			mus("2")
			create_tween().tween_property(mod_node, "color", FLOORS[floor_n].amb, 1.5)
			save_game()
	else:
		en.erase(e)
		var v = int(round({"s": 1.0, "g": 3.0, "d": 3.0, "n": 5.0}[e.t] * e.sc))
		if e.el:
			v *= 3
		coins.append({"x": e.x, "y": e.y, "v": v})
		gain(v)
		pops.append({"x": e.x, "y": e.y - 52.0, "s": "+%d XP" % v, "t": 1.0, "col": Color(0.5, 0.9, 1.0)})
		loot(e)
		if e.el:
			loot(e)
			loot(e)

func gain(x):
	p.xp += x
	var need = p.lv * 5
	if p.xp >= need:
		p.xp -= need
		p.lv += 1
		p.mhp = int(round(p.mhp * 1.1))
		p.mmp = int(round(p.mmp * 1.1))
		p.hp = p.mhp
		p.mp = float(p.mmp)
		sfx("level_up_jingle", 0.6)
		sfx("hp-up")
		notify("LEVEL UP!  Lv " + str(p.lv) + "  -  Max HP +10%")
		pops.append({"x": p.x, "y": p.y - 58.0, "s": "LEVEL UP!", "t": 1.6, "col": Color(1.0, 0.85, 0.3)})
		fx.append({"n": "explode", "x": p.x, "y": p.y - 10.0, "w": 150.0, "fs": 128, "fr": 8, "t": 0.0, "sp": 14.0})
		save_game()

func dmg():
	return 1 + p.sw + int(p.lv / 4) + (3 if p.katana else 0)

func threat():
	return 1.0 + 0.18 * (p.lv - 1) + 0.25 * maxi(deepest - 1, 0)

func loot_value():
	return p.items.gel * 2 + p.items.ore * 4 + p.items.stick * 3

func shop_items():
	return [["Heal Potion", 6], ["Mana Potion", 8], ["Sharper Sword", 18 + p.sw * 12], ["Boomerang", 14], ["Ninja Suit (faster)", 25], ["Katana (+3 dmg)", 60], ["Sell Loot", loot_value()]]

func add_item(k):
	p.items[k] += 1
	sfx("item_pickup", 0.4)
	pops.append({"x": p.x, "y": p.y - 44.0, "s": "+" + NAMES[k], "t": 1.2, "col": Color(0.6, 1.0, 0.7)})

func loot(e):
	var r = randf()
	if e.t == "s":
		if r < 0.45:
			add_item("gel")
		elif r < 0.55:
			add_item("apple")
	elif e.t == "d":
		if r < 0.35:
			add_item("stick")
		elif r < 0.55:
			add_item("mana")
	elif e.t == "n":
		if r < 0.45:
			add_item("ore")
		elif r < 0.65:
			add_item("heal")
		elif r < 0.8:
			add_item("mana")
	else:
		if r < 0.4:
			add_item("ore")
		elif r < 0.7:
			add_item("stick")
		elif r < 0.8:
			add_item("heal")

func use_item(k):
	if not p.items.has(k) or p.items[k] <= 0:
		sfx("error")
		return
	if k == "heal" or k == "apple":
		if p.hp >= p.mhp:
			sfx("error")
			return
		p.hp = mini(p.mhp, p.hp + int(p.mhp * (0.4 if k == "heal" else 0.15)))
		pops.append({"x": p.x, "y": p.y - 44.0, "s": "+HP", "t": 0.9, "col": Color(0.5, 1.0, 0.6)})
		sfx("hp-up")
	elif k == "mana":
		if p.mp >= p.mmp:
			sfx("error")
			return
		p.mp = minf(float(p.mmp), p.mp + p.mmp * 0.5)
		pops.append({"x": p.x, "y": p.y - 44.0, "s": "+MP", "t": 0.9, "col": Color(0.5, 0.8, 1.0)})
		sfx("equip")
	else:
		sfx("error")
		return
	p.items[k] -= 1

func barrel_at(a, b):
	for q in barrels:
		if q.a == a and q.b == b:
			return true
	return false

func hit_barrels(r):
	for q in barrels.duplicate():
		var cx = q.a * TS + 16.0
		var cy = q.b * TS + 16.0
		if Vector2(cx - p.x, cy - p.y).length() < r:
			barrels.erase(q)
			sfx("hit_00", 0.6)
			fx.append({"n": "smoke", "x": cx, "y": cy, "w": 60.0, "fs": 64, "fr": 6, "t": 0.0, "sp": 12.0})
			coins.append({"x": cx, "y": cy, "v": 1 + int(randf() * 3)})
			var r2 = randf()
			if r2 < 0.12:
				add_item("heal")
			elif r2 < 0.3:
				add_item("apple")
			elif r2 < 0.4:
				add_item("mana")

func spike_state(k):
	var ph = fmod(t * 0.7 + k * 0.9, 3.0)
	if ph < 1.7:
		return 0
	if ph < 2.2:
		return 1
	return 2

func save_game():
	if st == "title":
		return
	var qs = []
	for q in Q:
		qs.append(q[1])
	var d = {"hp": p.hp, "mhp": p.mhp, "mp": p.mp, "mmp": p.mmp, "xp": p.xp, "lv": p.lv, "coin": p.coin, "key": p.key, "sw": p.sw, "boom": p.boom, "ninja": p.ninja, "katana": p.katana, "items": p.items, "deepest": deepest, "q": qs, "fl": fl, "ui": [quest_mode, map_mode, help_mode]}
	var f = FileAccess.open(SAVE, FileAccess.WRITE)
	if f:
		f.store_string(JSON.stringify(d))
		f.close()
		has_save = true

func load_game():
	if not FileAccess.file_exists(SAVE):
		return false
	var f = FileAccess.open(SAVE, FileAccess.READ)
	if f == null:
		return false
	var d = JSON.parse_string(f.get_as_text())
	f.close()
	if typeof(d) != TYPE_DICTIONARY:
		return false
	reset_game()
	p.mhp = int(d.get("mhp", 100))
	p.hp = int(d.get("hp", p.mhp))
	p.mmp = int(d.get("mmp", 60))
	p.mp = float(d.get("mp", p.mmp))
	p.xp = int(d.get("xp", 0))
	p.lv = int(d.get("lv", 1))
	p.coin = int(d.get("coin", 0))
	p.key = bool(d.get("key", false))
	p.sw = int(d.get("sw", 0))
	p.boom = bool(d.get("boom", false))
	p.ninja = bool(d.get("ninja", false))
	p.katana = bool(d.get("katana", false))
	var it = d.get("items", {})
	if typeof(it) == TYPE_DICTIONARY:
		for k in p.items:
			p.items[k] = int(it.get(k, 0))
	deepest = int(d.get("deepest", 0))
	var q = d.get("q", [])
	if typeof(q) == TYPE_ARRAY:
		for i in range(mini(Q.size(), q.size())):
			Q[i][1] = bool(q[i])
	var f2 = d.get("fl", [])
	if typeof(f2) == TYPE_ARRAY:
		for i in range(mini(fl.size(), f2.size())):
			if typeof(f2[i]) == TYPE_DICTIONARY:
				for k in ["chest", "door", "dead", "seen"]:
					fl[i][k] = bool(f2[i].get(k, false))
	var ui = d.get("ui", [])
	if typeof(ui) == TYPE_ARRAY and ui.size() >= 3:
		quest_mode = int(ui[0])
		map_mode = int(ui[1])
		help_mode = int(ui[2])
	seen = deepest > 0
	return true

func continue_game():
	if load_game():
		st = "play"
		bars = 0.0
		cap_a = 0.0
		card_a = 0.0
		go("over", Vector2(120, 410))
		notify("Welcome back!")

func arena_clamp(b):
	b.x = clampf(b.x, ar0.x, ar1.x)
	b.y = clampf(b.y, ar0.y, ar1.y)

func boss_ai(dt):
	var b = boss
	b.fl = maxf(0.0, b.fl - dt)
	if not b.on:
		return
	b.tm -= dt
	if b.kind == 1:
		ai_demon(b, dt)
	elif b.kind == 2:
		ai_reaper(b, dt)
	elif b.kind == 3:
		ai_mino(b, dt)
	else:
		ai_wizard(b, dt)

func face_p(b):
	b.fp = p.x > b.x

func boss_strike(b, r, dmg):
	shake = 0.3
	sfx("hit_00", 0.6)
	sfx("boss_fireball_hit", 0.5)
	fx.append({"n": "smoke", "x": b.x + (60.0 if b.fp else -60.0), "y": b.y, "w": 110.0, "fs": 64, "fr": 6, "t": 0.0, "sp": 12.0})
	if dist(b, p) < r:
		hurt_p(dmg, b)

func boss_rest(b, secs):
	b.sub = "rest"
	b.an = 0.0
	b.tm = secs
	shake = 0.4
	sfx("boss_fireball_hit", 0.7)
	fx.append({"n": "smoke", "x": b.x, "y": b.y, "w": 160.0, "fs": 64, "fr": 6, "t": 0.0, "sp": 10.0})
	if dist(b, p) < 90.0:
		hurt_p(12, b)

# Boss 1 - Demon Slime: walks at you and cleaves; spawns slimes when hurt
func ai_demon(b, dt):
	b.an += dt
	if b.hp <= b.mh * 0.66 and not b.s1:
		b.s1 = true
		spawn_minions(3, "s", b.x, b.y)
		sfx("boss_hurt", 0.6)
	if b.hp <= b.mh * 0.33 and not b.s2:
		b.s2 = true
		spawn_minions(4, "s", b.x, b.y)
		sfx("boss_hurt", 0.6)
	if b.sub == "idle":
		face_p(b)
		var a = atan2(p.y - b.y, p.x - b.x)
		var d = dist(b, p)
		if d > 60.0:
			b.x += cos(a) * 54.0 * dt
			b.y += sin(a) * 54.0 * dt
			arena_clamp(b)
		if d < 46.0:
			hurt_p(10, b)
		if b.tm <= 0.0 and d < 135.0:
			b.sub = "cleave"
			b.an = 0.0
			b.hh = 0
			sfx("boss_beam", 0.5)
	else:
		if b.hh == 0 and b.an >= 0.6:
			b.hh = 1
			boss_strike(b, 125.0, 26)
		if b.an >= 1.1:
			b.sub = "idle"
			b.tm = 1.0 if b.hp > b.mh * 0.5 else 0.6

# Boss 2 - Undead Executioner: double scythe slash up close, telegraphed charge from afar, summons at half HP
func ai_reaper(b, dt):
	b.an += dt
	if b.hp <= b.mh * 0.5 and not b.s1:
		b.s1 = true
		b.sub = "summon"
		b.an = 0.0
		spawn_minions(3, "g", b.x, b.y)
		sfx("boss_hurt", 0.6)
	var a = atan2(p.y - b.y, p.x - b.x)
	var d = dist(b, p)
	if b.sub == "idle":
		face_p(b)
		b.x += cos(a) * 58.0 * dt
		b.y += sin(a) * 58.0 * dt
		arena_clamp(b)
		if d < 44.0:
			hurt_p(12, b)
		if b.tm <= 0.0:
			b.dx = cos(a)
			b.dy = sin(a)
			b.hh = 0
			b.an = 0.0
			sfx("boss_beam", 0.5)
			b.sub = "slash" if d < 120.0 else "wind"
	elif b.sub == "summon":
		if b.an >= 0.7:
			b.sub = "idle"
			b.tm = 1.0
	elif b.sub == "slash":
		if b.hh == 0 and b.an >= 0.2:
			b.hh = 1
			boss_strike(b, 105.0, 14)
		if b.hh == 1 and b.an >= 0.65:
			b.hh = 2
			boss_strike(b, 115.0, 18)
		if b.an >= 0.95:
			b.sub = "idle"
			b.tm = 1.2 if b.hp > b.mh * 0.5 else 0.8
	elif b.sub == "wind":
		b.fp = b.dx > 0.0
		if b.an >= 0.7:
			b.sub = "dash"
			b.an = 0.0
	elif b.sub == "dash":
		b.x += b.dx * 430.0 * dt
		b.y += b.dy * 430.0 * dt
		arena_clamp(b)
		if d < 56.0:
			hurt_p(28, b)
		if b.an >= 0.55:
			boss_rest(b, 1.0 if b.hp > b.mh * 0.5 else 0.7)
	elif b.tm <= 0.0:
		b.sub = "idle"
		b.tm = 1.8

# Boss 3 - Minotaur: heavy two-hit axe combo, bull charge, enrages at half HP
func ai_mino(b, dt):
	b.an += dt
	var rage = b.hp <= b.mh * 0.5
	if rage and not b.s1:
		b.s1 = true
		spawn_minions(3, "g", b.x, b.y)
		sfx("boss_hurt", 0.6)
	var a = atan2(p.y - b.y, p.x - b.x)
	var d = dist(b, p)
	if b.sub == "idle":
		face_p(b)
		if d > 70.0:
			var sp = 80.0 if rage else 60.0
			b.x += cos(a) * sp * dt
			b.y += sin(a) * sp * dt
			arena_clamp(b)
		if d < 50.0:
			hurt_p(12, b)
		if b.tm <= 0.0:
			b.dx = cos(a)
			b.dy = sin(a)
			b.hh = 0
			b.an = 0.0
			sfx("boss_beam", 0.5)
			b.sub = "atk" if d < 150.0 else "wind"
	elif b.sub == "atk":
		if b.hh == 0 and b.an >= 0.28:
			b.hh = 1
			boss_strike(b, 125.0, 20)
		if b.hh == 1 and b.an >= 0.66:
			b.hh = 2
			boss_strike(b, 135.0, 24)
		if b.an >= 1.0:
			b.sub = "idle"
			b.tm = 0.7 if rage else 1.2
	elif b.sub == "wind":
		b.fp = b.dx > 0.0
		if b.an >= 0.6:
			b.sub = "dash"
			b.an = 0.0
	elif b.sub == "dash":
		b.x += b.dx * 400.0 * dt
		b.y += b.dy * 400.0 * dt
		arena_clamp(b)
		if d < 60.0:
			hurt_p(30, b)
		if b.an >= 0.5:
			boss_rest(b, 0.9)
	elif b.tm <= 0.0:
		b.sub = "idle"
		b.tm = 1.0

func ai_wizard(b, dt):
	b.x = (ar0.x + ar1.x) / 2.0 + cos(t * 0.7) * (ar1.x - ar0.x) * 0.38
	b.y = (ar0.y + ar1.y) / 2.0 + sin(t * 1.3) * (ar1.y - ar0.y) * 0.28
	if b.hp <= b.mh * 0.5 and not b.s1:
		b.s1 = true
		spawn_minions(3, "n", b.x, b.y)
		sfx("boss_hurt", 0.6)
	if b.tm <= 0.0:
		b.tm = 0.9 if b.hp < b.mh * 0.5 else 1.5
		sfx("boss_fireball", 0.5)
		var n = 3 if b.hp < b.mh * 0.5 else 1
		for i in range(n):
			var a = atan2(p.y - b.y, p.x - b.x) + (i - (n - 1) / 2.0) * 0.35
			fb.append({"x": b.x, "y": b.y + 10.0, "vx": cos(a) * 190.0, "vy": sin(a) * 190.0, "a": a, "dead": false})
	if b.hp < b.mh * 0.6:
		b.lt -= dt
		if b.lt <= 0.0:
			b.lt = 3.0
			sfx("boss_beam", 0.4)
			for i in range(3):
				meteors.append({"x": clampf(p.x + randf_range(-110, 110), ar0.x, ar1.x), "y": clampf(p.y + randf_range(-70, 70), ar0.y, ar1.y), "t": 0.0})
	if dist(b, p) < 44.0:
		hurt_p(25, b)

# ---------------------------------------------------------------- update
func _process(delta):
	var dt = minf(delta, 0.05)
	if hitstop > 0.0:
		hitstop -= dt
		queue_redraw()
		hud.queue_redraw()
		return
	t += dt
	update(dt)
	if not cam_free:
		cam.position = Vector2(p.x, p.y - 16.0)
	shake = maxf(0.0, shake - dt)
	if door.o:
		door.k = minf(4.0, door.k + dt * 3.0)
	cam.offset = (Vector2(randf_range(-1, 1), randf_range(-1, 1)) * shake * 14.0) if (shake > 0.0 and opt_shake) else Vector2.ZERO
	if sc == "over":
		var v = 0.5 + 0.5 * sin(t * 0.03 - 1.0)
		dark = v
		if v < 0.5:
			mod_node.color = Color(0.97, 0.9, 0.8).lerp(Color(0.88, 0.62, 0.56), v * 2.0)
		else:
			mod_node.color = Color(0.88, 0.62, 0.56).lerp(Color(0.36, 0.42, 0.7), (v - 0.5) * 2.0)
		for l in lamp_lights:
			l.energy = 0.2 + 0.55 * v
	if plight != null:
		plight.position = Vector2(p.x, p.y - 10.0)
		plight.energy = 0.9 + sin(t * 3.0) * 0.05
	for i in range(tlights.size()):
		tlights[i].energy = 1.25 + sin(t * 9.0 + i * 2.0) * 0.18 + randf() * 0.08
	queue_redraw()
	hud.queue_redraw()
	P.clear()

func update(dt):
	if corpse != null:
		corpse.t += dt
		if corpse.t > 3.0:
			corpse = null
	if st == "title":
		if pr(KEY_W) or pr(KEY_UP):
			sel = (sel + 4) % 5
			sfx("menu_focus")
		if pr(KEY_S) or pr(KEY_DOWN):
			sel = (sel + 1) % 5
			sfx("menu_focus")
		if pr(KEY_ENTER) or pr(KEY_SPACE) or pr(KEY_KP_ENTER):
			if sel == 0:
				sfx("menu_select")
				new_game()
			elif sel == 1:
				if has_save:
					sfx("menu_select")
					continue_game()
				else:
					sfx("error")
			elif sel == 2:
				sfx("menu_select")
				set_from = "title"
				set_sel = 0
				st = "settings"
			elif sel == 3:
				sfx("menu_select")
				st = "credits"
			else:
				get_tree().quit()
		return
	if st == "pause":
		if pr(KEY_W) or pr(KEY_UP):
			pause_sel = (pause_sel + 3) % 4
			sfx("menu_focus", 0.5)
		if pr(KEY_S) or pr(KEY_DOWN):
			pause_sel = (pause_sel + 1) % 4
			sfx("menu_focus", 0.5)
		if pr(KEY_ESCAPE):
			st = "play"
			sfx("menu_select", 0.5)
		elif pr(KEY_ENTER) or pr(KEY_SPACE) or pr(KEY_E):
			sfx("menu_select", 0.5)
			if pause_sel == 0:
				st = "play"
			elif pause_sel == 1:
				set_from = "pause"
				set_sel = 0
				st = "settings"
			elif pause_sel == 2:
				st = "controls"
			else:
				save_game()
				st = "title"
				sel = 0
				mus("title")
		elif pr(KEY_Q):
			save_game()
			st = "title"
			sel = 0
			mus("title")
		return
	if st == "controls":
		if pr(KEY_ESCAPE) or pr(KEY_ENTER) or pr(KEY_SPACE):
			st = "pause"
			sfx("menu_select", 0.5)
		return
	if st == "credits":
		if pr(KEY_ESCAPE) or pr(KEY_ENTER) or pr(KEY_SPACE):
			st = "title"
			sfx("menu_select", 0.5)
		return
	if st == "settings":
		update_settings()
		return
	if st == "dead":
		if pr(KEY_ENTER):
			p.hp = p.mhp
			p.inv = 2.0
			p.coin = int(p.coin / 2)
			st = "play"
			go("over", Vector2(120, 410))
		return
	if st == "win":
		cred_t += dt
		if pr(KEY_ENTER) and cred_t > 6.0:
			fade = 0.0
			st = "title"
			Engine.time_scale = 1.0
			reset_game()
			mus("title")
		return
	if st == "dlg":
		var L = dlg.l[dlg.i]
		var pc = int(dlg.c)
		dlg.c = minf(float(L.length()), dlg.c + dt * 38.0)
		if int(dlg.c) > pc and int(dlg.c) % 2 == 0:
			sfx("voice_blip", 0.3)
		if pr(KEY_E) or pr(KEY_SPACE) or pr(KEY_ENTER):
			if dlg.c < L.length():
				dlg.c = float(L.length())
			else:
				dlg.i += 1
				dlg.c = 0.0
				if dlg.i >= dlg.l.size():
					st = dlg.back
					dlg_done.emit()
		return
	if st == "inv":
		if pr(KEY_I) or pr(KEY_ESCAPE):
			st = "play"
			sfx("menu_select")
			return
		var dx = int(pr(KEY_D) or pr(KEY_RIGHT)) - int(pr(KEY_A) or pr(KEY_LEFT))
		var dy = int(pr(KEY_S) or pr(KEY_DOWN)) - int(pr(KEY_W) or pr(KEY_UP))
		if dx != 0 or dy != 0:
			inv_sel = ((int(inv_sel / 4) + dy + 3) % 3) * 4 + (inv_sel % 4 + dx + 4) % 4
			sfx("menu_focus", 0.4)
		if (pr(KEY_E) or pr(KEY_ENTER)) and inv_sel < INV.size():
			use_item(INV[inv_sel])
		return
	if st == "floors":
		var nf = unlocked_floor()
		if pr(KEY_W) or pr(KEY_UP):
			floor_sel = (floor_sel + nf - 1) % nf
			sfx("menu_focus", 0.4)
		if pr(KEY_S) or pr(KEY_DOWN):
			floor_sel = (floor_sel + 1) % nf
			sfx("menu_focus", 0.4)
		if pr(KEY_ESCAPE) or pr(KEY_Q):
			st = "play"
			p.y = 6.6 * TS
		elif pr(KEY_E) or pr(KEY_ENTER) or pr(KEY_SPACE):
			st = "play"
			sfx("menu_select", 0.5)
			go("dun", Vector2(12.0 * TS, 20.2 * TS), false, floor_sel + 1)
		return
	if st == "shop":
		var it = shop_items()
		if pr(KEY_W) or pr(KEY_UP):
			shop_sel = (shop_sel + it.size() - 1) % it.size()
		if pr(KEY_S) or pr(KEY_DOWN):
			shop_sel = (shop_sel + 1) % it.size()
		if pr(KEY_ESCAPE) or pr(KEY_Q):
			st = "play"
		if pr(KEY_E) or pr(KEY_ENTER) or pr(KEY_SPACE):
			var c = it[shop_sel][1]
			if shop_sel == 6:
				if c <= 0:
					sfx("error")
				else:
					p.coin += c
					p.items.gel = 0
					p.items.ore = 0
					p.items.stick = 0
					sfx("purchase")
			elif p.coin < c or (shop_sel == 3 and p.boom) or (shop_sel == 4 and p.ninja) or (shop_sel == 5 and p.katana):
				sfx("error")
			else:
				p.coin -= c
				sfx("purchase")
				if shop_sel == 0:
					p.items.heal += 1
				if shop_sel == 1:
					p.items.mana += 1
				if shop_sel == 2:
					p.sw += 1
					sfx("equip")
				if shop_sel == 3:
					p.boom = true
				if shop_sel == 4:
					p.ninja = true
					sfx("equip")
				if shop_sel == 5:
					p.katana = true
					sfx("equip")
				save_game()
		return
	if toast_t > 0.0:
		toast_t -= dt
	if st == "play":
		play(dt)
	elif st == "cine" and boss != null:
		boss.fl = maxf(0.0, boss.fl - dt)
	for f in fx:
		f.t += dt
	fx = fx.filter(func(f): return f.t < f.fr / f.sp)
	for q in pops:
		q.t -= dt
		q.y -= 20.0 * dt
	pops = pops.filter(func(q): return q.t > 0.0)

func play(dt):
	if pr(KEY_I):
		st = "inv"
		inv_sel = 0
		sfx("open_shop", 0.5)
		return
	if pr(KEY_ESCAPE):
		st = "pause"
		pause_sel = 0
		sfx("menu_select", 0.5)
		return
	if pr(KEY_J):
		quest_mode = (quest_mode + 1) % 3
		sfx("menu_focus", 0.4)
	if pr(KEY_M):
		map_mode = 1 - map_mode
		sfx("menu_focus", 0.4)
	if pr(KEY_H):
		help_mode = 1 - help_mode
		sfx("menu_focus", 0.4)
	if pr(KEY_1):
		use_item("heal")
	if pr(KEY_2):
		use_item("mana")
	p.mp = minf(float(p.mmp), p.mp + 6.0 * dt)
	p.inv = maxf(0.0, p.inv - dt)
	p.cd -= dt
	p.stun = maxf(0.0, p.stun - dt)
	p.sta_d = maxf(0.0, p.sta_d - dt)
	var dx = float(held(KEY_D) or held(KEY_RIGHT)) - float(held(KEY_A) or held(KEY_LEFT))
	var dy = float(held(KEY_S) or held(KEY_DOWN)) - float(held(KEY_W) or held(KEY_UP))
	var can_act = p.atk <= 0.0 and p.roll <= 0.0 and p.stun <= 0.0
	# block (hold SHIFT or V): tap just before a hit to parry
	var want = (held(KEY_SHIFT) or held(KEY_V)) and can_act and p.sta > 0.0
	if want and not p.blk:
		p.blk_t = 0.0
		sfx("equip", 0.3)
	p.blk = want
	if p.blk:
		p.blk_t += dt
		dx *= 0.45
		dy *= 0.45
	elif p.sta_d <= 0.0:
		p.sta = minf(100.0, p.sta + 32.0 * dt)
	# dodge roll (C)
	if pr(KEY_C) and can_act and p.sta >= 25.0:
		p.sta -= 25.0
		p.sta_d = 0.8
		p.roll = 0.32
		p.blk = false
		var rv = Vector2(dx, dy)
		if rv == Vector2.ZERO:
			rv = {"d": Vector2(0, 1), "u": Vector2(0, -1), "l": Vector2(-1, 0), "r": Vector2(1, 0)}[p.dir]
		p.rv = rv.normalized()
		sfx("SwordSwoosh", 0.5)
		fx.append({"n": "smoke", "x": p.x, "y": p.y + 6.0, "w": 48.0, "fs": 64, "fr": 6, "t": 0.0, "sp": 14.0})
	var targets = en.duplicate()
	if boss != null:
		targets.append(boss)
	if p.roll > 0.0:
		p.roll -= dt
		move_e(p, p.rv.x * 300.0 * dt, p.rv.y * 300.0 * dt)
		dx = 0.0
		dy = 0.0
	elif p.stun > 0.0:
		dx = 0.0
		dy = 0.0
	if p.atk > 0.0:
		p.atk -= dt
		dx *= 0.35
		dy *= 0.35
		if p.atk < 0.3 and not p.did:
			p.did = true
			for e in targets:
				if dist(e, p) < (105.0 if e.has("mh") else 72.0):
					hurt_e(e, dmg(), p.x, p.y)
			hit_barrels(72.0)
	if dx != 0.0 or dy != 0.0:
		var l = sqrt(dx * dx + dy * dy)
		var s = 135.0 * (1.2 if p.ninja else 1.0)
		move_e(p, dx / l * s * dt, dy / l * s * dt)
		p.fs += dt * 8.0
		if not p.blk:
			if absf(dx) >= absf(dy) and dx != 0.0:
				p.dir = "r" if dx > 0.0 else "l"
			elif dy != 0.0:
				p.dir = "d" if dy > 0.0 else "u"
		var fr = int(p.fs)
		if fr % 4 == 0 and p.fr != fr:
			p.fr = fr
			sfx("footstep_0%d" % (1 + fr % 3), 0.25)
	else:
		p.fs = 0.0
	# environment: floor spikes (dodge through them!)
	if sc == "dun" and p.roll <= 0.0:
		var pa = int(floor(p.x / TS))
		var pb = int(floor(p.y / TS))
		if cell(pa, pb) == "L":
			hurt_p(14)
		for q in spike_tiles:
			if q.a == pa and q.b == pb and spike_state(q.k) == 2:
				hurt_p(15 if q.type == "spike" else 20)
				break
	if pr(KEY_SPACE) and p.cd <= 0.0 and can_act and not p.blk and p.roll <= 0.0:
		p.atk = 0.5
		p.cd = 0.65
		p.did = false
		sfx("spin-attack")
		sfx("SwordSwoosh", 0.4)
		sfx("hyah" if randf() < 0.5 else "hwaah", 0.4)
	if pr(KEY_R) and p.cd <= 0.0 and can_act and not p.blk and p.roll <= 0.0:
		if p.mp < 25.0:
			sfx("error")
		else:
			p.mp -= 25.0
			p.cd = 0.8
			shake = 0.35
			sfx("boss_fireball_hit")
			sfx("spin-attack", 0.5)
			fx.append({"n": "explode", "x": p.x, "y": p.y - 6.0, "w": 240.0, "fs": 128, "fr": 8, "t": 0.0, "sp": 14.0})
			for e in targets:
				if dist(e, p) < 120.0:
					hurt_e(e, dmg() * 2, p.x, p.y)
			hit_barrels(120.0)
	if pr(KEY_F) and p.boom and p.bm == null and can_act and not p.blk and p.roll <= 0.0:
		if p.mp < 12.0:
			sfx("error")
		else:
			p.mp -= 12.0
			sfx("throw")
			var v = {"d": Vector2(0, 1), "u": Vector2(0, -1), "l": Vector2(-1, 0), "r": Vector2(1, 0)}[p.dir]
			p.bm = {"x": p.x, "y": p.y, "vx": v.x * 300.0, "vy": v.y * 300.0, "t": 0.0, "h": []}
	if p.bm != null:
		var b = p.bm
		b.t += dt
		if b.t < 0.55:
			b.x += b.vx * dt
			b.y += b.vy * dt
			if solid(b.x, b.y):
				b.t = 0.55
		else:
			var a = atan2(p.y - b.y, p.x - b.x)
			b.x += cos(a) * 340.0 * dt
			b.y += sin(a) * 340.0 * dt
		if b.t >= 0.55 and dist(p, b) < 18.0:
			p.bm = null
			sfx("catch")
		else:
			for e in targets:
				if not (e in b.h) and dist(e, b) < 28.0:
					b.h.append(e)
					hurt_e(e, maxi(1, dmg()), b.x, b.y)
	# interactions
	hint = ""
	if sc == "over":
		if dist(elder, p) < 56.0:
			hint = "[E] Talk"
			if pr(KEY_E):
				say("Elder", ["The dungeon runs deep, hero. Four guardians hold its floors.", "A demon slime, an undead executioner, a minotaur... and Malgrath below.", "You can reach floor %d now. Slain guardians never return - only their minions." % unlocked_floor()])
		elif dist(mira, p) < 56.0:
			hint = "[E] Talk"
			if pr(KEY_E):
				say("Mira", ["Parry the Demon Slime's cleaver, roll through the Executioner's charge,", "dodge the Minotaur's bull rush, and never stand still when Malgrath calls the meteors!"])
		elif dist(shopk, p) < 64.0:
			hint = "[E] Shop"
			if pr(KEY_E):
				sfx("open_shop")
				st = "shop"
		if p.x > 30.0 * TS and p.x < 33.0 * TS and p.y > 5.0 * TS and p.y < 5.8 * TS:
			if unlocked_floor() > 1:
				floor_sel = unlocked_floor() - 1
				st = "floors"
				sfx("menu_select", 0.5)
			else:
				go("dun", Vector2(12.0 * TS, 20.2 * TS), false, 1)
			return
	else:
		if shop_tl.x >= 0 and dist({"x": shop_pos.x, "y": shop_pos.y}, p) < 64.0:
			hint = "[E] Shop"
			if pr(KEY_E):
				sfx("open_shop")
				shop_sel = 0
				st = "shop"
				return
		if dist({"x": chest.x + 16, "y": chest.y + 16}, p) < 46.0 and not chest.o:
			hint = "[E] Open chest"
			if pr(KEY_E):
				chest.o = true
				fl[floor_n].chest = true
				p.key = true
				sfx("treasure-open")
				sfx("item_pickup")
				p.coin += 5 * floor_n
				if floor_n >= 2:
					add_item("mana")
				notify("Got the Dungeon Key!")
		if dist({"x": (gate_tl.x + 1) * TS, "y": (gate_tl.y + 1.5) * TS}, p) < 56.0 and not door.o:
			hint = "[E] Unlock gate" if p.key else "[E] Locked"
			if pr(KEY_E):
				if p.key:
					door.o = true
					fl[floor_n].door = true
					p.key = false
					sfx("unlock_door")
					get_tree().create_timer(0.5).timeout.connect(func(): sfx("bars_open"))
				else:
					sfx("locked_door")
		if stairs_open() and dist({"x": (stairs_tl.x + 1) * TS, "y": (stairs_tl.y + 1) * TS}, p) < 64.0:
			hint = "[E] Descend to floor %d" % (floor_n + 1)
			if pr(KEY_E):
				sfx("unlock_door")
				go("dun", Vector2(12.0 * TS, 20.2 * TS), false, floor_n + 1)
				return
		if cell(int(floor(p.x / TS)), int(floor(p.y / TS))) == "X":
			go("over", Vector2(31.5 * TS, 6.4 * TS))
			return
		if boss != null and not boss_seen and door.o and in_arena():
			boss_intro()
			return
	# enemies
	for e in en:
		e.fl -= dt
		e.tm -= dt
		e.at = maxf(0.0, e.at - dt)
		var d = dist(e, p)
		var a = atan2(p.y - e.y, p.x - e.x)
		var sp = (62.0 if e.t == "g" else 45.0) * (1.0 + (e.sc - 1.0) * 0.25)
		e.stun = maxf(0.0, e.stun - dt)
		if e.stun > 0.0:
			e.tm = maxf(e.tm, 0.3)
			sp = 0.0
		if e.t == "s":
			if e.tm <= 0.0:
				e.tm = randf_range(0.9, 1.6)
				if d < 230.0:
					e.vx = cos(a) * sp * 3.0
					e.vy = sin(a) * sp * 3.0
				else:
					var q = randf_range(0.0, TAU)
					e.vx = cos(q) * 60.0
					e.vy = sin(q) * 60.0
		elif e.t == "d":
			# flying demon: keeps its distance, circles, and spits fireballs
			var spd = 0.0 if e.stun > 0.0 else 1.0
			var mx = 0.0
			var my = 0.0
			if d < 130.0:
				mx = -cos(a)
				my = -sin(a)
			elif d > 250.0 and d < 440.0:
				mx = cos(a)
				my = sin(a)
			elif d <= 250.0:
				mx = -sin(a) * e.dir
				my = cos(a) * e.dir
			e.vx += (mx * 100.0 * spd - e.vx) * dt * 4.0
			e.vy += (my * 100.0 * spd - e.vy) * dt * 4.0
			if e.tm <= 0.0 and d < 340.0 and e.stun <= 0.0:
				e.tm = randf_range(1.8, 2.6)
				e.at = 0.5
				sfx("boss_fireball", 0.35)
				fb.append({"x": e.x, "y": e.y - 6.0, "vx": cos(a) * 170.0, "vy": sin(a) * 170.0, "a": a, "dead": false, "tex": "dproj", "dm": 12})
		elif e.t == "n":
			# nightborne: fast sword-fighter, lunges when close
			var spd2 = 0.0 if e.stun > 0.0 else 1.0
			if d < 320.0 and d > 30.0:
				e.vx += (cos(a) * 135.0 * spd2 - e.vx) * dt * 4.0
				e.vy += (sin(a) * 135.0 * spd2 - e.vy) * dt * 4.0
			else:
				e.vx *= 0.9
			if d < 70.0 and e.tm <= 0.0 and e.stun <= 0.0:
				e.tm = 1.5
				e.at = 0.55
				e.vx = cos(a) * 230.0
				e.vy = sin(a) * 230.0
		elif d < 260.0 and d > 20.0:
			e.vx += (cos(a) * sp - e.vx) * dt * 4.0
			e.vy += (sin(a) * sp - e.vy) * dt * 4.0
		else:
			e.vx *= 0.9
		e.vx *= pow(0.02, dt)
		e.vy *= pow(0.02, dt)
		move_e(e, e.vx * dt, e.vy * dt, 12.0, 8.0)
		if d < (34.0 if e.t == "n" else 26.0) and e.stun <= 0.0:
			var res = hurt_p({"s": 10.0, "g": 18.0, "d": 8.0, "n": 22.0}[e.t] * (1.4 if e.el else 1.0), e)
			if res == "perfect":
				e.stun = 1.2
				e.vx = -cos(a) * 300.0
				e.vy = -sin(a) * 300.0
			elif res == "block":
				e.vx = -cos(a) * 200.0
				e.vy = -sin(a) * 200.0
	if boss != null:
		boss_ai(dt)
	for m in meteors.duplicate():
		m.t += dt
		if m.t >= 1.1:
			meteors.erase(m)
			shake = 0.25
			sfx("boss_fireball_hit", 0.6)
			fx.append({"n": "explode", "x": m.x, "y": m.y, "w": 120.0, "fs": 128, "fr": 8, "t": 0.0, "sp": 14.0})
			if Vector2(m.x - p.x, m.y - p.y).length() < 50.0:
				hurt_p(22)
	for f in fb:
		f.x += f.vx * dt
		f.y += f.vy * dt
		if f.has("rf"):
			if boss != null and dist(f, boss) < 52.0:
				f.dead = true
				sfx("boss_fireball_hit", 0.6)
				hurt_e(boss, dmg() * 3, f.x, f.y)
		elif dist(f, p) < 20.0 and p.inv <= 0.0 and p.roll <= 0.0:
			var res = hurt_p(f.get("dm", 18), f)
			if res == "perfect":
				f.vx = -f.vx * 1.4
				f.vy = -f.vy * 1.4
				f.a += PI
				f.rf = true
				sfx("catch")
			else:
				f.dead = true
				sfx("boss_fireball_hit", 0.5)
		if solid(f.x, f.y):
			f.dead = true
	fb = fb.filter(func(f): return not f.dead)
	for c in coins:
		if dist(c, p) < 60.0:
			c.x += (p.x - c.x) * dt * 8.0
			c.y += (p.y - c.y) * dt * 8.0
		if dist(c, p) < 14.0:
			c.g = true
			p.coin += c.v
			sfx("item_pickup", 0.4)
	coins = coins.filter(func(c): return not c.has("g"))

# ---------------------------------------------------------------- drawing
func spr(n, fx_, fy_, fw, fh, pos, size = null, flip = false, mod = Color.WHITE):
	var sz = Vector2(fw, fh) if size == null else size
	draw_set_transform(pos, 0.0, Vector2(-1.0 if flip else 1.0, 1.0))
	draw_texture_rect_region(T[n], Rect2(-sz / 2.0, sz), Rect2(fx_, fy_, fw, fh), mod)
	draw_set_transform(Vector2.ZERO, 0.0, Vector2.ONE)

func shadow(x, y, w = 28.0):
	draw_texture_rect(T["Shadow"], Rect2(x - w / 2.0, y - w / 2.0 + 14.0, w, w), false, Color(1, 1, 1, 0.5))

func ellipse(c, rx, ry, n = 28):
	var pts = PackedVector2Array()
	for i in range(n):
		var a = TAU * i / n
		pts.append(c + Vector2(cos(a) * rx, sin(a) * ry))
	return pts

func hsh(a, b):
	return ((a * 73856093) ^ (b * 19349663)) & 0xffff

func path_rect(a, b):
	var n = ow_path.has(Vector2i(a, b - 1))
	var s = ow_path.has(Vector2i(a, b + 1))
	var e = ow_path.has(Vector2i(a + 1, b))
	var w = ow_path.has(Vector2i(a - 1, b))
	var r = 1
	var c = 6
	if n and s and e and w:
		r = 1
		c = 6
	elif s and e and not n and not w:
		r = 0
		c = 5
	elif s and w and not n and not e:
		r = 0
		c = 7
	elif n and e and not s and not w:
		r = 2
		c = 5
	elif n and w and not s and not e:
		r = 2
		c = 7
	elif s and e and w:
		r = 0
		c = 6
	elif n and e and w:
		r = 2
		c = 6
	elif n and s and e:
		r = 1
		c = 5
	elif n and s and w:
		r = 1
		c = 7
	elif e and w:
		r = 3
		c = 6
	elif n and s:
		r = 1
		c = 4
	elif e:
		r = 3
		c = 5
	elif w:
		r = 3
		c = 7
	elif s:
		r = 0
		c = 4
	elif n:
		r = 2
		c = 4
	else:
		r = 3
		c = 4
	return Rect2(c * 32, r * 32, 32, 32)

func bite(x, y, sx, sy):
	var corner = Vector2(x + (0.0 if sx < 0 else float(TS)), y + (0.0 if sy < 0 else float(TS)))
	var dx = -float(sx)
	var dy = -float(sy)
	var pts = PackedVector2Array([corner])
	for i in range(7):
		var a = (PI / 2.0) * i / 6.0
		pts.append(corner + Vector2(dx * cos(a) * 9.0, dy * sin(a) * 9.0))
	draw_colored_polygon(pts, Color(0.318, 0.663, 0.306))

func draw_tile(a, b):
	var x = a * TS
	var y = b * TS
	var r = Rect2(x, y, TS, TS)
	if sc == "over":
		if a < 0 or b < 0 or a >= OW or b >= OH:
			return
		var k = Vector2i(a, b)
		var h = hsh(a, b) % 9
		var cells = [Vector2(0, 0), Vector2(1, 0), Vector2(2, 0), Vector2(3, 0), Vector2(0, 1), Vector2(3, 1), Vector2(0, 2), Vector2(1, 2), Vector2(2, 2)]
		var cc = cells[h]
		draw_texture_rect_region(T["grass"], r, Rect2(cc.x * 32, cc.y * 32, 32, 32))
		if ow_deco.has(k):
			draw_texture_rect_region(T["grass"], r, Rect2(ow_deco[k] * 32, 32, 32, 32))
		if ow_path.has(k):
			draw_texture_rect_region(T["grass"], r, path_rect(a, b))
			if ow_path.has(Vector2i(a, b - 1)) and ow_path.has(Vector2i(a - 1, b)) and not ow_path.has(Vector2i(a - 1, b - 1)):
				bite(x, y, -1, -1)
			if ow_path.has(Vector2i(a, b - 1)) and ow_path.has(Vector2i(a + 1, b)) and not ow_path.has(Vector2i(a + 1, b - 1)):
				bite(x, y, 1, -1)
			if ow_path.has(Vector2i(a, b + 1)) and ow_path.has(Vector2i(a - 1, b)) and not ow_path.has(Vector2i(a - 1, b + 1)):
				bite(x, y, -1, 1)
			if ow_path.has(Vector2i(a, b + 1)) and ow_path.has(Vector2i(a + 1, b)) and not ow_path.has(Vector2i(a + 1, b + 1)):
				bite(x, y, 1, 1)
		return
	if a < 0 or b < 0 or a >= dw or b >= dh:
		return
	if dfloor(a, b):
		draw_dfloor(a, b, x, y, r)
	else:
		draw_dwall(a, b, x, y, r)

func draw_tree(a, b, v):
	var cx = a * TS + 16.0 + (hsh(a, b) % 7) - 3.0
	var base = b * TS + 30.0
	draw_colored_polygon(ellipse(Vector2(cx, base), 20.0, 7.0), Color(0, 0, 0, 0.25))
	draw_rect(Rect2(cx - 4, base - 20, 8, 20), Color("#5a3a22"))
	draw_rect(Rect2(cx - 4, base - 20, 3, 20), Color("#7a5232"))
	var dk = Color("#1f5d34")
	var md = Color("#2f8a44")
	var lt = Color("#5cc062")
	if v == 2:
		dk = Color("#9a3a1c")
		md = Color("#d9742a")
		lt = Color("#f5b04a")
	elif v == 1:
		dk = Color("#1b6a4a")
		md = Color("#2aa06a")
		lt = Color("#66d49a")
	draw_circle(Vector2(cx, base - 36), 20.0, dk)
	draw_circle(Vector2(cx - 12, base - 26), 15.0, dk)
	draw_circle(Vector2(cx + 12, base - 26), 15.0, dk)
	draw_circle(Vector2(cx - 2, base - 40), 15.0, md)
	draw_circle(Vector2(cx - 11, base - 28), 10.0, md)
	draw_circle(Vector2(cx + 10, base - 30), 9.0, md)
	draw_circle(Vector2(cx - 6, base - 45), 8.0, lt)
	draw_circle(Vector2(cx + 5, base - 38), 4.0, lt)

func draw_rock(k):
	var c = Vector2(k.x * TS + 16.0, k.y * TS + 20.0)
	draw_colored_polygon(ellipse(c + Vector2(0, 6), 17.0, 6.0), Color(0, 0, 0, 0.25))
	draw_colored_polygon(ellipse(c, 15.0, 11.0), Color("#6f7482"))
	draw_colored_polygon(ellipse(c + Vector2(-3, -3), 10.0, 7.0), Color("#9aa0ae"))
	draw_circle(c + Vector2(-5, -6), 3.0, Color("#c9ceda"))

func draw_lamp(k):
	var x = k.x * TS + 16.0
	var y = k.y * TS + 30.0
	draw_colored_polygon(ellipse(Vector2(x, y), 8.0, 3.0), Color(0, 0, 0, 0.25))
	draw_rect(Rect2(x - 2, y - 38, 4, 38), Color("#2b2b35"))
	draw_rect(Rect2(x - 7, y - 48, 14, 11), Color("#ffe29a"))
	draw_rect(Rect2(x - 8, y - 50, 16, 3), Color("#2b2b35"))
	draw_circle(Vector2(x, y - 42), 20.0, Color(1.0, 0.85, 0.45, 0.03 + 0.09 * dark + 0.01 * sin(t * 4.0 + k.x)))

func draw_pond():
	var c = Vector2(21.0 * TS, 21.5 * TS)
	draw_colored_polygon(ellipse(c, 4.6 * TS, 2.5 * TS, 40), Color("#c9b27a"))
	draw_colored_polygon(ellipse(c, 4.25 * TS, 2.25 * TS, 40), Color("#2a78b0"))
	draw_colored_polygon(ellipse(c, 3.6 * TS, 1.75 * TS, 40), Color("#3593cc"))
	draw_colored_polygon(ellipse(c + Vector2(0, -5), 2.5 * TS, 1.0 * TS, 40), Color("#5ab4e8"))
	for i in range(7):
		var x = c.x + sin(t * 0.7 + i * 1.9) * 3.0 * TS
		var y = c.y + cos(t * 0.5 + i * 2.3) * 1.2 * TS
		draw_line(Vector2(x - 9, y), Vector2(x + 9, y), Color(1, 1, 1, 0.35 + 0.25 * sin(t * 2.0 + i)), 2.0)
	draw_circle(c + Vector2(-70, 4), 9.0, Color("#3f9a4c"))
	draw_circle(c + Vector2(80, -10), 7.0, Color("#3f9a4c"))
	draw_circle(c + Vector2(-68, 2), 3.0, Color("#ffb7d5"))

func draw_stall():
	var x0 = 9.0 * TS
	var y0 = 10.0 * TS
	draw_rect(Rect2(x0, y0, 3 * TS, TS), Color("#6b4423"))
	draw_rect(Rect2(x0, y0, 3 * TS, 9), Color("#a06a38"))
	draw_rect(Rect2(x0, y0 + TS - 5, 3 * TS, 5), Color("#47301a"))
	spr("fish", (int(t * 4) % 13) * 32, 0, 32, 32, Vector2(x0 + 1.5 * TS, y0 + 2))
	draw_rect(Rect2(x0 - 3, 7.0 * TS + 10, 6, 3 * TS + 6), Color("#5a3a22"))
	draw_rect(Rect2(x0 + 3 * TS - 3, 7.0 * TS + 10, 6, 3 * TS + 6), Color("#5a3a22"))
	var n = 8
	var w = (3.0 * TS + 18.0) / n
	for i in range(n):
		var col = Color("#d83a3a") if i % 2 == 0 else Color("#f4ecd8")
		draw_rect(Rect2(x0 - 9 + i * w, 7.0 * TS - 4, w, 34), col)
		draw_circle(Vector2(x0 - 9 + i * w + w / 2.0, 7.0 * TS + 30), w / 2.0, col)
	draw_string(F["ab"], Vector2(x0, 7.0 * TS - 8), "SHOP", HORIZONTAL_ALIGNMENT_CENTER, 3 * TS, 32, Color("#ffd34d"))

func draw_npc(n, o):
	shadow(o.x, o.y)
	spr(n, 0, 0, 40, 64, Vector2(o.x, o.y - 24.0 + sin(t * 2.0 + o.x) * 1.0), Vector2(40, 64))

func _draw():
	if st == "title":
		return
	obj_items.clear()
	var c = cam.get_screen_center_position()
	var half = Vector2(W, H) * 0.5 / cam.zoom.x
	var vr = Rect2(c - half - Vector2(64, 96), half * 2.0 + Vector2(128, 192))
	for b in range(int(floor(vr.position.y / TS)), int(floor(vr.end.y / TS)) + 1):
		for a in range(int(floor(vr.position.x / TS)), int(floor(vr.end.x / TS)) + 1):
			draw_tile(a, b)
			if sc == "dun":
				collect_obj(a, b)
	var items = [[p.y, "p", null]]
	if sc == "over":
		draw_pond()
		draw_texture(T["dungeon_entrance"], Vector2(30 * TS, 2 * TS))
		items.append_array([[elder.y, "e", null], [mira.y, "m", null], [shopk.y, "s", null], [11.0 * TS, "stall", null]])
		for k in ow_trees:
			if vr.has_point(Vector2(k.x * TS, k.y * TS)):
				items.append([k.y * TS + 30.0, "tree", k])
		for k in ow_rocks:
			if vr.has_point(Vector2(k.x * TS, k.y * TS)):
				items.append([k.y * TS + 24.0, "rock", k])
		for k in lamps:
			items.append([k.y * TS + 30.0, "lamp", k])
	else:
		draw_arena_decor()
		draw_gate()
		for q in spike_tiles:
			draw_spikes(q)
		if stairs_open():
			draw_stairs()
		for q in torch_tiles:
			spr("torch", (int(t * 8 + q.x) % 5) * 32, 0, 32, 64, Vector2(q.x * TS + 16, q.y * TS + 8))
		items.append_array(obj_items)
		items.append([chest.y + 30.0, "chest", null])
		if shop_tl.x >= 0:
			items.append([shop_pos.y, "dshop", null])
	for q in barrels:
		items.append([q.b * TS + 30.0, "barrel", q])
	for e in en:
		items.append([e.y, "en", e])
	if boss != null and boss.a > 0.0:
		items.append([boss.y, "b", null])
	if corpse != null:
		items.append([corpse.y, "corpse", null])
	items.sort_custom(func(a, b): return a[0] < b[0])
	for it in items:
		match it[1]:
			"p": draw_player()
			"e":
				draw_npc("npc", elder)
				if not Q[0][1]:
					draw_string(F["ab"], Vector2(elder.x - 20, elder.y - 62 + sin(t * 5.0) * 3.0), "!", HORIZONTAL_ALIGNMENT_CENTER, 40, 48, Color("#ffd34d"))
			"m": draw_npc("npc2", mira)
			"dshop":
				draw_npc("shk", {"x": shop_pos.x, "y": shop_pos.y})
				draw_string(F["ab"], Vector2(shop_pos.x - 30, shop_pos.y - 62 + sin(t * 4.0) * 2.0), "SHOP", HORIZONTAL_ALIGNMENT_CENTER, 60, 24, Color("#ffd34d"))
			"s": draw_npc("shk", shopk)
			"stall": draw_stall()
			"tree": draw_tree(it[2].x, it[2].y, ow_trees[it[2]])
			"rock": draw_rock(it[2])
			"lamp": draw_lamp(it[2])
			"dobj": draw_dobj(it[2])
			"chest":
				draw_colored_polygon(ellipse(Vector2(chest.x + 16, chest.y + 28), 17.0, 6.0), Color(0, 0, 0, 0.3))
				spr("chest", 64 if chest.o else 0, 0, 64, 64, Vector2(chest.x + 16, chest.y + 10), Vector2(54, 54))
			"barrel": draw_barrel(it[2])
			"en": draw_enemy(it[2])
			"b": draw_boss()
			"corpse": draw_corpse()
	for c2 in coins:
		var cp = Vector2(c2.x, c2.y - 4.0 + sin(t * 8.0 + c2.x) * 2.0)
		draw_circle(cp, 5.0, Color("#ffd34d"))
		draw_rect(Rect2(cp.x - 2, cp.y - 4, 2, 3), Color(1, 1, 1, 0.6))
	if p.bm != null:
		spr("boomerang", (int(t * 20) % 8) * 32, 0, 32, 32, Vector2(p.bm.x, p.bm.y))
	for m in meteors:
		var mr = 18.0 + 28.0 * clampf(m.t / 1.1, 0.0, 1.0)
		draw_circle(Vector2(m.x, m.y), mr, Color(1, 0.25, 0.1, 0.10 + 0.25 * m.t / 1.1))
		draw_arc(Vector2(m.x, m.y), 46.0, 0.0, TAU, 32, Color(1, 0.45, 0.2, 0.9), 2.0)
	for f in fb:
		draw_set_transform(Vector2(f.x, f.y), f.a, Vector2.ONE)
		if f.has("tex"):
			draw_texture_rect(T[f.tex], Rect2(-24, -16, 48, 32), false, Color.WHITE)
		else:
			draw_texture_rect(T["beam"], Rect2(-20, -10, 40, 20), false, f.get("col", Color.WHITE))
		draw_set_transform(Vector2.ZERO, 0.0, Vector2.ONE)
	for f in fx:
		if f.t >= 0.0:
			var fs = f.fs
			spr(f.n, int(f.t * f.sp) * fs, 0, fs, fs, Vector2(f.x, f.y), Vector2(f.w, f.w))
	for q in (pops if opt_text else []):
		var qc = q.get("col", Color(1, 0.7, 0.7))
		draw_string(F["m5"], Vector2(q.x - 50, q.y), q.s, HORIZONTAL_ALIGNMENT_CENTER, 100, 32, Color(qc.r, qc.g, qc.b, clampf(q.t * 2.0, 0.0, 1.0)))

func pframe():
	if p.stun > 0.0:
		return 76
	if p.roll > 0.0:
		return 74 + clampi(int((1.0 - p.roll / 0.32) * 3.0), 0, 2)
	if p.atk > 0.0:
		return 66 + clampi(int((1.0 - p.atk / 0.5) * 8.0), 0, 7)
	if p.blk:
		if p.dir == "d":
			return 55
		if p.dir == "u":
			return 59
		return 62
	var moving = p.fs > 0.0
	var k = int(p.fs) % 4
	if p.dir == "d":
		return [9, 10, 11, 12][k] if moving else 0
	if p.dir == "u":
		return [13, 14, 15, 16][k] if moving else 3
	return [17, 18, 19, 20][k] if moving else 6

func draw_layers(fr, pos, flip, mod = Color.WHITE):
	var cx = (fr % 16) * 64
	var ry = int(fr / 16) * 64
	var blade = "katana" if p.katana else "sword"
	spr(blade, cx, ry + 512, 64, 64, pos, Vector2(64, 64), flip, mod)
	spr("ninja" if p.ninja else "body", cx, ry, 64, 64, pos, Vector2(64, 64), flip, mod)
	spr(blade, cx, ry, 64, 64, pos, Vector2(64, 64), flip, mod)

func draw_player():
	if p.inv > 0.0 and p.roll <= 0.0 and int(t * 20) % 2 == 0:
		return
	shadow(p.x, p.y)
	var fr = pframe()
	var fl2 = p.dir == "l"
	if p.roll > 0.0:
		fl2 = p.rv.x < 0.0
		for i in range(1, 3):
			draw_layers(fr, Vector2(p.x - p.rv.x * i * 14.0, p.y - 16.0 - p.rv.y * i * 14.0), fl2, Color(0.6, 0.8, 1.0, 0.4 / i))
	draw_layers(fr, Vector2(p.x, p.y - 16.0), fl2)
	if p.sta < 99.0:
		draw_arc(Vector2(p.x, p.y + 12.0), 15.0, -PI / 2.0, -PI / 2.0 + TAU * p.sta / 100.0, 24, Color(0.5, 1.0, 0.6, 0.85), 2.0)
	if p.blk:
		var ang = {"d": PI / 2.0, "u": -PI / 2.0, "l": PI, "r": 0.0}[p.dir]
		var perfect = p.blk_t < 0.2
		draw_arc(Vector2(p.x, p.y - 12.0), 26.0, ang - 0.95, ang + 0.95, 18, Color(1, 1, 1, 0.95) if perfect else Color(0.5, 0.8, 1.0, 0.8), 4.0 if perfect else 3.0)

func collect_obj(a, b):
	var c = cell(a, b)
	if c == "p" or c == "S" or c == "k" or c == "u":
		obj_items.append([(b + 1) * TS - 4.0, "dobj", Vector3i(a, b, c.unicode_at(0))])

func draw_gate():
	if gate_tl.x < 0:
		return
	var rc = Rect2(gate_tl.x * TS, gate_tl.y * TS, 64, 64)
	if floor_n == 2:
		if not door.o:
			draw_texture_rect_region(T["dprops"], rc, Rect2(0, 32, 64, 64))
	else:
		draw_texture_rect_region(T["dprops"], rc, Rect2(64 + 64 * clampi(int(door.k), 0, 4), 32, 64, 64))

func draw_arena_decor():
	var c = (ar0 + ar1) / 2.0
	if floor_n == 3:
		var r = minf(ar1.x - ar0.x, ar1.y - ar0.y) * 0.46
		var col = Color(0.75, 0.45, 1.0, 0.55 + 0.25 * sin(t * 2.0))
		draw_arc(c, r, 0.0, TAU, 48, col, 3.0)
		draw_arc(c, r * 0.88, 0.0, TAU, 48, col, 2.0)
		var pts = []
		for i in range(5):
			var an = -PI / 2.0 + TAU * i / 5.0
			pts.append(c + Vector2(cos(an), sin(an)) * r * 0.88)
		for i in range(5):
			draw_line(pts[i], pts[(i + 2) % 5], col, 3.0)
	elif floor_n == 4:
		var tx0 = c.x
		var ty0 = ar0.y - 6.0
		draw_circle(Vector2(tx0, ty0 - 14.0), 56.0, Color(1.0, 0.3, 0.2, 0.08 + 0.04 * sin(t * 3.0)))
		draw_rect(Rect2(tx0 - 28, ty0 - 44, 56, 52), Color("#2e1015"))
		draw_rect(Rect2(tx0 - 22, ty0 - 38, 44, 40), Color("#7a1c26"))
		draw_rect(Rect2(tx0 - 34, ty0 - 12, 68, 16), Color("#241013"))
		draw_rect(Rect2(tx0 - 34, ty0 - 12, 68, 4), Color("#d9a032"))
		for i in range(5):
			var sx = tx0 - 24 + i * 12
			draw_colored_polygon(PackedVector2Array([Vector2(sx - 5, ty0 - 44), Vector2(sx, ty0 - 58 - (i % 2) * 6), Vector2(sx + 5, ty0 - 44)]), Color("#d9a032"))
	elif floor_n == 1:
		for i in range(6):
			var an = TAU * i / 6.0 + 0.4
			draw_line(c + Vector2(cos(an), sin(an)) * 20.0, c + Vector2(cos(an), sin(an)) * (70.0 + (i % 2) * 24.0), Color(1.0, 0.45, 0.1, 0.25 + 0.15 * sin(t * 2.0 + i)), 3.0)

func draw_lava(x, y, a, b):
	draw_rect(Rect2(x, y, TS, TS), Color("#8c2208"))
	var ph = t * 1.5 + a * 0.7 + b * 1.1
	for i in range(3):
		var yy = y + 4.0 + i * 10.0 + sin(ph + i * 2.0) * 3.0
		draw_rect(Rect2(x + 2.0 + (i * 7) % 11, yy, 14.0 + sin(ph * 1.3 + i) * 4.0, 3.0), Color("#ff7a1a"))
	draw_circle(Vector2(x + 16.0 + sin(ph) * 8.0, y + 16.0 + cos(ph * 0.8) * 8.0), 3.0, Color(1.0, 0.85, 0.3, 0.9))
	if cell(a, b - 1) != "L":
		draw_rect(Rect2(x, y, TS, 3), Color("#3a0e04"))
	if cell(a, b + 1) != "L":
		draw_rect(Rect2(x, y + TS - 3, TS, 3), Color("#3a0e04"))
	if cell(a - 1, b) != "L":
		draw_rect(Rect2(x, y, 3, TS), Color("#3a0e04"))
	if cell(a + 1, b) != "L":
		draw_rect(Rect2(x + TS - 3, y, 3, TS), Color("#3a0e04"))

func draw_dfloor(a, b, x, y, r):
	var c = cell(a, b)
	var h = hsh(a, b)
	if floor_n == 2:
		draw_texture_rect_region(T["grass"], r, Rect2(192, 32, 32, 32))
		if h % 5 == 0:
			draw_rect(Rect2(x + 3 + h % 20, y + 3 + (h >> 3) % 20, 4, 3), Color(0.45, 0.38, 0.3))
		if h % 19 == 0:
			draw_line(Vector2(x + 6, y + 10), Vector2(x + 22, y + 15), Color(0.9, 0.88, 0.8), 2.0)
			draw_line(Vector2(x + 10, y + 14), Vector2(x + 16, y + 8), Color(0.9, 0.88, 0.8), 2.0)
	else:
		var cells = [Vector2(0, 0), Vector2(1, 0), Vector2(0, 1), Vector2(1, 1), Vector2(3, 0), Vector2(3, 1), Vector2(0, 0), Vector2(1, 1)]
		var cc = cells[h % 8]
		var tint = Color.WHITE
		if floor_n == 3:
			tint = Color(0.78, 0.66, 1.0)
		elif floor_n == 4:
			tint = Color(0.92, 0.62, 0.56)
		draw_texture_rect_region(T["dungeon"], r, Rect2(cc.x * 32, cc.y * 32, 32, 32), tint)
	if c == "L":
		draw_lava(x, y, a, b)
	elif c == "r":
		draw_rect(r, Color("#7a1224"))
		draw_rect(Rect2(x + 14, y, 2, TS), Color(0.55, 0.08, 0.16))
		if cell(a - 1, b) != "r":
			draw_rect(Rect2(x, y, 3, TS), Color("#d9a032"))
		if cell(a + 1, b) != "r":
			draw_rect(Rect2(x + TS - 3, y, 3, TS), Color("#d9a032"))
	elif c == "c":
		draw_circle(Vector2(x + 16, y + 20), 14.0 + sin(t * 8.0 + a) * 1.5, Color(1.0, 0.8, 0.4, 0.10))
		draw_rect(Rect2(x + 14, y + 16, 4, 9), Color("#efe6c8"))
		draw_colored_polygon(PackedVector2Array([Vector2(x + 13, y + 16), Vector2(x + 16, y + 8 + sin(t * 10.0 + a) * 1.5), Vector2(x + 19, y + 16)]), Color(1.0, 0.75, 0.25))
	elif c == "o":
		var hc = Vector2(x + 16, y + 17)
		draw_circle(hc, 15.0, Color(0.22, 0.2, 0.26))
		draw_circle(hc, 13.0, Color(0.02, 0.02, 0.04))
		draw_arc(hc, 14.0, 0.0, TAU, 22, Color(0.5, 0.5, 0.6), 2.0)
	elif c == "X":
		draw_colored_polygon(PackedVector2Array([Vector2(x + 6, y + 8), Vector2(x + 26, y + 8), Vector2(x + 16, y + 26)]), Color(1.0, 0.85, 0.3, 0.45 + 0.25 * sin(t * 4.0)))

func draw_dwall(a, b, x, y, r):
	var pal = PAL[floor_n]
	var h = hsh(a, b)
	if dfloor(a, b + 1):
		draw_rect(r, pal.face)
		if floor_n == 2:
			for i in range(4):
				draw_circle(Vector2(x + 4 + ((h >> (i * 3)) % 24), y + 5 + i * 7), 3.0 + (h >> i) % 3, pal.mortar)
			draw_line(Vector2(x + 4, y + 20), Vector2(x + 26, y + 14), pal.lo, 2.0)
		else:
			for row in range(2):
				var yy = y + row * 16
				draw_line(Vector2(x, yy + 15), Vector2(x + TS, yy + 15), pal.mortar, 2.0)
				if row % 2 == 0:
					draw_line(Vector2(x + 16, yy), Vector2(x + 16, yy + 15), pal.mortar, 2.0)
				else:
					draw_line(Vector2(x + 8, yy), Vector2(x + 8, yy + 15), pal.mortar, 2.0)
					draw_line(Vector2(x + 24, yy), Vector2(x + 24, yy + 15), pal.mortar, 2.0)
		draw_rect(Rect2(x, y, TS, 3), pal.hi)
		draw_rect(Rect2(x, y + TS - 4, TS, 4), pal.lo)
		if floor_n == 3 and h % 7 == 0:
			draw_rect(Rect2(x + 8, y + 6, 16, 18), pal.lo)
			draw_circle(Vector2(x + 16, y + 14), 5.0, Color("#d8d0c0"))
			draw_rect(Rect2(x + 12, y + 12, 3, 3), Color("#1a1330"))
			draw_rect(Rect2(x + 17, y + 12, 3, 3), Color("#1a1330"))
		if floor_n == 4 and h % 4 == 0:
			var gc = Color(1.0, 0.45, 0.12, 0.7 + 0.2 * sin(t * 3.0 + a))
			draw_line(Vector2(x + 6, y + 6), Vector2(x + 14, y + 16), gc, 2.0)
			draw_line(Vector2(x + 14, y + 16), Vector2(x + 11, y + 27), gc, 2.0)
	elif dfloor(a, b - 1):
		draw_rect(r, pal.cap)
		draw_rect(Rect2(x, y, TS, 5), pal.caphi)
		draw_rect(Rect2(x, y + 5, TS, 3), pal.capsh)
	elif dfloor(a + 1, b) or dfloor(a - 1, b):
		draw_rect(r, pal.side)
		draw_rect(Rect2(x + (TS - 3 if dfloor(a - 1, b) else 0), y, 3, TS), pal.hi)
	else:
		draw_rect(r, pal.void)
		draw_rect(Rect2(x + 6, y + 6, 8, 8), pal.void2)

func draw_pillar(cx, by):
	if floor_n == 2:
		draw_rect(Rect2(cx - 6, by - 46, 12, 46), Color("#6a4a2a"))
		draw_rect(Rect2(cx - 6, by - 46, 4, 46), Color("#8a6238"))
		draw_rect(Rect2(cx - 10, by - 52, 20, 14), Color("#a9825a"))
		draw_rect(Rect2(cx - 6, by - 48, 4, 4), Color("#ff4a2a"))
		draw_rect(Rect2(cx + 2, by - 48, 4, 4), Color("#ff4a2a"))
		draw_rect(Rect2(cx - 4, by - 41, 8, 3), Color("#2a1a10"))
	elif floor_n == 3:
		for i in range(3):
			var yy = by - 14.0 - i * 14.0
			draw_circle(Vector2(cx, yy), 9.0, Color("#d8d0c0"))
			draw_rect(Rect2(cx - 5, yy - 3, 3, 4), Color("#2a2030"))
			draw_rect(Rect2(cx + 2, yy - 3, 3, 4), Color("#2a2030"))
	elif floor_n == 4:
		draw_rect(Rect2(cx - 9, by - 40, 18, 40), Color("#2a1216"))
		draw_rect(Rect2(cx - 9, by - 40, 5, 40), Color("#4a2026"))
		draw_rect(Rect2(cx - 11, by - 44, 22, 8), Color("#52262d"))
		var fh = 14.0 + sin(t * 10.0 + cx) * 3.0
		draw_colored_polygon(PackedVector2Array([Vector2(cx - 7, by - 44), Vector2(cx, by - 44 - fh), Vector2(cx + 7, by - 44)]), Color(1.0, 0.5, 0.12, 0.9))
	else:
		draw_rect(Rect2(cx - 9, by - 44, 18, 44), Color("#4a5578"))
		draw_rect(Rect2(cx - 9, by - 44, 5, 44), Color("#6b79a6"))
		draw_rect(Rect2(cx - 12, by - 48, 24, 8), Color("#56639a"))
		draw_rect(Rect2(cx - 12, by - 6, 24, 6), Color("#3b4673"))

func draw_solid_deco(cx, by):
	if floor_n == 2:
		draw_colored_polygon(ellipse(Vector2(cx, by - 12), 16.0, 13.0), Color("#6b6358"))
		draw_colored_polygon(ellipse(Vector2(cx - 3, by - 15), 10.0, 8.0), Color("#8c8374"))
	elif floor_n == 3:
		draw_rect(Rect2(cx - 13, by - 22, 26, 22), Color("#4c4268"))
		draw_rect(Rect2(cx - 11, by - 26, 22, 8), Color("#7a6da0"))
		draw_rect(Rect2(cx - 1, by - 24, 3, 18), Color("#2e2450"))
		draw_rect(Rect2(cx - 6, by - 18, 13, 3), Color("#2e2450"))
	else:
		var tint = Color(1.0, 0.62, 0.56) if floor_n == 4 else Color.WHITE
		draw_texture_rect_region(T["dprops"], Rect2(cx - 16, by - 48, 32, 48), Rect2(384, 0, 32, 48), tint)

func draw_campfire(cx, by):
	draw_line(Vector2(cx - 11, by - 3), Vector2(cx + 11, by - 11), Color("#5a3a22"), 5.0)
	draw_line(Vector2(cx + 11, by - 3), Vector2(cx - 11, by - 11), Color("#4a2e1a"), 5.0)
	var f = 8.0 + sin(t * 12.0 + cx) * 3.0
	draw_colored_polygon(PackedVector2Array([Vector2(cx - 9, by - 8), Vector2(cx - 2, by - 12 - f * 2.0), Vector2(cx, by - 20 - f), Vector2(cx + 3, by - 12 - f * 2.0), Vector2(cx + 9, by - 8)]), Color(1.0, 0.5, 0.12, 0.95))
	draw_colored_polygon(PackedVector2Array([Vector2(cx - 5, by - 8), Vector2(cx, by - 14 - f), Vector2(cx + 5, by - 8)]), Color(1.0, 0.85, 0.3, 0.95))

func draw_brazier(cx, by):
	draw_rect(Rect2(cx - 3, by - 20, 6, 20), Color("#2a2a35"))
	draw_colored_polygon(PackedVector2Array([Vector2(cx - 13, by - 28), Vector2(cx + 13, by - 28), Vector2(cx + 8, by - 18), Vector2(cx - 8, by - 18)]), Color("#3a3a48"))
	var f = 10.0 + sin(t * 11.0 + cx) * 3.0
	draw_colored_polygon(PackedVector2Array([Vector2(cx - 10, by - 28), Vector2(cx - 3, by - 34 - f), Vector2(cx, by - 42 - f), Vector2(cx + 4, by - 33 - f), Vector2(cx + 10, by - 28)]), Color(1.0, 0.45, 0.1, 0.95))
	draw_colored_polygon(PackedVector2Array([Vector2(cx - 5, by - 28), Vector2(cx, by - 36 - f), Vector2(cx + 5, by - 28)]), Color(1.0, 0.85, 0.3, 0.95))

func draw_dobj(v):
	var ch = char(v.z)
	var cx = v.x * TS + 16.0
	var by = v.y * TS + 30.0
	draw_colored_polygon(ellipse(Vector2(cx, by), 15.0, 5.0), Color(0, 0, 0, 0.3))
	if ch == "p":
		draw_pillar(cx, by)
	elif ch == "S":
		draw_solid_deco(cx, by)
	elif ch == "k":
		draw_campfire(cx, by)
	else:
		draw_brazier(cx, by)

func draw_fire_vent(q):
	var s = spike_state(q.k)
	var x = q.a * TS
	var y = q.b * TS
	draw_rect(Rect2(x + 4, y + 4, TS - 8, TS - 8), Color(0.16, 0.08, 0.07))
	draw_circle(Vector2(x + 16, y + 16), 7.0, Color(0.05, 0.03, 0.03))
	if s == 1:
		draw_circle(Vector2(x + 16, y + 16), 6.0 + 2.0 * sin(t * 24.0), Color(1.0, 0.4, 0.1, 0.8))
	elif s == 2:
		var hgt = 30.0 + 6.0 * sin(t * 20.0)
		draw_colored_polygon(PackedVector2Array([Vector2(x + 6, y + 22), Vector2(x + 16, y + 22 - hgt), Vector2(x + 26, y + 22)]), Color(1.0, 0.45, 0.1, 0.9))
		draw_colored_polygon(PackedVector2Array([Vector2(x + 10, y + 22), Vector2(x + 16, y + 22 - hgt * 0.65), Vector2(x + 22, y + 22)]), Color(1.0, 0.85, 0.3, 0.95))

func draw_barrel(q):
	var x = q.a * TS + 16.0
	var y = q.b * TS + 28.0
	draw_colored_polygon(ellipse(Vector2(x, y), 14.0, 5.0), Color(0, 0, 0, 0.3))
	draw_rect(Rect2(x - 11, y - 24, 22, 24), Color("#7a4a26"))
	draw_rect(Rect2(x - 11, y - 24, 6, 24), Color("#965c30"))
	draw_rect(Rect2(x - 12, y - 18, 24, 3), Color("#3a3a46"))
	draw_rect(Rect2(x - 12, y - 8, 24, 3), Color("#3a3a46"))
	draw_colored_polygon(ellipse(Vector2(x, y - 24), 11.0, 4.0), Color("#a8703c"))

func draw_spikes(q):
	if q.type == "fire":
		draw_fire_vent(q)
		return
	var s = spike_state(q.k)
	var x = q.a * TS
	var y = q.b * TS
	draw_rect(Rect2(x + 1, y + 1, TS - 2, TS - 2), Color(0.1, 0.11, 0.18, 0.9))
	if s == 1:
		draw_rect(Rect2(x + 1, y + 1, TS - 2, TS - 2), Color(0.85, 0.2, 0.2, 0.25 + 0.2 * sin(t * 24.0)))
	var h = 3.0 if s == 0 else (8.0 if s == 1 else 18.0)
	var col = Color("#c9d2ea") if s == 2 else Color("#6b7390")
	for r in range(2):
		for i in range(4):
			var bx = x + 4.0 + i * 8.0
			var by = y + 14.0 + r * 15.0
			draw_colored_polygon(PackedVector2Array([Vector2(bx - 3, by), Vector2(bx + 3, by), Vector2(bx, by - h)]), col)

func draw_enemy(e):
	shadow(e.x, e.y, 34.0 if e.t == "g" else 30.0)
	var m = Color(2.5, 2.5, 2.5) if e.fl > 0.0 else Color.WHITE
	var sz = 1.3 if e.el else 1.0
	if e.el:
		draw_circle(Vector2(e.x, e.y + 8.0), 16.0, Color(1.0, 0.3, 0.2, 0.22))
		if e.fl <= 0.0:
			m = Color(1.5, 0.75, 0.6)
	if e.t == "s":
		spr("slime", (int(t * 6.0 + e.x) % 4) * 64, 0, 64, 64, Vector2(e.x, e.y - 8.0), Vector2(56, 56) * sz, false, m)
	elif e.t == "d":
		var row = 1
		var fr = int(t * 8.0 + e.x) % 4
		if e.fl > 0.0:
			row = 3
			fr = clampi(int((0.18 - e.fl) / 0.18 * 4.0), 0, 3)
		elif e.at > 0.0:
			row = 2
			fr = clampi(int((0.5 - e.at) / 0.5 * 8.0), 0, 7)
		spr("fdemon", fr * 79, row * 69, 79, 69, Vector2(e.x, e.y - 26.0 + sin(t * 3.0 + e.x) * 4.0), Vector2(79, 69) * 0.85 * sz, p.x > e.x, m)
	elif e.t == "n":
		var row2 = 0
		var fr2 = int(t * 8.0 + e.x) % 9
		if e.fl > 0.0:
			row2 = 3
			fr2 = clampi(int((0.18 - e.fl) / 0.18 * 5.0), 0, 4)
		elif e.at > 0.0:
			row2 = 2
			fr2 = clampi(int((0.55 - e.at) / 0.55 * 12.0), 0, 11)
		elif absf(e.vx) + absf(e.vy) > 8.0:
			row2 = 1
			fr2 = int(t * 10.0 + e.x) % 6
		spr("nborne", fr2 * 80, row2 * 80, 80, 80, Vector2(e.x, e.y - 18.0), Vector2(88, 88) * sz, p.x > e.x, m)
	else:
		var a = atan2(p.y - e.y, p.x - e.x)
		var side = absf(cos(a)) > 0.7
		var col = int(t * 6.0) % 4 + (4 if (sin(a) < 0.0 and not side) else 0)
		spr("goblin", col * 64, 64 if side else 0, 64, 64, Vector2(e.x, e.y - 16.0), Vector2(64, 64) * sz, cos(a) < 0.0 and side, m)
	draw_ebar(e, sz)

func draw_stairs():
	var c = Vector2((stairs_tl.x + 1) * TS, (stairs_tl.y + 1) * TS)
	draw_texture_rect_region(T["dungeon"], Rect2(stairs_tl.x * TS, stairs_tl.y * TS, 64, 64), Rect2(64, 96, 64, 64))
	draw_circle(c, 46.0 + sin(t * 3.0) * 3.0, Color(0.4, 0.8, 1.0, 0.14))
	draw_arc(c, 34.0, 0.0, TAU, 28, Color(0.5, 0.9, 1.0, 0.6 + 0.3 * sin(t * 4.0)), 2.0)
	draw_string(F["m5"], Vector2(c.x - 50, c.y - 44), "DOWN", HORIZONTAL_ALIGNMENT_CENTER, 100, 16, Color(0.7, 0.95, 1.0))

func draw_ebar(e, sz):
	if e.hp >= e.hm:
		return
	var bw = 30.0 * sz
	var by = e.y - {"s": 34.0, "g": 52.0, "d": 62.0, "n": 66.0}[e.t] * sz
	var bx = e.x - bw / 2.0
	draw_rect(Rect2(bx - 1, by - 1, bw + 2, 6), Color(0, 0, 0, 0.75))
	draw_rect(Rect2(bx, by, bw * clampf(float(e.hp) / e.hm, 0.0, 1.0), 4), Color(1.0, 0.6, 0.15) if e.el else Color(0.9, 0.2, 0.25))

# Draw one frame of a boss sheet. facing = which way the art faces (-1 left, 1 right); change it if a boss looks backwards.
func bspr(n, row, col, fw, fh, x, y, k, foot, facing, want_right, mod):
	var cy = y + 14.0 - (foot - fh / 2.0) * k
	var flip = want_right != (facing == 1)
	spr(n, col * fw, row * fh, fw, fh, Vector2(x, cy), Vector2(fw * k, fh * k), flip, mod)

func draw_boss():
	var b = boss
	var m = Color(2.5, 2.5, 2.5, b.a) if b.fl > 0.0 else Color(1, 1, 1, b.a)
	if b.kind == 1:
		shadow(b.x, b.y, 150.0)
		var row = 0
		var fr = int(t * 8.0) % 6
		if b.sub == "cleave":
			row = 2
			fr = mini(14, int(b.an / 1.1 * 15.0))
		elif b.fl > 0.0:
			row = 3
			fr = clampi(int((0.18 - b.fl) / 0.18 * 5.0), 0, 4)
		elif b.on and dist(b, p) > 60.0:
			row = 1
			fr = int(t * 10.0) % 12
		bspr("demon", row, fr, 288, 160, b.x, b.y, 1.4, 159.0, -1, b.fp, m)
	elif b.kind == 2:
		shadow(b.x, b.y, 90.0)
		var row2 = 5
		var fr2 = int(t * 8.0) % 8
		var tint = m
		if b.sub == "slash":
			row2 = 1
			fr2 = mini(12, int(b.an / 0.95 * 13.0))
		elif b.sub == "wind":
			row2 = 2
			fr2 = mini(5, int(b.an / 0.7 * 6.0))
			if b.fl <= 0.0:
				tint = Color(1.8, 0.5, 0.5, 1.0) if int(t * 14.0) % 2 == 0 else Color(1.2, 0.4, 0.4, 1.0)
		elif b.sub == "dash":
			row2 = 2
			fr2 = 6 + mini(5, int(b.an / 0.55 * 6.0))
		elif b.sub == "summon":
			row2 = 3
			fr2 = mini(4, int(b.an * 8.0))
		elif b.sub == "idle" and b.on:
			row2 = 5
		else:
			row2 = 0
			fr2 = int(t * 6.0) % 4
		bspr("reaper", row2, fr2, 100, 100, b.x, b.y + sin(t * 3.0) * 4.0, 2.2, 83.0, 1, b.fp, tint)
		if b.sub == "wind":
			draw_line(Vector2(b.x, b.y), Vector2(b.x + b.dx * 260.0, b.y + b.dy * 260.0), Color(1, 0.3, 0.2, 0.6), 4.0)
	elif b.kind == 3:
		shadow(b.x, b.y, 110.0)
		var row3 = 0
		var fr3 = int(t * 10.0) % 16
		var tint3 = m
		if b.sub == "atk":
			row3 = 2
			fr3 = mini(15, int(b.an * 16.0))
		elif b.sub == "wind":
			row3 = 1
			fr3 = int(t * 12.0) % 12
			if b.fl <= 0.0:
				tint3 = Color(1.8, 0.5, 0.5, 1.0) if int(t * 14.0) % 2 == 0 else Color(1.2, 0.4, 0.4, 1.0)
		elif b.sub == "dash":
			row3 = 1
			fr3 = int(t * 24.0) % 12
		elif b.on and b.sub == "idle" and dist(b, p) > 70.0:
			row3 = 1
			fr3 = int(t * 12.0) % 12
		if b.fl <= 0.0 and b.hp <= b.mh * 0.5 and b.sub != "wind":
			tint3 = Color(1.25, 0.8, 0.8, b.a)
		bspr("mino", row3, fr3, 288, 160, b.x, b.y, 1.4, 144.0, -1, b.fp, tint3)
		if b.sub == "wind":
			draw_line(Vector2(b.x, b.y), Vector2(b.x + b.dx * 260.0, b.y + b.dy * 260.0), Color(1, 0.3, 0.2, 0.6), 4.0)
	else:
		shadow(b.x, b.y, 70.0)
		var tint2 = m
		spr("cloak", (int(t * 5) % 9) * 96, 0, 96, 96, Vector2(b.x, b.y - 10.0), Vector2(128, 128), false, tint2)
		spr("hand", (int(t * 8) % 16) * 32, 0, 32, 32, Vector2(b.x - 60.0, b.y + 10.0 + sin(t * 3.0) * 6.0), null, false, tint2)
		spr("hand", (int(t * 8 + 4) % 16) * 32, 0, 32, 32, Vector2(b.x + 60.0, b.y + 10.0 + cos(t * 3.0) * 6.0), null, false, tint2)

func draw_corpse():
	var c = corpse
	shadow(c.x, c.y, 120.0 * clampf(1.0 - c.t / 3.0, 0.2, 1.0))
	if c.kind == 1:
		bspr("demon", 4, mini(21, int(c.t * 12.0)), 288, 160, c.x, c.y, 1.4, 159.0, -1, c.fp, Color.WHITE)
	elif c.kind == 2:
		bspr("reaper", 4, mini(17, int(c.t * 10.0)), 100, 100, c.x, c.y, 2.2, 83.0, 1, c.fp, Color.WHITE)
	else:
		var al = clampf(1.0 - c.t / 1.6, 0.0, 1.0)
		bspr("mino", 0, 0, 288, 160, c.x, c.y + (1.0 - al) * 12.0, 1.4, 144.0, -1, c.fp, Color(1.0 + (1.0 - al), al, al, al))
