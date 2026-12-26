--  GENERATED from extension_api.json by tools/generate.py. DO NOT EDIT.
--  Regenerate with: make generate

with Godot.Global_Scope;
with Godot.Image;
with Godot.TextServer;
with Godot.TextServerExtension;
with System;

--  Calls from the engine to the Ada procedures overriding the virtual methods of TextServerExtension.
package Godot.Virtuals.TextServerExtension is

   pragma Warnings (Off, "unit*is not referenced");

   generic
      type Extended is new Godot.TextServerExtension.TextServerExtension with private;
      Callback :
        access function
          (Self          : in out Extended;
           Feature_Value : Godot.TextServer.Feature)
          return Boolean;
   procedure Has_Feature (Instance, Arguments, Result : System.Address);

   generic
      type Extended is new Godot.TextServerExtension.TextServerExtension with private;
      Callback :
        access function
          (Self : in out Extended)
          return Godot.GString;
   procedure Get_Name (Instance, Arguments, Result : System.Address);

   generic
      type Extended is new Godot.TextServerExtension.TextServerExtension with private;
      Callback :
        access function
          (Self : in out Extended)
          return Godot.GString;
   procedure Get_Short_Name (Instance, Arguments, Result : System.Address);

   generic
      type Extended is new Godot.TextServerExtension.TextServerExtension with private;
      Callback :
        access function
          (Self : in out Extended)
          return Long_Long_Integer;
   procedure Get_Features (Instance, Arguments, Result : System.Address);

   generic
      type Extended is new Godot.TextServerExtension.TextServerExtension with private;
      Callback :
        access procedure
          (Self      : in out Extended;
           Rid_Value : Godot.RID);
   procedure Free_Rid (Instance, Arguments, Result : System.Address);

   generic
      type Extended is new Godot.TextServerExtension.TextServerExtension with private;
      Callback :
        access function
          (Self      : in out Extended;
           Rid_Value : Godot.RID)
          return Boolean;
   procedure Has (Instance, Arguments, Result : System.Address);

   generic
      type Extended is new Godot.TextServerExtension.TextServerExtension with private;
      Callback :
        access function
          (Self     : in out Extended;
           Filename : Godot.GString)
          return Boolean;
   procedure Load_Support_Data (Instance, Arguments, Result : System.Address);

   generic
      type Extended is new Godot.TextServerExtension.TextServerExtension with private;
      Callback :
        access function
          (Self : in out Extended)
          return Godot.GString;
   procedure Get_Support_Data_Filename (Instance, Arguments, Result : System.Address);

   generic
      type Extended is new Godot.TextServerExtension.TextServerExtension with private;
      Callback :
        access function
          (Self : in out Extended)
          return Godot.GString;
   procedure Get_Support_Data_Info (Instance, Arguments, Result : System.Address);

   generic
      type Extended is new Godot.TextServerExtension.TextServerExtension with private;
      Callback :
        access function
          (Self     : in out Extended;
           Filename : Godot.GString)
          return Boolean;
   procedure Save_Support_Data (Instance, Arguments, Result : System.Address);

   generic
      type Extended is new Godot.TextServerExtension.TextServerExtension with private;
      Callback :
        access function
          (Self : in out Extended)
          return Godot.PackedByteArray;
   procedure Get_Support_Data (Instance, Arguments, Result : System.Address);

   generic
      type Extended is new Godot.TextServerExtension.TextServerExtension with private;
      Callback :
        access function
          (Self   : in out Extended;
           Locale : Godot.GString)
          return Boolean;
   procedure Is_Locale_Using_Support_Data (Instance, Arguments, Result : System.Address);

   generic
      type Extended is new Godot.TextServerExtension.TextServerExtension with private;
      Callback :
        access function
          (Self   : in out Extended;
           Locale : Godot.GString)
          return Boolean;
   procedure Is_Locale_Right_To_Left (Instance, Arguments, Result : System.Address);

   generic
      type Extended is new Godot.TextServerExtension.TextServerExtension with private;
      Callback :
        access function
          (Self : in out Extended;
           Name : Godot.GString)
          return Long_Long_Integer;
   procedure Name_To_Tag (Instance, Arguments, Result : System.Address);

   generic
      type Extended is new Godot.TextServerExtension.TextServerExtension with private;
      Callback :
        access function
          (Self : in out Extended;
           Tag  : Long_Long_Integer)
          return Godot.GString;
   procedure Tag_To_Name (Instance, Arguments, Result : System.Address);

   generic
      type Extended is new Godot.TextServerExtension.TextServerExtension with private;
      Callback :
        access function
          (Self : in out Extended)
          return Godot.RID;
   procedure Create_Font (Instance, Arguments, Result : System.Address);

   generic
      type Extended is new Godot.TextServerExtension.TextServerExtension with private;
      Callback :
        access function
          (Self     : in out Extended;
           Font_Rid : Godot.RID)
          return Godot.RID;
   procedure Create_Font_Linked_Variation (Instance, Arguments, Result : System.Address);

   generic
      type Extended is new Godot.TextServerExtension.TextServerExtension with private;
      Callback :
        access procedure
          (Self     : in out Extended;
           Font_Rid : Godot.RID;
           Data     : Godot.PackedByteArray);
   procedure Font_Set_Data (Instance, Arguments, Result : System.Address);

   generic
      type Extended is new Godot.TextServerExtension.TextServerExtension with private;
      Callback :
        access procedure
          (Self      : in out Extended;
           Font_Rid  : Godot.RID;
           Data_Ptr  : System.Address;
           Data_Size : Long_Long_Integer);
   procedure Font_Set_Data_Ptr (Instance, Arguments, Result : System.Address);

   generic
      type Extended is new Godot.TextServerExtension.TextServerExtension with private;
      Callback :
        access function
          (Self     : in out Extended;
           Font_Rid : Godot.RID)
          return Boolean;
   procedure Font_Validate (Instance, Arguments, Result : System.Address);

   generic
      type Extended is new Godot.TextServerExtension.TextServerExtension with private;
      Callback :
        access procedure
          (Self       : in out Extended;
           Font_Rid   : Godot.RID;
           Face_Index : Long_Long_Integer);
   procedure Font_Set_Face_Index (Instance, Arguments, Result : System.Address);

   generic
      type Extended is new Godot.TextServerExtension.TextServerExtension with private;
      Callback :
        access function
          (Self     : in out Extended;
           Font_Rid : Godot.RID)
          return Long_Long_Integer;
   procedure Font_Get_Face_Index (Instance, Arguments, Result : System.Address);

   generic
      type Extended is new Godot.TextServerExtension.TextServerExtension with private;
      Callback :
        access function
          (Self     : in out Extended;
           Font_Rid : Godot.RID)
          return Long_Long_Integer;
   procedure Font_Get_Face_Count (Instance, Arguments, Result : System.Address);

   generic
      type Extended is new Godot.TextServerExtension.TextServerExtension with private;
      Callback :
        access procedure
          (Self     : in out Extended;
           Font_Rid : Godot.RID;
           Style    : Godot.TextServer.FontStyle);
   procedure Font_Set_Style (Instance, Arguments, Result : System.Address);

   generic
      type Extended is new Godot.TextServerExtension.TextServerExtension with private;
      Callback :
        access function
          (Self     : in out Extended;
           Font_Rid : Godot.RID)
          return Godot.TextServer.FontStyle;
   procedure Font_Get_Style (Instance, Arguments, Result : System.Address);

   generic
      type Extended is new Godot.TextServerExtension.TextServerExtension with private;
      Callback :
        access procedure
          (Self     : in out Extended;
           Font_Rid : Godot.RID;
           Name     : Godot.GString);
   procedure Font_Set_Name (Instance, Arguments, Result : System.Address);

   generic
      type Extended is new Godot.TextServerExtension.TextServerExtension with private;
      Callback :
        access function
          (Self     : in out Extended;
           Font_Rid : Godot.RID)
          return Godot.GString;
   procedure Font_Get_Name (Instance, Arguments, Result : System.Address);

   generic
      type Extended is new Godot.TextServerExtension.TextServerExtension with private;
      Callback :
        access function
          (Self     : in out Extended;
           Font_Rid : Godot.RID)
          return Godot.Dictionary;
   procedure Font_Get_Ot_Name_Strings (Instance, Arguments, Result : System.Address);

   generic
      type Extended is new Godot.TextServerExtension.TextServerExtension with private;
      Callback :
        access procedure
          (Self       : in out Extended;
           Font_Rid   : Godot.RID;
           Name_Style : Godot.GString);
   procedure Font_Set_Style_Name (Instance, Arguments, Result : System.Address);

   generic
      type Extended is new Godot.TextServerExtension.TextServerExtension with private;
      Callback :
        access function
          (Self     : in out Extended;
           Font_Rid : Godot.RID)
          return Godot.GString;
   procedure Font_Get_Style_Name (Instance, Arguments, Result : System.Address);

   generic
      type Extended is new Godot.TextServerExtension.TextServerExtension with private;
      Callback :
        access procedure
          (Self     : in out Extended;
           Font_Rid : Godot.RID;
           Weight   : Long_Long_Integer);
   procedure Font_Set_Weight (Instance, Arguments, Result : System.Address);

   generic
      type Extended is new Godot.TextServerExtension.TextServerExtension with private;
      Callback :
        access function
          (Self     : in out Extended;
           Font_Rid : Godot.RID)
          return Long_Long_Integer;
   procedure Font_Get_Weight (Instance, Arguments, Result : System.Address);

   generic
      type Extended is new Godot.TextServerExtension.TextServerExtension with private;
      Callback :
        access procedure
          (Self     : in out Extended;
           Font_Rid : Godot.RID;
           Stretch  : Long_Long_Integer);
   procedure Font_Set_Stretch (Instance, Arguments, Result : System.Address);

   generic
      type Extended is new Godot.TextServerExtension.TextServerExtension with private;
      Callback :
        access function
          (Self     : in out Extended;
           Font_Rid : Godot.RID)
          return Long_Long_Integer;
   procedure Font_Get_Stretch (Instance, Arguments, Result : System.Address);

   generic
      type Extended is new Godot.TextServerExtension.TextServerExtension with private;
      Callback :
        access procedure
          (Self         : in out Extended;
           Font_Rid     : Godot.RID;
           Antialiasing : Godot.TextServer.FontAntialiasing);
   procedure Font_Set_Antialiasing (Instance, Arguments, Result : System.Address);

   generic
      type Extended is new Godot.TextServerExtension.TextServerExtension with private;
      Callback :
        access function
          (Self     : in out Extended;
           Font_Rid : Godot.RID)
          return Godot.TextServer.FontAntialiasing;
   procedure Font_Get_Antialiasing (Instance, Arguments, Result : System.Address);

   generic
      type Extended is new Godot.TextServerExtension.TextServerExtension with private;
      Callback :
        access procedure
          (Self                     : in out Extended;
           Font_Rid                 : Godot.RID;
           Disable_Embedded_Bitmaps : Boolean);
   procedure Font_Set_Disable_Embedded_Bitmaps (Instance, Arguments, Result : System.Address);

   generic
      type Extended is new Godot.TextServerExtension.TextServerExtension with private;
      Callback :
        access function
          (Self     : in out Extended;
           Font_Rid : Godot.RID)
          return Boolean;
   procedure Font_Get_Disable_Embedded_Bitmaps (Instance, Arguments, Result : System.Address);

   generic
      type Extended is new Godot.TextServerExtension.TextServerExtension with private;
      Callback :
        access procedure
          (Self             : in out Extended;
           Font_Rid         : Godot.RID;
           Generate_Mipmaps : Boolean);
   procedure Font_Set_Generate_Mipmaps (Instance, Arguments, Result : System.Address);

   generic
      type Extended is new Godot.TextServerExtension.TextServerExtension with private;
      Callback :
        access function
          (Self     : in out Extended;
           Font_Rid : Godot.RID)
          return Boolean;
   procedure Font_Get_Generate_Mipmaps (Instance, Arguments, Result : System.Address);

   generic
      type Extended is new Godot.TextServerExtension.TextServerExtension with private;
      Callback :
        access procedure
          (Self     : in out Extended;
           Font_Rid : Godot.RID;
           Msdf     : Boolean);
   procedure Font_Set_Multichannel_Signed_Distance_Field (Instance, Arguments, Result : System.Address);

   generic
      type Extended is new Godot.TextServerExtension.TextServerExtension with private;
      Callback :
        access function
          (Self     : in out Extended;
           Font_Rid : Godot.RID)
          return Boolean;
   procedure Font_Is_Multichannel_Signed_Distance_Field (Instance, Arguments, Result : System.Address);

   generic
      type Extended is new Godot.TextServerExtension.TextServerExtension with private;
      Callback :
        access procedure
          (Self             : in out Extended;
           Font_Rid         : Godot.RID;
           Msdf_Pixel_Range : Long_Long_Integer);
   procedure Font_Set_Msdf_Pixel_Range (Instance, Arguments, Result : System.Address);

   generic
      type Extended is new Godot.TextServerExtension.TextServerExtension with private;
      Callback :
        access function
          (Self     : in out Extended;
           Font_Rid : Godot.RID)
          return Long_Long_Integer;
   procedure Font_Get_Msdf_Pixel_Range (Instance, Arguments, Result : System.Address);

   generic
      type Extended is new Godot.TextServerExtension.TextServerExtension with private;
      Callback :
        access procedure
          (Self      : in out Extended;
           Font_Rid  : Godot.RID;
           Msdf_Size : Long_Long_Integer);
   procedure Font_Set_Msdf_Size (Instance, Arguments, Result : System.Address);

   generic
      type Extended is new Godot.TextServerExtension.TextServerExtension with private;
      Callback :
        access function
          (Self     : in out Extended;
           Font_Rid : Godot.RID)
          return Long_Long_Integer;
   procedure Font_Get_Msdf_Size (Instance, Arguments, Result : System.Address);

   generic
      type Extended is new Godot.TextServerExtension.TextServerExtension with private;
      Callback :
        access procedure
          (Self       : in out Extended;
           Font_Rid   : Godot.RID;
           Fixed_Size : Long_Long_Integer);
   procedure Font_Set_Fixed_Size (Instance, Arguments, Result : System.Address);

   generic
      type Extended is new Godot.TextServerExtension.TextServerExtension with private;
      Callback :
        access function
          (Self     : in out Extended;
           Font_Rid : Godot.RID)
          return Long_Long_Integer;
   procedure Font_Get_Fixed_Size (Instance, Arguments, Result : System.Address);

   generic
      type Extended is new Godot.TextServerExtension.TextServerExtension with private;
      Callback :
        access procedure
          (Self                  : in out Extended;
           Font_Rid              : Godot.RID;
           Fixed_Size_Scale_Mode : Godot.TextServer.FixedSizeScaleMode);
   procedure Font_Set_Fixed_Size_Scale_Mode (Instance, Arguments, Result : System.Address);

   generic
      type Extended is new Godot.TextServerExtension.TextServerExtension with private;
      Callback :
        access function
          (Self     : in out Extended;
           Font_Rid : Godot.RID)
          return Godot.TextServer.FixedSizeScaleMode;
   procedure Font_Get_Fixed_Size_Scale_Mode (Instance, Arguments, Result : System.Address);

   generic
      type Extended is new Godot.TextServerExtension.TextServerExtension with private;
      Callback :
        access procedure
          (Self                  : in out Extended;
           Font_Rid              : Godot.RID;
           Allow_System_Fallback : Boolean);
   procedure Font_Set_Allow_System_Fallback (Instance, Arguments, Result : System.Address);

   generic
      type Extended is new Godot.TextServerExtension.TextServerExtension with private;
      Callback :
        access function
          (Self     : in out Extended;
           Font_Rid : Godot.RID)
          return Boolean;
   procedure Font_Is_Allow_System_Fallback (Instance, Arguments, Result : System.Address);

   generic
      type Extended is new Godot.TextServerExtension.TextServerExtension with private;
      Callback :
        access procedure
          (Self : in out Extended);
   procedure Font_Clear_System_Fallback_Cache (Instance, Arguments, Result : System.Address);

   generic
      type Extended is new Godot.TextServerExtension.TextServerExtension with private;
      Callback :
        access procedure
          (Self             : in out Extended;
           Font_Rid         : Godot.RID;
           Force_Autohinter : Boolean);
   procedure Font_Set_Force_Autohinter (Instance, Arguments, Result : System.Address);

   generic
      type Extended is new Godot.TextServerExtension.TextServerExtension with private;
      Callback :
        access function
          (Self     : in out Extended;
           Font_Rid : Godot.RID)
          return Boolean;
   procedure Font_Is_Force_Autohinter (Instance, Arguments, Result : System.Address);

   generic
      type Extended is new Godot.TextServerExtension.TextServerExtension with private;
      Callback :
        access procedure
          (Self     : in out Extended;
           Font_Rid : Godot.RID;
           Modulate : Boolean);
   procedure Font_Set_Modulate_Color_Glyphs (Instance, Arguments, Result : System.Address);

   generic
      type Extended is new Godot.TextServerExtension.TextServerExtension with private;
      Callback :
        access function
          (Self     : in out Extended;
           Font_Rid : Godot.RID)
          return Boolean;
   procedure Font_Is_Modulate_Color_Glyphs (Instance, Arguments, Result : System.Address);

   generic
      type Extended is new Godot.TextServerExtension.TextServerExtension with private;
      Callback :
        access function
          (Self     : in out Extended;
           Font_Rid : Godot.RID)
          return Long_Long_Integer;
   procedure Font_Get_Palette_Count (Instance, Arguments, Result : System.Address);

   generic
      type Extended is new Godot.TextServerExtension.TextServerExtension with private;
      Callback :
        access function
          (Self     : in out Extended;
           Font_Rid : Godot.RID;
           Index    : Long_Long_Integer)
          return Godot.GString;
   procedure Font_Get_Palette_Name (Instance, Arguments, Result : System.Address);

   generic
      type Extended is new Godot.TextServerExtension.TextServerExtension with private;
      Callback :
        access function
          (Self     : in out Extended;
           Font_Rid : Godot.RID;
           Index    : Long_Long_Integer)
          return Godot.PackedColorArray;
   procedure Font_Get_Palette_Colors (Instance, Arguments, Result : System.Address);

   generic
      type Extended is new Godot.TextServerExtension.TextServerExtension with private;
      Callback :
        access procedure
          (Self     : in out Extended;
           Font_Rid : Godot.RID;
           Colors   : Godot.PackedColorArray);
   procedure Font_Set_Palette_Custom_Colors (Instance, Arguments, Result : System.Address);

   generic
      type Extended is new Godot.TextServerExtension.TextServerExtension with private;
      Callback :
        access function
          (Self     : in out Extended;
           Font_Rid : Godot.RID)
          return Godot.PackedColorArray;
   procedure Font_Get_Palette_Custom_Colors (Instance, Arguments, Result : System.Address);

   generic
      type Extended is new Godot.TextServerExtension.TextServerExtension with private;
      Callback :
        access function
          (Self     : in out Extended;
           Font_Rid : Godot.RID)
          return Long_Long_Integer;
   procedure Font_Get_Used_Palette (Instance, Arguments, Result : System.Address);

   generic
      type Extended is new Godot.TextServerExtension.TextServerExtension with private;
      Callback :
        access procedure
          (Self     : in out Extended;
           Font_Rid : Godot.RID;
           Index    : Long_Long_Integer);
   procedure Font_Set_Used_Palette (Instance, Arguments, Result : System.Address);

   generic
      type Extended is new Godot.TextServerExtension.TextServerExtension with private;
      Callback :
        access procedure
          (Self          : in out Extended;
           Font_Rid      : Godot.RID;
           Hinting_Value : Godot.TextServer.Hinting);
   procedure Font_Set_Hinting (Instance, Arguments, Result : System.Address);

   generic
      type Extended is new Godot.TextServerExtension.TextServerExtension with private;
      Callback :
        access function
          (Self     : in out Extended;
           Font_Rid : Godot.RID)
          return Godot.TextServer.Hinting;
   procedure Font_Get_Hinting (Instance, Arguments, Result : System.Address);

   generic
      type Extended is new Godot.TextServerExtension.TextServerExtension with private;
      Callback :
        access procedure
          (Self                 : in out Extended;
           Font_Rid             : Godot.RID;
           Subpixel_Positioning : Godot.TextServer.SubpixelPositioning);
   procedure Font_Set_Subpixel_Positioning (Instance, Arguments, Result : System.Address);

   generic
      type Extended is new Godot.TextServerExtension.TextServerExtension with private;
      Callback :
        access function
          (Self     : in out Extended;
           Font_Rid : Godot.RID)
          return Godot.TextServer.SubpixelPositioning;
   procedure Font_Get_Subpixel_Positioning (Instance, Arguments, Result : System.Address);

   generic
      type Extended is new Godot.TextServerExtension.TextServerExtension with private;
      Callback :
        access procedure
          (Self                     : in out Extended;
           Font_Rid                 : Godot.RID;
           Keep_Rounding_Remainders : Boolean);
   procedure Font_Set_Keep_Rounding_Remainders (Instance, Arguments, Result : System.Address);

   generic
      type Extended is new Godot.TextServerExtension.TextServerExtension with private;
      Callback :
        access function
          (Self     : in out Extended;
           Font_Rid : Godot.RID)
          return Boolean;
   procedure Font_Get_Keep_Rounding_Remainders (Instance, Arguments, Result : System.Address);

   generic
      type Extended is new Godot.TextServerExtension.TextServerExtension with private;
      Callback :
        access procedure
          (Self     : in out Extended;
           Font_Rid : Godot.RID;
           Strength : Long_Float);
   procedure Font_Set_Embolden (Instance, Arguments, Result : System.Address);

   generic
      type Extended is new Godot.TextServerExtension.TextServerExtension with private;
      Callback :
        access function
          (Self     : in out Extended;
           Font_Rid : Godot.RID)
          return Long_Float;
   procedure Font_Get_Embolden (Instance, Arguments, Result : System.Address);

   generic
      type Extended is new Godot.TextServerExtension.TextServerExtension with private;
      Callback :
        access procedure
          (Self     : in out Extended;
           Font_Rid : Godot.RID;
           Spacing  : Godot.TextServer.SpacingType;
           Value    : Long_Long_Integer);
   procedure Font_Set_Spacing (Instance, Arguments, Result : System.Address);

   generic
      type Extended is new Godot.TextServerExtension.TextServerExtension with private;
      Callback :
        access function
          (Self     : in out Extended;
           Font_Rid : Godot.RID;
           Spacing  : Godot.TextServer.SpacingType)
          return Long_Long_Integer;
   procedure Font_Get_Spacing (Instance, Arguments, Result : System.Address);

   generic
      type Extended is new Godot.TextServerExtension.TextServerExtension with private;
      Callback :
        access procedure
          (Self            : in out Extended;
           Font_Rid        : Godot.RID;
           Baseline_Offset : Long_Float);
   procedure Font_Set_Baseline_Offset (Instance, Arguments, Result : System.Address);

   generic
      type Extended is new Godot.TextServerExtension.TextServerExtension with private;
      Callback :
        access function
          (Self     : in out Extended;
           Font_Rid : Godot.RID)
          return Long_Float;
   procedure Font_Get_Baseline_Offset (Instance, Arguments, Result : System.Address);

   generic
      type Extended is new Godot.TextServerExtension.TextServerExtension with private;
      Callback :
        access procedure
          (Self      : in out Extended;
           Font_Rid  : Godot.RID;
           Transform : Godot.Transform2D);
   procedure Font_Set_Transform (Instance, Arguments, Result : System.Address);

   generic
      type Extended is new Godot.TextServerExtension.TextServerExtension with private;
      Callback :
        access function
          (Self     : in out Extended;
           Font_Rid : Godot.RID)
          return Godot.Transform2D;
   procedure Font_Get_Transform (Instance, Arguments, Result : System.Address);

   generic
      type Extended is new Godot.TextServerExtension.TextServerExtension with private;
      Callback :
        access procedure
          (Self                  : in out Extended;
           Font_Rid              : Godot.RID;
           Variation_Coordinates : Godot.Dictionary);
   procedure Font_Set_Variation_Coordinates (Instance, Arguments, Result : System.Address);

   generic
      type Extended is new Godot.TextServerExtension.TextServerExtension with private;
      Callback :
        access function
          (Self     : in out Extended;
           Font_Rid : Godot.RID)
          return Godot.Dictionary;
   procedure Font_Get_Variation_Coordinates (Instance, Arguments, Result : System.Address);

   generic
      type Extended is new Godot.TextServerExtension.TextServerExtension with private;
      Callback :
        access procedure
          (Self         : in out Extended;
           Font_Rid     : Godot.RID;
           Oversampling : Long_Float);
   procedure Font_Set_Oversampling (Instance, Arguments, Result : System.Address);

   generic
      type Extended is new Godot.TextServerExtension.TextServerExtension with private;
      Callback :
        access function
          (Self     : in out Extended;
           Font_Rid : Godot.RID)
          return Long_Float;
   procedure Font_Get_Oversampling (Instance, Arguments, Result : System.Address);

   generic
      type Extended is new Godot.TextServerExtension.TextServerExtension with private;
      Callback :
        access function
          (Self     : in out Extended;
           Font_Rid : Godot.RID)
          return Godot.GArray;
   procedure Font_Get_Size_Cache_List (Instance, Arguments, Result : System.Address);

   generic
      type Extended is new Godot.TextServerExtension.TextServerExtension with private;
      Callback :
        access procedure
          (Self     : in out Extended;
           Font_Rid : Godot.RID);
   procedure Font_Clear_Size_Cache (Instance, Arguments, Result : System.Address);

   generic
      type Extended is new Godot.TextServerExtension.TextServerExtension with private;
      Callback :
        access procedure
          (Self     : in out Extended;
           Font_Rid : Godot.RID;
           Size     : Godot.Vector2i);
   procedure Font_Remove_Size_Cache (Instance, Arguments, Result : System.Address);

   generic
      type Extended is new Godot.TextServerExtension.TextServerExtension with private;
      Callback :
        access function
          (Self     : in out Extended;
           Font_Rid : Godot.RID)
          return Godot.GArray;
   procedure Font_Get_Size_Cache_Info (Instance, Arguments, Result : System.Address);

   generic
      type Extended is new Godot.TextServerExtension.TextServerExtension with private;
      Callback :
        access procedure
          (Self     : in out Extended;
           Font_Rid : Godot.RID;
           Size     : Long_Long_Integer;
           Ascent   : Long_Float);
   procedure Font_Set_Ascent (Instance, Arguments, Result : System.Address);

   generic
      type Extended is new Godot.TextServerExtension.TextServerExtension with private;
      Callback :
        access function
          (Self     : in out Extended;
           Font_Rid : Godot.RID;
           Size     : Long_Long_Integer)
          return Long_Float;
   procedure Font_Get_Ascent (Instance, Arguments, Result : System.Address);

   generic
      type Extended is new Godot.TextServerExtension.TextServerExtension with private;
      Callback :
        access procedure
          (Self     : in out Extended;
           Font_Rid : Godot.RID;
           Size     : Long_Long_Integer;
           Descent  : Long_Float);
   procedure Font_Set_Descent (Instance, Arguments, Result : System.Address);

   generic
      type Extended is new Godot.TextServerExtension.TextServerExtension with private;
      Callback :
        access function
          (Self     : in out Extended;
           Font_Rid : Godot.RID;
           Size     : Long_Long_Integer)
          return Long_Float;
   procedure Font_Get_Descent (Instance, Arguments, Result : System.Address);

   generic
      type Extended is new Godot.TextServerExtension.TextServerExtension with private;
      Callback :
        access procedure
          (Self               : in out Extended;
           Font_Rid           : Godot.RID;
           Size               : Long_Long_Integer;
           Underline_Position : Long_Float);
   procedure Font_Set_Underline_Position (Instance, Arguments, Result : System.Address);

   generic
      type Extended is new Godot.TextServerExtension.TextServerExtension with private;
      Callback :
        access function
          (Self     : in out Extended;
           Font_Rid : Godot.RID;
           Size     : Long_Long_Integer)
          return Long_Float;
   procedure Font_Get_Underline_Position (Instance, Arguments, Result : System.Address);

   generic
      type Extended is new Godot.TextServerExtension.TextServerExtension with private;
      Callback :
        access procedure
          (Self                : in out Extended;
           Font_Rid            : Godot.RID;
           Size                : Long_Long_Integer;
           Underline_Thickness : Long_Float);
   procedure Font_Set_Underline_Thickness (Instance, Arguments, Result : System.Address);

   generic
      type Extended is new Godot.TextServerExtension.TextServerExtension with private;
      Callback :
        access function
          (Self     : in out Extended;
           Font_Rid : Godot.RID;
           Size     : Long_Long_Integer)
          return Long_Float;
   procedure Font_Get_Underline_Thickness (Instance, Arguments, Result : System.Address);

   generic
      type Extended is new Godot.TextServerExtension.TextServerExtension with private;
      Callback :
        access procedure
          (Self     : in out Extended;
           Font_Rid : Godot.RID;
           Size     : Long_Long_Integer;
           Scale    : Long_Float);
   procedure Font_Set_Scale (Instance, Arguments, Result : System.Address);

   generic
      type Extended is new Godot.TextServerExtension.TextServerExtension with private;
      Callback :
        access function
          (Self     : in out Extended;
           Font_Rid : Godot.RID;
           Size     : Long_Long_Integer)
          return Long_Float;
   procedure Font_Get_Scale (Instance, Arguments, Result : System.Address);

   generic
      type Extended is new Godot.TextServerExtension.TextServerExtension with private;
      Callback :
        access function
          (Self     : in out Extended;
           Font_Rid : Godot.RID;
           Size     : Godot.Vector2i)
          return Long_Long_Integer;
   procedure Font_Get_Texture_Count (Instance, Arguments, Result : System.Address);

   generic
      type Extended is new Godot.TextServerExtension.TextServerExtension with private;
      Callback :
        access procedure
          (Self     : in out Extended;
           Font_Rid : Godot.RID;
           Size     : Godot.Vector2i);
   procedure Font_Clear_Textures (Instance, Arguments, Result : System.Address);

   generic
      type Extended is new Godot.TextServerExtension.TextServerExtension with private;
      Callback :
        access procedure
          (Self          : in out Extended;
           Font_Rid      : Godot.RID;
           Size          : Godot.Vector2i;
           Texture_Index : Long_Long_Integer);
   procedure Font_Remove_Texture (Instance, Arguments, Result : System.Address);

   generic
      type Extended is new Godot.TextServerExtension.TextServerExtension with private;
      Callback :
        access procedure
          (Self          : in out Extended;
           Font_Rid      : Godot.RID;
           Size          : Godot.Vector2i;
           Texture_Index : Long_Long_Integer;
           Image_Value   : Godot.Image.Image'Class);
   procedure Font_Set_Texture_Image (Instance, Arguments, Result : System.Address);

   generic
      type Extended is new Godot.TextServerExtension.TextServerExtension with private;
      Callback :
        access function
          (Self          : in out Extended;
           Font_Rid      : Godot.RID;
           Size          : Godot.Vector2i;
           Texture_Index : Long_Long_Integer)
          return Godot.Image.Image'Class;
   procedure Font_Get_Texture_Image (Instance, Arguments, Result : System.Address);

   generic
      type Extended is new Godot.TextServerExtension.TextServerExtension with private;
      Callback :
        access procedure
          (Self          : in out Extended;
           Font_Rid      : Godot.RID;
           Size          : Godot.Vector2i;
           Texture_Index : Long_Long_Integer;
           Offset        : Godot.PackedInt32Array);
   procedure Font_Set_Texture_Offsets (Instance, Arguments, Result : System.Address);

   generic
      type Extended is new Godot.TextServerExtension.TextServerExtension with private;
      Callback :
        access function
          (Self          : in out Extended;
           Font_Rid      : Godot.RID;
           Size          : Godot.Vector2i;
           Texture_Index : Long_Long_Integer)
          return Godot.PackedInt32Array;
   procedure Font_Get_Texture_Offsets (Instance, Arguments, Result : System.Address);

   generic
      type Extended is new Godot.TextServerExtension.TextServerExtension with private;
      Callback :
        access function
          (Self     : in out Extended;
           Font_Rid : Godot.RID;
           Size     : Godot.Vector2i)
          return Godot.PackedInt32Array;
   procedure Font_Get_Glyph_List (Instance, Arguments, Result : System.Address);

   generic
      type Extended is new Godot.TextServerExtension.TextServerExtension with private;
      Callback :
        access procedure
          (Self     : in out Extended;
           Font_Rid : Godot.RID;
           Size     : Godot.Vector2i);
   procedure Font_Clear_Glyphs (Instance, Arguments, Result : System.Address);

   generic
      type Extended is new Godot.TextServerExtension.TextServerExtension with private;
      Callback :
        access procedure
          (Self     : in out Extended;
           Font_Rid : Godot.RID;
           Size     : Godot.Vector2i;
           Glyph    : Long_Long_Integer);
   procedure Font_Remove_Glyph (Instance, Arguments, Result : System.Address);

   generic
      type Extended is new Godot.TextServerExtension.TextServerExtension with private;
      Callback :
        access function
          (Self     : in out Extended;
           Font_Rid : Godot.RID;
           Size     : Long_Long_Integer;
           Glyph    : Long_Long_Integer)
          return Godot.Vector2;
   procedure Font_Get_Glyph_Advance (Instance, Arguments, Result : System.Address);

   generic
      type Extended is new Godot.TextServerExtension.TextServerExtension with private;
      Callback :
        access procedure
          (Self     : in out Extended;
           Font_Rid : Godot.RID;
           Size     : Long_Long_Integer;
           Glyph    : Long_Long_Integer;
           Advance  : Godot.Vector2);
   procedure Font_Set_Glyph_Advance (Instance, Arguments, Result : System.Address);

   generic
      type Extended is new Godot.TextServerExtension.TextServerExtension with private;
      Callback :
        access function
          (Self     : in out Extended;
           Font_Rid : Godot.RID;
           Size     : Godot.Vector2i;
           Glyph    : Long_Long_Integer)
          return Godot.Vector2;
   procedure Font_Get_Glyph_Offset (Instance, Arguments, Result : System.Address);

   generic
      type Extended is new Godot.TextServerExtension.TextServerExtension with private;
      Callback :
        access procedure
          (Self     : in out Extended;
           Font_Rid : Godot.RID;
           Size     : Godot.Vector2i;
           Glyph    : Long_Long_Integer;
           Offset   : Godot.Vector2);
   procedure Font_Set_Glyph_Offset (Instance, Arguments, Result : System.Address);

   generic
      type Extended is new Godot.TextServerExtension.TextServerExtension with private;
      Callback :
        access function
          (Self     : in out Extended;
           Font_Rid : Godot.RID;
           Size     : Godot.Vector2i;
           Glyph    : Long_Long_Integer)
          return Godot.Vector2;
   procedure Font_Get_Glyph_Size (Instance, Arguments, Result : System.Address);

   generic
      type Extended is new Godot.TextServerExtension.TextServerExtension with private;
      Callback :
        access procedure
          (Self     : in out Extended;
           Font_Rid : Godot.RID;
           Size     : Godot.Vector2i;
           Glyph    : Long_Long_Integer;
           Gl_Size  : Godot.Vector2);
   procedure Font_Set_Glyph_Size (Instance, Arguments, Result : System.Address);

   generic
      type Extended is new Godot.TextServerExtension.TextServerExtension with private;
      Callback :
        access function
          (Self     : in out Extended;
           Font_Rid : Godot.RID;
           Size     : Godot.Vector2i;
           Glyph    : Long_Long_Integer)
          return Godot.Rect2;
   procedure Font_Get_Glyph_Uv_Rect (Instance, Arguments, Result : System.Address);

   generic
      type Extended is new Godot.TextServerExtension.TextServerExtension with private;
      Callback :
        access procedure
          (Self     : in out Extended;
           Font_Rid : Godot.RID;
           Size     : Godot.Vector2i;
           Glyph    : Long_Long_Integer;
           Uv_Rect  : Godot.Rect2);
   procedure Font_Set_Glyph_Uv_Rect (Instance, Arguments, Result : System.Address);

   generic
      type Extended is new Godot.TextServerExtension.TextServerExtension with private;
      Callback :
        access function
          (Self     : in out Extended;
           Font_Rid : Godot.RID;
           Size     : Godot.Vector2i;
           Glyph    : Long_Long_Integer)
          return Long_Long_Integer;
   procedure Font_Get_Glyph_Texture_Idx (Instance, Arguments, Result : System.Address);

   generic
      type Extended is new Godot.TextServerExtension.TextServerExtension with private;
      Callback :
        access procedure
          (Self        : in out Extended;
           Font_Rid    : Godot.RID;
           Size        : Godot.Vector2i;
           Glyph       : Long_Long_Integer;
           Texture_Idx : Long_Long_Integer);
   procedure Font_Set_Glyph_Texture_Idx (Instance, Arguments, Result : System.Address);

   generic
      type Extended is new Godot.TextServerExtension.TextServerExtension with private;
      Callback :
        access function
          (Self     : in out Extended;
           Font_Rid : Godot.RID;
           Size     : Godot.Vector2i;
           Glyph    : Long_Long_Integer)
          return Godot.RID;
   procedure Font_Get_Glyph_Texture_Rid (Instance, Arguments, Result : System.Address);

   generic
      type Extended is new Godot.TextServerExtension.TextServerExtension with private;
      Callback :
        access function
          (Self     : in out Extended;
           Font_Rid : Godot.RID;
           Size     : Godot.Vector2i;
           Glyph    : Long_Long_Integer)
          return Godot.Vector2;
   procedure Font_Get_Glyph_Texture_Size (Instance, Arguments, Result : System.Address);

   generic
      type Extended is new Godot.TextServerExtension.TextServerExtension with private;
      Callback :
        access function
          (Self     : in out Extended;
           Font_Rid : Godot.RID;
           Size     : Long_Long_Integer;
           Index    : Long_Long_Integer)
          return Godot.Dictionary;
   procedure Font_Get_Glyph_Contours (Instance, Arguments, Result : System.Address);

   generic
      type Extended is new Godot.TextServerExtension.TextServerExtension with private;
      Callback :
        access function
          (Self     : in out Extended;
           Font_Rid : Godot.RID;
           Size     : Long_Long_Integer)
          return Godot.GArray;
   procedure Font_Get_Kerning_List (Instance, Arguments, Result : System.Address);

   generic
      type Extended is new Godot.TextServerExtension.TextServerExtension with private;
      Callback :
        access procedure
          (Self     : in out Extended;
           Font_Rid : Godot.RID;
           Size     : Long_Long_Integer);
   procedure Font_Clear_Kerning_Map (Instance, Arguments, Result : System.Address);

   generic
      type Extended is new Godot.TextServerExtension.TextServerExtension with private;
      Callback :
        access procedure
          (Self       : in out Extended;
           Font_Rid   : Godot.RID;
           Size       : Long_Long_Integer;
           Glyph_Pair : Godot.Vector2i);
   procedure Font_Remove_Kerning (Instance, Arguments, Result : System.Address);

   generic
      type Extended is new Godot.TextServerExtension.TextServerExtension with private;
      Callback :
        access procedure
          (Self       : in out Extended;
           Font_Rid   : Godot.RID;
           Size       : Long_Long_Integer;
           Glyph_Pair : Godot.Vector2i;
           Kerning    : Godot.Vector2);
   procedure Font_Set_Kerning (Instance, Arguments, Result : System.Address);

   generic
      type Extended is new Godot.TextServerExtension.TextServerExtension with private;
      Callback :
        access function
          (Self       : in out Extended;
           Font_Rid   : Godot.RID;
           Size       : Long_Long_Integer;
           Glyph_Pair : Godot.Vector2i)
          return Godot.Vector2;
   procedure Font_Get_Kerning (Instance, Arguments, Result : System.Address);

   generic
      type Extended is new Godot.TextServerExtension.TextServerExtension with private;
      Callback :
        access function
          (Self               : in out Extended;
           Font_Rid           : Godot.RID;
           Size               : Long_Long_Integer;
           Char               : Long_Long_Integer;
           Variation_Selector : Long_Long_Integer)
          return Long_Long_Integer;
   procedure Font_Get_Glyph_Index (Instance, Arguments, Result : System.Address);

   generic
      type Extended is new Godot.TextServerExtension.TextServerExtension with private;
      Callback :
        access function
          (Self        : in out Extended;
           Font_Rid    : Godot.RID;
           Size        : Long_Long_Integer;
           Glyph_Index : Long_Long_Integer)
          return Long_Long_Integer;
   procedure Font_Get_Char_From_Glyph_Index (Instance, Arguments, Result : System.Address);

   generic
      type Extended is new Godot.TextServerExtension.TextServerExtension with private;
      Callback :
        access function
          (Self     : in out Extended;
           Font_Rid : Godot.RID;
           Char     : Long_Long_Integer)
          return Boolean;
   procedure Font_Has_Char (Instance, Arguments, Result : System.Address);

   generic
      type Extended is new Godot.TextServerExtension.TextServerExtension with private;
      Callback :
        access function
          (Self     : in out Extended;
           Font_Rid : Godot.RID)
          return Godot.GString;
   procedure Font_Get_Supported_Chars (Instance, Arguments, Result : System.Address);

   generic
      type Extended is new Godot.TextServerExtension.TextServerExtension with private;
      Callback :
        access function
          (Self     : in out Extended;
           Font_Rid : Godot.RID)
          return Godot.PackedInt32Array;
   procedure Font_Get_Supported_Glyphs (Instance, Arguments, Result : System.Address);

   generic
      type Extended is new Godot.TextServerExtension.TextServerExtension with private;
      Callback :
        access procedure
          (Self      : in out Extended;
           Font_Rid  : Godot.RID;
           Size      : Godot.Vector2i;
           Start     : Long_Long_Integer;
           End_Value : Long_Long_Integer);
   procedure Font_Render_Range (Instance, Arguments, Result : System.Address);

   generic
      type Extended is new Godot.TextServerExtension.TextServerExtension with private;
      Callback :
        access procedure
          (Self     : in out Extended;
           Font_Rid : Godot.RID;
           Size     : Godot.Vector2i;
           Index    : Long_Long_Integer);
   procedure Font_Render_Glyph (Instance, Arguments, Result : System.Address);

   generic
      type Extended is new Godot.TextServerExtension.TextServerExtension with private;
      Callback :
        access procedure
          (Self         : in out Extended;
           Font_Rid     : Godot.RID;
           Canvas       : Godot.RID;
           Size         : Long_Long_Integer;
           Pos          : Godot.Vector2;
           Index        : Long_Long_Integer;
           Color_Value  : Godot.Color;
           Oversampling : Float);
   procedure Font_Draw_Glyph (Instance, Arguments, Result : System.Address);

   generic
      type Extended is new Godot.TextServerExtension.TextServerExtension with private;
      Callback :
        access procedure
          (Self         : in out Extended;
           Font_Rid     : Godot.RID;
           Canvas       : Godot.RID;
           Size         : Long_Long_Integer;
           Outline_Size : Long_Long_Integer;
           Pos          : Godot.Vector2;
           Index        : Long_Long_Integer;
           Color_Value  : Godot.Color;
           Oversampling : Float);
   procedure Font_Draw_Glyph_Outline (Instance, Arguments, Result : System.Address);

   generic
      type Extended is new Godot.TextServerExtension.TextServerExtension with private;
      Callback :
        access function
          (Self     : in out Extended;
           Font_Rid : Godot.RID;
           Language : Godot.GString)
          return Boolean;
   procedure Font_Is_Language_Supported (Instance, Arguments, Result : System.Address);

   generic
      type Extended is new Godot.TextServerExtension.TextServerExtension with private;
      Callback :
        access procedure
          (Self      : in out Extended;
           Font_Rid  : Godot.RID;
           Language  : Godot.GString;
           Supported : Boolean);
   procedure Font_Set_Language_Support_Override (Instance, Arguments, Result : System.Address);

   generic
      type Extended is new Godot.TextServerExtension.TextServerExtension with private;
      Callback :
        access function
          (Self     : in out Extended;
           Font_Rid : Godot.RID;
           Language : Godot.GString)
          return Boolean;
   procedure Font_Get_Language_Support_Override (Instance, Arguments, Result : System.Address);

   generic
      type Extended is new Godot.TextServerExtension.TextServerExtension with private;
      Callback :
        access procedure
          (Self     : in out Extended;
           Font_Rid : Godot.RID;
           Language : Godot.GString);
   procedure Font_Remove_Language_Support_Override (Instance, Arguments, Result : System.Address);

   generic
      type Extended is new Godot.TextServerExtension.TextServerExtension with private;
      Callback :
        access function
          (Self     : in out Extended;
           Font_Rid : Godot.RID)
          return Godot.PackedStringArray;
   procedure Font_Get_Language_Support_Overrides (Instance, Arguments, Result : System.Address);

   generic
      type Extended is new Godot.TextServerExtension.TextServerExtension with private;
      Callback :
        access function
          (Self     : in out Extended;
           Font_Rid : Godot.RID;
           Script   : Godot.GString)
          return Boolean;
   procedure Font_Is_Script_Supported (Instance, Arguments, Result : System.Address);

   generic
      type Extended is new Godot.TextServerExtension.TextServerExtension with private;
      Callback :
        access procedure
          (Self      : in out Extended;
           Font_Rid  : Godot.RID;
           Script    : Godot.GString;
           Supported : Boolean);
   procedure Font_Set_Script_Support_Override (Instance, Arguments, Result : System.Address);

   generic
      type Extended is new Godot.TextServerExtension.TextServerExtension with private;
      Callback :
        access function
          (Self     : in out Extended;
           Font_Rid : Godot.RID;
           Script   : Godot.GString)
          return Boolean;
   procedure Font_Get_Script_Support_Override (Instance, Arguments, Result : System.Address);

   generic
      type Extended is new Godot.TextServerExtension.TextServerExtension with private;
      Callback :
        access procedure
          (Self     : in out Extended;
           Font_Rid : Godot.RID;
           Script   : Godot.GString);
   procedure Font_Remove_Script_Support_Override (Instance, Arguments, Result : System.Address);

   generic
      type Extended is new Godot.TextServerExtension.TextServerExtension with private;
      Callback :
        access function
          (Self     : in out Extended;
           Font_Rid : Godot.RID)
          return Godot.PackedStringArray;
   procedure Font_Get_Script_Support_Overrides (Instance, Arguments, Result : System.Address);

   generic
      type Extended is new Godot.TextServerExtension.TextServerExtension with private;
      Callback :
        access procedure
          (Self      : in out Extended;
           Font_Rid  : Godot.RID;
           Overrides : Godot.Dictionary);
   procedure Font_Set_Opentype_Feature_Overrides (Instance, Arguments, Result : System.Address);

   generic
      type Extended is new Godot.TextServerExtension.TextServerExtension with private;
      Callback :
        access function
          (Self     : in out Extended;
           Font_Rid : Godot.RID)
          return Godot.Dictionary;
   procedure Font_Get_Opentype_Feature_Overrides (Instance, Arguments, Result : System.Address);

   generic
      type Extended is new Godot.TextServerExtension.TextServerExtension with private;
      Callback :
        access function
          (Self     : in out Extended;
           Font_Rid : Godot.RID)
          return Godot.Dictionary;
   procedure Font_Supported_Feature_List (Instance, Arguments, Result : System.Address);

   generic
      type Extended is new Godot.TextServerExtension.TextServerExtension with private;
      Callback :
        access function
          (Self     : in out Extended;
           Font_Rid : Godot.RID)
          return Godot.Dictionary;
   procedure Font_Supported_Variation_List (Instance, Arguments, Result : System.Address);

   generic
      type Extended is new Godot.TextServerExtension.TextServerExtension with private;
      Callback :
        access function
          (Self : in out Extended)
          return Long_Float;
   procedure Font_Get_Global_Oversampling (Instance, Arguments, Result : System.Address);

   generic
      type Extended is new Godot.TextServerExtension.TextServerExtension with private;
      Callback :
        access procedure
          (Self         : in out Extended;
           Oversampling : Long_Float);
   procedure Font_Set_Global_Oversampling (Instance, Arguments, Result : System.Address);

   generic
      type Extended is new Godot.TextServerExtension.TextServerExtension with private;
      Callback :
        access procedure
          (Self         : in out Extended;
           Oversampling : Long_Float);
   procedure Reference_Oversampling_Level (Instance, Arguments, Result : System.Address);

   generic
      type Extended is new Godot.TextServerExtension.TextServerExtension with private;
      Callback :
        access procedure
          (Self         : in out Extended;
           Oversampling : Long_Float);
   procedure Unreference_Oversampling_Level (Instance, Arguments, Result : System.Address);

   generic
      type Extended is new Godot.TextServerExtension.TextServerExtension with private;
      Callback :
        access function
          (Self  : in out Extended;
           Size  : Long_Long_Integer;
           Index : Long_Long_Integer)
          return Godot.Vector2;
   procedure Get_Hex_Code_Box_Size (Instance, Arguments, Result : System.Address);

   generic
      type Extended is new Godot.TextServerExtension.TextServerExtension with private;
      Callback :
        access procedure
          (Self        : in out Extended;
           Canvas      : Godot.RID;
           Size        : Long_Long_Integer;
           Pos         : Godot.Vector2;
           Index       : Long_Long_Integer;
           Color_Value : Godot.Color);
   procedure Draw_Hex_Code_Box (Instance, Arguments, Result : System.Address);

   generic
      type Extended is new Godot.TextServerExtension.TextServerExtension with private;
      Callback :
        access function
          (Self              : in out Extended;
           Direction_Value   : Godot.TextServer.Direction;
           Orientation_Value : Godot.TextServer.Orientation)
          return Godot.RID;
   procedure Create_Shaped_Text (Instance, Arguments, Result : System.Address);

   generic
      type Extended is new Godot.TextServerExtension.TextServerExtension with private;
      Callback :
        access procedure
          (Self   : in out Extended;
           Shaped : Godot.RID);
   procedure Shaped_Text_Clear (Instance, Arguments, Result : System.Address);

   generic
      type Extended is new Godot.TextServerExtension.TextServerExtension with private;
      Callback :
        access function
          (Self   : in out Extended;
           Shaped : Godot.RID)
          return Godot.RID;
   procedure Shaped_Text_Duplicate (Instance, Arguments, Result : System.Address);

   generic
      type Extended is new Godot.TextServerExtension.TextServerExtension with private;
      Callback :
        access procedure
          (Self            : in out Extended;
           Shaped          : Godot.RID;
           Direction_Value : Godot.TextServer.Direction);
   procedure Shaped_Text_Set_Direction (Instance, Arguments, Result : System.Address);

   generic
      type Extended is new Godot.TextServerExtension.TextServerExtension with private;
      Callback :
        access function
          (Self   : in out Extended;
           Shaped : Godot.RID)
          return Godot.TextServer.Direction;
   procedure Shaped_Text_Get_Direction (Instance, Arguments, Result : System.Address);

   generic
      type Extended is new Godot.TextServerExtension.TextServerExtension with private;
      Callback :
        access function
          (Self   : in out Extended;
           Shaped : Godot.RID)
          return Godot.TextServer.Direction;
   procedure Shaped_Text_Get_Inferred_Direction (Instance, Arguments, Result : System.Address);

   generic
      type Extended is new Godot.TextServerExtension.TextServerExtension with private;
      Callback :
        access procedure
          (Self     : in out Extended;
           Shaped   : Godot.RID;
           Override : Godot.GArray);
   procedure Shaped_Text_Set_Bidi_Override (Instance, Arguments, Result : System.Address);

   generic
      type Extended is new Godot.TextServerExtension.TextServerExtension with private;
      Callback :
        access procedure
          (Self   : in out Extended;
           Shaped : Godot.RID;
           Punct  : Godot.GString);
   procedure Shaped_Text_Set_Custom_Punctuation (Instance, Arguments, Result : System.Address);

   generic
      type Extended is new Godot.TextServerExtension.TextServerExtension with private;
      Callback :
        access function
          (Self   : in out Extended;
           Shaped : Godot.RID)
          return Godot.GString;
   procedure Shaped_Text_Get_Custom_Punctuation (Instance, Arguments, Result : System.Address);

   generic
      type Extended is new Godot.TextServerExtension.TextServerExtension with private;
      Callback :
        access procedure
          (Self   : in out Extended;
           Shaped : Godot.RID;
           Char   : Long_Long_Integer);
   procedure Shaped_Text_Set_Custom_Ellipsis (Instance, Arguments, Result : System.Address);

   generic
      type Extended is new Godot.TextServerExtension.TextServerExtension with private;
      Callback :
        access function
          (Self   : in out Extended;
           Shaped : Godot.RID)
          return Long_Long_Integer;
   procedure Shaped_Text_Get_Custom_Ellipsis (Instance, Arguments, Result : System.Address);

   generic
      type Extended is new Godot.TextServerExtension.TextServerExtension with private;
      Callback :
        access procedure
          (Self              : in out Extended;
           Shaped            : Godot.RID;
           Orientation_Value : Godot.TextServer.Orientation);
   procedure Shaped_Text_Set_Orientation (Instance, Arguments, Result : System.Address);

   generic
      type Extended is new Godot.TextServerExtension.TextServerExtension with private;
      Callback :
        access function
          (Self   : in out Extended;
           Shaped : Godot.RID)
          return Godot.TextServer.Orientation;
   procedure Shaped_Text_Get_Orientation (Instance, Arguments, Result : System.Address);

   generic
      type Extended is new Godot.TextServerExtension.TextServerExtension with private;
      Callback :
        access procedure
          (Self    : in out Extended;
           Shaped  : Godot.RID;
           Enabled : Boolean);
   procedure Shaped_Text_Set_Preserve_Invalid (Instance, Arguments, Result : System.Address);

   generic
      type Extended is new Godot.TextServerExtension.TextServerExtension with private;
      Callback :
        access function
          (Self   : in out Extended;
           Shaped : Godot.RID)
          return Boolean;
   procedure Shaped_Text_Get_Preserve_Invalid (Instance, Arguments, Result : System.Address);

   generic
      type Extended is new Godot.TextServerExtension.TextServerExtension with private;
      Callback :
        access procedure
          (Self    : in out Extended;
           Shaped  : Godot.RID;
           Enabled : Boolean);
   procedure Shaped_Text_Set_Preserve_Control (Instance, Arguments, Result : System.Address);

   generic
      type Extended is new Godot.TextServerExtension.TextServerExtension with private;
      Callback :
        access function
          (Self   : in out Extended;
           Shaped : Godot.RID)
          return Boolean;
   procedure Shaped_Text_Get_Preserve_Control (Instance, Arguments, Result : System.Address);

   generic
      type Extended is new Godot.TextServerExtension.TextServerExtension with private;
      Callback :
        access procedure
          (Self    : in out Extended;
           Shaped  : Godot.RID;
           Spacing : Godot.TextServer.SpacingType;
           Value   : Long_Long_Integer);
   procedure Shaped_Text_Set_Spacing (Instance, Arguments, Result : System.Address);

   generic
      type Extended is new Godot.TextServerExtension.TextServerExtension with private;
      Callback :
        access function
          (Self    : in out Extended;
           Shaped  : Godot.RID;
           Spacing : Godot.TextServer.SpacingType)
          return Long_Long_Integer;
   procedure Shaped_Text_Get_Spacing (Instance, Arguments, Result : System.Address);

   generic
      type Extended is new Godot.TextServerExtension.TextServerExtension with private;
      Callback :
        access function
          (Self              : in out Extended;
           Shaped            : Godot.RID;
           Text              : Godot.GString;
           Fonts             : Godot.GArray;
           Size              : Long_Long_Integer;
           Opentype_Features : Godot.Dictionary;
           Language          : Godot.GString;
           Meta              : Godot.Variant)
          return Boolean;
   procedure Shaped_Text_Add_String (Instance, Arguments, Result : System.Address);

   generic
      type Extended is new Godot.TextServerExtension.TextServerExtension with private;
      Callback :
        access function
          (Self         : in out Extended;
           Shaped       : Godot.RID;
           Key          : Godot.Variant;
           Size         : Godot.Vector2;
           Inline_Align : Godot.Global_Scope.InlineAlignment;
           Length       : Long_Long_Integer;
           Baseline     : Long_Float)
          return Boolean;
   procedure Shaped_Text_Add_Object (Instance, Arguments, Result : System.Address);

   generic
      type Extended is new Godot.TextServerExtension.TextServerExtension with private;
      Callback :
        access function
          (Self         : in out Extended;
           Shaped       : Godot.RID;
           Key          : Godot.Variant;
           Size         : Godot.Vector2;
           Inline_Align : Godot.Global_Scope.InlineAlignment;
           Baseline     : Long_Float)
          return Boolean;
   procedure Shaped_Text_Resize_Object (Instance, Arguments, Result : System.Address);

   generic
      type Extended is new Godot.TextServerExtension.TextServerExtension with private;
      Callback :
        access function
          (Self   : in out Extended;
           Shaped : Godot.RID;
           Key    : Godot.Variant)
          return Boolean;
   procedure Shaped_Text_Has_Object (Instance, Arguments, Result : System.Address);

   generic
      type Extended is new Godot.TextServerExtension.TextServerExtension with private;
      Callback :
        access function
          (Self   : in out Extended;
           Shaped : Godot.RID)
          return Godot.GString;
   procedure Shaped_Get_Text (Instance, Arguments, Result : System.Address);

   generic
      type Extended is new Godot.TextServerExtension.TextServerExtension with private;
      Callback :
        access function
          (Self   : in out Extended;
           Shaped : Godot.RID)
          return Long_Long_Integer;
   procedure Shaped_Get_Span_Count (Instance, Arguments, Result : System.Address);

   generic
      type Extended is new Godot.TextServerExtension.TextServerExtension with private;
      Callback :
        access function
          (Self   : in out Extended;
           Shaped : Godot.RID;
           Index  : Long_Long_Integer)
          return Godot.Variant;
   procedure Shaped_Get_Span_Meta (Instance, Arguments, Result : System.Address);

   generic
      type Extended is new Godot.TextServerExtension.TextServerExtension with private;
      Callback :
        access function
          (Self   : in out Extended;
           Shaped : Godot.RID;
           Index  : Long_Long_Integer)
          return Godot.Variant;
   procedure Shaped_Get_Span_Embedded_Object (Instance, Arguments, Result : System.Address);

   generic
      type Extended is new Godot.TextServerExtension.TextServerExtension with private;
      Callback :
        access function
          (Self   : in out Extended;
           Shaped : Godot.RID;
           Index  : Long_Long_Integer)
          return Godot.GString;
   procedure Shaped_Get_Span_Text (Instance, Arguments, Result : System.Address);

   generic
      type Extended is new Godot.TextServerExtension.TextServerExtension with private;
      Callback :
        access function
          (Self   : in out Extended;
           Shaped : Godot.RID;
           Index  : Long_Long_Integer)
          return Godot.Variant;
   procedure Shaped_Get_Span_Object (Instance, Arguments, Result : System.Address);

   generic
      type Extended is new Godot.TextServerExtension.TextServerExtension with private;
      Callback :
        access procedure
          (Self              : in out Extended;
           Shaped            : Godot.RID;
           Index             : Long_Long_Integer;
           Fonts             : Godot.GArray;
           Size              : Long_Long_Integer;
           Opentype_Features : Godot.Dictionary);
   procedure Shaped_Set_Span_Update_Font (Instance, Arguments, Result : System.Address);

   generic
      type Extended is new Godot.TextServerExtension.TextServerExtension with private;
      Callback :
        access function
          (Self   : in out Extended;
           Shaped : Godot.RID)
          return Long_Long_Integer;
   procedure Shaped_Get_Run_Count (Instance, Arguments, Result : System.Address);

   generic
      type Extended is new Godot.TextServerExtension.TextServerExtension with private;
      Callback :
        access function
          (Self   : in out Extended;
           Shaped : Godot.RID;
           Index  : Long_Long_Integer)
          return Godot.GString;
   procedure Shaped_Get_Run_Text (Instance, Arguments, Result : System.Address);

   generic
      type Extended is new Godot.TextServerExtension.TextServerExtension with private;
      Callback :
        access function
          (Self   : in out Extended;
           Shaped : Godot.RID;
           Index  : Long_Long_Integer)
          return Godot.Vector2i;
   procedure Shaped_Get_Run_Range (Instance, Arguments, Result : System.Address);

   generic
      type Extended is new Godot.TextServerExtension.TextServerExtension with private;
      Callback :
        access function
          (Self   : in out Extended;
           Shaped : Godot.RID;
           Index  : Long_Long_Integer)
          return Godot.Vector2i;
   procedure Shaped_Get_Run_Glyph_Range (Instance, Arguments, Result : System.Address);

   generic
      type Extended is new Godot.TextServerExtension.TextServerExtension with private;
      Callback :
        access function
          (Self   : in out Extended;
           Shaped : Godot.RID;
           Index  : Long_Long_Integer)
          return Godot.RID;
   procedure Shaped_Get_Run_Font_Rid (Instance, Arguments, Result : System.Address);

   generic
      type Extended is new Godot.TextServerExtension.TextServerExtension with private;
      Callback :
        access function
          (Self   : in out Extended;
           Shaped : Godot.RID;
           Index  : Long_Long_Integer)
          return Integer;
   procedure Shaped_Get_Run_Font_Size (Instance, Arguments, Result : System.Address);

   generic
      type Extended is new Godot.TextServerExtension.TextServerExtension with private;
      Callback :
        access function
          (Self   : in out Extended;
           Shaped : Godot.RID;
           Index  : Long_Long_Integer)
          return Godot.GString;
   procedure Shaped_Get_Run_Language (Instance, Arguments, Result : System.Address);

   generic
      type Extended is new Godot.TextServerExtension.TextServerExtension with private;
      Callback :
        access function
          (Self   : in out Extended;
           Shaped : Godot.RID;
           Index  : Long_Long_Integer)
          return Godot.TextServer.Direction;
   procedure Shaped_Get_Run_Direction (Instance, Arguments, Result : System.Address);

   generic
      type Extended is new Godot.TextServerExtension.TextServerExtension with private;
      Callback :
        access function
          (Self   : in out Extended;
           Shaped : Godot.RID;
           Index  : Long_Long_Integer)
          return Godot.Variant;
   procedure Shaped_Get_Run_Object (Instance, Arguments, Result : System.Address);

   generic
      type Extended is new Godot.TextServerExtension.TextServerExtension with private;
      Callback :
        access function
          (Self   : in out Extended;
           Shaped : Godot.RID;
           Start  : Long_Long_Integer;
           Length : Long_Long_Integer)
          return Godot.RID;
   procedure Shaped_Text_Substr (Instance, Arguments, Result : System.Address);

   generic
      type Extended is new Godot.TextServerExtension.TextServerExtension with private;
      Callback :
        access function
          (Self   : in out Extended;
           Shaped : Godot.RID)
          return Godot.RID;
   procedure Shaped_Text_Get_Parent (Instance, Arguments, Result : System.Address);

   generic
      type Extended is new Godot.TextServerExtension.TextServerExtension with private;
      Callback :
        access function
          (Self                : in out Extended;
           Shaped              : Godot.RID;
           Width               : Long_Float;
           Justification_Flags : Godot.TextServer.JustificationFlag)
          return Long_Float;
   procedure Shaped_Text_Fit_To_Width (Instance, Arguments, Result : System.Address);

   generic
      type Extended is new Godot.TextServerExtension.TextServerExtension with private;
      Callback :
        access function
          (Self      : in out Extended;
           Shaped    : Godot.RID;
           Tab_Stops : Godot.PackedFloat32Array)
          return Long_Float;
   procedure Shaped_Text_Tab_Align (Instance, Arguments, Result : System.Address);

   generic
      type Extended is new Godot.TextServerExtension.TextServerExtension with private;
      Callback :
        access function
          (Self   : in out Extended;
           Shaped : Godot.RID)
          return Boolean;
   procedure Shaped_Text_Shape (Instance, Arguments, Result : System.Address);

   generic
      type Extended is new Godot.TextServerExtension.TextServerExtension with private;
      Callback :
        access function
          (Self   : in out Extended;
           Shaped : Godot.RID)
          return Boolean;
   procedure Shaped_Text_Update_Breaks (Instance, Arguments, Result : System.Address);

   generic
      type Extended is new Godot.TextServerExtension.TextServerExtension with private;
      Callback :
        access function
          (Self   : in out Extended;
           Shaped : Godot.RID)
          return Boolean;
   procedure Shaped_Text_Update_Justification_Ops (Instance, Arguments, Result : System.Address);

   generic
      type Extended is new Godot.TextServerExtension.TextServerExtension with private;
      Callback :
        access function
          (Self   : in out Extended;
           Shaped : Godot.RID)
          return Boolean;
   procedure Shaped_Text_Is_Ready (Instance, Arguments, Result : System.Address);

   generic
      type Extended is new Godot.TextServerExtension.TextServerExtension with private;
      Callback :
        access function
          (Self   : in out Extended;
           Shaped : Godot.RID)
          return System.Address;
   procedure Shaped_Text_Get_Glyphs (Instance, Arguments, Result : System.Address);

   generic
      type Extended is new Godot.TextServerExtension.TextServerExtension with private;
      Callback :
        access function
          (Self   : in out Extended;
           Shaped : Godot.RID)
          return System.Address;
   procedure Shaped_Text_Sort_Logical (Instance, Arguments, Result : System.Address);

   generic
      type Extended is new Godot.TextServerExtension.TextServerExtension with private;
      Callback :
        access function
          (Self   : in out Extended;
           Shaped : Godot.RID)
          return Long_Long_Integer;
   procedure Shaped_Text_Get_Glyph_Count (Instance, Arguments, Result : System.Address);

   generic
      type Extended is new Godot.TextServerExtension.TextServerExtension with private;
      Callback :
        access function
          (Self   : in out Extended;
           Shaped : Godot.RID)
          return Godot.Vector2i;
   procedure Shaped_Text_Get_Range (Instance, Arguments, Result : System.Address);

   generic
      type Extended is new Godot.TextServerExtension.TextServerExtension with private;
      Callback :
        access function
          (Self        : in out Extended;
           Shaped      : Godot.RID;
           Width       : Godot.PackedFloat32Array;
           Start       : Long_Long_Integer;
           Once        : Boolean;
           Break_Flags : Godot.TextServer.LineBreakFlag)
          return Godot.PackedInt32Array;
   procedure Shaped_Text_Get_Line_Breaks_Adv (Instance, Arguments, Result : System.Address);

   generic
      type Extended is new Godot.TextServerExtension.TextServerExtension with private;
      Callback :
        access function
          (Self        : in out Extended;
           Shaped      : Godot.RID;
           Width       : Long_Float;
           Start       : Long_Long_Integer;
           Break_Flags : Godot.TextServer.LineBreakFlag)
          return Godot.PackedInt32Array;
   procedure Shaped_Text_Get_Line_Breaks (Instance, Arguments, Result : System.Address);

   generic
      type Extended is new Godot.TextServerExtension.TextServerExtension with private;
      Callback :
        access function
          (Self                : in out Extended;
           Shaped              : Godot.RID;
           Grapheme_Flags      : Godot.TextServer.GraphemeFlag;
           Skip_Grapheme_Flags : Godot.TextServer.GraphemeFlag)
          return Godot.PackedInt32Array;
   procedure Shaped_Text_Get_Word_Breaks (Instance, Arguments, Result : System.Address);

   generic
      type Extended is new Godot.TextServerExtension.TextServerExtension with private;
      Callback :
        access function
          (Self   : in out Extended;
           Shaped : Godot.RID)
          return Long_Long_Integer;
   procedure Shaped_Text_Get_Trim_Pos (Instance, Arguments, Result : System.Address);

   generic
      type Extended is new Godot.TextServerExtension.TextServerExtension with private;
      Callback :
        access function
          (Self   : in out Extended;
           Shaped : Godot.RID)
          return Long_Long_Integer;
   procedure Shaped_Text_Get_Ellipsis_Pos (Instance, Arguments, Result : System.Address);

   generic
      type Extended is new Godot.TextServerExtension.TextServerExtension with private;
      Callback :
        access function
          (Self   : in out Extended;
           Shaped : Godot.RID)
          return Long_Long_Integer;
   procedure Shaped_Text_Get_Ellipsis_Glyph_Count (Instance, Arguments, Result : System.Address);

   generic
      type Extended is new Godot.TextServerExtension.TextServerExtension with private;
      Callback :
        access function
          (Self   : in out Extended;
           Shaped : Godot.RID)
          return System.Address;
   procedure Shaped_Text_Get_Ellipsis_Glyphs (Instance, Arguments, Result : System.Address);

   generic
      type Extended is new Godot.TextServerExtension.TextServerExtension with private;
      Callback :
        access procedure
          (Self       : in out Extended;
           Shaped     : Godot.RID;
           Width      : Long_Float;
           Trim_Flags : Godot.TextServer.TextOverrunFlag);
   procedure Shaped_Text_Overrun_Trim_To_Width (Instance, Arguments, Result : System.Address);

   generic
      type Extended is new Godot.TextServerExtension.TextServerExtension with private;
      Callback :
        access function
          (Self   : in out Extended;
           Shaped : Godot.RID)
          return Godot.GArray;
   procedure Shaped_Text_Get_Objects (Instance, Arguments, Result : System.Address);

   generic
      type Extended is new Godot.TextServerExtension.TextServerExtension with private;
      Callback :
        access function
          (Self   : in out Extended;
           Shaped : Godot.RID;
           Key    : Godot.Variant)
          return Godot.Rect2;
   procedure Shaped_Text_Get_Object_Rect (Instance, Arguments, Result : System.Address);

   generic
      type Extended is new Godot.TextServerExtension.TextServerExtension with private;
      Callback :
        access function
          (Self   : in out Extended;
           Shaped : Godot.RID;
           Key    : Godot.Variant)
          return Godot.Vector2i;
   procedure Shaped_Text_Get_Object_Range (Instance, Arguments, Result : System.Address);

   generic
      type Extended is new Godot.TextServerExtension.TextServerExtension with private;
      Callback :
        access function
          (Self   : in out Extended;
           Shaped : Godot.RID;
           Key    : Godot.Variant)
          return Long_Long_Integer;
   procedure Shaped_Text_Get_Object_Glyph (Instance, Arguments, Result : System.Address);

   generic
      type Extended is new Godot.TextServerExtension.TextServerExtension with private;
      Callback :
        access function
          (Self   : in out Extended;
           Shaped : Godot.RID)
          return Godot.Vector2;
   procedure Shaped_Text_Get_Size (Instance, Arguments, Result : System.Address);

   generic
      type Extended is new Godot.TextServerExtension.TextServerExtension with private;
      Callback :
        access function
          (Self   : in out Extended;
           Shaped : Godot.RID)
          return Long_Float;
   procedure Shaped_Text_Get_Ascent (Instance, Arguments, Result : System.Address);

   generic
      type Extended is new Godot.TextServerExtension.TextServerExtension with private;
      Callback :
        access function
          (Self   : in out Extended;
           Shaped : Godot.RID)
          return Long_Float;
   procedure Shaped_Text_Get_Descent (Instance, Arguments, Result : System.Address);

   generic
      type Extended is new Godot.TextServerExtension.TextServerExtension with private;
      Callback :
        access function
          (Self   : in out Extended;
           Shaped : Godot.RID)
          return Long_Float;
   procedure Shaped_Text_Get_Width (Instance, Arguments, Result : System.Address);

   generic
      type Extended is new Godot.TextServerExtension.TextServerExtension with private;
      Callback :
        access function
          (Self   : in out Extended;
           Shaped : Godot.RID)
          return Long_Float;
   procedure Shaped_Text_Get_Underline_Position (Instance, Arguments, Result : System.Address);

   generic
      type Extended is new Godot.TextServerExtension.TextServerExtension with private;
      Callback :
        access function
          (Self   : in out Extended;
           Shaped : Godot.RID)
          return Long_Float;
   procedure Shaped_Text_Get_Underline_Thickness (Instance, Arguments, Result : System.Address);

   generic
      type Extended is new Godot.TextServerExtension.TextServerExtension with private;
      Callback :
        access function
          (Self      : in out Extended;
           Shaped    : Godot.RID;
           Start     : Long_Long_Integer;
           End_Value : Long_Long_Integer)
          return Long_Long_Integer;
   procedure Shaped_Text_Get_Dominant_Direction_In_Range (Instance, Arguments, Result : System.Address);

   generic
      type Extended is new Godot.TextServerExtension.TextServerExtension with private;
      Callback :
        access procedure
          (Self     : in out Extended;
           Shaped   : Godot.RID;
           Position : Long_Long_Integer;
           R_Caret  : System.Address);
   procedure Shaped_Text_Get_Carets (Instance, Arguments, Result : System.Address);

   generic
      type Extended is new Godot.TextServerExtension.TextServerExtension with private;
      Callback :
        access function
          (Self      : in out Extended;
           Shaped    : Godot.RID;
           Start     : Long_Long_Integer;
           End_Value : Long_Long_Integer)
          return Godot.PackedVector2Array;
   procedure Shaped_Text_Get_Selection (Instance, Arguments, Result : System.Address);

   generic
      type Extended is new Godot.TextServerExtension.TextServerExtension with private;
      Callback :
        access function
          (Self   : in out Extended;
           Shaped : Godot.RID;
           Coord  : Long_Float)
          return Long_Long_Integer;
   procedure Shaped_Text_Hit_Test_Grapheme (Instance, Arguments, Result : System.Address);

   generic
      type Extended is new Godot.TextServerExtension.TextServerExtension with private;
      Callback :
        access function
          (Self   : in out Extended;
           Shaped : Godot.RID;
           Coord  : Long_Float)
          return Long_Long_Integer;
   procedure Shaped_Text_Hit_Test_Position (Instance, Arguments, Result : System.Address);

   generic
      type Extended is new Godot.TextServerExtension.TextServerExtension with private;
      Callback :
        access procedure
          (Self         : in out Extended;
           Shaped       : Godot.RID;
           Canvas       : Godot.RID;
           Pos          : Godot.Vector2;
           Clip_L       : Long_Float;
           Clip_R       : Long_Float;
           Color_Value  : Godot.Color;
           Oversampling : Float);
   procedure Shaped_Text_Draw (Instance, Arguments, Result : System.Address);

   generic
      type Extended is new Godot.TextServerExtension.TextServerExtension with private;
      Callback :
        access procedure
          (Self         : in out Extended;
           Shaped       : Godot.RID;
           Canvas       : Godot.RID;
           Pos          : Godot.Vector2;
           Clip_L       : Long_Float;
           Clip_R       : Long_Float;
           Outline_Size : Long_Long_Integer;
           Color_Value  : Godot.Color;
           Oversampling : Float);
   procedure Shaped_Text_Draw_Outline (Instance, Arguments, Result : System.Address);

   generic
      type Extended is new Godot.TextServerExtension.TextServerExtension with private;
      Callback :
        access function
          (Self   : in out Extended;
           Shaped : Godot.RID;
           Pos    : Long_Long_Integer)
          return Godot.Vector2;
   procedure Shaped_Text_Get_Grapheme_Bounds (Instance, Arguments, Result : System.Address);

   generic
      type Extended is new Godot.TextServerExtension.TextServerExtension with private;
      Callback :
        access function
          (Self   : in out Extended;
           Shaped : Godot.RID;
           Pos    : Long_Long_Integer)
          return Long_Long_Integer;
   procedure Shaped_Text_Next_Grapheme_Pos (Instance, Arguments, Result : System.Address);

   generic
      type Extended is new Godot.TextServerExtension.TextServerExtension with private;
      Callback :
        access function
          (Self   : in out Extended;
           Shaped : Godot.RID;
           Pos    : Long_Long_Integer)
          return Long_Long_Integer;
   procedure Shaped_Text_Prev_Grapheme_Pos (Instance, Arguments, Result : System.Address);

   generic
      type Extended is new Godot.TextServerExtension.TextServerExtension with private;
      Callback :
        access function
          (Self   : in out Extended;
           Shaped : Godot.RID)
          return Godot.PackedInt32Array;
   procedure Shaped_Text_Get_Character_Breaks (Instance, Arguments, Result : System.Address);

   generic
      type Extended is new Godot.TextServerExtension.TextServerExtension with private;
      Callback :
        access function
          (Self   : in out Extended;
           Shaped : Godot.RID;
           Pos    : Long_Long_Integer)
          return Long_Long_Integer;
   procedure Shaped_Text_Next_Character_Pos (Instance, Arguments, Result : System.Address);

   generic
      type Extended is new Godot.TextServerExtension.TextServerExtension with private;
      Callback :
        access function
          (Self   : in out Extended;
           Shaped : Godot.RID;
           Pos    : Long_Long_Integer)
          return Long_Long_Integer;
   procedure Shaped_Text_Prev_Character_Pos (Instance, Arguments, Result : System.Address);

   generic
      type Extended is new Godot.TextServerExtension.TextServerExtension with private;
      Callback :
        access function
          (Self   : in out Extended;
           Shaped : Godot.RID;
           Pos    : Long_Long_Integer)
          return Long_Long_Integer;
   procedure Shaped_Text_Closest_Character_Pos (Instance, Arguments, Result : System.Address);

   generic
      type Extended is new Godot.TextServerExtension.TextServerExtension with private;
      Callback :
        access function
          (Self     : in out Extended;
           Number   : Godot.GString;
           Language : Godot.GString)
          return Godot.GString;
   procedure Format_Number (Instance, Arguments, Result : System.Address);

   generic
      type Extended is new Godot.TextServerExtension.TextServerExtension with private;
      Callback :
        access function
          (Self     : in out Extended;
           Number   : Godot.GString;
           Language : Godot.GString)
          return Godot.GString;
   procedure Parse_Number (Instance, Arguments, Result : System.Address);

   generic
      type Extended is new Godot.TextServerExtension.TextServerExtension with private;
      Callback :
        access function
          (Self     : in out Extended;
           Language : Godot.GString)
          return Godot.GString;
   procedure Percent_Sign (Instance, Arguments, Result : System.Address);

   generic
      type Extended is new Godot.TextServerExtension.TextServerExtension with private;
      Callback :
        access function
          (Self   : in out Extended;
           String : Godot.GString)
          return Godot.GString;
   procedure Strip_Diacritics (Instance, Arguments, Result : System.Address);

   generic
      type Extended is new Godot.TextServerExtension.TextServerExtension with private;
      Callback :
        access function
          (Self   : in out Extended;
           String : Godot.GString)
          return Boolean;
   procedure Is_Valid_Identifier (Instance, Arguments, Result : System.Address);

   generic
      type Extended is new Godot.TextServerExtension.TextServerExtension with private;
      Callback :
        access function
          (Self    : in out Extended;
           Unicode : Interfaces.Unsigned_64)
          return Boolean;
   procedure Is_Valid_Letter (Instance, Arguments, Result : System.Address);

   generic
      type Extended is new Godot.TextServerExtension.TextServerExtension with private;
      Callback :
        access function
          (Self           : in out Extended;
           String         : Godot.GString;
           Language       : Godot.GString;
           Chars_Per_Line : Long_Long_Integer)
          return Godot.PackedInt32Array;
   procedure String_Get_Word_Breaks (Instance, Arguments, Result : System.Address);

   generic
      type Extended is new Godot.TextServerExtension.TextServerExtension with private;
      Callback :
        access function
          (Self     : in out Extended;
           String   : Godot.GString;
           Language : Godot.GString)
          return Godot.PackedInt32Array;
   procedure String_Get_Character_Breaks (Instance, Arguments, Result : System.Address);

   generic
      type Extended is new Godot.TextServerExtension.TextServerExtension with private;
      Callback :
        access function
          (Self   : in out Extended;
           String : Godot.GString;
           Dict   : Godot.PackedStringArray)
          return Long_Long_Integer;
   procedure Is_Confusable (Instance, Arguments, Result : System.Address);

   generic
      type Extended is new Godot.TextServerExtension.TextServerExtension with private;
      Callback :
        access function
          (Self   : in out Extended;
           String : Godot.GString)
          return Boolean;
   procedure Spoof_Check (Instance, Arguments, Result : System.Address);

   generic
      type Extended is new Godot.TextServerExtension.TextServerExtension with private;
      Callback :
        access function
          (Self     : in out Extended;
           String   : Godot.GString;
           Language : Godot.GString)
          return Godot.GString;
   procedure String_To_Upper (Instance, Arguments, Result : System.Address);

   generic
      type Extended is new Godot.TextServerExtension.TextServerExtension with private;
      Callback :
        access function
          (Self     : in out Extended;
           String   : Godot.GString;
           Language : Godot.GString)
          return Godot.GString;
   procedure String_To_Lower (Instance, Arguments, Result : System.Address);

   generic
      type Extended is new Godot.TextServerExtension.TextServerExtension with private;
      Callback :
        access function
          (Self     : in out Extended;
           String   : Godot.GString;
           Language : Godot.GString)
          return Godot.GString;
   procedure String_To_Title (Instance, Arguments, Result : System.Address);

   generic
      type Extended is new Godot.TextServerExtension.TextServerExtension with private;
      Callback :
        access function
          (Self        : in out Extended;
           Parser_Type : Godot.TextServer.StructuredTextParser;
           Args        : Godot.GArray;
           Text        : Godot.GString)
          return Godot.GArray;
   procedure Parse_Structured_Text (Instance, Arguments, Result : System.Address);

   generic
      type Extended is new Godot.TextServerExtension.TextServerExtension with private;
      Callback :
        access procedure
          (Self : in out Extended);
   procedure Cleanup (Instance, Arguments, Result : System.Address);

end Godot.Virtuals.TextServerExtension;
