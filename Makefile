# make test                      generator tests, library build, engine smoke test
# make generate                  regenerate src/generated from api/$(GODOT)
# make update GODOT=4.9-stable   fetch a new release's API, regenerate, test
#
# GODOT_BINARY is the engine that runs the smoke test; it must be the release in GODOT or newer.

GODOT ?= 4.8-stable
GODOT_BINARY ?= godot
GPRBUILD ?= gprbuild -j0

.PHONY: test generate update generator-test build smoke fetch

test: generator-test build smoke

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
