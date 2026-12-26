#!/usr/bin/env python3
"""Make a new Godot project with an Ada extension, ready to build and run.

    tools/new_project.py ../my_game [--godot 4.8]

writes ../my_game with a library project (my_game.gpr) withing this repository's godot_ada.gpr, the .gdextension,
an Ada class AdaMyGame (a Node2D with a method, a property and a signal), a scene and a GDScript that uses it, and
.godot/extension_list.cfg, which Godot 4.8 needs before the first start (it aborts on a first import that loads a
class from an extension). Then:

    cd ../my_game && gprbuild && godot --path .
"""

import argparse
import os
import re
import sys
from pathlib import Path

REPOSITORY = Path(__file__).resolve().parent.parent


def ada_name(snake):
    return "_".join(part.capitalize() for part in snake.split("_"))


def files(name, godot, library_project):
    package = ada_name(name)
    class_name = "Ada" + package.replace("_", "")
    gpr = ada_name(name)
    return {
        f"{name}.gpr": f'''with "{library_project}";

library project {gpr} is
   for Source_Dirs use ("src");
   for Object_Dir use "obj";
   for Library_Dir use "lib";
   for Library_Name use "{name}";
   for Library_Kind use "dynamic";
   for Library_Interface use ("{package}");
   for Library_Standalone use "encapsulated";
   for Create_Missing_Dirs use "True";

   package Compiler is
      for Default_Switches ("Ada") use ("-gnat2022", "-gnatwa", "-gnatwe", "-gnatyM120", "-O2", "-gnatn", "-g");
   end Compiler;
end {gpr};
''',
        f"{name}.gdextension": f'''[configuration]
entry_symbol = "godot_ada_init"
compatibility_minimum = "{godot}"
reloadable = true

[libraries]
linux.debug.x86_64 = "res://lib/lib{name}.so"
linux.release.x86_64 = "res://lib/lib{name}.so"
windows.debug.x86_64 = "res://lib/lib{name}.dll"
windows.release.x86_64 = "res://lib/lib{name}.dll"
''',
        ".godot/extension_list.cfg": f"res://{name}.gdextension\n",
        ".gitignore": "obj/\nlib/\n.godot/*\n!.godot/extension_list.cfg\n",
        "project.godot": f'''; Engine configuration file.

config_version=5

[application]

config/name="{package.replace("_", " ")}"
run/main_scene="res://main.tscn"
config/features=PackedStringArray("{godot}")
''',
        "main.tscn": f'''[gd_scene format=3]

[ext_resource type="Script" path="res://main.gd" id="1"]

[node name="Main" type="Node2D"]
script = ExtResource("1")

[node name="Mover" type="{class_name}" parent="."]
position = Vector2(100, 100)
''',
        "main.gd": f'''extends Node2D
## Drives the Ada class {class_name}. Run with "-- --check" to test it and quit.

@onready var mover: {class_name} = $Mover


func _ready() -> void:
	mover.turned.connect(func(laps: int) -> void: print("lap ", laps))
	if "--check" in OS.get_cmdline_user_args():
		_check()


func _check() -> void:
	mover.speed = 4.0
	var got: Array[int] = []
	mover.turned.connect(func(laps: int) -> void: got.append(laps))
	var start := mover.position
	mover.advance(1.0)
	if mover.position.distance_to(start + Vector2(4, 0)) > 0.001 or mover.describe() == "":
		printerr("CHECK FAIL: advance moved to %s" % mover.position)
		get_tree().quit(1)
		return
	mover.advance(1000.0)
	if got != [1]:
		printerr("CHECK FAIL: turned said %s" % [got])
		get_tree().quit(1)
		return
	print("CHECK PASS")
	get_tree().quit(0)
''',
        f"src/{name}.ads": f'''with Godot.Extension;

--  The library's interface unit: registers the classes when Godot loads the Scene level.
package {package} is

   procedure Initialize (Level : Godot.Extension.Initialization_Level);

   package Extension is new Godot.Extension.Library (Initialize'Access);

end {package};
''',
        f"src/{name}.adb": f'''with {package}.Mover;

package body {package} is

   procedure Initialize (Level : Godot.Extension.Initialization_Level) is
      use type Godot.Extension.Initialization_Level;
   begin
      if Level = Godot.Extension.Scene then
         Mover.Register;
      end if;
   end Initialize;

end {package};
''',
        f"src/{name}-mover.ads": f'''with Godot.Node2D;

--  {class_name}: a Node2D that moves right at speed pixels a second and wraps at 1000 pixels, saying so with
--  the turned signal.
private package {package}.Mover is

   type Mover is new Godot.Node2D.Node2D with record
      Speed : Long_Float := 100.0;
      Laps  : Long_Long_Integer := 0;
   end record;

   procedure Process (Self : in out Mover; Delta_Value : Long_Float);

   package Mover_Class is new Godot.Node2D.Extension (Mover, "{class_name}", Process => Process'Access);

   procedure Register renames Mover_Class.Register;

end {package}.Mover;
''',
        f"src/{name}-mover.adb": f'''with Godot.Global_Scope;

package body {package}.Mover is

   use Godot;

   WIDTH : constant := 1000.0;

   package Turned is new Mover_Class.Signal_1 (Long_Long_Integer, "turned", "laps");

   --  advance (seconds: float): move as Process does, by hand.
   procedure Advance (Self : in out Mover; Seconds : Long_Float) is
      Where : Vector2 := Self.Get_Position;
   begin
      Where.X := Where.X + Float (Self.Speed * Seconds);
      if Where.X > WIDTH then
         Where.X := Where.X - WIDTH * Float'Floor (Where.X / WIDTH);
         Self.Laps := Self.Laps + 1;
         Turned.Emit (Self, Self.Laps);
      end if;
      Self.Set_Position (Where);
   end Advance;

   package Advance_Method is new Mover_Class.Procedure_1 (Long_Float, Advance, "advance", "seconds")
     with Unreferenced;

   procedure Process (Self : in out Mover; Delta_Value : Long_Float) is
   begin
      Advance (Self, Delta_Value);
   end Process;

   --  describe () -> String
   function Describe (Self : in out Mover) return String is
     ("at" & Self.Get_Position.X'Image & ", lap" & Self.Laps'Image);

   package Describe_Method is new Mover_Class.Function_0 (String, Describe, "describe") with Unreferenced;

   --  speed: pixels a second.
   function Speed_Of (Self : Mover) return Long_Float is (Self.Speed);

   procedure Set_Speed (Self : in out Mover; Value : Long_Float) is
   begin
      Self.Speed := Value;
   end Set_Speed;

   package Speed_Property is new Mover_Class.Property
     (Long_Float, Speed_Of, Set_Speed, "speed", Global_Scope.PROPERTY_HINT_RANGE, "0,1000,1") with Unreferenced;

end {package}.Mover;
''',
    }


def main():
    parser = argparse.ArgumentParser(description=__doc__.splitlines()[0])
    parser.add_argument("path", help="the new project's directory; its name names the library and the Ada package")
    parser.add_argument("--godot", default="4.8", help="the oldest Godot release it runs on (default 4.8)")
    options = parser.parse_args()
    target = Path(options.path).resolve()
    name = target.name.lower().replace("-", "_")
    if not re.fullmatch(r"[a-z][a-z0-9]*(_[a-z0-9]+)*", name):
        sys.exit(f"{target.name}: the name must be a valid Ada identifier, such as my_game")
    if target.exists() and any(target.iterdir()):
        sys.exit(f"{target} is not empty")
    library_project = os.path.relpath(REPOSITORY / "godot_ada.gpr", target)
    for relative, text in files(name, options.godot, library_project).items():
        path = target / relative
        path.parent.mkdir(parents=True, exist_ok=True)
        path.write_text(text)
    print(f"Made {target}. Build and run it with:\n\n    cd {target} && gprbuild && godot --path .\n")


if __name__ == "__main__":
    main()
