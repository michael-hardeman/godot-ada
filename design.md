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
┌─────────────────────────────────────────────────────────────┐
│ 3. Godot.*            hand-written, idiomatic Ada            │
│    Godot.Extension (entry point, init levels)                │
│    Godot.Registration (generic: register Ada tagged types)   │
│    Godot.Strings / Godot.Variants (Ada <-> Godot conversion) │
├─────────────────────────────────────────────────────────────┤
│ 2. Godot.API.*        GENERATED from extension_api.json      │
│    Builtins (Vector2, Color, String, Array, …)               │
│    Classes  (Godot.API.Classes.Node, .Input, …)              │
│    Singletons, Utility functions, Global enums/constants     │
├─────────────────────────────────────────────────────────────┤
│ 1. Godot.Thin         GENERATED from gdextension_interface.json │
│    C types, handles, callback access types,                  │
│    the 179 interface function pointers + Load procedure      │
└─────────────────────────────────────────────────────────────┘
```

Rename the root package from `GDNative` to `Godot`. GDNative no longer exists, and keeping the name would mislead. The repo can keep its name or become `godot_ada`; that is up to you.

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

Version gating: the generator takes `--min-version` (default: the dumped version). Functions whose `since` is later than the minimum get loaded, but are checked for `null` before use. With `--skip-deprecated`, which is on by default, the 19 deprecated functions (e.g. `classdb_register_extension_class` through `class5` and `mem_alloc`) are not emitted.

Naming: keep the C names (`variant_new_copy`) in `Thin`. It is thin, so it should be greppable against the header and the Godot docs.

### 3.2 Layer 2: `Godot.API.*` (generated from `extension_api.json`)

Every engine class and singleton comes for free.

- **Builtins** (Vector2, Vector3, Color, Rect2, Transform3D, …): plain Ada records laid out from `builtin_class_member_offsets`, with a `'Size` check against `builtin_class_sizes` for the chosen build configuration. Opaque builtins (String, StringName, Array, Dictionary, Packed*Array) become limited private types with storage of the right size, made `Controlled`, so destructors run (`variant_get_ptr_destructor`).
- **Builtin methods/operators**: fetched once through `variant_get_ptr_builtin_method(type, name, hash)` and `variant_get_ptr_operator_evaluator`.
- **Engine classes**: a tagged type hierarchy that mirrors `inherits` (`Node` is new `Object`, …), wrapping a `GDExtensionObjectPtr`. Each method body is:
  1. fetch the bind **lazily** on first call, `classdb_get_method_bind(class, method, hash)`, cached in a package-level variable;
  2. call `object_method_bind_ptrcall` with an array of argument addresses.

  Vararg methods (`is_vararg`) go through `object_method_bind_call` with Variants instead.
- `RefCounted` descendants get a controlled wrapper that does reference counting. Plain `Object`s do not.
- **One child package per class** (`Godot.API.Classes.Character_Body_2D`). 1069 classes will make a big library. Two levers:
  - `--classes Node,Node2D,Input,…`: generate only these plus their closure (parents and argument/return types). This should be the default for examples.
  - `--all`: generate everything, for the published library.
- Ada naming: `CharacterBody2D` → `Character_Body_2D`, `is_action_pressed` → `Is_Action_Pressed`. Ada keywords (`type`, `range`, `delta`, …) get a suffix (`Type_K`). Ada is case-insensitive, so the generator must also detect collisions such as a method `get_x` vs a property `X`.

Method hashes are what make this survive updates: an extension generated against 4.8 keeps loading on 4.9 or later, because the engine keeps compatibility hashes for old signatures.

### 3.3 Layer 3: hand-written

Small by design:

- `Godot.Extension`: the exported C entry point. `entry_symbol` calls `Thin.Load`, sets `minimum_initialization_level`, and dispatches the level callbacks to user procedures. 
- `Godot.Registration`: a generic over an Ada tagged type. It builds `GDExtensionClassCreationInfo6` (create/free instance, `get_virtual_call_data`/`call_virtual_with_data` for `_ready`/`_process`/…), calls `classdb_register_extension_class6`, and registers methods, properties and signals. Virtual dispatch goes by name through `get_virtual_call_data`, so the Ada type only needs to override primitives.
- `Godot.Strings` / `Godot.Variants`: `Wide_Wide_String` (UTF-32) ↔ String via `string_new_with_utf32_chars_and_len`, and Variant ↔ Ada.
- `Godot.Exceptions`: never let an Ada exception cross back into the engine: every exported callback gets a handler that logs through `print_error_with_message` and returns.

