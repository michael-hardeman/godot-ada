# gdnative_ada → Godot 4 GDExtension: design

Status: proposal. Written 2026-12-25 against Godot **4.8.stable** (the `godot` installed on this machine).

## 1. What changed in Godot

The "new library" is **GDExtension**. It came in Godot 4.0 and replaced GDNative and NativeScript entirely. Godot 4 has no GDNative, so none of the current API surface survives:

| Godot 3 GDNative (tag `godot3-final`) | Godot 4 GDExtension |
|---|---|
| `gdnative_api_struct.gen.h`: one big struct of function pointers, given to `*_gdnative_init` | `gdextension_interface.h`: **one** entry function gets `p_get_proc_address`, and you look up each function **by name** (`"variant_new_copy"`, …) |
| `godot_gdnative_init` / `_terminate` / `_nativescript_init` | a single `entry_symbol(get_proc_address, library, r_initialization)`, then per-level `initialize(userdata, level)` / `deinitialize` callbacks (Core, Servers, Scene, Editor) |
| `godot_method_bind_get_method("Input", "is_action_pressed")` | `classdb_get_method_bind(class, method, hash)`: the **hash** pins the exact signature |
| NativeScript classes attached as scripts (`.gdns`) | real engine classes registered with `classdb_register_extension_class6`, which show up in the editor like built-ins |
| `.gdnlib` | `.gdextension` (INI: `entry_symbol`, `compatibility_minimum`, `[libraries]`) |
| fixed-size opaque structs (`GODOT_VARIANT_SIZE`, …) | sizes come per build configuration from `extension_api.json` (`float_32`, `float_64`, `double_32`, `double_64`) |

Consequence: this is a clean-slate rewrite. No Godot 3 code is carried over; design decisions are made fresh for GDExtension and modern Ada (2022). The Godot 3 code lives on at tag `godot3-final`.

## 2. The machine-readable sources (better than parsing the header)

The Godot binary dumps everything a binding needs. I checked this on 4.8:

```
godot --headless --dump-gdextension-interface-json  # gdextension_interface.json  (328 KB)
godot --headless --dump-extension-api               # extension_api.json         (7.1 MB)
godot --headless --dump-gdextension-interface       # gdextension_interface.h    (reference only)
```

- **`gdextension_interface.json`** (`format_version: 1`, with a JSON schema): 147 `types` (enum, handle, alias, struct, function-pointer typedef) and 179 `interface` functions. Each function lists its argument types, return type, `since` version and `deprecated: {since, replace_with}`. This is the C header as data. **Generate the thin layer from this, not from the `.h`.** Then we never write a C parser and never depend on `gcc -fdump-ada-spec` output, which is what produced the hand-patched `Thin` last time.
- **`extension_api.json`**: 1069 engine classes, 38 builtin classes (Vector2, String, Array…), 114 utility functions, 42 singletons, global enums and constants, struct sizes and member offsets per build configuration, and every method with its **hash**.

The header is still dumped and kept, as a cross-check and for humans to read.

## 3. Architecture

Three layers. Only layer 3 is hand-written.

```
┌──────────────────────────────────────────────────────────────────┐
│ 3. hand-written (src/)                                           │
│    Godot.Extension   entry point (generic Library), init levels  │
│    Godot.Runtime     private: caches, lifetimes, object wrapping │
│    Godot.Registry    private: extension classes, instance map    │
├──────────────────────────────────────────────────────────────────┤
│ 2. GENERATED from extension_api.json (src/generated/)            │
│    Godot             built-ins (Vector2, GString, Variant…),     │
│                      Wrapper, conversions, operators             │
│    Godot.Global_Scope global enums, constants, utility functions │
│    Godot.<Class>     one package per engine class, with its      │
│                      generic Extension for Ada subclasses        │
│    Godot.Virtuals.<Class>  private: virtual-method thunks        │
├──────────────────────────────────────────────────────────────────┤
│ 1. Godot.Thin  GENERATED from gdextension_interface.json         │
│    C types, handles, callback access types,                      │
│    the interface function pointers + Load                        │
└──────────────────────────────────────────────────────────────────┘
```

The root package is `Godot`: GDNative no longer exists.

