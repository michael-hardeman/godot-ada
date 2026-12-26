--  GENERATED from extension_api.json by tools/generate.py. DO NOT EDIT.
--  Regenerate with: make generate

with Godot.Image;
with Godot.TextureLayered;
with System;

--  Calls from the engine to the Ada procedures overriding the virtual methods of TextureLayered.
package Godot.Virtuals.TextureLayered is

   pragma Warnings (Off, "unit*is not referenced");

   generic
      type Extended is new Godot.TextureLayered.TextureLayered with private;
      Callback :
        access function
          (Self : in out Extended)
          return Godot.Image.Format;
   procedure Get_Format (Instance, Arguments, Result : System.Address);

   generic
      type Extended is new Godot.TextureLayered.TextureLayered with private;
      Callback :
        access function
          (Self : in out Extended)
          return Interfaces.Unsigned_32;
   procedure Get_Layered_Type (Instance, Arguments, Result : System.Address);

   generic
      type Extended is new Godot.TextureLayered.TextureLayered with private;
      Callback :
        access function
          (Self : in out Extended)
          return Integer;
   procedure Get_Width (Instance, Arguments, Result : System.Address);

   generic
      type Extended is new Godot.TextureLayered.TextureLayered with private;
      Callback :
        access function
          (Self : in out Extended)
          return Integer;
   procedure Get_Height (Instance, Arguments, Result : System.Address);

   generic
      type Extended is new Godot.TextureLayered.TextureLayered with private;
      Callback :
        access function
          (Self : in out Extended)
          return Integer;
   procedure Get_Layers (Instance, Arguments, Result : System.Address);

   generic
      type Extended is new Godot.TextureLayered.TextureLayered with private;
      Callback :
        access function
          (Self : in out Extended)
          return Boolean;
   procedure Has_Mipmaps (Instance, Arguments, Result : System.Address);

   generic
      type Extended is new Godot.TextureLayered.TextureLayered with private;
      Callback :
        access function
          (Self        : in out Extended;
           Layer_Index : Integer)
          return Godot.Image.Image'Class;
   procedure Get_Layer_Data (Instance, Arguments, Result : System.Address);

end Godot.Virtuals.TextureLayered;
