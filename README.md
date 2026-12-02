# Cinderbound (Godot 4.7)

Open this folder in Godot (Project Manager -> Import -> project.godot), wait for the first asset import to finish, press F5.

## Controls
WASD / arrows move, SPACE spin-slash, SHIFT (hold) block / tap just before a hit to PARRY (reflects fireballs), C dodge roll (i-frames, costs stamina), ESC pause (Q there = save & quit), R Ember Blast (25 MP), F boomerang (12 MP, buy it), I inventory, 1 heal potion, 2 mana potion, E interact / talk / shop / use item, ENTER menus, Q leave shop.

Level-up: max HP and MP +10% (bars grow longer). Enemies get tougher with your level and every dungeon visit (see "Threat" in the HUD).

## Story flow
Title -> Intro cutscene -> village plaza with market stall (Elder, Shopkeeper), pond (Mira) -> dungeon (slimes, goblins, chest with key)
-> open the iron gate -> Wizard intro cutscene -> boss fight -> slow-mo death -> ending credits.

## Layout
- scripts/game.gd : world, combat, lighting, particles, cutscenes (intro(), boss_intro(), ending())
- scripts/hud.gd  : title, HUD, dialogue, shop, letterbox bars, captions, title cards, credits
- assets/         : img, sfx, music, fonts (used) + extra (unused pack items: bombs, grapple, katana, portraits, icons)

## Add your own cutscene
Write an async function in game.gd:
  st = "cine"; await tween_to("bars", 1.0, 0.8); await pan(Vector2(x, y), 1.4, 2.0)
  await caption("Text...", 3.0); await say("Name", ["line 1", "line 2"]); cam_release(); st = "play"

## New in this version
- Block + parry, dodge roll, stamina bar
- Floor spike traps in the dungeon (dodge through them), breakable barrels
- Elite enemies (orange glow, tougher, better loot), hit-stop, minimap
- Day/night cycle outside (lamps glow brighter at dusk), dimmer lamps
- Autosave + Continue on the title screen (user://emberfall_save.json)

## Enemies per floor
- Floor 1: slimes only. Floor 2: slimes + goblins. Floor 3: goblins + flying demons (ranged fireballs). Floor 4: flying demons + nightborne (fast sword lunges).

## Dungeon depth (new)
- 4 floors, each with its own boss, layout, theme colours and enemy mix:
  1. The Magma Cellars - Demon Slime (walks at you, cleaver slam, splits into slimes)
  2. The Goblin Warrens - Undead Executioner (double scythe slash, telegraphed charge, summons goblins)
  3. The Violet Catacombs - The Minotaur (two-hit axe combo, bull charge, enrages at half HP)
  4. The Ember Throne - Malgrath (fireballs, meteor rain, summons)
- Each floor: find the key chest, open the gate, beat the boss, take the stairs down (E).
- The dungeon entrance takes you to the deepest floor you have unlocked.
- Equipment is layered: body or ninja suit + sword or katana (shop). The ninja suit no longer hides your sword.

## Every floor is its own map (new)
- Maps live in `FMAPS` in `scripts/game.gd` as ASCII (# wall, . floor, L lava, s spikes, F fire jet, p pillar, S statue/boulder/coffin, o pit, k campfire, u brazier, c candle, r carpet, G gate, C chest, B boss, E start, X exit, > stairs). Edit them to redesign a floor.
- Floor 1 Magma Cellars: lava rivers with three bridges, crumbling statues, wide arena with lava corners.
- Floor 2 Goblin Warrens: irregular cave tunnels, side chambers with goblin campfires, totems, boulders, wooden door.
- Floor 3 Violet Catacombs: rows of sarcophagi, bone pillars, candles, skull niches, pentagram arena.
- Floor 4 Ember Throne: lava moats, fire jets, red carpet, flaming pillars, throne dais arena. Falling ash.

## HUD / quality of life (new)
- HP / MP bars keep a fixed length; level-ups raise the numbers (+10%), not the bar. Damage shows a white "ghost" trail on the HP bar; a red edge glow warns when HP is low.
- J cycles the quest list (compact -> full -> hidden), M hides the minimap, H hides the control hints. Your choices are saved.
- Enemies show a small health bar once hurt. Floating +XP / +HP / +MP / item pop-ups, level-up burst.

## Menus (new)
- Title screen redesigned for Emberfall Vale (hero, slime, goblin and the dungeon entrance at dusk) with New Adventure / Continue / Settings / Credits / Quit.
- Settings (also from the pause menu): master / music / SFX volume (A/D), screen shake, floating text, fullscreen. Saved to user://emberfall_settings.cfg.
- Credits: Jeremias A. Mier Jr., Crishel Peralta, Adrian Amoranto.
- Pause menu: Resume / Settings / Controls / Save & Quit.