### 3.1 Layer 1: `Godot.Thin` (generated, about 2 k lines)

Mapping rules, by JSON `kind`:

| JSON | Ada |
|---|---|
| `alias` (`GDExtensionInt` → `int64_t`) | `subtype GDExtensionInt is Interfaces.Integer_64;` |
| `handle` (`GDExtensionVariantPtr`, `…ConstVariantPtr`, `…Uninitialized…Ptr`) | `type GDExtensionVariantPtr is new System.Address;`, a **distinct type per handle**. Then passing an uninitialized pointer where an initialized one is expected fails to compile. That buys real safety for little cost. |
| `enum` | `type X is new Interfaces.C.int;` plus named constants. **Not** an Ada enumeration: values come *from* the engine, and an unknown value in an Ada enum is erroneous. Layer 3 can wrap them in real enums where we control the values. |
| `struct` | `record … with Convention => C_Pass_By_Copy` (or `C` when passed by pointer) |
| `function` typedef | `type X is access procedure/function (…) with Convention => C;` |
| interface function | a package-level variable of a generated access type, plus a generated `procedure Load (Get_Proc_Address : …)` that fills every one of them by name through `Unchecked_Conversion` |

The type strings in the JSON are plain C spellings (`const GDExtensionClassCreationInfo6*`, `char32_t*`, `GDExtensionBool*`). That grammar is tiny: an optional `const`, a base name, then N `*`. One small function in the generator maps it to Ada.

Version gating: the generator takes `--minimum` (default: the dumped version). `Load` returns the names of missing functions whose `since` is not later than the minimum, and the entry point refuses to start if there are any; later ones may be null. Deprecated functions (e.g. `classdb_register_extension_class` through `class5`) are not emitted.

Naming: keep the C names (`variant_new_copy`) in `Thin`. It is thin, so it should be greppable against the header and the Godot docs.

### 3.2 Layer 2: `Godot` and `Godot.<Class>` (generated from `extension_api.json`)

Every engine class, singleton and utility function comes for free.