### 3.4 Shipping an extension

Each example is a `library project` with `Library_Kind "dynamic"` and `Library_Standalone "encapsulated"`. The `.gdextension` file:

```ini
[configuration]
entry_symbol = "minimal_library_init"
compatibility_minimum = "4.8"

[libraries]
linux.debug.x86_64 = "res://lib/libminimal.so"
```

Encapsulated standalone libraries auto-run `adainit`. Confirm that elaboration happens before Godot calls `entry_symbol` (the default `Library_Auto_Init` is `true`).

## 4. Automated update pipeline

Goal: `make update GODOT=4.9-stable` → new bindings → build → smoke test.

```
tools/
  fetch_api.sh        # get the godot binary for a tag, verify its checksum, dump the JSON
  gen_bindings.py     # JSON -> Ada (layer 1 + layer 2)
  test_gen.py         # golden tests for the generator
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

`gen_bindings.py api/<tag> --out src/generated [--classes …] [--min-version 4.8] [--build-config float_64]`

- **Python 3 with the standard library only** (`json`, `argparse`, `pathlib`). It is already on every dev and CI machine and needs no dependency. Writing it in Ada with GNATCOLL.JSON is possible, but the generator is a build tool, not shipped code.
- Deterministic output (sorted, stable formatting), so a version bump shows up as a readable `git diff` of the API.
- Every file starts with `-- GENERATED from api/<tag>/… by tools/gen_bindings.py. DO NOT EDIT.`
- Fail loudly on any JSON `kind` or type spelling it does not know. A new Godot construct should stop the pipeline, not be silently dropped.
- Check `format_version == 1` and stop if it is anything else.

Commit both the vendored JSON and the generated Ada. Users then need only GNAT to build, and CI regenerates and runs `git diff --exit-code` to catch hand edits or generator drift.

### 4.3 Verify

- **Generator golden test**: a tiny hand-made fixture JSON (one of each kind) → expected `.ads`, compared byte for byte. It is fast and catches mapping regressions.
- **Compile**: `gprbuild -P godot_ada.gpr` with `-gnatwe` (already in the Debug switches).
- **Layout check**: generated `pragma Compile_Time_Error (Vector2'Size /= 8 * 8, …)` for every builtin, so a size change in a new Godot version breaks the build instead of corrupting memory.
- **Engine smoke test**: `godot --headless --path examples/minimal --quit-after 2`, then grep stdout for a line printed from Ada `_ready`. This proves that loading, registration and virtual dispatch work end to end.
- **API break report**: `godot --validate-extension-api api/<old>/extension_api.json`, run with the new binary, lists what the bump broke.

### 4.4 Update flow for a new Godot release

```
make update GODOT=4.9-stable   # fetch → gen → build → smoke test
git diff api/ src/generated/   # review what Godot changed
# fix layer 3 only if a hand-written call used something deprecated/removed
```

## 5. Migration plan

1. **Spike** (1–2 evenings): write `Godot.Thin` by hand for about 6 functions (`get_proc_address`, `print_warning`, `classdb_register_extension_class6`, …), plus `examples/minimal` with a `.gdextension` file. This proves the entry point, encapsulated `adainit`, and the logging path on 4.8 before any generator work.
2. **Layer 1 generator** replaces the hand stubs. Add the golden test.
3. **Layer 3 registration**: one Ada `Node2D` subclass whose `_process` moves it. 
4. **Layer 2 generator**: builtins first, then classes behind `--classes`.
5. **Rebuild an example game** (e.g. a fresh action RPG) on `Godot.API.Classes.*`.
6. Write the fetch script and the CI job.

The Godot 3 code is preserved at tag `godot3-final`.

## 6. Open decisions

- **Minimum Godot version**: I recommend 4.8, the current release, to start; lower it later with `--min-version`. For example, `classdb_register_extension_class6` only exists since 4.7, so supporting 4.4 means layer 3 must also fall back to `…class4`.
- **Precision**: default to `float_64` (single precision, 64-bit OS). Support `double_*` only on request, since it needs a separate build of Godot.
- **Platforms**: Linux first. Windows needs the entry symbol exported from the DLL (GNAT usually handles this) and a `windows.*` line in `.gdextension`.
- **Hot reload** (`reloadable = true`): skip it for now. It needs instance state recreation callbacks.
