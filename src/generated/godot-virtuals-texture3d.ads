--  GENERATED from extension_api.json by tools/generate.py. DO NOT EDIT.
--  Regenerate with: make generate

with Godot.Image;
with Godot.Texture3D;
with System;

--  Calls from the engine to the Ada procedures overriding the virtual methods of Texture3D.
package Godot.Virtuals.Texture3D is

   pragma Warnings (Off, "unit*is not referenced");

   generic
      type Extended is new Godot.Texture3D.Texture3D with private;
      Callback :
        access function
          (Self : in out Extended)
          return Godot.Image.Format;
   procedure Get_Format (Instance, Arguments, Result : System.Address);

   generic
      type Extended is new Godot.Texture3D.Texture3D with private;
      Callback :
        access function
          (Self : in out Extended)
          return Integer;
   procedure Get_Width (Instance, Arguments, Result : System.Address);

   generic
      type Extended is new Godot.Texture3D.Texture3D with private;
      Callback :
        access function
          (Self : in out Extended)
          return Integer;
   procedure Get_Height (Instance, Arguments, Result : System.Address);

   generic
      type Extended is new Godot.Texture3D.Texture3D with private;
      Callback :
        access function
          (Self : in out Extended)
          return Integer;
   procedure Get_Depth (Instance, Arguments, Result : System.Address);

   generic
      type Extended is new Godot.Texture3D.Texture3D with private;
      Callback :
        access function
          (Self : in out Extended)
          return Boolean;
   procedure Has_Mipmaps (Instance, Arguments, Result : System.Address);

   generic
      type Extended is new Godot.Texture3D.Texture3D with private;
      Callback :
        access function
          (Self : in out Extended)
          return Godot.GArray;
   procedure Get_Data (Instance, Arguments, Result : System.Address);

end Godot.Virtuals.Texture3D;
