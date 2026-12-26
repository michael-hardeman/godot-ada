--  GENERATED from extension_api.json by tools/generate.py. DO NOT EDIT.
--  Regenerate with: make generate

with System.Address_To_Access_Conversions;

package body Godot.Virtuals.VisualInstance3D is

   pragma Warnings (Off, "use clause for*");
   use type System.Address;
   pragma Warnings (On, "use clause for*");
   pragma Warnings (Off, "formal parameter*is not referenced");

   procedure Get_Aabb (Instance, Arguments, Result : System.Address) is
      package Conversions is new System.Address_To_Access_Conversions (Extended);
      Self : Extended renames Conversions.To_Pointer (Instance).all;
   begin
      if Callback = null then
         return;
      end if;
      declare
         Stored : Godot.AABB with Import, Address => Result;
         Value  : constant Godot.AABB := Callback (Self);
      begin
         Stored := Value;
      end;
   end Get_Aabb;

end Godot.Virtuals.VisualInstance3D;
