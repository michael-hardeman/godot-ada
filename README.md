# gdnative_ada

Godot 4 GDExtension bindings for the Ada programming language. Rewrite in progress; see [design.md](design.md).

The old Godot 3 (GDNative/NativeScript) version is preserved at tag [`godot3-final`](../../tree/godot3-final).

## Build and test

Needs GNAT with gprbuild, Python 3 and Godot 4.8 on the `PATH`.

```sh
make test                      # generator tests, library build, engine smoke test
make update GODOT=4.9-stable   # fetch a new release's API, regenerate, test
make leaks                     # the smoke test under LeakSanitizer; fails on any leak
```

`examples/minimal` is the smallest extension. `tests/smoke` shows an Ada class (`AdaMover`) used as a scene root, and
an Ada class with methods, properties and a signal (`AdaScripted`) extended and driven by a GDScript (`scripted.gd`).
