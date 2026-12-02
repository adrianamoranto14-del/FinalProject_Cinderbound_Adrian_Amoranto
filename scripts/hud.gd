extends Control
# Screen-space UI: title, HUD, dialogue, shop, cutscene letterbox/captions/cards, credits.

var g
var sb
var sb2
var sbb
var sbs
var hp_g = 100.0
const HP_BAR_W = 150.0
const MP_BAR_W = 120.0

func _ready():
	mouse_filter = Control.MOUSE_FILTER_IGNORE
	sb = StyleBoxFlat.new()
	sb.bg_color = Color(0.04, 0.07, 0.19, 0.93)
	sb.set_border_width_all(3)
	sb.border_color = Color(1.0, 0.83, 0.3)
	sb.set_corner_radius_all(10)
	sb.shadow_size = 8
	sb.shadow_color = Color(0, 0, 0, 0.5)
	sbb = StyleBoxFlat.new()
	sbb.bg_color = Color(0.06, 0.08, 0.2, 0.82)
	sbb.set_border_width_all(2)
	sbb.border_color = Color(0.45, 0.55, 0.85, 0.7)
	sbb.set_corner_radius_all(6)
	sbs = StyleBoxFlat.new()
	sbs.bg_color = Color(0.28, 0.12, 0.08, 0.92)
	sbs.set_border_width_all(3)
	sbs.border_color = Color(1.0, 0.83, 0.3)
	sbs.set_corner_radius_all(6)
	sbs.shadow_size = 8
	sbs.shadow_color = Color(1.0, 0.5, 0.1, 0.35)
	sb2 = StyleBoxFlat.new()
	sb2.bg_color = Color(0.04, 0.07, 0.19, 0.55)
	sb2.set_border_width_all(2)
	sb2.border_color = Color(1.0, 0.83, 0.3, 0.55)
	sb2.set_corner_radius_all(8)

func tx(s, pos, size = 32, col = Color.WHITE, al = "l", font = "m5"):
	var f = g.F[font]
	var w = f.get_string_size(s, HORIZONTAL_ALIGNMENT_LEFT, -1, size).x
	var x = pos.x
	if al == "c":
		x -= w / 2.0
	elif al == "r":
		x -= w
	draw_string(f, Vector2(x + 2, pos.y + 2), s, HORIZONTAL_ALIGNMENT_LEFT, -1, size, Color(0, 0, 0, 0.65 * col.a))
	draw_string(f, Vector2(x, pos.y), s, HORIZONTAL_ALIGNMENT_LEFT, -1, size, col)

func wrap_text(s, maxw, size):
	var lines = []
	var cur = ""
	for w in s.split(" "):
		var test = w if cur == "" else cur + " " + w
		if g.F["m5"].get_string_size(test, HORIZONTAL_ALIGNMENT_LEFT, -1, size).x > maxw and cur != "":
			lines.append(cur)
			cur = w
		else:
			cur = test
	lines.append(cur)
	return lines

func panel2(r):
	draw_style_box(sb2, r)

func edge_glow(col):
	var c0 = Color(col.r, col.g, col.b, 0.0)
	draw_polygon(PackedVector2Array([Vector2(0, 0), Vector2(800, 0), Vector2(800, 70), Vector2(0, 70)]), PackedColorArray([col, col, c0, c0]))
	draw_polygon(PackedVector2Array([Vector2(0, 410), Vector2(800, 410), Vector2(800, 480), Vector2(0, 480)]), PackedColorArray([c0, c0, col, col]))
	draw_polygon(PackedVector2Array([Vector2(0, 0), Vector2(70, 0), Vector2(70, 480), Vector2(0, 480)]), PackedColorArray([col, c0, c0, col]))
	draw_polygon(PackedVector2Array([Vector2(730, 0), Vector2(800, 0), Vector2(800, 480), Vector2(730, 480)]), PackedColorArray([c0, col, col, c0]))

func panel(r):
	draw_style_box(sb, r)

func _draw():
	var st = g.st
	if st == "title":
		title()
	elif st == "credits" or (st == "settings" and g.set_from == "title"):
		title_bg()
		draw_rect(Rect2(0, 0, 800, 480), Color(0, 0, 0, 0.55))
		if st == "credits":
			credits_menu()
		else:
			settings_panel()
	else:
		var cinema = st == "cine" or (st == "dlg" and g.dlg.back == "cine")
		if st == "win":
			credits()
		elif not cinema:
			hud()
		if st == "dlg":
			dialog()
		if st == "shop":
			shop()
		if st == "floors":
			floors_panel()
		if st == "inv":
			inventory()
		if st == "pause":
			pause()
		if st == "controls":
			controls_panel()
		if st == "settings":
			draw_rect(Rect2(0, 0, 800, 480), Color(0, 0, 0, 0.6))
			settings_panel()
		if st == "dead":
			draw_rect(Rect2(0, 0, 800, 480), Color(0.2, 0.0, 0.0, 0.65))
			tx("YOU FELL", Vector2(400, 240), 96, Color(1, 0.35, 0.35), "c", "ab")
			tx("Press ENTER to rise again", Vector2(400, 296), 32, Color.WHITE, "c")
	overlays()

