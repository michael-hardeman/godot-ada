--  GENERATED from extension_api.json by tools/generate.py. DO NOT EDIT.
--  Regenerate with: make generate

with Godot.InputEvent;
with Godot.PopupMenu;
with Godot.Runtime;
with Godot.TextServer;
with Godot.Texture2D;
with Godot.Virtuals;
with Interfaces;
with System;
with Ada.Unchecked_Deallocation;
with System.Address_To_Access_Conversions;
with Godot.Registry;
with Godot.Virtuals.CanvasItem;
with Godot.Virtuals.Control;
with Godot.Virtuals.Node;

package body Godot.LineEdit is

   pragma Warnings (Off, "use clause for type*");
   use type Interfaces.Integer_64;
   use type Interfaces.Unsigned_8;
   pragma Warnings (On, "use clause for type*");

   function Make (Handle : System.Address; Counted : Boolean) return Godot.Wrapper'Class is
   begin
      return Result : Godot.LineEdit.LineEdit do
         Godot.Wrapper (Result).Handle := Handle;
         Godot.Wrapper (Result).Counted := Counted;
      end return;
   end Make;

   function Create return LineEdit'Class is
   begin
      return LineEdit'Class (Runtime.Construct_Object ("LineEdit", LineEdit'Tag));
   end Create;

   Has_Ime_Text_Bind : Runtime.Method_Cache;

   function Has_Ime_Text (Self : Godot.LineEdit.LineEdit) return Boolean is
      Result : aliased Interfaces.Unsigned_8 := 0;
   begin
      Runtime.Call (Has_Ime_Text_Bind, "LineEdit", "has_ime_text", 36873697, Runtime.Not_Null (Godot.Handle (Self)),
         Runtime.NO_ARGUMENTS, Result'Address);
      return Result /= 0;
   end Has_Ime_Text;

   Cancel_Ime_Bind : Runtime.Method_Cache;

   procedure Cancel_Ime (Self : Godot.LineEdit.LineEdit) is
   begin
      Runtime.Call (Cancel_Ime_Bind, "LineEdit", "cancel_ime", 3218959716, Runtime.Not_Null (Godot.Handle (Self)),
         Runtime.NO_ARGUMENTS, System.Null_Address);
   end Cancel_Ime;

   Apply_Ime_Bind : Runtime.Method_Cache;

   procedure Apply_Ime (Self : Godot.LineEdit.LineEdit) is
   begin
      Runtime.Call (Apply_Ime_Bind, "LineEdit", "apply_ime", 3218959716, Runtime.Not_Null (Godot.Handle (Self)),
         Runtime.NO_ARGUMENTS, System.Null_Address);
   end Apply_Ime;

   Set_Horizontal_Alignment_Bind : Runtime.Method_Cache;

   procedure Set_Horizontal_Alignment
     (Self      : Godot.LineEdit.LineEdit;
      Alignment : Godot.Global_Scope.HorizontalAlignment) is
      Alignment_Argument : aliased constant Interfaces.Integer_64 :=
        Godot.Global_Scope.HorizontalAlignment'Enum_Rep (Alignment);
   begin
      Runtime.Call (Set_Horizontal_Alignment_Bind, "LineEdit", "set_horizontal_alignment", 2312603777,
         Runtime.Not_Null (Godot.Handle (Self)), [Alignment_Argument'Address], System.Null_Address);
   end Set_Horizontal_Alignment;

   Get_Horizontal_Alignment_Bind : Runtime.Method_Cache;

   function Get_Horizontal_Alignment (Self : Godot.LineEdit.LineEdit) return Godot.Global_Scope.HorizontalAlignment is
      Result : aliased Interfaces.Integer_64 := 0;
   begin
      Runtime.Call (Get_Horizontal_Alignment_Bind, "LineEdit", "get_horizontal_alignment", 341400642,
         Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, Result'Address);
      return Godot.Global_Scope.HorizontalAlignment'Enum_Val (Result);
   end Get_Horizontal_Alignment;

   Edit_Bind : Runtime.Method_Cache;

   procedure Edit (Self : Godot.LineEdit.LineEdit; Hide_Focus : Boolean := False) is
      Hide_Focus_Argument : aliased constant Interfaces.Unsigned_8 := Boolean'Pos (Hide_Focus);
   begin
      Runtime.Call (Edit_Bind, "LineEdit", "edit", 107499316, Runtime.Not_Null (Godot.Handle (Self)),
         [Hide_Focus_Argument'Address], System.Null_Address);
   end Edit;

   Unedit_Bind : Runtime.Method_Cache;

   procedure Unedit (Self : Godot.LineEdit.LineEdit) is
   begin
      Runtime.Call (Unedit_Bind, "LineEdit", "unedit", 3218959716, Runtime.Not_Null (Godot.Handle (Self)),
         Runtime.NO_ARGUMENTS, System.Null_Address);
   end Unedit;

   Is_Editing_Bind : Runtime.Method_Cache;

   function Is_Editing (Self : Godot.LineEdit.LineEdit) return Boolean is
      Result : aliased Interfaces.Unsigned_8 := 0;
   begin
      Runtime.Call (Is_Editing_Bind, "LineEdit", "is_editing", 36873697, Runtime.Not_Null (Godot.Handle (Self)),
         Runtime.NO_ARGUMENTS, Result'Address);
      return Result /= 0;
   end Is_Editing;

   Set_Keep_Editing_On_Text_Submit_Bind : Runtime.Method_Cache;

   procedure Set_Keep_Editing_On_Text_Submit (Self : Godot.LineEdit.LineEdit; Enable : Boolean) is
      Enable_Argument : aliased constant Interfaces.Unsigned_8 := Boolean'Pos (Enable);
   begin
      Runtime.Call (Set_Keep_Editing_On_Text_Submit_Bind, "LineEdit", "set_keep_editing_on_text_submit", 2586408642,
         Runtime.Not_Null (Godot.Handle (Self)), [Enable_Argument'Address], System.Null_Address);
   end Set_Keep_Editing_On_Text_Submit;

   Is_Editing_Kept_On_Text_Submit_Bind : Runtime.Method_Cache;

   function Is_Editing_Kept_On_Text_Submit (Self : Godot.LineEdit.LineEdit) return Boolean is
      Result : aliased Interfaces.Unsigned_8 := 0;
   begin
      Runtime.Call (Is_Editing_Kept_On_Text_Submit_Bind, "LineEdit", "is_editing_kept_on_text_submit", 36873697,
         Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, Result'Address);
      return Result /= 0;
   end Is_Editing_Kept_On_Text_Submit;

   Clear_Bind : Runtime.Method_Cache;

   procedure Clear (Self : Godot.LineEdit.LineEdit) is
   begin
      Runtime.Call (Clear_Bind, "LineEdit", "clear", 3218959716, Runtime.Not_Null (Godot.Handle (Self)),
         Runtime.NO_ARGUMENTS, System.Null_Address);
   end Clear;

   Select_Value_Bind : Runtime.Method_Cache;

   procedure Select_Value
     (Self : Godot.LineEdit.LineEdit;
      From : Integer := 0;
      To   : Integer := -1) is
      From_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (From);
      To_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (To);
   begin
      Runtime.Call (Select_Value_Bind, "LineEdit", "select", 1328111411, Runtime.Not_Null (Godot.Handle (Self)),
         [From_Argument'Address, To_Argument'Address], System.Null_Address);
   end Select_Value;

   Select_All_Bind : Runtime.Method_Cache;

   procedure Select_All (Self : Godot.LineEdit.LineEdit) is
   begin
      Runtime.Call (Select_All_Bind, "LineEdit", "select_all", 3218959716, Runtime.Not_Null (Godot.Handle (Self)),
         Runtime.NO_ARGUMENTS, System.Null_Address);
   end Select_All;

   Deselect_Bind : Runtime.Method_Cache;

   procedure Deselect (Self : Godot.LineEdit.LineEdit) is
   begin
      Runtime.Call (Deselect_Bind, "LineEdit", "deselect", 3218959716, Runtime.Not_Null (Godot.Handle (Self)),
         Runtime.NO_ARGUMENTS, System.Null_Address);
   end Deselect;

   Has_Undo_Bind : Runtime.Method_Cache;

   function Has_Undo (Self : Godot.LineEdit.LineEdit) return Boolean is
      Result : aliased Interfaces.Unsigned_8 := 0;
   begin
      Runtime.Call (Has_Undo_Bind, "LineEdit", "has_undo", 36873697, Runtime.Not_Null (Godot.Handle (Self)),
         Runtime.NO_ARGUMENTS, Result'Address);
      return Result /= 0;
   end Has_Undo;

   Has_Redo_Bind : Runtime.Method_Cache;

   function Has_Redo (Self : Godot.LineEdit.LineEdit) return Boolean is
      Result : aliased Interfaces.Unsigned_8 := 0;
   begin
      Runtime.Call (Has_Redo_Bind, "LineEdit", "has_redo", 36873697, Runtime.Not_Null (Godot.Handle (Self)),
         Runtime.NO_ARGUMENTS, Result'Address);
      return Result /= 0;
   end Has_Redo;

   Has_Selection_Bind : Runtime.Method_Cache;

   function Has_Selection (Self : Godot.LineEdit.LineEdit) return Boolean is
      Result : aliased Interfaces.Unsigned_8 := 0;
   begin
      Runtime.Call (Has_Selection_Bind, "LineEdit", "has_selection", 36873697, Runtime.Not_Null (Godot.Handle (Self)),
         Runtime.NO_ARGUMENTS, Result'Address);
      return Result /= 0;
   end Has_Selection;

   Get_Selected_Text_Bind : Runtime.Method_Cache;

   function Get_Selected_Text (Self : Godot.LineEdit.LineEdit) return Godot.GString is
      Result : aliased Godot.GString;
   begin
      Runtime.Call (Get_Selected_Text_Bind, "LineEdit", "get_selected_text", 2841200299,
         Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, Result.Value.Native'Address);
      return Result;
   end Get_Selected_Text;

   Get_Selection_From_Column_Bind : Runtime.Method_Cache;

   function Get_Selection_From_Column (Self : Godot.LineEdit.LineEdit) return Integer is
      Result : aliased Interfaces.Integer_64 := 0;
   begin
      Runtime.Call (Get_Selection_From_Column_Bind, "LineEdit", "get_selection_from_column", 3905245786,
         Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, Result'Address);
      return Integer (Result);
   end Get_Selection_From_Column;

   Get_Selection_To_Column_Bind : Runtime.Method_Cache;

   function Get_Selection_To_Column (Self : Godot.LineEdit.LineEdit) return Integer is
      Result : aliased Interfaces.Integer_64 := 0;
   begin
      Runtime.Call (Get_Selection_To_Column_Bind, "LineEdit", "get_selection_to_column", 3905245786,
         Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, Result'Address);
      return Integer (Result);
   end Get_Selection_To_Column;

   Set_Text_Bind : Runtime.Method_Cache;

   procedure Set_Text (Self : Godot.LineEdit.LineEdit; Text : Godot.GString) is
   begin
      Runtime.Call (Set_Text_Bind, "LineEdit", "set_text", 83702148, Runtime.Not_Null (Godot.Handle (Self)),
         [Text.Value.Native'Address], System.Null_Address);
   end Set_Text;

   Get_Text_Bind : Runtime.Method_Cache;

   function Get_Text (Self : Godot.LineEdit.LineEdit) return Godot.GString is
      Result : aliased Godot.GString;
   begin
      Runtime.Call (Get_Text_Bind, "LineEdit", "get_text", 201670096, Runtime.Not_Null (Godot.Handle (Self)),
         Runtime.NO_ARGUMENTS, Result.Value.Native'Address);
      return Result;
   end Get_Text;

   Get_Draw_Control_Chars_Bind : Runtime.Method_Cache;

   function Get_Draw_Control_Chars (Self : Godot.LineEdit.LineEdit) return Boolean is
      Result : aliased Interfaces.Unsigned_8 := 0;
   begin
      Runtime.Call (Get_Draw_Control_Chars_Bind, "LineEdit", "get_draw_control_chars", 36873697,
         Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, Result'Address);
      return Result /= 0;
   end Get_Draw_Control_Chars;

   Set_Draw_Control_Chars_Bind : Runtime.Method_Cache;

   procedure Set_Draw_Control_Chars (Self : Godot.LineEdit.LineEdit; Enable : Boolean) is
      Enable_Argument : aliased constant Interfaces.Unsigned_8 := Boolean'Pos (Enable);
   begin
      Runtime.Call (Set_Draw_Control_Chars_Bind, "LineEdit", "set_draw_control_chars", 2586408642,
         Runtime.Not_Null (Godot.Handle (Self)), [Enable_Argument'Address], System.Null_Address);
   end Set_Draw_Control_Chars;

   Set_Text_Direction_Bind : Runtime.Method_Cache;

   procedure Set_Text_Direction (Self : Godot.LineEdit.LineEdit; Direction : Godot.Control.TextDirection) is
      Direction_Argument : aliased constant Interfaces.Integer_64 := Godot.Control.TextDirection'Enum_Rep (Direction);
   begin
      Runtime.Call (Set_Text_Direction_Bind, "LineEdit", "set_text_direction", 119160795,
         Runtime.Not_Null (Godot.Handle (Self)), [Direction_Argument'Address], System.Null_Address);
   end Set_Text_Direction;

   Get_Text_Direction_Bind : Runtime.Method_Cache;

   function Get_Text_Direction (Self : Godot.LineEdit.LineEdit) return Godot.Control.TextDirection is
      Result : aliased Interfaces.Integer_64 := 0;
   begin
      Runtime.Call (Get_Text_Direction_Bind, "LineEdit", "get_text_direction", 797257663,
         Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, Result'Address);
      return Godot.Control.TextDirection'Enum_Val (Result);
   end Get_Text_Direction;

   Set_Language_Bind : Runtime.Method_Cache;

   procedure Set_Language (Self : Godot.LineEdit.LineEdit; Language : Godot.GString) is
   begin
      Runtime.Call (Set_Language_Bind, "LineEdit", "set_language", 83702148, Runtime.Not_Null (Godot.Handle (Self)),
         [Language.Value.Native'Address], System.Null_Address);
   end Set_Language;

   Get_Language_Bind : Runtime.Method_Cache;

   function Get_Language (Self : Godot.LineEdit.LineEdit) return Godot.GString is
      Result : aliased Godot.GString;
   begin
      Runtime.Call (Get_Language_Bind, "LineEdit", "get_language", 201670096, Runtime.Not_Null (Godot.Handle (Self)),
         Runtime.NO_ARGUMENTS, Result.Value.Native'Address);
      return Result;
   end Get_Language;

   Set_Structured_Text_Bidi_Override_Bind : Runtime.Method_Cache;

   procedure Set_Structured_Text_Bidi_Override
     (Self   : Godot.LineEdit.LineEdit;
      Parser : Godot.TextServer.StructuredTextParser) is
      Parser_Argument : aliased constant Interfaces.Integer_64 :=
        Godot.TextServer.StructuredTextParser'Enum_Rep (Parser);
   begin
      Runtime.Call (Set_Structured_Text_Bidi_Override_Bind, "LineEdit", "set_structured_text_bidi_override", 55961453,
         Runtime.Not_Null (Godot.Handle (Self)), [Parser_Argument'Address], System.Null_Address);
   end Set_Structured_Text_Bidi_Override;

   Get_Structured_Text_Bidi_Override_Bind : Runtime.Method_Cache;

   function Get_Structured_Text_Bidi_Override
     (Self : Godot.LineEdit.LineEdit) return Godot.TextServer.StructuredTextParser is
      Result : aliased Interfaces.Integer_64 := 0;
   begin
      Runtime.Call (Get_Structured_Text_Bidi_Override_Bind, "LineEdit", "get_structured_text_bidi_override",
         3385126229, Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, Result'Address);
      return Godot.TextServer.StructuredTextParser'Enum_Val (Result);
   end Get_Structured_Text_Bidi_Override;

   Set_Structured_Text_Bidi_Override_Options_Bind : Runtime.Method_Cache;

   procedure Set_Structured_Text_Bidi_Override_Options (Self : Godot.LineEdit.LineEdit; Args : Godot.GArray) is
   begin
      Runtime.Call (Set_Structured_Text_Bidi_Override_Options_Bind, "LineEdit",
         "set_structured_text_bidi_override_options", 381264803, Runtime.Not_Null (Godot.Handle (Self)),
         [Args.Value.Native'Address], System.Null_Address);
   end Set_Structured_Text_Bidi_Override_Options;

   Get_Structured_Text_Bidi_Override_Options_Bind : Runtime.Method_Cache;

   function Get_Structured_Text_Bidi_Override_Options (Self : Godot.LineEdit.LineEdit) return Godot.GArray is
      Result : aliased Godot.GArray;
   begin
      Runtime.Call (Get_Structured_Text_Bidi_Override_Options_Bind, "LineEdit",
         "get_structured_text_bidi_override_options", 3995934104, Runtime.Not_Null (Godot.Handle (Self)),
         Runtime.NO_ARGUMENTS, Result.Value.Native'Address);
      return Result;
   end Get_Structured_Text_Bidi_Override_Options;

   Set_Placeholder_Bind : Runtime.Method_Cache;

   procedure Set_Placeholder (Self : Godot.LineEdit.LineEdit; Text : Godot.GString) is
   begin
      Runtime.Call (Set_Placeholder_Bind, "LineEdit", "set_placeholder", 83702148,
         Runtime.Not_Null (Godot.Handle (Self)), [Text.Value.Native'Address], System.Null_Address);
   end Set_Placeholder;

   Get_Placeholder_Bind : Runtime.Method_Cache;

   function Get_Placeholder (Self : Godot.LineEdit.LineEdit) return Godot.GString is
      Result : aliased Godot.GString;
   begin
      Runtime.Call (Get_Placeholder_Bind, "LineEdit", "get_placeholder", 201670096,
         Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, Result.Value.Native'Address);
      return Result;
   end Get_Placeholder;

   Set_Caret_Column_Bind : Runtime.Method_Cache;

   procedure Set_Caret_Column (Self : Godot.LineEdit.LineEdit; Position : Integer) is
      Position_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Position);
   begin
      Runtime.Call (Set_Caret_Column_Bind, "LineEdit", "set_caret_column", 1286410249,
         Runtime.Not_Null (Godot.Handle (Self)), [Position_Argument'Address], System.Null_Address);
   end Set_Caret_Column;

   Get_Caret_Column_Bind : Runtime.Method_Cache;

   function Get_Caret_Column (Self : Godot.LineEdit.LineEdit) return Integer is
      Result : aliased Interfaces.Integer_64 := 0;
   begin
      Runtime.Call (Get_Caret_Column_Bind, "LineEdit", "get_caret_column", 3905245786,
         Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, Result'Address);
      return Integer (Result);
   end Get_Caret_Column;

   Get_Next_Composite_Character_Column_Bind : Runtime.Method_Cache;

   function Get_Next_Composite_Character_Column (Self : Godot.LineEdit.LineEdit; Column : Integer) return Integer is
      Column_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Column);
      Result : aliased Interfaces.Integer_64 := 0;
   begin
      Runtime.Call (Get_Next_Composite_Character_Column_Bind, "LineEdit", "get_next_composite_character_column",
         923996154, Runtime.Not_Null (Godot.Handle (Self)), [Column_Argument'Address], Result'Address);
      return Integer (Result);
   end Get_Next_Composite_Character_Column;

   Get_Previous_Composite_Character_Column_Bind : Runtime.Method_Cache;

   function Get_Previous_Composite_Character_Column (Self : Godot.LineEdit.LineEdit; Column : Integer) return Integer is
      Column_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Column);
      Result : aliased Interfaces.Integer_64 := 0;
   begin
      Runtime.Call (Get_Previous_Composite_Character_Column_Bind, "LineEdit",
         "get_previous_composite_character_column", 923996154, Runtime.Not_Null (Godot.Handle (Self)),
         [Column_Argument'Address], Result'Address);
      return Integer (Result);
   end Get_Previous_Composite_Character_Column;

   Get_Scroll_Offset_Bind : Runtime.Method_Cache;

   function Get_Scroll_Offset (Self : Godot.LineEdit.LineEdit) return Float is
      Result : aliased Long_Float := 0.0;
   begin
      Runtime.Call (Get_Scroll_Offset_Bind, "LineEdit", "get_scroll_offset", 1740695150,
         Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, Result'Address);
      return Float (Result);
   end Get_Scroll_Offset;

   Set_Expand_To_Text_Length_Enabled_Bind : Runtime.Method_Cache;

   procedure Set_Expand_To_Text_Length_Enabled (Self : Godot.LineEdit.LineEdit; Enabled : Boolean) is
      Enabled_Argument : aliased constant Interfaces.Unsigned_8 := Boolean'Pos (Enabled);
   begin
      Runtime.Call (Set_Expand_To_Text_Length_Enabled_Bind, "LineEdit", "set_expand_to_text_length_enabled",
         2586408642, Runtime.Not_Null (Godot.Handle (Self)), [Enabled_Argument'Address], System.Null_Address);
   end Set_Expand_To_Text_Length_Enabled;

   Is_Expand_To_Text_Length_Enabled_Bind : Runtime.Method_Cache;

   function Is_Expand_To_Text_Length_Enabled (Self : Godot.LineEdit.LineEdit) return Boolean is
      Result : aliased Interfaces.Unsigned_8 := 0;
   begin
      Runtime.Call (Is_Expand_To_Text_Length_Enabled_Bind, "LineEdit", "is_expand_to_text_length_enabled", 36873697,
         Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, Result'Address);
      return Result /= 0;
   end Is_Expand_To_Text_Length_Enabled;

   Set_Caret_Blink_Enabled_Bind : Runtime.Method_Cache;

   procedure Set_Caret_Blink_Enabled (Self : Godot.LineEdit.LineEdit; Enabled : Boolean) is
      Enabled_Argument : aliased constant Interfaces.Unsigned_8 := Boolean'Pos (Enabled);
   begin
      Runtime.Call (Set_Caret_Blink_Enabled_Bind, "LineEdit", "set_caret_blink_enabled", 2586408642,
         Runtime.Not_Null (Godot.Handle (Self)), [Enabled_Argument'Address], System.Null_Address);
   end Set_Caret_Blink_Enabled;

   Is_Caret_Blink_Enabled_Bind : Runtime.Method_Cache;

   function Is_Caret_Blink_Enabled (Self : Godot.LineEdit.LineEdit) return Boolean is
      Result : aliased Interfaces.Unsigned_8 := 0;
   begin
      Runtime.Call (Is_Caret_Blink_Enabled_Bind, "LineEdit", "is_caret_blink_enabled", 36873697,
         Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, Result'Address);
      return Result /= 0;
   end Is_Caret_Blink_Enabled;

   Set_Caret_Mid_Grapheme_Enabled_Bind : Runtime.Method_Cache;

   procedure Set_Caret_Mid_Grapheme_Enabled (Self : Godot.LineEdit.LineEdit; Enabled : Boolean) is
      Enabled_Argument : aliased constant Interfaces.Unsigned_8 := Boolean'Pos (Enabled);
   begin
      Runtime.Call (Set_Caret_Mid_Grapheme_Enabled_Bind, "LineEdit", "set_caret_mid_grapheme_enabled", 2586408642,
         Runtime.Not_Null (Godot.Handle (Self)), [Enabled_Argument'Address], System.Null_Address);
   end Set_Caret_Mid_Grapheme_Enabled;

   Is_Caret_Mid_Grapheme_Enabled_Bind : Runtime.Method_Cache;

   function Is_Caret_Mid_Grapheme_Enabled (Self : Godot.LineEdit.LineEdit) return Boolean is
      Result : aliased Interfaces.Unsigned_8 := 0;
   begin
      Runtime.Call (Is_Caret_Mid_Grapheme_Enabled_Bind, "LineEdit", "is_caret_mid_grapheme_enabled", 36873697,
         Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, Result'Address);
      return Result /= 0;
   end Is_Caret_Mid_Grapheme_Enabled;

   Set_Caret_Force_Displayed_Bind : Runtime.Method_Cache;

   procedure Set_Caret_Force_Displayed (Self : Godot.LineEdit.LineEdit; Enabled : Boolean) is
      Enabled_Argument : aliased constant Interfaces.Unsigned_8 := Boolean'Pos (Enabled);
   begin
      Runtime.Call (Set_Caret_Force_Displayed_Bind, "LineEdit", "set_caret_force_displayed", 2586408642,
         Runtime.Not_Null (Godot.Handle (Self)), [Enabled_Argument'Address], System.Null_Address);
   end Set_Caret_Force_Displayed;

   Is_Caret_Force_Displayed_Bind : Runtime.Method_Cache;

   function Is_Caret_Force_Displayed (Self : Godot.LineEdit.LineEdit) return Boolean is
      Result : aliased Interfaces.Unsigned_8 := 0;
   begin
      Runtime.Call (Is_Caret_Force_Displayed_Bind, "LineEdit", "is_caret_force_displayed", 36873697,
         Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, Result'Address);
      return Result /= 0;
   end Is_Caret_Force_Displayed;

   Set_Caret_Blink_Interval_Bind : Runtime.Method_Cache;

   procedure Set_Caret_Blink_Interval (Self : Godot.LineEdit.LineEdit; Interval : Float) is
      Interval_Argument : aliased constant Long_Float := Long_Float (Interval);
   begin
      Runtime.Call (Set_Caret_Blink_Interval_Bind, "LineEdit", "set_caret_blink_interval", 373806689,
         Runtime.Not_Null (Godot.Handle (Self)), [Interval_Argument'Address], System.Null_Address);
   end Set_Caret_Blink_Interval;

   Get_Caret_Blink_Interval_Bind : Runtime.Method_Cache;

   function Get_Caret_Blink_Interval (Self : Godot.LineEdit.LineEdit) return Float is
      Result : aliased Long_Float := 0.0;
   begin
      Runtime.Call (Get_Caret_Blink_Interval_Bind, "LineEdit", "get_caret_blink_interval", 1740695150,
         Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, Result'Address);
      return Float (Result);
   end Get_Caret_Blink_Interval;

   Set_Max_Length_Bind : Runtime.Method_Cache;

   procedure Set_Max_Length (Self : Godot.LineEdit.LineEdit; Chars : Integer) is
      Chars_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Chars);
   begin
      Runtime.Call (Set_Max_Length_Bind, "LineEdit", "set_max_length", 1286410249,
         Runtime.Not_Null (Godot.Handle (Self)), [Chars_Argument'Address], System.Null_Address);
   end Set_Max_Length;

   Get_Max_Length_Bind : Runtime.Method_Cache;

   function Get_Max_Length (Self : Godot.LineEdit.LineEdit) return Integer is
      Result : aliased Interfaces.Integer_64 := 0;
   begin
      Runtime.Call (Get_Max_Length_Bind, "LineEdit", "get_max_length", 3905245786,
         Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, Result'Address);
      return Integer (Result);
   end Get_Max_Length;

   Insert_Text_At_Caret_Bind : Runtime.Method_Cache;

   procedure Insert_Text_At_Caret (Self : Godot.LineEdit.LineEdit; Text : Godot.GString) is
   begin
      Runtime.Call (Insert_Text_At_Caret_Bind, "LineEdit", "insert_text_at_caret", 83702148,
         Runtime.Not_Null (Godot.Handle (Self)), [Text.Value.Native'Address], System.Null_Address);
   end Insert_Text_At_Caret;

   Delete_Char_At_Caret_Bind : Runtime.Method_Cache;

   procedure Delete_Char_At_Caret (Self : Godot.LineEdit.LineEdit) is
   begin
      Runtime.Call (Delete_Char_At_Caret_Bind, "LineEdit", "delete_char_at_caret", 3218959716,
         Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, System.Null_Address);
   end Delete_Char_At_Caret;

   Delete_Text_Bind : Runtime.Method_Cache;

   procedure Delete_Text
     (Self        : Godot.LineEdit.LineEdit;
      From_Column : Integer;
      To_Column   : Integer) is
      From_Column_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (From_Column);
      To_Column_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (To_Column);
   begin
      Runtime.Call (Delete_Text_Bind, "LineEdit", "delete_text", 3937882851, Runtime.Not_Null (Godot.Handle (Self)),
         [From_Column_Argument'Address, To_Column_Argument'Address], System.Null_Address);
   end Delete_Text;

   Set_Editable_Bind : Runtime.Method_Cache;

   procedure Set_Editable (Self : Godot.LineEdit.LineEdit; Enabled : Boolean) is
      Enabled_Argument : aliased constant Interfaces.Unsigned_8 := Boolean'Pos (Enabled);
   begin
      Runtime.Call (Set_Editable_Bind, "LineEdit", "set_editable", 2586408642, Runtime.Not_Null (Godot.Handle (Self)),
         [Enabled_Argument'Address], System.Null_Address);
   end Set_Editable;

   Is_Editable_Bind : Runtime.Method_Cache;

   function Is_Editable (Self : Godot.LineEdit.LineEdit) return Boolean is
      Result : aliased Interfaces.Unsigned_8 := 0;
   begin
      Runtime.Call (Is_Editable_Bind, "LineEdit", "is_editable", 36873697, Runtime.Not_Null (Godot.Handle (Self)),
         Runtime.NO_ARGUMENTS, Result'Address);
      return Result /= 0;
   end Is_Editable;

   Set_Secret_Bind : Runtime.Method_Cache;

   procedure Set_Secret (Self : Godot.LineEdit.LineEdit; Enabled : Boolean) is
      Enabled_Argument : aliased constant Interfaces.Unsigned_8 := Boolean'Pos (Enabled);
   begin
      Runtime.Call (Set_Secret_Bind, "LineEdit", "set_secret", 2586408642, Runtime.Not_Null (Godot.Handle (Self)),
         [Enabled_Argument'Address], System.Null_Address);
   end Set_Secret;

   Is_Secret_Bind : Runtime.Method_Cache;

   function Is_Secret (Self : Godot.LineEdit.LineEdit) return Boolean is
      Result : aliased Interfaces.Unsigned_8 := 0;
   begin
      Runtime.Call (Is_Secret_Bind, "LineEdit", "is_secret", 36873697, Runtime.Not_Null (Godot.Handle (Self)),
         Runtime.NO_ARGUMENTS, Result'Address);
      return Result /= 0;
   end Is_Secret;

   Set_Secret_Character_Bind : Runtime.Method_Cache;

   procedure Set_Secret_Character (Self : Godot.LineEdit.LineEdit; Character : Godot.GString) is
   begin
      Runtime.Call (Set_Secret_Character_Bind, "LineEdit", "set_secret_character", 83702148,
         Runtime.Not_Null (Godot.Handle (Self)), [Character.Value.Native'Address], System.Null_Address);
   end Set_Secret_Character;

   Get_Secret_Character_Bind : Runtime.Method_Cache;

   function Get_Secret_Character (Self : Godot.LineEdit.LineEdit) return Godot.GString is
      Result : aliased Godot.GString;
   begin
      Runtime.Call (Get_Secret_Character_Bind, "LineEdit", "get_secret_character", 201670096,
         Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, Result.Value.Native'Address);
      return Result;
   end Get_Secret_Character;

   Menu_Option_Bind : Runtime.Method_Cache;

   procedure Menu_Option (Self : Godot.LineEdit.LineEdit; Option : Integer) is
      Option_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Option);
   begin
      Runtime.Call (Menu_Option_Bind, "LineEdit", "menu_option", 1286410249, Runtime.Not_Null (Godot.Handle (Self)),
         [Option_Argument'Address], System.Null_Address);
   end Menu_Option;

   Get_Menu_Bind : Runtime.Method_Cache;

   function Get_Menu (Self : Godot.LineEdit.LineEdit) return Godot.PopupMenu.PopupMenu'Class is
      Result : aliased System.Address := System.Null_Address;
   begin
      Runtime.Call (Get_Menu_Bind, "LineEdit", "get_menu", 229722558, Runtime.Not_Null (Godot.Handle (Self)),
         Runtime.NO_ARGUMENTS, Result'Address);
      return Godot.PopupMenu.PopupMenu'Class (Runtime.Wrap (Result, Godot.PopupMenu.PopupMenu'Tag, Owned => False));
   end Get_Menu;

   Is_Menu_Visible_Bind : Runtime.Method_Cache;

   function Is_Menu_Visible (Self : Godot.LineEdit.LineEdit) return Boolean is
      Result : aliased Interfaces.Unsigned_8 := 0;
   begin
      Runtime.Call (Is_Menu_Visible_Bind, "LineEdit", "is_menu_visible", 36873697,
         Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, Result'Address);
      return Result /= 0;
   end Is_Menu_Visible;

   Set_Context_Menu_Enabled_Bind : Runtime.Method_Cache;

   procedure Set_Context_Menu_Enabled (Self : Godot.LineEdit.LineEdit; Enable : Boolean) is
      Enable_Argument : aliased constant Interfaces.Unsigned_8 := Boolean'Pos (Enable);
   begin
      Runtime.Call (Set_Context_Menu_Enabled_Bind, "LineEdit", "set_context_menu_enabled", 2586408642,
         Runtime.Not_Null (Godot.Handle (Self)), [Enable_Argument'Address], System.Null_Address);
   end Set_Context_Menu_Enabled;

   Is_Context_Menu_Enabled_Bind : Runtime.Method_Cache;

   function Is_Context_Menu_Enabled (Self : Godot.LineEdit.LineEdit) return Boolean is
      Result : aliased Interfaces.Unsigned_8 := 0;
   begin
      Runtime.Call (Is_Context_Menu_Enabled_Bind, "LineEdit", "is_context_menu_enabled", 2240911060,
         Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, Result'Address);
      return Result /= 0;
   end Is_Context_Menu_Enabled;

   Set_Emoji_Menu_Enabled_Bind : Runtime.Method_Cache;

   procedure Set_Emoji_Menu_Enabled (Self : Godot.LineEdit.LineEdit; Enable : Boolean) is
      Enable_Argument : aliased constant Interfaces.Unsigned_8 := Boolean'Pos (Enable);
   begin
      Runtime.Call (Set_Emoji_Menu_Enabled_Bind, "LineEdit", "set_emoji_menu_enabled", 2586408642,
         Runtime.Not_Null (Godot.Handle (Self)), [Enable_Argument'Address], System.Null_Address);
   end Set_Emoji_Menu_Enabled;

   Is_Emoji_Menu_Enabled_Bind : Runtime.Method_Cache;

   function Is_Emoji_Menu_Enabled (Self : Godot.LineEdit.LineEdit) return Boolean is
      Result : aliased Interfaces.Unsigned_8 := 0;
   begin
      Runtime.Call (Is_Emoji_Menu_Enabled_Bind, "LineEdit", "is_emoji_menu_enabled", 36873697,
         Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, Result'Address);
      return Result /= 0;
   end Is_Emoji_Menu_Enabled;

   Set_Backspace_Deletes_Composite_Character_Enabled_Bind : Runtime.Method_Cache;

   procedure Set_Backspace_Deletes_Composite_Character_Enabled (Self : Godot.LineEdit.LineEdit; Enable : Boolean) is
      Enable_Argument : aliased constant Interfaces.Unsigned_8 := Boolean'Pos (Enable);
   begin
      Runtime.Call (Set_Backspace_Deletes_Composite_Character_Enabled_Bind, "LineEdit",
         "set_backspace_deletes_composite_character_enabled", 2586408642, Runtime.Not_Null (Godot.Handle (Self)),
         [Enable_Argument'Address], System.Null_Address);
   end Set_Backspace_Deletes_Composite_Character_Enabled;

   Is_Backspace_Deletes_Composite_Character_Enabled_Bind : Runtime.Method_Cache;

   function Is_Backspace_Deletes_Composite_Character_Enabled (Self : Godot.LineEdit.LineEdit) return Boolean is
      Result : aliased Interfaces.Unsigned_8 := 0;
   begin
      Runtime.Call (Is_Backspace_Deletes_Composite_Character_Enabled_Bind, "LineEdit",
         "is_backspace_deletes_composite_character_enabled", 36873697, Runtime.Not_Null (Godot.Handle (Self)),
         Runtime.NO_ARGUMENTS, Result'Address);
      return Result /= 0;
   end Is_Backspace_Deletes_Composite_Character_Enabled;

   Set_Virtual_Keyboard_Enabled_Bind : Runtime.Method_Cache;

   procedure Set_Virtual_Keyboard_Enabled (Self : Godot.LineEdit.LineEdit; Enable : Boolean) is
      Enable_Argument : aliased constant Interfaces.Unsigned_8 := Boolean'Pos (Enable);
   begin
      Runtime.Call (Set_Virtual_Keyboard_Enabled_Bind, "LineEdit", "set_virtual_keyboard_enabled", 2586408642,
         Runtime.Not_Null (Godot.Handle (Self)), [Enable_Argument'Address], System.Null_Address);
   end Set_Virtual_Keyboard_Enabled;

   Is_Virtual_Keyboard_Enabled_Bind : Runtime.Method_Cache;

   function Is_Virtual_Keyboard_Enabled (Self : Godot.LineEdit.LineEdit) return Boolean is
      Result : aliased Interfaces.Unsigned_8 := 0;
   begin
      Runtime.Call (Is_Virtual_Keyboard_Enabled_Bind, "LineEdit", "is_virtual_keyboard_enabled", 36873697,
         Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, Result'Address);
      return Result /= 0;
   end Is_Virtual_Keyboard_Enabled;

   Set_Virtual_Keyboard_Show_On_Focus_Bind : Runtime.Method_Cache;

   procedure Set_Virtual_Keyboard_Show_On_Focus (Self : Godot.LineEdit.LineEdit; Show_On_Focus : Boolean) is
      Show_On_Focus_Argument : aliased constant Interfaces.Unsigned_8 := Boolean'Pos (Show_On_Focus);
   begin
      Runtime.Call (Set_Virtual_Keyboard_Show_On_Focus_Bind, "LineEdit", "set_virtual_keyboard_show_on_focus",
         2586408642, Runtime.Not_Null (Godot.Handle (Self)), [Show_On_Focus_Argument'Address], System.Null_Address);
   end Set_Virtual_Keyboard_Show_On_Focus;

   Get_Virtual_Keyboard_Show_On_Focus_Bind : Runtime.Method_Cache;

   function Get_Virtual_Keyboard_Show_On_Focus (Self : Godot.LineEdit.LineEdit) return Boolean is
      Result : aliased Interfaces.Unsigned_8 := 0;
   begin
      Runtime.Call (Get_Virtual_Keyboard_Show_On_Focus_Bind, "LineEdit", "get_virtual_keyboard_show_on_focus",
         36873697, Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, Result'Address);
      return Result /= 0;
   end Get_Virtual_Keyboard_Show_On_Focus;

   Set_Virtual_Keyboard_Type_Bind : Runtime.Method_Cache;

   procedure Set_Virtual_Keyboard_Type
     (Self       : Godot.LineEdit.LineEdit;
      Type_Value : Godot.LineEdit.VirtualKeyboardType) is
      Type_Value_Argument : aliased constant Interfaces.Integer_64 :=
        Godot.LineEdit.VirtualKeyboardType'Enum_Rep (Type_Value);
   begin
      Runtime.Call (Set_Virtual_Keyboard_Type_Bind, "LineEdit", "set_virtual_keyboard_type", 2696893573,
         Runtime.Not_Null (Godot.Handle (Self)), [Type_Value_Argument'Address], System.Null_Address);
   end Set_Virtual_Keyboard_Type;

   Get_Virtual_Keyboard_Type_Bind : Runtime.Method_Cache;

   function Get_Virtual_Keyboard_Type (Self : Godot.LineEdit.LineEdit) return Godot.LineEdit.VirtualKeyboardType is
      Result : aliased Interfaces.Integer_64 := 0;
   begin
      Runtime.Call (Get_Virtual_Keyboard_Type_Bind, "LineEdit", "get_virtual_keyboard_type", 1928699316,
         Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, Result'Address);
      return Godot.LineEdit.VirtualKeyboardType'Enum_Val (Result);
   end Get_Virtual_Keyboard_Type;

   Set_Clear_Button_Enabled_Bind : Runtime.Method_Cache;

   procedure Set_Clear_Button_Enabled (Self : Godot.LineEdit.LineEdit; Enable : Boolean) is
      Enable_Argument : aliased constant Interfaces.Unsigned_8 := Boolean'Pos (Enable);
   begin
      Runtime.Call (Set_Clear_Button_Enabled_Bind, "LineEdit", "set_clear_button_enabled", 2586408642,
         Runtime.Not_Null (Godot.Handle (Self)), [Enable_Argument'Address], System.Null_Address);
   end Set_Clear_Button_Enabled;

   Is_Clear_Button_Enabled_Bind : Runtime.Method_Cache;

   function Is_Clear_Button_Enabled (Self : Godot.LineEdit.LineEdit) return Boolean is
      Result : aliased Interfaces.Unsigned_8 := 0;
   begin
      Runtime.Call (Is_Clear_Button_Enabled_Bind, "LineEdit", "is_clear_button_enabled", 36873697,
         Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, Result'Address);
      return Result /= 0;
   end Is_Clear_Button_Enabled;

   Set_Shortcut_Keys_Enabled_Bind : Runtime.Method_Cache;

   procedure Set_Shortcut_Keys_Enabled (Self : Godot.LineEdit.LineEdit; Enable : Boolean) is
      Enable_Argument : aliased constant Interfaces.Unsigned_8 := Boolean'Pos (Enable);
   begin
      Runtime.Call (Set_Shortcut_Keys_Enabled_Bind, "LineEdit", "set_shortcut_keys_enabled", 2586408642,
         Runtime.Not_Null (Godot.Handle (Self)), [Enable_Argument'Address], System.Null_Address);
   end Set_Shortcut_Keys_Enabled;

   Is_Shortcut_Keys_Enabled_Bind : Runtime.Method_Cache;

   function Is_Shortcut_Keys_Enabled (Self : Godot.LineEdit.LineEdit) return Boolean is
      Result : aliased Interfaces.Unsigned_8 := 0;
   begin
      Runtime.Call (Is_Shortcut_Keys_Enabled_Bind, "LineEdit", "is_shortcut_keys_enabled", 36873697,
         Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, Result'Address);
      return Result /= 0;
   end Is_Shortcut_Keys_Enabled;

   Set_Middle_Mouse_Paste_Enabled_Bind : Runtime.Method_Cache;

   procedure Set_Middle_Mouse_Paste_Enabled (Self : Godot.LineEdit.LineEdit; Enable : Boolean) is
      Enable_Argument : aliased constant Interfaces.Unsigned_8 := Boolean'Pos (Enable);
   begin
      Runtime.Call (Set_Middle_Mouse_Paste_Enabled_Bind, "LineEdit", "set_middle_mouse_paste_enabled", 2586408642,
         Runtime.Not_Null (Godot.Handle (Self)), [Enable_Argument'Address], System.Null_Address);
   end Set_Middle_Mouse_Paste_Enabled;

   Is_Middle_Mouse_Paste_Enabled_Bind : Runtime.Method_Cache;

   function Is_Middle_Mouse_Paste_Enabled (Self : Godot.LineEdit.LineEdit) return Boolean is
      Result : aliased Interfaces.Unsigned_8 := 0;
   begin
      Runtime.Call (Is_Middle_Mouse_Paste_Enabled_Bind, "LineEdit", "is_middle_mouse_paste_enabled", 36873697,
         Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, Result'Address);
      return Result /= 0;
   end Is_Middle_Mouse_Paste_Enabled;

   Set_Selecting_Enabled_Bind : Runtime.Method_Cache;

   procedure Set_Selecting_Enabled (Self : Godot.LineEdit.LineEdit; Enable : Boolean) is
      Enable_Argument : aliased constant Interfaces.Unsigned_8 := Boolean'Pos (Enable);
   begin
      Runtime.Call (Set_Selecting_Enabled_Bind, "LineEdit", "set_selecting_enabled", 2586408642,
         Runtime.Not_Null (Godot.Handle (Self)), [Enable_Argument'Address], System.Null_Address);
   end Set_Selecting_Enabled;

   Is_Selecting_Enabled_Bind : Runtime.Method_Cache;

   function Is_Selecting_Enabled (Self : Godot.LineEdit.LineEdit) return Boolean is
      Result : aliased Interfaces.Unsigned_8 := 0;
   begin
      Runtime.Call (Is_Selecting_Enabled_Bind, "LineEdit", "is_selecting_enabled", 36873697,
         Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, Result'Address);
      return Result /= 0;
   end Is_Selecting_Enabled;

   Set_Deselect_On_Focus_Loss_Enabled_Bind : Runtime.Method_Cache;

   procedure Set_Deselect_On_Focus_Loss_Enabled (Self : Godot.LineEdit.LineEdit; Enable : Boolean) is
      Enable_Argument : aliased constant Interfaces.Unsigned_8 := Boolean'Pos (Enable);
   begin
      Runtime.Call (Set_Deselect_On_Focus_Loss_Enabled_Bind, "LineEdit", "set_deselect_on_focus_loss_enabled",
         2586408642, Runtime.Not_Null (Godot.Handle (Self)), [Enable_Argument'Address], System.Null_Address);
   end Set_Deselect_On_Focus_Loss_Enabled;

   Is_Deselect_On_Focus_Loss_Enabled_Bind : Runtime.Method_Cache;

   function Is_Deselect_On_Focus_Loss_Enabled (Self : Godot.LineEdit.LineEdit) return Boolean is
      Result : aliased Interfaces.Unsigned_8 := 0;
   begin
      Runtime.Call (Is_Deselect_On_Focus_Loss_Enabled_Bind, "LineEdit", "is_deselect_on_focus_loss_enabled", 36873697,
         Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, Result'Address);
      return Result /= 0;
   end Is_Deselect_On_Focus_Loss_Enabled;

   Set_Drag_And_Drop_Selection_Enabled_Bind : Runtime.Method_Cache;

   procedure Set_Drag_And_Drop_Selection_Enabled (Self : Godot.LineEdit.LineEdit; Enable : Boolean) is
      Enable_Argument : aliased constant Interfaces.Unsigned_8 := Boolean'Pos (Enable);
   begin
      Runtime.Call (Set_Drag_And_Drop_Selection_Enabled_Bind, "LineEdit", "set_drag_and_drop_selection_enabled",
         2586408642, Runtime.Not_Null (Godot.Handle (Self)), [Enable_Argument'Address], System.Null_Address);
   end Set_Drag_And_Drop_Selection_Enabled;

   Is_Drag_And_Drop_Selection_Enabled_Bind : Runtime.Method_Cache;

   function Is_Drag_And_Drop_Selection_Enabled (Self : Godot.LineEdit.LineEdit) return Boolean is
      Result : aliased Interfaces.Unsigned_8 := 0;
   begin
      Runtime.Call (Is_Drag_And_Drop_Selection_Enabled_Bind, "LineEdit", "is_drag_and_drop_selection_enabled",
         36873697, Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, Result'Address);
      return Result /= 0;
   end Is_Drag_And_Drop_Selection_Enabled;

   Set_Right_Icon_Bind : Runtime.Method_Cache;

   procedure Set_Right_Icon (Self : Godot.LineEdit.LineEdit; Icon : Godot.Texture2D.Texture2D'Class) is
      Icon_Argument : aliased constant System.Address := Godot.Handle (Icon);
   begin
      Runtime.Call (Set_Right_Icon_Bind, "LineEdit", "set_right_icon", 4051416890,
         Runtime.Not_Null (Godot.Handle (Self)), [Icon_Argument'Address], System.Null_Address);
   end Set_Right_Icon;

   Get_Right_Icon_Bind : Runtime.Method_Cache;

   function Get_Right_Icon (Self : Godot.LineEdit.LineEdit) return Godot.Texture2D.Texture2D'Class is
      Result : aliased System.Address := System.Null_Address;
   begin
      Runtime.Call (Get_Right_Icon_Bind, "LineEdit", "get_right_icon", 255860311,
         Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, Result'Address);
      return Godot.Texture2D.Texture2D'Class (Runtime.Wrap (Result, Godot.Texture2D.Texture2D'Tag, Owned => True));
   end Get_Right_Icon;

   Set_Icon_Expand_Mode_Bind : Runtime.Method_Cache;

   procedure Set_Icon_Expand_Mode (Self : Godot.LineEdit.LineEdit; Mode : Godot.LineEdit.ExpandMode) is
      Mode_Argument : aliased constant Interfaces.Integer_64 := Godot.LineEdit.ExpandMode'Enum_Rep (Mode);
   begin
      Runtime.Call (Set_Icon_Expand_Mode_Bind, "LineEdit", "set_icon_expand_mode", 3019903192,
         Runtime.Not_Null (Godot.Handle (Self)), [Mode_Argument'Address], System.Null_Address);
   end Set_Icon_Expand_Mode;

   Get_Icon_Expand_Mode_Bind : Runtime.Method_Cache;

   function Get_Icon_Expand_Mode (Self : Godot.LineEdit.LineEdit) return Godot.LineEdit.ExpandMode is
      Result : aliased Interfaces.Integer_64 := 0;
   begin
      Runtime.Call (Get_Icon_Expand_Mode_Bind, "LineEdit", "get_icon_expand_mode", 3273584435,
         Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, Result'Address);
      return Godot.LineEdit.ExpandMode'Enum_Val (Result);
   end Get_Icon_Expand_Mode;

   Set_Right_Icon_Scale_Bind : Runtime.Method_Cache;

   procedure Set_Right_Icon_Scale (Self : Godot.LineEdit.LineEdit; Scale : Float) is
      Scale_Argument : aliased constant Long_Float := Long_Float (Scale);
   begin
      Runtime.Call (Set_Right_Icon_Scale_Bind, "LineEdit", "set_right_icon_scale", 373806689,
         Runtime.Not_Null (Godot.Handle (Self)), [Scale_Argument'Address], System.Null_Address);
   end Set_Right_Icon_Scale;

   Get_Right_Icon_Scale_Bind : Runtime.Method_Cache;

   function Get_Right_Icon_Scale (Self : Godot.LineEdit.LineEdit) return Float is
      Result : aliased Long_Float := 0.0;
   begin
      Runtime.Call (Get_Right_Icon_Scale_Bind, "LineEdit", "get_right_icon_scale", 1740695150,
         Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, Result'Address);
      return Float (Result);
   end Get_Right_Icon_Scale;

   Set_Flat_Bind : Runtime.Method_Cache;

   procedure Set_Flat (Self : Godot.LineEdit.LineEdit; Enabled : Boolean) is
      Enabled_Argument : aliased constant Interfaces.Unsigned_8 := Boolean'Pos (Enabled);
   begin
      Runtime.Call (Set_Flat_Bind, "LineEdit", "set_flat", 2586408642, Runtime.Not_Null (Godot.Handle (Self)),
         [Enabled_Argument'Address], System.Null_Address);
   end Set_Flat;

   Is_Flat_Bind : Runtime.Method_Cache;

   function Is_Flat (Self : Godot.LineEdit.LineEdit) return Boolean is
      Result : aliased Interfaces.Unsigned_8 := 0;
   begin
      Runtime.Call (Is_Flat_Bind, "LineEdit", "is_flat", 36873697, Runtime.Not_Null (Godot.Handle (Self)),
         Runtime.NO_ARGUMENTS, Result'Address);
      return Result /= 0;
   end Is_Flat;

   Set_Select_All_On_Focus_Bind : Runtime.Method_Cache;

   procedure Set_Select_All_On_Focus (Self : Godot.LineEdit.LineEdit; Enabled : Boolean) is
      Enabled_Argument : aliased constant Interfaces.Unsigned_8 := Boolean'Pos (Enabled);
   begin
      Runtime.Call (Set_Select_All_On_Focus_Bind, "LineEdit", "set_select_all_on_focus", 2586408642,
         Runtime.Not_Null (Godot.Handle (Self)), [Enabled_Argument'Address], System.Null_Address);
   end Set_Select_All_On_Focus;

   Is_Select_All_On_Focus_Bind : Runtime.Method_Cache;

   function Is_Select_All_On_Focus (Self : Godot.LineEdit.LineEdit) return Boolean is
      Result : aliased Interfaces.Unsigned_8 := 0;
   begin
      Runtime.Call (Is_Select_All_On_Focus_Bind, "LineEdit", "is_select_all_on_focus", 36873697,
         Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, Result'Address);
      return Result /= 0;
   end Is_Select_All_On_Focus;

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
         Class := Registry.New_Class (Name, "LineEdit", New_Instance'Unrestricted_Access,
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
      Runtime.Register_Class ("LineEdit", Godot.LineEdit.LineEdit'Tag, Make'Access, Counted => False);
   end Register;

begin
   Register;
end Godot.LineEdit;
