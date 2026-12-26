@tool
extends EditorPlugin

# Make an instance of the Ada class, then three times: change its source, rebuild, reload the extension in place.
# Each time the live instance must run the new code and keep its property value.

var failed := false


func _enter_tree() -> void:
	_run.call_deferred()


func expect(ok: bool, what: String) -> void:
	if not ok:
		failed = true
		print("RELOAD FAIL: ", what)


func _run() -> void:
	await get_tree().create_timer(1.0).timeout
	var mover: Object = ClassDB.instantiate("AdaReloadCheck")
	expect(mover != null and mover.has_method("describe"), "no instance to reload")
	if failed:
		get_tree().quit(1)
		return
	mover.set("speed", 7.0)
	var first: String = mover.call("describe")
	expect(first.begins_with("at "), "before reloading, describe said " + first)
	for version: String in ["v2", "v3", "v4"]:
		var output: Array = []
		var built: int = OS.execute("./rebuild.sh", [version], output, true)
		expect(built == 0, "rebuild to " + version + " failed: " + str(output))
		var status: int = GDExtensionManager.reload_extension("res://reload_check.gdextension")
		expect(status == GDExtensionManager.LOAD_STATUS_OK, "reload to " + version + " gave status " + str(status))
		await get_tree().create_timer(0.5).timeout
		var said: String = mover.call("describe")
		expect(said.begins_with(version + " at "), "after reloading " + version + ", describe said " + said)
		var speed: float = mover.get("speed")
		expect(speed == 7.0, "after reloading " + version + ", speed is " + str(speed))
	var fresh: Object = ClassDB.instantiate("AdaReloadCheck")
	var fresh_said: String = fresh.call("describe")
	expect(fresh_said.begins_with("v4 at "), "a new instance said " + fresh_said)
	mover.free()
	fresh.free()
	print("RELOAD FAIL" if failed else "RELOAD PASS")
	get_tree().quit(1 if failed else 0)