func ell(c, rx, ry):
	var pts = PackedVector2Array()
	for i in range(24):
		var an = TAU * i / 24.0
		pts.append(c + Vector2(cos(an) * rx, sin(an) * ry))
	return pts

func pine(x, by, hh):
	var c = Color(0.03, 0.05, 0.07)
	draw_rect(Rect2(x - 3, by - 10, 6, 12), c)
	for i in range(3):
		var w = hh * 0.34 - i * 6.0
		var yb = by - 8 - i * hh * 0.22
		draw_colored_polygon(PackedVector2Array([Vector2(x - w, yb), Vector2(x + w, yb), Vector2(x, yb - hh * 0.4)]), c)

func title_text(s, pos, size):
	var f = g.F["ab"]
	var w = f.get_string_size(s, HORIZONTAL_ALIGNMENT_LEFT, -1, size).x
	var x = pos.x - w / 2.0
	for o in [Vector2(-3, 0), Vector2(3, 0), Vector2(0, -3), Vector2(0, 3), Vector2(-2, -2), Vector2(2, 2), Vector2(-2, 2), Vector2(2, -2)]:
		draw_string(f, Vector2(x, pos.y) + o, s, HORIZONTAL_ALIGNMENT_LEFT, -1, size, Color(0.38, 0.09, 0.05))
	draw_string(f, Vector2(x + 4, pos.y + 7), s, HORIZONTAL_ALIGNMENT_LEFT, -1, size, Color(0, 0, 0, 0.5))
	draw_string(f, Vector2(x, pos.y), s, HORIZONTAL_ALIGNMENT_LEFT, -1, size, Color(1.0, 0.82, 0.3))
	draw_string(f, Vector2(x, pos.y - 2), s, HORIZONTAL_ALIGNMENT_LEFT, -1, size, Color(1.0, 0.95, 0.7, 0.3))

func button(r, s, on, dim = false):
	draw_style_box(sbs if on else sbb, r)
	var col = Color(1.0, 0.9, 0.5) if on else Color(0.75, 0.82, 0.95)
	if dim:
		col = Color(0.4, 0.45, 0.55)
	tx(s, Vector2(r.position.x + r.size.x / 2.0, r.position.y + r.size.y - 8), 32, col, "c")
	if on:
		var fr = (int(g.t * 14.0) % 8) * 32
		draw_texture_rect_region(g.T["boomerang"], Rect2(r.position.x - 36, r.position.y + 2, 32, 32), Rect2(fr, 0, 32, 32))
		draw_texture_rect_region(g.T["boomerang"], Rect2(r.position.x + r.size.x + 4, r.position.y + 2, 32, 32), Rect2(fr, 0, 32, 32))

