--  GENERATED from extension_api.json by tools/generate.py. DO NOT EDIT.
--  Regenerate with: make generate

with Godot.Callables;
with Godot.Global_Scope;
with Godot.RefCounted;
with Godot.Signals;
with Interfaces;
limited with Godot.Image;

package Godot.TextServer is

   type TextServer is new Godot.RefCounted.RefCounted with null record;

   type FontAntialiasing is
     (FONT_ANTIALIASING_NONE,
      FONT_ANTIALIASING_GRAY,
      FONT_ANTIALIASING_LCD);
   for FontAntialiasing use
     (FONT_ANTIALIASING_NONE => 0,
      FONT_ANTIALIASING_GRAY => 1,
      FONT_ANTIALIASING_LCD => 2);
   for FontAntialiasing'Size use 64;

   type FontLCDSubpixelLayout is
     (FONT_LCD_SUBPIXEL_LAYOUT_NONE,
      FONT_LCD_SUBPIXEL_LAYOUT_HRGB,
      FONT_LCD_SUBPIXEL_LAYOUT_HBGR,
      FONT_LCD_SUBPIXEL_LAYOUT_VRGB,
      FONT_LCD_SUBPIXEL_LAYOUT_VBGR,
      FONT_LCD_SUBPIXEL_LAYOUT_MAX);
   for FontLCDSubpixelLayout use
     (FONT_LCD_SUBPIXEL_LAYOUT_NONE => 0,
      FONT_LCD_SUBPIXEL_LAYOUT_HRGB => 1,
      FONT_LCD_SUBPIXEL_LAYOUT_HBGR => 2,
      FONT_LCD_SUBPIXEL_LAYOUT_VRGB => 3,
      FONT_LCD_SUBPIXEL_LAYOUT_VBGR => 4,
      FONT_LCD_SUBPIXEL_LAYOUT_MAX => 5);
   for FontLCDSubpixelLayout'Size use 64;

   type Direction is
     (DIRECTION_AUTO,
      DIRECTION_LTR,
      DIRECTION_RTL,
      DIRECTION_INHERITED);
   for Direction use
     (DIRECTION_AUTO => 0,
      DIRECTION_LTR => 1,
      DIRECTION_RTL => 2,
      DIRECTION_INHERITED => 3);
   for Direction'Size use 64;

   type Orientation is
     (ORIENTATION_HORIZONTAL,
      ORIENTATION_VERTICAL);
   for Orientation use
     (ORIENTATION_HORIZONTAL => 0,
      ORIENTATION_VERTICAL => 1);
   for Orientation'Size use 64;

   type JustificationFlag is new Interfaces.Unsigned_64;
   JUSTIFICATION_NONE                              : constant JustificationFlag := 0;
   JUSTIFICATION_KASHIDA                           : constant JustificationFlag := 1;
   JUSTIFICATION_WORD_BOUND                        : constant JustificationFlag := 2;
   JUSTIFICATION_TRIM_EDGE_SPACES                  : constant JustificationFlag := 4;
   JUSTIFICATION_AFTER_LAST_TAB                    : constant JustificationFlag := 8;
   JUSTIFICATION_CONSTRAIN_ELLIPSIS                : constant JustificationFlag := 16;
   JUSTIFICATION_SKIP_LAST_LINE                    : constant JustificationFlag := 32;
   JUSTIFICATION_SKIP_LAST_LINE_WITH_VISIBLE_CHARS : constant JustificationFlag := 64;
   JUSTIFICATION_DO_NOT_SKIP_SINGLE_LINE           : constant JustificationFlag := 128;

   type AutowrapMode is
     (AUTOWRAP_OFF,
      AUTOWRAP_ARBITRARY,
      AUTOWRAP_WORD,
      AUTOWRAP_WORD_SMART);
   for AutowrapMode use
     (AUTOWRAP_OFF => 0,
      AUTOWRAP_ARBITRARY => 1,
      AUTOWRAP_WORD => 2,
      AUTOWRAP_WORD_SMART => 3);
   for AutowrapMode'Size use 64;

   type LineBreakFlag is new Interfaces.Unsigned_64;
   BREAK_NONE                   : constant LineBreakFlag := 0;
   BREAK_MANDATORY              : constant LineBreakFlag := 1;
   BREAK_WORD_BOUND             : constant LineBreakFlag := 2;
   BREAK_GRAPHEME_BOUND         : constant LineBreakFlag := 4;
   BREAK_ADAPTIVE               : constant LineBreakFlag := 8;
   BREAK_TRIM_EDGE_SPACES       : constant LineBreakFlag := 16;
   BREAK_TRIM_INDENT            : constant LineBreakFlag := 32;
   BREAK_TRIM_START_EDGE_SPACES : constant LineBreakFlag := 64;
   BREAK_TRIM_END_EDGE_SPACES   : constant LineBreakFlag := 128;

   type VisibleCharactersBehavior is
     (VC_CHARS_BEFORE_SHAPING,
      VC_CHARS_AFTER_SHAPING,
      VC_GLYPHS_AUTO,
      VC_GLYPHS_LTR,
      VC_GLYPHS_RTL);
   for VisibleCharactersBehavior use
     (VC_CHARS_BEFORE_SHAPING => 0,
      VC_CHARS_AFTER_SHAPING => 1,
      VC_GLYPHS_AUTO => 2,
      VC_GLYPHS_LTR => 3,
      VC_GLYPHS_RTL => 4);
   for VisibleCharactersBehavior'Size use 64;

   type OverrunBehavior is
     (OVERRUN_NO_TRIMMING,
      OVERRUN_TRIM_CHAR,
      OVERRUN_TRIM_WORD,
      OVERRUN_TRIM_ELLIPSIS,
      OVERRUN_TRIM_WORD_ELLIPSIS,
      OVERRUN_TRIM_ELLIPSIS_FORCE,
      OVERRUN_TRIM_WORD_ELLIPSIS_FORCE);
   for OverrunBehavior use
     (OVERRUN_NO_TRIMMING => 0,
      OVERRUN_TRIM_CHAR => 1,
      OVERRUN_TRIM_WORD => 2,
      OVERRUN_TRIM_ELLIPSIS => 3,
      OVERRUN_TRIM_WORD_ELLIPSIS => 4,
      OVERRUN_TRIM_ELLIPSIS_FORCE => 5,
      OVERRUN_TRIM_WORD_ELLIPSIS_FORCE => 6);
   for OverrunBehavior'Size use 64;

   type TextOverrunFlag is new Interfaces.Unsigned_64;
   OVERRUN_NO_TRIM               : constant TextOverrunFlag := 0;
   OVERRUN_TRIM                  : constant TextOverrunFlag := 1;
   OVERRUN_TRIM_WORD_ONLY        : constant TextOverrunFlag := 2;
   OVERRUN_ADD_ELLIPSIS          : constant TextOverrunFlag := 4;
   OVERRUN_ENFORCE_ELLIPSIS      : constant TextOverrunFlag := 8;
   OVERRUN_JUSTIFICATION_AWARE   : constant TextOverrunFlag := 16;
   OVERRUN_SHORT_STRING_ELLIPSIS : constant TextOverrunFlag := 32;

   type GraphemeFlag is new Interfaces.Unsigned_64;
   GRAPHEME_IS_VALID                  : constant GraphemeFlag := 1;
   GRAPHEME_IS_RTL                    : constant GraphemeFlag := 2;
   GRAPHEME_IS_VIRTUAL                : constant GraphemeFlag := 4;
   GRAPHEME_IS_SPACE                  : constant GraphemeFlag := 8;
   GRAPHEME_IS_BREAK_HARD             : constant GraphemeFlag := 16;
   GRAPHEME_IS_BREAK_SOFT             : constant GraphemeFlag := 32;
   GRAPHEME_IS_TAB                    : constant GraphemeFlag := 64;
   GRAPHEME_IS_ELONGATION             : constant GraphemeFlag := 128;
   GRAPHEME_IS_PUNCTUATION            : constant GraphemeFlag := 256;
   GRAPHEME_IS_UNDERSCORE             : constant GraphemeFlag := 512;
   GRAPHEME_IS_CONNECTED              : constant GraphemeFlag := 1024;
   GRAPHEME_IS_SAFE_TO_INSERT_TATWEEL : constant GraphemeFlag := 2048;
   GRAPHEME_IS_EMBEDDED_OBJECT        : constant GraphemeFlag := 4096;
   GRAPHEME_IS_SOFT_HYPHEN            : constant GraphemeFlag := 8192;

   type Hinting is
     (HINTING_NONE,
      HINTING_LIGHT,
      HINTING_NORMAL);
   for Hinting use
     (HINTING_NONE => 0,
      HINTING_LIGHT => 1,
      HINTING_NORMAL => 2);
   for Hinting'Size use 64;

   type SubpixelPositioning is
     (SUBPIXEL_POSITIONING_DISABLED,
      SUBPIXEL_POSITIONING_AUTO,
      SUBPIXEL_POSITIONING_ONE_HALF,
      SUBPIXEL_POSITIONING_ONE_QUARTER,
      SUBPIXEL_POSITIONING_ONE_QUARTER_MAX_SIZE,
      SUBPIXEL_POSITIONING_ONE_HALF_MAX_SIZE);
   for SubpixelPositioning use
     (SUBPIXEL_POSITIONING_DISABLED => 0,
      SUBPIXEL_POSITIONING_AUTO => 1,
      SUBPIXEL_POSITIONING_ONE_HALF => 2,
      SUBPIXEL_POSITIONING_ONE_QUARTER => 3,
      SUBPIXEL_POSITIONING_ONE_QUARTER_MAX_SIZE => 16,
      SUBPIXEL_POSITIONING_ONE_HALF_MAX_SIZE => 20);
   for SubpixelPositioning'Size use 64;

   type Feature is
     (FEATURE_SIMPLE_LAYOUT,
      FEATURE_BIDI_LAYOUT,
      FEATURE_VERTICAL_LAYOUT,
      FEATURE_SHAPING,
      FEATURE_KASHIDA_JUSTIFICATION,
      FEATURE_BREAK_ITERATORS,
      FEATURE_FONT_BITMAP,
      FEATURE_FONT_DYNAMIC,
      FEATURE_FONT_MSDF,
      FEATURE_FONT_SYSTEM,
      FEATURE_FONT_VARIABLE,
      FEATURE_CONTEXT_SENSITIVE_CASE_CONVERSION,
      FEATURE_USE_SUPPORT_DATA,
      FEATURE_UNICODE_IDENTIFIERS,
      FEATURE_UNICODE_SECURITY);
   for Feature use
     (FEATURE_SIMPLE_LAYOUT => 1,
      FEATURE_BIDI_LAYOUT => 2,
      FEATURE_VERTICAL_LAYOUT => 4,
      FEATURE_SHAPING => 8,
      FEATURE_KASHIDA_JUSTIFICATION => 16,
      FEATURE_BREAK_ITERATORS => 32,
      FEATURE_FONT_BITMAP => 64,
      FEATURE_FONT_DYNAMIC => 128,
      FEATURE_FONT_MSDF => 256,
      FEATURE_FONT_SYSTEM => 512,
      FEATURE_FONT_VARIABLE => 1024,
      FEATURE_CONTEXT_SENSITIVE_CASE_CONVERSION => 2048,
      FEATURE_USE_SUPPORT_DATA => 4096,
      FEATURE_UNICODE_IDENTIFIERS => 8192,
      FEATURE_UNICODE_SECURITY => 16384);
   for Feature'Size use 64;

   type ContourPointTag is
     (CONTOUR_CURVE_TAG_OFF_CONIC,
      CONTOUR_CURVE_TAG_ON,
      CONTOUR_CURVE_TAG_OFF_CUBIC);
   for ContourPointTag use
     (CONTOUR_CURVE_TAG_OFF_CONIC => 0,
      CONTOUR_CURVE_TAG_ON => 1,
      CONTOUR_CURVE_TAG_OFF_CUBIC => 2);
   for ContourPointTag'Size use 64;

   type SpacingType is
     (SPACING_GLYPH,
      SPACING_SPACE,
      SPACING_TOP,
      SPACING_BOTTOM,
      SPACING_MAX);
   for SpacingType use
     (SPACING_GLYPH => 0,
      SPACING_SPACE => 1,
      SPACING_TOP => 2,
      SPACING_BOTTOM => 3,
      SPACING_MAX => 4);
   for SpacingType'Size use 64;

   type FontStyle is new Interfaces.Unsigned_64;
   FONT_BOLD        : constant FontStyle := 1;
   FONT_ITALIC      : constant FontStyle := 2;
   FONT_FIXED_WIDTH : constant FontStyle := 4;

   type StructuredTextParser is
     (STRUCTURED_TEXT_DEFAULT,
      STRUCTURED_TEXT_URI,
      STRUCTURED_TEXT_FILE,
      STRUCTURED_TEXT_EMAIL,
      STRUCTURED_TEXT_LIST,
      STRUCTURED_TEXT_GDSCRIPT,
      STRUCTURED_TEXT_CUSTOM);
   for StructuredTextParser use
     (STRUCTURED_TEXT_DEFAULT => 0,
      STRUCTURED_TEXT_URI => 1,
      STRUCTURED_TEXT_FILE => 2,
      STRUCTURED_TEXT_EMAIL => 3,
      STRUCTURED_TEXT_LIST => 4,
      STRUCTURED_TEXT_GDSCRIPT => 5,
      STRUCTURED_TEXT_CUSTOM => 6);
   for StructuredTextParser'Size use 64;

   type FixedSizeScaleMode is
     (FIXED_SIZE_SCALE_DISABLE,
      FIXED_SIZE_SCALE_INTEGER_ONLY,
      FIXED_SIZE_SCALE_ENABLED);
   for FixedSizeScaleMode use
     (FIXED_SIZE_SCALE_DISABLE => 0,
      FIXED_SIZE_SCALE_INTEGER_ONLY => 1,
      FIXED_SIZE_SCALE_ENABLED => 2);
   for FixedSizeScaleMode'Size use 64;

   function Has_Feature (Self : Godot.TextServer.TextServer; Feature_Value : Godot.TextServer.Feature) return Boolean;

   function Get_Name (Self : Godot.TextServer.TextServer) return Godot.GString;

   function Get_Short_Name (Self : Godot.TextServer.TextServer) return Godot.GString;

   function Get_Features (Self : Godot.TextServer.TextServer) return Long_Long_Integer;

   function Load_Support_Data (Self : Godot.TextServer.TextServer; Filename : Godot.GString) return Boolean;

   function Get_Support_Data_Filename (Self : Godot.TextServer.TextServer) return Godot.GString;

   function Get_Support_Data_Info (Self : Godot.TextServer.TextServer) return Godot.GString;

   function Save_Support_Data (Self : Godot.TextServer.TextServer; Filename : Godot.GString) return Boolean;

   function Get_Support_Data (Self : Godot.TextServer.TextServer) return Godot.PackedByteArray;

   function Is_Locale_Using_Support_Data (Self : Godot.TextServer.TextServer; Locale : Godot.GString) return Boolean;

   function Is_Locale_Right_To_Left (Self : Godot.TextServer.TextServer; Locale : Godot.GString) return Boolean;

   function Name_To_Tag (Self : Godot.TextServer.TextServer; Name : Godot.GString) return Long_Long_Integer;

   function Tag_To_Name (Self : Godot.TextServer.TextServer; Tag : Long_Long_Integer) return Godot.GString;

   function Has (Self : Godot.TextServer.TextServer; Rid_Value : Godot.RID) return Boolean;

   procedure Free_Rid (Self : Godot.TextServer.TextServer; Rid_Value : Godot.RID);

   function Create_Font (Self : Godot.TextServer.TextServer) return Godot.RID;

   function Create_Font_Linked_Variation (Self : Godot.TextServer.TextServer; Font_Rid : Godot.RID) return Godot.RID;

   procedure Font_Set_Data
     (Self     : Godot.TextServer.TextServer;
      Font_Rid : Godot.RID;
      Data     : Godot.PackedByteArray);

   procedure Font_Set_Face_Index
     (Self       : Godot.TextServer.TextServer;
      Font_Rid   : Godot.RID;
      Face_Index : Long_Long_Integer);

   function Font_Get_Face_Index (Self : Godot.TextServer.TextServer; Font_Rid : Godot.RID) return Long_Long_Integer;

   function Font_Get_Face_Count (Self : Godot.TextServer.TextServer; Font_Rid : Godot.RID) return Long_Long_Integer;

   procedure Font_Set_Style
     (Self     : Godot.TextServer.TextServer;
      Font_Rid : Godot.RID;
      Style    : Godot.TextServer.FontStyle);

   function Font_Get_Style
     (Self     : Godot.TextServer.TextServer;
      Font_Rid : Godot.RID) return Godot.TextServer.FontStyle;

   procedure Font_Set_Name
     (Self     : Godot.TextServer.TextServer;
      Font_Rid : Godot.RID;
      Name     : Godot.GString);

   function Font_Get_Name (Self : Godot.TextServer.TextServer; Font_Rid : Godot.RID) return Godot.GString;

   function Font_Get_Ot_Name_Strings
     (Self     : Godot.TextServer.TextServer;
      Font_Rid : Godot.RID) return Godot.Dictionary;

   procedure Font_Set_Style_Name
     (Self     : Godot.TextServer.TextServer;
      Font_Rid : Godot.RID;
      Name     : Godot.GString);

   function Font_Get_Style_Name (Self : Godot.TextServer.TextServer; Font_Rid : Godot.RID) return Godot.GString;

   procedure Font_Set_Weight
     (Self     : Godot.TextServer.TextServer;
      Font_Rid : Godot.RID;
      Weight   : Long_Long_Integer);

   function Font_Get_Weight (Self : Godot.TextServer.TextServer; Font_Rid : Godot.RID) return Long_Long_Integer;

   procedure Font_Set_Stretch
     (Self     : Godot.TextServer.TextServer;
      Font_Rid : Godot.RID;
      Weight   : Long_Long_Integer);

   function Font_Get_Stretch (Self : Godot.TextServer.TextServer; Font_Rid : Godot.RID) return Long_Long_Integer;

   procedure Font_Set_Antialiasing
     (Self         : Godot.TextServer.TextServer;
      Font_Rid     : Godot.RID;
      Antialiasing : Godot.TextServer.FontAntialiasing);

   function Font_Get_Antialiasing
     (Self     : Godot.TextServer.TextServer;
      Font_Rid : Godot.RID) return Godot.TextServer.FontAntialiasing;

   procedure Font_Set_Disable_Embedded_Bitmaps
     (Self                     : Godot.TextServer.TextServer;
      Font_Rid                 : Godot.RID;
      Disable_Embedded_Bitmaps : Boolean);

   function Font_Get_Disable_Embedded_Bitmaps
     (Self     : Godot.TextServer.TextServer;
      Font_Rid : Godot.RID) return Boolean;

   procedure Font_Set_Generate_Mipmaps
     (Self             : Godot.TextServer.TextServer;
      Font_Rid         : Godot.RID;
      Generate_Mipmaps : Boolean);

   function Font_Get_Generate_Mipmaps (Self : Godot.TextServer.TextServer; Font_Rid : Godot.RID) return Boolean;

   procedure Font_Set_Multichannel_Signed_Distance_Field
     (Self     : Godot.TextServer.TextServer;
      Font_Rid : Godot.RID;
      Msdf     : Boolean);

   function Font_Is_Multichannel_Signed_Distance_Field
     (Self     : Godot.TextServer.TextServer;
      Font_Rid : Godot.RID) return Boolean;

   procedure Font_Set_Msdf_Pixel_Range
     (Self             : Godot.TextServer.TextServer;
      Font_Rid         : Godot.RID;
      Msdf_Pixel_Range : Long_Long_Integer);

   function Font_Get_Msdf_Pixel_Range
     (Self     : Godot.TextServer.TextServer;
      Font_Rid : Godot.RID) return Long_Long_Integer;

   procedure Font_Set_Msdf_Size
     (Self      : Godot.TextServer.TextServer;
      Font_Rid  : Godot.RID;
      Msdf_Size : Long_Long_Integer);

   function Font_Get_Msdf_Size (Self : Godot.TextServer.TextServer; Font_Rid : Godot.RID) return Long_Long_Integer;

   procedure Font_Set_Fixed_Size
     (Self       : Godot.TextServer.TextServer;
      Font_Rid   : Godot.RID;
      Fixed_Size : Long_Long_Integer);

   function Font_Get_Fixed_Size (Self : Godot.TextServer.TextServer; Font_Rid : Godot.RID) return Long_Long_Integer;

   procedure Font_Set_Fixed_Size_Scale_Mode
     (Self                  : Godot.TextServer.TextServer;
      Font_Rid              : Godot.RID;
      Fixed_Size_Scale_Mode : Godot.TextServer.FixedSizeScaleMode);

   function Font_Get_Fixed_Size_Scale_Mode
     (Self     : Godot.TextServer.TextServer;
      Font_Rid : Godot.RID) return Godot.TextServer.FixedSizeScaleMode;

   procedure Font_Set_Allow_System_Fallback
     (Self                  : Godot.TextServer.TextServer;
      Font_Rid              : Godot.RID;
      Allow_System_Fallback : Boolean);

   function Font_Is_Allow_System_Fallback (Self : Godot.TextServer.TextServer; Font_Rid : Godot.RID) return Boolean;

   procedure Font_Clear_System_Fallback_Cache (Self : Godot.TextServer.TextServer);

   procedure Font_Set_Force_Autohinter
     (Self             : Godot.TextServer.TextServer;
      Font_Rid         : Godot.RID;
      Force_Autohinter : Boolean);

   function Font_Is_Force_Autohinter (Self : Godot.TextServer.TextServer; Font_Rid : Godot.RID) return Boolean;

   procedure Font_Set_Modulate_Color_Glyphs
     (Self     : Godot.TextServer.TextServer;
      Font_Rid : Godot.RID;
      Modulate : Boolean);

   function Font_Is_Modulate_Color_Glyphs (Self : Godot.TextServer.TextServer; Font_Rid : Godot.RID) return Boolean;

   function Font_Get_Palette_Count
     (Self     : Godot.TextServer.TextServer;
      Font_Rid : Godot.RID) return Long_Long_Integer;

   function Font_Get_Palette_Name
     (Self     : Godot.TextServer.TextServer;
      Font_Rid : Godot.RID;
      Index    : Long_Long_Integer) return Godot.GString;

   function Font_Get_Palette_Colors
     (Self     : Godot.TextServer.TextServer;
      Font_Rid : Godot.RID;
      Index    : Long_Long_Integer) return Godot.PackedColorArray;

   procedure Font_Set_Palette_Custom_Colors
     (Self     : Godot.TextServer.TextServer;
      Font_Rid : Godot.RID;
      Colors   : Godot.PackedColorArray);

   function Font_Get_Palette_Custom_Colors
     (Self     : Godot.TextServer.TextServer;
      Font_Rid : Godot.RID) return Godot.PackedColorArray;

   function Font_Get_Used_Palette (Self : Godot.TextServer.TextServer; Font_Rid : Godot.RID) return Long_Long_Integer;

   procedure Font_Set_Used_Palette
     (Self     : Godot.TextServer.TextServer;
      Font_Rid : Godot.RID;
      Index    : Long_Long_Integer);

   procedure Font_Set_Hinting
     (Self          : Godot.TextServer.TextServer;
      Font_Rid      : Godot.RID;
      Hinting_Value : Godot.TextServer.Hinting);

   function Font_Get_Hinting
     (Self     : Godot.TextServer.TextServer;
      Font_Rid : Godot.RID) return Godot.TextServer.Hinting;

   procedure Font_Set_Subpixel_Positioning
     (Self                 : Godot.TextServer.TextServer;
      Font_Rid             : Godot.RID;
      Subpixel_Positioning : Godot.TextServer.SubpixelPositioning);

   function Font_Get_Subpixel_Positioning
     (Self     : Godot.TextServer.TextServer;
      Font_Rid : Godot.RID) return Godot.TextServer.SubpixelPositioning;

   procedure Font_Set_Keep_Rounding_Remainders
     (Self                     : Godot.TextServer.TextServer;
      Font_Rid                 : Godot.RID;
      Keep_Rounding_Remainders : Boolean);

   function Font_Get_Keep_Rounding_Remainders
     (Self     : Godot.TextServer.TextServer;
      Font_Rid : Godot.RID) return Boolean;

   procedure Font_Set_Embolden
     (Self     : Godot.TextServer.TextServer;
      Font_Rid : Godot.RID;
      Strength : Long_Float);

   function Font_Get_Embolden (Self : Godot.TextServer.TextServer; Font_Rid : Godot.RID) return Long_Float;

   procedure Font_Set_Spacing
     (Self     : Godot.TextServer.TextServer;
      Font_Rid : Godot.RID;
      Spacing  : Godot.TextServer.SpacingType;
      Value    : Long_Long_Integer);

   function Font_Get_Spacing
     (Self     : Godot.TextServer.TextServer;
      Font_Rid : Godot.RID;
      Spacing  : Godot.TextServer.SpacingType) return Long_Long_Integer;

   procedure Font_Set_Baseline_Offset
     (Self            : Godot.TextServer.TextServer;
      Font_Rid        : Godot.RID;
      Baseline_Offset : Long_Float);

   function Font_Get_Baseline_Offset (Self : Godot.TextServer.TextServer; Font_Rid : Godot.RID) return Long_Float;

   procedure Font_Set_Transform
     (Self      : Godot.TextServer.TextServer;
      Font_Rid  : Godot.RID;
      Transform : Godot.Transform2D);

   function Font_Get_Transform (Self : Godot.TextServer.TextServer; Font_Rid : Godot.RID) return Godot.Transform2D;

   procedure Font_Set_Variation_Coordinates
     (Self                  : Godot.TextServer.TextServer;
      Font_Rid              : Godot.RID;
      Variation_Coordinates : Godot.Dictionary);

   function Font_Get_Variation_Coordinates
     (Self     : Godot.TextServer.TextServer;
      Font_Rid : Godot.RID) return Godot.Dictionary;

   procedure Font_Set_Oversampling
     (Self         : Godot.TextServer.TextServer;
      Font_Rid     : Godot.RID;
      Oversampling : Long_Float);

   function Font_Get_Oversampling (Self : Godot.TextServer.TextServer; Font_Rid : Godot.RID) return Long_Float;

   --  Godot types: the result is Array[Vector2i].
   function Font_Get_Size_Cache_List (Self : Godot.TextServer.TextServer; Font_Rid : Godot.RID) return Godot.GArray;

   procedure Font_Clear_Size_Cache (Self : Godot.TextServer.TextServer; Font_Rid : Godot.RID);

   procedure Font_Remove_Size_Cache
     (Self     : Godot.TextServer.TextServer;
      Font_Rid : Godot.RID;
      Size     : Godot.Vector2i);

   --  Godot types: the result is Array[Dictionary].
   function Font_Get_Size_Cache_Info (Self : Godot.TextServer.TextServer; Font_Rid : Godot.RID) return Godot.GArray;

   procedure Font_Set_Ascent
     (Self     : Godot.TextServer.TextServer;
      Font_Rid : Godot.RID;
      Size     : Long_Long_Integer;
      Ascent   : Long_Float);

   function Font_Get_Ascent
     (Self     : Godot.TextServer.TextServer;
      Font_Rid : Godot.RID;
      Size     : Long_Long_Integer) return Long_Float;

   procedure Font_Set_Descent
     (Self     : Godot.TextServer.TextServer;
      Font_Rid : Godot.RID;
      Size     : Long_Long_Integer;
      Descent  : Long_Float);

   function Font_Get_Descent
     (Self     : Godot.TextServer.TextServer;
      Font_Rid : Godot.RID;
      Size     : Long_Long_Integer) return Long_Float;

   procedure Font_Set_Underline_Position
     (Self               : Godot.TextServer.TextServer;
      Font_Rid           : Godot.RID;
      Size               : Long_Long_Integer;
      Underline_Position : Long_Float);

   function Font_Get_Underline_Position
     (Self     : Godot.TextServer.TextServer;
      Font_Rid : Godot.RID;
      Size     : Long_Long_Integer) return Long_Float;

   procedure Font_Set_Underline_Thickness
     (Self                : Godot.TextServer.TextServer;
      Font_Rid            : Godot.RID;
      Size                : Long_Long_Integer;
      Underline_Thickness : Long_Float);

   function Font_Get_Underline_Thickness
     (Self     : Godot.TextServer.TextServer;
      Font_Rid : Godot.RID;
      Size     : Long_Long_Integer) return Long_Float;

   procedure Font_Set_Scale
     (Self     : Godot.TextServer.TextServer;
      Font_Rid : Godot.RID;
      Size     : Long_Long_Integer;
      Scale    : Long_Float);

   function Font_Get_Scale
     (Self     : Godot.TextServer.TextServer;
      Font_Rid : Godot.RID;
      Size     : Long_Long_Integer) return Long_Float;

   function Font_Get_Texture_Count
     (Self     : Godot.TextServer.TextServer;
      Font_Rid : Godot.RID;
      Size     : Godot.Vector2i) return Long_Long_Integer;

   procedure Font_Clear_Textures
     (Self     : Godot.TextServer.TextServer;
      Font_Rid : Godot.RID;
      Size     : Godot.Vector2i);

   procedure Font_Remove_Texture
     (Self          : Godot.TextServer.TextServer;
      Font_Rid      : Godot.RID;
      Size          : Godot.Vector2i;
      Texture_Index : Long_Long_Integer);

   procedure Font_Set_Texture_Image
     (Self          : Godot.TextServer.TextServer;
      Font_Rid      : Godot.RID;
      Size          : Godot.Vector2i;
      Texture_Index : Long_Long_Integer;
      Image_Value   : Godot.Image.Image'Class);

   function Font_Get_Texture_Image
     (Self          : Godot.TextServer.TextServer;
      Font_Rid      : Godot.RID;
      Size          : Godot.Vector2i;
      Texture_Index : Long_Long_Integer) return Godot.Image.Image'Class;

   procedure Font_Set_Texture_Offsets
     (Self          : Godot.TextServer.TextServer;
      Font_Rid      : Godot.RID;
      Size          : Godot.Vector2i;
      Texture_Index : Long_Long_Integer;
      Offset        : Godot.PackedInt32Array);

   function Font_Get_Texture_Offsets
     (Self          : Godot.TextServer.TextServer;
      Font_Rid      : Godot.RID;
      Size          : Godot.Vector2i;
      Texture_Index : Long_Long_Integer) return Godot.PackedInt32Array;

   function Font_Get_Glyph_List
     (Self     : Godot.TextServer.TextServer;
      Font_Rid : Godot.RID;
      Size     : Godot.Vector2i) return Godot.PackedInt32Array;

   procedure Font_Clear_Glyphs
     (Self     : Godot.TextServer.TextServer;
      Font_Rid : Godot.RID;
      Size     : Godot.Vector2i);

   procedure Font_Remove_Glyph
     (Self     : Godot.TextServer.TextServer;
      Font_Rid : Godot.RID;
      Size     : Godot.Vector2i;
      Glyph    : Long_Long_Integer);

   function Font_Get_Glyph_Advance
     (Self     : Godot.TextServer.TextServer;
      Font_Rid : Godot.RID;
      Size     : Long_Long_Integer;
      Glyph    : Long_Long_Integer) return Godot.Vector2;

   procedure Font_Set_Glyph_Advance
     (Self     : Godot.TextServer.TextServer;
      Font_Rid : Godot.RID;
      Size     : Long_Long_Integer;
      Glyph    : Long_Long_Integer;
      Advance  : Godot.Vector2);

   function Font_Get_Glyph_Offset
     (Self     : Godot.TextServer.TextServer;
      Font_Rid : Godot.RID;
      Size     : Godot.Vector2i;
      Glyph    : Long_Long_Integer) return Godot.Vector2;

   procedure Font_Set_Glyph_Offset
     (Self     : Godot.TextServer.TextServer;
      Font_Rid : Godot.RID;
      Size     : Godot.Vector2i;
      Glyph    : Long_Long_Integer;
      Offset   : Godot.Vector2);

   function Font_Get_Glyph_Size
     (Self     : Godot.TextServer.TextServer;
      Font_Rid : Godot.RID;
      Size     : Godot.Vector2i;
      Glyph    : Long_Long_Integer) return Godot.Vector2;

   procedure Font_Set_Glyph_Size
     (Self     : Godot.TextServer.TextServer;
      Font_Rid : Godot.RID;
      Size     : Godot.Vector2i;
      Glyph    : Long_Long_Integer;
      Gl_Size  : Godot.Vector2);

   function Font_Get_Glyph_Uv_Rect
     (Self     : Godot.TextServer.TextServer;
      Font_Rid : Godot.RID;
      Size     : Godot.Vector2i;
      Glyph    : Long_Long_Integer) return Godot.Rect2;

   procedure Font_Set_Glyph_Uv_Rect
     (Self     : Godot.TextServer.TextServer;
      Font_Rid : Godot.RID;
      Size     : Godot.Vector2i;
      Glyph    : Long_Long_Integer;
      Uv_Rect  : Godot.Rect2);

   function Font_Get_Glyph_Texture_Idx
     (Self     : Godot.TextServer.TextServer;
      Font_Rid : Godot.RID;
      Size     : Godot.Vector2i;
      Glyph    : Long_Long_Integer) return Long_Long_Integer;

   procedure Font_Set_Glyph_Texture_Idx
     (Self        : Godot.TextServer.TextServer;
      Font_Rid    : Godot.RID;
      Size        : Godot.Vector2i;
      Glyph       : Long_Long_Integer;
      Texture_Idx : Long_Long_Integer);

   function Font_Get_Glyph_Texture_Rid
     (Self     : Godot.TextServer.TextServer;
      Font_Rid : Godot.RID;
      Size     : Godot.Vector2i;
      Glyph    : Long_Long_Integer) return Godot.RID;

   function Font_Get_Glyph_Texture_Size
     (Self     : Godot.TextServer.TextServer;
      Font_Rid : Godot.RID;
      Size     : Godot.Vector2i;
      Glyph    : Long_Long_Integer) return Godot.Vector2;

   function Font_Get_Glyph_Contours
     (Self  : Godot.TextServer.TextServer;
      Font  : Godot.RID;
      Size  : Long_Long_Integer;
      Index : Long_Long_Integer) return Godot.Dictionary;

   --  Godot types: the result is Array[Vector2i].
   function Font_Get_Kerning_List
     (Self     : Godot.TextServer.TextServer;
      Font_Rid : Godot.RID;
      Size     : Long_Long_Integer) return Godot.GArray;

   procedure Font_Clear_Kerning_Map
     (Self     : Godot.TextServer.TextServer;
      Font_Rid : Godot.RID;
      Size     : Long_Long_Integer);

   procedure Font_Remove_Kerning
     (Self       : Godot.TextServer.TextServer;
      Font_Rid   : Godot.RID;
      Size       : Long_Long_Integer;
      Glyph_Pair : Godot.Vector2i);

   procedure Font_Set_Kerning
     (Self       : Godot.TextServer.TextServer;
      Font_Rid   : Godot.RID;
      Size       : Long_Long_Integer;
      Glyph_Pair : Godot.Vector2i;
      Kerning    : Godot.Vector2);

   function Font_Get_Kerning
     (Self       : Godot.TextServer.TextServer;
      Font_Rid   : Godot.RID;
      Size       : Long_Long_Integer;
      Glyph_Pair : Godot.Vector2i) return Godot.Vector2;

   function Font_Get_Glyph_Index
     (Self               : Godot.TextServer.TextServer;
      Font_Rid           : Godot.RID;
      Size               : Long_Long_Integer;
      Char               : Long_Long_Integer;
      Variation_Selector : Long_Long_Integer) return Long_Long_Integer;

   function Font_Get_Char_From_Glyph_Index
     (Self        : Godot.TextServer.TextServer;
      Font_Rid    : Godot.RID;
      Size        : Long_Long_Integer;
      Glyph_Index : Long_Long_Integer) return Long_Long_Integer;

   function Font_Has_Char
     (Self     : Godot.TextServer.TextServer;
      Font_Rid : Godot.RID;
      Char     : Long_Long_Integer) return Boolean;

   function Font_Get_Supported_Chars (Self : Godot.TextServer.TextServer; Font_Rid : Godot.RID) return Godot.GString;

   function Font_Get_Supported_Glyphs
     (Self     : Godot.TextServer.TextServer;
      Font_Rid : Godot.RID) return Godot.PackedInt32Array;

   procedure Font_Render_Range
     (Self      : Godot.TextServer.TextServer;
      Font_Rid  : Godot.RID;
      Size      : Godot.Vector2i;
      Start     : Long_Long_Integer;
      End_Value : Long_Long_Integer);

   procedure Font_Render_Glyph
     (Self     : Godot.TextServer.TextServer;
      Font_Rid : Godot.RID;
      Size     : Godot.Vector2i;
      Index    : Long_Long_Integer);

   procedure Font_Draw_Glyph
     (Self         : Godot.TextServer.TextServer;
      Font_Rid     : Godot.RID;
      Canvas       : Godot.RID;
      Size         : Long_Long_Integer;
      Pos          : Godot.Vector2;
      Index        : Long_Long_Integer;
      Color_Value  : Godot.Color := Godot.Color'(1.0, 1.0, 1.0, 1.0);
      Oversampling : Float := 0.0);

   procedure Font_Draw_Glyph_Outline
     (Self         : Godot.TextServer.TextServer;
      Font_Rid     : Godot.RID;
      Canvas       : Godot.RID;
      Size         : Long_Long_Integer;
      Outline_Size : Long_Long_Integer;
      Pos          : Godot.Vector2;
      Index        : Long_Long_Integer;
      Color_Value  : Godot.Color := Godot.Color'(1.0, 1.0, 1.0, 1.0);
      Oversampling : Float := 0.0);

   function Font_Is_Language_Supported
     (Self     : Godot.TextServer.TextServer;
      Font_Rid : Godot.RID;
      Language : Godot.GString) return Boolean;

   procedure Font_Set_Language_Support_Override
     (Self      : Godot.TextServer.TextServer;
      Font_Rid  : Godot.RID;
      Language  : Godot.GString;
      Supported : Boolean);

   function Font_Get_Language_Support_Override
     (Self     : Godot.TextServer.TextServer;
      Font_Rid : Godot.RID;
      Language : Godot.GString) return Boolean;

   procedure Font_Remove_Language_Support_Override
     (Self     : Godot.TextServer.TextServer;
      Font_Rid : Godot.RID;
      Language : Godot.GString);

   function Font_Get_Language_Support_Overrides
     (Self     : Godot.TextServer.TextServer;
      Font_Rid : Godot.RID) return Godot.PackedStringArray;

   function Font_Is_Script_Supported
     (Self     : Godot.TextServer.TextServer;
      Font_Rid : Godot.RID;
      Script   : Godot.GString) return Boolean;

   procedure Font_Set_Script_Support_Override
     (Self      : Godot.TextServer.TextServer;
      Font_Rid  : Godot.RID;
      Script    : Godot.GString;
      Supported : Boolean);

   function Font_Get_Script_Support_Override
     (Self     : Godot.TextServer.TextServer;
      Font_Rid : Godot.RID;
      Script   : Godot.GString) return Boolean;

   procedure Font_Remove_Script_Support_Override
     (Self     : Godot.TextServer.TextServer;
      Font_Rid : Godot.RID;
      Script   : Godot.GString);

   function Font_Get_Script_Support_Overrides
     (Self     : Godot.TextServer.TextServer;
      Font_Rid : Godot.RID) return Godot.PackedStringArray;

   procedure Font_Set_Opentype_Feature_Overrides
     (Self      : Godot.TextServer.TextServer;
      Font_Rid  : Godot.RID;
      Overrides : Godot.Dictionary);

   function Font_Get_Opentype_Feature_Overrides
     (Self     : Godot.TextServer.TextServer;
      Font_Rid : Godot.RID) return Godot.Dictionary;

   function Font_Supported_Feature_List
     (Self     : Godot.TextServer.TextServer;
      Font_Rid : Godot.RID) return Godot.Dictionary;

   function Font_Supported_Variation_List
     (Self     : Godot.TextServer.TextServer;
      Font_Rid : Godot.RID) return Godot.Dictionary;

   function Font_Get_Global_Oversampling (Self : Godot.TextServer.TextServer) return Long_Float;

   procedure Font_Set_Global_Oversampling (Self : Godot.TextServer.TextServer; Oversampling : Long_Float);

   function Get_Hex_Code_Box_Size
     (Self  : Godot.TextServer.TextServer;
      Size  : Long_Long_Integer;
      Index : Long_Long_Integer) return Godot.Vector2;

   procedure Draw_Hex_Code_Box
     (Self        : Godot.TextServer.TextServer;
      Canvas      : Godot.RID;
      Size        : Long_Long_Integer;
      Pos         : Godot.Vector2;
      Index       : Long_Long_Integer;
      Color_Value : Godot.Color);

   function Create_Shaped_Text
     (Self              : Godot.TextServer.TextServer;
      Direction_Value   : Godot.TextServer.Direction := Godot.TextServer.DIRECTION_AUTO;
      Orientation_Value : Godot.TextServer.Orientation := Godot.TextServer.ORIENTATION_HORIZONTAL) return Godot.RID;

   procedure Shaped_Text_Clear (Self : Godot.TextServer.TextServer; Rid_Value : Godot.RID);

   function Shaped_Text_Duplicate (Self : Godot.TextServer.TextServer; Rid_Value : Godot.RID) return Godot.RID;

   procedure Shaped_Text_Set_Direction
     (Self            : Godot.TextServer.TextServer;
      Shaped          : Godot.RID;
      Direction_Value : Godot.TextServer.Direction := Godot.TextServer.DIRECTION_AUTO);

   function Shaped_Text_Get_Direction
     (Self   : Godot.TextServer.TextServer;
      Shaped : Godot.RID) return Godot.TextServer.Direction;

   function Shaped_Text_Get_Inferred_Direction
     (Self   : Godot.TextServer.TextServer;
      Shaped : Godot.RID) return Godot.TextServer.Direction;

   procedure Shaped_Text_Set_Bidi_Override
     (Self     : Godot.TextServer.TextServer;
      Shaped   : Godot.RID;
      Override : Godot.GArray);

   procedure Shaped_Text_Set_Custom_Punctuation
     (Self   : Godot.TextServer.TextServer;
      Shaped : Godot.RID;
      Punct  : Godot.GString);

   function Shaped_Text_Get_Custom_Punctuation
     (Self   : Godot.TextServer.TextServer;
      Shaped : Godot.RID) return Godot.GString;

   procedure Shaped_Text_Set_Custom_Ellipsis
     (Self   : Godot.TextServer.TextServer;
      Shaped : Godot.RID;
      Char   : Long_Long_Integer);

   function Shaped_Text_Get_Custom_Ellipsis
     (Self   : Godot.TextServer.TextServer;
      Shaped : Godot.RID) return Long_Long_Integer;

   procedure Shaped_Text_Set_Orientation
     (Self              : Godot.TextServer.TextServer;
      Shaped            : Godot.RID;
      Orientation_Value : Godot.TextServer.Orientation := Godot.TextServer.ORIENTATION_HORIZONTAL);

   function Shaped_Text_Get_Orientation
     (Self   : Godot.TextServer.TextServer;
      Shaped : Godot.RID) return Godot.TextServer.Orientation;

   procedure Shaped_Text_Set_Preserve_Invalid
     (Self    : Godot.TextServer.TextServer;
      Shaped  : Godot.RID;
      Enabled : Boolean);

   function Shaped_Text_Get_Preserve_Invalid (Self : Godot.TextServer.TextServer; Shaped : Godot.RID) return Boolean;

   procedure Shaped_Text_Set_Preserve_Control
     (Self    : Godot.TextServer.TextServer;
      Shaped  : Godot.RID;
      Enabled : Boolean);

   function Shaped_Text_Get_Preserve_Control (Self : Godot.TextServer.TextServer; Shaped : Godot.RID) return Boolean;

   procedure Shaped_Text_Set_Spacing
     (Self    : Godot.TextServer.TextServer;
      Shaped  : Godot.RID;
      Spacing : Godot.TextServer.SpacingType;
      Value   : Long_Long_Integer);

   function Shaped_Text_Get_Spacing
     (Self    : Godot.TextServer.TextServer;
      Shaped  : Godot.RID;
      Spacing : Godot.TextServer.SpacingType) return Long_Long_Integer;

   --  Godot types: Fonts is Array[RID].
   function Shaped_Text_Add_String
     (Self              : Godot.TextServer.TextServer;
      Shaped            : Godot.RID;
      Text              : Godot.GString;
      Fonts             : Godot.GArray;
      Size              : Long_Long_Integer;
      Opentype_Features : Godot.Dictionary := Godot.Empty;
      Language          : Godot.GString := "";
      Meta              : Godot.Variant := Godot.NIL) return Boolean;

   function Shaped_Text_Add_Object
     (Self         : Godot.TextServer.TextServer;
      Shaped       : Godot.RID;
      Key          : Godot.Variant;
      Size         : Godot.Vector2;
      Inline_Align : Godot.Global_Scope.InlineAlignment := Godot.Global_Scope.INLINE_ALIGNMENT_CENTER;
      Length       : Long_Long_Integer := 1;
      Baseline     : Long_Float := 0.0) return Boolean;

   function Shaped_Text_Resize_Object
     (Self         : Godot.TextServer.TextServer;
      Shaped       : Godot.RID;
      Key          : Godot.Variant;
      Size         : Godot.Vector2;
      Inline_Align : Godot.Global_Scope.InlineAlignment := Godot.Global_Scope.INLINE_ALIGNMENT_CENTER;
      Baseline     : Long_Float := 0.0) return Boolean;

   function Shaped_Text_Has_Object
     (Self   : Godot.TextServer.TextServer;
      Shaped : Godot.RID;
      Key    : Godot.Variant) return Boolean;

   function Shaped_Get_Text (Self : Godot.TextServer.TextServer; Shaped : Godot.RID) return Godot.GString;

   function Shaped_Get_Span_Count (Self : Godot.TextServer.TextServer; Shaped : Godot.RID) return Long_Long_Integer;

   function Shaped_Get_Span_Meta
     (Self   : Godot.TextServer.TextServer;
      Shaped : Godot.RID;
      Index  : Long_Long_Integer) return Godot.Variant;

   function Shaped_Get_Span_Embedded_Object
     (Self   : Godot.TextServer.TextServer;
      Shaped : Godot.RID;
      Index  : Long_Long_Integer) return Godot.Variant;

   function Shaped_Get_Span_Text
     (Self   : Godot.TextServer.TextServer;
      Shaped : Godot.RID;
      Index  : Long_Long_Integer) return Godot.GString;

   function Shaped_Get_Span_Object
     (Self   : Godot.TextServer.TextServer;
      Shaped : Godot.RID;
      Index  : Long_Long_Integer) return Godot.Variant;

   --  Godot types: Fonts is Array[RID].
   procedure Shaped_Set_Span_Update_Font
     (Self              : Godot.TextServer.TextServer;
      Shaped            : Godot.RID;
      Index             : Long_Long_Integer;
      Fonts             : Godot.GArray;
      Size              : Long_Long_Integer;
      Opentype_Features : Godot.Dictionary := Godot.Empty);

   function Shaped_Get_Run_Count (Self : Godot.TextServer.TextServer; Shaped : Godot.RID) return Long_Long_Integer;

   function Shaped_Get_Run_Text
     (Self   : Godot.TextServer.TextServer;
      Shaped : Godot.RID;
      Index  : Long_Long_Integer) return Godot.GString;

   function Shaped_Get_Run_Range
     (Self   : Godot.TextServer.TextServer;
      Shaped : Godot.RID;
      Index  : Long_Long_Integer) return Godot.Vector2i;

   function Shaped_Get_Run_Glyph_Range
     (Self   : Godot.TextServer.TextServer;
      Shaped : Godot.RID;
      Index  : Long_Long_Integer) return Godot.Vector2i;

   function Shaped_Get_Run_Font_Rid
     (Self   : Godot.TextServer.TextServer;
      Shaped : Godot.RID;
      Index  : Long_Long_Integer) return Godot.RID;

   function Shaped_Get_Run_Font_Size
     (Self   : Godot.TextServer.TextServer;
      Shaped : Godot.RID;
      Index  : Long_Long_Integer) return Integer;

   function Shaped_Get_Run_Language
     (Self   : Godot.TextServer.TextServer;
      Shaped : Godot.RID;
      Index  : Long_Long_Integer) return Godot.GString;

   function Shaped_Get_Run_Direction
     (Self   : Godot.TextServer.TextServer;
      Shaped : Godot.RID;
      Index  : Long_Long_Integer) return Godot.TextServer.Direction;

   function Shaped_Get_Run_Object
     (Self   : Godot.TextServer.TextServer;
      Shaped : Godot.RID;
      Index  : Long_Long_Integer) return Godot.Variant;

   function Shaped_Text_Substr
     (Self   : Godot.TextServer.TextServer;
      Shaped : Godot.RID;
      Start  : Long_Long_Integer;
      Length : Long_Long_Integer) return Godot.RID;

   function Shaped_Text_Get_Parent (Self : Godot.TextServer.TextServer; Shaped : Godot.RID) return Godot.RID;

   function Shaped_Text_Fit_To_Width
     (Self                : Godot.TextServer.TextServer;
      Shaped              : Godot.RID;
      Width               : Long_Float;
      Justification_Flags : Godot.TextServer.JustificationFlag := Godot.TextServer.JustificationFlag (3))
     return Long_Float;

   function Shaped_Text_Tab_Align
     (Self      : Godot.TextServer.TextServer;
      Shaped    : Godot.RID;
      Tab_Stops : Godot.PackedFloat32Array) return Long_Float;

   function Shaped_Text_Shape (Self : Godot.TextServer.TextServer; Shaped : Godot.RID) return Boolean;

   function Shaped_Text_Is_Ready (Self : Godot.TextServer.TextServer; Shaped : Godot.RID) return Boolean;

   function Shaped_Text_Has_Visible_Chars (Self : Godot.TextServer.TextServer; Shaped : Godot.RID) return Boolean;

   --  Godot types: the result is Array[Dictionary].
   function Shaped_Text_Get_Glyphs (Self : Godot.TextServer.TextServer; Shaped : Godot.RID) return Godot.GArray;

   --  Godot types: the result is Array[Dictionary].
   function Shaped_Text_Sort_Logical (Self : Godot.TextServer.TextServer; Shaped : Godot.RID) return Godot.GArray;

   function Shaped_Text_Get_Glyph_Count
     (Self   : Godot.TextServer.TextServer;
      Shaped : Godot.RID) return Long_Long_Integer;

   function Shaped_Text_Get_Range (Self : Godot.TextServer.TextServer; Shaped : Godot.RID) return Godot.Vector2i;

   function Shaped_Text_Get_Line_Breaks_Adv
     (Self        : Godot.TextServer.TextServer;
      Shaped      : Godot.RID;
      Width       : Godot.PackedFloat32Array;
      Start       : Long_Long_Integer := 0;
      Once        : Boolean := True;
      Break_Flags : Godot.TextServer.LineBreakFlag := Godot.TextServer.LineBreakFlag (3))
     return Godot.PackedInt32Array;

   function Shaped_Text_Get_Line_Breaks
     (Self        : Godot.TextServer.TextServer;
      Shaped      : Godot.RID;
      Width       : Long_Float;
      Start       : Long_Long_Integer := 0;
      Break_Flags : Godot.TextServer.LineBreakFlag := Godot.TextServer.LineBreakFlag (3))
     return Godot.PackedInt32Array;

   function Shaped_Text_Get_Word_Breaks
     (Self                : Godot.TextServer.TextServer;
      Shaped              : Godot.RID;
      Grapheme_Flags      : Godot.TextServer.GraphemeFlag := Godot.TextServer.GraphemeFlag (264);
      Skip_Grapheme_Flags : Godot.TextServer.GraphemeFlag := Godot.TextServer.GraphemeFlag (4))
     return Godot.PackedInt32Array;

   function Shaped_Text_Get_Trim_Pos
     (Self   : Godot.TextServer.TextServer;
      Shaped : Godot.RID) return Long_Long_Integer;

   function Shaped_Text_Get_Ellipsis_Pos
     (Self   : Godot.TextServer.TextServer;
      Shaped : Godot.RID) return Long_Long_Integer;

   --  Godot types: the result is Array[Dictionary].
   function Shaped_Text_Get_Ellipsis_Glyphs
     (Self   : Godot.TextServer.TextServer;
      Shaped : Godot.RID) return Godot.GArray;

   function Shaped_Text_Get_Ellipsis_Glyph_Count
     (Self   : Godot.TextServer.TextServer;
      Shaped : Godot.RID) return Long_Long_Integer;

   procedure Shaped_Text_Overrun_Trim_To_Width
     (Self               : Godot.TextServer.TextServer;
      Shaped             : Godot.RID;
      Width              : Long_Float := 0.0;
      Overrun_Trim_Flags : Godot.TextServer.TextOverrunFlag := Godot.TextServer.TextOverrunFlag (0));

   function Shaped_Text_Get_Objects (Self : Godot.TextServer.TextServer; Shaped : Godot.RID) return Godot.GArray;

   function Shaped_Text_Get_Object_Rect
     (Self   : Godot.TextServer.TextServer;
      Shaped : Godot.RID;
      Key    : Godot.Variant) return Godot.Rect2;

   function Shaped_Text_Get_Object_Range
     (Self   : Godot.TextServer.TextServer;
      Shaped : Godot.RID;
      Key    : Godot.Variant) return Godot.Vector2i;

   function Shaped_Text_Get_Object_Glyph
     (Self   : Godot.TextServer.TextServer;
      Shaped : Godot.RID;
      Key    : Godot.Variant) return Long_Long_Integer;

   function Shaped_Text_Get_Size (Self : Godot.TextServer.TextServer; Shaped : Godot.RID) return Godot.Vector2;

   function Shaped_Text_Get_Ascent (Self : Godot.TextServer.TextServer; Shaped : Godot.RID) return Long_Float;

   function Shaped_Text_Get_Descent (Self : Godot.TextServer.TextServer; Shaped : Godot.RID) return Long_Float;

   function Shaped_Text_Get_Width (Self : Godot.TextServer.TextServer; Shaped : Godot.RID) return Long_Float;

   function Shaped_Text_Get_Underline_Position
     (Self   : Godot.TextServer.TextServer;
      Shaped : Godot.RID) return Long_Float;

   function Shaped_Text_Get_Underline_Thickness
     (Self   : Godot.TextServer.TextServer;
      Shaped : Godot.RID) return Long_Float;

   function Shaped_Text_Get_Carets
     (Self     : Godot.TextServer.TextServer;
      Shaped   : Godot.RID;
      Position : Long_Long_Integer) return Godot.Dictionary;

   function Shaped_Text_Get_Selection
     (Self      : Godot.TextServer.TextServer;
      Shaped    : Godot.RID;
      Start     : Long_Long_Integer;
      End_Value : Long_Long_Integer) return Godot.PackedVector2Array;

   function Shaped_Text_Hit_Test_Grapheme
     (Self   : Godot.TextServer.TextServer;
      Shaped : Godot.RID;
      Coords : Long_Float) return Long_Long_Integer;

   function Shaped_Text_Hit_Test_Position
     (Self   : Godot.TextServer.TextServer;
      Shaped : Godot.RID;
      Coords : Long_Float) return Long_Long_Integer;

   function Shaped_Text_Get_Grapheme_Bounds
     (Self   : Godot.TextServer.TextServer;
      Shaped : Godot.RID;
      Pos    : Long_Long_Integer) return Godot.Vector2;

   function Shaped_Text_Next_Grapheme_Pos
     (Self   : Godot.TextServer.TextServer;
      Shaped : Godot.RID;
      Pos    : Long_Long_Integer) return Long_Long_Integer;

   function Shaped_Text_Prev_Grapheme_Pos
     (Self   : Godot.TextServer.TextServer;
      Shaped : Godot.RID;
      Pos    : Long_Long_Integer) return Long_Long_Integer;

   function Shaped_Text_Get_Character_Breaks
     (Self   : Godot.TextServer.TextServer;
      Shaped : Godot.RID) return Godot.PackedInt32Array;

   function Shaped_Text_Next_Character_Pos
     (Self   : Godot.TextServer.TextServer;
      Shaped : Godot.RID;
      Pos    : Long_Long_Integer) return Long_Long_Integer;

   function Shaped_Text_Prev_Character_Pos
     (Self   : Godot.TextServer.TextServer;
      Shaped : Godot.RID;
      Pos    : Long_Long_Integer) return Long_Long_Integer;

   function Shaped_Text_Closest_Character_Pos
     (Self   : Godot.TextServer.TextServer;
      Shaped : Godot.RID;
      Pos    : Long_Long_Integer) return Long_Long_Integer;

   procedure Shaped_Text_Draw
     (Self         : Godot.TextServer.TextServer;
      Shaped       : Godot.RID;
      Canvas       : Godot.RID;
      Pos          : Godot.Vector2;
      Clip_L       : Long_Float := -1.0;
      Clip_R       : Long_Float := -1.0;
      Color_Value  : Godot.Color := Godot.Color'(1.0, 1.0, 1.0, 1.0);
      Oversampling : Float := 0.0);

   procedure Shaped_Text_Draw_Outline
     (Self         : Godot.TextServer.TextServer;
      Shaped       : Godot.RID;
      Canvas       : Godot.RID;
      Pos          : Godot.Vector2;
      Clip_L       : Long_Float := -1.0;
      Clip_R       : Long_Float := -1.0;
      Outline_Size : Long_Long_Integer := 1;
      Color_Value  : Godot.Color := Godot.Color'(1.0, 1.0, 1.0, 1.0);
      Oversampling : Float := 0.0);

   function Shaped_Text_Get_Dominant_Direction_In_Range
     (Self      : Godot.TextServer.TextServer;
      Shaped    : Godot.RID;
      Start     : Long_Long_Integer;
      End_Value : Long_Long_Integer) return Godot.TextServer.Direction;

   function Format_Number
     (Self     : Godot.TextServer.TextServer;
      Number   : Godot.GString;
      Language : Godot.GString := "") return Godot.GString;

   function Parse_Number
     (Self     : Godot.TextServer.TextServer;
      Number   : Godot.GString;
      Language : Godot.GString := "") return Godot.GString;

   function Percent_Sign (Self : Godot.TextServer.TextServer; Language : Godot.GString := "") return Godot.GString;

   function String_Get_Word_Breaks
     (Self           : Godot.TextServer.TextServer;
      String         : Godot.GString;
      Language       : Godot.GString := "";
      Chars_Per_Line : Long_Long_Integer := 0) return Godot.PackedInt32Array;

   function String_Get_Character_Breaks
     (Self     : Godot.TextServer.TextServer;
      String   : Godot.GString;
      Language : Godot.GString := "") return Godot.PackedInt32Array;

   function Is_Confusable
     (Self   : Godot.TextServer.TextServer;
      String : Godot.GString;
      Dict   : Godot.PackedStringArray) return Long_Long_Integer;

   function Spoof_Check (Self : Godot.TextServer.TextServer; String : Godot.GString) return Boolean;

   function Strip_Diacritics (Self : Godot.TextServer.TextServer; String : Godot.GString) return Godot.GString;

   function Is_Valid_Identifier (Self : Godot.TextServer.TextServer; String : Godot.GString) return Boolean;

   function Is_Valid_Letter (Self : Godot.TextServer.TextServer; Unicode : Interfaces.Unsigned_64) return Boolean;

   function String_To_Upper
     (Self     : Godot.TextServer.TextServer;
      String   : Godot.GString;
      Language : Godot.GString := "") return Godot.GString;

   function String_To_Lower
     (Self     : Godot.TextServer.TextServer;
      String   : Godot.GString;
      Language : Godot.GString := "") return Godot.GString;

   function String_To_Title
     (Self     : Godot.TextServer.TextServer;
      String   : Godot.GString;
      Language : Godot.GString := "") return Godot.GString;

   --  Godot types: the result is Array[Vector3i].
   function Parse_Structured_Text
     (Self        : Godot.TextServer.TextServer;
      Parser_Type : Godot.TextServer.StructuredTextParser;
      Args        : Godot.GArray;
      Text        : Godot.GString) return Godot.GArray;

   --  Make Extended, an Ada type derived from TextServer, a new Godot class named Name. Give the procedures that
   --  override Godot's virtual methods (Ready => My_Ready'Access...); leave out the others. Instantiate at
   --  library level, and call Register when your library initializes at the Scene level (on the main thread).
   --  Runs_In_Editor: run the class's code in the editor too, as GDScript's @tool does.
   generic
      type Extended is new Godot.TextServer.TextServer with private;
      Name : Standard.String;
      Runs_In_Editor : Boolean := False;
      --  Every notification the object receives, as _notification in GDScript: What is one of the
      --  NOTIFICATION_ constants of this class and its ancestors, such as NOTIFICATION_READY.
      Notification : access procedure (Self : in out Extended; What : Integer) := null;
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

end Godot.TextServer;
