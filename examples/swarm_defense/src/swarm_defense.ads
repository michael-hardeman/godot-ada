with Godot.Extension;

--  The library's interface unit: registers AdaSwarm when Godot loads the Scene level.
package Swarm_Defense is

   procedure Initialize (Level : Godot.Extension.Initialization_Level);

   package Extension is new Godot.Extension.Library (Initialize'Access);

end Swarm_Defense;