func title_bg():
	var t = g.t
	var top = Color(0.03, 0.04, 0.14)
	var mid = Color(0.17, 0.11, 0.30)
	var low = Color(0.78, 0.34, 0.20)
	draw_polygon(PackedVector2Array([Vector2(0, 0), Vector2(800, 0), Vector2(800, 260), Vector2(0, 260)]), PackedColorArray([top, top, mid, mid]))
	draw_polygon(PackedVector2Array([Vector2(0, 260), Vector2(800, 260), Vector2(800, 420), Vector2(0, 420)]), PackedColorArray([mid, mid, low, low]))
	for i in range(80):
		draw_rect(Rect2((i * 137) % 800, (i * 71) % 250, 2, 2), Color(1, 1, 1, 0.4 + 0.4 * sin(t * 2.0 + i)))
	draw_circle(Vector2(715, 62), 30.0, Color(1, 0.95, 0.8, 0.9))
	draw_circle(Vector2(704, 55), 27.0, Color(0.06, 0.06, 0.18))
	var m1 = PackedVector2Array([Vector2(0, 430)])
	for i in range(17):
		m1.append(Vector2(i * 50.0, 300.0 - sin(i * 0.9) * 34.0 - cos(i * 0.37 + 1.0) * 26.0))
	m1.append(Vector2(800, 430))
	draw_colored_polygon(m1, Color(0.14, 0.10, 0.26))
	var m2 = PackedVector2Array([Vector2(0, 430)])
	for i in range(17):
		m2.append(Vector2(i * 50.0, 350.0 - sin(i * 1.3 + 2.0) * 22.0 - cos(i * 0.6) * 14.0))
	m2.append(Vector2(800, 430))
	draw_colored_polygon(m2, Color(0.09, 0.07, 0.17))
	var gp = PackedVector2Array([Vector2(0, 480)])
	for i in range(17):
		gp.append(Vector2(i * 50.0, 412.0 + sin(i * 1.3) * 7.0))
	gp.append(Vector2(800, 480))
	draw_colored_polygon(gp, Color(0.04, 0.06, 0.07))
	for x in [14, 48, 175, 210, 560, 750, 784]:
		pine(x, 420.0 + (x % 7), 90.0 + (x % 5) * 8.0)
	for i in range(46):
		var sp = 14.0 + (i % 7) * 5.0
		var ex = fmod(i * 97.0 + sin(t * 0.7 + i) * 18.0, 800.0)
		var ey = 480.0 - fmod(t * sp + i * 53.0, 520.0)
		var al = clampf(1.0 - (480.0 - ey) / 480.0, 0.0, 1.0) * 0.8
		var sz = 2 + (i % 3)
		draw_rect(Rect2(ex, ey, sz, sz), Color(1.0, 0.5 + (i % 4) * 0.1, 0.2, al))
	var blade = "katana" if g.p.katana else "sword"
	var f = int(t * 3.0) % 3
	var hr = Rect2(115.0 - 96.0, 256.0 + sin(t * 2.0) * 1.5, 192.0, 192.0)
	draw_colored_polygon(ell(Vector2(115, 414), 46.0, 10.0), Color(0, 0, 0, 0.4))
	draw_texture_rect_region(g.T[blade], hr, Rect2(f * 64, 512, 64, 64))
	draw_texture_rect_region(g.T["ninja" if g.p.ninja else "body"], hr, Rect2(f * 64, 0, 64, 64))
	draw_texture_rect_region(g.T[blade], hr, Rect2(f * 64, 0, 64, 64))

func title():
	title_bg()
	var t = g.t
	draw_circle(Vector2(400, 96), 190.0, Color(0.95, 0.4, 0.2, 0.07 + 0.02 * sin(t * 2.0)))
	title_text("CINDERBOUND", Vector2(400, 102 + sin(t * 2.0) * 3.0), 76)
	var bw = 292.0
	var bx = 400.0 - bw / 2.0
	draw_rect(Rect2(bx - 4, 111, bw + 8, 36), Color(0.0, 0.0, 0.0, 0.35))
	draw_rect(Rect2(bx, 113, bw, 30), Color(0.42, 0.08, 0.10, 0.95))
	draw_rect(Rect2(bx, 113, bw, 3), Color(0.95, 0.65, 0.25))
	draw_rect(Rect2(bx, 140, bw, 3), Color(0.95, 0.65, 0.25))
	draw_colored_polygon(PackedVector2Array([Vector2(bx, 113), Vector2(bx - 14, 128), Vector2(bx, 143)]), Color(0.3, 0.05, 0.07))
	draw_colored_polygon(PackedVector2Array([Vector2(bx + bw, 113), Vector2(bx + bw + 14, 128), Vector2(bx + bw, 143)]), Color(0.3, 0.05, 0.07))
	tx("A PIXEL ACTION RPG", Vector2(400, 137), 32, Color(1.0, 0.92, 0.7), "c")
	for i in range(4):
		var gx = bx - 36.0 - i * 0.0
		var gy = 128.0
		var col = [Color(1.0, 0.6, 0.2), Color(0.5, 0.9, 0.4), Color(0.7, 0.5, 1.0), Color(1.0, 0.3, 0.25)][i]
		var cx = 400.0 - 36.0 + i * 24.0 - 12.0
		draw_colored_polygon(PackedVector2Array([Vector2(cx, 150), Vector2(cx + 6, 156), Vector2(cx, 162), Vector2(cx - 6, 156)]), Color(col.r, col.g, col.b, 0.8 + 0.2 * sin(t * 3.0 + i)))
	var items = ["New Adventure", "Continue", "Settings", "Credits", "Quit"]
	for i in range(5):
		button(Rect2(275, 178 + i * 44, 250, 36), items[i], g.sel == i, i == 1 and not g.has_save)
	tx(g.BUILD, Vector2(792, 18), 16, Color(1, 1, 1, 0.35), "r")
	tx("W / S  choose        ENTER  confirm", Vector2(400, 438), 16, Color(0.8, 0.86, 1.0, 0.85), "c")
	tx("Made by Jeremias A. Mier Jr.  -  Crishel Peralta  -  Adrian Amoranto", Vector2(400, 464), 16, Color(1.0, 0.83, 0.3, 0.9), "c")

