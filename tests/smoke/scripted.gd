extends AdaScripted
## Drives the Ada class AdaScripted from GDScript; reports each check to Ada through its check method.


func _ready() -> void:
	check(speed == 42.0, "the scene file's speed reaches the Ada setter: %s" % speed)
	speed = 7.5
	check(speed == 7.5, "property set and read from GDScript")
	check(get_speed() == 7.5, "the getter is a method too")
	check(label == "ada", "a read-only property")
	check(has_method("add") and has_signal("pinged"), "ClassDB knows the methods and the signal")

	var typed: AdaScripted = self
	check(typed.add(2, 3) == 5, "a typed call of an Ada method")
	check(add(20, 3) == 23, "a call of an Ada method")
	check(call("add", 4, 6) == 10, "Object.call of an Ada method")
	check(echo("x") == "x" and echo(3) == 3 and echo(null) == null, "a Variant argument and result")

	var counter = make_counter()
	check(counter is RefCounted, "an object result")
	check(counter.get_reference_count() == 1, "an object result has one reference: %d" % counter.get_reference_count())
	var typed_counter: RefCounted = typed.make_counter()
	check(typed_counter.get_reference_count() == 1,
			"a typed object result has one reference: %d" % typed_counter.get_reference_count())

	var got: Array = []
	pinged.connect(func(count: int) -> void: got.append(count))
	pinged.emit(3)
	check(got == [3], "an Ada class's signal reaches a GDScript lambda")

	script_done()
