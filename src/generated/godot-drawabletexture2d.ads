--  GENERATED from extension_api.json by tools/generate.py. DO NOT EDIT.
--  Regenerate with: make generate

with Godot.Texture2D;
limited with Godot.Image;
limited with Godot.Material;

package Godot.DrawableTexture2D is

   type DrawableTexture2D is new Godot.Texture2D.Texture2D with null record;

   type DrawableFormat is
     (DRAWABLE_FORMAT_RGBA8,
      DRAWABLE_FORMAT_RGBA8_SRGB,
      DRAWABLE_FORMAT_RGBAH,
      DRAWABLE_FORMAT_RGBAF);
   for DrawableFormat use
     (DRAWABLE_FORMAT_RGBA8 => 0,
      DRAWABLE_FORMAT_RGBA8_SRGB => 1,
      DRAWABLE_FORMAT_RGBAH => 2,
      DRAWABLE_FORMAT_RGBAF => 3);
   for DrawableFormat'Size use 64;

   --  A new DrawableTexture2D, like DrawableTexture2D.new () in GDScript.
   function Create return DrawableTexture2D'Class;

   procedure Set_Format
     (Self   : Godot.DrawableTexture2D.DrawableTexture2D;
      Format : Godot.DrawableTexture2D.DrawableFormat);

   procedure Set_Use_Mipmaps (Self : Godot.DrawableTexture2D.DrawableTexture2D; Mipmaps : Boolean);

   function Get_Use_Mipmaps (Self : Godot.DrawableTexture2D.DrawableTexture2D) return Boolean;

   procedure Setup
     (Self        : Godot.DrawableTexture2D.DrawableTexture2D;
      Width       : Integer;
      Height      : Integer;
      Format      : Godot.DrawableTexture2D.DrawableFormat;
      Color_Value : Godot.Color := Godot.Color'(1.0, 1.0, 1.0, 1.0);
      Use_Mipmaps : Boolean := False);

   procedure Blit_Rect
     (Self           : Godot.DrawableTexture2D.DrawableTexture2D;
      Rect           : Godot.Rect2i;
      Source         : Godot.Texture2D.Texture2D'Class;
      Modulate       : Godot.Color := Godot.Color'(1.0, 1.0, 1.0, 1.0);
      Mipmap         : Integer := 0;
      Material_Value : Godot.Material.Material'Class);

   procedure Blit_Rect_Multi
     (Self           : Godot.DrawableTexture2D.DrawableTexture2D;
      Rect           : Godot.Rect2i;
      Sources        : Godot.GArray;
      Extra_Targets  : Godot.GArray;
      Modulate       : Godot.Color := Godot.Color'(1.0, 1.0, 1.0, 1.0);
      Mipmap         : Integer := 0;
      Material_Value : Godot.Material.Material'Class);

   procedure Generate_Mipmaps (Self : Godot.DrawableTexture2D.DrawableTexture2D);

   --  Make Extended, an Ada type derived from DrawableTexture2D, a new Godot class named Name. Give the
   --  procedures that override Godot's virtual methods (Ready => My_Ready'Access...); leave out the others.
   --  Instantiate at library level, and call Register when your library initializes at the Scene level.
   --  Runs_In_Editor: run the class's code in the editor too, as GDScript's @tool does.
   generic
      type Extended is new Godot.DrawableTexture2D.DrawableTexture2D with private;
      Name : Standard.String;
      Runs_In_Editor : Boolean := False;
      Get_Image :
        access function
          (Self : in out Extended)
          return Godot.Image.Image'Class := null;
      Get_Format :
        access function
          (Self : in out Extended)
          return Godot.Image.Format := null;
      Get_Mipmap_Count :
        access function
          (Self : in out Extended)
          return Integer := null;
      Get_Width :
        access function
          (Self : in out Extended)
          return Integer := null;
      Get_Height :
        access function
          (Self : in out Extended)
          return Integer := null;
      Is_Pixel_Opaque :
        access function
          (Self : in out Extended;
           X    : Integer;
           Y    : Integer)
          return Boolean := null;
      Has_Alpha :
        access function
          (Self : in out Extended)
          return Boolean := null;
      Has_Mipmaps :
        access function
          (Self : in out Extended)
          return Boolean := null;
      Draw :
        access procedure
          (Self           : in out Extended;
           To_Canvas_Item : Godot.RID;
           Pos            : Godot.Vector2;
           Modulate       : Godot.Color;
           Transpose      : Boolean) := null;
      Draw_Rect :
        access procedure
          (Self           : in out Extended;
           To_Canvas_Item : Godot.RID;
           Rect           : Godot.Rect2;
           Tile           : Boolean;
           Modulate       : Godot.Color;
           Transpose      : Boolean) := null;
      Draw_Rect_Region :
        access procedure
          (Self           : in out Extended;
           To_Canvas_Item : Godot.RID;
           Rect           : Godot.Rect2;
           Src_Rect       : Godot.Rect2;
           Modulate       : Godot.Color;
           Transpose      : Boolean;
           Clip_Uv        : Boolean) := null;
      Setup_Local_To_Scene :
        access procedure
          (Self : in out Extended) := null;
      Get_Rid :
        access function
          (Self : in out Extended)
          return Godot.RID := null;
      Reset_State :
        access procedure
          (Self : in out Extended) := null;
      Set_Path_Cache :
        access procedure
          (Self : in out Extended;
           Path : Godot.GString) := null;
   package Extension is

      procedure Register;

      --  The Ada object of Item, or null if Item is not an instance of this class.
      function Get (Item : Godot.Wrapper'Class) return access Extended;

   end Extension;

private

   --  Tell the runtime about this class, as the package elaborates.
   procedure Register;

end Godot.DrawableTexture2D;
