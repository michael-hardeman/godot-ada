--  GENERATED from extension_api.json by tools/generate.py. DO NOT EDIT.
--  Regenerate with: make generate

with Godot.HScrollBar;
with Godot.InputEvent;
with Godot.PopupMenu;
with Godot.Runtime;
with Godot.SyntaxHighlighter;
with Godot.TextServer;
with Godot.Texture2D;
with Godot.VScrollBar;
with Godot.Virtuals;
with System;
with Ada.Unchecked_Deallocation;
with System.Address_To_Access_Conversions;
with Godot.Registry;
with Godot.Virtuals.CanvasItem;
with Godot.Virtuals.Control;
with Godot.Virtuals.Node;
with Godot.Virtuals.TextEdit;

package body Godot.TextEdit is

   pragma Warnings (Off, "use clause for type*");
   use type Interfaces.Integer_64;
   use type Interfaces.Unsigned_8;
   pragma Warnings (On, "use clause for type*");

   function Make (Handle : System.Address; Counted : Boolean) return Godot.Wrapper'Class is
   begin
      return Result : Godot.TextEdit.TextEdit do
         Godot.Wrapper (Result).Handle := Handle;
         Godot.Wrapper (Result).Counted := Counted;
      end return;
   end Make;

   function Create return TextEdit'Class is
   begin
      return TextEdit'Class (Runtime.Construct_Object ("TextEdit", TextEdit'Tag));
   end Create;

   Has_Ime_Text_Bind : Runtime.Method_Cache;

   function Has_Ime_Text (Self : Godot.TextEdit.TextEdit) return Boolean is
      Result : aliased Interfaces.Unsigned_8 := 0;
   begin
      Runtime.Call (Has_Ime_Text_Bind, "TextEdit", "has_ime_text", 36873697, Runtime.Not_Null (Godot.Handle (Self)),
         Runtime.NO_ARGUMENTS, Result'Address);
      return Result /= 0;
   end Has_Ime_Text;

   Cancel_Ime_Bind : Runtime.Method_Cache;

   procedure Cancel_Ime (Self : Godot.TextEdit.TextEdit) is
   begin
      Runtime.Call (Cancel_Ime_Bind, "TextEdit", "cancel_ime", 3218959716, Runtime.Not_Null (Godot.Handle (Self)),
         Runtime.NO_ARGUMENTS, System.Null_Address);
   end Cancel_Ime;

   Apply_Ime_Bind : Runtime.Method_Cache;

   procedure Apply_Ime (Self : Godot.TextEdit.TextEdit) is
   begin
      Runtime.Call (Apply_Ime_Bind, "TextEdit", "apply_ime", 3218959716, Runtime.Not_Null (Godot.Handle (Self)),
         Runtime.NO_ARGUMENTS, System.Null_Address);
   end Apply_Ime;

   Set_Editable_Bind : Runtime.Method_Cache;

   procedure Set_Editable (Self : Godot.TextEdit.TextEdit; Enabled : Boolean) is
      Enabled_Argument : aliased constant Interfaces.Unsigned_8 := Boolean'Pos (Enabled);
   begin
      Runtime.Call (Set_Editable_Bind, "TextEdit", "set_editable", 2586408642, Runtime.Not_Null (Godot.Handle (Self)),
         [Enabled_Argument'Address], System.Null_Address);
   end Set_Editable;

   Is_Editable_Bind : Runtime.Method_Cache;

   function Is_Editable (Self : Godot.TextEdit.TextEdit) return Boolean is
      Result : aliased Interfaces.Unsigned_8 := 0;
   begin
      Runtime.Call (Is_Editable_Bind, "TextEdit", "is_editable", 36873697, Runtime.Not_Null (Godot.Handle (Self)),
         Runtime.NO_ARGUMENTS, Result'Address);
      return Result /= 0;
   end Is_Editable;

   Set_Text_Direction_Bind : Runtime.Method_Cache;

   procedure Set_Text_Direction (Self : Godot.TextEdit.TextEdit; Direction : Godot.Control.TextDirection) is
      Direction_Argument : aliased constant Interfaces.Integer_64 := Godot.Control.TextDirection'Enum_Rep (Direction);
   begin
      Runtime.Call (Set_Text_Direction_Bind, "TextEdit", "set_text_direction", 119160795,
         Runtime.Not_Null (Godot.Handle (Self)), [Direction_Argument'Address], System.Null_Address);
   end Set_Text_Direction;

   Get_Text_Direction_Bind : Runtime.Method_Cache;

   function Get_Text_Direction (Self : Godot.TextEdit.TextEdit) return Godot.Control.TextDirection is
      Result : aliased Interfaces.Integer_64 := 0;
   begin
      Runtime.Call (Get_Text_Direction_Bind, "TextEdit", "get_text_direction", 797257663,
         Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, Result'Address);
      return Godot.Control.TextDirection'Enum_Val (Result);
   end Get_Text_Direction;

   Set_Language_Bind : Runtime.Method_Cache;

   procedure Set_Language (Self : Godot.TextEdit.TextEdit; Language : Godot.GString) is
   begin
      Runtime.Call (Set_Language_Bind, "TextEdit", "set_language", 83702148, Runtime.Not_Null (Godot.Handle (Self)),
         [Language.Value.Native'Address], System.Null_Address);
   end Set_Language;

   Get_Language_Bind : Runtime.Method_Cache;

   function Get_Language (Self : Godot.TextEdit.TextEdit) return Godot.GString is
      Result : aliased Godot.GString;
   begin
      Runtime.Call (Get_Language_Bind, "TextEdit", "get_language", 201670096, Runtime.Not_Null (Godot.Handle (Self)),
         Runtime.NO_ARGUMENTS, Result.Value.Native'Address);
      return Result;
   end Get_Language;

   Set_Structured_Text_Bidi_Override_Bind : Runtime.Method_Cache;

   procedure Set_Structured_Text_Bidi_Override
     (Self   : Godot.TextEdit.TextEdit;
      Parser : Godot.TextServer.StructuredTextParser) is
      Parser_Argument : aliased constant Interfaces.Integer_64 :=
        Godot.TextServer.StructuredTextParser'Enum_Rep (Parser);
   begin
      Runtime.Call (Set_Structured_Text_Bidi_Override_Bind, "TextEdit", "set_structured_text_bidi_override", 55961453,
         Runtime.Not_Null (Godot.Handle (Self)), [Parser_Argument'Address], System.Null_Address);
   end Set_Structured_Text_Bidi_Override;

   Get_Structured_Text_Bidi_Override_Bind : Runtime.Method_Cache;

   function Get_Structured_Text_Bidi_Override
     (Self : Godot.TextEdit.TextEdit) return Godot.TextServer.StructuredTextParser is
      Result : aliased Interfaces.Integer_64 := 0;
   begin
      Runtime.Call (Get_Structured_Text_Bidi_Override_Bind, "TextEdit", "get_structured_text_bidi_override",
         3385126229, Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, Result'Address);
      return Godot.TextServer.StructuredTextParser'Enum_Val (Result);
   end Get_Structured_Text_Bidi_Override;

   Set_Structured_Text_Bidi_Override_Options_Bind : Runtime.Method_Cache;

   procedure Set_Structured_Text_Bidi_Override_Options (Self : Godot.TextEdit.TextEdit; Args : Godot.GArray) is
   begin
      Runtime.Call (Set_Structured_Text_Bidi_Override_Options_Bind, "TextEdit",
         "set_structured_text_bidi_override_options", 381264803, Runtime.Not_Null (Godot.Handle (Self)),
         [Args.Value.Native'Address], System.Null_Address);
   end Set_Structured_Text_Bidi_Override_Options;

   Get_Structured_Text_Bidi_Override_Options_Bind : Runtime.Method_Cache;

   function Get_Structured_Text_Bidi_Override_Options (Self : Godot.TextEdit.TextEdit) return Godot.GArray is
      Result : aliased Godot.GArray;
   begin
      Runtime.Call (Get_Structured_Text_Bidi_Override_Options_Bind, "TextEdit",
         "get_structured_text_bidi_override_options", 3995934104, Runtime.Not_Null (Godot.Handle (Self)),
         Runtime.NO_ARGUMENTS, Result.Value.Native'Address);
      return Result;
   end Get_Structured_Text_Bidi_Override_Options;

   Set_Tab_Size_Bind : Runtime.Method_Cache;

   procedure Set_Tab_Size (Self : Godot.TextEdit.TextEdit; Size : Integer) is
      Size_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Size);
   begin
      Runtime.Call (Set_Tab_Size_Bind, "TextEdit", "set_tab_size", 1286410249, Runtime.Not_Null (Godot.Handle (Self)),
         [Size_Argument'Address], System.Null_Address);
   end Set_Tab_Size;

   Get_Tab_Size_Bind : Runtime.Method_Cache;

   function Get_Tab_Size (Self : Godot.TextEdit.TextEdit) return Integer is
      Result : aliased Interfaces.Integer_64 := 0;
   begin
      Runtime.Call (Get_Tab_Size_Bind, "TextEdit", "get_tab_size", 3905245786, Runtime.Not_Null (Godot.Handle (Self)),
         Runtime.NO_ARGUMENTS, Result'Address);
      return Integer (Result);
   end Get_Tab_Size;

   Set_Indent_Wrapped_Lines_Bind : Runtime.Method_Cache;

   procedure Set_Indent_Wrapped_Lines (Self : Godot.TextEdit.TextEdit; Enabled : Boolean) is
      Enabled_Argument : aliased constant Interfaces.Unsigned_8 := Boolean'Pos (Enabled);
   begin
      Runtime.Call (Set_Indent_Wrapped_Lines_Bind, "TextEdit", "set_indent_wrapped_lines", 2586408642,
         Runtime.Not_Null (Godot.Handle (Self)), [Enabled_Argument'Address], System.Null_Address);
   end Set_Indent_Wrapped_Lines;

   Is_Indent_Wrapped_Lines_Bind : Runtime.Method_Cache;

   function Is_Indent_Wrapped_Lines (Self : Godot.TextEdit.TextEdit) return Boolean is
      Result : aliased Interfaces.Unsigned_8 := 0;
   begin
      Runtime.Call (Is_Indent_Wrapped_Lines_Bind, "TextEdit", "is_indent_wrapped_lines", 36873697,
         Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, Result'Address);
      return Result /= 0;
   end Is_Indent_Wrapped_Lines;

   Set_Tab_Input_Mode_Bind : Runtime.Method_Cache;

   procedure Set_Tab_Input_Mode (Self : Godot.TextEdit.TextEdit; Enabled : Boolean) is
      Enabled_Argument : aliased constant Interfaces.Unsigned_8 := Boolean'Pos (Enabled);
   begin
      Runtime.Call (Set_Tab_Input_Mode_Bind, "TextEdit", "set_tab_input_mode", 2586408642,
         Runtime.Not_Null (Godot.Handle (Self)), [Enabled_Argument'Address], System.Null_Address);
   end Set_Tab_Input_Mode;

   Get_Tab_Input_Mode_Bind : Runtime.Method_Cache;

   function Get_Tab_Input_Mode (Self : Godot.TextEdit.TextEdit) return Boolean is
      Result : aliased Interfaces.Unsigned_8 := 0;
   begin
      Runtime.Call (Get_Tab_Input_Mode_Bind, "TextEdit", "get_tab_input_mode", 36873697,
         Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, Result'Address);
      return Result /= 0;
   end Get_Tab_Input_Mode;

   Set_Overtype_Mode_Enabled_Bind : Runtime.Method_Cache;

   procedure Set_Overtype_Mode_Enabled (Self : Godot.TextEdit.TextEdit; Enabled : Boolean) is
      Enabled_Argument : aliased constant Interfaces.Unsigned_8 := Boolean'Pos (Enabled);
   begin
      Runtime.Call (Set_Overtype_Mode_Enabled_Bind, "TextEdit", "set_overtype_mode_enabled", 2586408642,
         Runtime.Not_Null (Godot.Handle (Self)), [Enabled_Argument'Address], System.Null_Address);
   end Set_Overtype_Mode_Enabled;

   Is_Overtype_Mode_Enabled_Bind : Runtime.Method_Cache;

   function Is_Overtype_Mode_Enabled (Self : Godot.TextEdit.TextEdit) return Boolean is
      Result : aliased Interfaces.Unsigned_8 := 0;
   begin
      Runtime.Call (Is_Overtype_Mode_Enabled_Bind, "TextEdit", "is_overtype_mode_enabled", 36873697,
         Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, Result'Address);
      return Result /= 0;
   end Is_Overtype_Mode_Enabled;

   Set_Context_Menu_Enabled_Bind : Runtime.Method_Cache;

   procedure Set_Context_Menu_Enabled (Self : Godot.TextEdit.TextEdit; Enabled : Boolean) is
      Enabled_Argument : aliased constant Interfaces.Unsigned_8 := Boolean'Pos (Enabled);
   begin
      Runtime.Call (Set_Context_Menu_Enabled_Bind, "TextEdit", "set_context_menu_enabled", 2586408642,
         Runtime.Not_Null (Godot.Handle (Self)), [Enabled_Argument'Address], System.Null_Address);
   end Set_Context_Menu_Enabled;

   Is_Context_Menu_Enabled_Bind : Runtime.Method_Cache;

   function Is_Context_Menu_Enabled (Self : Godot.TextEdit.TextEdit) return Boolean is
      Result : aliased Interfaces.Unsigned_8 := 0;
   begin
      Runtime.Call (Is_Context_Menu_Enabled_Bind, "TextEdit", "is_context_menu_enabled", 36873697,
         Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, Result'Address);
      return Result /= 0;
   end Is_Context_Menu_Enabled;

   Set_Emoji_Menu_Enabled_Bind : Runtime.Method_Cache;

   procedure Set_Emoji_Menu_Enabled (Self : Godot.TextEdit.TextEdit; Enable : Boolean) is
      Enable_Argument : aliased constant Interfaces.Unsigned_8 := Boolean'Pos (Enable);
   begin
      Runtime.Call (Set_Emoji_Menu_Enabled_Bind, "TextEdit", "set_emoji_menu_enabled", 2586408642,
         Runtime.Not_Null (Godot.Handle (Self)), [Enable_Argument'Address], System.Null_Address);
   end Set_Emoji_Menu_Enabled;

   Is_Emoji_Menu_Enabled_Bind : Runtime.Method_Cache;

   function Is_Emoji_Menu_Enabled (Self : Godot.TextEdit.TextEdit) return Boolean is
      Result : aliased Interfaces.Unsigned_8 := 0;
   begin
      Runtime.Call (Is_Emoji_Menu_Enabled_Bind, "TextEdit", "is_emoji_menu_enabled", 36873697,
         Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, Result'Address);
      return Result /= 0;
   end Is_Emoji_Menu_Enabled;

   Set_Backspace_Deletes_Composite_Character_Enabled_Bind : Runtime.Method_Cache;

   procedure Set_Backspace_Deletes_Composite_Character_Enabled (Self : Godot.TextEdit.TextEdit; Enable : Boolean) is
      Enable_Argument : aliased constant Interfaces.Unsigned_8 := Boolean'Pos (Enable);
   begin
      Runtime.Call (Set_Backspace_Deletes_Composite_Character_Enabled_Bind, "TextEdit",
         "set_backspace_deletes_composite_character_enabled", 2586408642, Runtime.Not_Null (Godot.Handle (Self)),
         [Enable_Argument'Address], System.Null_Address);
   end Set_Backspace_Deletes_Composite_Character_Enabled;

   Is_Backspace_Deletes_Composite_Character_Enabled_Bind : Runtime.Method_Cache;

   function Is_Backspace_Deletes_Composite_Character_Enabled (Self : Godot.TextEdit.TextEdit) return Boolean is
      Result : aliased Interfaces.Unsigned_8 := 0;
   begin
      Runtime.Call (Is_Backspace_Deletes_Composite_Character_Enabled_Bind, "TextEdit",
         "is_backspace_deletes_composite_character_enabled", 36873697, Runtime.Not_Null (Godot.Handle (Self)),
         Runtime.NO_ARGUMENTS, Result'Address);
      return Result /= 0;
   end Is_Backspace_Deletes_Composite_Character_Enabled;

   Set_Shortcut_Keys_Enabled_Bind : Runtime.Method_Cache;

   procedure Set_Shortcut_Keys_Enabled (Self : Godot.TextEdit.TextEdit; Enabled : Boolean) is
      Enabled_Argument : aliased constant Interfaces.Unsigned_8 := Boolean'Pos (Enabled);
   begin
      Runtime.Call (Set_Shortcut_Keys_Enabled_Bind, "TextEdit", "set_shortcut_keys_enabled", 2586408642,
         Runtime.Not_Null (Godot.Handle (Self)), [Enabled_Argument'Address], System.Null_Address);
   end Set_Shortcut_Keys_Enabled;

   Is_Shortcut_Keys_Enabled_Bind : Runtime.Method_Cache;

   function Is_Shortcut_Keys_Enabled (Self : Godot.TextEdit.TextEdit) return Boolean is
      Result : aliased Interfaces.Unsigned_8 := 0;
   begin
      Runtime.Call (Is_Shortcut_Keys_Enabled_Bind, "TextEdit", "is_shortcut_keys_enabled", 36873697,
         Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, Result'Address);
      return Result /= 0;
   end Is_Shortcut_Keys_Enabled;

   Set_Virtual_Keyboard_Enabled_Bind : Runtime.Method_Cache;

   procedure Set_Virtual_Keyboard_Enabled (Self : Godot.TextEdit.TextEdit; Enabled : Boolean) is
      Enabled_Argument : aliased constant Interfaces.Unsigned_8 := Boolean'Pos (Enabled);
   begin
      Runtime.Call (Set_Virtual_Keyboard_Enabled_Bind, "TextEdit", "set_virtual_keyboard_enabled", 2586408642,
         Runtime.Not_Null (Godot.Handle (Self)), [Enabled_Argument'Address], System.Null_Address);
   end Set_Virtual_Keyboard_Enabled;

   Is_Virtual_Keyboard_Enabled_Bind : Runtime.Method_Cache;

   function Is_Virtual_Keyboard_Enabled (Self : Godot.TextEdit.TextEdit) return Boolean is
      Result : aliased Interfaces.Unsigned_8 := 0;
   begin
      Runtime.Call (Is_Virtual_Keyboard_Enabled_Bind, "TextEdit", "is_virtual_keyboard_enabled", 36873697,
         Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, Result'Address);
      return Result /= 0;
   end Is_Virtual_Keyboard_Enabled;

   Set_Virtual_Keyboard_Show_On_Focus_Bind : Runtime.Method_Cache;

   procedure Set_Virtual_Keyboard_Show_On_Focus (Self : Godot.TextEdit.TextEdit; Show_On_Focus : Boolean) is
      Show_On_Focus_Argument : aliased constant Interfaces.Unsigned_8 := Boolean'Pos (Show_On_Focus);
   begin
      Runtime.Call (Set_Virtual_Keyboard_Show_On_Focus_Bind, "TextEdit", "set_virtual_keyboard_show_on_focus",
         2586408642, Runtime.Not_Null (Godot.Handle (Self)), [Show_On_Focus_Argument'Address], System.Null_Address);
   end Set_Virtual_Keyboard_Show_On_Focus;

   Get_Virtual_Keyboard_Show_On_Focus_Bind : Runtime.Method_Cache;

   function Get_Virtual_Keyboard_Show_On_Focus (Self : Godot.TextEdit.TextEdit) return Boolean is
      Result : aliased Interfaces.Unsigned_8 := 0;
   begin
      Runtime.Call (Get_Virtual_Keyboard_Show_On_Focus_Bind, "TextEdit", "get_virtual_keyboard_show_on_focus",
         36873697, Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, Result'Address);
      return Result /= 0;
   end Get_Virtual_Keyboard_Show_On_Focus;

   Set_Middle_Mouse_Paste_Enabled_Bind : Runtime.Method_Cache;

   procedure Set_Middle_Mouse_Paste_Enabled (Self : Godot.TextEdit.TextEdit; Enabled : Boolean) is
      Enabled_Argument : aliased constant Interfaces.Unsigned_8 := Boolean'Pos (Enabled);
   begin
      Runtime.Call (Set_Middle_Mouse_Paste_Enabled_Bind, "TextEdit", "set_middle_mouse_paste_enabled", 2586408642,
         Runtime.Not_Null (Godot.Handle (Self)), [Enabled_Argument'Address], System.Null_Address);
   end Set_Middle_Mouse_Paste_Enabled;

   Is_Middle_Mouse_Paste_Enabled_Bind : Runtime.Method_Cache;

   function Is_Middle_Mouse_Paste_Enabled (Self : Godot.TextEdit.TextEdit) return Boolean is
      Result : aliased Interfaces.Unsigned_8 := 0;
   begin
      Runtime.Call (Is_Middle_Mouse_Paste_Enabled_Bind, "TextEdit", "is_middle_mouse_paste_enabled", 36873697,
         Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, Result'Address);
      return Result /= 0;
   end Is_Middle_Mouse_Paste_Enabled;

   Set_Empty_Selection_Clipboard_Enabled_Bind : Runtime.Method_Cache;

   procedure Set_Empty_Selection_Clipboard_Enabled (Self : Godot.TextEdit.TextEdit; Enabled : Boolean) is
      Enabled_Argument : aliased constant Interfaces.Unsigned_8 := Boolean'Pos (Enabled);
   begin
      Runtime.Call (Set_Empty_Selection_Clipboard_Enabled_Bind, "TextEdit", "set_empty_selection_clipboard_enabled",
         2586408642, Runtime.Not_Null (Godot.Handle (Self)), [Enabled_Argument'Address], System.Null_Address);
   end Set_Empty_Selection_Clipboard_Enabled;

   Is_Empty_Selection_Clipboard_Enabled_Bind : Runtime.Method_Cache;

   function Is_Empty_Selection_Clipboard_Enabled (Self : Godot.TextEdit.TextEdit) return Boolean is
      Result : aliased Interfaces.Unsigned_8 := 0;
   begin
      Runtime.Call (Is_Empty_Selection_Clipboard_Enabled_Bind, "TextEdit", "is_empty_selection_clipboard_enabled",
         36873697, Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, Result'Address);
      return Result /= 0;
   end Is_Empty_Selection_Clipboard_Enabled;

   Clear_Bind : Runtime.Method_Cache;

   procedure Clear (Self : Godot.TextEdit.TextEdit) is
   begin
      Runtime.Call (Clear_Bind, "TextEdit", "clear", 3218959716, Runtime.Not_Null (Godot.Handle (Self)),
         Runtime.NO_ARGUMENTS, System.Null_Address);
   end Clear;

   Set_Text_Bind : Runtime.Method_Cache;

   procedure Set_Text (Self : Godot.TextEdit.TextEdit; Text : Godot.GString) is
   begin
      Runtime.Call (Set_Text_Bind, "TextEdit", "set_text", 83702148, Runtime.Not_Null (Godot.Handle (Self)),
         [Text.Value.Native'Address], System.Null_Address);
   end Set_Text;

   Get_Text_Bind : Runtime.Method_Cache;

   function Get_Text (Self : Godot.TextEdit.TextEdit) return Godot.GString is
      Result : aliased Godot.GString;
   begin
      Runtime.Call (Get_Text_Bind, "TextEdit", "get_text", 201670096, Runtime.Not_Null (Godot.Handle (Self)),
         Runtime.NO_ARGUMENTS, Result.Value.Native'Address);
      return Result;
   end Get_Text;

   Get_Line_Count_Bind : Runtime.Method_Cache;

   function Get_Line_Count (Self : Godot.TextEdit.TextEdit) return Integer is
      Result : aliased Interfaces.Integer_64 := 0;
   begin
      Runtime.Call (Get_Line_Count_Bind, "TextEdit", "get_line_count", 3905245786,
         Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, Result'Address);
      return Integer (Result);
   end Get_Line_Count;

   Set_Placeholder_Bind : Runtime.Method_Cache;

   procedure Set_Placeholder (Self : Godot.TextEdit.TextEdit; Text : Godot.GString) is
   begin
      Runtime.Call (Set_Placeholder_Bind, "TextEdit", "set_placeholder", 83702148,
         Runtime.Not_Null (Godot.Handle (Self)), [Text.Value.Native'Address], System.Null_Address);
   end Set_Placeholder;

   Get_Placeholder_Bind : Runtime.Method_Cache;

   function Get_Placeholder (Self : Godot.TextEdit.TextEdit) return Godot.GString is
      Result : aliased Godot.GString;
   begin
      Runtime.Call (Get_Placeholder_Bind, "TextEdit", "get_placeholder", 201670096,
         Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, Result.Value.Native'Address);
      return Result;
   end Get_Placeholder;

   Set_Line_Bind : Runtime.Method_Cache;

   procedure Set_Line
     (Self     : Godot.TextEdit.TextEdit;
      Line     : Integer;
      New_Text : Godot.GString) is
      Line_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Line);
   begin
      Runtime.Call (Set_Line_Bind, "TextEdit", "set_line", 501894301, Runtime.Not_Null (Godot.Handle (Self)),
         [Line_Argument'Address, New_Text.Value.Native'Address], System.Null_Address);
   end Set_Line;

   Get_Line_Bind : Runtime.Method_Cache;

   function Get_Line (Self : Godot.TextEdit.TextEdit; Line : Integer) return Godot.GString is
      Line_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Line);
      Result : aliased Godot.GString;
   begin
      Runtime.Call (Get_Line_Bind, "TextEdit", "get_line", 844755477, Runtime.Not_Null (Godot.Handle (Self)),
         [Line_Argument'Address], Result.Value.Native'Address);
      return Result;
   end Get_Line;

   Get_Line_With_Ime_Bind : Runtime.Method_Cache;

   function Get_Line_With_Ime (Self : Godot.TextEdit.TextEdit; Line : Integer) return Godot.GString is
      Line_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Line);
      Result : aliased Godot.GString;
   begin
      Runtime.Call (Get_Line_With_Ime_Bind, "TextEdit", "get_line_with_ime", 844755477,
         Runtime.Not_Null (Godot.Handle (Self)), [Line_Argument'Address], Result.Value.Native'Address);
      return Result;
   end Get_Line_With_Ime;

   Get_Line_Width_Bind : Runtime.Method_Cache;

   function Get_Line_Width
     (Self       : Godot.TextEdit.TextEdit;
      Line       : Integer;
      Wrap_Index : Integer := -1) return Integer is
      Line_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Line);
      Wrap_Index_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Wrap_Index);
      Result : aliased Interfaces.Integer_64 := 0;
   begin
      Runtime.Call (Get_Line_Width_Bind, "TextEdit", "get_line_width", 688195400,
         Runtime.Not_Null (Godot.Handle (Self)), [Line_Argument'Address, Wrap_Index_Argument'Address], Result'Address);
      return Integer (Result);
   end Get_Line_Width;

   Get_Line_Height_Bind : Runtime.Method_Cache;

   function Get_Line_Height (Self : Godot.TextEdit.TextEdit) return Integer is
      Result : aliased Interfaces.Integer_64 := 0;
   begin
      Runtime.Call (Get_Line_Height_Bind, "TextEdit", "get_line_height", 3905245786,
         Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, Result'Address);
      return Integer (Result);
   end Get_Line_Height;

   Get_Indent_Level_Bind : Runtime.Method_Cache;

   function Get_Indent_Level (Self : Godot.TextEdit.TextEdit; Line : Integer) return Integer is
      Line_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Line);
      Result : aliased Interfaces.Integer_64 := 0;
   begin
      Runtime.Call (Get_Indent_Level_Bind, "TextEdit", "get_indent_level", 923996154,
         Runtime.Not_Null (Godot.Handle (Self)), [Line_Argument'Address], Result'Address);
      return Integer (Result);
   end Get_Indent_Level;

   Get_First_Non_Whitespace_Column_Bind : Runtime.Method_Cache;

   function Get_First_Non_Whitespace_Column (Self : Godot.TextEdit.TextEdit; Line : Integer) return Integer is
      Line_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Line);
      Result : aliased Interfaces.Integer_64 := 0;
   begin
      Runtime.Call (Get_First_Non_Whitespace_Column_Bind, "TextEdit", "get_first_non_whitespace_column", 923996154,
         Runtime.Not_Null (Godot.Handle (Self)), [Line_Argument'Address], Result'Address);
      return Integer (Result);
   end Get_First_Non_Whitespace_Column;

   Swap_Lines_Bind : Runtime.Method_Cache;

   procedure Swap_Lines
     (Self      : Godot.TextEdit.TextEdit;
      From_Line : Integer;
      To_Line   : Integer) is
      From_Line_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (From_Line);
      To_Line_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (To_Line);
   begin
      Runtime.Call (Swap_Lines_Bind, "TextEdit", "swap_lines", 3937882851, Runtime.Not_Null (Godot.Handle (Self)),
         [From_Line_Argument'Address, To_Line_Argument'Address], System.Null_Address);
   end Swap_Lines;

   Insert_Line_At_Bind : Runtime.Method_Cache;

   procedure Insert_Line_At
     (Self : Godot.TextEdit.TextEdit;
      Line : Integer;
      Text : Godot.GString) is
      Line_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Line);
   begin
      Runtime.Call (Insert_Line_At_Bind, "TextEdit", "insert_line_at", 501894301,
         Runtime.Not_Null (Godot.Handle (Self)), [Line_Argument'Address, Text.Value.Native'Address],
         System.Null_Address);
   end Insert_Line_At;

   Remove_Line_At_Bind : Runtime.Method_Cache;

   procedure Remove_Line_At
     (Self             : Godot.TextEdit.TextEdit;
      Line             : Integer;
      Move_Carets_Down : Boolean := True) is
      Line_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Line);
      Move_Carets_Down_Argument : aliased constant Interfaces.Unsigned_8 := Boolean'Pos (Move_Carets_Down);
   begin
      Runtime.Call (Remove_Line_At_Bind, "TextEdit", "remove_line_at", 972357352,
         Runtime.Not_Null (Godot.Handle (Self)), [Line_Argument'Address, Move_Carets_Down_Argument'Address],
         System.Null_Address);
   end Remove_Line_At;

   Insert_Text_At_Caret_Bind : Runtime.Method_Cache;

   procedure Insert_Text_At_Caret
     (Self        : Godot.TextEdit.TextEdit;
      Text        : Godot.GString;
      Caret_Index : Integer := -1) is
      Caret_Index_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Caret_Index);
   begin
      Runtime.Call (Insert_Text_At_Caret_Bind, "TextEdit", "insert_text_at_caret", 2697778442,
         Runtime.Not_Null (Godot.Handle (Self)), [Text.Value.Native'Address, Caret_Index_Argument'Address],
         System.Null_Address);
   end Insert_Text_At_Caret;

   Insert_Text_Bind : Runtime.Method_Cache;

   procedure Insert_Text
     (Self                   : Godot.TextEdit.TextEdit;
      Text                   : Godot.GString;
      Line                   : Integer;
      Column                 : Integer;
      Before_Selection_Begin : Boolean := True;
      Before_Selection_End   : Boolean := False) is
      Line_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Line);
      Column_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Column);
      Before_Selection_Begin_Argument : aliased constant Interfaces.Unsigned_8 := Boolean'Pos (Before_Selection_Begin);
      Before_Selection_End_Argument : aliased constant Interfaces.Unsigned_8 := Boolean'Pos (Before_Selection_End);
   begin
      Runtime.Call (Insert_Text_Bind, "TextEdit", "insert_text", 1881564334, Runtime.Not_Null (Godot.Handle (Self)),
         [Text.Value.Native'Address, Line_Argument'Address, Column_Argument'Address,
         Before_Selection_Begin_Argument'Address, Before_Selection_End_Argument'Address], System.Null_Address);
   end Insert_Text;

   Remove_Text_Bind : Runtime.Method_Cache;

   procedure Remove_Text
     (Self        : Godot.TextEdit.TextEdit;
      From_Line   : Integer;
      From_Column : Integer;
      To_Line     : Integer;
      To_Column   : Integer) is
      From_Line_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (From_Line);
      From_Column_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (From_Column);
      To_Line_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (To_Line);
      To_Column_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (To_Column);
   begin
      Runtime.Call (Remove_Text_Bind, "TextEdit", "remove_text", 4275841770, Runtime.Not_Null (Godot.Handle (Self)),
         [From_Line_Argument'Address, From_Column_Argument'Address, To_Line_Argument'Address,
         To_Column_Argument'Address], System.Null_Address);
   end Remove_Text;

   Get_Last_Unhidden_Line_Bind : Runtime.Method_Cache;

   function Get_Last_Unhidden_Line (Self : Godot.TextEdit.TextEdit) return Integer is
      Result : aliased Interfaces.Integer_64 := 0;
   begin
      Runtime.Call (Get_Last_Unhidden_Line_Bind, "TextEdit", "get_last_unhidden_line", 3905245786,
         Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, Result'Address);
      return Integer (Result);
   end Get_Last_Unhidden_Line;

   Get_Next_Visible_Line_Offset_From_Bind : Runtime.Method_Cache;

   function Get_Next_Visible_Line_Offset_From
     (Self           : Godot.TextEdit.TextEdit;
      Line           : Integer;
      Visible_Amount : Integer) return Integer is
      Line_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Line);
      Visible_Amount_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Visible_Amount);
      Result : aliased Interfaces.Integer_64 := 0;
   begin
      Runtime.Call (Get_Next_Visible_Line_Offset_From_Bind, "TextEdit", "get_next_visible_line_offset_from",
         3175239445, Runtime.Not_Null (Godot.Handle (Self)), [Line_Argument'Address, Visible_Amount_Argument'Address],
         Result'Address);
      return Integer (Result);
   end Get_Next_Visible_Line_Offset_From;

   Get_Next_Visible_Line_Index_Offset_From_Bind : Runtime.Method_Cache;

   function Get_Next_Visible_Line_Index_Offset_From
     (Self           : Godot.TextEdit.TextEdit;
      Line           : Integer;
      Wrap_Index     : Integer;
      Visible_Amount : Integer) return Godot.Vector2i is
      Line_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Line);
      Wrap_Index_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Wrap_Index);
      Visible_Amount_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Visible_Amount);
      Result : aliased Godot.Vector2i;
   begin
      Runtime.Call (Get_Next_Visible_Line_Index_Offset_From_Bind, "TextEdit",
         "get_next_visible_line_index_offset_from", 3386475622, Runtime.Not_Null (Godot.Handle (Self)),
         [Line_Argument'Address, Wrap_Index_Argument'Address, Visible_Amount_Argument'Address], Result'Address);
      return Result;
   end Get_Next_Visible_Line_Index_Offset_From;

   Backspace_Bind : Runtime.Method_Cache;

   procedure Backspace (Self : Godot.TextEdit.TextEdit; Caret_Index : Integer := -1) is
      Caret_Index_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Caret_Index);
   begin
      Runtime.Call (Backspace_Bind, "TextEdit", "backspace", 1025054187, Runtime.Not_Null (Godot.Handle (Self)),
         [Caret_Index_Argument'Address], System.Null_Address);
   end Backspace;

   Cut_Bind : Runtime.Method_Cache;

   procedure Cut (Self : Godot.TextEdit.TextEdit; Caret_Index : Integer := -1) is
      Caret_Index_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Caret_Index);
   begin
      Runtime.Call (Cut_Bind, "TextEdit", "cut", 1025054187, Runtime.Not_Null (Godot.Handle (Self)),
         [Caret_Index_Argument'Address], System.Null_Address);
   end Cut;

   Copy_Bind : Runtime.Method_Cache;

   procedure Copy (Self : Godot.TextEdit.TextEdit; Caret_Index : Integer := -1) is
      Caret_Index_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Caret_Index);
   begin
      Runtime.Call (Copy_Bind, "TextEdit", "copy", 1025054187, Runtime.Not_Null (Godot.Handle (Self)),
         [Caret_Index_Argument'Address], System.Null_Address);
   end Copy;

   Paste_Bind : Runtime.Method_Cache;

   procedure Paste (Self : Godot.TextEdit.TextEdit; Caret_Index : Integer := -1) is
      Caret_Index_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Caret_Index);
   begin
      Runtime.Call (Paste_Bind, "TextEdit", "paste", 1025054187, Runtime.Not_Null (Godot.Handle (Self)),
         [Caret_Index_Argument'Address], System.Null_Address);
   end Paste;

   Paste_Primary_Clipboard_Bind : Runtime.Method_Cache;

   procedure Paste_Primary_Clipboard (Self : Godot.TextEdit.TextEdit; Caret_Index : Integer := -1) is
      Caret_Index_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Caret_Index);
   begin
      Runtime.Call (Paste_Primary_Clipboard_Bind, "TextEdit", "paste_primary_clipboard", 1025054187,
         Runtime.Not_Null (Godot.Handle (Self)), [Caret_Index_Argument'Address], System.Null_Address);
   end Paste_Primary_Clipboard;

   Start_Action_Bind : Runtime.Method_Cache;

   procedure Start_Action (Self : Godot.TextEdit.TextEdit; Action : Godot.TextEdit.EditAction) is
      Action_Argument : aliased constant Interfaces.Integer_64 := Godot.TextEdit.EditAction'Enum_Rep (Action);
   begin
      Runtime.Call (Start_Action_Bind, "TextEdit", "start_action", 2834827583, Runtime.Not_Null (Godot.Handle (Self)),
         [Action_Argument'Address], System.Null_Address);
   end Start_Action;

   End_Action_Bind : Runtime.Method_Cache;

   procedure End_Action (Self : Godot.TextEdit.TextEdit) is
   begin
      Runtime.Call (End_Action_Bind, "TextEdit", "end_action", 3218959716, Runtime.Not_Null (Godot.Handle (Self)),
         Runtime.NO_ARGUMENTS, System.Null_Address);
   end End_Action;

   Begin_Complex_Operation_Bind : Runtime.Method_Cache;

   procedure Begin_Complex_Operation (Self : Godot.TextEdit.TextEdit) is
   begin
      Runtime.Call (Begin_Complex_Operation_Bind, "TextEdit", "begin_complex_operation", 3218959716,
         Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, System.Null_Address);
   end Begin_Complex_Operation;

   End_Complex_Operation_Bind : Runtime.Method_Cache;

   procedure End_Complex_Operation (Self : Godot.TextEdit.TextEdit) is
   begin
      Runtime.Call (End_Complex_Operation_Bind, "TextEdit", "end_complex_operation", 3218959716,
         Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, System.Null_Address);
   end End_Complex_Operation;

   Has_Undo_Bind : Runtime.Method_Cache;

   function Has_Undo (Self : Godot.TextEdit.TextEdit) return Boolean is
      Result : aliased Interfaces.Unsigned_8 := 0;
   begin
      Runtime.Call (Has_Undo_Bind, "TextEdit", "has_undo", 36873697, Runtime.Not_Null (Godot.Handle (Self)),
         Runtime.NO_ARGUMENTS, Result'Address);
      return Result /= 0;
   end Has_Undo;

   Has_Redo_Bind : Runtime.Method_Cache;

   function Has_Redo (Self : Godot.TextEdit.TextEdit) return Boolean is
      Result : aliased Interfaces.Unsigned_8 := 0;
   begin
      Runtime.Call (Has_Redo_Bind, "TextEdit", "has_redo", 36873697, Runtime.Not_Null (Godot.Handle (Self)),
         Runtime.NO_ARGUMENTS, Result'Address);
      return Result /= 0;
   end Has_Redo;

   Undo_Bind : Runtime.Method_Cache;

   procedure Undo (Self : Godot.TextEdit.TextEdit) is
   begin
      Runtime.Call (Undo_Bind, "TextEdit", "undo", 3218959716, Runtime.Not_Null (Godot.Handle (Self)),
         Runtime.NO_ARGUMENTS, System.Null_Address);
   end Undo;

   Redo_Bind : Runtime.Method_Cache;

   procedure Redo (Self : Godot.TextEdit.TextEdit) is
   begin
      Runtime.Call (Redo_Bind, "TextEdit", "redo", 3218959716, Runtime.Not_Null (Godot.Handle (Self)),
         Runtime.NO_ARGUMENTS, System.Null_Address);
   end Redo;

   Clear_Undo_History_Bind : Runtime.Method_Cache;

   procedure Clear_Undo_History (Self : Godot.TextEdit.TextEdit) is
   begin
      Runtime.Call (Clear_Undo_History_Bind, "TextEdit", "clear_undo_history", 3218959716,
         Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, System.Null_Address);
   end Clear_Undo_History;

   Tag_Saved_Version_Bind : Runtime.Method_Cache;

   procedure Tag_Saved_Version (Self : Godot.TextEdit.TextEdit) is
   begin
      Runtime.Call (Tag_Saved_Version_Bind, "TextEdit", "tag_saved_version", 3218959716,
         Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, System.Null_Address);
   end Tag_Saved_Version;

   Get_Version_Bind : Runtime.Method_Cache;

   function Get_Version (Self : Godot.TextEdit.TextEdit) return Interfaces.Unsigned_32 is
      Result : aliased Interfaces.Integer_64 := 0;
   begin
      Runtime.Call (Get_Version_Bind, "TextEdit", "get_version", 3905245786, Runtime.Not_Null (Godot.Handle (Self)),
         Runtime.NO_ARGUMENTS, Result'Address);
      return Interfaces.Unsigned_32 (Result);
   end Get_Version;

   Get_Saved_Version_Bind : Runtime.Method_Cache;

   function Get_Saved_Version (Self : Godot.TextEdit.TextEdit) return Interfaces.Unsigned_32 is
      Result : aliased Interfaces.Integer_64 := 0;
   begin
      Runtime.Call (Get_Saved_Version_Bind, "TextEdit", "get_saved_version", 3905245786,
         Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, Result'Address);
      return Interfaces.Unsigned_32 (Result);
   end Get_Saved_Version;

   Set_Search_Text_Bind : Runtime.Method_Cache;

   procedure Set_Search_Text (Self : Godot.TextEdit.TextEdit; Search_Text : Godot.GString) is
   begin
      Runtime.Call (Set_Search_Text_Bind, "TextEdit", "set_search_text", 83702148,
         Runtime.Not_Null (Godot.Handle (Self)), [Search_Text.Value.Native'Address], System.Null_Address);
   end Set_Search_Text;

   Set_Search_Flags_Bind : Runtime.Method_Cache;

   procedure Set_Search_Flags (Self : Godot.TextEdit.TextEdit; Flags : Interfaces.Unsigned_32) is
      Flags_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Flags);
   begin
      Runtime.Call (Set_Search_Flags_Bind, "TextEdit", "set_search_flags", 1286410249,
         Runtime.Not_Null (Godot.Handle (Self)), [Flags_Argument'Address], System.Null_Address);
   end Set_Search_Flags;

   Search_Bind : Runtime.Method_Cache;

   function Search
     (Self        : Godot.TextEdit.TextEdit;
      Text        : Godot.GString;
      Flags       : Interfaces.Unsigned_32;
      From_Line   : Integer;
      From_Column : Integer) return Godot.Vector2i is
      Flags_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Flags);
      From_Line_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (From_Line);
      From_Column_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (From_Column);
      Result : aliased Godot.Vector2i;
   begin
      Runtime.Call (Search_Bind, "TextEdit", "search", 1203739136, Runtime.Not_Null (Godot.Handle (Self)),
         [Text.Value.Native'Address, Flags_Argument'Address, From_Line_Argument'Address,
         From_Column_Argument'Address], Result'Address);
      return Result;
   end Search;

   Set_Tooltip_Request_Func_Bind : Runtime.Method_Cache;

   procedure Set_Tooltip_Request_Func (Self : Godot.TextEdit.TextEdit; Callback : Godot.Callable) is
   begin
      Runtime.Call (Set_Tooltip_Request_Func_Bind, "TextEdit", "set_tooltip_request_func", 1611583062,
         Runtime.Not_Null (Godot.Handle (Self)), [Callback.Value.Native'Address], System.Null_Address);
   end Set_Tooltip_Request_Func;

   Get_Local_Mouse_Pos_Bind : Runtime.Method_Cache;

   function Get_Local_Mouse_Pos (Self : Godot.TextEdit.TextEdit) return Godot.Vector2 is
      Result : aliased Godot.Vector2;
   begin
      Runtime.Call (Get_Local_Mouse_Pos_Bind, "TextEdit", "get_local_mouse_pos", 3341600327,
         Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, Result'Address);
      return Result;
   end Get_Local_Mouse_Pos;

   Get_Word_At_Pos_Bind : Runtime.Method_Cache;

   function Get_Word_At_Pos (Self : Godot.TextEdit.TextEdit; Position : Godot.Vector2) return Godot.GString is
      Position_Argument : aliased constant Godot.Vector2 := Position;
      Result : aliased Godot.GString;
   begin
      Runtime.Call (Get_Word_At_Pos_Bind, "TextEdit", "get_word_at_pos", 3674420000,
         Runtime.Not_Null (Godot.Handle (Self)), [Position_Argument'Address], Result.Value.Native'Address);
      return Result;
   end Get_Word_At_Pos;

   Get_Line_Column_At_Pos_Bind : Runtime.Method_Cache;

   function Get_Line_Column_At_Pos
     (Self         : Godot.TextEdit.TextEdit;
      Position     : Godot.Vector2i;
      Clamp_Line   : Boolean := True;
      Clamp_Column : Boolean := True) return Godot.Vector2i is
      Position_Argument : aliased constant Godot.Vector2i := Position;
      Clamp_Line_Argument : aliased constant Interfaces.Unsigned_8 := Boolean'Pos (Clamp_Line);
      Clamp_Column_Argument : aliased constant Interfaces.Unsigned_8 := Boolean'Pos (Clamp_Column);
      Result : aliased Godot.Vector2i;
   begin
      Runtime.Call (Get_Line_Column_At_Pos_Bind, "TextEdit", "get_line_column_at_pos", 3472935744,
         Runtime.Not_Null (Godot.Handle (Self)), [Position_Argument'Address, Clamp_Line_Argument'Address,
         Clamp_Column_Argument'Address], Result'Address);
      return Result;
   end Get_Line_Column_At_Pos;

   Get_Pos_At_Line_Column_Bind : Runtime.Method_Cache;

   function Get_Pos_At_Line_Column
     (Self   : Godot.TextEdit.TextEdit;
      Line   : Integer;
      Column : Integer) return Godot.Vector2i is
      Line_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Line);
      Column_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Column);
      Result : aliased Godot.Vector2i;
   begin
      Runtime.Call (Get_Pos_At_Line_Column_Bind, "TextEdit", "get_pos_at_line_column", 410388347,
         Runtime.Not_Null (Godot.Handle (Self)), [Line_Argument'Address, Column_Argument'Address], Result'Address);
      return Result;
   end Get_Pos_At_Line_Column;

   Get_Rect_At_Line_Column_Bind : Runtime.Method_Cache;

   function Get_Rect_At_Line_Column
     (Self   : Godot.TextEdit.TextEdit;
      Line   : Integer;
      Column : Integer) return Godot.Rect2i is
      Line_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Line);
      Column_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Column);
      Result : aliased Godot.Rect2i;
   begin
      Runtime.Call (Get_Rect_At_Line_Column_Bind, "TextEdit", "get_rect_at_line_column", 3256618057,
         Runtime.Not_Null (Godot.Handle (Self)), [Line_Argument'Address, Column_Argument'Address], Result'Address);
      return Result;
   end Get_Rect_At_Line_Column;

   Get_Minimap_Line_At_Pos_Bind : Runtime.Method_Cache;

   function Get_Minimap_Line_At_Pos (Self : Godot.TextEdit.TextEdit; Position : Godot.Vector2i) return Integer is
      Position_Argument : aliased constant Godot.Vector2i := Position;
      Result : aliased Interfaces.Integer_64 := 0;
   begin
      Runtime.Call (Get_Minimap_Line_At_Pos_Bind, "TextEdit", "get_minimap_line_at_pos", 2485466453,
         Runtime.Not_Null (Godot.Handle (Self)), [Position_Argument'Address], Result'Address);
      return Integer (Result);
   end Get_Minimap_Line_At_Pos;

   Is_Dragging_Cursor_Bind : Runtime.Method_Cache;

   function Is_Dragging_Cursor (Self : Godot.TextEdit.TextEdit) return Boolean is
      Result : aliased Interfaces.Unsigned_8 := 0;
   begin
      Runtime.Call (Is_Dragging_Cursor_Bind, "TextEdit", "is_dragging_cursor", 36873697,
         Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, Result'Address);
      return Result /= 0;
   end Is_Dragging_Cursor;

   Is_Mouse_Over_Selection_Bind : Runtime.Method_Cache;

   function Is_Mouse_Over_Selection
     (Self        : Godot.TextEdit.TextEdit;
      Edges       : Boolean;
      Caret_Index : Integer := -1) return Boolean is
      Edges_Argument : aliased constant Interfaces.Unsigned_8 := Boolean'Pos (Edges);
      Caret_Index_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Caret_Index);
      Result : aliased Interfaces.Unsigned_8 := 0;
   begin
      Runtime.Call (Is_Mouse_Over_Selection_Bind, "TextEdit", "is_mouse_over_selection", 1840282309,
         Runtime.Not_Null (Godot.Handle (Self)), [Edges_Argument'Address, Caret_Index_Argument'Address],
         Result'Address);
      return Result /= 0;
   end Is_Mouse_Over_Selection;

   Set_Caret_Type_Bind : Runtime.Method_Cache;

   procedure Set_Caret_Type (Self : Godot.TextEdit.TextEdit; Type_Value : Godot.TextEdit.CaretType) is
      Type_Value_Argument : aliased constant Interfaces.Integer_64 := Godot.TextEdit.CaretType'Enum_Rep (Type_Value);
   begin
      Runtime.Call (Set_Caret_Type_Bind, "TextEdit", "set_caret_type", 1211596914,
         Runtime.Not_Null (Godot.Handle (Self)), [Type_Value_Argument'Address], System.Null_Address);
   end Set_Caret_Type;

   Get_Caret_Type_Bind : Runtime.Method_Cache;

   function Get_Caret_Type (Self : Godot.TextEdit.TextEdit) return Godot.TextEdit.CaretType is
      Result : aliased Interfaces.Integer_64 := 0;
   begin
      Runtime.Call (Get_Caret_Type_Bind, "TextEdit", "get_caret_type", 2830252959,
         Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, Result'Address);
      return Godot.TextEdit.CaretType'Enum_Val (Result);
   end Get_Caret_Type;

   Set_Caret_Blink_Enabled_Bind : Runtime.Method_Cache;

   procedure Set_Caret_Blink_Enabled (Self : Godot.TextEdit.TextEdit; Enable : Boolean) is
      Enable_Argument : aliased constant Interfaces.Unsigned_8 := Boolean'Pos (Enable);
   begin
      Runtime.Call (Set_Caret_Blink_Enabled_Bind, "TextEdit", "set_caret_blink_enabled", 2586408642,
         Runtime.Not_Null (Godot.Handle (Self)), [Enable_Argument'Address], System.Null_Address);
   end Set_Caret_Blink_Enabled;

   Is_Caret_Blink_Enabled_Bind : Runtime.Method_Cache;

   function Is_Caret_Blink_Enabled (Self : Godot.TextEdit.TextEdit) return Boolean is
      Result : aliased Interfaces.Unsigned_8 := 0;
   begin
      Runtime.Call (Is_Caret_Blink_Enabled_Bind, "TextEdit", "is_caret_blink_enabled", 36873697,
         Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, Result'Address);
      return Result /= 0;
   end Is_Caret_Blink_Enabled;

   Set_Caret_Blink_Interval_Bind : Runtime.Method_Cache;

   procedure Set_Caret_Blink_Interval (Self : Godot.TextEdit.TextEdit; Interval : Float) is
      Interval_Argument : aliased constant Long_Float := Long_Float (Interval);
   begin
      Runtime.Call (Set_Caret_Blink_Interval_Bind, "TextEdit", "set_caret_blink_interval", 373806689,
         Runtime.Not_Null (Godot.Handle (Self)), [Interval_Argument'Address], System.Null_Address);
   end Set_Caret_Blink_Interval;

   Get_Caret_Blink_Interval_Bind : Runtime.Method_Cache;

   function Get_Caret_Blink_Interval (Self : Godot.TextEdit.TextEdit) return Float is
      Result : aliased Long_Float := 0.0;
   begin
      Runtime.Call (Get_Caret_Blink_Interval_Bind, "TextEdit", "get_caret_blink_interval", 1740695150,
         Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, Result'Address);
      return Float (Result);
   end Get_Caret_Blink_Interval;

   Set_Draw_Caret_When_Editable_Disabled_Bind : Runtime.Method_Cache;

   procedure Set_Draw_Caret_When_Editable_Disabled (Self : Godot.TextEdit.TextEdit; Enable : Boolean) is
      Enable_Argument : aliased constant Interfaces.Unsigned_8 := Boolean'Pos (Enable);
   begin
      Runtime.Call (Set_Draw_Caret_When_Editable_Disabled_Bind, "TextEdit", "set_draw_caret_when_editable_disabled",
         2586408642, Runtime.Not_Null (Godot.Handle (Self)), [Enable_Argument'Address], System.Null_Address);
   end Set_Draw_Caret_When_Editable_Disabled;

   Is_Drawing_Caret_When_Editable_Disabled_Bind : Runtime.Method_Cache;

   function Is_Drawing_Caret_When_Editable_Disabled (Self : Godot.TextEdit.TextEdit) return Boolean is
      Result : aliased Interfaces.Unsigned_8 := 0;
   begin
      Runtime.Call (Is_Drawing_Caret_When_Editable_Disabled_Bind, "TextEdit",
         "is_drawing_caret_when_editable_disabled", 36873697, Runtime.Not_Null (Godot.Handle (Self)),
         Runtime.NO_ARGUMENTS, Result'Address);
      return Result /= 0;
   end Is_Drawing_Caret_When_Editable_Disabled;

   Set_Move_Caret_On_Right_Click_Enabled_Bind : Runtime.Method_Cache;

   procedure Set_Move_Caret_On_Right_Click_Enabled (Self : Godot.TextEdit.TextEdit; Enable : Boolean) is
      Enable_Argument : aliased constant Interfaces.Unsigned_8 := Boolean'Pos (Enable);
   begin
      Runtime.Call (Set_Move_Caret_On_Right_Click_Enabled_Bind, "TextEdit", "set_move_caret_on_right_click_enabled",
         2586408642, Runtime.Not_Null (Godot.Handle (Self)), [Enable_Argument'Address], System.Null_Address);
   end Set_Move_Caret_On_Right_Click_Enabled;

   Is_Move_Caret_On_Right_Click_Enabled_Bind : Runtime.Method_Cache;

   function Is_Move_Caret_On_Right_Click_Enabled (Self : Godot.TextEdit.TextEdit) return Boolean is
      Result : aliased Interfaces.Unsigned_8 := 0;
   begin
      Runtime.Call (Is_Move_Caret_On_Right_Click_Enabled_Bind, "TextEdit", "is_move_caret_on_right_click_enabled",
         36873697, Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, Result'Address);
      return Result /= 0;
   end Is_Move_Caret_On_Right_Click_Enabled;

   Set_Caret_Mid_Grapheme_Enabled_Bind : Runtime.Method_Cache;

   procedure Set_Caret_Mid_Grapheme_Enabled (Self : Godot.TextEdit.TextEdit; Enabled : Boolean) is
      Enabled_Argument : aliased constant Interfaces.Unsigned_8 := Boolean'Pos (Enabled);
   begin
      Runtime.Call (Set_Caret_Mid_Grapheme_Enabled_Bind, "TextEdit", "set_caret_mid_grapheme_enabled", 2586408642,
         Runtime.Not_Null (Godot.Handle (Self)), [Enabled_Argument'Address], System.Null_Address);
   end Set_Caret_Mid_Grapheme_Enabled;

   Is_Caret_Mid_Grapheme_Enabled_Bind : Runtime.Method_Cache;

   function Is_Caret_Mid_Grapheme_Enabled (Self : Godot.TextEdit.TextEdit) return Boolean is
      Result : aliased Interfaces.Unsigned_8 := 0;
   begin
      Runtime.Call (Is_Caret_Mid_Grapheme_Enabled_Bind, "TextEdit", "is_caret_mid_grapheme_enabled", 36873697,
         Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, Result'Address);
      return Result /= 0;
   end Is_Caret_Mid_Grapheme_Enabled;

   Set_Multiple_Carets_Enabled_Bind : Runtime.Method_Cache;

   procedure Set_Multiple_Carets_Enabled (Self : Godot.TextEdit.TextEdit; Enabled : Boolean) is
      Enabled_Argument : aliased constant Interfaces.Unsigned_8 := Boolean'Pos (Enabled);
   begin
      Runtime.Call (Set_Multiple_Carets_Enabled_Bind, "TextEdit", "set_multiple_carets_enabled", 2586408642,
         Runtime.Not_Null (Godot.Handle (Self)), [Enabled_Argument'Address], System.Null_Address);
   end Set_Multiple_Carets_Enabled;

   Is_Multiple_Carets_Enabled_Bind : Runtime.Method_Cache;

   function Is_Multiple_Carets_Enabled (Self : Godot.TextEdit.TextEdit) return Boolean is
      Result : aliased Interfaces.Unsigned_8 := 0;
   begin
      Runtime.Call (Is_Multiple_Carets_Enabled_Bind, "TextEdit", "is_multiple_carets_enabled", 36873697,
         Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, Result'Address);
      return Result /= 0;
   end Is_Multiple_Carets_Enabled;

   Add_Caret_Bind : Runtime.Method_Cache;

   function Add_Caret
     (Self   : Godot.TextEdit.TextEdit;
      Line   : Integer;
      Column : Integer) return Integer is
      Line_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Line);
      Column_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Column);
      Result : aliased Interfaces.Integer_64 := 0;
   begin
      Runtime.Call (Add_Caret_Bind, "TextEdit", "add_caret", 50157827, Runtime.Not_Null (Godot.Handle (Self)),
         [Line_Argument'Address, Column_Argument'Address], Result'Address);
      return Integer (Result);
   end Add_Caret;

   Remove_Caret_Bind : Runtime.Method_Cache;

   procedure Remove_Caret (Self : Godot.TextEdit.TextEdit; Caret : Integer) is
      Caret_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Caret);
   begin
      Runtime.Call (Remove_Caret_Bind, "TextEdit", "remove_caret", 1286410249, Runtime.Not_Null (Godot.Handle (Self)),
         [Caret_Argument'Address], System.Null_Address);
   end Remove_Caret;

   Remove_Secondary_Carets_Bind : Runtime.Method_Cache;

   procedure Remove_Secondary_Carets (Self : Godot.TextEdit.TextEdit) is
   begin
      Runtime.Call (Remove_Secondary_Carets_Bind, "TextEdit", "remove_secondary_carets", 3218959716,
         Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, System.Null_Address);
   end Remove_Secondary_Carets;

   Get_Caret_Count_Bind : Runtime.Method_Cache;

   function Get_Caret_Count (Self : Godot.TextEdit.TextEdit) return Integer is
      Result : aliased Interfaces.Integer_64 := 0;
   begin
      Runtime.Call (Get_Caret_Count_Bind, "TextEdit", "get_caret_count", 3905245786,
         Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, Result'Address);
      return Integer (Result);
   end Get_Caret_Count;

   Add_Caret_At_Carets_Bind : Runtime.Method_Cache;

   procedure Add_Caret_At_Carets (Self : Godot.TextEdit.TextEdit; Below : Boolean) is
      Below_Argument : aliased constant Interfaces.Unsigned_8 := Boolean'Pos (Below);
   begin
      Runtime.Call (Add_Caret_At_Carets_Bind, "TextEdit", "add_caret_at_carets", 2586408642,
         Runtime.Not_Null (Godot.Handle (Self)), [Below_Argument'Address], System.Null_Address);
   end Add_Caret_At_Carets;

   Get_Sorted_Carets_Bind : Runtime.Method_Cache;

   function Get_Sorted_Carets
     (Self                   : Godot.TextEdit.TextEdit;
      Include_Ignored_Carets : Boolean := False) return Godot.PackedInt32Array is
      Include_Ignored_Carets_Argument : aliased constant Interfaces.Unsigned_8 := Boolean'Pos (Include_Ignored_Carets);
      Result : aliased Godot.PackedInt32Array;
   begin
      Runtime.Call (Get_Sorted_Carets_Bind, "TextEdit", "get_sorted_carets", 2131714034,
         Runtime.Not_Null (Godot.Handle (Self)), [Include_Ignored_Carets_Argument'Address],
         Result.Value.Native'Address);
      return Result;
   end Get_Sorted_Carets;

   Collapse_Carets_Bind : Runtime.Method_Cache;

   procedure Collapse_Carets
     (Self        : Godot.TextEdit.TextEdit;
      From_Line   : Integer;
      From_Column : Integer;
      To_Line     : Integer;
      To_Column   : Integer;
      Inclusive   : Boolean := False) is
      From_Line_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (From_Line);
      From_Column_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (From_Column);
      To_Line_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (To_Line);
      To_Column_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (To_Column);
      Inclusive_Argument : aliased constant Interfaces.Unsigned_8 := Boolean'Pos (Inclusive);
   begin
      Runtime.Call (Collapse_Carets_Bind, "TextEdit", "collapse_carets", 228654177,
         Runtime.Not_Null (Godot.Handle (Self)), [From_Line_Argument'Address, From_Column_Argument'Address,
         To_Line_Argument'Address, To_Column_Argument'Address, Inclusive_Argument'Address], System.Null_Address);
   end Collapse_Carets;

   Merge_Overlapping_Carets_Bind : Runtime.Method_Cache;

   procedure Merge_Overlapping_Carets (Self : Godot.TextEdit.TextEdit) is
   begin
      Runtime.Call (Merge_Overlapping_Carets_Bind, "TextEdit", "merge_overlapping_carets", 3218959716,
         Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, System.Null_Address);
   end Merge_Overlapping_Carets;

   Begin_Multicaret_Edit_Bind : Runtime.Method_Cache;

   procedure Begin_Multicaret_Edit (Self : Godot.TextEdit.TextEdit) is
   begin
      Runtime.Call (Begin_Multicaret_Edit_Bind, "TextEdit", "begin_multicaret_edit", 3218959716,
         Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, System.Null_Address);
   end Begin_Multicaret_Edit;

   End_Multicaret_Edit_Bind : Runtime.Method_Cache;

   procedure End_Multicaret_Edit (Self : Godot.TextEdit.TextEdit) is
   begin
      Runtime.Call (End_Multicaret_Edit_Bind, "TextEdit", "end_multicaret_edit", 3218959716,
         Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, System.Null_Address);
   end End_Multicaret_Edit;

   Is_In_Mulitcaret_Edit_Bind : Runtime.Method_Cache;

   function Is_In_Mulitcaret_Edit (Self : Godot.TextEdit.TextEdit) return Boolean is
      Result : aliased Interfaces.Unsigned_8 := 0;
   begin
      Runtime.Call (Is_In_Mulitcaret_Edit_Bind, "TextEdit", "is_in_mulitcaret_edit", 36873697,
         Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, Result'Address);
      return Result /= 0;
   end Is_In_Mulitcaret_Edit;

   Multicaret_Edit_Ignore_Caret_Bind : Runtime.Method_Cache;

   function Multicaret_Edit_Ignore_Caret (Self : Godot.TextEdit.TextEdit; Caret_Index : Integer) return Boolean is
      Caret_Index_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Caret_Index);
      Result : aliased Interfaces.Unsigned_8 := 0;
   begin
      Runtime.Call (Multicaret_Edit_Ignore_Caret_Bind, "TextEdit", "multicaret_edit_ignore_caret", 1116898809,
         Runtime.Not_Null (Godot.Handle (Self)), [Caret_Index_Argument'Address], Result'Address);
      return Result /= 0;
   end Multicaret_Edit_Ignore_Caret;

   Is_Caret_Visible_Bind : Runtime.Method_Cache;

   function Is_Caret_Visible (Self : Godot.TextEdit.TextEdit; Caret_Index : Integer := 0) return Boolean is
      Caret_Index_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Caret_Index);
      Result : aliased Interfaces.Unsigned_8 := 0;
   begin
      Runtime.Call (Is_Caret_Visible_Bind, "TextEdit", "is_caret_visible", 1051549951,
         Runtime.Not_Null (Godot.Handle (Self)), [Caret_Index_Argument'Address], Result'Address);
      return Result /= 0;
   end Is_Caret_Visible;

   Get_Caret_Draw_Pos_Bind : Runtime.Method_Cache;

   function Get_Caret_Draw_Pos (Self : Godot.TextEdit.TextEdit; Caret_Index : Integer := 0) return Godot.Vector2 is
      Caret_Index_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Caret_Index);
      Result : aliased Godot.Vector2;
   begin
      Runtime.Call (Get_Caret_Draw_Pos_Bind, "TextEdit", "get_caret_draw_pos", 478253731,
         Runtime.Not_Null (Godot.Handle (Self)), [Caret_Index_Argument'Address], Result'Address);
      return Result;
   end Get_Caret_Draw_Pos;

   Set_Caret_Line_Bind : Runtime.Method_Cache;

   procedure Set_Caret_Line
     (Self            : Godot.TextEdit.TextEdit;
      Line            : Integer;
      Adjust_Viewport : Boolean := True;
      Can_Be_Hidden   : Boolean := True;
      Wrap_Index      : Integer := 0;
      Caret_Index     : Integer := 0) is
      Line_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Line);
      Adjust_Viewport_Argument : aliased constant Interfaces.Unsigned_8 := Boolean'Pos (Adjust_Viewport);
      Can_Be_Hidden_Argument : aliased constant Interfaces.Unsigned_8 := Boolean'Pos (Can_Be_Hidden);
      Wrap_Index_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Wrap_Index);
      Caret_Index_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Caret_Index);
   begin
      Runtime.Call (Set_Caret_Line_Bind, "TextEdit", "set_caret_line", 1302582944,
         Runtime.Not_Null (Godot.Handle (Self)), [Line_Argument'Address, Adjust_Viewport_Argument'Address,
         Can_Be_Hidden_Argument'Address, Wrap_Index_Argument'Address, Caret_Index_Argument'Address],
         System.Null_Address);
   end Set_Caret_Line;

   Get_Caret_Line_Bind : Runtime.Method_Cache;

   function Get_Caret_Line (Self : Godot.TextEdit.TextEdit; Caret_Index : Integer := 0) return Integer is
      Caret_Index_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Caret_Index);
      Result : aliased Interfaces.Integer_64 := 0;
   begin
      Runtime.Call (Get_Caret_Line_Bind, "TextEdit", "get_caret_line", 1591665591,
         Runtime.Not_Null (Godot.Handle (Self)), [Caret_Index_Argument'Address], Result'Address);
      return Integer (Result);
   end Get_Caret_Line;

   Set_Caret_Column_Bind : Runtime.Method_Cache;

   procedure Set_Caret_Column
     (Self            : Godot.TextEdit.TextEdit;
      Column          : Integer;
      Adjust_Viewport : Boolean := True;
      Caret_Index     : Integer := 0) is
      Column_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Column);
      Adjust_Viewport_Argument : aliased constant Interfaces.Unsigned_8 := Boolean'Pos (Adjust_Viewport);
      Caret_Index_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Caret_Index);
   begin
      Runtime.Call (Set_Caret_Column_Bind, "TextEdit", "set_caret_column", 3796796178,
         Runtime.Not_Null (Godot.Handle (Self)), [Column_Argument'Address, Adjust_Viewport_Argument'Address,
         Caret_Index_Argument'Address], System.Null_Address);
   end Set_Caret_Column;

   Get_Caret_Column_Bind : Runtime.Method_Cache;

   function Get_Caret_Column (Self : Godot.TextEdit.TextEdit; Caret_Index : Integer := 0) return Integer is
      Caret_Index_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Caret_Index);
      Result : aliased Interfaces.Integer_64 := 0;
   begin
      Runtime.Call (Get_Caret_Column_Bind, "TextEdit", "get_caret_column", 1591665591,
         Runtime.Not_Null (Godot.Handle (Self)), [Caret_Index_Argument'Address], Result'Address);
      return Integer (Result);
   end Get_Caret_Column;

   Get_Next_Composite_Character_Column_Bind : Runtime.Method_Cache;

   function Get_Next_Composite_Character_Column
     (Self   : Godot.TextEdit.TextEdit;
      Line   : Integer;
      Column : Integer) return Integer is
      Line_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Line);
      Column_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Column);
      Result : aliased Interfaces.Integer_64 := 0;
   begin
      Runtime.Call (Get_Next_Composite_Character_Column_Bind, "TextEdit", "get_next_composite_character_column",
         3175239445, Runtime.Not_Null (Godot.Handle (Self)), [Line_Argument'Address, Column_Argument'Address],
         Result'Address);
      return Integer (Result);
   end Get_Next_Composite_Character_Column;

   Get_Previous_Composite_Character_Column_Bind : Runtime.Method_Cache;

   function Get_Previous_Composite_Character_Column
     (Self   : Godot.TextEdit.TextEdit;
      Line   : Integer;
      Column : Integer) return Integer is
      Line_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Line);
      Column_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Column);
      Result : aliased Interfaces.Integer_64 := 0;
   begin
      Runtime.Call (Get_Previous_Composite_Character_Column_Bind, "TextEdit",
         "get_previous_composite_character_column", 3175239445, Runtime.Not_Null (Godot.Handle (Self)),
         [Line_Argument'Address, Column_Argument'Address], Result'Address);
      return Integer (Result);
   end Get_Previous_Composite_Character_Column;

   Get_Caret_Wrap_Index_Bind : Runtime.Method_Cache;

   function Get_Caret_Wrap_Index (Self : Godot.TextEdit.TextEdit; Caret_Index : Integer := 0) return Integer is
      Caret_Index_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Caret_Index);
      Result : aliased Interfaces.Integer_64 := 0;
   begin
      Runtime.Call (Get_Caret_Wrap_Index_Bind, "TextEdit", "get_caret_wrap_index", 1591665591,
         Runtime.Not_Null (Godot.Handle (Self)), [Caret_Index_Argument'Address], Result'Address);
      return Integer (Result);
   end Get_Caret_Wrap_Index;

   Get_Word_Under_Caret_Bind : Runtime.Method_Cache;

   function Get_Word_Under_Caret (Self : Godot.TextEdit.TextEdit; Caret_Index : Integer := -1) return Godot.GString is
      Caret_Index_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Caret_Index);
      Result : aliased Godot.GString;
   begin
      Runtime.Call (Get_Word_Under_Caret_Bind, "TextEdit", "get_word_under_caret", 3929349208,
         Runtime.Not_Null (Godot.Handle (Self)), [Caret_Index_Argument'Address], Result.Value.Native'Address);
      return Result;
   end Get_Word_Under_Caret;

   Set_Use_Default_Word_Separators_Bind : Runtime.Method_Cache;

   procedure Set_Use_Default_Word_Separators (Self : Godot.TextEdit.TextEdit; Enabled : Boolean) is
      Enabled_Argument : aliased constant Interfaces.Unsigned_8 := Boolean'Pos (Enabled);
   begin
      Runtime.Call (Set_Use_Default_Word_Separators_Bind, "TextEdit", "set_use_default_word_separators", 2586408642,
         Runtime.Not_Null (Godot.Handle (Self)), [Enabled_Argument'Address], System.Null_Address);
   end Set_Use_Default_Word_Separators;

   Is_Default_Word_Separators_Enabled_Bind : Runtime.Method_Cache;

   function Is_Default_Word_Separators_Enabled (Self : Godot.TextEdit.TextEdit) return Boolean is
      Result : aliased Interfaces.Unsigned_8 := 0;
   begin
      Runtime.Call (Is_Default_Word_Separators_Enabled_Bind, "TextEdit", "is_default_word_separators_enabled",
         36873697, Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, Result'Address);
      return Result /= 0;
   end Is_Default_Word_Separators_Enabled;

   Set_Use_Custom_Word_Separators_Bind : Runtime.Method_Cache;

   procedure Set_Use_Custom_Word_Separators (Self : Godot.TextEdit.TextEdit; Enabled : Boolean) is
      Enabled_Argument : aliased constant Interfaces.Unsigned_8 := Boolean'Pos (Enabled);
   begin
      Runtime.Call (Set_Use_Custom_Word_Separators_Bind, "TextEdit", "set_use_custom_word_separators", 2586408642,
         Runtime.Not_Null (Godot.Handle (Self)), [Enabled_Argument'Address], System.Null_Address);
   end Set_Use_Custom_Word_Separators;

   Is_Custom_Word_Separators_Enabled_Bind : Runtime.Method_Cache;

   function Is_Custom_Word_Separators_Enabled (Self : Godot.TextEdit.TextEdit) return Boolean is
      Result : aliased Interfaces.Unsigned_8 := 0;
   begin
      Runtime.Call (Is_Custom_Word_Separators_Enabled_Bind, "TextEdit", "is_custom_word_separators_enabled", 36873697,
         Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, Result'Address);
      return Result /= 0;
   end Is_Custom_Word_Separators_Enabled;

   Set_Custom_Word_Separators_Bind : Runtime.Method_Cache;

   procedure Set_Custom_Word_Separators (Self : Godot.TextEdit.TextEdit; Custom_Word_Separators : Godot.GString) is
   begin
      Runtime.Call (Set_Custom_Word_Separators_Bind, "TextEdit", "set_custom_word_separators", 83702148,
         Runtime.Not_Null (Godot.Handle (Self)), [Custom_Word_Separators.Value.Native'Address], System.Null_Address);
   end Set_Custom_Word_Separators;

   Get_Custom_Word_Separators_Bind : Runtime.Method_Cache;

   function Get_Custom_Word_Separators (Self : Godot.TextEdit.TextEdit) return Godot.GString is
      Result : aliased Godot.GString;
   begin
      Runtime.Call (Get_Custom_Word_Separators_Bind, "TextEdit", "get_custom_word_separators", 201670096,
         Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, Result.Value.Native'Address);
      return Result;
   end Get_Custom_Word_Separators;

   Set_Selecting_Enabled_Bind : Runtime.Method_Cache;

   procedure Set_Selecting_Enabled (Self : Godot.TextEdit.TextEdit; Enable : Boolean) is
      Enable_Argument : aliased constant Interfaces.Unsigned_8 := Boolean'Pos (Enable);
   begin
      Runtime.Call (Set_Selecting_Enabled_Bind, "TextEdit", "set_selecting_enabled", 2586408642,
         Runtime.Not_Null (Godot.Handle (Self)), [Enable_Argument'Address], System.Null_Address);
   end Set_Selecting_Enabled;

   Is_Selecting_Enabled_Bind : Runtime.Method_Cache;

   function Is_Selecting_Enabled (Self : Godot.TextEdit.TextEdit) return Boolean is
      Result : aliased Interfaces.Unsigned_8 := 0;
   begin
      Runtime.Call (Is_Selecting_Enabled_Bind, "TextEdit", "is_selecting_enabled", 36873697,
         Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, Result'Address);
      return Result /= 0;
   end Is_Selecting_Enabled;

   Set_Deselect_On_Focus_Loss_Enabled_Bind : Runtime.Method_Cache;

   procedure Set_Deselect_On_Focus_Loss_Enabled (Self : Godot.TextEdit.TextEdit; Enable : Boolean) is
      Enable_Argument : aliased constant Interfaces.Unsigned_8 := Boolean'Pos (Enable);
   begin
      Runtime.Call (Set_Deselect_On_Focus_Loss_Enabled_Bind, "TextEdit", "set_deselect_on_focus_loss_enabled",
         2586408642, Runtime.Not_Null (Godot.Handle (Self)), [Enable_Argument'Address], System.Null_Address);
   end Set_Deselect_On_Focus_Loss_Enabled;

   Is_Deselect_On_Focus_Loss_Enabled_Bind : Runtime.Method_Cache;

   function Is_Deselect_On_Focus_Loss_Enabled (Self : Godot.TextEdit.TextEdit) return Boolean is
      Result : aliased Interfaces.Unsigned_8 := 0;
   begin
      Runtime.Call (Is_Deselect_On_Focus_Loss_Enabled_Bind, "TextEdit", "is_deselect_on_focus_loss_enabled", 36873697,
         Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, Result'Address);
      return Result /= 0;
   end Is_Deselect_On_Focus_Loss_Enabled;

   Set_Drag_And_Drop_Selection_Enabled_Bind : Runtime.Method_Cache;

   procedure Set_Drag_And_Drop_Selection_Enabled (Self : Godot.TextEdit.TextEdit; Enable : Boolean) is
      Enable_Argument : aliased constant Interfaces.Unsigned_8 := Boolean'Pos (Enable);
   begin
      Runtime.Call (Set_Drag_And_Drop_Selection_Enabled_Bind, "TextEdit", "set_drag_and_drop_selection_enabled",
         2586408642, Runtime.Not_Null (Godot.Handle (Self)), [Enable_Argument'Address], System.Null_Address);
   end Set_Drag_And_Drop_Selection_Enabled;

   Is_Drag_And_Drop_Selection_Enabled_Bind : Runtime.Method_Cache;

   function Is_Drag_And_Drop_Selection_Enabled (Self : Godot.TextEdit.TextEdit) return Boolean is
      Result : aliased Interfaces.Unsigned_8 := 0;
   begin
      Runtime.Call (Is_Drag_And_Drop_Selection_Enabled_Bind, "TextEdit", "is_drag_and_drop_selection_enabled",
         36873697, Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, Result'Address);
      return Result /= 0;
   end Is_Drag_And_Drop_Selection_Enabled;

   Set_Selection_Mode_Bind : Runtime.Method_Cache;

   procedure Set_Selection_Mode (Self : Godot.TextEdit.TextEdit; Mode : Godot.TextEdit.SelectionMode) is
      Mode_Argument : aliased constant Interfaces.Integer_64 := Godot.TextEdit.SelectionMode'Enum_Rep (Mode);
   begin
      Runtime.Call (Set_Selection_Mode_Bind, "TextEdit", "set_selection_mode", 1658801786,
         Runtime.Not_Null (Godot.Handle (Self)), [Mode_Argument'Address], System.Null_Address);
   end Set_Selection_Mode;

   Get_Selection_Mode_Bind : Runtime.Method_Cache;

   function Get_Selection_Mode (Self : Godot.TextEdit.TextEdit) return Godot.TextEdit.SelectionMode is
      Result : aliased Interfaces.Integer_64 := 0;
   begin
      Runtime.Call (Get_Selection_Mode_Bind, "TextEdit", "get_selection_mode", 3750106938,
         Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, Result'Address);
      return Godot.TextEdit.SelectionMode'Enum_Val (Result);
   end Get_Selection_Mode;

   Select_All_Bind : Runtime.Method_Cache;

   procedure Select_All (Self : Godot.TextEdit.TextEdit) is
   begin
      Runtime.Call (Select_All_Bind, "TextEdit", "select_all", 3218959716, Runtime.Not_Null (Godot.Handle (Self)),
         Runtime.NO_ARGUMENTS, System.Null_Address);
   end Select_All;

   Select_Word_Under_Caret_Bind : Runtime.Method_Cache;

   procedure Select_Word_Under_Caret (Self : Godot.TextEdit.TextEdit; Caret_Index : Integer := -1) is
      Caret_Index_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Caret_Index);
   begin
      Runtime.Call (Select_Word_Under_Caret_Bind, "TextEdit", "select_word_under_caret", 1025054187,
         Runtime.Not_Null (Godot.Handle (Self)), [Caret_Index_Argument'Address], System.Null_Address);
   end Select_Word_Under_Caret;

   Add_Selection_For_Next_Occurrence_Bind : Runtime.Method_Cache;

   procedure Add_Selection_For_Next_Occurrence (Self : Godot.TextEdit.TextEdit) is
   begin
      Runtime.Call (Add_Selection_For_Next_Occurrence_Bind, "TextEdit", "add_selection_for_next_occurrence",
         3218959716, Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, System.Null_Address);
   end Add_Selection_For_Next_Occurrence;

   Skip_Selection_For_Next_Occurrence_Bind : Runtime.Method_Cache;

   procedure Skip_Selection_For_Next_Occurrence (Self : Godot.TextEdit.TextEdit) is
   begin
      Runtime.Call (Skip_Selection_For_Next_Occurrence_Bind, "TextEdit", "skip_selection_for_next_occurrence",
         3218959716, Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, System.Null_Address);
   end Skip_Selection_For_Next_Occurrence;

   Select_Value_Bind : Runtime.Method_Cache;

   procedure Select_Value
     (Self          : Godot.TextEdit.TextEdit;
      Origin_Line   : Integer;
      Origin_Column : Integer;
      Caret_Line    : Integer;
      Caret_Column  : Integer;
      Caret_Index   : Integer := 0) is
      Origin_Line_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Origin_Line);
      Origin_Column_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Origin_Column);
      Caret_Line_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Caret_Line);
      Caret_Column_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Caret_Column);
      Caret_Index_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Caret_Index);
   begin
      Runtime.Call (Select_Value_Bind, "TextEdit", "select", 2560984452, Runtime.Not_Null (Godot.Handle (Self)),
         [Origin_Line_Argument'Address, Origin_Column_Argument'Address, Caret_Line_Argument'Address,
         Caret_Column_Argument'Address, Caret_Index_Argument'Address], System.Null_Address);
   end Select_Value;

   Has_Selection_Bind : Runtime.Method_Cache;

   function Has_Selection (Self : Godot.TextEdit.TextEdit; Caret_Index : Integer := -1) return Boolean is
      Caret_Index_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Caret_Index);
      Result : aliased Interfaces.Unsigned_8 := 0;
   begin
      Runtime.Call (Has_Selection_Bind, "TextEdit", "has_selection", 2824505868,
         Runtime.Not_Null (Godot.Handle (Self)), [Caret_Index_Argument'Address], Result'Address);
      return Result /= 0;
   end Has_Selection;

   Get_Selected_Text_Bind : Runtime.Method_Cache;

   function Get_Selected_Text (Self : Godot.TextEdit.TextEdit; Caret_Index : Integer := -1) return Godot.GString is
      Caret_Index_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Caret_Index);
      Result : aliased Godot.GString;
   begin
      Runtime.Call (Get_Selected_Text_Bind, "TextEdit", "get_selected_text", 2309358862,
         Runtime.Not_Null (Godot.Handle (Self)), [Caret_Index_Argument'Address], Result.Value.Native'Address);
      return Result;
   end Get_Selected_Text;

   Get_Selection_At_Line_Column_Bind : Runtime.Method_Cache;

   function Get_Selection_At_Line_Column
     (Self            : Godot.TextEdit.TextEdit;
      Line            : Integer;
      Column          : Integer;
      Include_Edges   : Boolean := True;
      Only_Selections : Boolean := True) return Integer is
      Line_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Line);
      Column_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Column);
      Include_Edges_Argument : aliased constant Interfaces.Unsigned_8 := Boolean'Pos (Include_Edges);
      Only_Selections_Argument : aliased constant Interfaces.Unsigned_8 := Boolean'Pos (Only_Selections);
      Result : aliased Interfaces.Integer_64 := 0;
   begin
      Runtime.Call (Get_Selection_At_Line_Column_Bind, "TextEdit", "get_selection_at_line_column", 1810224333,
         Runtime.Not_Null (Godot.Handle (Self)), [Line_Argument'Address, Column_Argument'Address,
         Include_Edges_Argument'Address, Only_Selections_Argument'Address], Result'Address);
      return Integer (Result);
   end Get_Selection_At_Line_Column;

   Get_Line_Ranges_From_Carets_Bind : Runtime.Method_Cache;

   function Get_Line_Ranges_From_Carets
     (Self            : Godot.TextEdit.TextEdit;
      Only_Selections : Boolean := False;
      Merge_Adjacent  : Boolean := True) return Godot.GArray is
      Only_Selections_Argument : aliased constant Interfaces.Unsigned_8 := Boolean'Pos (Only_Selections);
      Merge_Adjacent_Argument : aliased constant Interfaces.Unsigned_8 := Boolean'Pos (Merge_Adjacent);
      Result : aliased Godot.GArray;
   begin
      Runtime.Call (Get_Line_Ranges_From_Carets_Bind, "TextEdit", "get_line_ranges_from_carets", 2393089247,
         Runtime.Not_Null (Godot.Handle (Self)), [Only_Selections_Argument'Address, Merge_Adjacent_Argument'Address],
         Result.Value.Native'Address);
      return Result;
   end Get_Line_Ranges_From_Carets;

   Get_Selection_Origin_Line_Bind : Runtime.Method_Cache;

   function Get_Selection_Origin_Line (Self : Godot.TextEdit.TextEdit; Caret_Index : Integer := 0) return Integer is
      Caret_Index_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Caret_Index);
      Result : aliased Interfaces.Integer_64 := 0;
   begin
      Runtime.Call (Get_Selection_Origin_Line_Bind, "TextEdit", "get_selection_origin_line", 1591665591,
         Runtime.Not_Null (Godot.Handle (Self)), [Caret_Index_Argument'Address], Result'Address);
      return Integer (Result);
   end Get_Selection_Origin_Line;

   Get_Selection_Origin_Column_Bind : Runtime.Method_Cache;

   function Get_Selection_Origin_Column (Self : Godot.TextEdit.TextEdit; Caret_Index : Integer := 0) return Integer is
      Caret_Index_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Caret_Index);
      Result : aliased Interfaces.Integer_64 := 0;
   begin
      Runtime.Call (Get_Selection_Origin_Column_Bind, "TextEdit", "get_selection_origin_column", 1591665591,
         Runtime.Not_Null (Godot.Handle (Self)), [Caret_Index_Argument'Address], Result'Address);
      return Integer (Result);
   end Get_Selection_Origin_Column;

   Set_Selection_Origin_Line_Bind : Runtime.Method_Cache;

   procedure Set_Selection_Origin_Line
     (Self          : Godot.TextEdit.TextEdit;
      Line          : Integer;
      Can_Be_Hidden : Boolean := True;
      Wrap_Index    : Integer := -1;
      Caret_Index   : Integer := 0) is
      Line_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Line);
      Can_Be_Hidden_Argument : aliased constant Interfaces.Unsigned_8 := Boolean'Pos (Can_Be_Hidden);
      Wrap_Index_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Wrap_Index);
      Caret_Index_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Caret_Index);
   begin
      Runtime.Call (Set_Selection_Origin_Line_Bind, "TextEdit", "set_selection_origin_line", 195434140,
         Runtime.Not_Null (Godot.Handle (Self)), [Line_Argument'Address, Can_Be_Hidden_Argument'Address,
         Wrap_Index_Argument'Address, Caret_Index_Argument'Address], System.Null_Address);
   end Set_Selection_Origin_Line;

   Set_Selection_Origin_Column_Bind : Runtime.Method_Cache;

   procedure Set_Selection_Origin_Column
     (Self        : Godot.TextEdit.TextEdit;
      Column      : Integer;
      Caret_Index : Integer := 0) is
      Column_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Column);
      Caret_Index_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Caret_Index);
   begin
      Runtime.Call (Set_Selection_Origin_Column_Bind, "TextEdit", "set_selection_origin_column", 2230941749,
         Runtime.Not_Null (Godot.Handle (Self)), [Column_Argument'Address, Caret_Index_Argument'Address],
         System.Null_Address);
   end Set_Selection_Origin_Column;

   Get_Selection_From_Line_Bind : Runtime.Method_Cache;

   function Get_Selection_From_Line (Self : Godot.TextEdit.TextEdit; Caret_Index : Integer := 0) return Integer is
      Caret_Index_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Caret_Index);
      Result : aliased Interfaces.Integer_64 := 0;
   begin
      Runtime.Call (Get_Selection_From_Line_Bind, "TextEdit", "get_selection_from_line", 1591665591,
         Runtime.Not_Null (Godot.Handle (Self)), [Caret_Index_Argument'Address], Result'Address);
      return Integer (Result);
   end Get_Selection_From_Line;

   Get_Selection_From_Column_Bind : Runtime.Method_Cache;

   function Get_Selection_From_Column (Self : Godot.TextEdit.TextEdit; Caret_Index : Integer := 0) return Integer is
      Caret_Index_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Caret_Index);
      Result : aliased Interfaces.Integer_64 := 0;
   begin
      Runtime.Call (Get_Selection_From_Column_Bind, "TextEdit", "get_selection_from_column", 1591665591,
         Runtime.Not_Null (Godot.Handle (Self)), [Caret_Index_Argument'Address], Result'Address);
      return Integer (Result);
   end Get_Selection_From_Column;

   Get_Selection_To_Line_Bind : Runtime.Method_Cache;

   function Get_Selection_To_Line (Self : Godot.TextEdit.TextEdit; Caret_Index : Integer := 0) return Integer is
      Caret_Index_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Caret_Index);
      Result : aliased Interfaces.Integer_64 := 0;
   begin
      Runtime.Call (Get_Selection_To_Line_Bind, "TextEdit", "get_selection_to_line", 1591665591,
         Runtime.Not_Null (Godot.Handle (Self)), [Caret_Index_Argument'Address], Result'Address);
      return Integer (Result);
   end Get_Selection_To_Line;

   Get_Selection_To_Column_Bind : Runtime.Method_Cache;

   function Get_Selection_To_Column (Self : Godot.TextEdit.TextEdit; Caret_Index : Integer := 0) return Integer is
      Caret_Index_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Caret_Index);
      Result : aliased Interfaces.Integer_64 := 0;
   begin
      Runtime.Call (Get_Selection_To_Column_Bind, "TextEdit", "get_selection_to_column", 1591665591,
         Runtime.Not_Null (Godot.Handle (Self)), [Caret_Index_Argument'Address], Result'Address);
      return Integer (Result);
   end Get_Selection_To_Column;

   Is_Caret_After_Selection_Origin_Bind : Runtime.Method_Cache;

   function Is_Caret_After_Selection_Origin
     (Self        : Godot.TextEdit.TextEdit;
      Caret_Index : Integer := 0) return Boolean is
      Caret_Index_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Caret_Index);
      Result : aliased Interfaces.Unsigned_8 := 0;
   begin
      Runtime.Call (Is_Caret_After_Selection_Origin_Bind, "TextEdit", "is_caret_after_selection_origin", 1051549951,
         Runtime.Not_Null (Godot.Handle (Self)), [Caret_Index_Argument'Address], Result'Address);
      return Result /= 0;
   end Is_Caret_After_Selection_Origin;

   Deselect_Bind : Runtime.Method_Cache;

   procedure Deselect (Self : Godot.TextEdit.TextEdit; Caret_Index : Integer := -1) is
      Caret_Index_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Caret_Index);
   begin
      Runtime.Call (Deselect_Bind, "TextEdit", "deselect", 1025054187, Runtime.Not_Null (Godot.Handle (Self)),
         [Caret_Index_Argument'Address], System.Null_Address);
   end Deselect;

   Delete_Selection_Bind : Runtime.Method_Cache;

   procedure Delete_Selection (Self : Godot.TextEdit.TextEdit; Caret_Index : Integer := -1) is
      Caret_Index_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Caret_Index);
   begin
      Runtime.Call (Delete_Selection_Bind, "TextEdit", "delete_selection", 1025054187,
         Runtime.Not_Null (Godot.Handle (Self)), [Caret_Index_Argument'Address], System.Null_Address);
   end Delete_Selection;

   Set_Selection_Handle_Enabled_Bind : Runtime.Method_Cache;

   procedure Set_Selection_Handle_Enabled (Self : Godot.TextEdit.TextEdit; Enable : Boolean) is
      Enable_Argument : aliased constant Interfaces.Unsigned_8 := Boolean'Pos (Enable);
   begin
      Runtime.Call (Set_Selection_Handle_Enabled_Bind, "TextEdit", "set_selection_handle_enabled", 2586408642,
         Runtime.Not_Null (Godot.Handle (Self)), [Enable_Argument'Address], System.Null_Address);
   end Set_Selection_Handle_Enabled;

   Is_Selection_Handle_Enabled_Bind : Runtime.Method_Cache;

   function Is_Selection_Handle_Enabled (Self : Godot.TextEdit.TextEdit) return Boolean is
      Result : aliased Interfaces.Unsigned_8 := 0;
   begin
      Runtime.Call (Is_Selection_Handle_Enabled_Bind, "TextEdit", "is_selection_handle_enabled", 36873697,
         Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, Result'Address);
      return Result /= 0;
   end Is_Selection_Handle_Enabled;

   Set_Line_Wrapping_Mode_Bind : Runtime.Method_Cache;

   procedure Set_Line_Wrapping_Mode (Self : Godot.TextEdit.TextEdit; Mode : Godot.TextEdit.LineWrappingMode) is
      Mode_Argument : aliased constant Interfaces.Integer_64 := Godot.TextEdit.LineWrappingMode'Enum_Rep (Mode);
   begin
      Runtime.Call (Set_Line_Wrapping_Mode_Bind, "TextEdit", "set_line_wrapping_mode", 2525115309,
         Runtime.Not_Null (Godot.Handle (Self)), [Mode_Argument'Address], System.Null_Address);
   end Set_Line_Wrapping_Mode;

   Get_Line_Wrapping_Mode_Bind : Runtime.Method_Cache;

   function Get_Line_Wrapping_Mode (Self : Godot.TextEdit.TextEdit) return Godot.TextEdit.LineWrappingMode is
      Result : aliased Interfaces.Integer_64 := 0;
   begin
      Runtime.Call (Get_Line_Wrapping_Mode_Bind, "TextEdit", "get_line_wrapping_mode", 3562716114,
         Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, Result'Address);
      return Godot.TextEdit.LineWrappingMode'Enum_Val (Result);
   end Get_Line_Wrapping_Mode;

   Set_Autowrap_Mode_Bind : Runtime.Method_Cache;

   procedure Set_Autowrap_Mode (Self : Godot.TextEdit.TextEdit; Autowrap_Mode : Godot.TextServer.AutowrapMode) is
      Autowrap_Mode_Argument : aliased constant Interfaces.Integer_64 :=
        Godot.TextServer.AutowrapMode'Enum_Rep (Autowrap_Mode);
   begin
      Runtime.Call (Set_Autowrap_Mode_Bind, "TextEdit", "set_autowrap_mode", 3289138044,
         Runtime.Not_Null (Godot.Handle (Self)), [Autowrap_Mode_Argument'Address], System.Null_Address);
   end Set_Autowrap_Mode;

   Get_Autowrap_Mode_Bind : Runtime.Method_Cache;

   function Get_Autowrap_Mode (Self : Godot.TextEdit.TextEdit) return Godot.TextServer.AutowrapMode is
      Result : aliased Interfaces.Integer_64 := 0;
   begin
      Runtime.Call (Get_Autowrap_Mode_Bind, "TextEdit", "get_autowrap_mode", 1549071663,
         Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, Result'Address);
      return Godot.TextServer.AutowrapMode'Enum_Val (Result);
   end Get_Autowrap_Mode;

   Is_Line_Wrapped_Bind : Runtime.Method_Cache;

   function Is_Line_Wrapped (Self : Godot.TextEdit.TextEdit; Line : Integer) return Boolean is
      Line_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Line);
      Result : aliased Interfaces.Unsigned_8 := 0;
   begin
      Runtime.Call (Is_Line_Wrapped_Bind, "TextEdit", "is_line_wrapped", 1116898809,
         Runtime.Not_Null (Godot.Handle (Self)), [Line_Argument'Address], Result'Address);
      return Result /= 0;
   end Is_Line_Wrapped;

   Get_Line_Wrap_Count_Bind : Runtime.Method_Cache;

   function Get_Line_Wrap_Count (Self : Godot.TextEdit.TextEdit; Line : Integer) return Integer is
      Line_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Line);
      Result : aliased Interfaces.Integer_64 := 0;
   begin
      Runtime.Call (Get_Line_Wrap_Count_Bind, "TextEdit", "get_line_wrap_count", 923996154,
         Runtime.Not_Null (Godot.Handle (Self)), [Line_Argument'Address], Result'Address);
      return Integer (Result);
   end Get_Line_Wrap_Count;

   Get_Line_Wrap_Index_At_Column_Bind : Runtime.Method_Cache;

   function Get_Line_Wrap_Index_At_Column
     (Self   : Godot.TextEdit.TextEdit;
      Line   : Integer;
      Column : Integer) return Integer is
      Line_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Line);
      Column_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Column);
      Result : aliased Interfaces.Integer_64 := 0;
   begin
      Runtime.Call (Get_Line_Wrap_Index_At_Column_Bind, "TextEdit", "get_line_wrap_index_at_column", 3175239445,
         Runtime.Not_Null (Godot.Handle (Self)), [Line_Argument'Address, Column_Argument'Address], Result'Address);
      return Integer (Result);
   end Get_Line_Wrap_Index_At_Column;

   Get_Line_Wrapped_Text_Bind : Runtime.Method_Cache;

   function Get_Line_Wrapped_Text (Self : Godot.TextEdit.TextEdit; Line : Integer) return Godot.PackedStringArray is
      Line_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Line);
      Result : aliased Godot.PackedStringArray;
   begin
      Runtime.Call (Get_Line_Wrapped_Text_Bind, "TextEdit", "get_line_wrapped_text", 647634434,
         Runtime.Not_Null (Godot.Handle (Self)), [Line_Argument'Address], Result.Value.Native'Address);
      return Result;
   end Get_Line_Wrapped_Text;

   Set_Smooth_Scroll_Enabled_Bind : Runtime.Method_Cache;

   procedure Set_Smooth_Scroll_Enabled (Self : Godot.TextEdit.TextEdit; Enable : Boolean) is
      Enable_Argument : aliased constant Interfaces.Unsigned_8 := Boolean'Pos (Enable);
   begin
      Runtime.Call (Set_Smooth_Scroll_Enabled_Bind, "TextEdit", "set_smooth_scroll_enabled", 2586408642,
         Runtime.Not_Null (Godot.Handle (Self)), [Enable_Argument'Address], System.Null_Address);
   end Set_Smooth_Scroll_Enabled;

   Is_Smooth_Scroll_Enabled_Bind : Runtime.Method_Cache;

   function Is_Smooth_Scroll_Enabled (Self : Godot.TextEdit.TextEdit) return Boolean is
      Result : aliased Interfaces.Unsigned_8 := 0;
   begin
      Runtime.Call (Is_Smooth_Scroll_Enabled_Bind, "TextEdit", "is_smooth_scroll_enabled", 36873697,
         Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, Result'Address);
      return Result /= 0;
   end Is_Smooth_Scroll_Enabled;

   Get_V_Scroll_Bar_Bind : Runtime.Method_Cache;

   function Get_V_Scroll_Bar (Self : Godot.TextEdit.TextEdit) return Godot.VScrollBar.VScrollBar'Class is
      Result : aliased System.Address := System.Null_Address;
   begin
      Runtime.Call (Get_V_Scroll_Bar_Bind, "TextEdit", "get_v_scroll_bar", 3226026593,
         Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, Result'Address);
      return Godot.VScrollBar.VScrollBar'Class (Runtime.Wrap (Result, Godot.VScrollBar.VScrollBar'Tag, Owned => False));
   end Get_V_Scroll_Bar;

   Get_H_Scroll_Bar_Bind : Runtime.Method_Cache;

   function Get_H_Scroll_Bar (Self : Godot.TextEdit.TextEdit) return Godot.HScrollBar.HScrollBar'Class is
      Result : aliased System.Address := System.Null_Address;
   begin
      Runtime.Call (Get_H_Scroll_Bar_Bind, "TextEdit", "get_h_scroll_bar", 3774687988,
         Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, Result'Address);
      return Godot.HScrollBar.HScrollBar'Class (Runtime.Wrap (Result, Godot.HScrollBar.HScrollBar'Tag, Owned => False));
   end Get_H_Scroll_Bar;

   Set_V_Scroll_Bind : Runtime.Method_Cache;

   procedure Set_V_Scroll (Self : Godot.TextEdit.TextEdit; Value : Long_Float) is
      Value_Argument : aliased constant Long_Float := Value;
   begin
      Runtime.Call (Set_V_Scroll_Bind, "TextEdit", "set_v_scroll", 373806689, Runtime.Not_Null (Godot.Handle (Self)),
         [Value_Argument'Address], System.Null_Address);
   end Set_V_Scroll;

   Get_V_Scroll_Bind : Runtime.Method_Cache;

   function Get_V_Scroll (Self : Godot.TextEdit.TextEdit) return Long_Float is
      Result : aliased Long_Float := 0.0;
   begin
      Runtime.Call (Get_V_Scroll_Bind, "TextEdit", "get_v_scroll", 1740695150, Runtime.Not_Null (Godot.Handle (Self)),
         Runtime.NO_ARGUMENTS, Result'Address);
      return Result;
   end Get_V_Scroll;

   Set_H_Scroll_Bind : Runtime.Method_Cache;

   procedure Set_H_Scroll (Self : Godot.TextEdit.TextEdit; Value : Integer) is
      Value_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Value);
   begin
      Runtime.Call (Set_H_Scroll_Bind, "TextEdit", "set_h_scroll", 1286410249, Runtime.Not_Null (Godot.Handle (Self)),
         [Value_Argument'Address], System.Null_Address);
   end Set_H_Scroll;

   Get_H_Scroll_Bind : Runtime.Method_Cache;

   function Get_H_Scroll (Self : Godot.TextEdit.TextEdit) return Integer is
      Result : aliased Interfaces.Integer_64 := 0;
   begin
      Runtime.Call (Get_H_Scroll_Bind, "TextEdit", "get_h_scroll", 3905245786, Runtime.Not_Null (Godot.Handle (Self)),
         Runtime.NO_ARGUMENTS, Result'Address);
      return Integer (Result);
   end Get_H_Scroll;

   Set_Scroll_Past_End_Of_File_Enabled_Bind : Runtime.Method_Cache;

   procedure Set_Scroll_Past_End_Of_File_Enabled (Self : Godot.TextEdit.TextEdit; Enable : Boolean) is
      Enable_Argument : aliased constant Interfaces.Unsigned_8 := Boolean'Pos (Enable);
   begin
      Runtime.Call (Set_Scroll_Past_End_Of_File_Enabled_Bind, "TextEdit", "set_scroll_past_end_of_file_enabled",
         2586408642, Runtime.Not_Null (Godot.Handle (Self)), [Enable_Argument'Address], System.Null_Address);
   end Set_Scroll_Past_End_Of_File_Enabled;

   Is_Scroll_Past_End_Of_File_Enabled_Bind : Runtime.Method_Cache;

   function Is_Scroll_Past_End_Of_File_Enabled (Self : Godot.TextEdit.TextEdit) return Boolean is
      Result : aliased Interfaces.Unsigned_8 := 0;
   begin
      Runtime.Call (Is_Scroll_Past_End_Of_File_Enabled_Bind, "TextEdit", "is_scroll_past_end_of_file_enabled",
         36873697, Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, Result'Address);
      return Result /= 0;
   end Is_Scroll_Past_End_Of_File_Enabled;

   Set_V_Scroll_Speed_Bind : Runtime.Method_Cache;

   procedure Set_V_Scroll_Speed (Self : Godot.TextEdit.TextEdit; Speed : Float) is
      Speed_Argument : aliased constant Long_Float := Long_Float (Speed);
   begin
      Runtime.Call (Set_V_Scroll_Speed_Bind, "TextEdit", "set_v_scroll_speed", 373806689,
         Runtime.Not_Null (Godot.Handle (Self)), [Speed_Argument'Address], System.Null_Address);
   end Set_V_Scroll_Speed;

   Get_V_Scroll_Speed_Bind : Runtime.Method_Cache;

   function Get_V_Scroll_Speed (Self : Godot.TextEdit.TextEdit) return Float is
      Result : aliased Long_Float := 0.0;
   begin
      Runtime.Call (Get_V_Scroll_Speed_Bind, "TextEdit", "get_v_scroll_speed", 1740695150,
         Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, Result'Address);
      return Float (Result);
   end Get_V_Scroll_Speed;

   Set_Fit_Content_Height_Enabled_Bind : Runtime.Method_Cache;

   procedure Set_Fit_Content_Height_Enabled (Self : Godot.TextEdit.TextEdit; Enabled : Boolean) is
      Enabled_Argument : aliased constant Interfaces.Unsigned_8 := Boolean'Pos (Enabled);
   begin
      Runtime.Call (Set_Fit_Content_Height_Enabled_Bind, "TextEdit", "set_fit_content_height_enabled", 2586408642,
         Runtime.Not_Null (Godot.Handle (Self)), [Enabled_Argument'Address], System.Null_Address);
   end Set_Fit_Content_Height_Enabled;

   Is_Fit_Content_Height_Enabled_Bind : Runtime.Method_Cache;

   function Is_Fit_Content_Height_Enabled (Self : Godot.TextEdit.TextEdit) return Boolean is
      Result : aliased Interfaces.Unsigned_8 := 0;
   begin
      Runtime.Call (Is_Fit_Content_Height_Enabled_Bind, "TextEdit", "is_fit_content_height_enabled", 36873697,
         Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, Result'Address);
      return Result /= 0;
   end Is_Fit_Content_Height_Enabled;

   Set_Fit_Content_Width_Enabled_Bind : Runtime.Method_Cache;

   procedure Set_Fit_Content_Width_Enabled (Self : Godot.TextEdit.TextEdit; Enabled : Boolean) is
      Enabled_Argument : aliased constant Interfaces.Unsigned_8 := Boolean'Pos (Enabled);
   begin
      Runtime.Call (Set_Fit_Content_Width_Enabled_Bind, "TextEdit", "set_fit_content_width_enabled", 2586408642,
         Runtime.Not_Null (Godot.Handle (Self)), [Enabled_Argument'Address], System.Null_Address);
   end Set_Fit_Content_Width_Enabled;

   Is_Fit_Content_Width_Enabled_Bind : Runtime.Method_Cache;

   function Is_Fit_Content_Width_Enabled (Self : Godot.TextEdit.TextEdit) return Boolean is
      Result : aliased Interfaces.Unsigned_8 := 0;
   begin
      Runtime.Call (Is_Fit_Content_Width_Enabled_Bind, "TextEdit", "is_fit_content_width_enabled", 36873697,
         Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, Result'Address);
      return Result /= 0;
   end Is_Fit_Content_Width_Enabled;

   Get_Scroll_Pos_For_Line_Bind : Runtime.Method_Cache;

   function Get_Scroll_Pos_For_Line
     (Self       : Godot.TextEdit.TextEdit;
      Line       : Integer;
      Wrap_Index : Integer := 0) return Long_Float is
      Line_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Line);
      Wrap_Index_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Wrap_Index);
      Result : aliased Long_Float := 0.0;
   begin
      Runtime.Call (Get_Scroll_Pos_For_Line_Bind, "TextEdit", "get_scroll_pos_for_line", 3929084198,
         Runtime.Not_Null (Godot.Handle (Self)), [Line_Argument'Address, Wrap_Index_Argument'Address], Result'Address);
      return Result;
   end Get_Scroll_Pos_For_Line;

   Set_Line_As_First_Visible_Bind : Runtime.Method_Cache;

   procedure Set_Line_As_First_Visible
     (Self       : Godot.TextEdit.TextEdit;
      Line       : Integer;
      Wrap_Index : Integer := 0) is
      Line_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Line);
      Wrap_Index_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Wrap_Index);
   begin
      Runtime.Call (Set_Line_As_First_Visible_Bind, "TextEdit", "set_line_as_first_visible", 2230941749,
         Runtime.Not_Null (Godot.Handle (Self)), [Line_Argument'Address, Wrap_Index_Argument'Address],
         System.Null_Address);
   end Set_Line_As_First_Visible;

   Get_First_Visible_Line_Bind : Runtime.Method_Cache;

   function Get_First_Visible_Line (Self : Godot.TextEdit.TextEdit) return Integer is
      Result : aliased Interfaces.Integer_64 := 0;
   begin
      Runtime.Call (Get_First_Visible_Line_Bind, "TextEdit", "get_first_visible_line", 3905245786,
         Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, Result'Address);
      return Integer (Result);
   end Get_First_Visible_Line;

   Is_Line_In_Viewport_Bind : Runtime.Method_Cache;

   function Is_Line_In_Viewport (Self : Godot.TextEdit.TextEdit; Line : Integer) return Boolean is
      Line_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Line);
      Result : aliased Interfaces.Unsigned_8 := 0;
   begin
      Runtime.Call (Is_Line_In_Viewport_Bind, "TextEdit", "is_line_in_viewport", 1116898809,
         Runtime.Not_Null (Godot.Handle (Self)), [Line_Argument'Address], Result'Address);
      return Result /= 0;
   end Is_Line_In_Viewport;

   Set_Line_As_Center_Visible_Bind : Runtime.Method_Cache;

   procedure Set_Line_As_Center_Visible
     (Self       : Godot.TextEdit.TextEdit;
      Line       : Integer;
      Wrap_Index : Integer := 0) is
      Line_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Line);
      Wrap_Index_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Wrap_Index);
   begin
      Runtime.Call (Set_Line_As_Center_Visible_Bind, "TextEdit", "set_line_as_center_visible", 2230941749,
         Runtime.Not_Null (Godot.Handle (Self)), [Line_Argument'Address, Wrap_Index_Argument'Address],
         System.Null_Address);
   end Set_Line_As_Center_Visible;

   Set_Line_As_Last_Visible_Bind : Runtime.Method_Cache;

   procedure Set_Line_As_Last_Visible
     (Self       : Godot.TextEdit.TextEdit;
      Line       : Integer;
      Wrap_Index : Integer := 0) is
      Line_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Line);
      Wrap_Index_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Wrap_Index);
   begin
      Runtime.Call (Set_Line_As_Last_Visible_Bind, "TextEdit", "set_line_as_last_visible", 2230941749,
         Runtime.Not_Null (Godot.Handle (Self)), [Line_Argument'Address, Wrap_Index_Argument'Address],
         System.Null_Address);
   end Set_Line_As_Last_Visible;

   Get_Last_Full_Visible_Line_Bind : Runtime.Method_Cache;

   function Get_Last_Full_Visible_Line (Self : Godot.TextEdit.TextEdit) return Integer is
      Result : aliased Interfaces.Integer_64 := 0;
   begin
      Runtime.Call (Get_Last_Full_Visible_Line_Bind, "TextEdit", "get_last_full_visible_line", 3905245786,
         Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, Result'Address);
      return Integer (Result);
   end Get_Last_Full_Visible_Line;

   Get_Last_Full_Visible_Line_Wrap_Index_Bind : Runtime.Method_Cache;

   function Get_Last_Full_Visible_Line_Wrap_Index (Self : Godot.TextEdit.TextEdit) return Integer is
      Result : aliased Interfaces.Integer_64 := 0;
   begin
      Runtime.Call (Get_Last_Full_Visible_Line_Wrap_Index_Bind, "TextEdit", "get_last_full_visible_line_wrap_index",
         3905245786, Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, Result'Address);
      return Integer (Result);
   end Get_Last_Full_Visible_Line_Wrap_Index;

   Get_Visible_Line_Count_Bind : Runtime.Method_Cache;

   function Get_Visible_Line_Count (Self : Godot.TextEdit.TextEdit) return Integer is
      Result : aliased Interfaces.Integer_64 := 0;
   begin
      Runtime.Call (Get_Visible_Line_Count_Bind, "TextEdit", "get_visible_line_count", 3905245786,
         Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, Result'Address);
      return Integer (Result);
   end Get_Visible_Line_Count;

   Get_Visible_Line_Count_In_Range_Bind : Runtime.Method_Cache;

   function Get_Visible_Line_Count_In_Range
     (Self      : Godot.TextEdit.TextEdit;
      From_Line : Integer;
      To_Line   : Integer) return Integer is
      From_Line_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (From_Line);
      To_Line_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (To_Line);
      Result : aliased Interfaces.Integer_64 := 0;
   begin
      Runtime.Call (Get_Visible_Line_Count_In_Range_Bind, "TextEdit", "get_visible_line_count_in_range", 3175239445,
         Runtime.Not_Null (Godot.Handle (Self)), [From_Line_Argument'Address, To_Line_Argument'Address],
         Result'Address);
      return Integer (Result);
   end Get_Visible_Line_Count_In_Range;

   Get_Total_Visible_Line_Count_Bind : Runtime.Method_Cache;

   function Get_Total_Visible_Line_Count (Self : Godot.TextEdit.TextEdit) return Integer is
      Result : aliased Interfaces.Integer_64 := 0;
   begin
      Runtime.Call (Get_Total_Visible_Line_Count_Bind, "TextEdit", "get_total_visible_line_count", 3905245786,
         Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, Result'Address);
      return Integer (Result);
   end Get_Total_Visible_Line_Count;

   Adjust_Viewport_To_Caret_Bind : Runtime.Method_Cache;

   procedure Adjust_Viewport_To_Caret (Self : Godot.TextEdit.TextEdit; Caret_Index : Integer := 0) is
      Caret_Index_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Caret_Index);
   begin
      Runtime.Call (Adjust_Viewport_To_Caret_Bind, "TextEdit", "adjust_viewport_to_caret", 1995695955,
         Runtime.Not_Null (Godot.Handle (Self)), [Caret_Index_Argument'Address], System.Null_Address);
   end Adjust_Viewport_To_Caret;

   Center_Viewport_To_Caret_Bind : Runtime.Method_Cache;

   procedure Center_Viewport_To_Caret (Self : Godot.TextEdit.TextEdit; Caret_Index : Integer := 0) is
      Caret_Index_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Caret_Index);
   begin
      Runtime.Call (Center_Viewport_To_Caret_Bind, "TextEdit", "center_viewport_to_caret", 1995695955,
         Runtime.Not_Null (Godot.Handle (Self)), [Caret_Index_Argument'Address], System.Null_Address);
   end Center_Viewport_To_Caret;

   Set_Draw_Minimap_Bind : Runtime.Method_Cache;

   procedure Set_Draw_Minimap (Self : Godot.TextEdit.TextEdit; Enabled : Boolean) is
      Enabled_Argument : aliased constant Interfaces.Unsigned_8 := Boolean'Pos (Enabled);
   begin
      Runtime.Call (Set_Draw_Minimap_Bind, "TextEdit", "set_draw_minimap", 2586408642,
         Runtime.Not_Null (Godot.Handle (Self)), [Enabled_Argument'Address], System.Null_Address);
   end Set_Draw_Minimap;

   Is_Drawing_Minimap_Bind : Runtime.Method_Cache;

   function Is_Drawing_Minimap (Self : Godot.TextEdit.TextEdit) return Boolean is
      Result : aliased Interfaces.Unsigned_8 := 0;
   begin
      Runtime.Call (Is_Drawing_Minimap_Bind, "TextEdit", "is_drawing_minimap", 36873697,
         Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, Result'Address);
      return Result /= 0;
   end Is_Drawing_Minimap;

   Set_Minimap_Width_Bind : Runtime.Method_Cache;

   procedure Set_Minimap_Width (Self : Godot.TextEdit.TextEdit; Width : Integer) is
      Width_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Width);
   begin
      Runtime.Call (Set_Minimap_Width_Bind, "TextEdit", "set_minimap_width", 1286410249,
         Runtime.Not_Null (Godot.Handle (Self)), [Width_Argument'Address], System.Null_Address);
   end Set_Minimap_Width;

   Get_Minimap_Width_Bind : Runtime.Method_Cache;

   function Get_Minimap_Width (Self : Godot.TextEdit.TextEdit) return Integer is
      Result : aliased Interfaces.Integer_64 := 0;
   begin
      Runtime.Call (Get_Minimap_Width_Bind, "TextEdit", "get_minimap_width", 3905245786,
         Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, Result'Address);
      return Integer (Result);
   end Get_Minimap_Width;

   Get_Minimap_Visible_Lines_Bind : Runtime.Method_Cache;

   function Get_Minimap_Visible_Lines (Self : Godot.TextEdit.TextEdit) return Integer is
      Result : aliased Interfaces.Integer_64 := 0;
   begin
      Runtime.Call (Get_Minimap_Visible_Lines_Bind, "TextEdit", "get_minimap_visible_lines", 3905245786,
         Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, Result'Address);
      return Integer (Result);
   end Get_Minimap_Visible_Lines;

   Add_Gutter_Bind : Runtime.Method_Cache;

   procedure Add_Gutter (Self : Godot.TextEdit.TextEdit; At_Value : Integer := -1) is
      At_Value_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (At_Value);
   begin
      Runtime.Call (Add_Gutter_Bind, "TextEdit", "add_gutter", 1025054187, Runtime.Not_Null (Godot.Handle (Self)),
         [At_Value_Argument'Address], System.Null_Address);
   end Add_Gutter;

   Remove_Gutter_Bind : Runtime.Method_Cache;

   procedure Remove_Gutter (Self : Godot.TextEdit.TextEdit; Gutter : Integer) is
      Gutter_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Gutter);
   begin
      Runtime.Call (Remove_Gutter_Bind, "TextEdit", "remove_gutter", 1286410249,
         Runtime.Not_Null (Godot.Handle (Self)), [Gutter_Argument'Address], System.Null_Address);
   end Remove_Gutter;

   Get_Gutter_Count_Bind : Runtime.Method_Cache;

   function Get_Gutter_Count (Self : Godot.TextEdit.TextEdit) return Integer is
      Result : aliased Interfaces.Integer_64 := 0;
   begin
      Runtime.Call (Get_Gutter_Count_Bind, "TextEdit", "get_gutter_count", 3905245786,
         Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, Result'Address);
      return Integer (Result);
   end Get_Gutter_Count;

   Set_Gutter_Name_Bind : Runtime.Method_Cache;

   procedure Set_Gutter_Name
     (Self   : Godot.TextEdit.TextEdit;
      Gutter : Integer;
      Name   : Godot.GString) is
      Gutter_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Gutter);
   begin
      Runtime.Call (Set_Gutter_Name_Bind, "TextEdit", "set_gutter_name", 501894301,
         Runtime.Not_Null (Godot.Handle (Self)), [Gutter_Argument'Address, Name.Value.Native'Address],
         System.Null_Address);
   end Set_Gutter_Name;

   Get_Gutter_Name_Bind : Runtime.Method_Cache;

   function Get_Gutter_Name (Self : Godot.TextEdit.TextEdit; Gutter : Integer) return Godot.GString is
      Gutter_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Gutter);
      Result : aliased Godot.GString;
   begin
      Runtime.Call (Get_Gutter_Name_Bind, "TextEdit", "get_gutter_name", 844755477,
         Runtime.Not_Null (Godot.Handle (Self)), [Gutter_Argument'Address], Result.Value.Native'Address);
      return Result;
   end Get_Gutter_Name;

   Set_Gutter_Type_Bind : Runtime.Method_Cache;

   procedure Set_Gutter_Type
     (Self       : Godot.TextEdit.TextEdit;
      Gutter     : Integer;
      Type_Value : Godot.TextEdit.GutterType) is
      Gutter_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Gutter);
      Type_Value_Argument : aliased constant Interfaces.Integer_64 := Godot.TextEdit.GutterType'Enum_Rep (Type_Value);
   begin
      Runtime.Call (Set_Gutter_Type_Bind, "TextEdit", "set_gutter_type", 1088959071,
         Runtime.Not_Null (Godot.Handle (Self)), [Gutter_Argument'Address, Type_Value_Argument'Address],
         System.Null_Address);
   end Set_Gutter_Type;

   Get_Gutter_Type_Bind : Runtime.Method_Cache;

   function Get_Gutter_Type (Self : Godot.TextEdit.TextEdit; Gutter : Integer) return Godot.TextEdit.GutterType is
      Gutter_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Gutter);
      Result : aliased Interfaces.Integer_64 := 0;
   begin
      Runtime.Call (Get_Gutter_Type_Bind, "TextEdit", "get_gutter_type", 1159699127,
         Runtime.Not_Null (Godot.Handle (Self)), [Gutter_Argument'Address], Result'Address);
      return Godot.TextEdit.GutterType'Enum_Val (Result);
   end Get_Gutter_Type;

   Set_Gutter_Width_Bind : Runtime.Method_Cache;

   procedure Set_Gutter_Width
     (Self   : Godot.TextEdit.TextEdit;
      Gutter : Integer;
      Width  : Integer) is
      Gutter_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Gutter);
      Width_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Width);
   begin
      Runtime.Call (Set_Gutter_Width_Bind, "TextEdit", "set_gutter_width", 3937882851,
         Runtime.Not_Null (Godot.Handle (Self)), [Gutter_Argument'Address, Width_Argument'Address],
         System.Null_Address);
   end Set_Gutter_Width;

   Get_Gutter_Width_Bind : Runtime.Method_Cache;

   function Get_Gutter_Width (Self : Godot.TextEdit.TextEdit; Gutter : Integer) return Integer is
      Gutter_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Gutter);
      Result : aliased Interfaces.Integer_64 := 0;
   begin
      Runtime.Call (Get_Gutter_Width_Bind, "TextEdit", "get_gutter_width", 923996154,
         Runtime.Not_Null (Godot.Handle (Self)), [Gutter_Argument'Address], Result'Address);
      return Integer (Result);
   end Get_Gutter_Width;

   Set_Gutter_Draw_Bind : Runtime.Method_Cache;

   procedure Set_Gutter_Draw
     (Self   : Godot.TextEdit.TextEdit;
      Gutter : Integer;
      Draw   : Boolean) is
      Gutter_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Gutter);
      Draw_Argument : aliased constant Interfaces.Unsigned_8 := Boolean'Pos (Draw);
   begin
      Runtime.Call (Set_Gutter_Draw_Bind, "TextEdit", "set_gutter_draw", 300928843,
         Runtime.Not_Null (Godot.Handle (Self)), [Gutter_Argument'Address, Draw_Argument'Address], System.Null_Address);
   end Set_Gutter_Draw;

   Is_Gutter_Drawn_Bind : Runtime.Method_Cache;

   function Is_Gutter_Drawn (Self : Godot.TextEdit.TextEdit; Gutter : Integer) return Boolean is
      Gutter_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Gutter);
      Result : aliased Interfaces.Unsigned_8 := 0;
   begin
      Runtime.Call (Is_Gutter_Drawn_Bind, "TextEdit", "is_gutter_drawn", 1116898809,
         Runtime.Not_Null (Godot.Handle (Self)), [Gutter_Argument'Address], Result'Address);
      return Result /= 0;
   end Is_Gutter_Drawn;

   Set_Gutter_Clickable_Bind : Runtime.Method_Cache;

   procedure Set_Gutter_Clickable
     (Self      : Godot.TextEdit.TextEdit;
      Gutter    : Integer;
      Clickable : Boolean) is
      Gutter_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Gutter);
      Clickable_Argument : aliased constant Interfaces.Unsigned_8 := Boolean'Pos (Clickable);
   begin
      Runtime.Call (Set_Gutter_Clickable_Bind, "TextEdit", "set_gutter_clickable", 300928843,
         Runtime.Not_Null (Godot.Handle (Self)), [Gutter_Argument'Address, Clickable_Argument'Address],
         System.Null_Address);
   end Set_Gutter_Clickable;

   Is_Gutter_Clickable_Bind : Runtime.Method_Cache;

   function Is_Gutter_Clickable (Self : Godot.TextEdit.TextEdit; Gutter : Integer) return Boolean is
      Gutter_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Gutter);
      Result : aliased Interfaces.Unsigned_8 := 0;
   begin
      Runtime.Call (Is_Gutter_Clickable_Bind, "TextEdit", "is_gutter_clickable", 1116898809,
         Runtime.Not_Null (Godot.Handle (Self)), [Gutter_Argument'Address], Result'Address);
      return Result /= 0;
   end Is_Gutter_Clickable;

   Set_Gutter_Overwritable_Bind : Runtime.Method_Cache;

   procedure Set_Gutter_Overwritable
     (Self         : Godot.TextEdit.TextEdit;
      Gutter       : Integer;
      Overwritable : Boolean) is
      Gutter_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Gutter);
      Overwritable_Argument : aliased constant Interfaces.Unsigned_8 := Boolean'Pos (Overwritable);
   begin
      Runtime.Call (Set_Gutter_Overwritable_Bind, "TextEdit", "set_gutter_overwritable", 300928843,
         Runtime.Not_Null (Godot.Handle (Self)), [Gutter_Argument'Address, Overwritable_Argument'Address],
         System.Null_Address);
   end Set_Gutter_Overwritable;

   Is_Gutter_Overwritable_Bind : Runtime.Method_Cache;

   function Is_Gutter_Overwritable (Self : Godot.TextEdit.TextEdit; Gutter : Integer) return Boolean is
      Gutter_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Gutter);
      Result : aliased Interfaces.Unsigned_8 := 0;
   begin
      Runtime.Call (Is_Gutter_Overwritable_Bind, "TextEdit", "is_gutter_overwritable", 1116898809,
         Runtime.Not_Null (Godot.Handle (Self)), [Gutter_Argument'Address], Result'Address);
      return Result /= 0;
   end Is_Gutter_Overwritable;

   Merge_Gutters_Bind : Runtime.Method_Cache;

   procedure Merge_Gutters
     (Self      : Godot.TextEdit.TextEdit;
      From_Line : Integer;
      To_Line   : Integer) is
      From_Line_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (From_Line);
      To_Line_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (To_Line);
   begin
      Runtime.Call (Merge_Gutters_Bind, "TextEdit", "merge_gutters", 3937882851,
         Runtime.Not_Null (Godot.Handle (Self)), [From_Line_Argument'Address, To_Line_Argument'Address],
         System.Null_Address);
   end Merge_Gutters;

   Set_Gutter_Custom_Draw_Bind : Runtime.Method_Cache;

   procedure Set_Gutter_Custom_Draw
     (Self          : Godot.TextEdit.TextEdit;
      Column        : Integer;
      Draw_Callback : Godot.Callable) is
      Column_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Column);
   begin
      Runtime.Call (Set_Gutter_Custom_Draw_Bind, "TextEdit", "set_gutter_custom_draw", 957362965,
         Runtime.Not_Null (Godot.Handle (Self)), [Column_Argument'Address, Draw_Callback.Value.Native'Address],
         System.Null_Address);
   end Set_Gutter_Custom_Draw;

   Get_Total_Gutter_Width_Bind : Runtime.Method_Cache;

   function Get_Total_Gutter_Width (Self : Godot.TextEdit.TextEdit) return Integer is
      Result : aliased Interfaces.Integer_64 := 0;
   begin
      Runtime.Call (Get_Total_Gutter_Width_Bind, "TextEdit", "get_total_gutter_width", 3905245786,
         Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, Result'Address);
      return Integer (Result);
   end Get_Total_Gutter_Width;

   Set_Line_Gutter_Metadata_Bind : Runtime.Method_Cache;

   procedure Set_Line_Gutter_Metadata
     (Self     : Godot.TextEdit.TextEdit;
      Line     : Integer;
      Gutter   : Integer;
      Metadata : Godot.Variant) is
      Line_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Line);
      Gutter_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Gutter);
   begin
      Runtime.Call (Set_Line_Gutter_Metadata_Bind, "TextEdit", "set_line_gutter_metadata", 2060538656,
         Runtime.Not_Null (Godot.Handle (Self)), [Line_Argument'Address, Gutter_Argument'Address,
         Metadata.Value.Native'Address], System.Null_Address);
   end Set_Line_Gutter_Metadata;

   Get_Line_Gutter_Metadata_Bind : Runtime.Method_Cache;

   function Get_Line_Gutter_Metadata
     (Self   : Godot.TextEdit.TextEdit;
      Line   : Integer;
      Gutter : Integer) return Godot.Variant is
      Line_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Line);
      Gutter_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Gutter);
      Result : aliased Godot.Variant;
   begin
      Runtime.Call (Get_Line_Gutter_Metadata_Bind, "TextEdit", "get_line_gutter_metadata", 678354945,
         Runtime.Not_Null (Godot.Handle (Self)), [Line_Argument'Address, Gutter_Argument'Address],
         Result.Value.Native'Address);
      return Result;
   end Get_Line_Gutter_Metadata;

   Set_Line_Gutter_Text_Bind : Runtime.Method_Cache;

   procedure Set_Line_Gutter_Text
     (Self   : Godot.TextEdit.TextEdit;
      Line   : Integer;
      Gutter : Integer;
      Text   : Godot.GString) is
      Line_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Line);
      Gutter_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Gutter);
   begin
      Runtime.Call (Set_Line_Gutter_Text_Bind, "TextEdit", "set_line_gutter_text", 2285447957,
         Runtime.Not_Null (Godot.Handle (Self)), [Line_Argument'Address, Gutter_Argument'Address,
         Text.Value.Native'Address], System.Null_Address);
   end Set_Line_Gutter_Text;

   Get_Line_Gutter_Text_Bind : Runtime.Method_Cache;

   function Get_Line_Gutter_Text
     (Self   : Godot.TextEdit.TextEdit;
      Line   : Integer;
      Gutter : Integer) return Godot.GString is
      Line_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Line);
      Gutter_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Gutter);
      Result : aliased Godot.GString;
   begin
      Runtime.Call (Get_Line_Gutter_Text_Bind, "TextEdit", "get_line_gutter_text", 1391810591,
         Runtime.Not_Null (Godot.Handle (Self)), [Line_Argument'Address, Gutter_Argument'Address],
         Result.Value.Native'Address);
      return Result;
   end Get_Line_Gutter_Text;

   Set_Line_Gutter_Icon_Bind : Runtime.Method_Cache;

   procedure Set_Line_Gutter_Icon
     (Self   : Godot.TextEdit.TextEdit;
      Line   : Integer;
      Gutter : Integer;
      Icon   : Godot.Texture2D.Texture2D'Class) is
      Line_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Line);
      Gutter_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Gutter);
      Icon_Argument : aliased constant System.Address := Godot.Handle (Icon);
   begin
      Runtime.Call (Set_Line_Gutter_Icon_Bind, "TextEdit", "set_line_gutter_icon", 176101966,
         Runtime.Not_Null (Godot.Handle (Self)), [Line_Argument'Address, Gutter_Argument'Address,
         Icon_Argument'Address], System.Null_Address);
   end Set_Line_Gutter_Icon;

   Get_Line_Gutter_Icon_Bind : Runtime.Method_Cache;

   function Get_Line_Gutter_Icon
     (Self   : Godot.TextEdit.TextEdit;
      Line   : Integer;
      Gutter : Integer) return Godot.Texture2D.Texture2D'Class is
      Line_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Line);
      Gutter_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Gutter);
      Result : aliased System.Address := System.Null_Address;
   begin
      Runtime.Call (Get_Line_Gutter_Icon_Bind, "TextEdit", "get_line_gutter_icon", 2584904275,
         Runtime.Not_Null (Godot.Handle (Self)), [Line_Argument'Address, Gutter_Argument'Address], Result'Address);
      return Godot.Texture2D.Texture2D'Class (Runtime.Wrap (Result, Godot.Texture2D.Texture2D'Tag, Owned => True));
   end Get_Line_Gutter_Icon;

   Set_Line_Gutter_Item_Color_Bind : Runtime.Method_Cache;

   procedure Set_Line_Gutter_Item_Color
     (Self        : Godot.TextEdit.TextEdit;
      Line        : Integer;
      Gutter      : Integer;
      Color_Value : Godot.Color) is
      Line_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Line);
      Gutter_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Gutter);
      Color_Value_Argument : aliased constant Godot.Color := Color_Value;
   begin
      Runtime.Call (Set_Line_Gutter_Item_Color_Bind, "TextEdit", "set_line_gutter_item_color", 3733378741,
         Runtime.Not_Null (Godot.Handle (Self)), [Line_Argument'Address, Gutter_Argument'Address,
         Color_Value_Argument'Address], System.Null_Address);
   end Set_Line_Gutter_Item_Color;

   Get_Line_Gutter_Item_Color_Bind : Runtime.Method_Cache;

   function Get_Line_Gutter_Item_Color
     (Self   : Godot.TextEdit.TextEdit;
      Line   : Integer;
      Gutter : Integer) return Godot.Color is
      Line_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Line);
      Gutter_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Gutter);
      Result : aliased Godot.Color;
   begin
      Runtime.Call (Get_Line_Gutter_Item_Color_Bind, "TextEdit", "get_line_gutter_item_color", 2165839948,
         Runtime.Not_Null (Godot.Handle (Self)), [Line_Argument'Address, Gutter_Argument'Address], Result'Address);
      return Result;
   end Get_Line_Gutter_Item_Color;

   Set_Line_Gutter_Clickable_Bind : Runtime.Method_Cache;

   procedure Set_Line_Gutter_Clickable
     (Self      : Godot.TextEdit.TextEdit;
      Line      : Integer;
      Gutter    : Integer;
      Clickable : Boolean) is
      Line_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Line);
      Gutter_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Gutter);
      Clickable_Argument : aliased constant Interfaces.Unsigned_8 := Boolean'Pos (Clickable);
   begin
      Runtime.Call (Set_Line_Gutter_Clickable_Bind, "TextEdit", "set_line_gutter_clickable", 1383440665,
         Runtime.Not_Null (Godot.Handle (Self)), [Line_Argument'Address, Gutter_Argument'Address,
         Clickable_Argument'Address], System.Null_Address);
   end Set_Line_Gutter_Clickable;

   Is_Line_Gutter_Clickable_Bind : Runtime.Method_Cache;

   function Is_Line_Gutter_Clickable
     (Self   : Godot.TextEdit.TextEdit;
      Line   : Integer;
      Gutter : Integer) return Boolean is
      Line_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Line);
      Gutter_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Gutter);
      Result : aliased Interfaces.Unsigned_8 := 0;
   begin
      Runtime.Call (Is_Line_Gutter_Clickable_Bind, "TextEdit", "is_line_gutter_clickable", 2522259332,
         Runtime.Not_Null (Godot.Handle (Self)), [Line_Argument'Address, Gutter_Argument'Address], Result'Address);
      return Result /= 0;
   end Is_Line_Gutter_Clickable;

   Set_Line_Background_Color_Bind : Runtime.Method_Cache;

   procedure Set_Line_Background_Color
     (Self        : Godot.TextEdit.TextEdit;
      Line        : Integer;
      Color_Value : Godot.Color) is
      Line_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Line);
      Color_Value_Argument : aliased constant Godot.Color := Color_Value;
   begin
      Runtime.Call (Set_Line_Background_Color_Bind, "TextEdit", "set_line_background_color", 2878471219,
         Runtime.Not_Null (Godot.Handle (Self)), [Line_Argument'Address, Color_Value_Argument'Address],
         System.Null_Address);
   end Set_Line_Background_Color;

   Get_Line_Background_Color_Bind : Runtime.Method_Cache;

   function Get_Line_Background_Color (Self : Godot.TextEdit.TextEdit; Line : Integer) return Godot.Color is
      Line_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Line);
      Result : aliased Godot.Color;
   begin
      Runtime.Call (Get_Line_Background_Color_Bind, "TextEdit", "get_line_background_color", 3457211756,
         Runtime.Not_Null (Godot.Handle (Self)), [Line_Argument'Address], Result'Address);
      return Result;
   end Get_Line_Background_Color;

   Set_Syntax_Highlighter_Bind : Runtime.Method_Cache;

   procedure Set_Syntax_Highlighter
     (Self               : Godot.TextEdit.TextEdit;
      Syntax_Highlighter : Godot.SyntaxHighlighter.SyntaxHighlighter'Class) is
      Syntax_Highlighter_Argument : aliased constant System.Address := Godot.Handle (Syntax_Highlighter);
   begin
      Runtime.Call (Set_Syntax_Highlighter_Bind, "TextEdit", "set_syntax_highlighter", 2765644541,
         Runtime.Not_Null (Godot.Handle (Self)), [Syntax_Highlighter_Argument'Address], System.Null_Address);
   end Set_Syntax_Highlighter;

   Get_Syntax_Highlighter_Bind : Runtime.Method_Cache;

   function Get_Syntax_Highlighter
     (Self : Godot.TextEdit.TextEdit) return Godot.SyntaxHighlighter.SyntaxHighlighter'Class is
      Result : aliased System.Address := System.Null_Address;
   begin
      Runtime.Call (Get_Syntax_Highlighter_Bind, "TextEdit", "get_syntax_highlighter", 2721131626,
         Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, Result'Address);
      return Godot.SyntaxHighlighter.SyntaxHighlighter'Class (Runtime.Wrap (Result,
         Godot.SyntaxHighlighter.SyntaxHighlighter'Tag, Owned => True));
   end Get_Syntax_Highlighter;

   Set_Highlight_Current_Line_Bind : Runtime.Method_Cache;

   procedure Set_Highlight_Current_Line (Self : Godot.TextEdit.TextEdit; Enabled : Boolean) is
      Enabled_Argument : aliased constant Interfaces.Unsigned_8 := Boolean'Pos (Enabled);
   begin
      Runtime.Call (Set_Highlight_Current_Line_Bind, "TextEdit", "set_highlight_current_line", 2586408642,
         Runtime.Not_Null (Godot.Handle (Self)), [Enabled_Argument'Address], System.Null_Address);
   end Set_Highlight_Current_Line;

   Is_Highlight_Current_Line_Enabled_Bind : Runtime.Method_Cache;

   function Is_Highlight_Current_Line_Enabled (Self : Godot.TextEdit.TextEdit) return Boolean is
      Result : aliased Interfaces.Unsigned_8 := 0;
   begin
      Runtime.Call (Is_Highlight_Current_Line_Enabled_Bind, "TextEdit", "is_highlight_current_line_enabled", 36873697,
         Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, Result'Address);
      return Result /= 0;
   end Is_Highlight_Current_Line_Enabled;

   Set_Highlight_All_Occurrences_Bind : Runtime.Method_Cache;

   procedure Set_Highlight_All_Occurrences (Self : Godot.TextEdit.TextEdit; Enabled : Boolean) is
      Enabled_Argument : aliased constant Interfaces.Unsigned_8 := Boolean'Pos (Enabled);
   begin
      Runtime.Call (Set_Highlight_All_Occurrences_Bind, "TextEdit", "set_highlight_all_occurrences", 2586408642,
         Runtime.Not_Null (Godot.Handle (Self)), [Enabled_Argument'Address], System.Null_Address);
   end Set_Highlight_All_Occurrences;

   Is_Highlight_All_Occurrences_Enabled_Bind : Runtime.Method_Cache;

   function Is_Highlight_All_Occurrences_Enabled (Self : Godot.TextEdit.TextEdit) return Boolean is
      Result : aliased Interfaces.Unsigned_8 := 0;
   begin
      Runtime.Call (Is_Highlight_All_Occurrences_Enabled_Bind, "TextEdit", "is_highlight_all_occurrences_enabled",
         36873697, Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, Result'Address);
      return Result /= 0;
   end Is_Highlight_All_Occurrences_Enabled;

   Get_Draw_Control_Chars_Bind : Runtime.Method_Cache;

   function Get_Draw_Control_Chars (Self : Godot.TextEdit.TextEdit) return Boolean is
      Result : aliased Interfaces.Unsigned_8 := 0;
   begin
      Runtime.Call (Get_Draw_Control_Chars_Bind, "TextEdit", "get_draw_control_chars", 36873697,
         Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, Result'Address);
      return Result /= 0;
   end Get_Draw_Control_Chars;

   Set_Draw_Control_Chars_Bind : Runtime.Method_Cache;

   procedure Set_Draw_Control_Chars (Self : Godot.TextEdit.TextEdit; Enabled : Boolean) is
      Enabled_Argument : aliased constant Interfaces.Unsigned_8 := Boolean'Pos (Enabled);
   begin
      Runtime.Call (Set_Draw_Control_Chars_Bind, "TextEdit", "set_draw_control_chars", 2586408642,
         Runtime.Not_Null (Godot.Handle (Self)), [Enabled_Argument'Address], System.Null_Address);
   end Set_Draw_Control_Chars;

   Set_Draw_Tabs_Bind : Runtime.Method_Cache;

   procedure Set_Draw_Tabs (Self : Godot.TextEdit.TextEdit; Enabled : Boolean) is
      Enabled_Argument : aliased constant Interfaces.Unsigned_8 := Boolean'Pos (Enabled);
   begin
      Runtime.Call (Set_Draw_Tabs_Bind, "TextEdit", "set_draw_tabs", 2586408642,
         Runtime.Not_Null (Godot.Handle (Self)), [Enabled_Argument'Address], System.Null_Address);
   end Set_Draw_Tabs;

   Is_Drawing_Tabs_Bind : Runtime.Method_Cache;

   function Is_Drawing_Tabs (Self : Godot.TextEdit.TextEdit) return Boolean is
      Result : aliased Interfaces.Unsigned_8 := 0;
   begin
      Runtime.Call (Is_Drawing_Tabs_Bind, "TextEdit", "is_drawing_tabs", 36873697,
         Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, Result'Address);
      return Result /= 0;
   end Is_Drawing_Tabs;

   Set_Draw_Spaces_Bind : Runtime.Method_Cache;

   procedure Set_Draw_Spaces (Self : Godot.TextEdit.TextEdit; Enabled : Boolean) is
      Enabled_Argument : aliased constant Interfaces.Unsigned_8 := Boolean'Pos (Enabled);
   begin
      Runtime.Call (Set_Draw_Spaces_Bind, "TextEdit", "set_draw_spaces", 2586408642,
         Runtime.Not_Null (Godot.Handle (Self)), [Enabled_Argument'Address], System.Null_Address);
   end Set_Draw_Spaces;

   Is_Drawing_Spaces_Bind : Runtime.Method_Cache;

   function Is_Drawing_Spaces (Self : Godot.TextEdit.TextEdit) return Boolean is
      Result : aliased Interfaces.Unsigned_8 := 0;
   begin
      Runtime.Call (Is_Drawing_Spaces_Bind, "TextEdit", "is_drawing_spaces", 36873697,
         Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, Result'Address);
      return Result /= 0;
   end Is_Drawing_Spaces;

   Get_Menu_Bind : Runtime.Method_Cache;

   function Get_Menu (Self : Godot.TextEdit.TextEdit) return Godot.PopupMenu.PopupMenu'Class is
      Result : aliased System.Address := System.Null_Address;
   begin
      Runtime.Call (Get_Menu_Bind, "TextEdit", "get_menu", 229722558, Runtime.Not_Null (Godot.Handle (Self)),
         Runtime.NO_ARGUMENTS, Result'Address);
      return Godot.PopupMenu.PopupMenu'Class (Runtime.Wrap (Result, Godot.PopupMenu.PopupMenu'Tag, Owned => False));
   end Get_Menu;

   Is_Menu_Visible_Bind : Runtime.Method_Cache;

   function Is_Menu_Visible (Self : Godot.TextEdit.TextEdit) return Boolean is
      Result : aliased Interfaces.Unsigned_8 := 0;
   begin
      Runtime.Call (Is_Menu_Visible_Bind, "TextEdit", "is_menu_visible", 36873697,
         Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, Result'Address);
      return Result /= 0;
   end Is_Menu_Visible;

   Menu_Option_Bind : Runtime.Method_Cache;

   procedure Menu_Option (Self : Godot.TextEdit.TextEdit; Option : Integer) is
      Option_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Option);
   begin
      Runtime.Call (Menu_Option_Bind, "TextEdit", "menu_option", 1286410249, Runtime.Not_Null (Godot.Handle (Self)),
         [Option_Argument'Address], System.Null_Address);
   end Menu_Option;

   Adjust_Carets_After_Edit_Bind : Runtime.Method_Cache;

   procedure Adjust_Carets_After_Edit
     (Self      : Godot.TextEdit.TextEdit;
      Caret     : Integer;
      From_Line : Integer;
      From_Col  : Integer;
      To_Line   : Integer;
      To_Col    : Integer) is
      Caret_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Caret);
      From_Line_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (From_Line);
      From_Col_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (From_Col);
      To_Line_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (To_Line);
      To_Col_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (To_Col);
   begin
      Runtime.Call (Adjust_Carets_After_Edit_Bind, "TextEdit", "adjust_carets_after_edit", 1770277138,
         Runtime.Not_Null (Godot.Handle (Self)), [Caret_Argument'Address, From_Line_Argument'Address,
         From_Col_Argument'Address, To_Line_Argument'Address, To_Col_Argument'Address], System.Null_Address);
   end Adjust_Carets_After_Edit;

   Get_Caret_Index_Edit_Order_Bind : Runtime.Method_Cache;

   function Get_Caret_Index_Edit_Order (Self : Godot.TextEdit.TextEdit) return Godot.PackedInt32Array is
      Result : aliased Godot.PackedInt32Array;
   begin
      Runtime.Call (Get_Caret_Index_Edit_Order_Bind, "TextEdit", "get_caret_index_edit_order", 969006518,
         Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, Result.Value.Native'Address);
      return Result;
   end Get_Caret_Index_Edit_Order;

   Get_Selection_Line_Bind : Runtime.Method_Cache;

   function Get_Selection_Line (Self : Godot.TextEdit.TextEdit; Caret_Index : Integer := 0) return Integer is
      Caret_Index_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Caret_Index);
      Result : aliased Interfaces.Integer_64 := 0;
   begin
      Runtime.Call (Get_Selection_Line_Bind, "TextEdit", "get_selection_line", 1591665591,
         Runtime.Not_Null (Godot.Handle (Self)), [Caret_Index_Argument'Address], Result'Address);
      return Integer (Result);
   end Get_Selection_Line;

   Get_Selection_Column_Bind : Runtime.Method_Cache;

   function Get_Selection_Column (Self : Godot.TextEdit.TextEdit; Caret_Index : Integer := 0) return Integer is
      Caret_Index_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Caret_Index);
      Result : aliased Interfaces.Integer_64 := 0;
   begin
      Runtime.Call (Get_Selection_Column_Bind, "TextEdit", "get_selection_column", 1591665591,
         Runtime.Not_Null (Godot.Handle (Self)), [Caret_Index_Argument'Address], Result'Address);
      return Integer (Result);
   end Get_Selection_Column;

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
      Handle_Unicode_Input_Callback :
        access procedure
          (Self         : in out Extended;
           Unicode_Char : Integer;
           Caret_Index  : Integer) := Handle_Unicode_Input;
      procedure Handle_Unicode_Input_Thunk
        is new Godot.Virtuals.TextEdit.Handle_Unicode_Input
          (Extended, Handle_Unicode_Input_Callback);
      Backspace_Callback :
        access procedure
          (Self        : in out Extended;
           Caret_Index : Integer) := Backspace;
      procedure Backspace_Thunk
        is new Godot.Virtuals.TextEdit.Backspace
          (Extended, Backspace_Callback);
      Cut_Callback :
        access procedure
          (Self        : in out Extended;
           Caret_Index : Integer) := Cut;
      procedure Cut_Thunk
        is new Godot.Virtuals.TextEdit.Cut
          (Extended, Cut_Callback);
      Copy_Callback :
        access procedure
          (Self        : in out Extended;
           Caret_Index : Integer) := Copy;
      procedure Copy_Thunk
        is new Godot.Virtuals.TextEdit.Copy
          (Extended, Copy_Callback);
      Paste_Callback :
        access procedure
          (Self        : in out Extended;
           Caret_Index : Integer) := Paste;
      procedure Paste_Thunk
        is new Godot.Virtuals.TextEdit.Paste
          (Extended, Paste_Callback);
      Paste_Primary_Clipboard_Callback :
        access procedure
          (Self        : in out Extended;
           Caret_Index : Integer) := Paste_Primary_Clipboard;
      procedure Paste_Primary_Clipboard_Thunk
        is new Godot.Virtuals.TextEdit.Paste_Primary_Clipboard
          (Extended, Paste_Primary_Clipboard_Callback);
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
         Class := Registry.New_Class (Name, "TextEdit", New_Instance'Unrestricted_Access,
           Free_Instance'Unrestricted_Access, Runs_In_Editor);
         if Handle_Unicode_Input /= null then
            Registry.Add_Virtual (Class, "_handle_unicode_input", Handle_Unicode_Input_Thunk'Unrestricted_Access);
         end if;
         if Backspace /= null then
            Registry.Add_Virtual (Class, "_backspace", Backspace_Thunk'Unrestricted_Access);
         end if;
         if Cut /= null then
            Registry.Add_Virtual (Class, "_cut", Cut_Thunk'Unrestricted_Access);
         end if;
         if Copy /= null then
            Registry.Add_Virtual (Class, "_copy", Copy_Thunk'Unrestricted_Access);
         end if;
         if Paste /= null then
            Registry.Add_Virtual (Class, "_paste", Paste_Thunk'Unrestricted_Access);
         end if;
         if Paste_Primary_Clipboard /= null then
            Registry.Add_Virtual (Class, "_paste_primary_clipboard", Paste_Primary_Clipboard_Thunk'Unrestricted_Access);
         end if;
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
      Runtime.Register_Class ("TextEdit", Godot.TextEdit.TextEdit'Tag, Make'Access, Counted => False);
   end Register;

begin
   Register;
end Godot.TextEdit;
