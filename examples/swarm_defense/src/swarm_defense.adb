with Swarm_Defense.Swarm;

package body Swarm_Defense is

   procedure Initialize (Level : Godot.Extension.Initialization_Level) is
      use type Godot.Extension.Initialization_Level;
   begin
      if Level = Godot.Extension.Scene then
         Swarm.Register;
      end if;
   end Initialize;

end Swarm_Defense;
