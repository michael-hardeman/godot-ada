with Switchback.Race;

package body Switchback is

   procedure Initialize (Level : Godot.Extension.Initialization_Level) is
      use type Godot.Extension.Initialization_Level;
   begin
      if Level = Godot.Extension.Scene then
         Race.Register;
      end if;
   end Initialize;

end Switchback;
