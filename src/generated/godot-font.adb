--  GENERATED from extension_api.json by tools/generate.py. DO NOT EDIT.
--  Regenerate with: make generate

with Godot.Runtime;
with Godot.TextServer;
with Godot.Virtuals;
with Interfaces;
with System;
with Ada.Unchecked_Deallocation;
with System.Address_To_Access_Conversions;
with Godot.Registry;
with Godot.Virtuals.Resource;

package body Godot.Font is

   pragma Warnings (Off, "use clause for type*");
   use type Interfaces.Integer_64;
   use type Interfaces.Unsigned_8;
   pragma Warnings (On, "use clause for type*");

   function Make (Handle : System.Address; Counted : Boolean) return Godot.Wrapper'Class is
   begin
      return Result : Godot.Font.Font do
         Godot.Wrapper (Result).Handle := Handle;
         Godot.Wrapper (Result).Counted := Counted;
      end return;
   end Make;

   Set_Fallbacks_Bind : Runtime.Method_Cache;

   procedure Set_Fallbacks (Self : Godot.Font.Font; Fallbacks : Godot.GArray) is
   begin
      Runtime.Call (Set_Fallbacks_Bind, "Font", "set_fallbacks", 381264803, Runtime.Not_Null (Godot.Handle (Self)),
         [Fallbacks.Value.Native'Address], System.Null_Address);
   end Set_Fallbacks;

   Get_Fallbacks_Bind : Runtime.Method_Cache;

   function Get_Fallbacks (Self : Godot.Font.Font) return Godot.GArray is
      Result : aliased Godot.GArray;
   begin
      Runtime.Call (Get_Fallbacks_Bind, "Font", "get_fallbacks", 3995934104, Runtime.Not_Null (Godot.Handle (Self)),
         Runtime.NO_ARGUMENTS, Result.Value.Native'Address);
      return Result;
   end Get_Fallbacks;

   Find_Variation_Bind : Runtime.Method_Cache;

   function Find_Variation
     (Self                  : Godot.Font.Font;
      Variation_Coordinates : Godot.Dictionary;
      Face_Index            : Integer := 0;
      Strength              : Float := 0.0;
      Transform             : Godot.Transform2D := Godot.Transform2D'((1.0, 0.0), (0.0, 1.0), (0.0, 0.0));
      Spacing_Top           : Integer := 0;
      Spacing_Bottom        : Integer := 0;
      Spacing_Space         : Integer := 0;
      Spacing_Glyph         : Integer := 0;
      Baseline_Offset       : Float := 0.0;
      Palette_Index         : Long_Long_Integer := 0;
      Custom_Colors         : Godot.PackedColorArray := Godot.Empty) return Godot.RID is
      Face_Index_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Face_Index);
      Strength_Argument : aliased constant Long_Float := Long_Float (Strength);
      Transform_Argument : aliased constant Godot.Transform2D := Transform;
      Spacing_Top_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Spacing_Top);
      Spacing_Bottom_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Spacing_Bottom);
      Spacing_Space_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Spacing_Space);
      Spacing_Glyph_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Spacing_Glyph);
      Baseline_Offset_Argument : aliased constant Long_Float := Long_Float (Baseline_Offset);
      Palette_Index_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Palette_Index);
      Result : aliased Godot.RID;
   begin
      Runtime.Call (Find_Variation_Bind, "Font", "find_variation", 3275867622, Runtime.Not_Null (Godot.Handle (Self)),
         [Variation_Coordinates.Value.Native'Address, Face_Index_Argument'Address, Strength_Argument'Address,
         Transform_Argument'Address, Spacing_Top_Argument'Address, Spacing_Bottom_Argument'Address,
         Spacing_Space_Argument'Address, Spacing_Glyph_Argument'Address, Baseline_Offset_Argument'Address,
         Palette_Index_Argument'Address, Custom_Colors.Value.Native'Address], Result'Address);
      return Result;
   end Find_Variation;

   Get_Rids_Bind : Runtime.Method_Cache;

   function Get_Rids (Self : Godot.Font.Font) return Godot.GArray is
      Result : aliased Godot.GArray;
   begin
      Runtime.Call (Get_Rids_Bind, "Font", "get_rids", 3995934104, Runtime.Not_Null (Godot.Handle (Self)),
         Runtime.NO_ARGUMENTS, Result.Value.Native'Address);
      return Result;
   end Get_Rids;

   Get_Height_Bind : Runtime.Method_Cache;

   function Get_Height (Self : Godot.Font.Font; Font_Size : Integer := 16) return Float is
      Font_Size_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Font_Size);
      Result : aliased Long_Float := 0.0;
   begin
      Runtime.Call (Get_Height_Bind, "Font", "get_height", 378113874, Runtime.Not_Null (Godot.Handle (Self)),
         [Font_Size_Argument'Address], Result'Address);
      return Float (Result);
   end Get_Height;

   Get_Ascent_Bind : Runtime.Method_Cache;

   function Get_Ascent (Self : Godot.Font.Font; Font_Size : Integer := 16) return Float is
      Font_Size_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Font_Size);
      Result : aliased Long_Float := 0.0;
   begin
      Runtime.Call (Get_Ascent_Bind, "Font", "get_ascent", 378113874, Runtime.Not_Null (Godot.Handle (Self)),
         [Font_Size_Argument'Address], Result'Address);
      return Float (Result);
   end Get_Ascent;

   Get_Descent_Bind : Runtime.Method_Cache;

   function Get_Descent (Self : Godot.Font.Font; Font_Size : Integer := 16) return Float is
      Font_Size_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Font_Size);
      Result : aliased Long_Float := 0.0;
   begin
      Runtime.Call (Get_Descent_Bind, "Font", "get_descent", 378113874, Runtime.Not_Null (Godot.Handle (Self)),
         [Font_Size_Argument'Address], Result'Address);
      return Float (Result);
   end Get_Descent;

   Get_Underline_Position_Bind : Runtime.Method_Cache;

   function Get_Underline_Position (Self : Godot.Font.Font; Font_Size : Integer := 16) return Float is
      Font_Size_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Font_Size);
      Result : aliased Long_Float := 0.0;
   begin
      Runtime.Call (Get_Underline_Position_Bind, "Font", "get_underline_position", 378113874,
         Runtime.Not_Null (Godot.Handle (Self)), [Font_Size_Argument'Address], Result'Address);
      return Float (Result);
   end Get_Underline_Position;

   Get_Underline_Thickness_Bind : Runtime.Method_Cache;

   function Get_Underline_Thickness (Self : Godot.Font.Font; Font_Size : Integer := 16) return Float is
      Font_Size_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Font_Size);
      Result : aliased Long_Float := 0.0;
   begin
      Runtime.Call (Get_Underline_Thickness_Bind, "Font", "get_underline_thickness", 378113874,
         Runtime.Not_Null (Godot.Handle (Self)), [Font_Size_Argument'Address], Result'Address);
      return Float (Result);
   end Get_Underline_Thickness;

   Get_Font_Name_Bind : Runtime.Method_Cache;

   function Get_Font_Name (Self : Godot.Font.Font) return Godot.GString is
      Result : aliased Godot.GString;
   begin
      Runtime.Call (Get_Font_Name_Bind, "Font", "get_font_name", 201670096, Runtime.Not_Null (Godot.Handle (Self)),
         Runtime.NO_ARGUMENTS, Result.Value.Native'Address);
      return Result;
   end Get_Font_Name;

   Get_Font_Style_Name_Bind : Runtime.Method_Cache;

   function Get_Font_Style_Name (Self : Godot.Font.Font) return Godot.GString is
      Result : aliased Godot.GString;
   begin
      Runtime.Call (Get_Font_Style_Name_Bind, "Font", "get_font_style_name", 201670096,
         Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, Result.Value.Native'Address);
      return Result;
   end Get_Font_Style_Name;

   Get_Ot_Name_Strings_Bind : Runtime.Method_Cache;

   function Get_Ot_Name_Strings (Self : Godot.Font.Font) return Godot.Dictionary is
      Result : aliased Godot.Dictionary;
   begin
      Runtime.Call (Get_Ot_Name_Strings_Bind, "Font", "get_ot_name_strings", 3102165223,
         Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, Result.Value.Native'Address);
      return Result;
   end Get_Ot_Name_Strings;

   Get_Font_Style_Bind : Runtime.Method_Cache;

   function Get_Font_Style (Self : Godot.Font.Font) return Godot.TextServer.FontStyle is
      Result : aliased Interfaces.Integer_64 := 0;
   begin
      Runtime.Call (Get_Font_Style_Bind, "Font", "get_font_style", 2520224254, Runtime.Not_Null (Godot.Handle (Self)),
         Runtime.NO_ARGUMENTS, Result'Address);
      return Godot.TextServer.FontStyle (Runtime.To_Unsigned_64 (Result));
   end Get_Font_Style;

   Get_Font_Weight_Bind : Runtime.Method_Cache;

   function Get_Font_Weight (Self : Godot.Font.Font) return Integer is
      Result : aliased Interfaces.Integer_64 := 0;
   begin
      Runtime.Call (Get_Font_Weight_Bind, "Font", "get_font_weight", 3905245786,
         Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, Result'Address);
      return Integer (Result);
   end Get_Font_Weight;

   Get_Font_Stretch_Bind : Runtime.Method_Cache;

   function Get_Font_Stretch (Self : Godot.Font.Font) return Integer is
      Result : aliased Interfaces.Integer_64 := 0;
   begin
      Runtime.Call (Get_Font_Stretch_Bind, "Font", "get_font_stretch", 3905245786,
         Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, Result'Address);
      return Integer (Result);
   end Get_Font_Stretch;

   Get_Palette_Count_Bind : Runtime.Method_Cache;

   function Get_Palette_Count (Self : Godot.Font.Font) return Long_Long_Integer is
      Result : aliased Interfaces.Integer_64 := 0;
   begin
      Runtime.Call (Get_Palette_Count_Bind, "Font", "get_palette_count", 3905245786,
         Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, Result'Address);
      return Long_Long_Integer (Result);
   end Get_Palette_Count;

   Get_Palette_Name_Bind : Runtime.Method_Cache;

   function Get_Palette_Name (Self : Godot.Font.Font; Index : Long_Long_Integer) return Godot.GString is
      Index_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Index);
      Result : aliased Godot.GString;
   begin
      Runtime.Call (Get_Palette_Name_Bind, "Font", "get_palette_name", 844755477,
         Runtime.Not_Null (Godot.Handle (Self)), [Index_Argument'Address], Result.Value.Native'Address);
      return Result;
   end Get_Palette_Name;

   Get_Palette_Colors_Bind : Runtime.Method_Cache;

   function Get_Palette_Colors (Self : Godot.Font.Font; Index : Long_Long_Integer) return Godot.PackedColorArray is
      Index_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Index);
      Result : aliased Godot.PackedColorArray;
   begin
      Runtime.Call (Get_Palette_Colors_Bind, "Font", "get_palette_colors", 2552048864,
         Runtime.Not_Null (Godot.Handle (Self)), [Index_Argument'Address], Result.Value.Native'Address);
      return Result;
   end Get_Palette_Colors;

   Get_Spacing_Bind : Runtime.Method_Cache;

   function Get_Spacing (Self : Godot.Font.Font; Spacing : Godot.TextServer.SpacingType) return Integer is
      Spacing_Argument : aliased constant Interfaces.Integer_64 := Godot.TextServer.SpacingType'Enum_Rep (Spacing);
      Result : aliased Interfaces.Integer_64 := 0;
   begin
      Runtime.Call (Get_Spacing_Bind, "Font", "get_spacing", 1310880908, Runtime.Not_Null (Godot.Handle (Self)),
         [Spacing_Argument'Address], Result'Address);
      return Integer (Result);
   end Get_Spacing;

   Get_Opentype_Features_Bind : Runtime.Method_Cache;

   function Get_Opentype_Features (Self : Godot.Font.Font) return Godot.Dictionary is
      Result : aliased Godot.Dictionary;
   begin
      Runtime.Call (Get_Opentype_Features_Bind, "Font", "get_opentype_features", 3102165223,
         Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, Result.Value.Native'Address);
      return Result;
   end Get_Opentype_Features;

   Set_Cache_Capacity_Bind : Runtime.Method_Cache;

   procedure Set_Cache_Capacity
     (Self        : Godot.Font.Font;
      Single_Line : Integer;
      Multi_Line  : Integer) is
      Single_Line_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Single_Line);
      Multi_Line_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Multi_Line);
   begin
      Runtime.Call (Set_Cache_Capacity_Bind, "Font", "set_cache_capacity", 3937882851,
         Runtime.Not_Null (Godot.Handle (Self)), [Single_Line_Argument'Address, Multi_Line_Argument'Address],
         System.Null_Address);
   end Set_Cache_Capacity;

   Get_String_Size_Bind : Runtime.Method_Cache;

   function Get_String_Size
     (Self                : Godot.Font.Font;
      Text                : Godot.GString;
      Alignment           : Godot.Global_Scope.HorizontalAlignment := Godot.Global_Scope.HORIZONTAL_ALIGNMENT_LEFT;
      Width               : Float := -1.0;
      Font_Size           : Integer := 16;
      Justification_Flags : Godot.TextServer.JustificationFlag;
      Direction_Value     : Godot.TextServer.Direction;
      Orientation_Value   : Godot.TextServer.Orientation) return Godot.Vector2 is
      Alignment_Argument : aliased constant Interfaces.Integer_64 :=
        Godot.Global_Scope.HorizontalAlignment'Enum_Rep (Alignment);
      Width_Argument : aliased constant Long_Float := Long_Float (Width);
      Font_Size_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Font_Size);
      Justification_Flags_Argument : aliased constant Interfaces.Integer_64 :=
        Runtime.To_Integer_64 (Interfaces.Unsigned_64 (Justification_Flags));
      Direction_Value_Argument : aliased constant Interfaces.Integer_64 :=
        Godot.TextServer.Direction'Enum_Rep (Direction_Value);
      Orientation_Value_Argument : aliased constant Interfaces.Integer_64 :=
        Godot.TextServer.Orientation'Enum_Rep (Orientation_Value);
      Result : aliased Godot.Vector2;
   begin
      Runtime.Call (Get_String_Size_Bind, "Font", "get_string_size", 1868866121,
         Runtime.Not_Null (Godot.Handle (Self)), [Text.Value.Native'Address, Alignment_Argument'Address,
         Width_Argument'Address, Font_Size_Argument'Address, Justification_Flags_Argument'Address,
         Direction_Value_Argument'Address, Orientation_Value_Argument'Address], Result'Address);
      return Result;
   end Get_String_Size;

   function Get_String_Size
     (Self      : Godot.Font.Font;
      Text      : Godot.GString;
      Alignment : Godot.Global_Scope.HorizontalAlignment := Godot.Global_Scope.HORIZONTAL_ALIGNMENT_LEFT;
      Width     : Float := -1.0;
      Font_Size : Integer := 16) return Godot.Vector2 is
      Alignment_Argument : aliased constant Interfaces.Integer_64 :=
        Godot.Global_Scope.HorizontalAlignment'Enum_Rep (Alignment);
      Width_Argument : aliased constant Long_Float := Long_Float (Width);
      Font_Size_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Font_Size);
      Justification_Flags_Argument : aliased constant Interfaces.Integer_64 := 3;
      Direction_Value_Argument : aliased constant Interfaces.Integer_64 := 0;
      Orientation_Value_Argument : aliased constant Interfaces.Integer_64 := 0;
      Result : aliased Godot.Vector2;
   begin
      Runtime.Call (Get_String_Size_Bind, "Font", "get_string_size", 1868866121,
         Runtime.Not_Null (Godot.Handle (Self)), [Text.Value.Native'Address, Alignment_Argument'Address,
         Width_Argument'Address, Font_Size_Argument'Address, Justification_Flags_Argument'Address,
         Direction_Value_Argument'Address, Orientation_Value_Argument'Address], Result'Address);
      return Result;
   end Get_String_Size;

   Get_Multiline_String_Size_Bind : Runtime.Method_Cache;

   function Get_Multiline_String_Size
     (Self                : Godot.Font.Font;
      Text                : Godot.GString;
      Alignment           : Godot.Global_Scope.HorizontalAlignment := Godot.Global_Scope.HORIZONTAL_ALIGNMENT_LEFT;
      Width               : Float := -1.0;
      Font_Size           : Integer := 16;
      Max_Lines           : Integer := -1;
      Brk_Flags           : Godot.TextServer.LineBreakFlag;
      Justification_Flags : Godot.TextServer.JustificationFlag;
      Direction_Value     : Godot.TextServer.Direction;
      Orientation_Value   : Godot.TextServer.Orientation) return Godot.Vector2 is
      Alignment_Argument : aliased constant Interfaces.Integer_64 :=
        Godot.Global_Scope.HorizontalAlignment'Enum_Rep (Alignment);
      Width_Argument : aliased constant Long_Float := Long_Float (Width);
      Font_Size_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Font_Size);
      Max_Lines_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Max_Lines);
      Brk_Flags_Argument : aliased constant Interfaces.Integer_64 :=
        Runtime.To_Integer_64 (Interfaces.Unsigned_64 (Brk_Flags));
      Justification_Flags_Argument : aliased constant Interfaces.Integer_64 :=
        Runtime.To_Integer_64 (Interfaces.Unsigned_64 (Justification_Flags));
      Direction_Value_Argument : aliased constant Interfaces.Integer_64 :=
        Godot.TextServer.Direction'Enum_Rep (Direction_Value);
      Orientation_Value_Argument : aliased constant Interfaces.Integer_64 :=
        Godot.TextServer.Orientation'Enum_Rep (Orientation_Value);
      Result : aliased Godot.Vector2;
   begin
      Runtime.Call (Get_Multiline_String_Size_Bind, "Font", "get_multiline_string_size", 519636710,
         Runtime.Not_Null (Godot.Handle (Self)), [Text.Value.Native'Address, Alignment_Argument'Address,
         Width_Argument'Address, Font_Size_Argument'Address, Max_Lines_Argument'Address, Brk_Flags_Argument'Address,
         Justification_Flags_Argument'Address, Direction_Value_Argument'Address, Orientation_Value_Argument'Address],
         Result'Address);
      return Result;
   end Get_Multiline_String_Size;

   function Get_Multiline_String_Size
     (Self      : Godot.Font.Font;
      Text      : Godot.GString;
      Alignment : Godot.Global_Scope.HorizontalAlignment := Godot.Global_Scope.HORIZONTAL_ALIGNMENT_LEFT;
      Width     : Float := -1.0;
      Font_Size : Integer := 16;
      Max_Lines : Integer := -1) return Godot.Vector2 is
      Alignment_Argument : aliased constant Interfaces.Integer_64 :=
        Godot.Global_Scope.HorizontalAlignment'Enum_Rep (Alignment);
      Width_Argument : aliased constant Long_Float := Long_Float (Width);
      Font_Size_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Font_Size);
      Max_Lines_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Max_Lines);
      Brk_Flags_Argument : aliased constant Interfaces.Integer_64 := 3;
      Justification_Flags_Argument : aliased constant Interfaces.Integer_64 := 3;
      Direction_Value_Argument : aliased constant Interfaces.Integer_64 := 0;
      Orientation_Value_Argument : aliased constant Interfaces.Integer_64 := 0;
      Result : aliased Godot.Vector2;
   begin
      Runtime.Call (Get_Multiline_String_Size_Bind, "Font", "get_multiline_string_size", 519636710,
         Runtime.Not_Null (Godot.Handle (Self)), [Text.Value.Native'Address, Alignment_Argument'Address,
         Width_Argument'Address, Font_Size_Argument'Address, Max_Lines_Argument'Address, Brk_Flags_Argument'Address,
         Justification_Flags_Argument'Address, Direction_Value_Argument'Address, Orientation_Value_Argument'Address],
         Result'Address);
      return Result;
   end Get_Multiline_String_Size;

   Draw_String_Bind : Runtime.Method_Cache;

   procedure Draw_String
     (Self                : Godot.Font.Font;
      Canvas_Item         : Godot.RID;
      Pos                 : Godot.Vector2;
      Text                : Godot.GString;
      Alignment           : Godot.Global_Scope.HorizontalAlignment := Godot.Global_Scope.HORIZONTAL_ALIGNMENT_LEFT;
      Width               : Float := -1.0;
      Font_Size           : Integer := 16;
      Modulate            : Godot.Color := Godot.Color'(1.0, 1.0, 1.0, 1.0);
      Justification_Flags : Godot.TextServer.JustificationFlag;
      Direction_Value     : Godot.TextServer.Direction;
      Orientation_Value   : Godot.TextServer.Orientation;
      Oversampling        : Float := 0.0) is
      Canvas_Item_Argument : aliased constant Godot.RID := Canvas_Item;
      Pos_Argument : aliased constant Godot.Vector2 := Pos;
      Alignment_Argument : aliased constant Interfaces.Integer_64 :=
        Godot.Global_Scope.HorizontalAlignment'Enum_Rep (Alignment);
      Width_Argument : aliased constant Long_Float := Long_Float (Width);
      Font_Size_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Font_Size);
      Modulate_Argument : aliased constant Godot.Color := Modulate;
      Justification_Flags_Argument : aliased constant Interfaces.Integer_64 :=
        Runtime.To_Integer_64 (Interfaces.Unsigned_64 (Justification_Flags));
      Direction_Value_Argument : aliased constant Interfaces.Integer_64 :=
        Godot.TextServer.Direction'Enum_Rep (Direction_Value);
      Orientation_Value_Argument : aliased constant Interfaces.Integer_64 :=
        Godot.TextServer.Orientation'Enum_Rep (Orientation_Value);
      Oversampling_Argument : aliased constant Long_Float := Long_Float (Oversampling);
   begin
      Runtime.Call (Draw_String_Bind, "Font", "draw_string", 1976686372, Runtime.Not_Null (Godot.Handle (Self)),
         [Canvas_Item_Argument'Address, Pos_Argument'Address, Text.Value.Native'Address, Alignment_Argument'Address,
         Width_Argument'Address, Font_Size_Argument'Address, Modulate_Argument'Address,
         Justification_Flags_Argument'Address, Direction_Value_Argument'Address, Orientation_Value_Argument'Address,
         Oversampling_Argument'Address], System.Null_Address);
   end Draw_String;

   procedure Draw_String
     (Self         : Godot.Font.Font;
      Canvas_Item  : Godot.RID;
      Pos          : Godot.Vector2;
      Text         : Godot.GString;
      Alignment    : Godot.Global_Scope.HorizontalAlignment := Godot.Global_Scope.HORIZONTAL_ALIGNMENT_LEFT;
      Width        : Float := -1.0;
      Font_Size    : Integer := 16;
      Modulate     : Godot.Color := Godot.Color'(1.0, 1.0, 1.0, 1.0);
      Oversampling : Float := 0.0) is
      Canvas_Item_Argument : aliased constant Godot.RID := Canvas_Item;
      Pos_Argument : aliased constant Godot.Vector2 := Pos;
      Alignment_Argument : aliased constant Interfaces.Integer_64 :=
        Godot.Global_Scope.HorizontalAlignment'Enum_Rep (Alignment);
      Width_Argument : aliased constant Long_Float := Long_Float (Width);
      Font_Size_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Font_Size);
      Modulate_Argument : aliased constant Godot.Color := Modulate;
      Justification_Flags_Argument : aliased constant Interfaces.Integer_64 := 3;
      Direction_Value_Argument : aliased constant Interfaces.Integer_64 := 0;
      Orientation_Value_Argument : aliased constant Interfaces.Integer_64 := 0;
      Oversampling_Argument : aliased constant Long_Float := Long_Float (Oversampling);
   begin
      Runtime.Call (Draw_String_Bind, "Font", "draw_string", 1976686372, Runtime.Not_Null (Godot.Handle (Self)),
         [Canvas_Item_Argument'Address, Pos_Argument'Address, Text.Value.Native'Address, Alignment_Argument'Address,
         Width_Argument'Address, Font_Size_Argument'Address, Modulate_Argument'Address,
         Justification_Flags_Argument'Address, Direction_Value_Argument'Address, Orientation_Value_Argument'Address,
         Oversampling_Argument'Address], System.Null_Address);
   end Draw_String;

   Draw_Multiline_String_Bind : Runtime.Method_Cache;

   procedure Draw_Multiline_String
     (Self                : Godot.Font.Font;
      Canvas_Item         : Godot.RID;
      Pos                 : Godot.Vector2;
      Text                : Godot.GString;
      Alignment           : Godot.Global_Scope.HorizontalAlignment := Godot.Global_Scope.HORIZONTAL_ALIGNMENT_LEFT;
      Width               : Float := -1.0;
      Font_Size           : Integer := 16;
      Max_Lines           : Integer := -1;
      Modulate            : Godot.Color := Godot.Color'(1.0, 1.0, 1.0, 1.0);
      Brk_Flags           : Godot.TextServer.LineBreakFlag;
      Justification_Flags : Godot.TextServer.JustificationFlag;
      Direction_Value     : Godot.TextServer.Direction;
      Orientation_Value   : Godot.TextServer.Orientation;
      Oversampling        : Float := 0.0) is
      Canvas_Item_Argument : aliased constant Godot.RID := Canvas_Item;
      Pos_Argument : aliased constant Godot.Vector2 := Pos;
      Alignment_Argument : aliased constant Interfaces.Integer_64 :=
        Godot.Global_Scope.HorizontalAlignment'Enum_Rep (Alignment);
      Width_Argument : aliased constant Long_Float := Long_Float (Width);
      Font_Size_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Font_Size);
      Max_Lines_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Max_Lines);
      Modulate_Argument : aliased constant Godot.Color := Modulate;
      Brk_Flags_Argument : aliased constant Interfaces.Integer_64 :=
        Runtime.To_Integer_64 (Interfaces.Unsigned_64 (Brk_Flags));
      Justification_Flags_Argument : aliased constant Interfaces.Integer_64 :=
        Runtime.To_Integer_64 (Interfaces.Unsigned_64 (Justification_Flags));
      Direction_Value_Argument : aliased constant Interfaces.Integer_64 :=
        Godot.TextServer.Direction'Enum_Rep (Direction_Value);
      Orientation_Value_Argument : aliased constant Interfaces.Integer_64 :=
        Godot.TextServer.Orientation'Enum_Rep (Orientation_Value);
      Oversampling_Argument : aliased constant Long_Float := Long_Float (Oversampling);
   begin
      Runtime.Call (Draw_Multiline_String_Bind, "Font", "draw_multiline_string", 2686601589,
         Runtime.Not_Null (Godot.Handle (Self)), [Canvas_Item_Argument'Address, Pos_Argument'Address,
         Text.Value.Native'Address, Alignment_Argument'Address, Width_Argument'Address, Font_Size_Argument'Address,
         Max_Lines_Argument'Address, Modulate_Argument'Address, Brk_Flags_Argument'Address,
         Justification_Flags_Argument'Address, Direction_Value_Argument'Address, Orientation_Value_Argument'Address,
         Oversampling_Argument'Address], System.Null_Address);
   end Draw_Multiline_String;

   procedure Draw_Multiline_String
     (Self         : Godot.Font.Font;
      Canvas_Item  : Godot.RID;
      Pos          : Godot.Vector2;
      Text         : Godot.GString;
      Alignment    : Godot.Global_Scope.HorizontalAlignment := Godot.Global_Scope.HORIZONTAL_ALIGNMENT_LEFT;
      Width        : Float := -1.0;
      Font_Size    : Integer := 16;
      Max_Lines    : Integer := -1;
      Modulate     : Godot.Color := Godot.Color'(1.0, 1.0, 1.0, 1.0);
      Oversampling : Float := 0.0) is
      Canvas_Item_Argument : aliased constant Godot.RID := Canvas_Item;
      Pos_Argument : aliased constant Godot.Vector2 := Pos;
      Alignment_Argument : aliased constant Interfaces.Integer_64 :=
        Godot.Global_Scope.HorizontalAlignment'Enum_Rep (Alignment);
      Width_Argument : aliased constant Long_Float := Long_Float (Width);
      Font_Size_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Font_Size);
      Max_Lines_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Max_Lines);
      Modulate_Argument : aliased constant Godot.Color := Modulate;
      Brk_Flags_Argument : aliased constant Interfaces.Integer_64 := 3;
      Justification_Flags_Argument : aliased constant Interfaces.Integer_64 := 3;
      Direction_Value_Argument : aliased constant Interfaces.Integer_64 := 0;
      Orientation_Value_Argument : aliased constant Interfaces.Integer_64 := 0;
      Oversampling_Argument : aliased constant Long_Float := Long_Float (Oversampling);
   begin
      Runtime.Call (Draw_Multiline_String_Bind, "Font", "draw_multiline_string", 2686601589,
         Runtime.Not_Null (Godot.Handle (Self)), [Canvas_Item_Argument'Address, Pos_Argument'Address,
         Text.Value.Native'Address, Alignment_Argument'Address, Width_Argument'Address, Font_Size_Argument'Address,
         Max_Lines_Argument'Address, Modulate_Argument'Address, Brk_Flags_Argument'Address,
         Justification_Flags_Argument'Address, Direction_Value_Argument'Address, Orientation_Value_Argument'Address,
         Oversampling_Argument'Address], System.Null_Address);
   end Draw_Multiline_String;

   Draw_String_Outline_Bind : Runtime.Method_Cache;

   procedure Draw_String_Outline
     (Self                : Godot.Font.Font;
      Canvas_Item         : Godot.RID;
      Pos                 : Godot.Vector2;
      Text                : Godot.GString;
      Alignment           : Godot.Global_Scope.HorizontalAlignment := Godot.Global_Scope.HORIZONTAL_ALIGNMENT_LEFT;
      Width               : Float := -1.0;
      Font_Size           : Integer := 16;
      Size                : Integer := 1;
      Modulate            : Godot.Color := Godot.Color'(1.0, 1.0, 1.0, 1.0);
      Justification_Flags : Godot.TextServer.JustificationFlag;
      Direction_Value     : Godot.TextServer.Direction;
      Orientation_Value   : Godot.TextServer.Orientation;
      Oversampling        : Float := 0.0) is
      Canvas_Item_Argument : aliased constant Godot.RID := Canvas_Item;
      Pos_Argument : aliased constant Godot.Vector2 := Pos;
      Alignment_Argument : aliased constant Interfaces.Integer_64 :=
        Godot.Global_Scope.HorizontalAlignment'Enum_Rep (Alignment);
      Width_Argument : aliased constant Long_Float := Long_Float (Width);
      Font_Size_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Font_Size);
      Size_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Size);
      Modulate_Argument : aliased constant Godot.Color := Modulate;
      Justification_Flags_Argument : aliased constant Interfaces.Integer_64 :=
        Runtime.To_Integer_64 (Interfaces.Unsigned_64 (Justification_Flags));
      Direction_Value_Argument : aliased constant Interfaces.Integer_64 :=
        Godot.TextServer.Direction'Enum_Rep (Direction_Value);
      Orientation_Value_Argument : aliased constant Interfaces.Integer_64 :=
        Godot.TextServer.Orientation'Enum_Rep (Orientation_Value);
      Oversampling_Argument : aliased constant Long_Float := Long_Float (Oversampling);
   begin
      Runtime.Call (Draw_String_Outline_Bind, "Font", "draw_string_outline", 701417663,
         Runtime.Not_Null (Godot.Handle (Self)), [Canvas_Item_Argument'Address, Pos_Argument'Address,
         Text.Value.Native'Address, Alignment_Argument'Address, Width_Argument'Address, Font_Size_Argument'Address,
         Size_Argument'Address, Modulate_Argument'Address, Justification_Flags_Argument'Address,
         Direction_Value_Argument'Address, Orientation_Value_Argument'Address, Oversampling_Argument'Address],
         System.Null_Address);
   end Draw_String_Outline;

   procedure Draw_String_Outline
     (Self         : Godot.Font.Font;
      Canvas_Item  : Godot.RID;
      Pos          : Godot.Vector2;
      Text         : Godot.GString;
      Alignment    : Godot.Global_Scope.HorizontalAlignment := Godot.Global_Scope.HORIZONTAL_ALIGNMENT_LEFT;
      Width        : Float := -1.0;
      Font_Size    : Integer := 16;
      Size         : Integer := 1;
      Modulate     : Godot.Color := Godot.Color'(1.0, 1.0, 1.0, 1.0);
      Oversampling : Float := 0.0) is
      Canvas_Item_Argument : aliased constant Godot.RID := Canvas_Item;
      Pos_Argument : aliased constant Godot.Vector2 := Pos;
      Alignment_Argument : aliased constant Interfaces.Integer_64 :=
        Godot.Global_Scope.HorizontalAlignment'Enum_Rep (Alignment);
      Width_Argument : aliased constant Long_Float := Long_Float (Width);
      Font_Size_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Font_Size);
      Size_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Size);
      Modulate_Argument : aliased constant Godot.Color := Modulate;
      Justification_Flags_Argument : aliased constant Interfaces.Integer_64 := 3;
      Direction_Value_Argument : aliased constant Interfaces.Integer_64 := 0;
      Orientation_Value_Argument : aliased constant Interfaces.Integer_64 := 0;
      Oversampling_Argument : aliased constant Long_Float := Long_Float (Oversampling);
   begin
      Runtime.Call (Draw_String_Outline_Bind, "Font", "draw_string_outline", 701417663,
         Runtime.Not_Null (Godot.Handle (Self)), [Canvas_Item_Argument'Address, Pos_Argument'Address,
         Text.Value.Native'Address, Alignment_Argument'Address, Width_Argument'Address, Font_Size_Argument'Address,
         Size_Argument'Address, Modulate_Argument'Address, Justification_Flags_Argument'Address,
         Direction_Value_Argument'Address, Orientation_Value_Argument'Address, Oversampling_Argument'Address],
         System.Null_Address);
   end Draw_String_Outline;

   Draw_Multiline_String_Outline_Bind : Runtime.Method_Cache;

   procedure Draw_Multiline_String_Outline
     (Self                : Godot.Font.Font;
      Canvas_Item         : Godot.RID;
      Pos                 : Godot.Vector2;
      Text                : Godot.GString;
      Alignment           : Godot.Global_Scope.HorizontalAlignment := Godot.Global_Scope.HORIZONTAL_ALIGNMENT_LEFT;
      Width               : Float := -1.0;
      Font_Size           : Integer := 16;
      Max_Lines           : Integer := -1;
      Size                : Integer := 1;
      Modulate            : Godot.Color := Godot.Color'(1.0, 1.0, 1.0, 1.0);
      Brk_Flags           : Godot.TextServer.LineBreakFlag;
      Justification_Flags : Godot.TextServer.JustificationFlag;
      Direction_Value     : Godot.TextServer.Direction;
      Orientation_Value   : Godot.TextServer.Orientation;
      Oversampling        : Float := 0.0) is
      Canvas_Item_Argument : aliased constant Godot.RID := Canvas_Item;
      Pos_Argument : aliased constant Godot.Vector2 := Pos;
      Alignment_Argument : aliased constant Interfaces.Integer_64 :=
        Godot.Global_Scope.HorizontalAlignment'Enum_Rep (Alignment);
      Width_Argument : aliased constant Long_Float := Long_Float (Width);
      Font_Size_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Font_Size);
      Max_Lines_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Max_Lines);
      Size_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Size);
      Modulate_Argument : aliased constant Godot.Color := Modulate;
      Brk_Flags_Argument : aliased constant Interfaces.Integer_64 :=
        Runtime.To_Integer_64 (Interfaces.Unsigned_64 (Brk_Flags));
      Justification_Flags_Argument : aliased constant Interfaces.Integer_64 :=
        Runtime.To_Integer_64 (Interfaces.Unsigned_64 (Justification_Flags));
      Direction_Value_Argument : aliased constant Interfaces.Integer_64 :=
        Godot.TextServer.Direction'Enum_Rep (Direction_Value);
      Orientation_Value_Argument : aliased constant Interfaces.Integer_64 :=
        Godot.TextServer.Orientation'Enum_Rep (Orientation_Value);
      Oversampling_Argument : aliased constant Long_Float := Long_Float (Oversampling);
   begin
      Runtime.Call (Draw_Multiline_String_Outline_Bind, "Font", "draw_multiline_string_outline", 4147839237,
         Runtime.Not_Null (Godot.Handle (Self)), [Canvas_Item_Argument'Address, Pos_Argument'Address,
         Text.Value.Native'Address, Alignment_Argument'Address, Width_Argument'Address, Font_Size_Argument'Address,
         Max_Lines_Argument'Address, Size_Argument'Address, Modulate_Argument'Address, Brk_Flags_Argument'Address,
         Justification_Flags_Argument'Address, Direction_Value_Argument'Address, Orientation_Value_Argument'Address,
         Oversampling_Argument'Address], System.Null_Address);
   end Draw_Multiline_String_Outline;

   procedure Draw_Multiline_String_Outline
     (Self         : Godot.Font.Font;
      Canvas_Item  : Godot.RID;
      Pos          : Godot.Vector2;
      Text         : Godot.GString;
      Alignment    : Godot.Global_Scope.HorizontalAlignment := Godot.Global_Scope.HORIZONTAL_ALIGNMENT_LEFT;
      Width        : Float := -1.0;
      Font_Size    : Integer := 16;
      Max_Lines    : Integer := -1;
      Size         : Integer := 1;
      Modulate     : Godot.Color := Godot.Color'(1.0, 1.0, 1.0, 1.0);
      Oversampling : Float := 0.0) is
      Canvas_Item_Argument : aliased constant Godot.RID := Canvas_Item;
      Pos_Argument : aliased constant Godot.Vector2 := Pos;
      Alignment_Argument : aliased constant Interfaces.Integer_64 :=
        Godot.Global_Scope.HorizontalAlignment'Enum_Rep (Alignment);
      Width_Argument : aliased constant Long_Float := Long_Float (Width);
      Font_Size_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Font_Size);
      Max_Lines_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Max_Lines);
      Size_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Size);
      Modulate_Argument : aliased constant Godot.Color := Modulate;
      Brk_Flags_Argument : aliased constant Interfaces.Integer_64 := 3;
      Justification_Flags_Argument : aliased constant Interfaces.Integer_64 := 3;
      Direction_Value_Argument : aliased constant Interfaces.Integer_64 := 0;
      Orientation_Value_Argument : aliased constant Interfaces.Integer_64 := 0;
      Oversampling_Argument : aliased constant Long_Float := Long_Float (Oversampling);
   begin
      Runtime.Call (Draw_Multiline_String_Outline_Bind, "Font", "draw_multiline_string_outline", 4147839237,
         Runtime.Not_Null (Godot.Handle (Self)), [Canvas_Item_Argument'Address, Pos_Argument'Address,
         Text.Value.Native'Address, Alignment_Argument'Address, Width_Argument'Address, Font_Size_Argument'Address,
         Max_Lines_Argument'Address, Size_Argument'Address, Modulate_Argument'Address, Brk_Flags_Argument'Address,
         Justification_Flags_Argument'Address, Direction_Value_Argument'Address, Orientation_Value_Argument'Address,
         Oversampling_Argument'Address], System.Null_Address);
   end Draw_Multiline_String_Outline;

   Get_Char_Size_Bind : Runtime.Method_Cache;

   function Get_Char_Size
     (Self      : Godot.Font.Font;
      Char      : Wide_Wide_Character;
      Font_Size : Integer) return Godot.Vector2 is
      Char_Argument : aliased constant Interfaces.Integer_64 := Wide_Wide_Character'Pos (Char);
      Font_Size_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Font_Size);
      Result : aliased Godot.Vector2;
   begin
      Runtime.Call (Get_Char_Size_Bind, "Font", "get_char_size", 3016396712, Runtime.Not_Null (Godot.Handle (Self)),
         [Char_Argument'Address, Font_Size_Argument'Address], Result'Address);
      return Result;
   end Get_Char_Size;

   Draw_Char_Bind : Runtime.Method_Cache;

   function Draw_Char
     (Self         : Godot.Font.Font;
      Canvas_Item  : Godot.RID;
      Pos          : Godot.Vector2;
      Char         : Wide_Wide_Character;
      Font_Size    : Integer;
      Modulate     : Godot.Color := Godot.Color'(1.0, 1.0, 1.0, 1.0);
      Oversampling : Float := 0.0) return Float is
      Canvas_Item_Argument : aliased constant Godot.RID := Canvas_Item;
      Pos_Argument : aliased constant Godot.Vector2 := Pos;
      Char_Argument : aliased constant Interfaces.Integer_64 := Wide_Wide_Character'Pos (Char);
      Font_Size_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Font_Size);
      Modulate_Argument : aliased constant Godot.Color := Modulate;
      Oversampling_Argument : aliased constant Long_Float := Long_Float (Oversampling);
      Result : aliased Long_Float := 0.0;
   begin
      Runtime.Call (Draw_Char_Bind, "Font", "draw_char", 3500170256, Runtime.Not_Null (Godot.Handle (Self)),
         [Canvas_Item_Argument'Address, Pos_Argument'Address, Char_Argument'Address, Font_Size_Argument'Address,
         Modulate_Argument'Address, Oversampling_Argument'Address], Result'Address);
      return Float (Result);
   end Draw_Char;

   Draw_Char_Outline_Bind : Runtime.Method_Cache;

   function Draw_Char_Outline
     (Self         : Godot.Font.Font;
      Canvas_Item  : Godot.RID;
      Pos          : Godot.Vector2;
      Char         : Wide_Wide_Character;
      Font_Size    : Integer;
      Size         : Integer := -1;
      Modulate     : Godot.Color := Godot.Color'(1.0, 1.0, 1.0, 1.0);
      Oversampling : Float := 0.0) return Float is
      Canvas_Item_Argument : aliased constant Godot.RID := Canvas_Item;
      Pos_Argument : aliased constant Godot.Vector2 := Pos;
      Char_Argument : aliased constant Interfaces.Integer_64 := Wide_Wide_Character'Pos (Char);
      Font_Size_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Font_Size);
      Size_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Size);
      Modulate_Argument : aliased constant Godot.Color := Modulate;
      Oversampling_Argument : aliased constant Long_Float := Long_Float (Oversampling);
      Result : aliased Long_Float := 0.0;
   begin
      Runtime.Call (Draw_Char_Outline_Bind, "Font", "draw_char_outline", 1684114874,
         Runtime.Not_Null (Godot.Handle (Self)), [Canvas_Item_Argument'Address, Pos_Argument'Address,
         Char_Argument'Address, Font_Size_Argument'Address, Size_Argument'Address, Modulate_Argument'Address,
         Oversampling_Argument'Address], Result'Address);
      return Float (Result);
   end Draw_Char_Outline;

   Has_Char_Bind : Runtime.Method_Cache;

   function Has_Char (Self : Godot.Font.Font; Char : Wide_Wide_Character) return Boolean is
      Char_Argument : aliased constant Interfaces.Integer_64 := Wide_Wide_Character'Pos (Char);
      Result : aliased Interfaces.Unsigned_8 := 0;
   begin
      Runtime.Call (Has_Char_Bind, "Font", "has_char", 1116898809, Runtime.Not_Null (Godot.Handle (Self)),
         [Char_Argument'Address], Result'Address);
      return Result /= 0;
   end Has_Char;

   Get_Supported_Chars_Bind : Runtime.Method_Cache;

   function Get_Supported_Chars (Self : Godot.Font.Font) return Godot.GString is
      Result : aliased Godot.GString;
   begin
      Runtime.Call (Get_Supported_Chars_Bind, "Font", "get_supported_chars", 201670096,
         Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, Result.Value.Native'Address);
      return Result;
   end Get_Supported_Chars;

   Is_Language_Supported_Bind : Runtime.Method_Cache;

   function Is_Language_Supported (Self : Godot.Font.Font; Language : Godot.GString) return Boolean is
      Result : aliased Interfaces.Unsigned_8 := 0;
   begin
      Runtime.Call (Is_Language_Supported_Bind, "Font", "is_language_supported", 3927539163,
         Runtime.Not_Null (Godot.Handle (Self)), [Language.Value.Native'Address], Result'Address);
      return Result /= 0;
   end Is_Language_Supported;

   Is_Script_Supported_Bind : Runtime.Method_Cache;

   function Is_Script_Supported (Self : Godot.Font.Font; Script : Godot.GString) return Boolean is
      Result : aliased Interfaces.Unsigned_8 := 0;
   begin
      Runtime.Call (Is_Script_Supported_Bind, "Font", "is_script_supported", 3927539163,
         Runtime.Not_Null (Godot.Handle (Self)), [Script.Value.Native'Address], Result'Address);
      return Result /= 0;
   end Is_Script_Supported;

   Get_Supported_Feature_List_Bind : Runtime.Method_Cache;

   function Get_Supported_Feature_List (Self : Godot.Font.Font) return Godot.Dictionary is
      Result : aliased Godot.Dictionary;
   begin
      Runtime.Call (Get_Supported_Feature_List_Bind, "Font", "get_supported_feature_list", 3102165223,
         Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, Result.Value.Native'Address);
      return Result;
   end Get_Supported_Feature_List;

   Get_Supported_Variation_List_Bind : Runtime.Method_Cache;

   function Get_Supported_Variation_List (Self : Godot.Font.Font) return Godot.Dictionary is
      Result : aliased Godot.Dictionary;
   begin
      Runtime.Call (Get_Supported_Variation_List_Bind, "Font", "get_supported_variation_list", 3102165223,
         Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, Result.Value.Native'Address);
      return Result;
   end Get_Supported_Variation_List;

   Get_Face_Count_Bind : Runtime.Method_Cache;

   function Get_Face_Count (Self : Godot.Font.Font) return Long_Long_Integer is
      Result : aliased Interfaces.Integer_64 := 0;
   begin
      Runtime.Call (Get_Face_Count_Bind, "Font", "get_face_count", 3905245786, Runtime.Not_Null (Godot.Handle (Self)),
         Runtime.NO_ARGUMENTS, Result'Address);
      return Long_Long_Integer (Result);
   end Get_Face_Count;

   package body Extension is

      package Conversions is new System.Address_To_Access_Conversions (Extended);
      procedure Deallocate is new Ada.Unchecked_Deallocation (Extended, Conversions.Object_Pointer);

      Class : Registry.Class_Access;

      --  The typed generics' registrations, run by Register; or at once, for one instantiated after it.
      type Registration is access procedure;
      type Queued;
      type Queued_Access is access Queued;
      type Queued is record
         Run  : Registration;
         Next : Queued_Access;
      end record;
      First_Queued, Last_Queued : Queued_Access;

      procedure Enqueue (Run : Registration) is
         Item : constant Queued_Access := new Queued'(Run => Run, Next => null);
      begin
         if Last_Queued = null then
            First_Queued := Item;
         else
            Last_Queued.Next := Item;
         end if;
         Last_Queued := Item;
         if Registry."/=" (Class, null) then
            Run.all;
         end if;
      end Enqueue;

      procedure Run_Queued is
         Item : Queued_Access := First_Queued;
      begin
         while Item /= null loop
            Item.Run.all;
            Item := Item.Next;
         end loop;
      end Run_Queued;

      function New_Instance (Object : System.Address) return System.Address is
         Instance : constant Conversions.Object_Pointer := new Extended;
      begin
         Godot.Wrapper (Instance.all).Handle := Object;
         return Conversions.To_Address (Instance);
      end New_Instance;

      pragma Warnings (Off, "*is not modified, could be declared constant");
      Notification_Callback : access procedure (Self : in out Extended; What : Integer) := Notification;
      pragma Warnings (On, "*is not modified, could be declared constant");

      procedure Notify (Instance : System.Address; What : Integer) is
      begin
         Notification_Callback (Conversions.To_Pointer (Instance).all, What);
      end Notify;

      procedure Free_Instance (Instance : System.Address) is
         Pointer : Conversions.Object_Pointer := Conversions.To_Pointer (Instance);
      begin
         Godot.Wrapper (Pointer.all).Handle := System.Null_Address;
         Deallocate (Pointer);
      end Free_Instance;

      pragma Warnings (Off, "*is not modified, could be declared constant");
      Setup_Local_To_Scene_Callback :
        access procedure
          (Self : in out Extended) := Setup_Local_To_Scene;
      procedure Setup_Local_To_Scene_Thunk
        is new Godot.Virtuals.Resource.Setup_Local_To_Scene
          (Extended, Setup_Local_To_Scene_Callback);
      Get_Rid_Callback :
        access function
          (Self : in out Extended)
          return Godot.RID := Get_Rid;
      procedure Get_Rid_Thunk
        is new Godot.Virtuals.Resource.Get_Rid
          (Extended, Get_Rid_Callback);
      Reset_State_Callback :
        access procedure
          (Self : in out Extended) := Reset_State;
      procedure Reset_State_Thunk
        is new Godot.Virtuals.Resource.Reset_State
          (Extended, Reset_State_Callback);
      Set_Path_Cache_Callback :
        access procedure
          (Self : in out Extended;
           Path : Godot.GString) := Set_Path_Cache;
      procedure Set_Path_Cache_Thunk
        is new Godot.Virtuals.Resource.Set_Path_Cache
          (Extended, Set_Path_Cache_Callback);
      pragma Warnings (On, "*is not modified, could be declared constant");

      procedure Register is
      begin
         Class := Registry.New_Class (Name, "Font", New_Instance'Unrestricted_Access,
           Free_Instance'Unrestricted_Access, Runs_In_Editor);
         if Setup_Local_To_Scene /= null then
            Registry.Add_Virtual (Class, "_setup_local_to_scene", Setup_Local_To_Scene_Thunk'Unrestricted_Access);
         end if;
         if Get_Rid /= null then
            Registry.Add_Virtual (Class, "_get_rid", Get_Rid_Thunk'Unrestricted_Access);
         end if;
         if Reset_State /= null then
            Registry.Add_Virtual (Class, "_reset_state", Reset_State_Thunk'Unrestricted_Access);
         end if;
         if Set_Path_Cache /= null then
            Registry.Add_Virtual (Class, "_set_path_cache", Set_Path_Cache_Thunk'Unrestricted_Access);
         end if;
         if Notification /= null then
            Registry.Set_Notification (Class, Notify'Unrestricted_Access);
         end if;
         Registry.Register (Class);
         Run_Queued;
      end Register;

      procedure Add_Signal
        (Signal    : Standard.String;
         Arguments : Godot.Signals.Argument_List := Godot.Signals.NO_ARGUMENTS) is
      begin
         Registry.Add_Signal (Class, Signal, Arguments);
      end Add_Signal;

      type Method_Handler is new Godot.Callables.Handler with record
         Object : System.Address;
         Run    : Method;
      end record;

      overriding procedure Call
        (Self : in out Method_Handler; Arguments : Godot.Variant_Array; Result : in out Godot.Variant);

      overriding procedure Call
        (Self : in out Method_Handler; Arguments : Godot.Variant_Array; Result : in out Godot.Variant)
      is
         pragma Unreferenced (Result);
         Instance : constant System.Address := Registry.Instance_Of (Self.Object, Class);
      begin
         if System."=" (Instance, System.Null_Address) then
            raise Godot.Godot_Error with Name & ": the object of this Callable is gone";
         end if;
         Self.Run (Conversions.To_Pointer (Instance).all, Arguments);
      end Call;

      type Procedure_Binding is new Registry.Method_Binding with record
         Call : Method;
      end record;

      overriding procedure Invoke
        (Self      : Procedure_Binding;
         Instance  : System.Address;
         Arguments : Godot.Variant_Array;
         Result    : in out Godot.Variant);

      overriding procedure Invoke
        (Self      : Procedure_Binding;
         Instance  : System.Address;
         Arguments : Godot.Variant_Array;
         Result    : in out Godot.Variant)
      is
         pragma Unreferenced (Result);
      begin
         Self.Call (Conversions.To_Pointer (Instance).all, Arguments);
      end Invoke;

      type Function_Binding is new Registry.Method_Binding with record
         Call : Function_Method;
      end record;

      overriding procedure Invoke
        (Self      : Function_Binding;
         Instance  : System.Address;
         Arguments : Godot.Variant_Array;
         Result    : in out Godot.Variant);

      overriding procedure Invoke
        (Self      : Function_Binding;
         Instance  : System.Address;
         Arguments : Godot.Variant_Array;
         Result    : in out Godot.Variant) is
      begin
         Self.Call (Conversions.To_Pointer (Instance).all, Arguments, Result);
      end Invoke;

      type Getter_Binding is new Registry.Method_Binding with record
         Get : Getter;
      end record;

      overriding procedure Invoke
        (Self      : Getter_Binding;
         Instance  : System.Address;
         Arguments : Godot.Variant_Array;
         Result    : in out Godot.Variant);

      overriding procedure Invoke
        (Self      : Getter_Binding;
         Instance  : System.Address;
         Arguments : Godot.Variant_Array;
         Result    : in out Godot.Variant)
      is
         pragma Unreferenced (Arguments);
      begin
         Result := Self.Get (Conversions.To_Pointer (Instance).all);
      end Invoke;

      type Setter_Binding is new Registry.Method_Binding with record
         Set : Setter;
      end record;

      overriding procedure Invoke
        (Self      : Setter_Binding;
         Instance  : System.Address;
         Arguments : Godot.Variant_Array;
         Result    : in out Godot.Variant);

      overriding procedure Invoke
        (Self      : Setter_Binding;
         Instance  : System.Address;
         Arguments : Godot.Variant_Array;
         Result    : in out Godot.Variant)
      is
         pragma Unreferenced (Result);
      begin
         Self.Set (Conversions.To_Pointer (Instance).all, Arguments (Arguments'First));
      end Invoke;

      procedure Add_Method
        (Method_Name : Standard.String;
         Call        : not null Method;
         Arguments   : Godot.Signals.Argument_List := Godot.Signals.NO_ARGUMENTS;
         Defaults    : Godot.Variant_Array := Godot.NO_VARIANTS) is
      begin
         Registry.Add_Method
           (Class, Method_Name, new Procedure_Binding'(Call => Call), Arguments, Returns => False,
            Result => Godot.TYPE_NIL, Defaults => Defaults);
      end Add_Method;

      procedure Add_Method
        (Method_Name : Standard.String;
         Call        : not null Function_Method;
         Arguments   : Godot.Signals.Argument_List := Godot.Signals.NO_ARGUMENTS;
         Result      : Godot.Variant_Type := Godot.TYPE_NIL;
         Defaults    : Godot.Variant_Array := Godot.NO_VARIANTS) is
      begin
         Registry.Add_Method
           (Class, Method_Name, new Function_Binding'(Call => Call), Arguments, Returns => True,
            Result => Result, Defaults => Defaults);
      end Add_Method;

      procedure Add_Static_Method
        (Method_Name : Standard.String;
         Call        : not null Godot.Callables.Procedure_Access;
         Arguments   : Godot.Signals.Argument_List := Godot.Signals.NO_ARGUMENTS;
         Defaults    : Godot.Variant_Array := Godot.NO_VARIANTS) is
      begin
         Registry.Add_Static_Method (Class, Method_Name, Call, Arguments, Defaults);
      end Add_Static_Method;

      procedure Add_Static_Method
        (Method_Name : Standard.String;
         Call        : not null Godot.Callables.Function_Access;
         Arguments   : Godot.Signals.Argument_List := Godot.Signals.NO_ARGUMENTS;
         Result      : Godot.Variant_Type := Godot.TYPE_NIL;
         Defaults    : Godot.Variant_Array := Godot.NO_VARIANTS) is
      begin
         Registry.Add_Static_Method (Class, Method_Name, Call, Arguments, Result, Defaults);
      end Add_Static_Method;

      procedure Add_Property
        (Property    : Standard.String;
         Kind        : Godot.Variant_Type;
         Get         : not null Getter;
         Set         : Setter := null;
         Hint        : Godot.Global_Scope.PropertyHint := Godot.Global_Scope.PROPERTY_HINT_NONE;
         Hint_String : Standard.String := "";
         Usage       : Godot.Global_Scope.PropertyUsageFlags := Godot.Global_Scope.PROPERTY_USAGE_DEFAULT) is
      begin
         Registry.Add_Method
           (Class, "get_" & Property, new Getter_Binding'(Get => Get), Godot.Signals.NO_ARGUMENTS,
            Returns => True, Result => Kind);
         if Set /= null then
            Registry.Add_Method
              (Class, "set_" & Property, new Setter_Binding'(Set => Set), [("value", Kind)],
               Returns => False, Result => Godot.TYPE_NIL);
         end if;
         Registry.Add_Property
           (Class, Property, Kind, Interfaces.Unsigned_32 (Godot.Global_Scope.PropertyHint'Enum_Rep (Hint)),
            Hint_String, Interfaces.Unsigned_32 (Usage), (if Set = null then "" else "set_" & Property),
            "get_" & Property);
      end Add_Property;

      function To_Callable (Self : Extended; Call : not null Method) return Godot.Callable is
        (Godot.Callables.To_Callable
           (Method_Handler'(Object => Godot.Handle (Self), Run => Call), Target => Self));

      function Get (Item : Godot.Wrapper'Class) return access Extended is
        (Conversions.To_Pointer (Registry.Instance_Of (Godot.Handle (Item), Class)));

      package body Property is

         type Pointer_1 is access all Value;

         function Get_Thunk (Self : Extended) return Godot.Variant is (To_Variant (Get (Self)));

         procedure Set_Thunk (Self : in out Extended; Item : Godot.Variant) is
         begin
            Set (Self, From_Variant (Item));
         end Set_Thunk;

         procedure Add_To_Class is
         begin
            Add_Property
              (Property_Name, Kind_Of (Pointer_1'(null)), Get_Thunk'Unrestricted_Access,
               Set_Thunk'Unrestricted_Access, Hint, Hint_String, Usage);
         end Add_To_Class;

      begin
         Enqueue (Add_To_Class'Unrestricted_Access);
      end Property;

      package body Read_Only_Property is

         type Pointer_1 is access all Value;

         function Get_Thunk (Self : Extended) return Godot.Variant is (To_Variant (Get (Self)));

         procedure Add_To_Class is
         begin
            Add_Property
              (Property_Name, Kind_Of (Pointer_1'(null)), Get_Thunk'Unrestricted_Access,
               null, Hint, Hint_String, Usage);
         end Add_To_Class;

      begin
         Enqueue (Add_To_Class'Unrestricted_Access);
      end Read_Only_Property;

      package body Function_0 is

         type Pointer_0 is access all Result_Type;

         procedure Thunk
           (Self : in out Extended; Arguments : Godot.Variant_Array; Value : in out Godot.Variant) is
            pragma Unreferenced (Arguments);
         begin
            Value := To_Variant (Result_Type'(Call (Self)));
         end Thunk;

         procedure Add_To_Class is
         begin
            Add_Method (Method_Name, Thunk'Unrestricted_Access, Godot.Signals.NO_ARGUMENTS,
              Result => Kind_Of (Pointer_0'(null)));
         end Add_To_Class;

      begin
         Enqueue (Add_To_Class'Unrestricted_Access);
      end Function_0;

      package body Function_1 is

         type Pointer_1 is access all Argument_1;
         type Pointer_0 is access all Result_Type;

         procedure Thunk
           (Self : in out Extended; Arguments : Godot.Variant_Array; Value : in out Godot.Variant) is
         begin
            Value := To_Variant (Result_Type'(Call (Self, From_Variant (Arguments (Arguments'First + 0)))));
         end Thunk;

         procedure Add_To_Class is
         begin
            Add_Method (Method_Name, Thunk'Unrestricted_Access, [(+Name_1, Kind_Of (Pointer_1'(null)))],
              Result => Kind_Of (Pointer_0'(null)));
         end Add_To_Class;

      begin
         Enqueue (Add_To_Class'Unrestricted_Access);
      end Function_1;

      package body Function_2 is

         type Pointer_1 is access all Argument_1;
         type Pointer_2 is access all Argument_2;
         type Pointer_0 is access all Result_Type;

         procedure Thunk
           (Self : in out Extended; Arguments : Godot.Variant_Array; Value : in out Godot.Variant) is
         begin
            Value := To_Variant (Result_Type'(Call (Self, From_Variant (Arguments (Arguments'First + 0)),
              From_Variant (Arguments (Arguments'First + 1)))));
         end Thunk;

         procedure Add_To_Class is
         begin
            Add_Method (Method_Name, Thunk'Unrestricted_Access, [(+Name_1, Kind_Of (Pointer_1'(null))), (+Name_2,
              Kind_Of (Pointer_2'(null)))], Result => Kind_Of (Pointer_0'(null)));
         end Add_To_Class;

      begin
         Enqueue (Add_To_Class'Unrestricted_Access);
      end Function_2;

      package body Function_3 is

         type Pointer_1 is access all Argument_1;
         type Pointer_2 is access all Argument_2;
         type Pointer_3 is access all Argument_3;
         type Pointer_0 is access all Result_Type;

         procedure Thunk
           (Self : in out Extended; Arguments : Godot.Variant_Array; Value : in out Godot.Variant) is
         begin
            Value := To_Variant (Result_Type'(Call (Self, From_Variant (Arguments (Arguments'First + 0)),
              From_Variant (Arguments (Arguments'First + 1)), From_Variant (Arguments (Arguments'First + 2)))));
         end Thunk;

         procedure Add_To_Class is
         begin
            Add_Method (Method_Name, Thunk'Unrestricted_Access, [(+Name_1, Kind_Of (Pointer_1'(null))), (+Name_2,
              Kind_Of (Pointer_2'(null))), (+Name_3, Kind_Of (Pointer_3'(null)))],
              Result => Kind_Of (Pointer_0'(null)));
         end Add_To_Class;

      begin
         Enqueue (Add_To_Class'Unrestricted_Access);
      end Function_3;

      package body Function_4 is

         type Pointer_1 is access all Argument_1;
         type Pointer_2 is access all Argument_2;
         type Pointer_3 is access all Argument_3;
         type Pointer_4 is access all Argument_4;
         type Pointer_0 is access all Result_Type;

         procedure Thunk
           (Self : in out Extended; Arguments : Godot.Variant_Array; Value : in out Godot.Variant) is
         begin
            Value := To_Variant (Result_Type'(Call (Self, From_Variant (Arguments (Arguments'First + 0)),
              From_Variant (Arguments (Arguments'First + 1)), From_Variant (Arguments (Arguments'First + 2)),
              From_Variant (Arguments (Arguments'First + 3)))));
         end Thunk;

         procedure Add_To_Class is
         begin
            Add_Method (Method_Name, Thunk'Unrestricted_Access, [(+Name_1, Kind_Of (Pointer_1'(null))), (+Name_2,
              Kind_Of (Pointer_2'(null))), (+Name_3, Kind_Of (Pointer_3'(null))), (+Name_4,
              Kind_Of (Pointer_4'(null)))], Result => Kind_Of (Pointer_0'(null)));
         end Add_To_Class;

      begin
         Enqueue (Add_To_Class'Unrestricted_Access);
      end Function_4;

      package body Procedure_0 is

         procedure Thunk (Self : in out Extended; Arguments : Godot.Variant_Array) is
            pragma Unreferenced (Arguments);
         begin
            Call (Self);
         end Thunk;

         procedure Add_To_Class is
         begin
            Add_Method (Method_Name, Thunk'Unrestricted_Access, Godot.Signals.NO_ARGUMENTS);
         end Add_To_Class;

      begin
         Enqueue (Add_To_Class'Unrestricted_Access);
      end Procedure_0;

      package body Procedure_1 is

         type Pointer_1 is access all Argument_1;

         procedure Thunk (Self : in out Extended; Arguments : Godot.Variant_Array) is
         begin
            Call (Self, From_Variant (Arguments (Arguments'First + 0)));
         end Thunk;

         procedure Add_To_Class is
         begin
            Add_Method (Method_Name, Thunk'Unrestricted_Access, [(+Name_1, Kind_Of (Pointer_1'(null)))]);
         end Add_To_Class;

      begin
         Enqueue (Add_To_Class'Unrestricted_Access);
      end Procedure_1;

      package body Procedure_2 is

         type Pointer_1 is access all Argument_1;
         type Pointer_2 is access all Argument_2;

         procedure Thunk (Self : in out Extended; Arguments : Godot.Variant_Array) is
         begin
            Call (Self, From_Variant (Arguments (Arguments'First + 0)), From_Variant (Arguments (Arguments'First + 1)));
         end Thunk;

         procedure Add_To_Class is
         begin
            Add_Method (Method_Name, Thunk'Unrestricted_Access, [(+Name_1, Kind_Of (Pointer_1'(null))), (+Name_2,
              Kind_Of (Pointer_2'(null)))]);
         end Add_To_Class;

      begin
         Enqueue (Add_To_Class'Unrestricted_Access);
      end Procedure_2;

      package body Procedure_3 is

         type Pointer_1 is access all Argument_1;
         type Pointer_2 is access all Argument_2;
         type Pointer_3 is access all Argument_3;

         procedure Thunk (Self : in out Extended; Arguments : Godot.Variant_Array) is
         begin
            Call (Self, From_Variant (Arguments (Arguments'First + 0)), From_Variant (Arguments (Arguments'First + 1)),
              From_Variant (Arguments (Arguments'First + 2)));
         end Thunk;

         procedure Add_To_Class is
         begin
            Add_Method (Method_Name, Thunk'Unrestricted_Access, [(+Name_1, Kind_Of (Pointer_1'(null))), (+Name_2,
              Kind_Of (Pointer_2'(null))), (+Name_3, Kind_Of (Pointer_3'(null)))]);
         end Add_To_Class;

      begin
         Enqueue (Add_To_Class'Unrestricted_Access);
      end Procedure_3;

      package body Procedure_4 is

         type Pointer_1 is access all Argument_1;
         type Pointer_2 is access all Argument_2;
         type Pointer_3 is access all Argument_3;
         type Pointer_4 is access all Argument_4;

         procedure Thunk (Self : in out Extended; Arguments : Godot.Variant_Array) is
         begin
            Call (Self, From_Variant (Arguments (Arguments'First + 0)), From_Variant (Arguments (Arguments'First + 1)),
              From_Variant (Arguments (Arguments'First + 2)), From_Variant (Arguments (Arguments'First + 3)));
         end Thunk;

         procedure Add_To_Class is
         begin
            Add_Method (Method_Name, Thunk'Unrestricted_Access, [(+Name_1, Kind_Of (Pointer_1'(null))), (+Name_2,
              Kind_Of (Pointer_2'(null))), (+Name_3, Kind_Of (Pointer_3'(null))), (+Name_4,
              Kind_Of (Pointer_4'(null)))]);
         end Add_To_Class;

      begin
         Enqueue (Add_To_Class'Unrestricted_Access);
      end Procedure_4;

      package body Signal_0 is

         procedure Emit (Self : Extended) is
         begin
            Self.Emit_Signal (Godot.StringName'(Godot."+" (Signal_Name)));
         end Emit;

         procedure Add_To_Class is
         begin
            Add_Signal (Signal_Name, Godot.Signals.NO_ARGUMENTS);
         end Add_To_Class;

      begin
         Enqueue (Add_To_Class'Unrestricted_Access);
      end Signal_0;

      package body Signal_1 is

         type Pointer_1 is access all Argument_1;

         procedure Emit (Self : Extended; Item_1 : Argument_1) is
         begin
            Self.Emit_Signal (Godot.StringName'(Godot."+" (Signal_Name)), [To_Variant (Item_1)]);
         end Emit;

         procedure Add_To_Class is
         begin
            Add_Signal (Signal_Name, [(+Name_1, Kind_Of (Pointer_1'(null)))]);
         end Add_To_Class;

      begin
         Enqueue (Add_To_Class'Unrestricted_Access);
      end Signal_1;

      package body Signal_2 is

         type Pointer_1 is access all Argument_1;
         type Pointer_2 is access all Argument_2;

         procedure Emit (Self : Extended; Item_1 : Argument_1; Item_2 : Argument_2) is
         begin
            Self.Emit_Signal (Godot.StringName'(Godot."+" (Signal_Name)), [To_Variant (Item_1), To_Variant (Item_2)]);
         end Emit;

         procedure Add_To_Class is
         begin
            Add_Signal (Signal_Name, [(+Name_1, Kind_Of (Pointer_1'(null))), (+Name_2, Kind_Of (Pointer_2'(null)))]);
         end Add_To_Class;

      begin
         Enqueue (Add_To_Class'Unrestricted_Access);
      end Signal_2;

      package body Signal_3 is

         type Pointer_1 is access all Argument_1;
         type Pointer_2 is access all Argument_2;
         type Pointer_3 is access all Argument_3;

         procedure Emit (Self : Extended; Item_1 : Argument_1; Item_2 : Argument_2; Item_3 : Argument_3) is
         begin
            Self.Emit_Signal (Godot.StringName'(Godot."+" (Signal_Name)), [To_Variant (Item_1), To_Variant (Item_2),
              To_Variant (Item_3)]);
         end Emit;

         procedure Add_To_Class is
         begin
            Add_Signal (Signal_Name, [(+Name_1, Kind_Of (Pointer_1'(null))), (+Name_2, Kind_Of (Pointer_2'(null))),
              (+Name_3, Kind_Of (Pointer_3'(null)))]);
         end Add_To_Class;

      begin
         Enqueue (Add_To_Class'Unrestricted_Access);
      end Signal_3;

      package body Signal_4 is

         type Pointer_1 is access all Argument_1;
         type Pointer_2 is access all Argument_2;
         type Pointer_3 is access all Argument_3;
         type Pointer_4 is access all Argument_4;

         procedure Emit
           (Self : Extended; Item_1 : Argument_1; Item_2 : Argument_2; Item_3 : Argument_3; Item_4 : Argument_4) is
         begin
            Self.Emit_Signal (Godot.StringName'(Godot."+" (Signal_Name)), [To_Variant (Item_1), To_Variant (Item_2),
              To_Variant (Item_3), To_Variant (Item_4)]);
         end Emit;

         procedure Add_To_Class is
         begin
            Add_Signal (Signal_Name, [(+Name_1, Kind_Of (Pointer_1'(null))), (+Name_2, Kind_Of (Pointer_2'(null))),
              (+Name_3, Kind_Of (Pointer_3'(null))), (+Name_4, Kind_Of (Pointer_4'(null)))]);
         end Add_To_Class;

      begin
         Enqueue (Add_To_Class'Unrestricted_Access);
      end Signal_4;

   end Extension;

   procedure Register is
   begin
      Runtime.Register_Class ("Font", Godot.Font.Font'Tag, Make'Access, Counted => True);
   end Register;

begin
   Register;
end Godot.Font;
