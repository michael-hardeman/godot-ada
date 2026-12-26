--  GENERATED from extension_api.json by tools/generate.py. DO NOT EDIT.
--  Regenerate with: make generate

with Godot.Callables;
with Godot.Global_Scope;
with Godot.Signals;
with Godot.TextServer;
with Godot.TextServerExtension;
with Interfaces;
with System;
limited with Godot.Image;

package Godot.TextServerAdvanced is

   type TextServerAdvanced is new Godot.TextServerExtension.TextServerExtension with null record;

   --  A new TextServerAdvanced, like TextServerAdvanced.new () in GDScript.
   function Create return TextServerAdvanced'Class;

   --  Make Extended, an Ada type derived from TextServerAdvanced, a new Godot class named Name. Give the
   --  procedures that override Godot's virtual methods (Ready => My_Ready'Access...); leave out the others.
   --  Instantiate at library level, and call Register when your library initializes at the Scene level (on the
   --  main thread).
   --  Runs_In_Editor: run the class's code in the editor too, as GDScript's @tool does.
   generic
      type Extended is new Godot.TextServerAdvanced.TextServerAdvanced with private;
      Name : Standard.String;
      Runs_In_Editor : Boolean := False;
      --  Every notification the object receives, as _notification in GDScript: What is one of the
      --  NOTIFICATION_ constants of this class and its ancestors, such as NOTIFICATION_READY.
      Notification : access procedure (Self : in out Extended; What : Integer) := null;
      Has_Feature :
        access function
          (Self          : in out Extended;
           Feature_Value : Godot.TextServer.Feature)
          return Boolean := null;
      Get_Name :
        access function
          (Self : in out Extended)
          return Godot.GString := null;
      Get_Short_Name :
        access function
          (Self : in out Extended)
          return Godot.GString := null;
      Get_Features :
        access function
          (Self : in out Extended)
          return Long_Long_Integer := null;
      Free_Rid :
        access procedure
          (Self      : in out Extended;
           Rid_Value : Godot.RID) := null;
      Has :
        access function
          (Self      : in out Extended;
           Rid_Value : Godot.RID)
          return Boolean := null;
      Load_Support_Data :
        access function
          (Self     : in out Extended;
           Filename : Godot.GString)
          return Boolean := null;
      Get_Support_Data_Filename :
        access function
          (Self : in out Extended)
          return Godot.GString := null;
      Get_Support_Data_Info :
        access function
          (Self : in out Extended)
          return Godot.GString := null;
      Save_Support_Data :
        access function
          (Self     : in out Extended;
           Filename : Godot.GString)
          return Boolean := null;
      Get_Support_Data :
        access function
          (Self : in out Extended)
          return Godot.PackedByteArray := null;
      Is_Locale_Using_Support_Data :
        access function
          (Self   : in out Extended;
           Locale : Godot.GString)
          return Boolean := null;
      Is_Locale_Right_To_Left :
        access function
          (Self   : in out Extended;
           Locale : Godot.GString)
          return Boolean := null;
      Name_To_Tag :
        access function
          (Self : in out Extended;
           Name : Godot.GString)
          return Long_Long_Integer := null;
      Tag_To_Name :
        access function
          (Self : in out Extended;
           Tag  : Long_Long_Integer)
          return Godot.GString := null;
      Create_Font :
        access function
          (Self : in out Extended)
          return Godot.RID := null;
      Create_Font_Linked_Variation :
        access function
          (Self     : in out Extended;
           Font_Rid : Godot.RID)
          return Godot.RID := null;
      Font_Set_Data :
        access procedure
          (Self     : in out Extended;
           Font_Rid : Godot.RID;
           Data     : Godot.PackedByteArray) := null;
      Font_Set_Data_Ptr :
        access procedure
          (Self      : in out Extended;
           Font_Rid  : Godot.RID;
           Data_Ptr  : System.Address;
           Data_Size : Long_Long_Integer) := null;
      Font_Validate :
        access function
          (Self     : in out Extended;
           Font_Rid : Godot.RID)
          return Boolean := null;
      Font_Set_Face_Index :
        access procedure
          (Self       : in out Extended;
           Font_Rid   : Godot.RID;
           Face_Index : Long_Long_Integer) := null;
      Font_Get_Face_Index :
        access function
          (Self     : in out Extended;
           Font_Rid : Godot.RID)
          return Long_Long_Integer := null;
      Font_Get_Face_Count :
        access function
          (Self     : in out Extended;
           Font_Rid : Godot.RID)
          return Long_Long_Integer := null;
      Font_Set_Style :
        access procedure
          (Self     : in out Extended;
           Font_Rid : Godot.RID;
           Style    : Godot.TextServer.FontStyle) := null;
      Font_Get_Style :
        access function
          (Self     : in out Extended;
           Font_Rid : Godot.RID)
          return Godot.TextServer.FontStyle := null;
      Font_Set_Name :
        access procedure
          (Self     : in out Extended;
           Font_Rid : Godot.RID;
           Name     : Godot.GString) := null;
      Font_Get_Name :
        access function
          (Self     : in out Extended;
           Font_Rid : Godot.RID)
          return Godot.GString := null;
      Font_Get_Ot_Name_Strings :
        access function
          (Self     : in out Extended;
           Font_Rid : Godot.RID)
          return Godot.Dictionary := null;
      Font_Set_Style_Name :
        access procedure
          (Self       : in out Extended;
           Font_Rid   : Godot.RID;
           Name_Style : Godot.GString) := null;
      Font_Get_Style_Name :
        access function
          (Self     : in out Extended;
           Font_Rid : Godot.RID)
          return Godot.GString := null;
      Font_Set_Weight :
        access procedure
          (Self     : in out Extended;
           Font_Rid : Godot.RID;
           Weight   : Long_Long_Integer) := null;
      Font_Get_Weight :
        access function
          (Self     : in out Extended;
           Font_Rid : Godot.RID)
          return Long_Long_Integer := null;
      Font_Set_Stretch :
        access procedure
          (Self     : in out Extended;
           Font_Rid : Godot.RID;
           Stretch  : Long_Long_Integer) := null;
      Font_Get_Stretch :
        access function
          (Self     : in out Extended;
           Font_Rid : Godot.RID)
          return Long_Long_Integer := null;
      Font_Set_Antialiasing :
        access procedure
          (Self         : in out Extended;
           Font_Rid     : Godot.RID;
           Antialiasing : Godot.TextServer.FontAntialiasing) := null;
      Font_Get_Antialiasing :
        access function
          (Self     : in out Extended;
           Font_Rid : Godot.RID)
          return Godot.TextServer.FontAntialiasing := null;
      Font_Set_Disable_Embedded_Bitmaps :
        access procedure
          (Self                     : in out Extended;
           Font_Rid                 : Godot.RID;
           Disable_Embedded_Bitmaps : Boolean) := null;
      Font_Get_Disable_Embedded_Bitmaps :
        access function
          (Self     : in out Extended;
           Font_Rid : Godot.RID)
          return Boolean := null;
      Font_Set_Generate_Mipmaps :
        access procedure
          (Self             : in out Extended;
           Font_Rid         : Godot.RID;
           Generate_Mipmaps : Boolean) := null;
      Font_Get_Generate_Mipmaps :
        access function
          (Self     : in out Extended;
           Font_Rid : Godot.RID)
          return Boolean := null;
      Font_Set_Multichannel_Signed_Distance_Field :
        access procedure
          (Self     : in out Extended;
           Font_Rid : Godot.RID;
           Msdf     : Boolean) := null;
      Font_Is_Multichannel_Signed_Distance_Field :
        access function
          (Self     : in out Extended;
           Font_Rid : Godot.RID)
          return Boolean := null;
      Font_Set_Msdf_Pixel_Range :
        access procedure
          (Self             : in out Extended;
           Font_Rid         : Godot.RID;
           Msdf_Pixel_Range : Long_Long_Integer) := null;
      Font_Get_Msdf_Pixel_Range :
        access function
          (Self     : in out Extended;
           Font_Rid : Godot.RID)
          return Long_Long_Integer := null;
      Font_Set_Msdf_Size :
        access procedure
          (Self      : in out Extended;
           Font_Rid  : Godot.RID;
           Msdf_Size : Long_Long_Integer) := null;
      Font_Get_Msdf_Size :
        access function
          (Self     : in out Extended;
           Font_Rid : Godot.RID)
          return Long_Long_Integer := null;
      Font_Set_Fixed_Size :
        access procedure
          (Self       : in out Extended;
           Font_Rid   : Godot.RID;
           Fixed_Size : Long_Long_Integer) := null;
      Font_Get_Fixed_Size :
        access function
          (Self     : in out Extended;
           Font_Rid : Godot.RID)
          return Long_Long_Integer := null;
      Font_Set_Fixed_Size_Scale_Mode :
        access procedure
          (Self                  : in out Extended;
           Font_Rid              : Godot.RID;
           Fixed_Size_Scale_Mode : Godot.TextServer.FixedSizeScaleMode) := null;
      Font_Get_Fixed_Size_Scale_Mode :
        access function
          (Self     : in out Extended;
           Font_Rid : Godot.RID)
          return Godot.TextServer.FixedSizeScaleMode := null;
      Font_Set_Allow_System_Fallback :
        access procedure
          (Self                  : in out Extended;
           Font_Rid              : Godot.RID;
           Allow_System_Fallback : Boolean) := null;
      Font_Is_Allow_System_Fallback :
        access function
          (Self     : in out Extended;
           Font_Rid : Godot.RID)
          return Boolean := null;
      Font_Clear_System_Fallback_Cache :
        access procedure
          (Self : in out Extended) := null;
      Font_Set_Force_Autohinter :
        access procedure
          (Self             : in out Extended;
           Font_Rid         : Godot.RID;
           Force_Autohinter : Boolean) := null;
      Font_Is_Force_Autohinter :
        access function
          (Self     : in out Extended;
           Font_Rid : Godot.RID)
          return Boolean := null;
      Font_Set_Modulate_Color_Glyphs :
        access procedure
          (Self     : in out Extended;
           Font_Rid : Godot.RID;
           Modulate : Boolean) := null;
      Font_Is_Modulate_Color_Glyphs :
        access function
          (Self     : in out Extended;
           Font_Rid : Godot.RID)
          return Boolean := null;
      Font_Get_Palette_Count :
        access function
          (Self     : in out Extended;
           Font_Rid : Godot.RID)
          return Long_Long_Integer := null;
      Font_Get_Palette_Name :
        access function
          (Self     : in out Extended;
           Font_Rid : Godot.RID;
           Index    : Long_Long_Integer)
          return Godot.GString := null;
      Font_Get_Palette_Colors :
        access function
          (Self     : in out Extended;
           Font_Rid : Godot.RID;
           Index    : Long_Long_Integer)
          return Godot.PackedColorArray := null;
      Font_Set_Palette_Custom_Colors :
        access procedure
          (Self     : in out Extended;
           Font_Rid : Godot.RID;
           Colors   : Godot.PackedColorArray) := null;
      Font_Get_Palette_Custom_Colors :
        access function
          (Self     : in out Extended;
           Font_Rid : Godot.RID)
          return Godot.PackedColorArray := null;
      Font_Get_Used_Palette :
        access function
          (Self     : in out Extended;
           Font_Rid : Godot.RID)
          return Long_Long_Integer := null;
      Font_Set_Used_Palette :
        access procedure
          (Self     : in out Extended;
           Font_Rid : Godot.RID;
           Index    : Long_Long_Integer) := null;
      Font_Set_Hinting :
        access procedure
          (Self          : in out Extended;
           Font_Rid      : Godot.RID;
           Hinting_Value : Godot.TextServer.Hinting) := null;
      Font_Get_Hinting :
        access function
          (Self     : in out Extended;
           Font_Rid : Godot.RID)
          return Godot.TextServer.Hinting := null;
      Font_Set_Subpixel_Positioning :
        access procedure
          (Self                 : in out Extended;
           Font_Rid             : Godot.RID;
           Subpixel_Positioning : Godot.TextServer.SubpixelPositioning) := null;
      Font_Get_Subpixel_Positioning :
        access function
          (Self     : in out Extended;
           Font_Rid : Godot.RID)
          return Godot.TextServer.SubpixelPositioning := null;
      Font_Set_Keep_Rounding_Remainders :
        access procedure
          (Self                     : in out Extended;
           Font_Rid                 : Godot.RID;
           Keep_Rounding_Remainders : Boolean) := null;
      Font_Get_Keep_Rounding_Remainders :
        access function
          (Self     : in out Extended;
           Font_Rid : Godot.RID)
          return Boolean := null;
      Font_Set_Embolden :
        access procedure
          (Self     : in out Extended;
           Font_Rid : Godot.RID;
           Strength : Long_Float) := null;
      Font_Get_Embolden :
        access function
          (Self     : in out Extended;
           Font_Rid : Godot.RID)
          return Long_Float := null;
      Font_Set_Spacing :
        access procedure
          (Self     : in out Extended;
           Font_Rid : Godot.RID;
           Spacing  : Godot.TextServer.SpacingType;
           Value    : Long_Long_Integer) := null;
      Font_Get_Spacing :
        access function
          (Self     : in out Extended;
           Font_Rid : Godot.RID;
           Spacing  : Godot.TextServer.SpacingType)
          return Long_Long_Integer := null;
      Font_Set_Baseline_Offset :
        access procedure
          (Self            : in out Extended;
           Font_Rid        : Godot.RID;
           Baseline_Offset : Long_Float) := null;
      Font_Get_Baseline_Offset :
        access function
          (Self     : in out Extended;
           Font_Rid : Godot.RID)
          return Long_Float := null;
      Font_Set_Transform :
        access procedure
          (Self      : in out Extended;
           Font_Rid  : Godot.RID;
           Transform : Godot.Transform2D) := null;
      Font_Get_Transform :
        access function
          (Self     : in out Extended;
           Font_Rid : Godot.RID)
          return Godot.Transform2D := null;
      Font_Set_Variation_Coordinates :
        access procedure
          (Self                  : in out Extended;
           Font_Rid              : Godot.RID;
           Variation_Coordinates : Godot.Dictionary) := null;
      Font_Get_Variation_Coordinates :
        access function
          (Self     : in out Extended;
           Font_Rid : Godot.RID)
          return Godot.Dictionary := null;
      Font_Set_Oversampling :
        access procedure
          (Self         : in out Extended;
           Font_Rid     : Godot.RID;
           Oversampling : Long_Float) := null;
      Font_Get_Oversampling :
        access function
          (Self     : in out Extended;
           Font_Rid : Godot.RID)
          return Long_Float := null;
      Font_Get_Size_Cache_List :
        access function
          (Self     : in out Extended;
           Font_Rid : Godot.RID)
          return Godot.GArray := null;
      Font_Clear_Size_Cache :
        access procedure
          (Self     : in out Extended;
           Font_Rid : Godot.RID) := null;
      Font_Remove_Size_Cache :
        access procedure
          (Self     : in out Extended;
           Font_Rid : Godot.RID;
           Size     : Godot.Vector2i) := null;
      Font_Get_Size_Cache_Info :
        access function
          (Self     : in out Extended;
           Font_Rid : Godot.RID)
          return Godot.GArray := null;
      Font_Set_Ascent :
        access procedure
          (Self     : in out Extended;
           Font_Rid : Godot.RID;
           Size     : Long_Long_Integer;
           Ascent   : Long_Float) := null;
      Font_Get_Ascent :
        access function
          (Self     : in out Extended;
           Font_Rid : Godot.RID;
           Size     : Long_Long_Integer)
          return Long_Float := null;
      Font_Set_Descent :
        access procedure
          (Self     : in out Extended;
           Font_Rid : Godot.RID;
           Size     : Long_Long_Integer;
           Descent  : Long_Float) := null;
      Font_Get_Descent :
        access function
          (Self     : in out Extended;
           Font_Rid : Godot.RID;
           Size     : Long_Long_Integer)
          return Long_Float := null;
      Font_Set_Underline_Position :
        access procedure
          (Self               : in out Extended;
           Font_Rid           : Godot.RID;
           Size               : Long_Long_Integer;
           Underline_Position : Long_Float) := null;
      Font_Get_Underline_Position :
        access function
          (Self     : in out Extended;
           Font_Rid : Godot.RID;
           Size     : Long_Long_Integer)
          return Long_Float := null;
      Font_Set_Underline_Thickness :
        access procedure
          (Self                : in out Extended;
           Font_Rid            : Godot.RID;
           Size                : Long_Long_Integer;
           Underline_Thickness : Long_Float) := null;
      Font_Get_Underline_Thickness :
        access function
          (Self     : in out Extended;
           Font_Rid : Godot.RID;
           Size     : Long_Long_Integer)
          return Long_Float := null;
      Font_Set_Scale :
        access procedure
          (Self     : in out Extended;
           Font_Rid : Godot.RID;
           Size     : Long_Long_Integer;
           Scale    : Long_Float) := null;
      Font_Get_Scale :
        access function
          (Self     : in out Extended;
           Font_Rid : Godot.RID;
           Size     : Long_Long_Integer)
          return Long_Float := null;
      Font_Get_Texture_Count :
        access function
          (Self     : in out Extended;
           Font_Rid : Godot.RID;
           Size     : Godot.Vector2i)
          return Long_Long_Integer := null;
      Font_Clear_Textures :
        access procedure
          (Self     : in out Extended;
           Font_Rid : Godot.RID;
           Size     : Godot.Vector2i) := null;
      Font_Remove_Texture :
        access procedure
          (Self          : in out Extended;
           Font_Rid      : Godot.RID;
           Size          : Godot.Vector2i;
           Texture_Index : Long_Long_Integer) := null;
      Font_Set_Texture_Image :
        access procedure
          (Self          : in out Extended;
           Font_Rid      : Godot.RID;
           Size          : Godot.Vector2i;
           Texture_Index : Long_Long_Integer;
           Image_Value   : Godot.Image.Image'Class) := null;
      Font_Get_Texture_Image :
        access function
          (Self          : in out Extended;
           Font_Rid      : Godot.RID;
           Size          : Godot.Vector2i;
           Texture_Index : Long_Long_Integer)
          return Godot.Image.Image'Class := null;
      Font_Set_Texture_Offsets :
        access procedure
          (Self          : in out Extended;
           Font_Rid      : Godot.RID;
           Size          : Godot.Vector2i;
           Texture_Index : Long_Long_Integer;
           Offset        : Godot.PackedInt32Array) := null;
      Font_Get_Texture_Offsets :
        access function
          (Self          : in out Extended;
           Font_Rid      : Godot.RID;
           Size          : Godot.Vector2i;
           Texture_Index : Long_Long_Integer)
          return Godot.PackedInt32Array := null;
      Font_Get_Glyph_List :
        access function
          (Self     : in out Extended;
           Font_Rid : Godot.RID;
           Size     : Godot.Vector2i)
          return Godot.PackedInt32Array := null;
      Font_Clear_Glyphs :
        access procedure
          (Self     : in out Extended;
           Font_Rid : Godot.RID;
           Size     : Godot.Vector2i) := null;
      Font_Remove_Glyph :
        access procedure
          (Self     : in out Extended;
           Font_Rid : Godot.RID;
           Size     : Godot.Vector2i;
           Glyph    : Long_Long_Integer) := null;
      Font_Get_Glyph_Advance :
        access function
          (Self     : in out Extended;
           Font_Rid : Godot.RID;
           Size     : Long_Long_Integer;
           Glyph    : Long_Long_Integer)
          return Godot.Vector2 := null;
      Font_Set_Glyph_Advance :
        access procedure
          (Self     : in out Extended;
           Font_Rid : Godot.RID;
           Size     : Long_Long_Integer;
           Glyph    : Long_Long_Integer;
           Advance  : Godot.Vector2) := null;
      Font_Get_Glyph_Offset :
        access function
          (Self     : in out Extended;
           Font_Rid : Godot.RID;
           Size     : Godot.Vector2i;
           Glyph    : Long_Long_Integer)
          return Godot.Vector2 := null;
      Font_Set_Glyph_Offset :
        access procedure
          (Self     : in out Extended;
           Font_Rid : Godot.RID;
           Size     : Godot.Vector2i;
           Glyph    : Long_Long_Integer;
           Offset   : Godot.Vector2) := null;
      Font_Get_Glyph_Size :
        access function
          (Self     : in out Extended;
           Font_Rid : Godot.RID;
           Size     : Godot.Vector2i;
           Glyph    : Long_Long_Integer)
          return Godot.Vector2 := null;
      Font_Set_Glyph_Size :
        access procedure
          (Self     : in out Extended;
           Font_Rid : Godot.RID;
           Size     : Godot.Vector2i;
           Glyph    : Long_Long_Integer;
           Gl_Size  : Godot.Vector2) := null;
      Font_Get_Glyph_Uv_Rect :
        access function
          (Self     : in out Extended;
           Font_Rid : Godot.RID;
           Size     : Godot.Vector2i;
           Glyph    : Long_Long_Integer)
          return Godot.Rect2 := null;
      Font_Set_Glyph_Uv_Rect :
        access procedure
          (Self     : in out Extended;
           Font_Rid : Godot.RID;
           Size     : Godot.Vector2i;
           Glyph    : Long_Long_Integer;
           Uv_Rect  : Godot.Rect2) := null;
      Font_Get_Glyph_Texture_Idx :
        access function
          (Self     : in out Extended;
           Font_Rid : Godot.RID;
           Size     : Godot.Vector2i;
           Glyph    : Long_Long_Integer)
          return Long_Long_Integer := null;
      Font_Set_Glyph_Texture_Idx :
        access procedure
          (Self        : in out Extended;
           Font_Rid    : Godot.RID;
           Size        : Godot.Vector2i;
           Glyph       : Long_Long_Integer;
           Texture_Idx : Long_Long_Integer) := null;
      Font_Get_Glyph_Texture_Rid :
        access function
          (Self     : in out Extended;
           Font_Rid : Godot.RID;
           Size     : Godot.Vector2i;
           Glyph    : Long_Long_Integer)
          return Godot.RID := null;
      Font_Get_Glyph_Texture_Size :
        access function
          (Self     : in out Extended;
           Font_Rid : Godot.RID;
           Size     : Godot.Vector2i;
           Glyph    : Long_Long_Integer)
          return Godot.Vector2 := null;
      Font_Get_Glyph_Contours :
        access function
          (Self     : in out Extended;
           Font_Rid : Godot.RID;
           Size     : Long_Long_Integer;
           Index    : Long_Long_Integer)
          return Godot.Dictionary := null;
      Font_Get_Kerning_List :
        access function
          (Self     : in out Extended;
           Font_Rid : Godot.RID;
           Size     : Long_Long_Integer)
          return Godot.GArray := null;
      Font_Clear_Kerning_Map :
        access procedure
          (Self     : in out Extended;
           Font_Rid : Godot.RID;
           Size     : Long_Long_Integer) := null;
      Font_Remove_Kerning :
        access procedure
          (Self       : in out Extended;
           Font_Rid   : Godot.RID;
           Size       : Long_Long_Integer;
           Glyph_Pair : Godot.Vector2i) := null;
      Font_Set_Kerning :
        access procedure
          (Self       : in out Extended;
           Font_Rid   : Godot.RID;
           Size       : Long_Long_Integer;
           Glyph_Pair : Godot.Vector2i;
           Kerning    : Godot.Vector2) := null;
      Font_Get_Kerning :
        access function
          (Self       : in out Extended;
           Font_Rid   : Godot.RID;
           Size       : Long_Long_Integer;
           Glyph_Pair : Godot.Vector2i)
          return Godot.Vector2 := null;
      Font_Get_Glyph_Index :
        access function
          (Self               : in out Extended;
           Font_Rid           : Godot.RID;
           Size               : Long_Long_Integer;
           Char               : Long_Long_Integer;
           Variation_Selector : Long_Long_Integer)
          return Long_Long_Integer := null;
      Font_Get_Char_From_Glyph_Index :
        access function
          (Self        : in out Extended;
           Font_Rid    : Godot.RID;
           Size        : Long_Long_Integer;
           Glyph_Index : Long_Long_Integer)
          return Long_Long_Integer := null;
      Font_Has_Char :
        access function
          (Self     : in out Extended;
           Font_Rid : Godot.RID;
           Char     : Long_Long_Integer)
          return Boolean := null;
      Font_Get_Supported_Chars :
        access function
          (Self     : in out Extended;
           Font_Rid : Godot.RID)
          return Godot.GString := null;
      Font_Get_Supported_Glyphs :
        access function
          (Self     : in out Extended;
           Font_Rid : Godot.RID)
          return Godot.PackedInt32Array := null;
      Font_Render_Range :
        access procedure
          (Self      : in out Extended;
           Font_Rid  : Godot.RID;
           Size      : Godot.Vector2i;
           Start     : Long_Long_Integer;
           End_Value : Long_Long_Integer) := null;
      Font_Render_Glyph :
        access procedure
          (Self     : in out Extended;
           Font_Rid : Godot.RID;
           Size     : Godot.Vector2i;
           Index    : Long_Long_Integer) := null;
      Font_Draw_Glyph :
        access procedure
          (Self         : in out Extended;
           Font_Rid     : Godot.RID;
           Canvas       : Godot.RID;
           Size         : Long_Long_Integer;
           Pos          : Godot.Vector2;
           Index        : Long_Long_Integer;
           Color_Value  : Godot.Color;
           Oversampling : Float) := null;
      Font_Draw_Glyph_Outline :
        access procedure
          (Self         : in out Extended;
           Font_Rid     : Godot.RID;
           Canvas       : Godot.RID;
           Size         : Long_Long_Integer;
           Outline_Size : Long_Long_Integer;
           Pos          : Godot.Vector2;
           Index        : Long_Long_Integer;
           Color_Value  : Godot.Color;
           Oversampling : Float) := null;
      Font_Is_Language_Supported :
        access function
          (Self     : in out Extended;
           Font_Rid : Godot.RID;
           Language : Godot.GString)
          return Boolean := null;
      Font_Set_Language_Support_Override :
        access procedure
          (Self      : in out Extended;
           Font_Rid  : Godot.RID;
           Language  : Godot.GString;
           Supported : Boolean) := null;
      Font_Get_Language_Support_Override :
        access function
          (Self     : in out Extended;
           Font_Rid : Godot.RID;
           Language : Godot.GString)
          return Boolean := null;
      Font_Remove_Language_Support_Override :
        access procedure
          (Self     : in out Extended;
           Font_Rid : Godot.RID;
           Language : Godot.GString) := null;
      Font_Get_Language_Support_Overrides :
        access function
          (Self     : in out Extended;
           Font_Rid : Godot.RID)
          return Godot.PackedStringArray := null;
      Font_Is_Script_Supported :
        access function
          (Self     : in out Extended;
           Font_Rid : Godot.RID;
           Script   : Godot.GString)
          return Boolean := null;
      Font_Set_Script_Support_Override :
        access procedure
          (Self      : in out Extended;
           Font_Rid  : Godot.RID;
           Script    : Godot.GString;
           Supported : Boolean) := null;
      Font_Get_Script_Support_Override :
        access function
          (Self     : in out Extended;
           Font_Rid : Godot.RID;
           Script   : Godot.GString)
          return Boolean := null;
      Font_Remove_Script_Support_Override :
        access procedure
          (Self     : in out Extended;
           Font_Rid : Godot.RID;
           Script   : Godot.GString) := null;
      Font_Get_Script_Support_Overrides :
        access function
          (Self     : in out Extended;
           Font_Rid : Godot.RID)
          return Godot.PackedStringArray := null;
      Font_Set_Opentype_Feature_Overrides :
        access procedure
          (Self      : in out Extended;
           Font_Rid  : Godot.RID;
           Overrides : Godot.Dictionary) := null;
      Font_Get_Opentype_Feature_Overrides :
        access function
          (Self     : in out Extended;
           Font_Rid : Godot.RID)
          return Godot.Dictionary := null;
      Font_Supported_Feature_List :
        access function
          (Self     : in out Extended;
           Font_Rid : Godot.RID)
          return Godot.Dictionary := null;
      Font_Supported_Variation_List :
        access function
          (Self     : in out Extended;
           Font_Rid : Godot.RID)
          return Godot.Dictionary := null;
      Font_Get_Global_Oversampling :
        access function
          (Self : in out Extended)
          return Long_Float := null;
      Font_Set_Global_Oversampling :
        access procedure
          (Self         : in out Extended;
           Oversampling : Long_Float) := null;
      Reference_Oversampling_Level :
        access procedure
          (Self         : in out Extended;
           Oversampling : Long_Float) := null;
      Unreference_Oversampling_Level :
        access procedure
          (Self         : in out Extended;
           Oversampling : Long_Float) := null;
      Get_Hex_Code_Box_Size :
        access function
          (Self  : in out Extended;
           Size  : Long_Long_Integer;
           Index : Long_Long_Integer)
          return Godot.Vector2 := null;
      Draw_Hex_Code_Box :
        access procedure
          (Self        : in out Extended;
           Canvas      : Godot.RID;
           Size        : Long_Long_Integer;
           Pos         : Godot.Vector2;
           Index       : Long_Long_Integer;
           Color_Value : Godot.Color) := null;
      Create_Shaped_Text :
        access function
          (Self              : in out Extended;
           Direction_Value   : Godot.TextServer.Direction;
           Orientation_Value : Godot.TextServer.Orientation)
          return Godot.RID := null;
      Shaped_Text_Clear :
        access procedure
          (Self   : in out Extended;
           Shaped : Godot.RID) := null;
      Shaped_Text_Duplicate :
        access function
          (Self   : in out Extended;
           Shaped : Godot.RID)
          return Godot.RID := null;
      Shaped_Text_Set_Direction :
        access procedure
          (Self            : in out Extended;
           Shaped          : Godot.RID;
           Direction_Value : Godot.TextServer.Direction) := null;
      Shaped_Text_Get_Direction :
        access function
          (Self   : in out Extended;
           Shaped : Godot.RID)
          return Godot.TextServer.Direction := null;
      Shaped_Text_Get_Inferred_Direction :
        access function
          (Self   : in out Extended;
           Shaped : Godot.RID)
          return Godot.TextServer.Direction := null;
      Shaped_Text_Set_Bidi_Override :
        access procedure
          (Self     : in out Extended;
           Shaped   : Godot.RID;
           Override : Godot.GArray) := null;
      Shaped_Text_Set_Custom_Punctuation :
        access procedure
          (Self   : in out Extended;
           Shaped : Godot.RID;
           Punct  : Godot.GString) := null;
      Shaped_Text_Get_Custom_Punctuation :
        access function
          (Self   : in out Extended;
           Shaped : Godot.RID)
          return Godot.GString := null;
      Shaped_Text_Set_Custom_Ellipsis :
        access procedure
          (Self   : in out Extended;
           Shaped : Godot.RID;
           Char   : Long_Long_Integer) := null;
      Shaped_Text_Get_Custom_Ellipsis :
        access function
          (Self   : in out Extended;
           Shaped : Godot.RID)
          return Long_Long_Integer := null;
      Shaped_Text_Set_Orientation :
        access procedure
          (Self              : in out Extended;
           Shaped            : Godot.RID;
           Orientation_Value : Godot.TextServer.Orientation) := null;
      Shaped_Text_Get_Orientation :
        access function
          (Self   : in out Extended;
           Shaped : Godot.RID)
          return Godot.TextServer.Orientation := null;
      Shaped_Text_Set_Preserve_Invalid :
        access procedure
          (Self    : in out Extended;
           Shaped  : Godot.RID;
           Enabled : Boolean) := null;
      Shaped_Text_Get_Preserve_Invalid :
        access function
          (Self   : in out Extended;
           Shaped : Godot.RID)
          return Boolean := null;
      Shaped_Text_Set_Preserve_Control :
        access procedure
          (Self    : in out Extended;
           Shaped  : Godot.RID;
           Enabled : Boolean) := null;
      Shaped_Text_Get_Preserve_Control :
        access function
          (Self   : in out Extended;
           Shaped : Godot.RID)
          return Boolean := null;
      Shaped_Text_Set_Spacing :
        access procedure
          (Self    : in out Extended;
           Shaped  : Godot.RID;
           Spacing : Godot.TextServer.SpacingType;
           Value   : Long_Long_Integer) := null;
      Shaped_Text_Get_Spacing :
        access function
          (Self    : in out Extended;
           Shaped  : Godot.RID;
           Spacing : Godot.TextServer.SpacingType)
          return Long_Long_Integer := null;
      Shaped_Text_Add_String :
        access function
          (Self              : in out Extended;
           Shaped            : Godot.RID;
           Text              : Godot.GString;
           Fonts             : Godot.GArray;
           Size              : Long_Long_Integer;
           Opentype_Features : Godot.Dictionary;
           Language          : Godot.GString;
           Meta              : Godot.Variant)
          return Boolean := null;
      Shaped_Text_Add_Object :
        access function
          (Self         : in out Extended;
           Shaped       : Godot.RID;
           Key          : Godot.Variant;
           Size         : Godot.Vector2;
           Inline_Align : Godot.Global_Scope.InlineAlignment;
           Length       : Long_Long_Integer;
           Baseline     : Long_Float)
          return Boolean := null;
      Shaped_Text_Resize_Object :
        access function
          (Self         : in out Extended;
           Shaped       : Godot.RID;
           Key          : Godot.Variant;
           Size         : Godot.Vector2;
           Inline_Align : Godot.Global_Scope.InlineAlignment;
           Baseline     : Long_Float)
          return Boolean := null;
      Shaped_Text_Has_Object :
        access function
          (Self   : in out Extended;
           Shaped : Godot.RID;
           Key    : Godot.Variant)
          return Boolean := null;
      Shaped_Get_Text :
        access function
          (Self   : in out Extended;
           Shaped : Godot.RID)
          return Godot.GString := null;
      Shaped_Get_Span_Count :
        access function
          (Self   : in out Extended;
           Shaped : Godot.RID)
          return Long_Long_Integer := null;
      Shaped_Get_Span_Meta :
        access function
          (Self   : in out Extended;
           Shaped : Godot.RID;
           Index  : Long_Long_Integer)
          return Godot.Variant := null;
      Shaped_Get_Span_Embedded_Object :
        access function
          (Self   : in out Extended;
           Shaped : Godot.RID;
           Index  : Long_Long_Integer)
          return Godot.Variant := null;
      Shaped_Get_Span_Text :
        access function
          (Self   : in out Extended;
           Shaped : Godot.RID;
           Index  : Long_Long_Integer)
          return Godot.GString := null;
      Shaped_Get_Span_Object :
        access function
          (Self   : in out Extended;
           Shaped : Godot.RID;
           Index  : Long_Long_Integer)
          return Godot.Variant := null;
      Shaped_Set_Span_Update_Font :
        access procedure
          (Self              : in out Extended;
           Shaped            : Godot.RID;
           Index             : Long_Long_Integer;
           Fonts             : Godot.GArray;
           Size              : Long_Long_Integer;
           Opentype_Features : Godot.Dictionary) := null;
      Shaped_Get_Run_Count :
        access function
          (Self   : in out Extended;
           Shaped : Godot.RID)
          return Long_Long_Integer := null;
      Shaped_Get_Run_Text :
        access function
          (Self   : in out Extended;
           Shaped : Godot.RID;
           Index  : Long_Long_Integer)
          return Godot.GString := null;
      Shaped_Get_Run_Range :
        access function
          (Self   : in out Extended;
           Shaped : Godot.RID;
           Index  : Long_Long_Integer)
          return Godot.Vector2i := null;
      Shaped_Get_Run_Glyph_Range :
        access function
          (Self   : in out Extended;
           Shaped : Godot.RID;
           Index  : Long_Long_Integer)
          return Godot.Vector2i := null;
      Shaped_Get_Run_Font_Rid :
        access function
          (Self   : in out Extended;
           Shaped : Godot.RID;
           Index  : Long_Long_Integer)
          return Godot.RID := null;
      Shaped_Get_Run_Font_Size :
        access function
          (Self   : in out Extended;
           Shaped : Godot.RID;
           Index  : Long_Long_Integer)
          return Integer := null;
      Shaped_Get_Run_Language :
        access function
          (Self   : in out Extended;
           Shaped : Godot.RID;
           Index  : Long_Long_Integer)
          return Godot.GString := null;
      Shaped_Get_Run_Direction :
        access function
          (Self   : in out Extended;
           Shaped : Godot.RID;
           Index  : Long_Long_Integer)
          return Godot.TextServer.Direction := null;
      Shaped_Get_Run_Object :
        access function
          (Self   : in out Extended;
           Shaped : Godot.RID;
           Index  : Long_Long_Integer)
          return Godot.Variant := null;
      Shaped_Text_Substr :
        access function
          (Self   : in out Extended;
           Shaped : Godot.RID;
           Start  : Long_Long_Integer;
           Length : Long_Long_Integer)
          return Godot.RID := null;
      Shaped_Text_Get_Parent :
        access function
          (Self   : in out Extended;
           Shaped : Godot.RID)
          return Godot.RID := null;
      Shaped_Text_Fit_To_Width :
        access function
          (Self                : in out Extended;
           Shaped              : Godot.RID;
           Width               : Long_Float;
           Justification_Flags : Godot.TextServer.JustificationFlag)
          return Long_Float := null;
      Shaped_Text_Tab_Align :
        access function
          (Self      : in out Extended;
           Shaped    : Godot.RID;
           Tab_Stops : Godot.PackedFloat32Array)
          return Long_Float := null;
      Shaped_Text_Shape :
        access function
          (Self   : in out Extended;
           Shaped : Godot.RID)
          return Boolean := null;
      Shaped_Text_Update_Breaks :
        access function
          (Self   : in out Extended;
           Shaped : Godot.RID)
          return Boolean := null;
      Shaped_Text_Update_Justification_Ops :
        access function
          (Self   : in out Extended;
           Shaped : Godot.RID)
          return Boolean := null;
      Shaped_Text_Is_Ready :
        access function
          (Self   : in out Extended;
           Shaped : Godot.RID)
          return Boolean := null;
      Shaped_Text_Get_Glyphs :
        access function
          (Self   : in out Extended;
           Shaped : Godot.RID)
          return System.Address := null;
      Shaped_Text_Sort_Logical :
        access function
          (Self   : in out Extended;
           Shaped : Godot.RID)
          return System.Address := null;
      Shaped_Text_Get_Glyph_Count :
        access function
          (Self   : in out Extended;
           Shaped : Godot.RID)
          return Long_Long_Integer := null;
      Shaped_Text_Get_Range :
        access function
          (Self   : in out Extended;
           Shaped : Godot.RID)
          return Godot.Vector2i := null;
      Shaped_Text_Get_Line_Breaks_Adv :
        access function
          (Self        : in out Extended;
           Shaped      : Godot.RID;
           Width       : Godot.PackedFloat32Array;
           Start       : Long_Long_Integer;
           Once        : Boolean;
           Break_Flags : Godot.TextServer.LineBreakFlag)
          return Godot.PackedInt32Array := null;
      Shaped_Text_Get_Line_Breaks :
        access function
          (Self        : in out Extended;
           Shaped      : Godot.RID;
           Width       : Long_Float;
           Start       : Long_Long_Integer;
           Break_Flags : Godot.TextServer.LineBreakFlag)
          return Godot.PackedInt32Array := null;
      Shaped_Text_Get_Word_Breaks :
        access function
          (Self                : in out Extended;
           Shaped              : Godot.RID;
           Grapheme_Flags      : Godot.TextServer.GraphemeFlag;
           Skip_Grapheme_Flags : Godot.TextServer.GraphemeFlag)
          return Godot.PackedInt32Array := null;
      Shaped_Text_Get_Trim_Pos :
        access function
          (Self   : in out Extended;
           Shaped : Godot.RID)
          return Long_Long_Integer := null;
      Shaped_Text_Get_Ellipsis_Pos :
        access function
          (Self   : in out Extended;
           Shaped : Godot.RID)
          return Long_Long_Integer := null;
      Shaped_Text_Get_Ellipsis_Glyph_Count :
        access function
          (Self   : in out Extended;
           Shaped : Godot.RID)
          return Long_Long_Integer := null;
      Shaped_Text_Get_Ellipsis_Glyphs :
        access function
          (Self   : in out Extended;
           Shaped : Godot.RID)
          return System.Address := null;
      Shaped_Text_Overrun_Trim_To_Width :
        access procedure
          (Self       : in out Extended;
           Shaped     : Godot.RID;
           Width      : Long_Float;
           Trim_Flags : Godot.TextServer.TextOverrunFlag) := null;
      Shaped_Text_Get_Objects :
        access function
          (Self   : in out Extended;
           Shaped : Godot.RID)
          return Godot.GArray := null;
      Shaped_Text_Get_Object_Rect :
        access function
          (Self   : in out Extended;
           Shaped : Godot.RID;
           Key    : Godot.Variant)
          return Godot.Rect2 := null;
      Shaped_Text_Get_Object_Range :
        access function
          (Self   : in out Extended;
           Shaped : Godot.RID;
           Key    : Godot.Variant)
          return Godot.Vector2i := null;
      Shaped_Text_Get_Object_Glyph :
        access function
          (Self   : in out Extended;
           Shaped : Godot.RID;
           Key    : Godot.Variant)
          return Long_Long_Integer := null;
      Shaped_Text_Get_Size :
        access function
          (Self   : in out Extended;
           Shaped : Godot.RID)
          return Godot.Vector2 := null;
      Shaped_Text_Get_Ascent :
        access function
          (Self   : in out Extended;
           Shaped : Godot.RID)
          return Long_Float := null;
      Shaped_Text_Get_Descent :
        access function
          (Self   : in out Extended;
           Shaped : Godot.RID)
          return Long_Float := null;
      Shaped_Text_Get_Width :
        access function
          (Self   : in out Extended;
           Shaped : Godot.RID)
          return Long_Float := null;
      Shaped_Text_Get_Underline_Position :
        access function
          (Self   : in out Extended;
           Shaped : Godot.RID)
          return Long_Float := null;
      Shaped_Text_Get_Underline_Thickness :
        access function
          (Self   : in out Extended;
           Shaped : Godot.RID)
          return Long_Float := null;
      Shaped_Text_Get_Dominant_Direction_In_Range :
        access function
          (Self      : in out Extended;
           Shaped    : Godot.RID;
           Start     : Long_Long_Integer;
           End_Value : Long_Long_Integer)
          return Long_Long_Integer := null;
      Shaped_Text_Get_Carets :
        access procedure
          (Self     : in out Extended;
           Shaped   : Godot.RID;
           Position : Long_Long_Integer;
           R_Caret  : System.Address) := null;
      Shaped_Text_Get_Selection :
        access function
          (Self      : in out Extended;
           Shaped    : Godot.RID;
           Start     : Long_Long_Integer;
           End_Value : Long_Long_Integer)
          return Godot.PackedVector2Array := null;
      Shaped_Text_Hit_Test_Grapheme :
        access function
          (Self   : in out Extended;
           Shaped : Godot.RID;
           Coord  : Long_Float)
          return Long_Long_Integer := null;
      Shaped_Text_Hit_Test_Position :
        access function
          (Self   : in out Extended;
           Shaped : Godot.RID;
           Coord  : Long_Float)
          return Long_Long_Integer := null;
      Shaped_Text_Draw :
        access procedure
          (Self         : in out Extended;
           Shaped       : Godot.RID;
           Canvas       : Godot.RID;
           Pos          : Godot.Vector2;
           Clip_L       : Long_Float;
           Clip_R       : Long_Float;
           Color_Value  : Godot.Color;
           Oversampling : Float) := null;
      Shaped_Text_Draw_Outline :
        access procedure
          (Self         : in out Extended;
           Shaped       : Godot.RID;
           Canvas       : Godot.RID;
           Pos          : Godot.Vector2;
           Clip_L       : Long_Float;
           Clip_R       : Long_Float;
           Outline_Size : Long_Long_Integer;
           Color_Value  : Godot.Color;
           Oversampling : Float) := null;
      Shaped_Text_Get_Grapheme_Bounds :
        access function
          (Self   : in out Extended;
           Shaped : Godot.RID;
           Pos    : Long_Long_Integer)
          return Godot.Vector2 := null;
      Shaped_Text_Next_Grapheme_Pos :
        access function
          (Self   : in out Extended;
           Shaped : Godot.RID;
           Pos    : Long_Long_Integer)
          return Long_Long_Integer := null;
      Shaped_Text_Prev_Grapheme_Pos :
        access function
          (Self   : in out Extended;
           Shaped : Godot.RID;
           Pos    : Long_Long_Integer)
          return Long_Long_Integer := null;
      Shaped_Text_Get_Character_Breaks :
        access function
          (Self   : in out Extended;
           Shaped : Godot.RID)
          return Godot.PackedInt32Array := null;
      Shaped_Text_Next_Character_Pos :
        access function
          (Self   : in out Extended;
           Shaped : Godot.RID;
           Pos    : Long_Long_Integer)
          return Long_Long_Integer := null;
      Shaped_Text_Prev_Character_Pos :
        access function
          (Self   : in out Extended;
           Shaped : Godot.RID;
           Pos    : Long_Long_Integer)
          return Long_Long_Integer := null;
      Shaped_Text_Closest_Character_Pos :
        access function
          (Self   : in out Extended;
           Shaped : Godot.RID;
           Pos    : Long_Long_Integer)
          return Long_Long_Integer := null;
      Format_Number :
        access function
          (Self     : in out Extended;
           Number   : Godot.GString;
           Language : Godot.GString)
          return Godot.GString := null;
      Parse_Number :
        access function
          (Self     : in out Extended;
           Number   : Godot.GString;
           Language : Godot.GString)
          return Godot.GString := null;
      Percent_Sign :
        access function
          (Self     : in out Extended;
           Language : Godot.GString)
          return Godot.GString := null;
      Strip_Diacritics :
        access function
          (Self   : in out Extended;
           String : Godot.GString)
          return Godot.GString := null;
      Is_Valid_Identifier :
        access function
          (Self   : in out Extended;
           String : Godot.GString)
          return Boolean := null;
      Is_Valid_Letter :
        access function
          (Self    : in out Extended;
           Unicode : Interfaces.Unsigned_64)
          return Boolean := null;
      String_Get_Word_Breaks :
        access function
          (Self           : in out Extended;
           String         : Godot.GString;
           Language       : Godot.GString;
           Chars_Per_Line : Long_Long_Integer)
          return Godot.PackedInt32Array := null;
      String_Get_Character_Breaks :
        access function
          (Self     : in out Extended;
           String   : Godot.GString;
           Language : Godot.GString)
          return Godot.PackedInt32Array := null;
      Is_Confusable :
        access function
          (Self   : in out Extended;
           String : Godot.GString;
           Dict   : Godot.PackedStringArray)
          return Long_Long_Integer := null;
      Spoof_Check :
        access function
          (Self   : in out Extended;
           String : Godot.GString)
          return Boolean := null;
      String_To_Upper :
        access function
          (Self     : in out Extended;
           String   : Godot.GString;
           Language : Godot.GString)
          return Godot.GString := null;
      String_To_Lower :
        access function
          (Self     : in out Extended;
           String   : Godot.GString;
           Language : Godot.GString)
          return Godot.GString := null;
      String_To_Title :
        access function
          (Self     : in out Extended;
           String   : Godot.GString;
           Language : Godot.GString)
          return Godot.GString := null;
      Parse_Structured_Text :
        access function
          (Self        : in out Extended;
           Parser_Type : Godot.TextServer.StructuredTextParser;
           Args        : Godot.GArray;
           Text        : Godot.GString)
          return Godot.GArray := null;
      Cleanup :
        access procedure
          (Self : in out Extended) := null;
   package Extension is

      procedure Register;

      --  Add a signal to the class, as the signal keyword in GDScript. Call after Register.
      procedure Add_Signal
        (Signal    : Standard.String;
         Arguments : Godot.Signals.Argument_List := Godot.Signals.NO_ARGUMENTS);

      type Method is access procedure (Self : in out Extended; Arguments : Godot.Variant_Array);

      --  A Callable running Call on Self, for Connect and anything else taking a Callable. It is tied to
      --  Self: when Self's engine object is freed, Godot disconnects it from every signal.
      function To_Callable (Self : Extended; Call : not null Method) return Godot.Callable;

      --  Add Call as the method Method_Name of the class, for GDScript, Object.Call, signals connected in the
      --  editor and AnimationPlayer method tracks. Arguments name and type its arguments (TYPE_NIL: any
      --  Variant); Godot refuses a call with another number of arguments, or with one it cannot convert to
      --  the declared type. Defaults are the values of the last Defaults'Length arguments when a call leaves
      --  them out, as in GDScript's func jump (height := 2.0). Call after Register.
      procedure Add_Method
        (Method_Name : Standard.String;
         Call        : not null Method;
         Arguments   : Godot.Signals.Argument_List := Godot.Signals.NO_ARGUMENTS;
         Defaults    : Godot.Variant_Array := Godot.NO_VARIANTS);

      type Function_Method is access procedure
        (Self : in out Extended; Arguments : Godot.Variant_Array; Result : in out Godot.Variant);

      --  The same for a method giving a value of type Result (TYPE_NIL: any Variant), which Call sets.
      procedure Add_Method
        (Method_Name : Standard.String;
         Call        : not null Function_Method;
         Arguments   : Godot.Signals.Argument_List := Godot.Signals.NO_ARGUMENTS;
         Result      : Godot.Variant_Type := Godot.TYPE_NIL;
         Defaults    : Godot.Variant_Array := Godot.NO_VARIANTS);

      --  Static methods, as static func in GDScript: called on the class (AdaPlayer.make ()), with no object.
      procedure Add_Static_Method
        (Method_Name : Standard.String;
         Call        : not null Godot.Callables.Procedure_Access;
         Arguments   : Godot.Signals.Argument_List := Godot.Signals.NO_ARGUMENTS;
         Defaults    : Godot.Variant_Array := Godot.NO_VARIANTS);

      procedure Add_Static_Method
        (Method_Name : Standard.String;
         Call        : not null Godot.Callables.Function_Access;
         Arguments   : Godot.Signals.Argument_List := Godot.Signals.NO_ARGUMENTS;
         Result      : Godot.Variant_Type := Godot.TYPE_NIL;
         Defaults    : Godot.Variant_Array := Godot.NO_VARIANTS);

      type Getter is access function (Self : Extended) return Godot.Variant;
      type Setter is access procedure (Self : in out Extended; Value : Godot.Variant);

      --  Add the property Property of type Kind, read by Get and written by Set (null: read-only), as
      --  @export does in GDScript. It is registered with the methods get_<Property> and set_<Property>. The
      --  inspector shows it and scenes save it, as Usage says; Hint and Hint_String refine how the editor
      --  edits it (PROPERTY_HINT_RANGE with "0,100,1" for @export_range (0, 100, 1)). Call after Register.
      procedure Add_Property
        (Property    : Standard.String;
         Kind        : Godot.Variant_Type;
         Get         : not null Getter;
         Set         : Setter := null;
         Hint        : Godot.Global_Scope.PropertyHint := Godot.Global_Scope.PROPERTY_HINT_NONE;
         Hint_String : Standard.String := "";
         Usage       : Godot.Global_Scope.PropertyUsageFlags := Godot.Global_Scope.PROPERTY_USAGE_DEFAULT);

      --  The Ada object of Item, or null if Item is not an instance of this class. It lives as long as the
      --  engine object: use it only while a wrapper such as Item keeps that alive, and not once another
      --  thread may have freed the object.
      function Get (Item : Godot.Wrapper'Class) return access Extended;

      --  Typed methods, properties and signals: Ada values instead of Variants, named once, where you
      --  instantiate. Instantiate at library level, before Register runs (as the package elaborates):
      --  Register adds every one to the class, in the order they were instantiated. Nothing else need name
      --  the instance: with Unreferenced says so, and keeps GNAT from warning that it is not referenced.
      --
      --     function Jump (Self : in out Player; Height : Long_Float) return Boolean;
      --     package Jump_Method is new Player_Class.Function_1
      --       (Long_Float, Boolean, Jump, "jump", "height") with Unreferenced;
      --     function Speed (Self : Player) return Long_Float is (Self.Speed);
      --     procedure Set_Speed (Self : in out Player; Value : Long_Float);
      --     package Speed_Property is new Player_Class.Property
      --       (Long_Float, Speed, Set_Speed, "speed") with Unreferenced;
      --     package Landed is new Player_Class.Signal_1 (Long_Float, "landed", "speed");
      --     ...  Landed.Emit (Self, 3.5);
      --
      --  Each Ada type needs From_Variant, To_Variant and Kind_Of (its Variant_Type), which default to the ones
      --  visible where you instantiate: Godot has them for Boolean, Long_Long_Integer, Long_Float, String,
      --  Variant (any value) and every built-in; instantiate Godot.Object_Values for an engine class.
      --  More than 4 arguments, defaults and static methods take Add_Method and its kin.

      --  The property Property_Name, read by Get and written by Set, as @export does in GDScript; Hint and
      --  Hint_String refine how the editor edits it (PROPERTY_HINT_RANGE with "0,100,1").
      generic
         type Value (<>) is private;
         with function Get (Self : Extended) return Value;
         with procedure Set (Self : in out Extended; Item : Value);
         Property_Name : Standard.String;
         Hint          : Godot.Global_Scope.PropertyHint := Godot.Global_Scope.PROPERTY_HINT_NONE;
         Hint_String   : Standard.String := "";
         Usage         : Godot.Global_Scope.PropertyUsageFlags := Godot.Global_Scope.PROPERTY_USAGE_DEFAULT;
         with function To_Variant (Item : Value) return Godot.Variant is <>;
         with function From_Variant (Item : Godot.Variant) return Value is <>;
         with function Kind_Of (Item : access Value) return Godot.Variant_Type is <>;
      package Property is
      private
         procedure Add_To_Class;
      end Property;

      --  The property Property_Name, read by Get, shown read-only in the inspector, as @export does in GDScript; Hint
      --  and
      --  Hint_String refine how the editor edits it (PROPERTY_HINT_RANGE with "0,100,1").
      generic
         type Value (<>) is private;
         with function Get (Self : Extended) return Value;
         Property_Name : Standard.String;
         Hint          : Godot.Global_Scope.PropertyHint := Godot.Global_Scope.PROPERTY_HINT_NONE;
         Hint_String   : Standard.String := "";
         Usage         : Godot.Global_Scope.PropertyUsageFlags :=
           Godot.Global_Scope."or" (Godot.Global_Scope.PROPERTY_USAGE_EDITOR,
           Godot.Global_Scope.PROPERTY_USAGE_READ_ONLY);
         with function To_Variant (Item : Value) return Godot.Variant is <>;
         with function Kind_Of (Item : access Value) return Godot.Variant_Type is <>;
      package Read_Only_Property is
      private
         procedure Add_To_Class;
      end Read_Only_Property;

      generic
         type Result_Type (<>) is private;
         with function Call (Self : in out Extended) return Result_Type;
         Method_Name : Standard.String;
         with function To_Variant (Item : Result_Type) return Godot.Variant is <>;
         with function Kind_Of (Item : access Result_Type) return Godot.Variant_Type is <>;
      package Function_0 is
      private
         procedure Add_To_Class;
      end Function_0;

      generic
         type Argument_1 (<>) is private;
         type Result_Type (<>) is private;
         with function Call (Self : in out Extended; Item_1 : Argument_1) return Result_Type;
         Method_Name : Standard.String;
         Name_1 : Standard.String := "arg_1";
         with function From_Variant (Item : Godot.Variant) return Argument_1 is <>;
         with function Kind_Of (Item : access Argument_1) return Godot.Variant_Type is <>;
         with function To_Variant (Item : Result_Type) return Godot.Variant is <>;
         with function Kind_Of (Item : access Result_Type) return Godot.Variant_Type is <>;
      package Function_1 is
      private
         procedure Add_To_Class;
      end Function_1;

      generic
         type Argument_1 (<>) is private;
         type Argument_2 (<>) is private;
         type Result_Type (<>) is private;
         with function Call (Self : in out Extended; Item_1 : Argument_1; Item_2 : Argument_2) return Result_Type;
         Method_Name : Standard.String;
         Name_1 : Standard.String := "arg_1";
         Name_2 : Standard.String := "arg_2";
         with function From_Variant (Item : Godot.Variant) return Argument_1 is <>;
         with function Kind_Of (Item : access Argument_1) return Godot.Variant_Type is <>;
         with function From_Variant (Item : Godot.Variant) return Argument_2 is <>;
         with function Kind_Of (Item : access Argument_2) return Godot.Variant_Type is <>;
         with function To_Variant (Item : Result_Type) return Godot.Variant is <>;
         with function Kind_Of (Item : access Result_Type) return Godot.Variant_Type is <>;
      package Function_2 is
      private
         procedure Add_To_Class;
      end Function_2;

      generic
         type Argument_1 (<>) is private;
         type Argument_2 (<>) is private;
         type Argument_3 (<>) is private;
         type Result_Type (<>) is private;
         with function Call
           (Self : in out Extended; Item_1 : Argument_1; Item_2 : Argument_2; Item_3 : Argument_3) return Result_Type;
         Method_Name : Standard.String;
         Name_1 : Standard.String := "arg_1";
         Name_2 : Standard.String := "arg_2";
         Name_3 : Standard.String := "arg_3";
         with function From_Variant (Item : Godot.Variant) return Argument_1 is <>;
         with function Kind_Of (Item : access Argument_1) return Godot.Variant_Type is <>;
         with function From_Variant (Item : Godot.Variant) return Argument_2 is <>;
         with function Kind_Of (Item : access Argument_2) return Godot.Variant_Type is <>;
         with function From_Variant (Item : Godot.Variant) return Argument_3 is <>;
         with function Kind_Of (Item : access Argument_3) return Godot.Variant_Type is <>;
         with function To_Variant (Item : Result_Type) return Godot.Variant is <>;
         with function Kind_Of (Item : access Result_Type) return Godot.Variant_Type is <>;
      package Function_3 is
      private
         procedure Add_To_Class;
      end Function_3;

      generic
         type Argument_1 (<>) is private;
         type Argument_2 (<>) is private;
         type Argument_3 (<>) is private;
         type Argument_4 (<>) is private;
         type Result_Type (<>) is private;
         with function Call
           (Self :
             in out Extended; Item_1 :
             Argument_1; Item_2 : Argument_2; Item_3 : Argument_3; Item_4 : Argument_4) return Result_Type;
         Method_Name : Standard.String;
         Name_1 : Standard.String := "arg_1";
         Name_2 : Standard.String := "arg_2";
         Name_3 : Standard.String := "arg_3";
         Name_4 : Standard.String := "arg_4";
         with function From_Variant (Item : Godot.Variant) return Argument_1 is <>;
         with function Kind_Of (Item : access Argument_1) return Godot.Variant_Type is <>;
         with function From_Variant (Item : Godot.Variant) return Argument_2 is <>;
         with function Kind_Of (Item : access Argument_2) return Godot.Variant_Type is <>;
         with function From_Variant (Item : Godot.Variant) return Argument_3 is <>;
         with function Kind_Of (Item : access Argument_3) return Godot.Variant_Type is <>;
         with function From_Variant (Item : Godot.Variant) return Argument_4 is <>;
         with function Kind_Of (Item : access Argument_4) return Godot.Variant_Type is <>;
         with function To_Variant (Item : Result_Type) return Godot.Variant is <>;
         with function Kind_Of (Item : access Result_Type) return Godot.Variant_Type is <>;
      package Function_4 is
      private
         procedure Add_To_Class;
      end Function_4;

      generic
         with procedure Call (Self : in out Extended);
         Method_Name : Standard.String;
      package Procedure_0 is
      private
         procedure Add_To_Class;
      end Procedure_0;

      generic
         type Argument_1 (<>) is private;
         with procedure Call (Self : in out Extended; Item_1 : Argument_1);
         Method_Name : Standard.String;
         Name_1 : Standard.String := "arg_1";
         with function From_Variant (Item : Godot.Variant) return Argument_1 is <>;
         with function Kind_Of (Item : access Argument_1) return Godot.Variant_Type is <>;
      package Procedure_1 is
      private
         procedure Add_To_Class;
      end Procedure_1;

      generic
         type Argument_1 (<>) is private;
         type Argument_2 (<>) is private;
         with procedure Call (Self : in out Extended; Item_1 : Argument_1; Item_2 : Argument_2);
         Method_Name : Standard.String;
         Name_1 : Standard.String := "arg_1";
         Name_2 : Standard.String := "arg_2";
         with function From_Variant (Item : Godot.Variant) return Argument_1 is <>;
         with function Kind_Of (Item : access Argument_1) return Godot.Variant_Type is <>;
         with function From_Variant (Item : Godot.Variant) return Argument_2 is <>;
         with function Kind_Of (Item : access Argument_2) return Godot.Variant_Type is <>;
      package Procedure_2 is
      private
         procedure Add_To_Class;
      end Procedure_2;

      generic
         type Argument_1 (<>) is private;
         type Argument_2 (<>) is private;
         type Argument_3 (<>) is private;
         with procedure Call (Self : in out Extended; Item_1 : Argument_1; Item_2 : Argument_2; Item_3 : Argument_3);
         Method_Name : Standard.String;
         Name_1 : Standard.String := "arg_1";
         Name_2 : Standard.String := "arg_2";
         Name_3 : Standard.String := "arg_3";
         with function From_Variant (Item : Godot.Variant) return Argument_1 is <>;
         with function Kind_Of (Item : access Argument_1) return Godot.Variant_Type is <>;
         with function From_Variant (Item : Godot.Variant) return Argument_2 is <>;
         with function Kind_Of (Item : access Argument_2) return Godot.Variant_Type is <>;
         with function From_Variant (Item : Godot.Variant) return Argument_3 is <>;
         with function Kind_Of (Item : access Argument_3) return Godot.Variant_Type is <>;
      package Procedure_3 is
      private
         procedure Add_To_Class;
      end Procedure_3;

      generic
         type Argument_1 (<>) is private;
         type Argument_2 (<>) is private;
         type Argument_3 (<>) is private;
         type Argument_4 (<>) is private;
         with procedure Call
           (Self : in out Extended; Item_1 : Argument_1; Item_2 : Argument_2; Item_3 : Argument_3; Item_4 : Argument_4);
         Method_Name : Standard.String;
         Name_1 : Standard.String := "arg_1";
         Name_2 : Standard.String := "arg_2";
         Name_3 : Standard.String := "arg_3";
         Name_4 : Standard.String := "arg_4";
         with function From_Variant (Item : Godot.Variant) return Argument_1 is <>;
         with function Kind_Of (Item : access Argument_1) return Godot.Variant_Type is <>;
         with function From_Variant (Item : Godot.Variant) return Argument_2 is <>;
         with function Kind_Of (Item : access Argument_2) return Godot.Variant_Type is <>;
         with function From_Variant (Item : Godot.Variant) return Argument_3 is <>;
         with function Kind_Of (Item : access Argument_3) return Godot.Variant_Type is <>;
         with function From_Variant (Item : Godot.Variant) return Argument_4 is <>;
         with function Kind_Of (Item : access Argument_4) return Godot.Variant_Type is <>;
      package Procedure_4 is
      private
         procedure Add_To_Class;
      end Procedure_4;

      --  A signal of the class, as the signal keyword in GDScript. Emit raises Godot_Error if Godot
      --  refuses it (connecting and emitting is Godot.Object's Connect and so on).

      generic
         Signal_Name : Standard.String;
      package Signal_0 is
         procedure Emit (Self : Extended);
      private
         procedure Add_To_Class;
      end Signal_0;

      generic
         type Argument_1 (<>) is private;
         Signal_Name : Standard.String;
         Name_1 : Standard.String := "arg_1";
         with function To_Variant (Item : Argument_1) return Godot.Variant is <>;
         with function Kind_Of (Item : access Argument_1) return Godot.Variant_Type is <>;
      package Signal_1 is
         procedure Emit (Self : Extended; Item_1 : Argument_1);
      private
         procedure Add_To_Class;
      end Signal_1;

      generic
         type Argument_1 (<>) is private;
         type Argument_2 (<>) is private;
         Signal_Name : Standard.String;
         Name_1 : Standard.String := "arg_1";
         Name_2 : Standard.String := "arg_2";
         with function To_Variant (Item : Argument_1) return Godot.Variant is <>;
         with function Kind_Of (Item : access Argument_1) return Godot.Variant_Type is <>;
         with function To_Variant (Item : Argument_2) return Godot.Variant is <>;
         with function Kind_Of (Item : access Argument_2) return Godot.Variant_Type is <>;
      package Signal_2 is
         procedure Emit (Self : Extended; Item_1 : Argument_1; Item_2 : Argument_2);
      private
         procedure Add_To_Class;
      end Signal_2;

      generic
         type Argument_1 (<>) is private;
         type Argument_2 (<>) is private;
         type Argument_3 (<>) is private;
         Signal_Name : Standard.String;
         Name_1 : Standard.String := "arg_1";
         Name_2 : Standard.String := "arg_2";
         Name_3 : Standard.String := "arg_3";
         with function To_Variant (Item : Argument_1) return Godot.Variant is <>;
         with function Kind_Of (Item : access Argument_1) return Godot.Variant_Type is <>;
         with function To_Variant (Item : Argument_2) return Godot.Variant is <>;
         with function Kind_Of (Item : access Argument_2) return Godot.Variant_Type is <>;
         with function To_Variant (Item : Argument_3) return Godot.Variant is <>;
         with function Kind_Of (Item : access Argument_3) return Godot.Variant_Type is <>;
      package Signal_3 is
         procedure Emit (Self : Extended; Item_1 : Argument_1; Item_2 : Argument_2; Item_3 : Argument_3);
      private
         procedure Add_To_Class;
      end Signal_3;

      generic
         type Argument_1 (<>) is private;
         type Argument_2 (<>) is private;
         type Argument_3 (<>) is private;
         type Argument_4 (<>) is private;
         Signal_Name : Standard.String;
         Name_1 : Standard.String := "arg_1";
         Name_2 : Standard.String := "arg_2";
         Name_3 : Standard.String := "arg_3";
         Name_4 : Standard.String := "arg_4";
         with function To_Variant (Item : Argument_1) return Godot.Variant is <>;
         with function Kind_Of (Item : access Argument_1) return Godot.Variant_Type is <>;
         with function To_Variant (Item : Argument_2) return Godot.Variant is <>;
         with function Kind_Of (Item : access Argument_2) return Godot.Variant_Type is <>;
         with function To_Variant (Item : Argument_3) return Godot.Variant is <>;
         with function Kind_Of (Item : access Argument_3) return Godot.Variant_Type is <>;
         with function To_Variant (Item : Argument_4) return Godot.Variant is <>;
         with function Kind_Of (Item : access Argument_4) return Godot.Variant_Type is <>;
      package Signal_4 is
         procedure Emit
           (Self : Extended; Item_1 : Argument_1; Item_2 : Argument_2; Item_3 : Argument_3; Item_4 : Argument_4);
      private
         procedure Add_To_Class;
      end Signal_4;
   end Extension;

private

   --  Tell the runtime about this class, as the package elaborates.
   procedure Register;

end Godot.TextServerAdvanced;
