--  GENERATED from extension_api.json by tools/generate.py. DO NOT EDIT.
--  Regenerate with: make generate

with Interfaces;
with Godot.Registry;
with Godot.Runtime;
with System.Address_To_Access_Conversions;

package body Godot.Virtuals.AnimationMixer is

   pragma Warnings (Off, "use clause for*");
   use type Interfaces.Integer_64;
   use type Interfaces.Unsigned_8;
   use type System.Address;
   pragma Warnings (On, "use clause for*");
   pragma Warnings (Off, "formal parameter*is not referenced");

   procedure Post_Process_Key_Value (Instance, Arguments, Result : System.Address) is
      package Conversions is new System.Address_To_Access_Conversions (Extended);
      Self : Extended renames Conversions.To_Pointer (Instance).all;
      Animation_Value_Value : System.Address with Import, Address => Registry.Argument (Arguments, 1);
      Track_Value : Interfaces.Integer_64 with Import, Address => Registry.Argument (Arguments, 2);
      Object_Id_Value : Interfaces.Integer_64 with Import, Address => Registry.Argument (Arguments, 4);
      Object_Sub_Idx_Value : Interfaces.Integer_64 with Import, Address => Registry.Argument (Arguments, 5);
   begin
      if Callback = null then
         return;
      end if;
      Godot.Store (Result, Callback (Self, Godot.Animation.Animation'Class (Runtime.Wrap (Animation_Value_Value,
        Godot.Animation.Animation'Tag, Counted => True, Owned => False)), Integer (Track_Value),
        Godot.Variant_At (Registry.Argument (Arguments, 3)), Runtime.To_Unsigned_64 (Object_Id_Value),
        Integer (Object_Sub_Idx_Value)));
   end Post_Process_Key_Value;

end Godot.Virtuals.AnimationMixer;
