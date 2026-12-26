with Godot.Extension;

--  Exercises the bindings inside a running engine. Prints SMOKE PASS, or SMOKE FAIL lines, at the Scene level.
package Smoke is

   procedure Initialize (Level : Godot.Extension.Initialization_Level);

   package Extension is new Godot.Extension.Library (Initialize'Access);

private

   procedure Check (Condition : Boolean; What : String);

   --  Print the result, SMOKE PASS or how many checks failed, and return the process exit code.
   function Finish return Integer;

   --  Checks that need the scene tree running (Controls need the theme system): called from AdaMover's Ready.
   procedure Defaults;

end Smoke;