func settings_panel():
	panel(Rect2(110, 36, 580, 410))
	tx("SETTINGS", Vector2(400, 90), 48, Color(1, 0.83, 0.3), "c", "ab")
	var rows = ["Master Volume", "Music Volume", "Sound Effects", "Screen Shake", "Floating Text", "Fullscreen", "Back"]
	var vols = [g.vol_master, g.vol_music, g.vol_sfx]
	for i in range(7):
		var y = 148 + i * 40
		var on = g.set_sel == i
		if on:
			draw_rect(Rect2(124, y - 28, 552, 36), Color(1, 0.83, 0.3, 0.14))
		var col = Color(1, 0.9, 0.5) if on else Color(0.85, 0.9, 1.0)
		if i == 6:
			tx("BACK", Vector2(400, y), 32, col, "c")
			continue
		tx(rows[i], Vector2(140, y), 32, col)
		if i < 3:
			bar(Vector2(380, y - 22), 150.0, vols[i], 163, 163)
			tx("%d%%" % int(round(vols[i] * 100.0)), Vector2(672, y), 32, col, "r")
			if on:
				tx("<", Vector2(358, y), 32, Color(1, 0.83, 0.3))
				tx(">", Vector2(548, y), 32, Color(1, 0.83, 0.3))
		else:
			var v = g.opt_shake if i == 3 else (g.opt_text if i == 4 else g.is_fullscreen())
			tx("ON" if v else "OFF", Vector2(380, y), 32, Color(0.5, 1, 0.6) if v else Color(1, 0.5, 0.5))
	tx("W/S select    A/D change    ENTER toggle    ESC back", Vector2(400, 434), 16, Color(0.62, 0.7, 0.85), "c")

func credits_menu():
	panel(Rect2(120, 36, 560, 410))
	tx("CREDITS", Vector2(400, 92), 56, Color(1, 0.83, 0.3), "c", "ab")
	tx("Cinderbound", Vector2(400, 116), 16, Color(1.0, 0.83, 0.3, 0.9), "c")
	tx("CREATED BY", Vector2(400, 142), 16, Color(0.7, 0.8, 1.0), "c")
	var names = ["Jeremias A. Mier Jr.", "Crishel Peralta", "Adrian Amoranto"]
	for i in range(3):
		tx(names[i], Vector2(400, 180 + i * 40), 32, Color.WHITE, "c")
	draw_line(Vector2(220, 292), Vector2(580, 292), Color(1, 0.83, 0.3, 0.5), 2.0)
	tx("ART, MUSIC AND SOUND", Vector2(400, 318), 16, Color(0.7, 0.8, 1.0), "c")
	tx("Action RPG asset pack", Vector2(400, 348), 32, Color.WHITE, "c")
	tx("Built with Godot Engine", Vector2(400, 378), 16, Color(0.7, 0.8, 1.0), "c")
	tx("Thank you for playing!", Vector2(400, 412), 32, Color(1, 0.83, 0.3), "c")
	tx("ESC  back", Vector2(400, 436), 16, Color(0.62, 0.7, 0.85), "c")

func controls_panel():
	draw_rect(Rect2(0, 0, 800, 480), Color(0, 0, 0, 0.7))
	panel(Rect2(150, 30, 500, 440))
	tx("CONTROLS", Vector2(400, 84), 48, Color(1, 0.83, 0.3), "c", "ab")
	var lines = [["WASD / Arrows", "Move"], ["SPACE", "Spin slash"], ["SHIFT (hold)", "Block - tap right before a hit to PARRY"], ["C", "Dodge roll (invincible, costs stamina)"], ["R", "Ember Blast (25 MP)"], ["F", "Boomerang (12 MP)"], ["E", "Talk / open / use"], ["I", "Inventory"], ["1 / 2", "Heal / Mana potion"], ["J", "Quest list: compact / full / hidden"], ["M", "Show / hide minimap"], ["H", "Show / hide control hints"], ["ESC", "Pause menu"], ["F11", "Fullscreen"]]
	for i in range(lines.size()):
		tx(lines[i][0], Vector2(180, 124 + i * 24), 16, Color(1, 0.83, 0.3))
		tx(lines[i][1], Vector2(320, 124 + i * 24), 16, Color(0.9, 0.93, 1))
	tx("ESC  back", Vector2(400, 458), 16, Color(0.62, 0.7, 0.85), "c")

