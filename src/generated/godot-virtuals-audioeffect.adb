--  GENERATED from extension_api.json by tools/generate.py. DO NOT EDIT.
--  Regenerate with: make generate

with Godot.Runtime;
with System.Address_To_Access_Conversions;

package body Godot.Virtuals.AudioEffect is

   pragma Warnings (Off, "use clause for*");
   use type System.Address;
   pragma Warnings (On, "use clause for*");
   pragma Warnings (Off, "formal parameter*is not referenced");

   procedure Instantiate (Instance, Arguments, Result : System.Address) is
      package Conversions is new System.Address_To_Access_Conversions (Extended);
      Self : Extended renames Conversions.To_Pointer (Instance).all;
   begin
      if Callback = null then
         return;
      end if;
      declare
         Stored : System.Address with Import, Address => Result;
         Value  : constant Godot.AudioEffectInstance.AudioEffectInstance'Class := Callback (Self);
      begin
         Stored := Godot.Handle (Value);
         if Stored /= System.Null_Address then
            Runtime.Reference (Stored);  --  The engine takes this reference.
         end if;
      end;
   end Instantiate;

end Godot.Virtuals.AudioEffect;
