# gdnative_ada

Godot 4 GDExtension bindings for the Ada programming language. Rewrite in progress; see [design.md](design.md).

The old Godot 3 (GDNative/NativeScript) version is preserved at tag [`godot3-final`](../../tree/godot3-final).

## Build and test

Needs GNAT with gprbuild, Python 3 and Godot 4.8 on the `PATH`.

```sh
make test                      # generator tests, library build, engine smoke test, example self-tests
make examples                  # just the example games: build, then a headless self-test each
make update GODOT=4.9-stable   # fetch a new release's API, regenerate, test
make leaks                     # the smoke test under LeakSanitizer; fails on any leak
```

`examples/minimal` is the smallest extension. `tests/smoke` shows an Ada class (`AdaMover`) used as a scene root, and
an Ada class with methods, properties and a signal (`AdaScripted`) extended and driven by a GDScript (`scripted.gd`).

Two example games, each an Ada class doing the heavy work behind a GDScript UI (run with `godot --path examples/<name>`):

- `examples/falling_sand`: a 640×360 cellular world (sand, water, oil, wood, wall, fire, smoke), stepped in Ada and drawn
  through a `PackedByteArray` the Ada fills in place (`Data`). `reference.gd` has the same rules in GDScript: the
  "Compare" button times both (about 0.35 ms against 100 ms a step here), and the self-test checks the two give the
  same grid step for step.
- `examples/swarm_defense`: hold the beacon against waves of up to 4000 flocking drones. Ada runs the flocking, a
  spatial hash, bullets and blasts, and fills two `MultiMesh` buffers; GDScript flies the ship and hears the
  `wave_started` and `game_over` signals. The self-test plays three waves on autopilot, then lets the beacon fall.

## License

The code is MIT (`LICENSE`). The art, font and sounds in `examples/*/assets` are not: they are from Kenney's
[Space Shooter Remastered](https://kenney.nl/assets/space-shooter-remastered) pack, CC0 (public domain). Each assets
folder has the pack's `kenney-license.txt` and a `CREDITS.md` listing every file and where it came from.
