--  GENERATED from extension_api.json by tools/generate.py. DO NOT EDIT.
--  Regenerate with: make generate

with Interfaces;
with Godot.Registry;
with System.Address_To_Access_Conversions;

package body Godot.Virtuals.AnimationNodeExtension is

   pragma Warnings (Off, "use clause for*");
   use type Interfaces.Integer_64;
   use type Interfaces.Unsigned_8;
   use type System.Address;
   pragma Warnings (On, "use clause for*");
   pragma Warnings (Off, "formal parameter*is not referenced");

   procedure Process_Animation_Node (Instance, Arguments, Result : System.Address) is
      package Conversions is new System.Address_To_Access_Conversions (Extended);
      Self : Extended renames Conversions.To_Pointer (Instance).all;
      Test_Only_Value : Interfaces.Unsigned_8 with Import, Address => Registry.Argument (Arguments, 2);
   begin
      if Callback = null then
         return;
      end if;
      Godot.Store (Result, Callback (Self, Godot.PackedFloat64Array_At (Registry.Argument (Arguments, 1)),
        Test_Only_Value /= 0));
   end Process_Animation_Node;

end Godot.Virtuals.AnimationNodeExtension;
