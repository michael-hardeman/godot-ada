with Falling_Sand.Sandbox;

package body Falling_Sand is

   procedure Initialize (Level : Godot.Extension.Initialization_Level) is
      use type Godot.Extension.Initialization_Level;
   begin
      if Level = Godot.Extension.Scene then
         Sandbox.Register;
      end if;
   end Initialize;

end Falling_Sand;
