--  GENERATED from extension_api.json by tools/generate.py. DO NOT EDIT.
--  Regenerate with: make generate

with Godot.FileAccess;
with Godot.Image;
with Godot.Runtime;
with Godot.Virtuals;
with Interfaces;
with System;
with Ada.Unchecked_Deallocation;
with System.Address_To_Access_Conversions;
with Godot.Registry;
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
        ImageFormatLoaderExtension'Tag, Counted => True));
   end Create;

   Add_Format_Loader_Bind : Runtime.Method_Cache;

   procedure Add_Format_Loader (Self : Godot.ImageFormatLoaderExtension.ImageFormatLoaderExtension) is
   begin
      Runtime.Call (Add_Format_Loader_Bind, "ImageFormatLoaderExtension", "add_format_loader", 3218959716,
         Godot.Handle (Self), Runtime.NO_ARGUMENTS, System.Null_Address);
   end Add_Format_Loader;

   Remove_Format_Loader_Bind : Runtime.Method_Cache;

   procedure Remove_Format_Loader (Self : Godot.ImageFormatLoaderExtension.ImageFormatLoaderExtension) is
   begin
      Runtime.Call (Remove_Format_Loader_Bind, "ImageFormatLoaderExtension", "remove_format_loader", 3218959716,
         Godot.Handle (Self), Runtime.NO_ARGUMENTS, System.Null_Address);
   end Remove_Format_Loader;

   package body Extension is

      package Conversions is new System.Address_To_Access_Conversions (Extended);
      procedure Deallocate is new Ada.Unchecked_Deallocation (Extended, Conversions.Object_Pointer);

      Class : Registry.Class_Access;

      function New_Instance (Object : System.Address) return System.Address is
         Instance : constant Conversions.Object_Pointer := new Extended;
      begin
         Godot.Wrapper (Instance.all).Handle := Object;
         return Conversions.To_Address (Instance);
      end New_Instance;

      procedure Free_Instance (Instance : System.Address) is
         Pointer : Conversions.Object_Pointer := Conversions.To_Pointer (Instance);
      begin
         Godot.Wrapper (Pointer.all).Handle := System.Null_Address;
         Deallocate (Pointer);
      end Free_Instance;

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
         Class := Registry.New_Class (Name, "ImageFormatLoaderExtension", New_Instance'Unrestricted_Access,
           Free_Instance'Unrestricted_Access, Runs_In_Editor);
         if Get_Recognized_Extensions /= null then
            Registry.Add_Virtual (Class, "_get_recognized_extensions",
              Get_Recognized_Extensions_Thunk'Unrestricted_Access);
         end if;
         if Load_Image /= null then
            Registry.Add_Virtual (Class, "_load_image", Load_Image_Thunk'Unrestricted_Access);
         end if;
         Registry.Register (Class);
      end Register;

      function Get (Item : Godot.Wrapper'Class) return access Extended is
        (Conversions.To_Pointer (Registry.Instance_Of (Godot.Handle (Item), Class)));

   end Extension;

   procedure Register is
   begin
      Runtime.Register_Class ("ImageFormatLoaderExtension",
        Godot.ImageFormatLoaderExtension.ImageFormatLoaderExtension'Tag, Make'Access);
   end Register;

begin
   Register;
end Godot.ImageFormatLoaderExtension;