- **Names** keep Godot's spelling for types (`Node2D`, `Vector2i`); three clash with Ada and become `GString`, `GArray`, `GRange`. Methods and parameters are Ada `Mixed_Case`; a reserved word gets `_Value` (`Delta_Value`). A class enum named like a reserved word or like one of its own values gets `_Kind` (`VisualShader.Type_Kind`, `GradientTexture2D.Repeat_Kind`). Built-in constants are `<TYPE>_<NAME>` (`VECTOR2_ONE`).
- **Built-ins** with members (Vector2, Color, Transform3D…) are plain Ada records, each checked by `pragma Compile_Time_Error` against `builtin_class_sizes`. Opaque built-ins (GString, StringName, GArray, Dictionary, Packed*Array, Variant) are private records holding a controlled holder (in a nested `Holders` package: a subprogram can dispatch on only one tagged type per package), so copies and destructors go through the engine.
- **Bulk packed-array access**: `Data (Item)` gives the address of the first element of a byte, int32, int64, float32, float64, Vector2/3/4 or Color packed array, for an Ada array overlay (`Pixels : Byte_Array (...) with Import, Address => Data (Buffer)`). It goes through the engine's write accessor, so a shared buffer is copied first and other copies are left alone; the address holds until the array is resized or freed. The examples fill an image and MultiMesh buffers this way.
- **Enums** are Ada enumerations with representation clauses and `'Size use 64`; bitfields are `new Interfaces.Unsigned_64`.
- **Engine classes** are a tagged hierarchy under `Godot.Wrapper` mirroring `inherits`. Each method fetches its bind lazily (`classdb_get_method_bind` with the hash) and calls `object_method_bind_ptrcall`; vararg methods go through `object_method_bind_call`. A returned object is wrapped with the Ada tag of its dynamic class (`Runtime.Wrap` walks `get_parent_class`). A wrapper counts a reference when the object's dynamic class is RefCounted, whatever the declared type; Godot adds one for the caller only to a returned `Ref<T>`. A method called on a null object raises `Godot_Error` instead of crashing the engine. `Create` returns `T'Class`, so Ada subclasses need not override it.
- **Default values**: every Godot default becomes an Ada default, except where the spec cannot name it: a null object, or an enum of a class seen through a limited view. For those the method gets an overload without the parameters, whose body passes the engine value itself (`ItemList.Add_Item (List, "Ada")` leaves the icon null).
- **Typed containers**: `Array[Node]` and `Dictionary[K, V]` are `GArray` and `Dictionary`, with Godot's element types in the generated comment. Godot converts an untyped array where a typed one is declared, and reports elements it cannot convert.
- **Literals**: GString, StringName, NodePath and Variant have Ada 2022 `String_Literal` aspects, and Variant `Integer_Literal` and `Real_Literal` too, so literals go straight into calls: `Get_Node ("Player")`, `Emit_Signal ("hit", [7, "sword"])`. They are read as UTF-8 whether or not GNAT is given `-gnatW8`. `+` converts a `String` variable. (Inside package `Godot` itself the aspect does not apply before the full type, so its own defaults use `+`.)
- **Singletons** are also callable as package subprograms: `Input.Is_Action_Pressed ("jump")` calls the engine's one instance, same as `Input.Singleton.Is_Action_Pressed`. Skipped where a static method already has that profile.
- **Errors**: a method returning `Error` (232 of them: `connect`, `emit_signal`, `save`…) also has a procedure form. As a call statement it raises `Godot_Error` with the method and error name unless the result is `OK`; in an expression the function gives the value.
- **Cyclic references** between classes use `limited with`; a user who calls through a limited view (`Self.Get_Tree.Get_Root`) adds `with Godot.Window;` themselves.
- **Package per class**: the full API (1069 classes, about 2400 files) generates in 1.5 s and builds in about 30 s with `gprbuild -j0` on 16 cores. `--classes A,B` generates only those classes and their closure.

Method hashes are what make this survive updates: an extension generated against 4.8 keeps loading on 4.9 or later, because the engine keeps compatibility hashes for old signatures.

### 3.3 Layer 3: hand-written

- `Godot.Extension`: the generic `Library (Initialize, Deinitialize, Minimum_Level)`. The user instantiates it in their library's interface unit, which exports `godot_ada_init` (a gprbuild encapsulated library exports only its interface units). It loads `Thin`, reports missing interface functions, dispatches the level callbacks, and turns any Ada exception into an engine error.
- `Godot.Registry` (private), `Godot.Classes` and the generated `Godot.<Class>.Extension` generic make an Ada type a Godot class. `Godot.Classes` is the part that does not depend on the engine class: making and freeing instances, notifications, methods, properties, signals, constants, groups, script methods, the class options and object callbacks (status item 11), the typed generics. Each class's `Extension` holds only its own virtual-method formals and their thunks, instantiates `Godot.Classes` as `Shared` and renames what it offers, so users write `Mover_Class.Function_1` either way. (Until the move, every extendable class carried its own copy: 76% of the generated lines. Moving it cut `src/generated` from 1.64M to 645k lines; build time did not change, since GNAT compiles a generic's body only where it is instantiated.)

  ```ada
  type Mover is new Godot.Node2D.Node2D with record ... end record;
  procedure Ready (Self : in out Mover);
  procedure Process (Self : in out Mover; Delta_Value : Long_Float);

  package Mover_Class is new Godot.Node2D.Extension
    (Mover, "AdaMover", Ready => Ready'Access, Process => Process'Access);
  --  at the Scene level: Mover_Class.Register;
  ```

  Signals and Callables: `Mover_Class.Add_Signal ("hit", [("amount", Godot.TYPE_INT)])` (after `Register`) declares a signal on the class (`classdb_register_extension_class_signal`); emit it with `Emit_Signal`, connect with `Connect`. `Mover_Class.To_Callable (Self, On_Hit'Access)` makes a Callable calling an Ada method; it carries the object's instance id, so Godot disconnects it when the object is freed. `Godot.Callables` makes Callables from any Ada closure: derive from `Handler`, add the data, override `Call` (`callable_custom_create2`; Godot frees its copy of the handler through `free_func`), or from a plain procedure.

  Methods and properties, after `Register`: `Player_Class.Add_Method ("jump", Jump'Access, [("height", TYPE_FLOAT)])`, or with `Result => TYPE_INT` for a function form that sets its `Result` Variant; `Player_Class.Add_Property ("speed", TYPE_FLOAT, Get_Speed'Access, Set_Speed'Access, PROPERTY_HINT_RANGE, "0,1000,1")`, registered with methods `get_speed` and `set_speed`. Arguments and results are Variants typed by the declared `Variant_Type` (`TYPE_NIL`: any). `Godot.Registry` refuses a call with the wrong number of arguments, converts an argument or result of another type when Godot can (an int for a float) and refuses it otherwise. Methods with only concrete types also get a ptrcall form, which Godot uses for validated (typed) GDScript calls; it hands an object result over with a reference of its own, as the receiving Variant expects. A method with a `TYPE_NIL` argument or result is declared vararg instead, since Godot's ptrcall passes a Variant's payload, not the Variant.

  `Defaults => ["!"]` gives the last arguments default values, which `Godot.Registry` fills in when a call leaves them out (Godot hands extensions the arguments as given). `Add_Static_Method` takes a library-level procedure from `Godot.Callables` and registers it with the static flag (`AdaScripted.make_name ()` in GDScript). For Ada values instead of Variants, each Extension has generic packages `Function_0` .. `Function_4`, `Procedure_0` .. `Procedure_4`, `Property`, `Read_Only_Property` and `Signal_0` .. `Signal_4`. An instance names what it adds and queues itself as it elaborates; `Register` adds the queue to the class, in elaboration order, so each method is named once and cannot be forgotten: `package Jump_Method is new Player_Class.Function_1 (Long_Float, Boolean, Jump, "jump", "height") with Unreferenced;` (the aspect, because nothing else names the instance and GNAT would warn). A signal instance has a typed `Emit`: `package Landed is new Player_Class.Signal_1 (Long_Float, "landed", "speed");` then `Landed.Emit (Self, 3.5)`, so the compiler checks every emit against the declaration. Conversions and the `Variant_Type` default to the `From_Variant`, `To_Variant` and `Kind_Of` visible at the instantiation: the root package has all three for every built-in, `Boolean`, `Long_Long_Integer`, `Long_Float`, `String` and `Variant` (any value). `Kind_Of` takes an access parameter (`Kind_Of (Item : access Vector2) return Variant_Type`), which the generics call with a null of their own access type: Ada overloads on the parameter's type, so the kind follows from the type with no value at hand. `Godot.Object_Values` gives the three for an engine class, so methods take objects (`package Layers is new Godot.Object_Values (TileMapLayer.TileMapLayer); use Layers;`); GDScript sees an Object, and `From_Variant` raises `Godot_Error` for another class. Packed arrays' `Append`, `Push_Back` and `Resize`, which report failure in their result, also have procedure forms that raise.

  Ownership of object results: a method's object result reaches every ptrcall caller with one reference of its own, which a GDScript Variant or an engine `Ref<T>` takes over; the smoke test checks this both from typed GDScript and with a bare ptrcall through `Godot.Thin`, the way C++ and godot-cpp callers make it (the method hash is the one `--dump-extension-api` reports for the Ada class). `Godot.Handle` gives the engine object of a wrapper for such `Godot.Thin` calls.

  Lifetime of registrations: method entries, bindings, virtual entries and class records are freed by `Unregister_All` when the Scene level shuts down. `make leaks` runs the smoke test with LeakSanitizer linked into the library (Godot opens extensions with `RTLD_DEEPBIND`, so a preloaded liblsan alone does not see their allocations) and fails on any leak.

  An optional `Notification` formal receives every notification (`_notification` in GDScript), including `NOTIFICATION_CRASH` from Godot's crash handler. The virtuals are optional access-to-subprogram formals, so the registry knows exactly which ones the user overrides and tells the engine only about those (`get_virtual_call_data` / `call_virtual_with_data`). `Mover_Class.Get (Any_Wrapper)` returns the Ada object behind an engine object. Godot holds, as each object's instance, a small header (class, Ada object, engine object), so every callback reaches its class and object directly. In the editor a class registered without `Runs_In_Editor` is a placeholder that runs no Ada code. Classes are unregistered when the Scene level shuts down.

### 3.4 Shipping an extension

Each example is a `library project` with `Library_Kind "dynamic"` and `Library_Standalone "encapsulated"`. The `.gdextension` file:

```ini
[configuration]
entry_symbol = "godot_ada_init"
compatibility_minimum = "4.8"

[libraries]
linux.x86_64 = "res://lib/libminimal.so"
```

Encapsulated standalone libraries run `adainit` when loaded (`Library_Auto_Init` defaults to `true`), so elaboration is done before Godot calls `godot_ada_init`.

### 3.5 Platforms

Nothing in the bindings links against Godot: every engine function comes through the `get_proc_address` pointer the entry point receives. So a platform needs only a GNAT that targets it, a library Godot can load, and a line in `.gdextension`. The generated code is the same everywhere for a given build configuration (`float_64`: single precision, 64-bit); the record layouts of the value types are checked against the engine's sizes at compile time. One unit differs by operating system: `Godot.Fault_Signals` (`src/os/posix` or `src/os/windows`, chosen by `GODOT_ADA_OS`), which leaves fault signals to Godot's crash handler.

- **Linux x86_64**: the default; tested by `make test`.
- **Windows x86_64**: tested by `make windows`, under wine only, not on a real Windows machine. Build with `gprbuild --target=x86_64-w64-mingw32 -XGODOT_ADA_OS=windows`. The encapsulated DLL imports only system DLLs (KERNEL32, ADVAPI32, the UCRT), so it ships as one file, and it exports `godot_ada_init`. Not tested: how GNAT's handling of structured exceptions (an access violation in Ada code) interacts with Godot's crash handler; hot reload, where Windows locks a loaded DLL, so the rebuilt file may not be writable while the editor runs (Godot may copy the library before loading it; not checked). Under wine, run the plain `Godot_…_win64.exe`: the `_console` wrapper can wait forever after Godot exits.

Not tried, since no toolchain for them is on the development machine. My guesses:

- **Linux arm64**: likely the easiest. It needs an `aarch64-linux-gnu` GNAT (a cross compiler, or the native one on the device; Alire has native GNAT for aarch64 Linux) and a `linux.debug.arm64` line. qemu-aarch64 could run a test the way wine runs the Windows one, given an arm64 Godot.
- **macOS (arm64, x86_64)**: build on a Mac, since cross GNAT for Darwin is impractical (Alire has native GNAT for both). `Library_Kind "dynamic"` gives a `.dylib`; the `.gdextension` key is `macos.debug` / `macos.release`, ideally a universal binary made with `lipo` from the two builds. The POSIX `Godot.Fault_Signals` should do. An exported game needs the library signed (and the app notarized); the editor loads an unsigned one, though a downloaded one may need its quarantine attribute removed. GNAT on macOS has had trouble with encapsulated standalone libraries in the past; that is the first thing to check.
- **Android (arm64-v8a)**: hard. It needs a GNAT targeting `aarch64-linux-android` and the Bionic C library, which no mainstream distribution ships; the GNAT runtime, the tasking runtime in particular, may need porting. Then an `android.debug.arm64` line and the `.so` in the export.
- **Web**: not now. There is no production GNAT for WebAssembly (GNAT-LLVM can target it experimentally), and Godot's web export needs extensions built as Emscripten side modules, in a variant with threads and one without.
- **iOS**: not now. iOS does not allow loading libraries at run time, so Godot links extensions statically there, and no GNAT targets iOS.

## 4. Automated update pipeline

Goal: `make update GODOT=4.9-stable` → new bindings → build → smoke test.

```
tools/
  fetch_api.sh        # get the godot binary for a tag, verify its checksum, dump the JSON
  generate.py         # JSON -> Ada (layer 1 + layer 2), with thin.py, api.py, ada.py
  test_gen.py         # generator tests: output matches src/generated, splitter, failure on unknown input
api/<version>/        # vendored, committed: both JSONs + the .h
src/generated/        # generated Ada, committed, DO NOT EDIT header
```

### 4.1 Fetch: get the files from the engine itself

`fetch_api.sh <tag>`:

1. Download `Godot_v<tag>_linux.x86_64.zip` and `SHA512-SUMS.txt` from `github.com/godotengine/godot/releases/download/<tag>/`, then verify the checksum. A local binary can be used instead with `--godot /usr/bin/godot`.
2. In a fresh temporary directory, run `godot --headless --dump-gdextension-interface-json --dump-extension-api --dump-gdextension-interface`.
3. Copy the results into `api/<tag>/`.

Why the binary and not raw files from the godot or godot-cpp repos: the dump is authoritative for exactly that release, and the paths of files inside those repos have moved between versions. Use one source of truth.

### 4.2 Generate

`generate.py api/<tag> [--out src/generated] [--classes …] [--minimum 4.8] [--build-configuration float_64]`

- **Python 3 with the standard library only** (`json`, `argparse`, `pathlib`). It is already on every dev and CI machine and needs no dependency. Writing it in Ada with GNATCOLL.JSON is possible, but the generator is a build tool, not shipped code.
- Deterministic output (sorted, stable formatting), so a version bump shows up as a readable `git diff` of the API.
- Every file starts with a `GENERATED … DO NOT EDIT` header.
- Fail loudly on any JSON `kind` or type spelling it does not know. A new Godot construct should stop the pipeline, not be silently dropped.
- Check `format_version == 1` and stop if it is anything else.

Commit both the vendored JSON and the generated Ada. Users then need only GNAT to build, and CI regenerates and runs `git diff --exit-code` to catch hand edits or generator drift.

### 4.3 Verify

- **Generator test** (`tools/test_gen.py`): regenerates from the vendored dump and compares with `src/generated` byte for byte, so a generator change must come with its output; checks the line splitter and that unknown types or a new `format_version` stop generation.
- **Compile**: `gprbuild -P godot_ada.gpr` with `-gnatwe` (already in the Debug switches).
- **Layout check**: generated `pragma Compile_Time_Error (Vector2'Size /= 8 * 8, …)` for every builtin, so a size change in a new Godot version breaks the build instead of corrupting memory.
- **Engine smoke test** (`tests/smoke`, `make smoke`): checks strings, vectors, variants and objects at the Scene level, then runs a scene whose root is an Ada class (`AdaMover`) and checks `Ready`, three `Process` frames, notifications, `Extension.Get`, virtuals with results, and 32 Ada nodes working at once on Godot's worker threads. It prints `SMOKE PASS` and exits 0, or names each failed check and exits 1.
- **Example self-tests** (`make examples`): each example game runs with `-- --selftest`, checks its Ada class against GDScript (falling sand: the same grid as `reference.gd` for 400 steps, sand and water conserved, fire burning; swarm defense: three waves on autopilot, the signals, the MultiMesh matching the swarm, the undefended beacon falling, and `reference.gd` against the Ada: equal drone counts and scores for 60 steps, positions within 0.01 px for 20, since its 64-bit floats drift from the Ada's 32-bit ones) and prints `EXAMPLE PASS`.
- **API break report**: `godot --validate-extension-api api/<old>/extension_api.json`, run with the new binary, lists what the bump broke.

### 4.4 Update flow for a new Godot release

```
make update GODOT=4.9-stable   # fetch → gen → build → smoke test
git diff api/ src/generated/   # review what Godot changed
# fix layer 3 only if a hand-written call used something deprecated/removed
```

## 5. Status

Done, and checked in the engine (Godot 4.8):

1. Layer 1 generator, `examples/minimal` (prints at each init level).
2. Layer 2 generator for the full API; it builds with `-gnatwa -gnatwe` and all style checks.
3. Layer 3: entry point, extension classes with virtual overrides, notifications, methods, properties, signals and Callables, `Extension.Get`. The smoke test covers virtuals returning a record, a GString, an int, a bool and a RefCounted object, and a GDScript (`tests/smoke/scripted.gd`) extending an Ada class drives its methods, properties and signal.
5. Vararg built-in methods (`Call`, `Call_Deferred`, `Bind`, `Rpc`, `Emit`), every Godot default value (see Layer 2), typed containers.
6. Five example games, `examples/falling_sand`, `examples/swarm_defense`, `examples/delve` (a roguelike), `examples/colony` (a colony builder) and `examples/switchback` (a 3D arcade racer), with headless self-tests in `make test`.
7. `tools/new_project.py` makes a new project (library project, `.gdextension`, an Ada class using the typed generics, a scene, `extension_list.cfg`); `make scaffold` builds one and runs its check. Every Godot run in the `Makefile` has a timeout, since a script that cannot load its class waits forever.
8. Hot reload in the editor: `Godot.Registry` gives Godot a `recreate_instance_func`, which makes a fresh Ada object for each engine object that outlived the old library; Godot then restores its properties (other Ada fields start from their defaults). New projects and the examples set `reloadable = true`. `make reload` scaffolds a project whose class runs in the editor, and an editor plugin (`tests/reload`) rebuilds and reloads it three times, checking that a live instance runs the new code and keeps its property. Without the callback Godot refuses the reload, and the test fails.
9. Doc comments: `tools/fetch_api.sh` dumps `extension_api.json` with Godot's class reference (`--dump-extension-api-with-docs`), and the generator turns each description from BBCode into plain ASCII comment text: classes, methods (a getter or setter without its own text takes its property's), constants, enum values, built-in types, constructors and methods, utility functions. References take their Ada names (`[method add_child]` becomes `Add_Child`, `[param new_node]` becomes `New_Node`); code examples keep the GDScript version only. A virtual method's full text is on the formal of the class that declares it (`Godot.Node.Extension`'s `Ready`); the classes derived from it repeat only the first paragraph, since their `Extension` generics repeat the formal. Adds about 88k lines of comments to `src/generated`.
10. Windows (x86_64): `make windows` cross-builds the smoke test and the examples with the MinGW GNAT (`gprbuild --target=x86_64-w64-mingw32 -XGODOT_ADA_OS=windows`) and runs each in the official Windows release of Godot under wine (`tools/windows_check.sh`); all pass. See 3.5.
11. The rest of what Godot lets an extension class do, each checked by the smoke test (and each check seen to fail with the feature broken):
    - Constants and enums: `Add_Constant`, and the `Enumeration` generic, which makes an Ada enum a class enum (literals by image, values by representation) and gives the conversions and hint string for typed methods and properties of it.
    - Inspector groups: `Add_Group`, `Add_Subgroup`, and the `Group` and `Subgroup` generics, which take their place in elaboration order among the typed properties.
    - Methods scripts override: `Script_Procedure_0` .. `4` and `Script_Function_0` .. `4` declare a virtual method of the class (`_on_hit`); `Call` runs the script's version (`object_call_script_method`), or does nothing or gives `Default` when the script has none.
    - Class options, as formals of `Extension`: `Is_Abstract` (only other extension classes derive from it), `Is_Virtual` (scripts extend it and Godot makes objects of those), `Icon` (passed to Godot; no script API reads it back, so checked by hand only).
    - Object callbacks, also formals: `Image` (`str ()`), `Revert_Property` (the inspector's revert value), `Validate_Property` (change a property's usage flags), `Get_Property`, `Set_Property` and `Property_List` (properties the object decides at run time, as `_get`, `_set`, `_get_property_list`).
    - Editor plugins: an Ada class extending `EditorPlugin`, registered at the Editor level and passed to `Add_Editor_Plugin`; removed as the Editor level shuts down. `make smoke` opens the smoke project in a headless editor and checks the plugin entered.
    Left out: script instances (Ada as a script language), and indexed properties.
