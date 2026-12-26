--  GENERATED from extension_api.json by tools/generate.py. DO NOT EDIT.
--  Regenerate with: make generate

with Godot.Image;
with Godot.Texture2D;
with System;

--  Calls from the engine to the Ada procedures overriding the virtual methods of Texture2D.
package Godot.Virtuals.Texture2D is

   pragma Warnings (Off, "unit*is not referenced");

   generic
      type Extended is new Godot.Texture2D.Texture2D with private;
      Callback :
        access function
          (Self : in out Extended)
          return Godot.Image.Image'Class;
   procedure Get_Image (Instance, Arguments, Result : System.Address);

   generic
      type Extended is new Godot.Texture2D.Texture2D with private;
      Callback :
        access function
          (Self : in out Extended)
          return Godot.Image.Format;
   procedure Get_Format (Instance, Arguments, Result : System.Address);

   generic
      type Extended is new Godot.Texture2D.Texture2D with private;
      Callback :
        access function
          (Self : in out Extended)
          return Integer;
   procedure Get_Mipmap_Count (Instance, Arguments, Result : System.Address);

   generic
      type Extended is new Godot.Texture2D.Texture2D with private;
      Callback :
        access function
          (Self : in out Extended)
          return Integer;
   procedure Get_Width (Instance, Arguments, Result : System.Address);

   generic
      type Extended is new Godot.Texture2D.Texture2D with private;
      Callback :
        access function
          (Self : in out Extended)
          return Integer;
   procedure Get_Height (Instance, Arguments, Result : System.Address);

   generic
      type Extended is new Godot.Texture2D.Texture2D with private;
      Callback :
        access function
          (Self : in out Extended;
           X    : Integer;
           Y    : Integer)
          return Boolean;
   procedure Is_Pixel_Opaque (Instance, Arguments, Result : System.Address);

   generic
      type Extended is new Godot.Texture2D.Texture2D with private;
      Callback :
        access function
          (Self : in out Extended)
          return Boolean;
   procedure Has_Alpha (Instance, Arguments, Result : System.Address);

   generic
      type Extended is new Godot.Texture2D.Texture2D with private;
      Callback :
        access function
          (Self : in out Extended)
          return Boolean;
   procedure Has_Mipmaps (Instance, Arguments, Result : System.Address);

   generic
      type Extended is new Godot.Texture2D.Texture2D with private;
      Callback :
        access procedure
          (Self           : in out Extended;
           To_Canvas_Item : Godot.RID;
           Pos            : Godot.Vector2;
           Modulate       : Godot.Color;
           Transpose      : Boolean);
   procedure Draw (Instance, Arguments, Result : System.Address);

   generic
      type Extended is new Godot.Texture2D.Texture2D with private;
      Callback :
        access procedure
          (Self           : in out Extended;
           To_Canvas_Item : Godot.RID;
           Rect           : Godot.Rect2;
           Tile           : Boolean;
           Modulate       : Godot.Color;
           Transpose      : Boolean);
   procedure Draw_Rect (Instance, Arguments, Result : System.Address);

   generic
      type Extended is new Godot.Texture2D.Texture2D with private;
      Callback :
        access procedure
          (Self           : in out Extended;
           To_Canvas_Item : Godot.RID;
           Rect           : Godot.Rect2;
           Src_Rect       : Godot.Rect2;
           Modulate       : Godot.Color;
           Transpose      : Boolean;
           Clip_Uv        : Boolean);
   procedure Draw_Rect_Region (Instance, Arguments, Result : System.Address);

end Godot.Virtuals.Texture2D;
