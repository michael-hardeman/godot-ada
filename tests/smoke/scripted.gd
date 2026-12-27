extends AdaScripted
## Drives the Ada class AdaScripted from GDScript; reports each check to Ada through its check method.

var on_bumped_counts: Array[int] = []


# Overrides of the Ada class's script methods.
func _on_bumped(count: int) -> void:
	on_bumped_counts.append(count)


func _scaled(value: int) -> int:
	return value * 3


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

	check(greet("Ada") == "Hello Ada!", "a default argument value: %s" % greet("Ada"))
	check(greet("Ada", "?") == "Hello Ada?", "a default argument given")
	check(typed.greet("Ada") == "Hello Ada!", "a typed call leaving out a default")
	check(AdaScripted.make_name() == "n7" and AdaScripted.make_name(3) == "n3", "a static method, with a default")

	check(health == 10, "a typed property's initial value")
	health = 25
	check(health == 25 and typed.get_health() == 25, "a typed property set from GDScript")
	check(scale(2.0, 3.5) == 7.0 and typed.scale(2, 4) == 8.0, "a typed method of two arguments")
	bump()
	typed.bump()
	check(bumps() == 2, "typed methods of no arguments")
	remember("dog")
	check(recall("a ") == "a dog" and typed.recall("") == "dog", "typed String and GString arguments and results")
	forget("dog", 1)
	check(recall("") == "", "a typed procedure of two arguments")

	check(place(3, 4, "at") == "at 3 4", "a typed method of three arguments: %s" % place(3, 4, "at"))
	var saved_speed := speed
	store_sum(1.0, 2.0, 3.0, 4.5)
	check(speed == 10.5, "a typed procedure of four arguments")
	speed = saved_speed
	check(name_of(self) == name and typed.name_of(self) == name, "a typed engine-object argument")

	var bumped_with: Array[int] = []
	bumped.connect(func(count: int) -> void: bumped_with.append(count))
	bump()
	check(bumped_with == [3], "a typed signal emitted from Ada: %s" % [bumped_with])
	check(bump_count == 3, "a typed read-only property")
	for property in get_property_list():
		if property["name"] == "bump_count":
			check(property["usage"] & PROPERTY_USAGE_READ_ONLY != 0, "a read-only property is read-only in the editor")
			check(property["type"] == TYPE_INT, "a typed property's Variant type is inferred")
	var arguments: Array = []
	for method in get_method_list():
		if method["name"] == "place":
			for argument in method["args"]:
				arguments.append([argument["name"], argument["type"]])
	check(arguments == [["x", TYPE_INT], ["y", TYPE_INT], ["label", TYPE_STRING]],
			"typed arguments' names and types: %s" % [arguments])

	check(on_bumped_counts == [1, 2, 3], "Ada calls the script's override of a script method: %s" % [on_bumped_counts])
	check(scaled_by_script(4) == 12 and overrides_scaled(), "a script function's override and its result")
	var plain := AdaScripted.new()
	check(plain.scaled_by_script(4) == -1 and not plain.overrides_scaled(), "the default where no script overrides")
	plain.free()
	var virtual_flags := -1
	for method in ClassDB.class_get_method_list("AdaScripted", true):
		if method["name"] == "_on_bumped":
			virtual_flags = method["flags"]
	check(virtual_flags != -1 and virtual_flags & METHOD_FLAG_VIRTUAL != 0, "a script method is virtual in ClassDB")

	check(AdaScripted.MODE_SLOW == 0 and AdaScripted.MODE_FAST == 1 and AdaScripted.MODE_TURBO == 5,
			"an Ada enum's literals are class constants, with their representation values")
	var modes := ClassDB.class_get_enum_constants("AdaScripted", "Mode")
	check(modes == PackedStringArray(["MODE_SLOW", "MODE_FAST", "MODE_TURBO"]), "the constants make the enum Mode: %s" % [modes])
	check(mode == AdaScripted.MODE_SLOW, "an enum property's initial value")
	mode = AdaScripted.MODE_TURBO
	check(mode == 5, "an enum property set from GDScript")

	var names: Array[String] = []
	var groups := {}
	var usages := {}
	var hints := {}
	for property in get_property_list():
		names.append(property["name"])
		usages[property["name"]] = property["usage"]
		hints[property["name"]] = property["hint_string"]
		if property["usage"] & (PROPERTY_USAGE_GROUP | PROPERTY_USAGE_SUBGROUP):
			groups[property["name"]] = property["usage"] & (PROPERTY_USAGE_GROUP | PROPERTY_USAGE_SUBGROUP)
	check(groups.get("Stats") == PROPERTY_USAGE_GROUP and groups.get("Counters") == PROPERTY_USAGE_SUBGROUP,
			"a group and a subgroup: %s" % [groups])
	check(names.find("Stats") < names.find("health") and names.find("health") < names.find("Counters")
			and names.find("Counters") < names.find("bump_count"), "groups come before their properties: %s" % [names])
	check(hints.get("mode") == "MODE_SLOW:0,MODE_FAST:1,MODE_TURBO:5", "an enum property's hint: %s" % hints.get("mode"))
	check(usages.get("label", 0) & PROPERTY_USAGE_READ_ONLY != 0, "Validate_Property makes label read-only")
	check(usages.get("speed", 0) & PROPERTY_USAGE_READ_ONLY == 0, "and leaves the others")

	check(str(self) == "AdaScripted(health 25)", "the class's text for str: %s" % str(self))
	check(property_can_revert("health") and property_get_revert("health") == 10, "health reverts to 10")
	check(not property_can_revert("speed"), "speed has no revert value")

	check("extra" in names, "a dynamic property is listed")
	set("extra", 9)
	check(get("extra") == 9, "a dynamic property set and read")
	set("no_such", 1)
	check(get("no_such") == null, "a name that is not a property stays unknown")

	check(get("drag") == 0.25, "a property added through a ready-made Typed instance")
	set("drag", 0.5)
	check(call("get_drag") == 0.5, "a Typed property set by name is read by its getter")
	check(get("motto") == "health 25" and not ClassDB.class_has_method("AdaScripted", "set_motto"),
			"a read-only Typed property: %s" % get("motto"))
	for property in get_property_list():
		if property["name"] == "drag":
			check(property["type"] == TYPE_FLOAT and property["hint"] == PROPERTY_HINT_RANGE
					and property["hint_string"] == "0,1", "a Typed property's type and hint: %s" % property)
	check("drag" in names, "a Typed property is listed")
	check("boost_mode_slow" in names and "boost_mode_turbo" in names, "the indexed properties are listed")
	set("boost_mode_turbo", 2.5)
	check(call("get_boost", 5) == 2.5 and get("boost_mode_fast") == 0.0,
			"an indexed property set by name is read by its getter, with the enum's representation as index")
	call("set_boost", 1, 4.0)
	check(get("boost_mode_fast") == 4.0, "an indexed property set by its setter is read by name")
	check(ClassDB.class_get_property_getter("AdaScripted", "boost_mode_turbo") == &"get_boost",
			"the indexed properties share one getter")
	check(call("get_boost", 2) == null, "an index that names no property is refused")

	var shape: Object = load("res://shape.gd").new()
	check(shape != null and shape.describe() == "a shape of 4 sides", "a script extending a virtual Ada class")
	check(not ClassDB.can_instantiate("AdaBase") and ClassDB.is_class_enabled("AdaBase"),
			"an abstract class is registered but cannot be instantiated")

	script_done()
