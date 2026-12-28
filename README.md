# Godot Ada

Godot 4 GDExtension bindings for the Ada programming language.

The old Godot 3 (GDNative/NativeScript) version is preserved at tag [`godot3-final`](../../tree/godot3-final).

## Build and test

Needs GNAT with gprbuild, Python 3 and Godot 4.8 on the `PATH`.

```sh
make test                      # generator tests, library build, engine smoke test, example self-tests
make examples                  # just the example games: build, then a headless self-test each
make update GODOT=4.9-stable   # fetch a new release's API, regenerate, test
make scaffold                  # make a project with tools/new_project.py, build it, run its check
make reload                    # rebuild and hot-reload a scaffolded project three times in a headless editor
make windows                   # cross-build the smoke test and examples for Windows, run them under wine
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

Beyond methods, properties and signals, a class can have enums (`Mover_Class.Enumeration (Mode, "Mode")` gives
GDScript `AdaMover.MODE_FAST`), inspector groups, methods scripts override (`Script_Procedure_1 (..., "_on_hit")`,
called with `On_Hit.Call (Self, 3)`), and, as `Extension` formals, `Image` (its `str ()`), revert values, property
validation, properties decided at run time, `Is_Abstract`, `Is_Virtual` and `Icon`. An Ada class extending
`EditorPlugin` becomes an editor plugin with `Add_Editor_Plugin`. `Godot.Classes` documents them all;
`tests/smoke/src/smoke-scripted.adb` uses each.

Hot reload: with the editor open, edit the Ada, run `gprbuild`, and switch back to the editor; it reloads the library
and existing objects run the new code. It only works in the editor (not in a running game) and needs
`reloadable = true` in the `.gdextension`, which new projects and the examples have. Godot keeps an object's
registered properties and engine state (position and the like) across a reload. Other record fields and package-level
variables go back to their defaults, so make anything that must survive a `Property`. Stop any Ada tasks in
`Deinitialize`: the old library is unloaded under them.

The generated specs carry Godot's class reference as comments, so the description of a class, method, constant or
virtual method is next to its declaration (`src/generated/godot-node2d.ads`, for example).

Windows: build with `gprbuild --target=x86_64-w64-mingw32 -XGODOT_ADA_OS=windows` (MinGW GNAT); the `.gdextension`
files already name the DLL. Other platforms are untested.

`examples/minimal` is the smallest extension. `tests/smoke` shows an Ada class (`AdaMover`) used as a scene root, and
an Ada class with methods, properties and a signal (`AdaScripted`) extended and driven by a GDScript (`scripted.gd`).

Five example games, each an Ada class doing the heavy work behind a GDScript UI (run with `godot --path examples/<name>`):

- `examples/falling_sand`: a 640×360 cellular world (sand, water, oil, wood, wall, fire, smoke).
- `examples/swarm_defense`: hold the beacon against waves of up to 4000 flocking drones. 
- `examples/delve`: a classic nethack-like rougelike dungeon crawler.
- `examples/colony`: a colony builder.
- `examples/switchback`: a 3D arcade racer: pick a class (A, B or C, from fastest to slowest) and one of its two cars,
  then three laps of a hilly loop against five CPU drivers in cars of the same class who each take their own line,
  slipstream and pass, crests that throw the cars into the air, handbrake drifts, checkpoint gates that top up the
  clock, a downtown loop whose later stretch jumps over its earlier one (fall short and you drive the loop again), a chicane, an underpass shortcut under
  a bridge that you reach by jumping a gully off a crest, a dirt shortcut with a jump, and houses and shops whose
  roofs you can land on. Cones, cardboard boxes and stacks of tyres fly when hit.
  The terrain, roads, car physics and drivers are Ada; a whole race of six cars costs about 0.1 ms a frame.
  The scene reads each car with one call, `car_state (i)`, a Dictionary of all it shows, rather than a
  method per value.

## Math and packed arrays

The value types' math (vectors, Color, Quaternion, Basis, Transform2D/3D, Plane) is computed in Ada, ported from
Godot's own, so code that only does math runs without the engine: unit tests, simulations, tools. The smoke test
checks every one of these 418 subprograms against the engine's; the generated comment says which they are.

```ada
with Godot.Packed_Arrays; use Godot.Packed_Arrays;
...
Points : PackedVector3Array := To_Packed (Vector3_Array'[(0.0, 0.0, 0.0), (1.0, 0.0, 0.0)]);

procedure Lift (Items : in out Vector3_Array) is
begin
   for Item of Items loop
      Item := Item + Vector3'(0.0, 1.0, 0.0);
   end loop;
end Lift;
...
Update (Points, Lift'Access);  --  Points' own elements, no copy.
```

`Read` gives the elements without a copy for reading, and `To_Array` copies them out. Godot keeps a Basis by
rows, so its fields are `Row_X`, `Row_Y` and `Row_Z`; `X_Axis (B)` .. `Z_Axis (B)` are its axes (GDScript's
`basis.x`), and `To_Basis (X_Axis, Y_Axis, Z_Axis)` builds one from axes.

## Performance: Ada against the same code in GDScript

Falling sand and swarm defense each have a GDScript copy of their Ada simulation (`reference.gd`), with the same rules and the same random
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

The code is MIT (`LICENSE`). `tools/templates/native.adb` is ported from Godot Engine's `core/math` (MIT,
Copyright (c) 2014-present Godot Engine contributors). The art, font, sounds and models in `examples/*/assets` are not: they are from Kenney's
packs ([Space Shooter Remastered](https://kenney.nl/assets/space-shooter-remastered), the Car Kit, the Road Block
Kit and the City Kits), CC0 (public domain), each listed in its example's `assets/CREDITS.md`.
