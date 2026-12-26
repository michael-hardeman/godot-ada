with Godot.Extension;

--  The library's interface unit: registers AdaDelve when Godot loads the Scene level. The game itself is in the
--  child packages, pure Ada that knows nothing of Godot.
package Delve is

   procedure Initialize (Level : Godot.Extension.Initialization_Level);

   package Extension is new Godot.Extension.Library (Initialize'Access);

end Delve;