func fmt(n):
	if n >= 10000:
		return "%.1fk" % (n / 1000.0)
	return str(int(n))

func hud():
	var p = g.p
	if p.hp < p.mhp * 0.3 and p.hp > 0:
		edge_glow(Color(0.9, 0.05, 0.1, 0.18 + 0.12 * sin(g.t * 6.0)))
	if p.hp >= hp_g:
		hp_g = float(p.hp)
	else:
		hp_g = move_toward(hp_g, float(p.hp), maxf(0.4, p.mhp * 0.004))
	panel2(Rect2(8, 8, 262, 72))
	bar(Vector2(14, 14), HP_BAR_W, clampf(float(p.hp) / p.mhp, 0.0, 1.0), 131, 131, clampf(hp_g / p.mhp, 0.0, 1.0))
	bar(Vector2(14, 42), MP_BAR_W, clampf(p.mp / p.mmp, 0.0, 1.0), 147, 147)
	tx("HP %s/%s" % [fmt(p.hp), fmt(p.mhp)], Vector2(264, 31), 16, Color(1, 0.62, 0.62), "r")
	tx("MP %s/%s" % [fmt(p.mp), fmt(p.mmp)], Vector2(264, 59), 16, Color(0.62, 0.85, 1), "r")
	var th = g.threat()
	tx("Threat x%.1f" % th, Vector2(400, 22), 16, Color(1, 0.8 - minf(0.5, (th - 1.0) * 0.2), 0.5 - minf(0.4, (th - 1.0) * 0.2)), "c")
	tx(g.floor_label(), Vector2(400, 38), 16, Color(0.8, 0.85, 1, 0.9), "c")
	if g.help_mode == 0:
		tx("[SPACE] Attack  [SHIFT] Block/Parry  [C] Dodge  [R] Blast 25MP  [F] Boomerang 12MP", Vector2(10, 458), 16, Color(0.8, 0.85, 1, 0.8))
		tx("[I] Inventory  [1] Heal x%d  [2] Mana x%d  [J] Quests  [M] Map  [H] Hide hints  [ESC] Pause" % [p.items.heal, p.items.mana], Vector2(10, 474), 16, Color(0.8, 0.85, 1, 0.8))
	else:
		tx("[H] hints", Vector2(10, 474), 16, Color(1, 1, 1, 0.3))
	if g.map_mode == 0:
		minimap()
	tx("$ %d" % p.coin, Vector2(784, 36), 32, Color(1, 0.83, 0.3), "r")
	if p.key:
		tx("KEY", Vector2(784, 62), 32, Color.WHITE, "r")
	var qm = g.quest_mode
	if qm == 0:
		panel2(Rect2(584, 72, 208, g.Q.size() * 24 + 16))
		for i in range(g.Q.size()):
			var q = g.Q[i]
			draw_texture_rect_region(g.T["checkbox"], Rect2(592, 82 + i * 24, 16, 16), Rect2(16 if q[1] else 0, 0, 16, 16))
			tx(q[0], Vector2(614, 96 + i * 24), 16, Color(0.49, 1.0, 0.61) if q[1] else Color(0.9, 0.93, 1.0))
	elif qm == 1:
		var cur = -1
		for i in range(g.Q.size()):
			if not g.Q[i][1]:
				cur = i
				break
		if cur >= 0:
			panel2(Rect2(596, 68, 196, 28))
			draw_texture_rect_region(g.T["checkbox"], Rect2(602, 74, 16, 16), Rect2(0, 0, 16, 16))
			tx(g.Q[cur][0], Vector2(624, 88), 16, Color(0.9, 0.93, 1.0))
	else:
		tx("[J] quests", Vector2(792, 84), 16, Color(1, 1, 1, 0.3), "r")
	if g.boss != null and g.boss.on:
		draw_rect(Rect2(198, 440, 404, 22), Color(0, 0, 0, 0.7))
		draw_rect(Rect2(202, 444, 396.0 * g.boss.hp / g.boss.mh, 14), Color(0.7, 0.07, 0.18))
		tx(g.boss.name, Vector2(400, 436), 32, Color.WHITE, "c")
	if g.hint != "" and g.st == "play":
		tx(g.hint, Vector2(400, 390), 32, Color.WHITE, "c")
	if g.toast_t > 0.0:
		panel(Rect2(210, 96, 380, 42))
		tx(g.toast_s, Vector2(400, 126), 32, Color(1, 0.83, 0.3), "c")

