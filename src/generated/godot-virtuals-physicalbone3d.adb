--  GENERATED from extension_api.json by tools/generate.py. DO NOT EDIT.
--  Regenerate with: make generate

with Godot.Registry;
with Godot.Runtime;
with System.Address_To_Access_Conversions;

package body Godot.Virtuals.PhysicalBone3D is

   pragma Warnings (Off, "use clause for*");
   use type System.Address;
   pragma Warnings (On, "use clause for*");
   pragma Warnings (Off, "formal parameter*is not referenced");

   procedure Integrate_Forces (Instance, Arguments, Result : System.Address) is
      package Conversions is new System.Address_To_Access_Conversions (Extended);
      Self : Extended renames Conversions.To_Pointer (Instance).all;
      State_Value : System.Address with Import, Address => Registry.Argument (Arguments, 1);
   begin
      if Callback = null then
         return;
      end if;
      Callback (Self, Godot.PhysicsDirectBodyState3D.PhysicsDirectBodyState3D'Class (Runtime.Wrap (State_Value,
        Godot.PhysicsDirectBodyState3D.PhysicsDirectBodyState3D'Tag, Counted => False, Owned => False)));
   end Integrate_Forces;

end Godot.Virtuals.PhysicalBone3D;
