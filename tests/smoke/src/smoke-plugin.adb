with Godot.Global_Scope;

package body Smoke.Plugin is

   procedure Enter_Tree (Self : in out Plugin) is
      pragma Unreferenced (Self);
   begin
      Godot.Global_Scope.Print ("SMOKE EDITOR PLUGIN ENTERED");
   end Enter_Tree;

   procedure Register is
   begin
      Plugin_Class.Register;
      Plugin_Class.Add_Editor_Plugin;
   end Register;

end Smoke.Plugin;