func dialog():
	var d = g.dlg
	var by = 330.0 - g.bars * 50.0
	panel(Rect2(40, by, 720, 130))
	tx(d.n, Vector2(62, by + 34), 32, Color(1, 0.83, 0.3), "l", "ab")
	var left = int(d.c)
	var y = by + 66
	for ln in wrap_text(d.l[d.i], 660, 32):
		if left <= 0:
			break
		tx(ln.substr(0, left), Vector2(62, y), 32)
		left -= ln.length() + 1
		y += 28
	tx("[E]", Vector2(740, by + 120), 16, Color(0.62, 0.7, 0.85), "r")

func slice3(sx, sy, sw, sh, dx, dy, dw, cap):
	var s = 2.0
	var cp = cap * s
	var img = g.T["bars"]
	if dw <= cp * 2.0:
		draw_texture_rect_region(img, Rect2(dx, dy, dw, sh * s), Rect2(sx, sy, dw / s, sh))
		return
	draw_texture_rect_region(img, Rect2(dx, dy, cp, sh * s), Rect2(sx, sy, cap, sh))
	draw_texture_rect_region(img, Rect2(dx + cp, dy, dw - cp * 2.0, sh * s), Rect2(sx + cap, sy, sw - cap * 2.0, sh))
	draw_texture_rect_region(img, Rect2(dx + dw - cp, dy, cp, sh * s), Rect2(sx + sw - cap, sy, cap, sh))

func bar(pos, inner, ratio, frame_y, row_y, ghost = -1.0):
	slice3(6, frame_y, 38, 11, pos.x, pos.y, inner + 12.0, 8)
	slice3(297, row_y, 32, 11, pos.x + 6.0, pos.y, inner, 3)
	if ghost > ratio:
		draw_rect(Rect2(pos.x + 6.0, pos.y + 7.0, inner * clampf(ghost, 0.0, 1.0), 8.0), Color(1.0, 0.92, 0.85, 0.85))
	var fl = inner * clampf(ratio, 0.0, 1.0)
	if fl > 0.5:
		slice3(57, row_y, 32, 11, pos.x + 6.0, pos.y, fl, 3)

func inventory():
	var p = g.p
	draw_rect(Rect2(0, 0, 800, 480), Color(0, 0, 0, 0.6))
	panel(Rect2(60, 40, 680, 410))
	tx("INVENTORY", Vector2(400, 90), 48, Color(1, 0.83, 0.3), "c", "ab")
	var keys = ["heal", "mana", "apple", "gel", "ore", "stick", "key"]
	var icon = {"heal": 1, "mana": 8, "apple": 6, "gel": 0, "ore": 2, "stick": 4, "key": 7}
	var desc = {"heal": "Heal Potion - restores 40% HP   [1]", "mana": "Mana Potion - restores 50% MP   [2]", "apple": "Apple - restores 15% HP", "gel": "Slime Gel - sell it to the shopkeeper", "ore": "Goblin Ore - sell it to the shopkeeper", "stick": "Stick - sell it to the shopkeeper", "key": "Dungeon Key - opens the Wizard's gate"}
	var info = "Empty slot"
	for i in range(12):
		var x = 90 + (i % 4) * 76
		var y = 110 + int(i / 4) * 76
		draw_texture_rect_region(g.T["items"], Rect2(x, y, 64, 64), Rect2(96, 0, 32, 32))
		if i < keys.size():
			var k = keys[i]
			var n = (1 if p.key else 0) if k == "key" else p.items[k]
			if n > 0:
				draw_texture_rect_region(g.T["items"], Rect2(x + 10, y + 10, 44, 44), Rect2(icon[k] * 32, 0, 32, 32))
				if k != "key":
					tx("x%d" % n, Vector2(x + 58, y + 60), 16, Color.WHITE, "r")
				if g.inv_sel == i:
					info = desc[k]
		if g.inv_sel == i:
			draw_rect(Rect2(x - 3, y - 3, 70, 70), Color(1, 0.83, 0.3), false, 3.0)
	tx(info, Vector2(90, 372), 16, Color(0.9, 0.93, 1))
	tx("EQUIPMENT", Vector2(580, 130), 32, Color.WHITE, "c")
	tx("Level %d    XP %d/%d" % [p.lv, p.xp, p.lv * 5], Vector2(440, 160), 16, Color(1, 0.83, 0.3))
	tx("HP %d/%d    MP %d/%d" % [p.hp, p.mhp, int(p.mp), p.mmp], Vector2(440, 182), 16, Color(0.9, 0.93, 1))
	tx(("Katana" if p.katana else "Sword") + (" +%d   (damage %d)" % [p.sw, g.dmg()]), Vector2(440, 204), 16, Color(0.9, 0.93, 1))
	tx("Threat x%.1f   Coins $%d" % [g.threat(), p.coin], Vector2(440, 226), 16, Color(0.9, 0.93, 1))
	draw_texture_rect_region(g.T["boomerang"], Rect2(440, 244, 40, 40), Rect2(0, 0, 32, 32), Color(1, 1, 1, 1.0 if p.boom else 0.25))
	tx("Boomerang (F)" if p.boom else "Boomerang - buy in shop", Vector2(490, 270), 16, Color(0.9, 0.93, 1))
	draw_texture_rect_region(g.T["ninja"], Rect2(436, 288, 48, 48), Rect2(0, 0, 64, 64), Color(1, 1, 1, 1.0 if p.ninja else 0.25))
	tx("Ninja Suit (+20% speed)" if p.ninja else "Ninja Suit - buy in shop", Vector2(490, 318), 16, Color(0.9, 0.93, 1))
	tx("WASD select    E use    I close", Vector2(400, 432), 16, Color(0.62, 0.7, 0.85), "c")

