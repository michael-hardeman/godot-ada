--  GENERATED from extension_api.json by tools/generate.py. DO NOT EDIT.
--  Regenerate with: make generate

with Interfaces;
with Godot.Runtime;
with System.Address_To_Access_Conversions;

package body Godot.Virtuals.OpenXRSpatialCapabilityConfigurationBaseHeader is

   pragma Warnings (Off, "use clause for*");
   use type Interfaces.Integer_64;
   use type Interfaces.Unsigned_8;
   use type System.Address;
   pragma Warnings (On, "use clause for*");
   pragma Warnings (Off, "formal parameter*is not referenced");

   procedure Has_Valid_Configuration (Instance, Arguments, Result : System.Address) is
      package Conversions is new System.Address_To_Access_Conversions (Extended);
      Self : Extended renames Conversions.To_Pointer (Instance).all;
   begin
      if Callback = null then
         return;
      end if;
      declare
         Stored : Interfaces.Unsigned_8 with Import, Address => Result;
         Value  : constant Boolean := Callback (Self);
      begin
         Stored := Boolean'Pos (Value);
      end;
   end Has_Valid_Configuration;

   procedure Get_Configuration (Instance, Arguments, Result : System.Address) is
      package Conversions is new System.Address_To_Access_Conversions (Extended);
      Self : Extended renames Conversions.To_Pointer (Instance).all;
   begin
      if Callback = null then
         return;
      end if;
      declare
         Stored : Interfaces.Integer_64 with Import, Address => Result;
         Value  : constant Interfaces.Unsigned_64 := Callback (Self);
      begin
         Stored := Runtime.To_Integer_64 (Value);
      end;
   end Get_Configuration;

end Godot.Virtuals.OpenXRSpatialCapabilityConfigurationBaseHeader;