4. `tools/fetch_api.sh` (checked against the official 4.8 release and its SHA512 sum), `Makefile`, `tools/test_gen.py`, smoke test.

Next:

- CI: `make test` and `git diff --exit-code src/generated`.

Threads: Godot calls the extension from worker threads (process thread groups, threaded loading, WorkerThreadPool). The two maps the bindings fill at run time (engine class to Ada factory, engine object to Ada instance) are protected objects, and the lazily filled caches have atomic fields. The GNAT tasking runtime is linked, so each Godot thread gets its own secondary stack and exception state the first time it enters Ada (GNAT registers it as a foreign thread and keeps that record until exit; Godot's thread pool is small and fixed). The smoke test runs 32 Ada nodes in sub-thread groups that create objects of 40 engine classes and an Ada class each frame; without either lock it fails every run. What stays with the user (documented in `Godot.Extension` and the generated `Extension` generics): protecting their own data shared between threads; registering classes and signals in `Initialize`, on the main thread; using the Ada object from `Extension.Get` only while a wrapper keeps its engine object alive and no other thread may free it; reusing their own threads rather than starting many that call Ada, since each keeps a GNAT record.

Known issues:

- Built-in types (GString, Callable, GArray…) are untagged (see Holders above), so their methods take the usual call form, `Is_Valid (Sum)`, not `Sum.Is_Valid`; engine classes allow both.
- **Godot 4.8 aborts on a project's first import when an extension registers a class**, before writing `.godot/extension_list.cfg`. A plain C extension that registers one class does the same, so this is the engine. The second start works. `make smoke` writes `extension_list.cfg` itself.
- Godot 4.8 reports `ObjectDB instances were leaked at exit` when an `AudioStreamPlayer` is still playing an Ogg stream at quit; a project of one GDScript does the same. Seen in `swarm_defense` when quitting mid-shot.
- **Container loops are slow, and `for X of V` takes a global lock, once tasks exist.** In a GNAT program with tasks, the iterator of `for X of V` over an `Ada.Containers` vector is finalized through `Complete_Master` under the runtime's single global lock, once per loop. Four tasks generating Delve levels ran no faster than one (156 ms for 16 levels); written with `V.Element (I)`, `Replace_Element` and `Swap` they took 21 ms, and the whole game ran five times faster. A micro-benchmark (loops over an 8-element vector of integers, 20 million elements a thread): `V.Element (I)` 0.011 s with one task and with four; `for X of V` 0.29 s with one and 2.9 s with four; `V (I)` 0.45 s with one or four (a `Reference_Type` finalized per element, but no lock), 0.011 s under `pragma Suppress (Container_Checks)`. Bounded vectors behave the same, and suppressing checks does not help `for X of V`. Over 1000-element vectors the per-loop cost hardly shows (`for X of V` 1.7 times slower with four tasks). Since the bindings link the tasking runtime, this applies to every extension; `Godot.Extension`'s spec says so.
- `Object.emit_signal` returns `ERR_UNAVAILABLE` both when nobody is connected (normal) and when the signal does not exist. The generated `Emit_Signal` procedure raises only in the second case (it asks `Has_Signal`); the smoke test checks both.
- Fault signals (SIGSEGV, SIGBUS, SIGFPE, SIGILL, SIGABRT) are left to Godot's crash handler by `pragma Interrupt_State (…, System)` in `Godot.Extension`; otherwise the GNAT runtime takes them for the whole process and turns an engine crash into an Ada exception unwinding through C++. The cost: an Ada stack overflow crashes (with Godot's backtrace) instead of raising `Storage_Error`.