func floors_panel():
	draw_rect(Rect2(0, 0, 800, 480), Color(0, 0, 0, 0.72))
	panel(Rect2(200, 70, 400, 340))
	tx("CHOOSE FLOOR", Vector2(400, 120), 48, Color(1, 0.83, 0.3), "c", "ab")
	var nf = g.unlocked_floor()
	for i in range(nf):
		var f = i + 1
		var tag = "  (cleared)" if g.fl[f].dead else "  (boss)"
		tx(("> " if g.floor_sel == i else "  ") + "Floor %d - %s" % [f, g.FLOORS[f].name] + tag, Vector2(224, 170 + i * 40), 24, Color(1, 0.83, 0.3) if g.floor_sel == i else Color(0.81, 0.85, 1.0))
	tx("W/S choose   E enter   Q back", Vector2(400, 388), 16, Color(0.62, 0.7, 0.85), "c")

func shop():
	draw_rect(Rect2(0, 0, 800, 480), Color(0, 0, 0, 0.72))
	draw_texture_rect_region(g.T["shop"], Rect2(144, 0, 512, 480), Rect2(0, 0, 512, 480), Color(1, 1, 1, 0.55))
	panel(Rect2(150, 36, 500, 414))
	tx("SHOP" if g.sc == "over" else "DEEP MERCHANT", Vector2(400, 92), 64 if g.sc == "over" else 48, Color(1, 0.83, 0.3), "c", "ab")
	var items = g.shop_items()
	for i in range(items.size()):
		var price = str(items[i][1]) + "$"
		if (i == 3 and g.p.boom) or (i == 4 and g.p.ninja) or (i == 5 and g.p.katana):
			price = "OWNED"
		if i == 6:
			price = "+" + str(items[i][1]) + "$"
		tx(("> " if g.shop_sel == i else "  ") + items[i][0] + "  -  " + price, Vector2(190, 140 + i * 38), 32, Color(1, 0.83, 0.3) if g.shop_sel == i else Color(0.81, 0.85, 1.0))
	tx("You have $%d" % g.p.coin, Vector2(190, 392), 32, Color(0.49, 1.0, 0.61))
	tx("W/S choose   E buy/sell   Q leave", Vector2(400, 432), 16, Color(0.62, 0.7, 0.85), "c")

