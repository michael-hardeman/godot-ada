--  GENERATED from extension_api.json by tools/generate.py. DO NOT EDIT.
--  Regenerate with: make generate

with Godot.FileAccess;
with Godot.Image;
with Godot.Runtime;
with Godot.Virtuals;
with Interfaces;
with System;
with Godot.Virtuals.ImageFormatLoaderExtension;

package body Godot.ImageFormatLoaderExtension is

   pragma Warnings (Off, "use clause for type*");
   use type Interfaces.Integer_64;
   use type Interfaces.Unsigned_8;
   pragma Warnings (On, "use clause for type*");

   function Make (Handle : System.Address; Counted : Boolean) return Godot.Wrapper'Class is
   begin
      return Result : Godot.ImageFormatLoaderExtension.ImageFormatLoaderExtension do
         Godot.Wrapper (Result).Handle := Handle;
         Godot.Wrapper (Result).Counted := Counted;
      end return;
   end Make;

   function Create return ImageFormatLoaderExtension'Class is
   begin
      return ImageFormatLoaderExtension'Class (Runtime.Construct_Object ("ImageFormatLoaderExtension",
        ImageFormatLoaderExtension'Tag));
   end Create;

   Add_Format_Loader_Bind : Runtime.Method_Cache;

   procedure Add_Format_Loader (Self : Godot.ImageFormatLoaderExtension.ImageFormatLoaderExtension) is
   begin
      Runtime.Call (Add_Format_Loader_Bind, "ImageFormatLoaderExtension", "add_format_loader", 3218959716,
         Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, System.Null_Address);
   end Add_Format_Loader;

   Remove_Format_Loader_Bind : Runtime.Method_Cache;

   procedure Remove_Format_Loader (Self : Godot.ImageFormatLoaderExtension.ImageFormatLoaderExtension) is
   begin
      Runtime.Call (Remove_Format_Loader_Bind, "ImageFormatLoaderExtension", "remove_format_loader", 3218959716,
         Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, System.Null_Address);
   end Remove_Format_Loader;

   package body Extension is

      pragma Warnings (Off, "*is not modified, could be declared constant");
      Get_Recognized_Extensions_Callback :
        access function
          (Self : in out Extended)
          return Godot.PackedStringArray := Get_Recognized_Extensions;
      procedure Get_Recognized_Extensions_Thunk
        is new Godot.Virtuals.ImageFormatLoaderExtension.Get_Recognized_Extensions
          (Extended, Get_Recognized_Extensions_Callback);
      Load_Image_Callback :
        access function
          (Self             : in out Extended;
           Image_Value      : Godot.Image.Image'Class;
           Fileaccess_Value : Godot.FileAccess.FileAccess'Class;
           Flags            : Godot.ImageFormatLoader.LoaderFlags;
           Scale            : Float)
          return Godot.Global_Scope.Error := Load_Image;
      procedure Load_Image_Thunk
        is new Godot.Virtuals.ImageFormatLoaderExtension.Load_Image
          (Extended, Load_Image_Callback);
      pragma Warnings (On, "*is not modified, could be declared constant");

      procedure Register is
      begin
         Shared.Start_Class;
         if Get_Recognized_Extensions /= null then
            Shared.Add_Virtual ("_get_recognized_extensions", Get_Recognized_Extensions_Thunk'Unrestricted_Access);
         end if;
         if Load_Image /= null then
            Shared.Add_Virtual ("_load_image", Load_Image_Thunk'Unrestricted_Access);
         end if;
         Shared.Finish_Class;
      end Register;

   end Extension;

   procedure Register is
   begin
      Runtime.Register_Class ("ImageFormatLoaderExtension",
        Godot.ImageFormatLoaderExtension.ImageFormatLoaderExtension'Tag, Make'Access, Counted => True);
   end Register;

begin
   Register;
end Godot.ImageFormatLoaderExtension;
