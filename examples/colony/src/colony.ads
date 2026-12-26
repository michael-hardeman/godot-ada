with Godot.Extension;

--  The library's interface unit: registers AdaColony when Godot loads the Scene level.
package Colony is

   procedure Initialize (Level : Godot.Extension.Initialization_Level);

   package Extension is new Godot.Extension.Library (Initialize'Access);

end Colony;
