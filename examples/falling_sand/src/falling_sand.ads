with Godot.Extension;

--  The library's interface unit: registers AdaSandbox when Godot loads the Scene level.
package Falling_Sand is

   procedure Initialize (Level : Godot.Extension.Initialization_Level);

   package Extension is new Godot.Extension.Library (Initialize'Access);

end Falling_Sand;
