--  GENERATED from extension_api.json by tools/generate.py. DO NOT EDIT.
--  Regenerate with: make generate

with Godot.Font;
with Godot.Runtime;
with Godot.TextServer;
with Interfaces;
with System;
with Ada.Unchecked_Deallocation;
with System.Address_To_Access_Conversions;
with Godot.Registry;

package body Godot.TextParagraph is

   pragma Warnings (Off, "use clause for type*");
   use type Interfaces.Integer_64;
   use type Interfaces.Unsigned_8;
   pragma Warnings (On, "use clause for type*");

   function Make (Handle : System.Address; Counted : Boolean) return Godot.Wrapper'Class is
   begin
      return Result : Godot.TextParagraph.TextParagraph do
         Godot.Wrapper (Result).Handle := Handle;
         Godot.Wrapper (Result).Counted := Counted;
      end return;
   end Make;

   function Create return TextParagraph'Class is
   begin
      return TextParagraph'Class (Runtime.Construct_Object ("TextParagraph", TextParagraph'Tag));
   end Create;

   Clear_Bind : Runtime.Method_Cache;

   procedure Clear (Self : Godot.TextParagraph.TextParagraph) is
   begin
      Runtime.Call (Clear_Bind, "TextParagraph", "clear", 3218959716, Runtime.Not_Null (Godot.Handle (Self)),
         Runtime.NO_ARGUMENTS, System.Null_Address);
   end Clear;

   Duplicate_Bind : Runtime.Method_Cache;

   function Duplicate (Self : Godot.TextParagraph.TextParagraph) return Godot.TextParagraph.TextParagraph'Class is
      Result : aliased System.Address := System.Null_Address;
   begin
      Runtime.Call (Duplicate_Bind, "TextParagraph", "duplicate", 3607706709, Runtime.Not_Null (Godot.Handle (Self)),
         Runtime.NO_ARGUMENTS, Result'Address);
      return Godot.TextParagraph.TextParagraph'Class (Runtime.Wrap (Result, Godot.TextParagraph.TextParagraph'Tag,
         Owned => True));
   end Duplicate;

   Set_Direction_Bind : Runtime.Method_Cache;

   procedure Set_Direction (Self : Godot.TextParagraph.TextParagraph; Direction_Value : Godot.TextServer.Direction) is
      Direction_Value_Argument : aliased constant Interfaces.Integer_64 :=
        Godot.TextServer.Direction'Enum_Rep (Direction_Value);
   begin
      Runtime.Call (Set_Direction_Bind, "TextParagraph", "set_direction", 1418190634,
         Runtime.Not_Null (Godot.Handle (Self)), [Direction_Value_Argument'Address], System.Null_Address);
   end Set_Direction;

   Get_Direction_Bind : Runtime.Method_Cache;

   function Get_Direction (Self : Godot.TextParagraph.TextParagraph) return Godot.TextServer.Direction is
      Result : aliased Interfaces.Integer_64 := 0;
   begin
      Runtime.Call (Get_Direction_Bind, "TextParagraph", "get_direction", 2516697328,
         Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, Result'Address);
      return Godot.TextServer.Direction'Enum_Val (Result);
   end Get_Direction;

   Get_Inferred_Direction_Bind : Runtime.Method_Cache;

   function Get_Inferred_Direction (Self : Godot.TextParagraph.TextParagraph) return Godot.TextServer.Direction is
      Result : aliased Interfaces.Integer_64 := 0;
   begin
      Runtime.Call (Get_Inferred_Direction_Bind, "TextParagraph", "get_inferred_direction", 2516697328,
         Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, Result'Address);
      return Godot.TextServer.Direction'Enum_Val (Result);
   end Get_Inferred_Direction;

   Set_Custom_Punctuation_Bind : Runtime.Method_Cache;

   procedure Set_Custom_Punctuation (Self : Godot.TextParagraph.TextParagraph; Custom_Punctuation : Godot.GString) is
   begin
      Runtime.Call (Set_Custom_Punctuation_Bind, "TextParagraph", "set_custom_punctuation", 83702148,
         Runtime.Not_Null (Godot.Handle (Self)), [Custom_Punctuation.Value.Native'Address], System.Null_Address);
   end Set_Custom_Punctuation;

   Get_Custom_Punctuation_Bind : Runtime.Method_Cache;

   function Get_Custom_Punctuation (Self : Godot.TextParagraph.TextParagraph) return Godot.GString is
      Result : aliased Godot.GString;
   begin
      Runtime.Call (Get_Custom_Punctuation_Bind, "TextParagraph", "get_custom_punctuation", 201670096,
         Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, Result.Value.Native'Address);
      return Result;
   end Get_Custom_Punctuation;

   Set_Orientation_Bind : Runtime.Method_Cache;

   procedure Set_Orientation
     (Self              : Godot.TextParagraph.TextParagraph;
      Orientation_Value : Godot.TextServer.Orientation) is
      Orientation_Value_Argument : aliased constant Interfaces.Integer_64 :=
        Godot.TextServer.Orientation'Enum_Rep (Orientation_Value);
   begin
      Runtime.Call (Set_Orientation_Bind, "TextParagraph", "set_orientation", 42823726,
         Runtime.Not_Null (Godot.Handle (Self)), [Orientation_Value_Argument'Address], System.Null_Address);
   end Set_Orientation;

   Get_Orientation_Bind : Runtime.Method_Cache;

   function Get_Orientation (Self : Godot.TextParagraph.TextParagraph) return Godot.TextServer.Orientation is
      Result : aliased Interfaces.Integer_64 := 0;
   begin
      Runtime.Call (Get_Orientation_Bind, "TextParagraph", "get_orientation", 175768116,
         Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, Result'Address);
      return Godot.TextServer.Orientation'Enum_Val (Result);
   end Get_Orientation;

   Set_Preserve_Invalid_Bind : Runtime.Method_Cache;

   procedure Set_Preserve_Invalid (Self : Godot.TextParagraph.TextParagraph; Enabled : Boolean) is
      Enabled_Argument : aliased constant Interfaces.Unsigned_8 := Boolean'Pos (Enabled);
   begin
      Runtime.Call (Set_Preserve_Invalid_Bind, "TextParagraph", "set_preserve_invalid", 2586408642,
         Runtime.Not_Null (Godot.Handle (Self)), [Enabled_Argument'Address], System.Null_Address);
   end Set_Preserve_Invalid;

   Get_Preserve_Invalid_Bind : Runtime.Method_Cache;

   function Get_Preserve_Invalid (Self : Godot.TextParagraph.TextParagraph) return Boolean is
      Result : aliased Interfaces.Unsigned_8 := 0;
   begin
      Runtime.Call (Get_Preserve_Invalid_Bind, "TextParagraph", "get_preserve_invalid", 36873697,
         Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, Result'Address);
      return Result /= 0;
   end Get_Preserve_Invalid;

   Set_Preserve_Control_Bind : Runtime.Method_Cache;

   procedure Set_Preserve_Control (Self : Godot.TextParagraph.TextParagraph; Enabled : Boolean) is
      Enabled_Argument : aliased constant Interfaces.Unsigned_8 := Boolean'Pos (Enabled);
   begin
      Runtime.Call (Set_Preserve_Control_Bind, "TextParagraph", "set_preserve_control", 2586408642,
         Runtime.Not_Null (Godot.Handle (Self)), [Enabled_Argument'Address], System.Null_Address);
   end Set_Preserve_Control;

   Get_Preserve_Control_Bind : Runtime.Method_Cache;

   function Get_Preserve_Control (Self : Godot.TextParagraph.TextParagraph) return Boolean is
      Result : aliased Interfaces.Unsigned_8 := 0;
   begin
      Runtime.Call (Get_Preserve_Control_Bind, "TextParagraph", "get_preserve_control", 36873697,
         Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, Result'Address);
      return Result /= 0;
   end Get_Preserve_Control;

   Set_Bidi_Override_Bind : Runtime.Method_Cache;

   procedure Set_Bidi_Override (Self : Godot.TextParagraph.TextParagraph; Override : Godot.GArray) is
   begin
      Runtime.Call (Set_Bidi_Override_Bind, "TextParagraph", "set_bidi_override", 381264803,
         Runtime.Not_Null (Godot.Handle (Self)), [Override.Value.Native'Address], System.Null_Address);
   end Set_Bidi_Override;

   Set_Dropcap_Bind : Runtime.Method_Cache;

   function Set_Dropcap
     (Self            : Godot.TextParagraph.TextParagraph;
      Text            : Godot.GString;
      Font_Value      : Godot.Font.Font'Class;
      Font_Size       : Integer;
      Dropcap_Margins : Godot.Rect2 := Godot.Rect2'((0.0, 0.0), (0.0, 0.0));
      Language        : Godot.GString := "") return Boolean is
      Font_Value_Argument : aliased constant System.Address := Godot.Handle (Font_Value);
      Font_Size_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Font_Size);
      Dropcap_Margins_Argument : aliased constant Godot.Rect2 := Dropcap_Margins;
      Result : aliased Interfaces.Unsigned_8 := 0;
   begin
      Runtime.Call (Set_Dropcap_Bind, "TextParagraph", "set_dropcap", 2498990330,
         Runtime.Not_Null (Godot.Handle (Self)), [Text.Value.Native'Address, Font_Value_Argument'Address,
         Font_Size_Argument'Address, Dropcap_Margins_Argument'Address, Language.Value.Native'Address], Result'Address);
      return Result /= 0;
   end Set_Dropcap;

   Clear_Dropcap_Bind : Runtime.Method_Cache;

   procedure Clear_Dropcap (Self : Godot.TextParagraph.TextParagraph) is
   begin
      Runtime.Call (Clear_Dropcap_Bind, "TextParagraph", "clear_dropcap", 3218959716,
         Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, System.Null_Address);
   end Clear_Dropcap;

   Add_String_Bind : Runtime.Method_Cache;

   function Add_String
     (Self       : Godot.TextParagraph.TextParagraph;
      Text       : Godot.GString;
      Font_Value : Godot.Font.Font'Class;
      Font_Size  : Integer;
      Language   : Godot.GString := "";
      Meta       : Godot.Variant := Godot.NIL) return Boolean is
      Font_Value_Argument : aliased constant System.Address := Godot.Handle (Font_Value);
      Font_Size_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Font_Size);
      Result : aliased Interfaces.Unsigned_8 := 0;
   begin
      Runtime.Call (Add_String_Bind, "TextParagraph", "add_string", 621426851, Runtime.Not_Null (Godot.Handle (Self)),
         [Text.Value.Native'Address, Font_Value_Argument'Address, Font_Size_Argument'Address,
         Language.Value.Native'Address, Meta.Value.Native'Address], Result'Address);
      return Result /= 0;
   end Add_String;

   Add_Object_Bind : Runtime.Method_Cache;

   function Add_Object
     (Self         : Godot.TextParagraph.TextParagraph;
      Key          : Godot.Variant;
      Size         : Godot.Vector2;
      Inline_Align : Godot.Global_Scope.InlineAlignment := Godot.Global_Scope.INLINE_ALIGNMENT_CENTER;
      Length       : Integer := 1;
      Baseline     : Float := 0.0) return Boolean is
      Size_Argument : aliased constant Godot.Vector2 := Size;
      Inline_Align_Argument : aliased constant Interfaces.Integer_64 :=
        Godot.Global_Scope.InlineAlignment'Enum_Rep (Inline_Align);
      Length_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Length);
      Baseline_Argument : aliased constant Long_Float := Long_Float (Baseline);
      Result : aliased Interfaces.Unsigned_8 := 0;
   begin
      Runtime.Call (Add_Object_Bind, "TextParagraph", "add_object", 1316529304,
         Runtime.Not_Null (Godot.Handle (Self)), [Key.Value.Native'Address, Size_Argument'Address,
         Inline_Align_Argument'Address, Length_Argument'Address, Baseline_Argument'Address], Result'Address);
      return Result /= 0;
   end Add_Object;

   Resize_Object_Bind : Runtime.Method_Cache;

   function Resize_Object
     (Self         : Godot.TextParagraph.TextParagraph;
      Key          : Godot.Variant;
      Size         : Godot.Vector2;
      Inline_Align : Godot.Global_Scope.InlineAlignment := Godot.Global_Scope.INLINE_ALIGNMENT_CENTER;
      Baseline     : Float := 0.0) return Boolean is
      Size_Argument : aliased constant Godot.Vector2 := Size;
      Inline_Align_Argument : aliased constant Interfaces.Integer_64 :=
        Godot.Global_Scope.InlineAlignment'Enum_Rep (Inline_Align);
      Baseline_Argument : aliased constant Long_Float := Long_Float (Baseline);
      Result : aliased Interfaces.Unsigned_8 := 0;
   begin
      Runtime.Call (Resize_Object_Bind, "TextParagraph", "resize_object", 2095776372,
         Runtime.Not_Null (Godot.Handle (Self)), [Key.Value.Native'Address, Size_Argument'Address,
         Inline_Align_Argument'Address, Baseline_Argument'Address], Result'Address);
      return Result /= 0;
   end Resize_Object;

   Has_Object_Bind : Runtime.Method_Cache;

   function Has_Object (Self : Godot.TextParagraph.TextParagraph; Key : Godot.Variant) return Boolean is
      Result : aliased Interfaces.Unsigned_8 := 0;
   begin
      Runtime.Call (Has_Object_Bind, "TextParagraph", "has_object", 77467830, Runtime.Not_Null (Godot.Handle (Self)),
         [Key.Value.Native'Address], Result'Address);
      return Result /= 0;
   end Has_Object;

   Set_Alignment_Bind : Runtime.Method_Cache;

   procedure Set_Alignment
     (Self      : Godot.TextParagraph.TextParagraph;
      Alignment : Godot.Global_Scope.HorizontalAlignment) is
      Alignment_Argument : aliased constant Interfaces.Integer_64 :=
        Godot.Global_Scope.HorizontalAlignment'Enum_Rep (Alignment);
   begin
      Runtime.Call (Set_Alignment_Bind, "TextParagraph", "set_alignment", 2312603777,
         Runtime.Not_Null (Godot.Handle (Self)), [Alignment_Argument'Address], System.Null_Address);
   end Set_Alignment;

   Get_Alignment_Bind : Runtime.Method_Cache;

   function Get_Alignment (Self : Godot.TextParagraph.TextParagraph) return Godot.Global_Scope.HorizontalAlignment is
      Result : aliased Interfaces.Integer_64 := 0;
   begin
      Runtime.Call (Get_Alignment_Bind, "TextParagraph", "get_alignment", 341400642,
         Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, Result'Address);
      return Godot.Global_Scope.HorizontalAlignment'Enum_Val (Result);
   end Get_Alignment;

   Tab_Align_Bind : Runtime.Method_Cache;

   procedure Tab_Align (Self : Godot.TextParagraph.TextParagraph; Tab_Stops : Godot.PackedFloat32Array) is
   begin
      Runtime.Call (Tab_Align_Bind, "TextParagraph", "tab_align", 2899603908, Runtime.Not_Null (Godot.Handle (Self)),
         [Tab_Stops.Value.Native'Address], System.Null_Address);
   end Tab_Align;

   Set_Break_Flags_Bind : Runtime.Method_Cache;

   procedure Set_Break_Flags (Self : Godot.TextParagraph.TextParagraph; Flags : Godot.TextServer.LineBreakFlag) is
      Flags_Argument : aliased constant Interfaces.Integer_64 := Runtime.To_Integer_64 (Interfaces.Unsigned_64 (Flags));
   begin
      Runtime.Call (Set_Break_Flags_Bind, "TextParagraph", "set_break_flags", 2809697122,
         Runtime.Not_Null (Godot.Handle (Self)), [Flags_Argument'Address], System.Null_Address);
   end Set_Break_Flags;

   Get_Break_Flags_Bind : Runtime.Method_Cache;

   function Get_Break_Flags (Self : Godot.TextParagraph.TextParagraph) return Godot.TextServer.LineBreakFlag is
      Result : aliased Interfaces.Integer_64 := 0;
   begin
      Runtime.Call (Get_Break_Flags_Bind, "TextParagraph", "get_break_flags", 2340632602,
         Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, Result'Address);
      return Godot.TextServer.LineBreakFlag (Runtime.To_Unsigned_64 (Result));
   end Get_Break_Flags;

   Set_Justification_Flags_Bind : Runtime.Method_Cache;

   procedure Set_Justification_Flags
     (Self  : Godot.TextParagraph.TextParagraph;
      Flags : Godot.TextServer.JustificationFlag) is
      Flags_Argument : aliased constant Interfaces.Integer_64 := Runtime.To_Integer_64 (Interfaces.Unsigned_64 (Flags));
   begin
      Runtime.Call (Set_Justification_Flags_Bind, "TextParagraph", "set_justification_flags", 2877345813,
         Runtime.Not_Null (Godot.Handle (Self)), [Flags_Argument'Address], System.Null_Address);
   end Set_Justification_Flags;

   Get_Justification_Flags_Bind : Runtime.Method_Cache;

   function Get_Justification_Flags
     (Self : Godot.TextParagraph.TextParagraph) return Godot.TextServer.JustificationFlag is
      Result : aliased Interfaces.Integer_64 := 0;
   begin
      Runtime.Call (Get_Justification_Flags_Bind, "TextParagraph", "get_justification_flags", 1583363614,
         Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, Result'Address);
      return Godot.TextServer.JustificationFlag (Runtime.To_Unsigned_64 (Result));
   end Get_Justification_Flags;

   Set_Text_Overrun_Behavior_Bind : Runtime.Method_Cache;

   procedure Set_Text_Overrun_Behavior
     (Self             : Godot.TextParagraph.TextParagraph;
      Overrun_Behavior : Godot.TextServer.OverrunBehavior) is
      Overrun_Behavior_Argument : aliased constant Interfaces.Integer_64 :=
        Godot.TextServer.OverrunBehavior'Enum_Rep (Overrun_Behavior);
   begin
      Runtime.Call (Set_Text_Overrun_Behavior_Bind, "TextParagraph", "set_text_overrun_behavior", 1008890932,
         Runtime.Not_Null (Godot.Handle (Self)), [Overrun_Behavior_Argument'Address], System.Null_Address);
   end Set_Text_Overrun_Behavior;

   Get_Text_Overrun_Behavior_Bind : Runtime.Method_Cache;

   function Get_Text_Overrun_Behavior
     (Self : Godot.TextParagraph.TextParagraph) return Godot.TextServer.OverrunBehavior is
      Result : aliased Interfaces.Integer_64 := 0;
   begin
      Runtime.Call (Get_Text_Overrun_Behavior_Bind, "TextParagraph", "get_text_overrun_behavior", 3779142101,
         Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, Result'Address);
      return Godot.TextServer.OverrunBehavior'Enum_Val (Result);
   end Get_Text_Overrun_Behavior;

   Set_Ellipsis_Char_Bind : Runtime.Method_Cache;

   procedure Set_Ellipsis_Char (Self : Godot.TextParagraph.TextParagraph; Char : Godot.GString) is
   begin
      Runtime.Call (Set_Ellipsis_Char_Bind, "TextParagraph", "set_ellipsis_char", 83702148,
         Runtime.Not_Null (Godot.Handle (Self)), [Char.Value.Native'Address], System.Null_Address);
   end Set_Ellipsis_Char;

   Get_Ellipsis_Char_Bind : Runtime.Method_Cache;

   function Get_Ellipsis_Char (Self : Godot.TextParagraph.TextParagraph) return Godot.GString is
      Result : aliased Godot.GString;
   begin
      Runtime.Call (Get_Ellipsis_Char_Bind, "TextParagraph", "get_ellipsis_char", 201670096,
         Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, Result.Value.Native'Address);
      return Result;
   end Get_Ellipsis_Char;

   Set_Width_Bind : Runtime.Method_Cache;

   procedure Set_Width (Self : Godot.TextParagraph.TextParagraph; Width : Float) is
      Width_Argument : aliased constant Long_Float := Long_Float (Width);
   begin
      Runtime.Call (Set_Width_Bind, "TextParagraph", "set_width", 373806689, Runtime.Not_Null (Godot.Handle (Self)),
         [Width_Argument'Address], System.Null_Address);
   end Set_Width;

   Get_Width_Bind : Runtime.Method_Cache;

   function Get_Width (Self : Godot.TextParagraph.TextParagraph) return Float is
      Result : aliased Long_Float := 0.0;
   begin
      Runtime.Call (Get_Width_Bind, "TextParagraph", "get_width", 1740695150, Runtime.Not_Null (Godot.Handle (Self)),
         Runtime.NO_ARGUMENTS, Result'Address);
      return Float (Result);
   end Get_Width;

   Get_Non_Wrapped_Size_Bind : Runtime.Method_Cache;

   function Get_Non_Wrapped_Size (Self : Godot.TextParagraph.TextParagraph) return Godot.Vector2 is
      Result : aliased Godot.Vector2;
   begin
      Runtime.Call (Get_Non_Wrapped_Size_Bind, "TextParagraph", "get_non_wrapped_size", 3341600327,
         Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, Result'Address);
      return Result;
   end Get_Non_Wrapped_Size;

   Get_Size_Bind : Runtime.Method_Cache;

   function Get_Size (Self : Godot.TextParagraph.TextParagraph) return Godot.Vector2 is
      Result : aliased Godot.Vector2;
   begin
      Runtime.Call (Get_Size_Bind, "TextParagraph", "get_size", 3341600327, Runtime.Not_Null (Godot.Handle (Self)),
         Runtime.NO_ARGUMENTS, Result'Address);
      return Result;
   end Get_Size;

   Get_Rid_Bind : Runtime.Method_Cache;

   function Get_Rid (Self : Godot.TextParagraph.TextParagraph) return Godot.RID is
      Result : aliased Godot.RID;
   begin
      Runtime.Call (Get_Rid_Bind, "TextParagraph", "get_rid", 2944877500, Runtime.Not_Null (Godot.Handle (Self)),
         Runtime.NO_ARGUMENTS, Result'Address);
      return Result;
   end Get_Rid;

   Get_Line_Rid_Bind : Runtime.Method_Cache;

   function Get_Line_Rid (Self : Godot.TextParagraph.TextParagraph; Line : Integer) return Godot.RID is
      Line_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Line);
      Result : aliased Godot.RID;
   begin
      Runtime.Call (Get_Line_Rid_Bind, "TextParagraph", "get_line_rid", 495598643,
         Runtime.Not_Null (Godot.Handle (Self)), [Line_Argument'Address], Result'Address);
      return Result;
   end Get_Line_Rid;

   Get_Dropcap_Rid_Bind : Runtime.Method_Cache;

   function Get_Dropcap_Rid (Self : Godot.TextParagraph.TextParagraph) return Godot.RID is
      Result : aliased Godot.RID;
   begin
      Runtime.Call (Get_Dropcap_Rid_Bind, "TextParagraph", "get_dropcap_rid", 2944877500,
         Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, Result'Address);
      return Result;
   end Get_Dropcap_Rid;

   Get_Range_Bind : Runtime.Method_Cache;

   function Get_Range (Self : Godot.TextParagraph.TextParagraph) return Godot.Vector2i is
      Result : aliased Godot.Vector2i;
   begin
      Runtime.Call (Get_Range_Bind, "TextParagraph", "get_range", 3690982128, Runtime.Not_Null (Godot.Handle (Self)),
         Runtime.NO_ARGUMENTS, Result'Address);
      return Result;
   end Get_Range;

   Get_Line_Count_Bind : Runtime.Method_Cache;

   function Get_Line_Count (Self : Godot.TextParagraph.TextParagraph) return Integer is
      Result : aliased Interfaces.Integer_64 := 0;
   begin
      Runtime.Call (Get_Line_Count_Bind, "TextParagraph", "get_line_count", 3905245786,
         Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, Result'Address);
      return Integer (Result);
   end Get_Line_Count;

   Set_Max_Lines_Visible_Bind : Runtime.Method_Cache;

   procedure Set_Max_Lines_Visible (Self : Godot.TextParagraph.TextParagraph; Max_Lines_Visible : Integer) is
      Max_Lines_Visible_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Max_Lines_Visible);
   begin
      Runtime.Call (Set_Max_Lines_Visible_Bind, "TextParagraph", "set_max_lines_visible", 1286410249,
         Runtime.Not_Null (Godot.Handle (Self)), [Max_Lines_Visible_Argument'Address], System.Null_Address);
   end Set_Max_Lines_Visible;

   Get_Max_Lines_Visible_Bind : Runtime.Method_Cache;

   function Get_Max_Lines_Visible (Self : Godot.TextParagraph.TextParagraph) return Integer is
      Result : aliased Interfaces.Integer_64 := 0;
   begin
      Runtime.Call (Get_Max_Lines_Visible_Bind, "TextParagraph", "get_max_lines_visible", 3905245786,
         Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, Result'Address);
      return Integer (Result);
   end Get_Max_Lines_Visible;

   Set_Line_Spacing_Bind : Runtime.Method_Cache;

   procedure Set_Line_Spacing (Self : Godot.TextParagraph.TextParagraph; Line_Spacing : Float) is
      Line_Spacing_Argument : aliased constant Long_Float := Long_Float (Line_Spacing);
   begin
      Runtime.Call (Set_Line_Spacing_Bind, "TextParagraph", "set_line_spacing", 373806689,
         Runtime.Not_Null (Godot.Handle (Self)), [Line_Spacing_Argument'Address], System.Null_Address);
   end Set_Line_Spacing;

   Get_Line_Spacing_Bind : Runtime.Method_Cache;

   function Get_Line_Spacing (Self : Godot.TextParagraph.TextParagraph) return Float is
      Result : aliased Long_Float := 0.0;
   begin
      Runtime.Call (Get_Line_Spacing_Bind, "TextParagraph", "get_line_spacing", 1740695150,
         Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, Result'Address);
      return Float (Result);
   end Get_Line_Spacing;

   Get_Line_Objects_Bind : Runtime.Method_Cache;

   function Get_Line_Objects (Self : Godot.TextParagraph.TextParagraph; Line : Integer) return Godot.GArray is
      Line_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Line);
      Result : aliased Godot.GArray;
   begin
      Runtime.Call (Get_Line_Objects_Bind, "TextParagraph", "get_line_objects", 663333327,
         Runtime.Not_Null (Godot.Handle (Self)), [Line_Argument'Address], Result.Value.Native'Address);
      return Result;
   end Get_Line_Objects;

   Get_Line_Object_Rect_Bind : Runtime.Method_Cache;

   function Get_Line_Object_Rect
     (Self : Godot.TextParagraph.TextParagraph;
      Line : Integer;
      Key  : Godot.Variant) return Godot.Rect2 is
      Line_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Line);
      Result : aliased Godot.Rect2;
   begin
      Runtime.Call (Get_Line_Object_Rect_Bind, "TextParagraph", "get_line_object_rect", 204315017,
         Runtime.Not_Null (Godot.Handle (Self)), [Line_Argument'Address, Key.Value.Native'Address], Result'Address);
      return Result;
   end Get_Line_Object_Rect;

   Get_Line_Size_Bind : Runtime.Method_Cache;

   function Get_Line_Size (Self : Godot.TextParagraph.TextParagraph; Line : Integer) return Godot.Vector2 is
      Line_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Line);
      Result : aliased Godot.Vector2;
   begin
      Runtime.Call (Get_Line_Size_Bind, "TextParagraph", "get_line_size", 2299179447,
         Runtime.Not_Null (Godot.Handle (Self)), [Line_Argument'Address], Result'Address);
      return Result;
   end Get_Line_Size;

   Get_Line_Range_Bind : Runtime.Method_Cache;

   function Get_Line_Range (Self : Godot.TextParagraph.TextParagraph; Line : Integer) return Godot.Vector2i is
      Line_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Line);
      Result : aliased Godot.Vector2i;
   begin
      Runtime.Call (Get_Line_Range_Bind, "TextParagraph", "get_line_range", 880721226,
         Runtime.Not_Null (Godot.Handle (Self)), [Line_Argument'Address], Result'Address);
      return Result;
   end Get_Line_Range;

   Get_Line_Ascent_Bind : Runtime.Method_Cache;

   function Get_Line_Ascent (Self : Godot.TextParagraph.TextParagraph; Line : Integer) return Float is
      Line_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Line);
      Result : aliased Long_Float := 0.0;
   begin
      Runtime.Call (Get_Line_Ascent_Bind, "TextParagraph", "get_line_ascent", 2339986948,
         Runtime.Not_Null (Godot.Handle (Self)), [Line_Argument'Address], Result'Address);
      return Float (Result);
   end Get_Line_Ascent;

   Get_Line_Descent_Bind : Runtime.Method_Cache;

   function Get_Line_Descent (Self : Godot.TextParagraph.TextParagraph; Line : Integer) return Float is
      Line_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Line);
      Result : aliased Long_Float := 0.0;
   begin
      Runtime.Call (Get_Line_Descent_Bind, "TextParagraph", "get_line_descent", 2339986948,
         Runtime.Not_Null (Godot.Handle (Self)), [Line_Argument'Address], Result'Address);
      return Float (Result);
   end Get_Line_Descent;

   Get_Line_Width_Bind : Runtime.Method_Cache;

   function Get_Line_Width (Self : Godot.TextParagraph.TextParagraph; Line : Integer) return Float is
      Line_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Line);
      Result : aliased Long_Float := 0.0;
   begin
      Runtime.Call (Get_Line_Width_Bind, "TextParagraph", "get_line_width", 2339986948,
         Runtime.Not_Null (Godot.Handle (Self)), [Line_Argument'Address], Result'Address);
      return Float (Result);
   end Get_Line_Width;

   Get_Line_Underline_Position_Bind : Runtime.Method_Cache;

   function Get_Line_Underline_Position (Self : Godot.TextParagraph.TextParagraph; Line : Integer) return Float is
      Line_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Line);
      Result : aliased Long_Float := 0.0;
   begin
      Runtime.Call (Get_Line_Underline_Position_Bind, "TextParagraph", "get_line_underline_position", 2339986948,
         Runtime.Not_Null (Godot.Handle (Self)), [Line_Argument'Address], Result'Address);
      return Float (Result);
   end Get_Line_Underline_Position;

   Get_Line_Underline_Thickness_Bind : Runtime.Method_Cache;

   function Get_Line_Underline_Thickness (Self : Godot.TextParagraph.TextParagraph; Line : Integer) return Float is
      Line_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Line);
      Result : aliased Long_Float := 0.0;
   begin
      Runtime.Call (Get_Line_Underline_Thickness_Bind, "TextParagraph", "get_line_underline_thickness", 2339986948,
         Runtime.Not_Null (Godot.Handle (Self)), [Line_Argument'Address], Result'Address);
      return Float (Result);
   end Get_Line_Underline_Thickness;

   Get_Dropcap_Size_Bind : Runtime.Method_Cache;

   function Get_Dropcap_Size (Self : Godot.TextParagraph.TextParagraph) return Godot.Vector2 is
      Result : aliased Godot.Vector2;
   begin
      Runtime.Call (Get_Dropcap_Size_Bind, "TextParagraph", "get_dropcap_size", 3341600327,
         Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, Result'Address);
      return Result;
   end Get_Dropcap_Size;

   Get_Dropcap_Lines_Bind : Runtime.Method_Cache;

   function Get_Dropcap_Lines (Self : Godot.TextParagraph.TextParagraph) return Integer is
      Result : aliased Interfaces.Integer_64 := 0;
   begin
      Runtime.Call (Get_Dropcap_Lines_Bind, "TextParagraph", "get_dropcap_lines", 3905245786,
         Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, Result'Address);
      return Integer (Result);
   end Get_Dropcap_Lines;

   Draw_Bind : Runtime.Method_Cache;

   procedure Draw
     (Self         : Godot.TextParagraph.TextParagraph;
      Canvas       : Godot.RID;
      Pos          : Godot.Vector2;
      Color_Value  : Godot.Color := Godot.Color'(1.0, 1.0, 1.0, 1.0);
      Dc_Color     : Godot.Color := Godot.Color'(1.0, 1.0, 1.0, 1.0);
      Oversampling : Float := 0.0) is
      Canvas_Argument : aliased constant Godot.RID := Canvas;
      Pos_Argument : aliased constant Godot.Vector2 := Pos;
      Color_Value_Argument : aliased constant Godot.Color := Color_Value;
      Dc_Color_Argument : aliased constant Godot.Color := Dc_Color;
      Oversampling_Argument : aliased constant Long_Float := Long_Float (Oversampling);
   begin
      Runtime.Call (Draw_Bind, "TextParagraph", "draw", 1492808103, Runtime.Not_Null (Godot.Handle (Self)),
         [Canvas_Argument'Address, Pos_Argument'Address, Color_Value_Argument'Address, Dc_Color_Argument'Address,
         Oversampling_Argument'Address], System.Null_Address);
   end Draw;

   Draw_Outline_Bind : Runtime.Method_Cache;

   procedure Draw_Outline
     (Self         : Godot.TextParagraph.TextParagraph;
      Canvas       : Godot.RID;
      Pos          : Godot.Vector2;
      Outline_Size : Integer := 1;
      Color_Value  : Godot.Color := Godot.Color'(1.0, 1.0, 1.0, 1.0);
      Dc_Color     : Godot.Color := Godot.Color'(1.0, 1.0, 1.0, 1.0);
      Oversampling : Float := 0.0) is
      Canvas_Argument : aliased constant Godot.RID := Canvas;
      Pos_Argument : aliased constant Godot.Vector2 := Pos;
      Outline_Size_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Outline_Size);
      Color_Value_Argument : aliased constant Godot.Color := Color_Value;
      Dc_Color_Argument : aliased constant Godot.Color := Dc_Color;
      Oversampling_Argument : aliased constant Long_Float := Long_Float (Oversampling);
   begin
      Runtime.Call (Draw_Outline_Bind, "TextParagraph", "draw_outline", 3820500590,
         Runtime.Not_Null (Godot.Handle (Self)), [Canvas_Argument'Address, Pos_Argument'Address,
         Outline_Size_Argument'Address, Color_Value_Argument'Address, Dc_Color_Argument'Address,
         Oversampling_Argument'Address], System.Null_Address);
   end Draw_Outline;

   Draw_Line_Bind : Runtime.Method_Cache;

   procedure Draw_Line
     (Self         : Godot.TextParagraph.TextParagraph;
      Canvas       : Godot.RID;
      Pos          : Godot.Vector2;
      Line         : Integer;
      Color_Value  : Godot.Color := Godot.Color'(1.0, 1.0, 1.0, 1.0);
      Oversampling : Float := 0.0) is
      Canvas_Argument : aliased constant Godot.RID := Canvas;
      Pos_Argument : aliased constant Godot.Vector2 := Pos;
      Line_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Line);
      Color_Value_Argument : aliased constant Godot.Color := Color_Value;
      Oversampling_Argument : aliased constant Long_Float := Long_Float (Oversampling);
   begin
      Runtime.Call (Draw_Line_Bind, "TextParagraph", "draw_line", 828033758, Runtime.Not_Null (Godot.Handle (Self)),
         [Canvas_Argument'Address, Pos_Argument'Address, Line_Argument'Address, Color_Value_Argument'Address,
         Oversampling_Argument'Address], System.Null_Address);
   end Draw_Line;

   Draw_Line_Outline_Bind : Runtime.Method_Cache;

   procedure Draw_Line_Outline
     (Self         : Godot.TextParagraph.TextParagraph;
      Canvas       : Godot.RID;
      Pos          : Godot.Vector2;
      Line         : Integer;
      Outline_Size : Integer := 1;
      Color_Value  : Godot.Color := Godot.Color'(1.0, 1.0, 1.0, 1.0);
      Oversampling : Float := 0.0) is
      Canvas_Argument : aliased constant Godot.RID := Canvas;
      Pos_Argument : aliased constant Godot.Vector2 := Pos;
      Line_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Line);
      Outline_Size_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Outline_Size);
      Color_Value_Argument : aliased constant Godot.Color := Color_Value;
      Oversampling_Argument : aliased constant Long_Float := Long_Float (Oversampling);
   begin
      Runtime.Call (Draw_Line_Outline_Bind, "TextParagraph", "draw_line_outline", 2822696703,
         Runtime.Not_Null (Godot.Handle (Self)), [Canvas_Argument'Address, Pos_Argument'Address,
         Line_Argument'Address, Outline_Size_Argument'Address, Color_Value_Argument'Address,
         Oversampling_Argument'Address], System.Null_Address);
   end Draw_Line_Outline;

   Draw_Dropcap_Bind : Runtime.Method_Cache;

   procedure Draw_Dropcap
     (Self         : Godot.TextParagraph.TextParagraph;
      Canvas       : Godot.RID;
      Pos          : Godot.Vector2;
      Color_Value  : Godot.Color := Godot.Color'(1.0, 1.0, 1.0, 1.0);
      Oversampling : Float := 0.0) is
      Canvas_Argument : aliased constant Godot.RID := Canvas;
      Pos_Argument : aliased constant Godot.Vector2 := Pos;
      Color_Value_Argument : aliased constant Godot.Color := Color_Value;
      Oversampling_Argument : aliased constant Long_Float := Long_Float (Oversampling);
   begin
      Runtime.Call (Draw_Dropcap_Bind, "TextParagraph", "draw_dropcap", 3625105422,
         Runtime.Not_Null (Godot.Handle (Self)), [Canvas_Argument'Address, Pos_Argument'Address,
         Color_Value_Argument'Address, Oversampling_Argument'Address], System.Null_Address);
   end Draw_Dropcap;

   Draw_Dropcap_Outline_Bind : Runtime.Method_Cache;

   procedure Draw_Dropcap_Outline
     (Self         : Godot.TextParagraph.TextParagraph;
      Canvas       : Godot.RID;
      Pos          : Godot.Vector2;
      Outline_Size : Integer := 1;
      Color_Value  : Godot.Color := Godot.Color'(1.0, 1.0, 1.0, 1.0);
      Oversampling : Float := 0.0) is
      Canvas_Argument : aliased constant Godot.RID := Canvas;
      Pos_Argument : aliased constant Godot.Vector2 := Pos;
      Outline_Size_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Outline_Size);
      Color_Value_Argument : aliased constant Godot.Color := Color_Value;
      Oversampling_Argument : aliased constant Long_Float := Long_Float (Oversampling);
   begin
      Runtime.Call (Draw_Dropcap_Outline_Bind, "TextParagraph", "draw_dropcap_outline", 2592177763,
         Runtime.Not_Null (Godot.Handle (Self)), [Canvas_Argument'Address, Pos_Argument'Address,
         Outline_Size_Argument'Address, Color_Value_Argument'Address, Oversampling_Argument'Address],
         System.Null_Address);
   end Draw_Dropcap_Outline;

   Hit_Test_Bind : Runtime.Method_Cache;

   function Hit_Test (Self : Godot.TextParagraph.TextParagraph; Coords : Godot.Vector2) return Integer is
      Coords_Argument : aliased constant Godot.Vector2 := Coords;
      Result : aliased Interfaces.Integer_64 := 0;
   begin
      Runtime.Call (Hit_Test_Bind, "TextParagraph", "hit_test", 3820158470, Runtime.Not_Null (Godot.Handle (Self)),
         [Coords_Argument'Address], Result'Address);
      return Integer (Result);
   end Hit_Test;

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


      procedure Register is
      begin
         Class := Registry.New_Class (Name, "TextParagraph", New_Instance'Unrestricted_Access,
           Free_Instance'Unrestricted_Access, Runs_In_Editor);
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
      Runtime.Register_Class ("TextParagraph", Godot.TextParagraph.TextParagraph'Tag, Make'Access, Counted => True);
   end Register;

begin
   Register;
end Godot.TextParagraph;
