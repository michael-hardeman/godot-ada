--  GENERATED from extension_api.json by tools/generate.py. DO NOT EDIT.
--  Regenerate with: make generate

with Godot.FileAccess;
with Godot.Global_Scope;
with Godot.Image;
with Godot.ImageFormatLoader;
with Godot.ImageFormatLoaderExtension;
with System;

--  Calls from the engine to the Ada procedures overriding the virtual methods of ImageFormatLoaderExtension.
package Godot.Virtuals.ImageFormatLoaderExtension is

   pragma Warnings (Off, "unit*is not referenced");

   generic
      type Extended is new Godot.ImageFormatLoaderExtension.ImageFormatLoaderExtension with private;
      Callback :
        access function
          (Self : in out Extended)
          return Godot.PackedStringArray;
   procedure Get_Recognized_Extensions (Instance, Arguments, Result : System.Address);

   generic
      type Extended is new Godot.ImageFormatLoaderExtension.ImageFormatLoaderExtension with private;
      Callback :
        access function
          (Self             : in out Extended;
           Image_Value      : Godot.Image.Image'Class;
           Fileaccess_Value : Godot.FileAccess.FileAccess'Class;
           Flags            : Godot.ImageFormatLoader.LoaderFlags;
           Scale            : Float)
          return Godot.Global_Scope.Error;
   procedure Load_Image (Instance, Arguments, Result : System.Address);

end Godot.Virtuals.ImageFormatLoaderExtension;