func minimap():
	var s = 3.0
	var over = g.sc == "over"
	var w = (g.OW if over else g.dw) * s
	var hh = (g.OH if over else g.dh) * s
	var ox = 800.0 - 12.0 - w
	var oy = 446.0 - hh
	draw_rect(Rect2(ox - 4, oy - 4, w + 8, hh + 8), Color(0, 0, 0, 0.45))
	if over:
		for b in range(g.OH):
			for a in range(g.OW):
				var k = Vector2i(a, b)
				var c = Color("#3f8a3f")
				if g.ow_trees.has(k):
					c = Color("#1f5d34")
				elif g.ow_pond.has(k):
					c = Color("#2a78b0")
				elif g.ow_rocks.has(k):
					c = Color("#7b7f8a")
				elif g.ow_path.has(k):
					c = Color("#b89a78")
				draw_rect(Rect2(ox + a * s, oy + b * s, s, s), c)
		draw_rect(Rect2(ox + 30 * s, oy + 2 * s, 3 * s, 3 * s), Color("#8a5ad0"))
		draw_rect(Rect2(ox + g.elder.x / 32.0 * s - 1, oy + g.elder.y / 32.0 * s - 1, 3, 3), Color("#ffd34d"))
		draw_rect(Rect2(ox + g.shopk.x / 32.0 * s - 1, oy + g.shopk.y / 32.0 * s - 1, 3, 3), Color("#ff9a3a"))
	else:
		for b in range(g.dh):
			for a in range(g.dw):
				if g.dfloor(a, b):
					draw_rect(Rect2(ox + a * s, oy + b * s, s, s), Color("#4a557f"))
		if not g.door.o and g.gate_tl.x >= 0:
			draw_rect(Rect2(ox + g.gate_tl.x * s, oy + g.gate_tl.y * s, 2 * s, 2 * s), Color("#ffd34d"))
		if g.stairs_open():
			draw_rect(Rect2(ox + g.stairs_tl.x * s, oy + g.stairs_tl.y * s, 2 * s, 2 * s), Color("#6ad8ff"))
		if not g.chest.o:
			draw_rect(Rect2(ox + g.chest.x / 32.0 * s, oy + g.chest.y / 32.0 * s, 4, 4), Color("#ffd34d"))
	for e in g.en:
		draw_rect(Rect2(ox + e.x / 32.0 * s - 1, oy + e.y / 32.0 * s - 1, 3, 3), Color(1, 0.6, 0.1) if e.el else Color(1, 0.3, 0.3))
	if g.boss != null:
		draw_rect(Rect2(ox + g.boss.x / 32.0 * s - 2, oy + g.boss.y / 32.0 * s - 2, 5, 5), Color(0.9, 0.1, 0.45))
	if int(g.t * 3.0) % 2 == 0:
		draw_rect(Rect2(ox + g.p.x / 32.0 * s - 2, oy + g.p.y / 32.0 * s - 2, 4, 4), Color.WHITE)

func pause():
	draw_rect(Rect2(0, 0, 800, 480), Color(0, 0, 0, 0.6))
	panel(Rect2(230, 50, 340, 340))
	tx("PAUSED", Vector2(400, 104), 56, Color(1, 0.83, 0.3), "c", "ab")
	tx("Lv %d  -  %s" % [g.p.lv, g.floor_label()], Vector2(400, 130), 16, Color(0.75, 0.82, 1.0), "c")
	var items = ["Resume", "Settings", "Controls", "Save & Quit"]
	for i in range(4):
		button(Rect2(260, 150 + i * 50, 280, 38), items[i], g.pause_sel == i)
	tx("W/S select    ENTER confirm    ESC resume", Vector2(400, 366), 16, Color(0.62, 0.7, 0.85), "c")
	tx(g.BUILD, Vector2(400, 382), 16, Color(0.5, 0.56, 0.7), "c")

func credits():
	draw_rect(Rect2(0, 0, 800, 480), Color(0.03, 0.04, 0.12))
	var lines = ["VICTORY!", "", "The Wizard Malgrath is no more.", "Emberfall Vale breathes again,", "and the old road is quiet at last.", "", "", "CINDERBOUND", "", "Created by", "Jeremias A. Mier Jr.", "Crishel Peralta", "Adrian Amoranto", "", "Built with Godot Engine", "", "Thank you for playing!", "", "THE END", "", "Press ENTER"]
	var scroll = minf(g.cred_t * 34.0, 40.0 + (lines.size() - 1) * 52.0)
	for i in range(lines.size()):
		var y = 480.0 - scroll + i * 52.0
		var big = i == 0 or lines[i] == "CINDERBOUND" or lines[i] == "THE END"
		tx(lines[i], Vector2(400, y), 64 if big else 32, Color(1, 0.83, 0.3) if big else Color.WHITE, "c", "ab" if big else "m5")

func overlays():
	var b = g.bars * 56.0
	if b > 0.0:
		draw_rect(Rect2(0, 0, 800, b), Color.BLACK)
		draw_rect(Rect2(0, 480 - b, 800, b), Color.BLACK)
	if g.cap_a > 0.0:
		tx(g.cap, Vector2(400, 480 - b + 38), 32, Color(1, 1, 1, g.cap_a), "c")
	if g.card_a > 0.0:
		draw_rect(Rect2(0, 170, 800, 140), Color(0, 0, 0, 0.55 * g.card_a))
		tx(g.card, Vector2(400, 244), 80, Color(1, 0.83, 0.3, g.card_a), "c", "ab")
		tx(g.card2, Vector2(400, 290), 32, Color(0.9, 0.93, 1, g.card_a), "c")
	if g.flash > 0.0:
		draw_rect(Rect2(0, 0, 800, 480), Color(1, 1, 1, g.flash))
	if g.fade > 0.0:
		draw_rect(Rect2(0, 0, 800, 480), Color(0, 0, 0, g.fade))
