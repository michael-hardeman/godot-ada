--  GENERATED from extension_api.json by tools/generate.py. DO NOT EDIT.
--  Regenerate with: make generate

with Godot.BaseMaterial3D;
with Godot.Font;
with Godot.InputEvent;
with Godot.Runtime;
with Godot.TextServer;
with Godot.TriangleMesh;
with Godot.Virtuals;
with Interfaces;
with System;
with Ada.Unchecked_Deallocation;
with System.Address_To_Access_Conversions;
with Godot.Registry;
with Godot.Virtuals.Node;
with Godot.Virtuals.VisualInstance3D;

package body Godot.Label3D is

   pragma Warnings (Off, "use clause for type*");
   use type Interfaces.Integer_64;
   use type Interfaces.Unsigned_8;
   pragma Warnings (On, "use clause for type*");

   function Make (Handle : System.Address; Counted : Boolean) return Godot.Wrapper'Class is
   begin
      return Result : Godot.Label3D.Label3D do
         Godot.Wrapper (Result).Handle := Handle;
         Godot.Wrapper (Result).Counted := Counted;
      end return;
   end Make;

   function Create return Label3D'Class is
   begin
      return Label3D'Class (Runtime.Construct_Object ("Label3D", Label3D'Tag));
   end Create;

   Set_Horizontal_Alignment_Bind : Runtime.Method_Cache;

   procedure Set_Horizontal_Alignment
     (Self      : Godot.Label3D.Label3D;
      Alignment : Godot.Global_Scope.HorizontalAlignment) is
      Alignment_Argument : aliased constant Interfaces.Integer_64 :=
        Godot.Global_Scope.HorizontalAlignment'Enum_Rep (Alignment);
   begin
      Runtime.Call (Set_Horizontal_Alignment_Bind, "Label3D", "set_horizontal_alignment", 2312603777,
         Runtime.Not_Null (Godot.Handle (Self)), [Alignment_Argument'Address], System.Null_Address);
   end Set_Horizontal_Alignment;

   Get_Horizontal_Alignment_Bind : Runtime.Method_Cache;

   function Get_Horizontal_Alignment (Self : Godot.Label3D.Label3D) return Godot.Global_Scope.HorizontalAlignment is
      Result : aliased Interfaces.Integer_64 := 0;
   begin
      Runtime.Call (Get_Horizontal_Alignment_Bind, "Label3D", "get_horizontal_alignment", 341400642,
         Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, Result'Address);
      return Godot.Global_Scope.HorizontalAlignment'Enum_Val (Result);
   end Get_Horizontal_Alignment;

   Set_Vertical_Alignment_Bind : Runtime.Method_Cache;

   procedure Set_Vertical_Alignment (Self : Godot.Label3D.Label3D; Alignment : Godot.Global_Scope.VerticalAlignment) is
      Alignment_Argument : aliased constant Interfaces.Integer_64 :=
        Godot.Global_Scope.VerticalAlignment'Enum_Rep (Alignment);
   begin
      Runtime.Call (Set_Vertical_Alignment_Bind, "Label3D", "set_vertical_alignment", 1796458609,
         Runtime.Not_Null (Godot.Handle (Self)), [Alignment_Argument'Address], System.Null_Address);
   end Set_Vertical_Alignment;

   Get_Vertical_Alignment_Bind : Runtime.Method_Cache;

   function Get_Vertical_Alignment (Self : Godot.Label3D.Label3D) return Godot.Global_Scope.VerticalAlignment is
      Result : aliased Interfaces.Integer_64 := 0;
   begin
      Runtime.Call (Get_Vertical_Alignment_Bind, "Label3D", "get_vertical_alignment", 3274884059,
         Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, Result'Address);
      return Godot.Global_Scope.VerticalAlignment'Enum_Val (Result);
   end Get_Vertical_Alignment;

   Set_Modulate_Bind : Runtime.Method_Cache;

   procedure Set_Modulate (Self : Godot.Label3D.Label3D; Modulate : Godot.Color) is
      Modulate_Argument : aliased constant Godot.Color := Modulate;
   begin
      Runtime.Call (Set_Modulate_Bind, "Label3D", "set_modulate", 2920490490, Runtime.Not_Null (Godot.Handle (Self)),
         [Modulate_Argument'Address], System.Null_Address);
   end Set_Modulate;

   Get_Modulate_Bind : Runtime.Method_Cache;

   function Get_Modulate (Self : Godot.Label3D.Label3D) return Godot.Color is
      Result : aliased Godot.Color;
   begin
      Runtime.Call (Get_Modulate_Bind, "Label3D", "get_modulate", 3444240500, Runtime.Not_Null (Godot.Handle (Self)),
         Runtime.NO_ARGUMENTS, Result'Address);
      return Result;
   end Get_Modulate;

   Set_Outline_Modulate_Bind : Runtime.Method_Cache;

   procedure Set_Outline_Modulate (Self : Godot.Label3D.Label3D; Modulate : Godot.Color) is
      Modulate_Argument : aliased constant Godot.Color := Modulate;
   begin
      Runtime.Call (Set_Outline_Modulate_Bind, "Label3D", "set_outline_modulate", 2920490490,
         Runtime.Not_Null (Godot.Handle (Self)), [Modulate_Argument'Address], System.Null_Address);
   end Set_Outline_Modulate;

   Get_Outline_Modulate_Bind : Runtime.Method_Cache;

   function Get_Outline_Modulate (Self : Godot.Label3D.Label3D) return Godot.Color is
      Result : aliased Godot.Color;
   begin
      Runtime.Call (Get_Outline_Modulate_Bind, "Label3D", "get_outline_modulate", 3444240500,
         Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, Result'Address);
      return Result;
   end Get_Outline_Modulate;

   Set_Text_Bind : Runtime.Method_Cache;

   procedure Set_Text (Self : Godot.Label3D.Label3D; Text : Godot.GString) is
   begin
      Runtime.Call (Set_Text_Bind, "Label3D", "set_text", 83702148, Runtime.Not_Null (Godot.Handle (Self)),
         [Text.Value.Native'Address], System.Null_Address);
   end Set_Text;

   Get_Text_Bind : Runtime.Method_Cache;

   function Get_Text (Self : Godot.Label3D.Label3D) return Godot.GString is
      Result : aliased Godot.GString;
   begin
      Runtime.Call (Get_Text_Bind, "Label3D", "get_text", 201670096, Runtime.Not_Null (Godot.Handle (Self)),
         Runtime.NO_ARGUMENTS, Result.Value.Native'Address);
      return Result;
   end Get_Text;

   Set_Text_Direction_Bind : Runtime.Method_Cache;

   procedure Set_Text_Direction (Self : Godot.Label3D.Label3D; Direction_Value : Godot.TextServer.Direction) is
      Direction_Value_Argument : aliased constant Interfaces.Integer_64 :=
        Godot.TextServer.Direction'Enum_Rep (Direction_Value);
   begin
      Runtime.Call (Set_Text_Direction_Bind, "Label3D", "set_text_direction", 1418190634,
         Runtime.Not_Null (Godot.Handle (Self)), [Direction_Value_Argument'Address], System.Null_Address);
   end Set_Text_Direction;

   Get_Text_Direction_Bind : Runtime.Method_Cache;

   function Get_Text_Direction (Self : Godot.Label3D.Label3D) return Godot.TextServer.Direction is
      Result : aliased Interfaces.Integer_64 := 0;
   begin
      Runtime.Call (Get_Text_Direction_Bind, "Label3D", "get_text_direction", 2516697328,
         Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, Result'Address);
      return Godot.TextServer.Direction'Enum_Val (Result);
   end Get_Text_Direction;

   Set_Language_Bind : Runtime.Method_Cache;

   procedure Set_Language (Self : Godot.Label3D.Label3D; Language : Godot.GString) is
   begin
      Runtime.Call (Set_Language_Bind, "Label3D", "set_language", 83702148, Runtime.Not_Null (Godot.Handle (Self)),
         [Language.Value.Native'Address], System.Null_Address);
   end Set_Language;

   Get_Language_Bind : Runtime.Method_Cache;

   function Get_Language (Self : Godot.Label3D.Label3D) return Godot.GString is
      Result : aliased Godot.GString;
   begin
      Runtime.Call (Get_Language_Bind, "Label3D", "get_language", 201670096, Runtime.Not_Null (Godot.Handle (Self)),
         Runtime.NO_ARGUMENTS, Result.Value.Native'Address);
      return Result;
   end Get_Language;

   Set_Structured_Text_Bidi_Override_Bind : Runtime.Method_Cache;

   procedure Set_Structured_Text_Bidi_Override
     (Self   : Godot.Label3D.Label3D;
      Parser : Godot.TextServer.StructuredTextParser) is
      Parser_Argument : aliased constant Interfaces.Integer_64 :=
        Godot.TextServer.StructuredTextParser'Enum_Rep (Parser);
   begin
      Runtime.Call (Set_Structured_Text_Bidi_Override_Bind, "Label3D", "set_structured_text_bidi_override", 55961453,
         Runtime.Not_Null (Godot.Handle (Self)), [Parser_Argument'Address], System.Null_Address);
   end Set_Structured_Text_Bidi_Override;

   Get_Structured_Text_Bidi_Override_Bind : Runtime.Method_Cache;

   function Get_Structured_Text_Bidi_Override
     (Self : Godot.Label3D.Label3D) return Godot.TextServer.StructuredTextParser is
      Result : aliased Interfaces.Integer_64 := 0;
   begin
      Runtime.Call (Get_Structured_Text_Bidi_Override_Bind, "Label3D", "get_structured_text_bidi_override",
         3385126229, Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, Result'Address);
      return Godot.TextServer.StructuredTextParser'Enum_Val (Result);
   end Get_Structured_Text_Bidi_Override;

   Set_Structured_Text_Bidi_Override_Options_Bind : Runtime.Method_Cache;

   procedure Set_Structured_Text_Bidi_Override_Options (Self : Godot.Label3D.Label3D; Args : Godot.GArray) is
   begin
      Runtime.Call (Set_Structured_Text_Bidi_Override_Options_Bind, "Label3D",
         "set_structured_text_bidi_override_options", 381264803, Runtime.Not_Null (Godot.Handle (Self)),
         [Args.Value.Native'Address], System.Null_Address);
   end Set_Structured_Text_Bidi_Override_Options;

   Get_Structured_Text_Bidi_Override_Options_Bind : Runtime.Method_Cache;

   function Get_Structured_Text_Bidi_Override_Options (Self : Godot.Label3D.Label3D) return Godot.GArray is
      Result : aliased Godot.GArray;
   begin
      Runtime.Call (Get_Structured_Text_Bidi_Override_Options_Bind, "Label3D",
         "get_structured_text_bidi_override_options", 3995934104, Runtime.Not_Null (Godot.Handle (Self)),
         Runtime.NO_ARGUMENTS, Result.Value.Native'Address);
      return Result;
   end Get_Structured_Text_Bidi_Override_Options;

   Set_Uppercase_Bind : Runtime.Method_Cache;

   procedure Set_Uppercase (Self : Godot.Label3D.Label3D; Enable : Boolean) is
      Enable_Argument : aliased constant Interfaces.Unsigned_8 := Boolean'Pos (Enable);
   begin
      Runtime.Call (Set_Uppercase_Bind, "Label3D", "set_uppercase", 2586408642,
         Runtime.Not_Null (Godot.Handle (Self)), [Enable_Argument'Address], System.Null_Address);
   end Set_Uppercase;

   Is_Uppercase_Bind : Runtime.Method_Cache;

   function Is_Uppercase (Self : Godot.Label3D.Label3D) return Boolean is
      Result : aliased Interfaces.Unsigned_8 := 0;
   begin
      Runtime.Call (Is_Uppercase_Bind, "Label3D", "is_uppercase", 36873697, Runtime.Not_Null (Godot.Handle (Self)),
         Runtime.NO_ARGUMENTS, Result'Address);
      return Result /= 0;
   end Is_Uppercase;

   Set_Render_Priority_Bind : Runtime.Method_Cache;

   procedure Set_Render_Priority (Self : Godot.Label3D.Label3D; Priority : Integer) is
      Priority_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Priority);
   begin
      Runtime.Call (Set_Render_Priority_Bind, "Label3D", "set_render_priority", 1286410249,
         Runtime.Not_Null (Godot.Handle (Self)), [Priority_Argument'Address], System.Null_Address);
   end Set_Render_Priority;

   Get_Render_Priority_Bind : Runtime.Method_Cache;

   function Get_Render_Priority (Self : Godot.Label3D.Label3D) return Integer is
      Result : aliased Interfaces.Integer_64 := 0;
   begin
      Runtime.Call (Get_Render_Priority_Bind, "Label3D", "get_render_priority", 3905245786,
         Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, Result'Address);
      return Integer (Result);
   end Get_Render_Priority;

   Set_Outline_Render_Priority_Bind : Runtime.Method_Cache;

   procedure Set_Outline_Render_Priority (Self : Godot.Label3D.Label3D; Priority : Integer) is
      Priority_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Priority);
   begin
      Runtime.Call (Set_Outline_Render_Priority_Bind, "Label3D", "set_outline_render_priority", 1286410249,
         Runtime.Not_Null (Godot.Handle (Self)), [Priority_Argument'Address], System.Null_Address);
   end Set_Outline_Render_Priority;

   Get_Outline_Render_Priority_Bind : Runtime.Method_Cache;

   function Get_Outline_Render_Priority (Self : Godot.Label3D.Label3D) return Integer is
      Result : aliased Interfaces.Integer_64 := 0;
   begin
      Runtime.Call (Get_Outline_Render_Priority_Bind, "Label3D", "get_outline_render_priority", 3905245786,
         Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, Result'Address);
      return Integer (Result);
   end Get_Outline_Render_Priority;

   Set_Font_Bind : Runtime.Method_Cache;

   procedure Set_Font (Self : Godot.Label3D.Label3D; Font_Value : Godot.Font.Font'Class) is
      Font_Value_Argument : aliased constant System.Address := Godot.Handle (Font_Value);
   begin
      Runtime.Call (Set_Font_Bind, "Label3D", "set_font", 1262170328, Runtime.Not_Null (Godot.Handle (Self)),
         [Font_Value_Argument'Address], System.Null_Address);
   end Set_Font;

   Get_Font_Bind : Runtime.Method_Cache;

   function Get_Font (Self : Godot.Label3D.Label3D) return Godot.Font.Font'Class is
      Result : aliased System.Address := System.Null_Address;
   begin
      Runtime.Call (Get_Font_Bind, "Label3D", "get_font", 3229501585, Runtime.Not_Null (Godot.Handle (Self)),
         Runtime.NO_ARGUMENTS, Result'Address);
      return Godot.Font.Font'Class (Runtime.Wrap (Result, Godot.Font.Font'Tag, Owned => True));
   end Get_Font;

   Set_Font_Size_Bind : Runtime.Method_Cache;

   procedure Set_Font_Size (Self : Godot.Label3D.Label3D; Size : Integer) is
      Size_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Size);
   begin
      Runtime.Call (Set_Font_Size_Bind, "Label3D", "set_font_size", 1286410249,
         Runtime.Not_Null (Godot.Handle (Self)), [Size_Argument'Address], System.Null_Address);
   end Set_Font_Size;

   Get_Font_Size_Bind : Runtime.Method_Cache;

   function Get_Font_Size (Self : Godot.Label3D.Label3D) return Integer is
      Result : aliased Interfaces.Integer_64 := 0;
   begin
      Runtime.Call (Get_Font_Size_Bind, "Label3D", "get_font_size", 3905245786,
         Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, Result'Address);
      return Integer (Result);
   end Get_Font_Size;

   Set_Outline_Size_Bind : Runtime.Method_Cache;

   procedure Set_Outline_Size (Self : Godot.Label3D.Label3D; Outline_Size : Integer) is
      Outline_Size_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Outline_Size);
   begin
      Runtime.Call (Set_Outline_Size_Bind, "Label3D", "set_outline_size", 1286410249,
         Runtime.Not_Null (Godot.Handle (Self)), [Outline_Size_Argument'Address], System.Null_Address);
   end Set_Outline_Size;

   Get_Outline_Size_Bind : Runtime.Method_Cache;

   function Get_Outline_Size (Self : Godot.Label3D.Label3D) return Integer is
      Result : aliased Interfaces.Integer_64 := 0;
   begin
      Runtime.Call (Get_Outline_Size_Bind, "Label3D", "get_outline_size", 3905245786,
         Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, Result'Address);
      return Integer (Result);
   end Get_Outline_Size;

   Set_Line_Spacing_Bind : Runtime.Method_Cache;

   procedure Set_Line_Spacing (Self : Godot.Label3D.Label3D; Line_Spacing : Float) is
      Line_Spacing_Argument : aliased constant Long_Float := Long_Float (Line_Spacing);
   begin
      Runtime.Call (Set_Line_Spacing_Bind, "Label3D", "set_line_spacing", 373806689,
         Runtime.Not_Null (Godot.Handle (Self)), [Line_Spacing_Argument'Address], System.Null_Address);
   end Set_Line_Spacing;

   Get_Line_Spacing_Bind : Runtime.Method_Cache;

   function Get_Line_Spacing (Self : Godot.Label3D.Label3D) return Float is
      Result : aliased Long_Float := 0.0;
   begin
      Runtime.Call (Get_Line_Spacing_Bind, "Label3D", "get_line_spacing", 1740695150,
         Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, Result'Address);
      return Float (Result);
   end Get_Line_Spacing;

   Set_Autowrap_Mode_Bind : Runtime.Method_Cache;

   procedure Set_Autowrap_Mode (Self : Godot.Label3D.Label3D; Autowrap_Mode : Godot.TextServer.AutowrapMode) is
      Autowrap_Mode_Argument : aliased constant Interfaces.Integer_64 :=
        Godot.TextServer.AutowrapMode'Enum_Rep (Autowrap_Mode);
   begin
      Runtime.Call (Set_Autowrap_Mode_Bind, "Label3D", "set_autowrap_mode", 3289138044,
         Runtime.Not_Null (Godot.Handle (Self)), [Autowrap_Mode_Argument'Address], System.Null_Address);
   end Set_Autowrap_Mode;

   Get_Autowrap_Mode_Bind : Runtime.Method_Cache;

   function Get_Autowrap_Mode (Self : Godot.Label3D.Label3D) return Godot.TextServer.AutowrapMode is
      Result : aliased Interfaces.Integer_64 := 0;
   begin
      Runtime.Call (Get_Autowrap_Mode_Bind, "Label3D", "get_autowrap_mode", 1549071663,
         Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, Result'Address);
      return Godot.TextServer.AutowrapMode'Enum_Val (Result);
   end Get_Autowrap_Mode;

   Set_Autowrap_Trim_Flags_Bind : Runtime.Method_Cache;

   procedure Set_Autowrap_Trim_Flags
     (Self                : Godot.Label3D.Label3D;
      Autowrap_Trim_Flags : Godot.TextServer.LineBreakFlag) is
      Autowrap_Trim_Flags_Argument : aliased constant Interfaces.Integer_64 :=
        Runtime.To_Integer_64 (Interfaces.Unsigned_64 (Autowrap_Trim_Flags));
   begin
      Runtime.Call (Set_Autowrap_Trim_Flags_Bind, "Label3D", "set_autowrap_trim_flags", 2809697122,
         Runtime.Not_Null (Godot.Handle (Self)), [Autowrap_Trim_Flags_Argument'Address], System.Null_Address);
   end Set_Autowrap_Trim_Flags;

   Get_Autowrap_Trim_Flags_Bind : Runtime.Method_Cache;

   function Get_Autowrap_Trim_Flags (Self : Godot.Label3D.Label3D) return Godot.TextServer.LineBreakFlag is
      Result : aliased Interfaces.Integer_64 := 0;
   begin
      Runtime.Call (Get_Autowrap_Trim_Flags_Bind, "Label3D", "get_autowrap_trim_flags", 2340632602,
         Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, Result'Address);
      return Godot.TextServer.LineBreakFlag (Runtime.To_Unsigned_64 (Result));
   end Get_Autowrap_Trim_Flags;

   Set_Justification_Flags_Bind : Runtime.Method_Cache;

   procedure Set_Justification_Flags
     (Self                : Godot.Label3D.Label3D;
      Justification_Flags : Godot.TextServer.JustificationFlag) is
      Justification_Flags_Argument : aliased constant Interfaces.Integer_64 :=
        Runtime.To_Integer_64 (Interfaces.Unsigned_64 (Justification_Flags));
   begin
      Runtime.Call (Set_Justification_Flags_Bind, "Label3D", "set_justification_flags", 2877345813,
         Runtime.Not_Null (Godot.Handle (Self)), [Justification_Flags_Argument'Address], System.Null_Address);
   end Set_Justification_Flags;

   Get_Justification_Flags_Bind : Runtime.Method_Cache;

   function Get_Justification_Flags (Self : Godot.Label3D.Label3D) return Godot.TextServer.JustificationFlag is
      Result : aliased Interfaces.Integer_64 := 0;
   begin
      Runtime.Call (Get_Justification_Flags_Bind, "Label3D", "get_justification_flags", 1583363614,
         Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, Result'Address);
      return Godot.TextServer.JustificationFlag (Runtime.To_Unsigned_64 (Result));
   end Get_Justification_Flags;

   Set_Width_Bind : Runtime.Method_Cache;

   procedure Set_Width (Self : Godot.Label3D.Label3D; Width : Float) is
      Width_Argument : aliased constant Long_Float := Long_Float (Width);
   begin
      Runtime.Call (Set_Width_Bind, "Label3D", "set_width", 373806689, Runtime.Not_Null (Godot.Handle (Self)),
         [Width_Argument'Address], System.Null_Address);
   end Set_Width;

   Get_Width_Bind : Runtime.Method_Cache;

   function Get_Width (Self : Godot.Label3D.Label3D) return Float is
      Result : aliased Long_Float := 0.0;
   begin
      Runtime.Call (Get_Width_Bind, "Label3D", "get_width", 1740695150, Runtime.Not_Null (Godot.Handle (Self)),
         Runtime.NO_ARGUMENTS, Result'Address);
      return Float (Result);
   end Get_Width;

   Set_Pixel_Size_Bind : Runtime.Method_Cache;

   procedure Set_Pixel_Size (Self : Godot.Label3D.Label3D; Pixel_Size : Float) is
      Pixel_Size_Argument : aliased constant Long_Float := Long_Float (Pixel_Size);
   begin
      Runtime.Call (Set_Pixel_Size_Bind, "Label3D", "set_pixel_size", 373806689,
         Runtime.Not_Null (Godot.Handle (Self)), [Pixel_Size_Argument'Address], System.Null_Address);
   end Set_Pixel_Size;

   Get_Pixel_Size_Bind : Runtime.Method_Cache;

   function Get_Pixel_Size (Self : Godot.Label3D.Label3D) return Float is
      Result : aliased Long_Float := 0.0;
   begin
      Runtime.Call (Get_Pixel_Size_Bind, "Label3D", "get_pixel_size", 1740695150,
         Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, Result'Address);
      return Float (Result);
   end Get_Pixel_Size;

   Set_Offset_Bind : Runtime.Method_Cache;

   procedure Set_Offset (Self : Godot.Label3D.Label3D; Offset : Godot.Vector2) is
      Offset_Argument : aliased constant Godot.Vector2 := Offset;
   begin
      Runtime.Call (Set_Offset_Bind, "Label3D", "set_offset", 743155724, Runtime.Not_Null (Godot.Handle (Self)),
         [Offset_Argument'Address], System.Null_Address);
   end Set_Offset;

   Get_Offset_Bind : Runtime.Method_Cache;

   function Get_Offset (Self : Godot.Label3D.Label3D) return Godot.Vector2 is
      Result : aliased Godot.Vector2;
   begin
      Runtime.Call (Get_Offset_Bind, "Label3D", "get_offset", 3341600327, Runtime.Not_Null (Godot.Handle (Self)),
         Runtime.NO_ARGUMENTS, Result'Address);
      return Result;
   end Get_Offset;

   Set_Draw_Flag_Bind : Runtime.Method_Cache;

   procedure Set_Draw_Flag
     (Self    : Godot.Label3D.Label3D;
      Flag    : Godot.Label3D.DrawFlags;
      Enabled : Boolean) is
      Flag_Argument : aliased constant Interfaces.Integer_64 := Godot.Label3D.DrawFlags'Enum_Rep (Flag);
      Enabled_Argument : aliased constant Interfaces.Unsigned_8 := Boolean'Pos (Enabled);
   begin
      Runtime.Call (Set_Draw_Flag_Bind, "Label3D", "set_draw_flag", 1285833066,
         Runtime.Not_Null (Godot.Handle (Self)), [Flag_Argument'Address, Enabled_Argument'Address],
         System.Null_Address);
   end Set_Draw_Flag;

   Get_Draw_Flag_Bind : Runtime.Method_Cache;

   function Get_Draw_Flag (Self : Godot.Label3D.Label3D; Flag : Godot.Label3D.DrawFlags) return Boolean is
      Flag_Argument : aliased constant Interfaces.Integer_64 := Godot.Label3D.DrawFlags'Enum_Rep (Flag);
      Result : aliased Interfaces.Unsigned_8 := 0;
   begin
      Runtime.Call (Get_Draw_Flag_Bind, "Label3D", "get_draw_flag", 259226453, Runtime.Not_Null (Godot.Handle (Self)),
         [Flag_Argument'Address], Result'Address);
      return Result /= 0;
   end Get_Draw_Flag;

   Set_Billboard_Mode_Bind : Runtime.Method_Cache;

   procedure Set_Billboard_Mode (Self : Godot.Label3D.Label3D; Mode : Godot.BaseMaterial3D.BillboardMode) is
      Mode_Argument : aliased constant Interfaces.Integer_64 := Godot.BaseMaterial3D.BillboardMode'Enum_Rep (Mode);
   begin
      Runtime.Call (Set_Billboard_Mode_Bind, "Label3D", "set_billboard_mode", 4202036497,
         Runtime.Not_Null (Godot.Handle (Self)), [Mode_Argument'Address], System.Null_Address);
   end Set_Billboard_Mode;

   Get_Billboard_Mode_Bind : Runtime.Method_Cache;

   function Get_Billboard_Mode (Self : Godot.Label3D.Label3D) return Godot.BaseMaterial3D.BillboardMode is
      Result : aliased Interfaces.Integer_64 := 0;
   begin
      Runtime.Call (Get_Billboard_Mode_Bind, "Label3D", "get_billboard_mode", 1283840139,
         Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, Result'Address);
      return Godot.BaseMaterial3D.BillboardMode'Enum_Val (Result);
   end Get_Billboard_Mode;

   Set_Alpha_Cut_Mode_Bind : Runtime.Method_Cache;

   procedure Set_Alpha_Cut_Mode (Self : Godot.Label3D.Label3D; Mode : Godot.Label3D.AlphaCutMode) is
      Mode_Argument : aliased constant Interfaces.Integer_64 := Godot.Label3D.AlphaCutMode'Enum_Rep (Mode);
   begin
      Runtime.Call (Set_Alpha_Cut_Mode_Bind, "Label3D", "set_alpha_cut_mode", 2549142916,
         Runtime.Not_Null (Godot.Handle (Self)), [Mode_Argument'Address], System.Null_Address);
   end Set_Alpha_Cut_Mode;

   Get_Alpha_Cut_Mode_Bind : Runtime.Method_Cache;

   function Get_Alpha_Cut_Mode (Self : Godot.Label3D.Label3D) return Godot.Label3D.AlphaCutMode is
      Result : aliased Interfaces.Integer_64 := 0;
   begin
      Runtime.Call (Get_Alpha_Cut_Mode_Bind, "Label3D", "get_alpha_cut_mode", 219468601,
         Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, Result'Address);
      return Godot.Label3D.AlphaCutMode'Enum_Val (Result);
   end Get_Alpha_Cut_Mode;

   Set_Alpha_Scissor_Threshold_Bind : Runtime.Method_Cache;

   procedure Set_Alpha_Scissor_Threshold (Self : Godot.Label3D.Label3D; Threshold : Float) is
      Threshold_Argument : aliased constant Long_Float := Long_Float (Threshold);
   begin
      Runtime.Call (Set_Alpha_Scissor_Threshold_Bind, "Label3D", "set_alpha_scissor_threshold", 373806689,
         Runtime.Not_Null (Godot.Handle (Self)), [Threshold_Argument'Address], System.Null_Address);
   end Set_Alpha_Scissor_Threshold;

   Get_Alpha_Scissor_Threshold_Bind : Runtime.Method_Cache;

   function Get_Alpha_Scissor_Threshold (Self : Godot.Label3D.Label3D) return Float is
      Result : aliased Long_Float := 0.0;
   begin
      Runtime.Call (Get_Alpha_Scissor_Threshold_Bind, "Label3D", "get_alpha_scissor_threshold", 1740695150,
         Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, Result'Address);
      return Float (Result);
   end Get_Alpha_Scissor_Threshold;

   Set_Alpha_Hash_Scale_Bind : Runtime.Method_Cache;

   procedure Set_Alpha_Hash_Scale (Self : Godot.Label3D.Label3D; Threshold : Float) is
      Threshold_Argument : aliased constant Long_Float := Long_Float (Threshold);
   begin
      Runtime.Call (Set_Alpha_Hash_Scale_Bind, "Label3D", "set_alpha_hash_scale", 373806689,
         Runtime.Not_Null (Godot.Handle (Self)), [Threshold_Argument'Address], System.Null_Address);
   end Set_Alpha_Hash_Scale;

   Get_Alpha_Hash_Scale_Bind : Runtime.Method_Cache;

   function Get_Alpha_Hash_Scale (Self : Godot.Label3D.Label3D) return Float is
      Result : aliased Long_Float := 0.0;
   begin
      Runtime.Call (Get_Alpha_Hash_Scale_Bind, "Label3D", "get_alpha_hash_scale", 1740695150,
         Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, Result'Address);
      return Float (Result);
   end Get_Alpha_Hash_Scale;

   Set_Alpha_Antialiasing_Bind : Runtime.Method_Cache;

   procedure Set_Alpha_Antialiasing (Self : Godot.Label3D.Label3D; Alpha_Aa : Godot.BaseMaterial3D.AlphaAntiAliasing) is
      Alpha_Aa_Argument : aliased constant Interfaces.Integer_64 :=
        Godot.BaseMaterial3D.AlphaAntiAliasing'Enum_Rep (Alpha_Aa);
   begin
      Runtime.Call (Set_Alpha_Antialiasing_Bind, "Label3D", "set_alpha_antialiasing", 3212649852,
         Runtime.Not_Null (Godot.Handle (Self)), [Alpha_Aa_Argument'Address], System.Null_Address);
   end Set_Alpha_Antialiasing;

   Get_Alpha_Antialiasing_Bind : Runtime.Method_Cache;

   function Get_Alpha_Antialiasing (Self : Godot.Label3D.Label3D) return Godot.BaseMaterial3D.AlphaAntiAliasing is
      Result : aliased Interfaces.Integer_64 := 0;
   begin
      Runtime.Call (Get_Alpha_Antialiasing_Bind, "Label3D", "get_alpha_antialiasing", 2889939400,
         Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, Result'Address);
      return Godot.BaseMaterial3D.AlphaAntiAliasing'Enum_Val (Result);
   end Get_Alpha_Antialiasing;

   Set_Alpha_Antialiasing_Edge_Bind : Runtime.Method_Cache;

   procedure Set_Alpha_Antialiasing_Edge (Self : Godot.Label3D.Label3D; Edge : Float) is
      Edge_Argument : aliased constant Long_Float := Long_Float (Edge);
   begin
      Runtime.Call (Set_Alpha_Antialiasing_Edge_Bind, "Label3D", "set_alpha_antialiasing_edge", 373806689,
         Runtime.Not_Null (Godot.Handle (Self)), [Edge_Argument'Address], System.Null_Address);
   end Set_Alpha_Antialiasing_Edge;

   Get_Alpha_Antialiasing_Edge_Bind : Runtime.Method_Cache;

   function Get_Alpha_Antialiasing_Edge (Self : Godot.Label3D.Label3D) return Float is
      Result : aliased Long_Float := 0.0;
   begin
      Runtime.Call (Get_Alpha_Antialiasing_Edge_Bind, "Label3D", "get_alpha_antialiasing_edge", 1740695150,
         Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, Result'Address);
      return Float (Result);
   end Get_Alpha_Antialiasing_Edge;

   Set_Texture_Filter_Bind : Runtime.Method_Cache;

   procedure Set_Texture_Filter (Self : Godot.Label3D.Label3D; Mode : Godot.BaseMaterial3D.TextureFilter) is
      Mode_Argument : aliased constant Interfaces.Integer_64 := Godot.BaseMaterial3D.TextureFilter'Enum_Rep (Mode);
   begin
      Runtime.Call (Set_Texture_Filter_Bind, "Label3D", "set_texture_filter", 22904437,
         Runtime.Not_Null (Godot.Handle (Self)), [Mode_Argument'Address], System.Null_Address);
   end Set_Texture_Filter;

   Get_Texture_Filter_Bind : Runtime.Method_Cache;

   function Get_Texture_Filter (Self : Godot.Label3D.Label3D) return Godot.BaseMaterial3D.TextureFilter is
      Result : aliased Interfaces.Integer_64 := 0;
   begin
      Runtime.Call (Get_Texture_Filter_Bind, "Label3D", "get_texture_filter", 3289213076,
         Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, Result'Address);
      return Godot.BaseMaterial3D.TextureFilter'Enum_Val (Result);
   end Get_Texture_Filter;

   Generate_Triangle_Mesh_Bind : Runtime.Method_Cache;

   function Generate_Triangle_Mesh (Self : Godot.Label3D.Label3D) return Godot.TriangleMesh.TriangleMesh'Class is
      Result : aliased System.Address := System.Null_Address;
   begin
      Runtime.Call (Generate_Triangle_Mesh_Bind, "Label3D", "generate_triangle_mesh", 3476533166,
         Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, Result'Address);
      return Godot.TriangleMesh.TriangleMesh'Class (Runtime.Wrap (Result, Godot.TriangleMesh.TriangleMesh'Tag,
         Owned => True));
   end Generate_Triangle_Mesh;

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
      Get_Aabb_Callback :
        access function
          (Self : in out Extended)
          return Godot.AABB := Get_Aabb;
      procedure Get_Aabb_Thunk
        is new Godot.Virtuals.VisualInstance3D.Get_Aabb
          (Extended, Get_Aabb_Callback);
      Process_Callback :
        access procedure
          (Self        : in out Extended;
           Delta_Value : Long_Float) := Process;
      procedure Process_Thunk
        is new Godot.Virtuals.Node.Process
          (Extended, Process_Callback);
      Physics_Process_Callback :
        access procedure
          (Self        : in out Extended;
           Delta_Value : Long_Float) := Physics_Process;
      procedure Physics_Process_Thunk
        is new Godot.Virtuals.Node.Physics_Process
          (Extended, Physics_Process_Callback);
      Enter_Tree_Callback :
        access procedure
          (Self : in out Extended) := Enter_Tree;
      procedure Enter_Tree_Thunk
        is new Godot.Virtuals.Node.Enter_Tree
          (Extended, Enter_Tree_Callback);
      Exit_Tree_Callback :
        access procedure
          (Self : in out Extended) := Exit_Tree;
      procedure Exit_Tree_Thunk
        is new Godot.Virtuals.Node.Exit_Tree
          (Extended, Exit_Tree_Callback);
      Ready_Callback :
        access procedure
          (Self : in out Extended) := Ready;
      procedure Ready_Thunk
        is new Godot.Virtuals.Node.Ready
          (Extended, Ready_Callback);
      Get_Configuration_Warnings_Callback :
        access function
          (Self : in out Extended)
          return Godot.PackedStringArray := Get_Configuration_Warnings;
      procedure Get_Configuration_Warnings_Thunk
        is new Godot.Virtuals.Node.Get_Configuration_Warnings
          (Extended, Get_Configuration_Warnings_Callback);
      Get_Accessibility_Configuration_Warnings_Callback :
        access function
          (Self : in out Extended)
          return Godot.PackedStringArray := Get_Accessibility_Configuration_Warnings;
      procedure Get_Accessibility_Configuration_Warnings_Thunk
        is new Godot.Virtuals.Node.Get_Accessibility_Configuration_Warnings
          (Extended, Get_Accessibility_Configuration_Warnings_Callback);
      Input_Callback :
        access procedure
          (Self  : in out Extended;
           Event : Godot.InputEvent.InputEvent'Class) := Input;
      procedure Input_Thunk
        is new Godot.Virtuals.Node.Input
          (Extended, Input_Callback);
      Shortcut_Input_Callback :
        access procedure
          (Self  : in out Extended;
           Event : Godot.InputEvent.InputEvent'Class) := Shortcut_Input;
      procedure Shortcut_Input_Thunk
        is new Godot.Virtuals.Node.Shortcut_Input
          (Extended, Shortcut_Input_Callback);
      Unhandled_Input_Callback :
        access procedure
          (Self  : in out Extended;
           Event : Godot.InputEvent.InputEvent'Class) := Unhandled_Input;
      procedure Unhandled_Input_Thunk
        is new Godot.Virtuals.Node.Unhandled_Input
          (Extended, Unhandled_Input_Callback);
      Unhandled_Key_Input_Callback :
        access procedure
          (Self  : in out Extended;
           Event : Godot.InputEvent.InputEvent'Class) := Unhandled_Key_Input;
      procedure Unhandled_Key_Input_Thunk
        is new Godot.Virtuals.Node.Unhandled_Key_Input
          (Extended, Unhandled_Key_Input_Callback);
      Get_Focused_Accessibility_Element_Callback :
        access function
          (Self : in out Extended)
          return Godot.RID := Get_Focused_Accessibility_Element;
      procedure Get_Focused_Accessibility_Element_Thunk
        is new Godot.Virtuals.Node.Get_Focused_Accessibility_Element
          (Extended, Get_Focused_Accessibility_Element_Callback);
      pragma Warnings (On, "*is not modified, could be declared constant");

      procedure Register is
      begin
         Class := Registry.New_Class (Name, "Label3D", New_Instance'Unrestricted_Access,
           Free_Instance'Unrestricted_Access, Runs_In_Editor);
         if Get_Aabb /= null then
            Registry.Add_Virtual (Class, "_get_aabb", Get_Aabb_Thunk'Unrestricted_Access);
         end if;
         if Process /= null then
            Registry.Add_Virtual (Class, "_process", Process_Thunk'Unrestricted_Access);
         end if;
         if Physics_Process /= null then
            Registry.Add_Virtual (Class, "_physics_process", Physics_Process_Thunk'Unrestricted_Access);
         end if;
         if Enter_Tree /= null then
            Registry.Add_Virtual (Class, "_enter_tree", Enter_Tree_Thunk'Unrestricted_Access);
         end if;
         if Exit_Tree /= null then
            Registry.Add_Virtual (Class, "_exit_tree", Exit_Tree_Thunk'Unrestricted_Access);
         end if;
         if Ready /= null then
            Registry.Add_Virtual (Class, "_ready", Ready_Thunk'Unrestricted_Access);
         end if;
         if Get_Configuration_Warnings /= null then
            Registry.Add_Virtual (Class, "_get_configuration_warnings",
              Get_Configuration_Warnings_Thunk'Unrestricted_Access);
         end if;
         if Get_Accessibility_Configuration_Warnings /= null then
            Registry.Add_Virtual (Class, "_get_accessibility_configuration_warnings",
              Get_Accessibility_Configuration_Warnings_Thunk'Unrestricted_Access);
         end if;
         if Input /= null then
            Registry.Add_Virtual (Class, "_input", Input_Thunk'Unrestricted_Access);
         end if;
         if Shortcut_Input /= null then
            Registry.Add_Virtual (Class, "_shortcut_input", Shortcut_Input_Thunk'Unrestricted_Access);
         end if;
         if Unhandled_Input /= null then
            Registry.Add_Virtual (Class, "_unhandled_input", Unhandled_Input_Thunk'Unrestricted_Access);
         end if;
         if Unhandled_Key_Input /= null then
            Registry.Add_Virtual (Class, "_unhandled_key_input", Unhandled_Key_Input_Thunk'Unrestricted_Access);
         end if;
         if Get_Focused_Accessibility_Element /= null then
            Registry.Add_Virtual (Class, "_get_focused_accessibility_element",
              Get_Focused_Accessibility_Element_Thunk'Unrestricted_Access);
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
      Runtime.Register_Class ("Label3D", Godot.Label3D.Label3D'Tag, Make'Access, Counted => False);
   end Register;

begin
   Register;
end Godot.Label3D;
