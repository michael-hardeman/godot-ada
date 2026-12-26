with Colony.Node;

package body Colony is

   procedure Initialize (Level : Godot.Extension.Initialization_Level) is
      use type Godot.Extension.Initialization_Level;
   begin
      if Level = Godot.Extension.Scene then
         Node.Register;
      end if;
   end Initialize;

end Colony;