The Godot 3 code is preserved at tag `godot3-final`.

## 6. Open decisions

Settled API choices, and why:

- **Built-ins stay untagged; their methods take call syntax** (`Length (V)`, `To_Upper (Name)`). Vector2, Color and the other value types are passed to the engine as raw memory, which a tag would break. The opaque ones could be tagged only by moving each into its own package (one dispatching type per package); with literals and operators the call syntax reads well enough that it is not worth the longer names.
- **Extension classes use a generic with optional callback formals**, not overriding primitives. Godot decides from which virtuals a class provides what to call (providing `_process` turns processing on for every node of the class), and Ada cannot ask at run time which primitives a type overrides; the formals state it once, and the compiler checks each profile.
- **Type names keep Godot's spelling** (`CharacterBody2D`, not `Character_Body_2D`), so they match Godot's documentation and can be searched for.

Still open:

- **Minimum Godot version**: I recommend 4.8, the current release, to start; lower it later with `--minimum`. For example, `classdb_register_extension_class6` only exists since 4.7, so supporting 4.4 means layer 3 must also fall back to `…class4`.
- **Precision**: default to `float_64` (single precision, 64-bit OS). Support `double_*` only on request, since it needs a separate build of Godot.
- **Platforms**: Linux and Windows x86_64 work; see 3.5 for the rest.
- **Hot reload** (`reloadable = true`): done, editor only; see status item 8.
