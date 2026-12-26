--  GENERATED from extension_api.json by tools/generate.py. DO NOT EDIT.
--  Regenerate with: make generate

with Interfaces;
with Godot.Registry;
with Godot.Runtime;
with System.Address_To_Access_Conversions;

package body Godot.Virtuals.ImageFormatLoaderExtension is

   pragma Warnings (Off, "use clause for*");
   use type Interfaces.Integer_64;
   use type Interfaces.Unsigned_8;
   use type System.Address;
   pragma Warnings (On, "use clause for*");
   pragma Warnings (Off, "formal parameter*is not referenced");

   procedure Get_Recognized_Extensions (Instance, Arguments, Result : System.Address) is
      package Conversions is new System.Address_To_Access_Conversions (Extended);
      Self : Extended renames Conversions.To_Pointer (Instance).all;
   begin
      if Callback = null then
         return;
      end if;
      Godot.Store (Result, Callback (Self));
   end Get_Recognized_Extensions;

   procedure Load_Image (Instance, Arguments, Result : System.Address) is
      package Conversions is new System.Address_To_Access_Conversions (Extended);
      Self : Extended renames Conversions.To_Pointer (Instance).all;
      Image_Value_Value : System.Address with Import, Address => Registry.Argument (Arguments, 1);
      Fileaccess_Value_Value : System.Address with Import, Address => Registry.Argument (Arguments, 2);
      Flags_Value : Interfaces.Integer_64 with Import, Address => Registry.Argument (Arguments, 3);
      Scale_Value : Long_Float with Import, Address => Registry.Argument (Arguments, 4);
   begin
      if Callback = null then
         return;
      end if;
      declare
         Stored : Interfaces.Integer_64 with Import, Address => Result;
         Value  : constant Godot.Global_Scope.Error := Callback (Self,
           Godot.Image.Image'Class (Runtime.Wrap (Image_Value_Value, Godot.Image.Image'Tag, Counted => True,
           Owned => False)), Godot.FileAccess.FileAccess'Class (Runtime.Wrap (Fileaccess_Value_Value,
           Godot.FileAccess.FileAccess'Tag, Counted => True, Owned => False)),
           Godot.ImageFormatLoader.LoaderFlags (Runtime.To_Unsigned_64 (Flags_Value)), Float (Scale_Value));
      begin
         Stored := Godot.Global_Scope.Error'Enum_Rep (Value);
      end;
   end Load_Image;

end Godot.Virtuals.ImageFormatLoaderExtension;
