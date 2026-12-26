# gdnative_ada

Godot 4 GDExtension bindings for the Ada programming language. Rewrite in progress; see [design.md](design.md).

The old Godot 3 (GDNative/NativeScript) version is preserved at tag [`godot3-final`](../../tree/godot3-final).

## Build and test

Needs GNAT with gprbuild, Python 3 and Godot 4.8 on the `PATH`.

```sh
make test                      # generator tests, library build, engine smoke test, example self-tests
make examples                  # just the example games: build, then a headless self-test each
make update GODOT=4.9-stable   # fetch a new release's API, regenerate, test
make scaffold                  # make a project with tools/new_project.py, build it, run its check
make leaks                     # the smoke test under LeakSanitizer; fails on any leak
```

## Start a project

```sh
tools/new_project.py ../my_game      # an Ada class, a scene using it, and the files Godot needs
cd ../my_game && gprbuild && godot --path .
```

The class it writes shows the typed API: each method, property and signal is one instantiation that names it and
registers itself.

```ada
function Describe (Self : in out Mover) return String is ("at" & Self.Get_Position.X'Image);
package Describe_Method is new Mover_Class.Function_0 (String, Describe, "describe") with Unreferenced;

package Turned is new Mover_Class.Signal_1 (Long_Long_Integer, "turned", "laps");
...  Turned.Emit (Self, Self.Laps);
```

`examples/minimal` is the smallest extension. `tests/smoke` shows an Ada class (`AdaMover`) used as a scene root, and
an Ada class with methods, properties and a signal (`AdaScripted`) extended and driven by a GDScript (`scripted.gd`).

Four example games, each an Ada class doing the heavy work behind a GDScript UI (run with `godot --path examples/<name>`):

- `examples/falling_sand`: a 640×360 cellular world (sand, water, oil, wood, wall, fire, smoke), stepped in Ada and drawn
  through a `PackedByteArray` the Ada fills in place (`Data`). `reference.gd` has the same rules in GDScript: the
  "Compare" button times both, and the self-test checks the two give the same grid step for step.
- `examples/swarm_defense`: hold the beacon against waves of up to 4000 flocking drones. Ada runs the flocking, a
  spatial hash, bullets and blasts, and fills two `MultiMesh` buffers; GDScript flies the ship and hears the
  `wave_started` and `game_over` signals. `reference.gd` is the same swarm in GDScript, and Tab restarts the game on
  the other one. The self-test plays three waves on autopilot, checks the GDScript port against the Ada, then lets
  the beacon fall.
- `examples/delve`: a roguelike, the gameplay of the author's Go game Delve ported to Ada: generated levels (rooms,
  caves, lakes; the best of several candidates, generated on an Ada task pool), symmetric shadowcasting, coloured
  light, Dijkstra maps for monsters and auto-explore, 16 monsters and 26 items. Reach depth 10 for the Sunstone
  Amulet and climb back out. The Ada `Control` draws the map glyph by glyph; GDScript draws the sidebar and menus and
  maps keys to methods (`move`, `explore`, `use_item`…). The self-test lets the autopilot win three games and checks
  a seed replays identically. No art: it uses Godot's default font.
- `examples/colony`: an original colony builder. Workers walk Dijkstra flow fields to haul logs, ore, planks and iron
  between lumber camps, mines, a sawmill, smelter and workshop, and sell tools at a market whose prices fall as it
  fills; belts carry goods on their own. Money is an Ada decimal fixed-point type (`delta 0.01`); the stores' rules
  are contracts (`Type_Invariant`, `Pre`, `Post`). Ada sets the cells of two `TileMapLayer`s whose atlas GDScript
  paints pixel by pixel; the `state` property saves and loads the colony as checked text. The self-test builds a
  chain, runs ten minutes of game time, checks every good is accounted for and the books balance, then saves, loads
  and runs both copies tick for tick. `-- --demo` starts with that chain built.

## Performance: Ada against the same code in GDScript

Each example has a GDScript copy of its Ada simulation (`reference.gd`), with the same rules and the same random
numbers, checked against the Ada by the self-tests. `--benchmark` times both:

```sh
godot --headless --path examples/falling_sand -- --benchmark
godot --headless --path examples/swarm_defense -- --benchmark
```

Measured on an AMD Ryzen 7 7840U with Godot 4.8. Both games advance on the 60 Hz physics tick, so a tick has
16.7 ms.

Falling sand, one step of the starting scene (the game takes two steps a tick):

| World     | Ada     | GDScript | GDScript / Ada |
|-----------|---------|----------|----------------|
| 320×180   | 0.10 ms | 4.4 ms   | 45×            |
| 640×360   | 0.33 ms | 11 ms    | 33×            |
| 1280×720  | 1.3 ms  | 36 ms    | 28×            |

Swarm defense, one tick including filling the MultiMesh buffers:

| Drones | Ada     | GDScript | GDScript / Ada |
|--------|---------|----------|----------------|
| 500    | 0.12 ms | 1.8 ms   | 15×            |
| 1000   | 0.28 ms | 4.5 ms   | 16×            |
| 2000   | 0.46 ms | 9.7 ms   | 21×            |
| 4000   | 0.86 ms | 18.3 ms  | 21×            |

What these numbers are and are not:

- The GDScript is written for speed: typed variables, packed arrays, `if` chains rather than `match`, no per-item
  allocation in hot loops to make the testing as fair as possible.
- A bare GDScript loop costs about 12 ns an iteration here, and about 50 ns once it reads two arrays and branches, as
  each cell of the sand does; the Ada step spends about 1.4 ns a cell.
- The frame rate can fall much further than these ratios suggest. When a tick takes longer than 16.7 ms, Godot runs
  up to 8 ticks per frame to catch up, and each frame gets slower still. The swarm at 4000 drones runs at about
  1400 fps in Ada and 7 fps in GDScript (uncapped, measured), though GDScript is only 21 times slower per tick; at
  2000 drones both keep the 60 Hz tick.
- Measured with the editor binary, which runs GDScript with its debugging support; an exported release build may
  run the GDScript somewhat faster. The Ada is built with `-O2` and its run-time checks on.

## License

The code is MIT (`LICENSE`). The art, font and sounds in `examples/*/assets` are not: they are from Kenney's
[Space Shooter Remastered](https://kenney.nl/assets/space-shooter-remastered) pack, CC0 (public domain).
