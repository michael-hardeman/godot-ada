with Delve.Screen;

package body Delve is

   procedure Initialize (Level : Godot.Extension.Initialization_Level) is
      use type Godot.Extension.Initialization_Level;
   begin
      if Level = Godot.Extension.Scene then
         Screen.Register;
      end if;
   end Initialize;

end Delve;
