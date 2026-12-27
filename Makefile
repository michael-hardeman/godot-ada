# make test                      generator tests, library build, engine smoke test
# make generate                  regenerate src/generated from api/$(GODOT)
# make update GODOT=4.9-stable   fetch a new release's API, regenerate, test
# make math                      the value types' math, run with no engine loaded
# make examples                  build the example games and run their headless self-tests
# make scaffold                  make a project with tools/new_project.py, build it and run its check
# make leaks                     smoke test under LeakSanitizer: fails on any leak, Ada's or the engine's
# make windows                   cross-build the smoke test and examples for Windows, run them under wine
#
# GODOT_BINARY is the engine that runs the smoke test; it must be the release in GODOT or newer.

GODOT ?= 4.8-stable
GODOT_BINARY ?= godot
# A run that has not finished in this many seconds has hung (a script that cannot load its class waits forever).
GODOT_TIMEOUT ?= 600
GPRBUILD ?= gprbuild -j0
LSAN ?= $(shell gcc -print-file-name=liblsan.so)

EXAMPLES = falling_sand swarm_defense delve colony switchback

.PHONY: test generate update generator-test build math smoke scaffold reload leaks windows fetch examples $(EXAMPLES)

test: generator-test build math smoke scaffold reload examples

generate:
	python3 tools/generate.py api/$(GODOT)

fetch:
	tools/fetch_api.sh $(GODOT)

update: fetch generate test

generator-test:
	GODOT=$(GODOT) python3 tools/test_gen.py

build:
	$(GPRBUILD) -P godot_ada.gpr
	$(GPRBUILD) -P examples/minimal/minimal.gpr

# The value types' math with no engine loaded: a program, linked with the library.
math: build
	$(GPRBUILD) -P tests/math/math_check.gpr
	tests/math/obj/math_check

# Without .godot/extension_list.cfg Godot does not load the extension. The editor writes it on a project's first
# import, but Godot 4.8 aborts in that first import when an extension registers a class, so write it here.
smoke: build
	$(GPRBUILD) -P tests/smoke/smoke.gpr
	mkdir -p tests/smoke/.godot && echo "res://smoke.gdextension" > tests/smoke/.godot/extension_list.cfg
	cd tests/smoke && timeout $(GODOT_TIMEOUT) $(GODOT_BINARY) --headless --path . > smoke.log 2>&1; status=$$?; cat smoke.log; \
		grep -q "^SMOKE PASS$$" smoke.log && [ $$status -eq 0 ]
	@# The editor: the Ada editor plugin must enter, and no Ada code may raise.
	cd tests/smoke && timeout $(GODOT_TIMEOUT) $(GODOT_BINARY) --headless --editor --quit-after 100 --path . \
		> editor.log 2>&1; status=$$?; cat editor.log; grep -q "^SMOKE EDITOR PLUGIN ENTERED$$" editor.log \
		&& ! grep "raised" editor.log && [ $$status -eq 0 ]

# A new project from tools/new_project.py, in a scratch directory: it must build and pass its own check.
scaffold: build
	dir=$$(mktemp -d)/scaffold_check && python3 tools/new_project.py $$dir > /dev/null \
		&& $(GPRBUILD) -q -P $$dir/scaffold_check.gpr \
		&& cd $$dir && timeout $(GODOT_TIMEOUT) $(GODOT_BINARY) --headless --path . -- --check > check.log 2>&1; status=$$?; \
		cat $$dir/check.log; grep -q "^CHECK PASS$$" $$dir/check.log && [ $$status -eq 0 ] && rm -rf $$(dirname $$dir)

examples: $(EXAMPLES)

# Each example runs its own check with -- --selftest and prints EXAMPLE PASS.
$(EXAMPLES): build
	$(GPRBUILD) -P examples/$@/$@.gpr
	mkdir -p examples/$@/.godot && echo "res://$@.gdextension" > examples/$@/.godot/extension_list.cfg
	@# Import the assets first (models need it; it is quick when nothing changed).
	cd examples/$@ && timeout $(GODOT_TIMEOUT) $(GODOT_BINARY) --headless --import --path . > import.log 2>&1
	cd examples/$@ && timeout $(GODOT_TIMEOUT) $(GODOT_BINARY) --headless --path . -- --selftest > selftest.log 2>&1; status=$$?; \
		cat selftest.log; grep -q "^EXAMPLE PASS$$" selftest.log && [ $$status -eq 0 ]
	@# The editor reads every property of a new object, before Ready; none may raise.
	cd examples/$@ && timeout $(GODOT_TIMEOUT) $(GODOT_BINARY) --headless --editor --quit-after 200 --path . \
		> editor.log 2>&1; status=$$?; ! grep "raised" editor.log && [ $$status -eq 0 ]

# The library is preloaded too, so it stays mapped after Godot unloads it and the report can name its frames.
# gprbuild does not relink for a changed scenario: remove the library first, and again for the normal build after.
# Hot reload, in a headless editor: scaffold a project, make its class run in the editor, then let
# tests/reload's editor plugin rebuild and reload the library three times.
reload: build
	dir=$$(mktemp -d)/reload_check && python3 tools/new_project.py $$dir > /dev/null \
		&& cp -r tests/reload/addons tests/reload/rebuild.sh $$dir \
		&& sed -i 's/Extension (Mover, "\([A-Za-z]*\)",/Extension\n     (Mover, "\1", Runs_In_Editor => True,/' \
			$$dir/src/reload_check-mover.ads \
		&& grep -q "Runs_In_Editor => True" $$dir/src/reload_check-mover.ads \
		&& printf '\n[editor_plugins]\n\nenabled=PackedStringArray("res://addons/reload_check/plugin.cfg")\n' \
			>> $$dir/project.godot \
		&& $(GPRBUILD) -q -P $$dir/reload_check.gpr \
		&& cd $$dir && timeout $(GODOT_TIMEOUT) $(GODOT_BINARY) --headless --editor --path . > reload.log 2>&1; \
		status=$$?; grep -v "^\[" $$dir/reload.log; \
		grep -q "^RELOAD PASS$$" $$dir/reload.log && [ $$status -eq 0 ] && rm -rf $$(dirname $$dir)

windows:
	GODOT_TIMEOUT=$(GODOT_TIMEOUT) tools/windows_check.sh $(GODOT)

leaks: build
	rm -f tests/smoke/lib/libsmoke.so*
	$(GPRBUILD) -P tests/smoke/smoke.gpr -XSMOKE_LEAK_CHECK=yes
	mkdir -p tests/smoke/.godot && echo "res://smoke.gdextension" > tests/smoke/.godot/extension_list.cfg
	cd tests/smoke && LD_PRELOAD="$(LSAN):$$PWD/lib/libsmoke.so" \
		LSAN_OPTIONS=fast_unwind_on_malloc=0:malloc_context_size=16 \
		$(GODOT_BINARY) --headless --path . > leaks.log 2>&1; status=$$?; \
		grep -E "^SMOKE|SUMMARY: LeakSanitizer" leaks.log; \
		grep -q "^SMOKE PASS$$" leaks.log && [ $$status -eq 0 ] && ! grep -q "leak of" leaks.log \
		|| { echo "LEAKS: see tests/smoke/leaks.log"; rm -f lib/libsmoke.so*; exit 1; }
	rm -f tests/smoke/lib/libsmoke.so*
	$(GPRBUILD) -P tests/smoke/smoke.gpr
