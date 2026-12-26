--  GENERATED from extension_api.json by tools/generate.py. DO NOT EDIT.
--  Regenerate with: make generate

with Godot.InputEvent;
with Godot.LabelSettings;
with Godot.Runtime;
with Godot.TextServer;
with Godot.Virtuals;
with Interfaces;
with System;
with Ada.Unchecked_Deallocation;
with System.Address_To_Access_Conversions;
with Godot.Registry;
with Godot.Virtuals.CanvasItem;
with Godot.Virtuals.Control;
with Godot.Virtuals.Node;

package body Godot.Label is

   pragma Warnings (Off, "use clause for type*");
   use type Interfaces.Integer_64;
   use type Interfaces.Unsigned_8;
   pragma Warnings (On, "use clause for type*");

   function Make (Handle : System.Address; Counted : Boolean) return Godot.Wrapper'Class is
   begin
      return Result : Godot.Label.Label do
         Godot.Wrapper (Result).Handle := Handle;
         Godot.Wrapper (Result).Counted := Counted;
      end return;
   end Make;

   function Create return Label'Class is
   begin
      return Label'Class (Runtime.Construct_Object ("Label", Label'Tag));
   end Create;

   Set_Horizontal_Alignment_Bind : Runtime.Method_Cache;

   procedure Set_Horizontal_Alignment (Self : Godot.Label.Label; Alignment : Godot.Global_Scope.HorizontalAlignment) is
      Alignment_Argument : aliased constant Interfaces.Integer_64 :=
        Godot.Global_Scope.HorizontalAlignment'Enum_Rep (Alignment);
   begin
      Runtime.Call (Set_Horizontal_Alignment_Bind, "Label", "set_horizontal_alignment", 2312603777,
         Runtime.Not_Null (Godot.Handle (Self)), [Alignment_Argument'Address], System.Null_Address);
   end Set_Horizontal_Alignment;

   Get_Horizontal_Alignment_Bind : Runtime.Method_Cache;

   function Get_Horizontal_Alignment (Self : Godot.Label.Label) return Godot.Global_Scope.HorizontalAlignment is
      Result : aliased Interfaces.Integer_64 := 0;
   begin
      Runtime.Call (Get_Horizontal_Alignment_Bind, "Label", "get_horizontal_alignment", 341400642,
         Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, Result'Address);
      return Godot.Global_Scope.HorizontalAlignment'Enum_Val (Result);
   end Get_Horizontal_Alignment;

   Set_Vertical_Alignment_Bind : Runtime.Method_Cache;

   procedure Set_Vertical_Alignment (Self : Godot.Label.Label; Alignment : Godot.Global_Scope.VerticalAlignment) is
      Alignment_Argument : aliased constant Interfaces.Integer_64 :=
        Godot.Global_Scope.VerticalAlignment'Enum_Rep (Alignment);
   begin
      Runtime.Call (Set_Vertical_Alignment_Bind, "Label", "set_vertical_alignment", 1796458609,
         Runtime.Not_Null (Godot.Handle (Self)), [Alignment_Argument'Address], System.Null_Address);
   end Set_Vertical_Alignment;

   Get_Vertical_Alignment_Bind : Runtime.Method_Cache;

   function Get_Vertical_Alignment (Self : Godot.Label.Label) return Godot.Global_Scope.VerticalAlignment is
      Result : aliased Interfaces.Integer_64 := 0;
   begin
      Runtime.Call (Get_Vertical_Alignment_Bind, "Label", "get_vertical_alignment", 3274884059,
         Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, Result'Address);
      return Godot.Global_Scope.VerticalAlignment'Enum_Val (Result);
   end Get_Vertical_Alignment;

   Set_Text_Bind : Runtime.Method_Cache;

   procedure Set_Text (Self : Godot.Label.Label; Text : Godot.GString) is
   begin
      Runtime.Call (Set_Text_Bind, "Label", "set_text", 83702148, Runtime.Not_Null (Godot.Handle (Self)),
         [Text.Value.Native'Address], System.Null_Address);
   end Set_Text;

   Get_Text_Bind : Runtime.Method_Cache;

   function Get_Text (Self : Godot.Label.Label) return Godot.GString is
      Result : aliased Godot.GString;
   begin
      Runtime.Call (Get_Text_Bind, "Label", "get_text", 201670096, Runtime.Not_Null (Godot.Handle (Self)),
         Runtime.NO_ARGUMENTS, Result.Value.Native'Address);
      return Result;
   end Get_Text;

   Set_Label_Settings_Bind : Runtime.Method_Cache;

   procedure Set_Label_Settings (Self : Godot.Label.Label; Settings : Godot.LabelSettings.LabelSettings'Class) is
      Settings_Argument : aliased constant System.Address := Godot.Handle (Settings);
   begin
      Runtime.Call (Set_Label_Settings_Bind, "Label", "set_label_settings", 1030653839,
         Runtime.Not_Null (Godot.Handle (Self)), [Settings_Argument'Address], System.Null_Address);
   end Set_Label_Settings;

   Get_Label_Settings_Bind : Runtime.Method_Cache;

   function Get_Label_Settings (Self : Godot.Label.Label) return Godot.LabelSettings.LabelSettings'Class is
      Result : aliased System.Address := System.Null_Address;
   begin
      Runtime.Call (Get_Label_Settings_Bind, "Label", "get_label_settings", 826676056,
         Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, Result'Address);
      return Godot.LabelSettings.LabelSettings'Class (Runtime.Wrap (Result, Godot.LabelSettings.LabelSettings'Tag,
         Owned => True));
   end Get_Label_Settings;

   Set_Text_Direction_Bind : Runtime.Method_Cache;

   procedure Set_Text_Direction (Self : Godot.Label.Label; Direction : Godot.Control.TextDirection) is
      Direction_Argument : aliased constant Interfaces.Integer_64 := Godot.Control.TextDirection'Enum_Rep (Direction);
   begin
      Runtime.Call (Set_Text_Direction_Bind, "Label", "set_text_direction", 119160795,
         Runtime.Not_Null (Godot.Handle (Self)), [Direction_Argument'Address], System.Null_Address);
   end Set_Text_Direction;

   Get_Text_Direction_Bind : Runtime.Method_Cache;

   function Get_Text_Direction (Self : Godot.Label.Label) return Godot.Control.TextDirection is
      Result : aliased Interfaces.Integer_64 := 0;
   begin
      Runtime.Call (Get_Text_Direction_Bind, "Label", "get_text_direction", 797257663,
         Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, Result'Address);
      return Godot.Control.TextDirection'Enum_Val (Result);
   end Get_Text_Direction;

   Set_Language_Bind : Runtime.Method_Cache;

   procedure Set_Language (Self : Godot.Label.Label; Language : Godot.GString) is
   begin
      Runtime.Call (Set_Language_Bind, "Label", "set_language", 83702148, Runtime.Not_Null (Godot.Handle (Self)),
         [Language.Value.Native'Address], System.Null_Address);
   end Set_Language;

   Get_Language_Bind : Runtime.Method_Cache;

   function Get_Language (Self : Godot.Label.Label) return Godot.GString is
      Result : aliased Godot.GString;
   begin
      Runtime.Call (Get_Language_Bind, "Label", "get_language", 201670096, Runtime.Not_Null (Godot.Handle (Self)),
         Runtime.NO_ARGUMENTS, Result.Value.Native'Address);
      return Result;
   end Get_Language;

   Set_Paragraph_Separator_Bind : Runtime.Method_Cache;

   procedure Set_Paragraph_Separator (Self : Godot.Label.Label; Paragraph_Separator : Godot.GString) is
   begin
      Runtime.Call (Set_Paragraph_Separator_Bind, "Label", "set_paragraph_separator", 83702148,
         Runtime.Not_Null (Godot.Handle (Self)), [Paragraph_Separator.Value.Native'Address], System.Null_Address);
   end Set_Paragraph_Separator;

   Get_Paragraph_Separator_Bind : Runtime.Method_Cache;

   function Get_Paragraph_Separator (Self : Godot.Label.Label) return Godot.GString is
      Result : aliased Godot.GString;
   begin
      Runtime.Call (Get_Paragraph_Separator_Bind, "Label", "get_paragraph_separator", 201670096,
         Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, Result.Value.Native'Address);
      return Result;
   end Get_Paragraph_Separator;

   Set_Autowrap_Mode_Bind : Runtime.Method_Cache;

   procedure Set_Autowrap_Mode (Self : Godot.Label.Label; Autowrap_Mode : Godot.TextServer.AutowrapMode) is
      Autowrap_Mode_Argument : aliased constant Interfaces.Integer_64 :=
        Godot.TextServer.AutowrapMode'Enum_Rep (Autowrap_Mode);
   begin
      Runtime.Call (Set_Autowrap_Mode_Bind, "Label", "set_autowrap_mode", 3289138044,
         Runtime.Not_Null (Godot.Handle (Self)), [Autowrap_Mode_Argument'Address], System.Null_Address);
   end Set_Autowrap_Mode;

   Get_Autowrap_Mode_Bind : Runtime.Method_Cache;

   function Get_Autowrap_Mode (Self : Godot.Label.Label) return Godot.TextServer.AutowrapMode is
      Result : aliased Interfaces.Integer_64 := 0;
   begin
      Runtime.Call (Get_Autowrap_Mode_Bind, "Label", "get_autowrap_mode", 1549071663,
         Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, Result'Address);
      return Godot.TextServer.AutowrapMode'Enum_Val (Result);
   end Get_Autowrap_Mode;

   Set_Autowrap_Trim_Flags_Bind : Runtime.Method_Cache;

   procedure Set_Autowrap_Trim_Flags (Self : Godot.Label.Label; Autowrap_Trim_Flags : Godot.TextServer.LineBreakFlag) is
      Autowrap_Trim_Flags_Argument : aliased constant Interfaces.Integer_64 :=
        Runtime.To_Integer_64 (Interfaces.Unsigned_64 (Autowrap_Trim_Flags));
   begin
      Runtime.Call (Set_Autowrap_Trim_Flags_Bind, "Label", "set_autowrap_trim_flags", 2809697122,
         Runtime.Not_Null (Godot.Handle (Self)), [Autowrap_Trim_Flags_Argument'Address], System.Null_Address);
   end Set_Autowrap_Trim_Flags;

   Get_Autowrap_Trim_Flags_Bind : Runtime.Method_Cache;

   function Get_Autowrap_Trim_Flags (Self : Godot.Label.Label) return Godot.TextServer.LineBreakFlag is
      Result : aliased Interfaces.Integer_64 := 0;
   begin
      Runtime.Call (Get_Autowrap_Trim_Flags_Bind, "Label", "get_autowrap_trim_flags", 2340632602,
         Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, Result'Address);
      return Godot.TextServer.LineBreakFlag (Runtime.To_Unsigned_64 (Result));
   end Get_Autowrap_Trim_Flags;

   Set_Justification_Flags_Bind : Runtime.Method_Cache;

   procedure Set_Justification_Flags
     (Self                : Godot.Label.Label;
      Justification_Flags : Godot.TextServer.JustificationFlag) is
      Justification_Flags_Argument : aliased constant Interfaces.Integer_64 :=
        Runtime.To_Integer_64 (Interfaces.Unsigned_64 (Justification_Flags));
   begin
      Runtime.Call (Set_Justification_Flags_Bind, "Label", "set_justification_flags", 2877345813,
         Runtime.Not_Null (Godot.Handle (Self)), [Justification_Flags_Argument'Address], System.Null_Address);
   end Set_Justification_Flags;

   Get_Justification_Flags_Bind : Runtime.Method_Cache;

   function Get_Justification_Flags (Self : Godot.Label.Label) return Godot.TextServer.JustificationFlag is
      Result : aliased Interfaces.Integer_64 := 0;
   begin
      Runtime.Call (Get_Justification_Flags_Bind, "Label", "get_justification_flags", 1583363614,
         Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, Result'Address);
      return Godot.TextServer.JustificationFlag (Runtime.To_Unsigned_64 (Result));
   end Get_Justification_Flags;

   Set_Clip_Text_Bind : Runtime.Method_Cache;

   procedure Set_Clip_Text (Self : Godot.Label.Label; Enable : Boolean) is
      Enable_Argument : aliased constant Interfaces.Unsigned_8 := Boolean'Pos (Enable);
   begin
      Runtime.Call (Set_Clip_Text_Bind, "Label", "set_clip_text", 2586408642, Runtime.Not_Null (Godot.Handle (Self)),
         [Enable_Argument'Address], System.Null_Address);
   end Set_Clip_Text;

   Is_Clipping_Text_Bind : Runtime.Method_Cache;

   function Is_Clipping_Text (Self : Godot.Label.Label) return Boolean is
      Result : aliased Interfaces.Unsigned_8 := 0;
   begin
      Runtime.Call (Is_Clipping_Text_Bind, "Label", "is_clipping_text", 36873697,
         Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, Result'Address);
      return Result /= 0;
   end Is_Clipping_Text;

   Set_Tab_Stops_Bind : Runtime.Method_Cache;

   procedure Set_Tab_Stops (Self : Godot.Label.Label; Tab_Stops : Godot.PackedFloat32Array) is
   begin
      Runtime.Call (Set_Tab_Stops_Bind, "Label", "set_tab_stops", 2899603908, Runtime.Not_Null (Godot.Handle (Self)),
         [Tab_Stops.Value.Native'Address], System.Null_Address);
   end Set_Tab_Stops;

   Get_Tab_Stops_Bind : Runtime.Method_Cache;

   function Get_Tab_Stops (Self : Godot.Label.Label) return Godot.PackedFloat32Array is
      Result : aliased Godot.PackedFloat32Array;
   begin
      Runtime.Call (Get_Tab_Stops_Bind, "Label", "get_tab_stops", 675695659, Runtime.Not_Null (Godot.Handle (Self)),
         Runtime.NO_ARGUMENTS, Result.Value.Native'Address);
      return Result;
   end Get_Tab_Stops;

   Set_Text_Overrun_Behavior_Bind : Runtime.Method_Cache;

   procedure Set_Text_Overrun_Behavior
     (Self             : Godot.Label.Label;
      Overrun_Behavior : Godot.TextServer.OverrunBehavior) is
      Overrun_Behavior_Argument : aliased constant Interfaces.Integer_64 :=
        Godot.TextServer.OverrunBehavior'Enum_Rep (Overrun_Behavior);
   begin
      Runtime.Call (Set_Text_Overrun_Behavior_Bind, "Label", "set_text_overrun_behavior", 1008890932,
         Runtime.Not_Null (Godot.Handle (Self)), [Overrun_Behavior_Argument'Address], System.Null_Address);
   end Set_Text_Overrun_Behavior;

   Get_Text_Overrun_Behavior_Bind : Runtime.Method_Cache;

   function Get_Text_Overrun_Behavior (Self : Godot.Label.Label) return Godot.TextServer.OverrunBehavior is
      Result : aliased Interfaces.Integer_64 := 0;
   begin
      Runtime.Call (Get_Text_Overrun_Behavior_Bind, "Label", "get_text_overrun_behavior", 3779142101,
         Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, Result'Address);
      return Godot.TextServer.OverrunBehavior'Enum_Val (Result);
   end Get_Text_Overrun_Behavior;

   Set_Ellipsis_Char_Bind : Runtime.Method_Cache;

   procedure Set_Ellipsis_Char (Self : Godot.Label.Label; Char : Godot.GString) is
   begin
      Runtime.Call (Set_Ellipsis_Char_Bind, "Label", "set_ellipsis_char", 83702148,
         Runtime.Not_Null (Godot.Handle (Self)), [Char.Value.Native'Address], System.Null_Address);
   end Set_Ellipsis_Char;

   Get_Ellipsis_Char_Bind : Runtime.Method_Cache;

   function Get_Ellipsis_Char (Self : Godot.Label.Label) return Godot.GString is
      Result : aliased Godot.GString;
   begin
      Runtime.Call (Get_Ellipsis_Char_Bind, "Label", "get_ellipsis_char", 201670096,
         Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, Result.Value.Native'Address);
      return Result;
   end Get_Ellipsis_Char;

   Set_Uppercase_Bind : Runtime.Method_Cache;

   procedure Set_Uppercase (Self : Godot.Label.Label; Enable : Boolean) is
      Enable_Argument : aliased constant Interfaces.Unsigned_8 := Boolean'Pos (Enable);
   begin
      Runtime.Call (Set_Uppercase_Bind, "Label", "set_uppercase", 2586408642, Runtime.Not_Null (Godot.Handle (Self)),
         [Enable_Argument'Address], System.Null_Address);
   end Set_Uppercase;

   Is_Uppercase_Bind : Runtime.Method_Cache;

   function Is_Uppercase (Self : Godot.Label.Label) return Boolean is
      Result : aliased Interfaces.Unsigned_8 := 0;
   begin
      Runtime.Call (Is_Uppercase_Bind, "Label", "is_uppercase", 36873697, Runtime.Not_Null (Godot.Handle (Self)),
         Runtime.NO_ARGUMENTS, Result'Address);
      return Result /= 0;
   end Is_Uppercase;

   Get_Line_Height_Bind : Runtime.Method_Cache;

   function Get_Line_Height (Self : Godot.Label.Label; Line : Integer := -1) return Integer is
      Line_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Line);
      Result : aliased Interfaces.Integer_64 := 0;
   begin
      Runtime.Call (Get_Line_Height_Bind, "Label", "get_line_height", 181039630,
         Runtime.Not_Null (Godot.Handle (Self)), [Line_Argument'Address], Result'Address);
      return Integer (Result);
   end Get_Line_Height;

   Get_Line_Count_Bind : Runtime.Method_Cache;

   function Get_Line_Count (Self : Godot.Label.Label) return Integer is
      Result : aliased Interfaces.Integer_64 := 0;
   begin
      Runtime.Call (Get_Line_Count_Bind, "Label", "get_line_count", 3905245786,
         Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, Result'Address);
      return Integer (Result);
   end Get_Line_Count;

   Get_Visible_Line_Count_Bind : Runtime.Method_Cache;

   function Get_Visible_Line_Count (Self : Godot.Label.Label) return Integer is
      Result : aliased Interfaces.Integer_64 := 0;
   begin
      Runtime.Call (Get_Visible_Line_Count_Bind, "Label", "get_visible_line_count", 3905245786,
         Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, Result'Address);
      return Integer (Result);
   end Get_Visible_Line_Count;

   Get_Total_Character_Count_Bind : Runtime.Method_Cache;

   function Get_Total_Character_Count (Self : Godot.Label.Label) return Integer is
      Result : aliased Interfaces.Integer_64 := 0;
   begin
      Runtime.Call (Get_Total_Character_Count_Bind, "Label", "get_total_character_count", 3905245786,
         Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, Result'Address);
      return Integer (Result);
   end Get_Total_Character_Count;

   Set_Visible_Characters_Bind : Runtime.Method_Cache;

   procedure Set_Visible_Characters (Self : Godot.Label.Label; Amount : Integer) is
      Amount_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Amount);
   begin
      Runtime.Call (Set_Visible_Characters_Bind, "Label", "set_visible_characters", 1286410249,
         Runtime.Not_Null (Godot.Handle (Self)), [Amount_Argument'Address], System.Null_Address);
   end Set_Visible_Characters;

   Get_Visible_Characters_Bind : Runtime.Method_Cache;

   function Get_Visible_Characters (Self : Godot.Label.Label) return Integer is
      Result : aliased Interfaces.Integer_64 := 0;
   begin
      Runtime.Call (Get_Visible_Characters_Bind, "Label", "get_visible_characters", 3905245786,
         Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, Result'Address);
      return Integer (Result);
   end Get_Visible_Characters;

   Get_Visible_Characters_Behavior_Bind : Runtime.Method_Cache;

   function Get_Visible_Characters_Behavior
     (Self : Godot.Label.Label) return Godot.TextServer.VisibleCharactersBehavior is
      Result : aliased Interfaces.Integer_64 := 0;
   begin
      Runtime.Call (Get_Visible_Characters_Behavior_Bind, "Label", "get_visible_characters_behavior", 258789322,
         Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, Result'Address);
      return Godot.TextServer.VisibleCharactersBehavior'Enum_Val (Result);
   end Get_Visible_Characters_Behavior;

   Set_Visible_Characters_Behavior_Bind : Runtime.Method_Cache;

   procedure Set_Visible_Characters_Behavior
     (Self     : Godot.Label.Label;
      Behavior : Godot.TextServer.VisibleCharactersBehavior) is
      Behavior_Argument : aliased constant Interfaces.Integer_64 :=
        Godot.TextServer.VisibleCharactersBehavior'Enum_Rep (Behavior);
   begin
      Runtime.Call (Set_Visible_Characters_Behavior_Bind, "Label", "set_visible_characters_behavior", 3383839701,
         Runtime.Not_Null (Godot.Handle (Self)), [Behavior_Argument'Address], System.Null_Address);
   end Set_Visible_Characters_Behavior;

   Set_Visible_Ratio_Bind : Runtime.Method_Cache;

   procedure Set_Visible_Ratio (Self : Godot.Label.Label; Ratio : Float) is
      Ratio_Argument : aliased constant Long_Float := Long_Float (Ratio);
   begin
      Runtime.Call (Set_Visible_Ratio_Bind, "Label", "set_visible_ratio", 373806689,
         Runtime.Not_Null (Godot.Handle (Self)), [Ratio_Argument'Address], System.Null_Address);
   end Set_Visible_Ratio;

   Get_Visible_Ratio_Bind : Runtime.Method_Cache;

   function Get_Visible_Ratio (Self : Godot.Label.Label) return Float is
      Result : aliased Long_Float := 0.0;
   begin
      Runtime.Call (Get_Visible_Ratio_Bind, "Label", "get_visible_ratio", 1740695150,
         Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, Result'Address);
      return Float (Result);
   end Get_Visible_Ratio;

   Set_Lines_Skipped_Bind : Runtime.Method_Cache;

   procedure Set_Lines_Skipped (Self : Godot.Label.Label; Lines_Skipped : Integer) is
      Lines_Skipped_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Lines_Skipped);
   begin
      Runtime.Call (Set_Lines_Skipped_Bind, "Label", "set_lines_skipped", 1286410249,
         Runtime.Not_Null (Godot.Handle (Self)), [Lines_Skipped_Argument'Address], System.Null_Address);
   end Set_Lines_Skipped;

   Get_Lines_Skipped_Bind : Runtime.Method_Cache;

   function Get_Lines_Skipped (Self : Godot.Label.Label) return Integer is
      Result : aliased Interfaces.Integer_64 := 0;
   begin
      Runtime.Call (Get_Lines_Skipped_Bind, "Label", "get_lines_skipped", 3905245786,
         Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, Result'Address);
      return Integer (Result);
   end Get_Lines_Skipped;

   Set_Max_Lines_Visible_Bind : Runtime.Method_Cache;

   procedure Set_Max_Lines_Visible (Self : Godot.Label.Label; Lines_Visible : Integer) is
      Lines_Visible_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Lines_Visible);
   begin
      Runtime.Call (Set_Max_Lines_Visible_Bind, "Label", "set_max_lines_visible", 1286410249,
         Runtime.Not_Null (Godot.Handle (Self)), [Lines_Visible_Argument'Address], System.Null_Address);
   end Set_Max_Lines_Visible;

   Get_Max_Lines_Visible_Bind : Runtime.Method_Cache;

   function Get_Max_Lines_Visible (Self : Godot.Label.Label) return Integer is
      Result : aliased Interfaces.Integer_64 := 0;
   begin
      Runtime.Call (Get_Max_Lines_Visible_Bind, "Label", "get_max_lines_visible", 3905245786,
         Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, Result'Address);
      return Integer (Result);
   end Get_Max_Lines_Visible;

   Set_Structured_Text_Bidi_Override_Bind : Runtime.Method_Cache;

   procedure Set_Structured_Text_Bidi_Override
     (Self   : Godot.Label.Label;
      Parser : Godot.TextServer.StructuredTextParser) is
      Parser_Argument : aliased constant Interfaces.Integer_64 :=
        Godot.TextServer.StructuredTextParser'Enum_Rep (Parser);
   begin
      Runtime.Call (Set_Structured_Text_Bidi_Override_Bind, "Label", "set_structured_text_bidi_override", 55961453,
         Runtime.Not_Null (Godot.Handle (Self)), [Parser_Argument'Address], System.Null_Address);
   end Set_Structured_Text_Bidi_Override;

   Get_Structured_Text_Bidi_Override_Bind : Runtime.Method_Cache;

   function Get_Structured_Text_Bidi_Override (Self : Godot.Label.Label) return Godot.TextServer.StructuredTextParser is
      Result : aliased Interfaces.Integer_64 := 0;
   begin
      Runtime.Call (Get_Structured_Text_Bidi_Override_Bind, "Label", "get_structured_text_bidi_override", 3385126229,
         Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, Result'Address);
      return Godot.TextServer.StructuredTextParser'Enum_Val (Result);
   end Get_Structured_Text_Bidi_Override;

   Set_Structured_Text_Bidi_Override_Options_Bind : Runtime.Method_Cache;

   procedure Set_Structured_Text_Bidi_Override_Options (Self : Godot.Label.Label; Args : Godot.GArray) is
   begin
      Runtime.Call (Set_Structured_Text_Bidi_Override_Options_Bind, "Label",
         "set_structured_text_bidi_override_options", 381264803, Runtime.Not_Null (Godot.Handle (Self)),
         [Args.Value.Native'Address], System.Null_Address);
   end Set_Structured_Text_Bidi_Override_Options;

   Get_Structured_Text_Bidi_Override_Options_Bind : Runtime.Method_Cache;

   function Get_Structured_Text_Bidi_Override_Options (Self : Godot.Label.Label) return Godot.GArray is
      Result : aliased Godot.GArray;
   begin
      Runtime.Call (Get_Structured_Text_Bidi_Override_Options_Bind, "Label",
         "get_structured_text_bidi_override_options", 3995934104, Runtime.Not_Null (Godot.Handle (Self)),
         Runtime.NO_ARGUMENTS, Result.Value.Native'Address);
      return Result;
   end Get_Structured_Text_Bidi_Override_Options;

   Set_Resize_Font_To_Fit_Bind : Runtime.Method_Cache;

   procedure Set_Resize_Font_To_Fit (Self : Godot.Label.Label; Enabled : Boolean) is
      Enabled_Argument : aliased constant Interfaces.Unsigned_8 := Boolean'Pos (Enabled);
   begin
      Runtime.Call (Set_Resize_Font_To_Fit_Bind, "Label", "set_resize_font_to_fit", 2586408642,
         Runtime.Not_Null (Godot.Handle (Self)), [Enabled_Argument'Address], System.Null_Address);
   end Set_Resize_Font_To_Fit;

   Is_Resize_Font_To_Fit_Enabled_Bind : Runtime.Method_Cache;

   function Is_Resize_Font_To_Fit_Enabled (Self : Godot.Label.Label) return Boolean is
      Result : aliased Interfaces.Unsigned_8 := 0;
   begin
      Runtime.Call (Is_Resize_Font_To_Fit_Enabled_Bind, "Label", "is_resize_font_to_fit_enabled", 36873697,
         Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, Result'Address);
      return Result /= 0;
   end Is_Resize_Font_To_Fit_Enabled;

   Set_Minimum_Font_Size_Bind : Runtime.Method_Cache;

   procedure Set_Minimum_Font_Size (Self : Godot.Label.Label; Size : Integer) is
      Size_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Size);
   begin
      Runtime.Call (Set_Minimum_Font_Size_Bind, "Label", "set_minimum_font_size", 1286410249,
         Runtime.Not_Null (Godot.Handle (Self)), [Size_Argument'Address], System.Null_Address);
   end Set_Minimum_Font_Size;

   Get_Minimum_Font_Size_Bind : Runtime.Method_Cache;

   function Get_Minimum_Font_Size (Self : Godot.Label.Label) return Integer is
      Result : aliased Interfaces.Integer_64 := 0;
   begin
      Runtime.Call (Get_Minimum_Font_Size_Bind, "Label", "get_minimum_font_size", 3905245786,
         Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, Result'Address);
      return Integer (Result);
   end Get_Minimum_Font_Size;

   Set_Maximum_Font_Size_Bind : Runtime.Method_Cache;

   procedure Set_Maximum_Font_Size (Self : Godot.Label.Label; Size : Integer) is
      Size_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Size);
   begin
      Runtime.Call (Set_Maximum_Font_Size_Bind, "Label", "set_maximum_font_size", 1286410249,
         Runtime.Not_Null (Godot.Handle (Self)), [Size_Argument'Address], System.Null_Address);
   end Set_Maximum_Font_Size;

   Get_Maximum_Font_Size_Bind : Runtime.Method_Cache;

   function Get_Maximum_Font_Size (Self : Godot.Label.Label) return Integer is
      Result : aliased Interfaces.Integer_64 := 0;
   begin
      Runtime.Call (Get_Maximum_Font_Size_Bind, "Label", "get_maximum_font_size", 3905245786,
         Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, Result'Address);
      return Integer (Result);
   end Get_Maximum_Font_Size;

   Get_Rendered_Font_Size_Bind : Runtime.Method_Cache;

   function Get_Rendered_Font_Size (Self : Godot.Label.Label) return Integer is
      Result : aliased Interfaces.Integer_64 := 0;
   begin
      Runtime.Call (Get_Rendered_Font_Size_Bind, "Label", "get_rendered_font_size", 3905245786,
         Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, Result'Address);
      return Integer (Result);
   end Get_Rendered_Font_Size;

   Get_Character_Bounds_Bind : Runtime.Method_Cache;

   function Get_Character_Bounds (Self : Godot.Label.Label; Pos : Integer) return Godot.Rect2 is
      Pos_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Pos);
      Result : aliased Godot.Rect2;
   begin
      Runtime.Call (Get_Character_Bounds_Bind, "Label", "get_character_bounds", 3327874267,
         Runtime.Not_Null (Godot.Handle (Self)), [Pos_Argument'Address], Result'Address);
      return Result;
   end Get_Character_Bounds;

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
      Has_Point_Callback :
        access function
          (Self  : in out Extended;
           Point : Godot.Vector2)
          return Boolean := Has_Point;
      procedure Has_Point_Thunk
        is new Godot.Virtuals.Control.Has_Point
          (Extended, Has_Point_Callback);
      Structured_Text_Parser_Callback :
        access function
          (Self : in out Extended;
           Args : Godot.GArray;
           Text : Godot.GString)
          return Godot.GArray := Structured_Text_Parser;
      procedure Structured_Text_Parser_Thunk
        is new Godot.Virtuals.Control.Structured_Text_Parser
          (Extended, Structured_Text_Parser_Callback);
      Get_Maximum_Size_Callback :
        access function
          (Self : in out Extended)
          return Godot.Vector2 := Get_Maximum_Size;
      procedure Get_Maximum_Size_Thunk
        is new Godot.Virtuals.Control.Get_Maximum_Size
          (Extended, Get_Maximum_Size_Callback);
      Get_Minimum_Size_Callback :
        access function
          (Self : in out Extended)
          return Godot.Vector2 := Get_Minimum_Size;
      procedure Get_Minimum_Size_Thunk
        is new Godot.Virtuals.Control.Get_Minimum_Size
          (Extended, Get_Minimum_Size_Callback);
      Get_Tooltip_Callback :
        access function
          (Self        : in out Extended;
           At_Position : Godot.Vector2)
          return Godot.GString := Get_Tooltip;
      procedure Get_Tooltip_Thunk
        is new Godot.Virtuals.Control.Get_Tooltip
          (Extended, Get_Tooltip_Callback);
      Get_Tooltip_Auto_Translate_Mode_At_Callback :
        access function
          (Self        : in out Extended;
           At_Position : Godot.Vector2)
          return Godot.Node.AutoTranslateMode := Get_Tooltip_Auto_Translate_Mode_At;
      procedure Get_Tooltip_Auto_Translate_Mode_At_Thunk
        is new Godot.Virtuals.Control.Get_Tooltip_Auto_Translate_Mode_At
          (Extended, Get_Tooltip_Auto_Translate_Mode_At_Callback);
      Get_Drag_Data_Callback :
        access function
          (Self        : in out Extended;
           At_Position : Godot.Vector2)
          return Godot.Variant := Get_Drag_Data;
      procedure Get_Drag_Data_Thunk
        is new Godot.Virtuals.Control.Get_Drag_Data
          (Extended, Get_Drag_Data_Callback);
      Can_Drop_Data_Callback :
        access function
          (Self        : in out Extended;
           At_Position : Godot.Vector2;
           Data        : Godot.Variant)
          return Boolean := Can_Drop_Data;
      procedure Can_Drop_Data_Thunk
        is new Godot.Virtuals.Control.Can_Drop_Data
          (Extended, Can_Drop_Data_Callback);
      Drop_Data_Callback :
        access procedure
          (Self        : in out Extended;
           At_Position : Godot.Vector2;
           Data        : Godot.Variant) := Drop_Data;
      procedure Drop_Data_Thunk
        is new Godot.Virtuals.Control.Drop_Data
          (Extended, Drop_Data_Callback);
      Make_Custom_Tooltip_Callback :
        access function
          (Self     : in out Extended;
           For_Text : Godot.GString)
          return Godot.Object.Object'Class := Make_Custom_Tooltip;
      procedure Make_Custom_Tooltip_Thunk
        is new Godot.Virtuals.Control.Make_Custom_Tooltip
          (Extended, Make_Custom_Tooltip_Callback);
      Get_Cursor_Shape_Callback :
        access function
          (Self        : in out Extended;
           At_Position : Godot.Vector2)
          return Integer := Get_Cursor_Shape;
      procedure Get_Cursor_Shape_Thunk
        is new Godot.Virtuals.Control.Get_Cursor_Shape
          (Extended, Get_Cursor_Shape_Callback);
      Accessibility_Get_Contextual_Info_Callback :
        access function
          (Self : in out Extended)
          return Godot.GString := Accessibility_Get_Contextual_Info;
      procedure Accessibility_Get_Contextual_Info_Thunk
        is new Godot.Virtuals.Control.Accessibility_Get_Contextual_Info
          (Extended, Accessibility_Get_Contextual_Info_Callback);
      Get_Accessibility_Container_Name_Callback :
        access function
          (Self       : in out Extended;
           Node_Value : Godot.Node.Node'Class)
          return Godot.GString := Get_Accessibility_Container_Name;
      procedure Get_Accessibility_Container_Name_Thunk
        is new Godot.Virtuals.Control.Get_Accessibility_Container_Name
          (Extended, Get_Accessibility_Container_Name_Callback);
      Gui_Input_Callback :
        access procedure
          (Self  : in out Extended;
           Event : Godot.InputEvent.InputEvent'Class) := Gui_Input;
      procedure Gui_Input_Thunk
        is new Godot.Virtuals.Control.Gui_Input
          (Extended, Gui_Input_Callback);
      Draw_Callback :
        access procedure
          (Self : in out Extended) := Draw;
      procedure Draw_Thunk
        is new Godot.Virtuals.CanvasItem.Draw
          (Extended, Draw_Callback);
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
         Class := Registry.New_Class (Name, "Label", New_Instance'Unrestricted_Access,
           Free_Instance'Unrestricted_Access, Runs_In_Editor);
         if Has_Point /= null then
            Registry.Add_Virtual (Class, "_has_point", Has_Point_Thunk'Unrestricted_Access);
         end if;
         if Structured_Text_Parser /= null then
            Registry.Add_Virtual (Class, "_structured_text_parser", Structured_Text_Parser_Thunk'Unrestricted_Access);
         end if;
         if Get_Maximum_Size /= null then
            Registry.Add_Virtual (Class, "_get_maximum_size", Get_Maximum_Size_Thunk'Unrestricted_Access);
         end if;
         if Get_Minimum_Size /= null then
            Registry.Add_Virtual (Class, "_get_minimum_size", Get_Minimum_Size_Thunk'Unrestricted_Access);
         end if;
         if Get_Tooltip /= null then
            Registry.Add_Virtual (Class, "_get_tooltip", Get_Tooltip_Thunk'Unrestricted_Access);
         end if;
         if Get_Tooltip_Auto_Translate_Mode_At /= null then
            Registry.Add_Virtual (Class, "_get_tooltip_auto_translate_mode_at",
              Get_Tooltip_Auto_Translate_Mode_At_Thunk'Unrestricted_Access);
         end if;
         if Get_Drag_Data /= null then
            Registry.Add_Virtual (Class, "_get_drag_data", Get_Drag_Data_Thunk'Unrestricted_Access);
         end if;
         if Can_Drop_Data /= null then
            Registry.Add_Virtual (Class, "_can_drop_data", Can_Drop_Data_Thunk'Unrestricted_Access);
         end if;
         if Drop_Data /= null then
            Registry.Add_Virtual (Class, "_drop_data", Drop_Data_Thunk'Unrestricted_Access);
         end if;
         if Make_Custom_Tooltip /= null then
            Registry.Add_Virtual (Class, "_make_custom_tooltip", Make_Custom_Tooltip_Thunk'Unrestricted_Access);
         end if;
         if Get_Cursor_Shape /= null then
            Registry.Add_Virtual (Class, "_get_cursor_shape", Get_Cursor_Shape_Thunk'Unrestricted_Access);
         end if;
         if Accessibility_Get_Contextual_Info /= null then
            Registry.Add_Virtual (Class, "_accessibility_get_contextual_info",
              Accessibility_Get_Contextual_Info_Thunk'Unrestricted_Access);
         end if;
         if Get_Accessibility_Container_Name /= null then
            Registry.Add_Virtual (Class, "_get_accessibility_container_name",
              Get_Accessibility_Container_Name_Thunk'Unrestricted_Access);
         end if;
         if Gui_Input /= null then
            Registry.Add_Virtual (Class, "_gui_input", Gui_Input_Thunk'Unrestricted_Access);
         end if;
         if Draw /= null then
            Registry.Add_Virtual (Class, "_draw", Draw_Thunk'Unrestricted_Access);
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
      Runtime.Register_Class ("Label", Godot.Label.Label'Tag, Make'Access, Counted => False);
   end Register;

begin
   Register;
end Godot.Label;
