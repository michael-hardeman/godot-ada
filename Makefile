# make test                      generator tests, library build, engine smoke test
# make generate                  regenerate src/generated from api/$(GODOT)
# make update GODOT=4.9-stable   fetch a new release's API, regenerate, test
# make examples                  build the example games and run their headless self-tests
# make leaks                     smoke test under LeakSanitizer: fails on any leak, Ada's or the engine's
#
# GODOT_BINARY is the engine that runs the smoke test; it must be the release in GODOT or newer.

GODOT ?= 4.8-stable
GODOT_BINARY ?= godot
GPRBUILD ?= gprbuild -j0
LSAN ?= $(shell gcc -print-file-name=liblsan.so)

EXAMPLES = falling_sand swarm_defense delve colony

.PHONY: test generate update generator-test build smoke leaks fetch examples $(EXAMPLES)

test: generator-test build smoke examples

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

# Without .godot/extension_list.cfg Godot does not load the extension. The editor writes it on a project's first
# import, but Godot 4.8 aborts in that first import when an extension registers a class, so write it here.
smoke: build
	$(GPRBUILD) -P tests/smoke/smoke.gpr
	mkdir -p tests/smoke/.godot && echo "res://smoke.gdextension" > tests/smoke/.godot/extension_list.cfg
	cd tests/smoke && $(GODOT_BINARY) --headless --path . > smoke.log 2>&1; status=$$?; cat smoke.log; \
		grep -q "^SMOKE PASS$$" smoke.log && [ $$status -eq 0 ]

examples: $(EXAMPLES)

# Each example runs its own check with -- --selftest and prints EXAMPLE PASS.
$(EXAMPLES): build
	$(GPRBUILD) -P examples/$@/$@.gpr
	mkdir -p examples/$@/.godot && echo "res://$@.gdextension" > examples/$@/.godot/extension_list.cfg
	cd examples/$@ && $(GODOT_BINARY) --headless --path . -- --selftest > selftest.log 2>&1; status=$$?; \
		cat selftest.log; grep -q "^EXAMPLE PASS$$" selftest.log && [ $$status -eq 0 ]

# The library is preloaded too, so it stays mapped after Godot unloads it and the report can name its frames.
# gprbuild does not relink for a changed scenario: remove the library first, and again for the normal build after.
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
