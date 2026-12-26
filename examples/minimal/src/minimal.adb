with Godot.Global_Scope;

package body Minimal is

   procedure Initialize (Level : Godot.Extension.Initialization_Level) is
   begin
      Godot.Global_Scope.Print ("Hello from Ada at level " & Level'Image);
   end Initialize;

end Minimal;
