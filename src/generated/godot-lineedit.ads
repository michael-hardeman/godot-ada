--  GENERATED from extension_api.json by tools/generate.py. DO NOT EDIT.
--  Regenerate with: make generate

with Godot.Callables;
with Godot.Classes;
with Godot.Control;
with Godot.Global_Scope;
with Godot.Node;
with Godot.Object;
with Godot.Properties;
with Godot.Signals;
limited with Godot.InputEvent;
limited with Godot.PopupMenu;
limited with Godot.TextServer;
limited with Godot.Texture2D;

package Godot.LineEdit is

   --  An input field for single-line text.
   --
   --  LineEdit provides an input field for editing a single line of text.
   --  - When the LineEdit control is focused using the keyboard arrow keys, it will only gain focus and not
   --  enter edit mode.
   --  - To enter edit mode, click on the control with the mouse, see also keep_editing_on_text_submit.
   --  - To exit edit mode, press ui_text_submit or ui_cancel (by default Escape) actions.
   --  - Check Edit, Unedit, Is_Editing, and editing_toggled for more information.
   --  While entering text, it is possible to insert special characters using Unicode, OEM or Windows alt codes:
   --  - To enter Unicode codepoints, hold Alt and type the codepoint on the numpad. For example, to enter the
   --  character a (U+00E1), hold Alt and type +E1 on the numpad (the leading zeroes can be omitted).
   --  - To enter OEM codepoints, hold Alt and type the code on the numpad. For example, to enter the character a
   --  (OEM 160), hold Alt and type 160 on the numpad.
   --  - To enter Windows codepoints, hold Alt and type the code on the numpad. For example, to enter the
   --  character a (Windows 0225), hold Alt and type 0, 2, 2, 5 on the numpad. The leading zero here must not be
   --  omitted, as this is how Windows codepoints are distinguished from OEM codepoints.
   --  Important:
   --  - Focusing the LineEdit with ui_focus_next (by default Tab) or ui_focus_prev (by default Shift + Tab) or
   --  Control.Grab_Focus still enters edit mode (for compatibility).
   --  LineEdit features many built-in shortcuts that are always available (Ctrl here maps to Cmd on macOS):
   --  - Ctrl + C: Copy
   --  - Ctrl + X: Cut
   --  - Ctrl + V or Ctrl + Y: Paste/"yank"
   --  - Ctrl + Z: Undo
   --  - Ctrl + ~: Swap input direction.
   --  - Ctrl + Shift + Z: Redo
   --  - Ctrl + U: Delete text from the caret position to the beginning of the line
   --  - Ctrl + K: Delete text from the caret position to the end of the line
   --  - Ctrl + A: Select all text
   --  - Up Arrow/Down Arrow: Move the caret to the beginning/end of the line
   --  On macOS, some extra keyboard shortcuts are available:
   --  - Cmd + F: Same as Right Arrow, move the caret one character right
   --  - Cmd + B: Same as Left Arrow, move the caret one character left
   --  - Cmd + P: Same as Up Arrow, move the caret to the previous line
   --  - Cmd + N: Same as Down Arrow, move the caret to the next line
   --  - Cmd + D: Same as Delete, delete the character on the right side of caret
   --  - Cmd + H: Same as Backspace, delete the character on the left side of the caret
   --  - Cmd + A: Same as Home, move the caret to the beginning of the line
   --  - Cmd + E: Same as End, move the caret to the end of the line
   --  - Cmd + Left Arrow: Same as Home, move the caret to the beginning of the line
   --  - Cmd + Right Arrow: Same as End, move the caret to the end of the line
   --  Note: Caret movement shortcuts listed above are not affected by shortcut_keys_enabled.
   --  [note]Column numbers are zero-based, like elements of an array. For example, caret_column being 0
   --  indicates the caret is on the first column (i.e., before the first character).[/note]
   type LineEdit is new Godot.Control.Control with null record;

   type MenuItems is
      --  Cuts (copies and clears) the selected text.
     (MENU_CUT,
      --  Copies the selected text.
      MENU_COPY,
      --  Pastes the clipboard text over the selected text (or at the caret's position).
      --  Non-printable escape characters are automatically stripped from the OS clipboard via
      --  String.Strip_Escapes.
      MENU_PASTE,
      --  Erases the whole LineEdit text.
      MENU_CLEAR,
      --  Selects the whole LineEdit text.
      MENU_SELECT_ALL,
      --  Undoes the previous action.
      MENU_UNDO,
      --  Reverse the last undo action.
      MENU_REDO,
      --  ID of "Text Writing Direction" submenu.
      MENU_SUBMENU_TEXT_DIR,
      --  Sets text direction to inherited.
      MENU_DIR_INHERITED,
      --  Sets text direction to automatic.
      MENU_DIR_AUTO,
      --  Sets text direction to left-to-right.
      MENU_DIR_LTR,
      --  Sets text direction to right-to-left.
      MENU_DIR_RTL,
      --  Toggles control character display.
      MENU_DISPLAY_UCC,
      --  ID of "Insert Control Character" submenu.
      MENU_SUBMENU_INSERT_UCC,
      --  Inserts left-to-right mark (LRM) character.
      MENU_INSERT_LRM,
      --  Inserts right-to-left mark (RLM) character.
      MENU_INSERT_RLM,
      --  Inserts start of left-to-right embedding (LRE) character.
      MENU_INSERT_LRE,
      --  Inserts start of right-to-left embedding (RLE) character.
      MENU_INSERT_RLE,
      --  Inserts start of left-to-right override (LRO) character.
      MENU_INSERT_LRO,
      --  Inserts start of right-to-left override (RLO) character.
      MENU_INSERT_RLO,
      --  Inserts pop direction formatting (PDF) character.
      MENU_INSERT_PDF,
      --  Inserts Arabic letter mark (ALM) character.
      MENU_INSERT_ALM,
      --  Inserts left-to-right isolate (LRI) character.
      MENU_INSERT_LRI,
      --  Inserts right-to-left isolate (RLI) character.
      MENU_INSERT_RLI,
      --  Inserts first strong isolate (FSI) character.
      MENU_INSERT_FSI,
      --  Inserts pop direction isolate (PDI) character.
      MENU_INSERT_PDI,
      --  Inserts zero width joiner (ZWJ) character.
      MENU_INSERT_ZWJ,
      --  Inserts zero width non-joiner (ZWNJ) character.
      MENU_INSERT_ZWNJ,
      --  Inserts word joiner (WJ) character.
      MENU_INSERT_WJ,
      --  Inserts soft hyphen (SHY) character.
      MENU_INSERT_SHY,
      --  Opens system emoji and symbol picker.
      MENU_EMOJI_AND_SYMBOL,
      --  Represents the size of the MenuItems enum.
      MENU_MAX);
   for MenuItems use
     (MENU_CUT => 0,
      MENU_COPY => 1,
      MENU_PASTE => 2,
      MENU_CLEAR => 3,
      MENU_SELECT_ALL => 4,
      MENU_UNDO => 5,
      MENU_REDO => 6,
      MENU_SUBMENU_TEXT_DIR => 7,
      MENU_DIR_INHERITED => 8,
      MENU_DIR_AUTO => 9,
      MENU_DIR_LTR => 10,
      MENU_DIR_RTL => 11,
      MENU_DISPLAY_UCC => 12,
      MENU_SUBMENU_INSERT_UCC => 13,
      MENU_INSERT_LRM => 14,
      MENU_INSERT_RLM => 15,
      MENU_INSERT_LRE => 16,
      MENU_INSERT_RLE => 17,
      MENU_INSERT_LRO => 18,
      MENU_INSERT_RLO => 19,
      MENU_INSERT_PDF => 20,
      MENU_INSERT_ALM => 21,
      MENU_INSERT_LRI => 22,
      MENU_INSERT_RLI => 23,
      MENU_INSERT_FSI => 24,
      MENU_INSERT_PDI => 25,
      MENU_INSERT_ZWJ => 26,
      MENU_INSERT_ZWNJ => 27,
      MENU_INSERT_WJ => 28,
      MENU_INSERT_SHY => 29,
      MENU_EMOJI_AND_SYMBOL => 30,
      MENU_MAX => 31);
   for MenuItems'Size use 64;

   type VirtualKeyboardType is
      --  Default text virtual keyboard.
     (KEYBOARD_TYPE_DEFAULT,
      --  Multiline virtual keyboard.
      KEYBOARD_TYPE_MULTILINE,
      --  Virtual number keypad, useful for PIN entry.
      KEYBOARD_TYPE_NUMBER,
      --  Virtual number keypad, useful for entering fractional numbers.
      KEYBOARD_TYPE_NUMBER_DECIMAL,
      --  Virtual phone number keypad.
      KEYBOARD_TYPE_PHONE,
      --  Virtual keyboard with additional keys to assist with typing email addresses.
      KEYBOARD_TYPE_EMAIL_ADDRESS,
      --  Virtual keyboard for entering a password. On most platforms, this should disable autocomplete and
      --  autocapitalization.
      --  Note: This is not supported on Web. Instead, this behaves identically to KEYBOARD_TYPE_DEFAULT.
      KEYBOARD_TYPE_PASSWORD,
      --  Virtual keyboard with additional keys to assist with typing URLs.
      KEYBOARD_TYPE_URL);
   for VirtualKeyboardType use
     (KEYBOARD_TYPE_DEFAULT => 0,
      KEYBOARD_TYPE_MULTILINE => 1,
      KEYBOARD_TYPE_NUMBER => 2,
      KEYBOARD_TYPE_NUMBER_DECIMAL => 3,
      KEYBOARD_TYPE_PHONE => 4,
      KEYBOARD_TYPE_EMAIL_ADDRESS => 5,
      KEYBOARD_TYPE_PASSWORD => 6,
      KEYBOARD_TYPE_URL => 7);
   for VirtualKeyboardType'Size use 64;

   type ExpandMode is
      --  Use the original size for the right icon.
     (EXPAND_MODE_ORIGINAL_SIZE,
      --  Scale the right icon's size to match the size of the text.
      EXPAND_MODE_FIT_TO_TEXT,
      --  Scale the right icon to fit the LineEdit.
      EXPAND_MODE_FIT_TO_LINE_EDIT);
   for ExpandMode use
     (EXPAND_MODE_ORIGINAL_SIZE => 0,
      EXPAND_MODE_FIT_TO_TEXT => 1,
      EXPAND_MODE_FIT_TO_LINE_EDIT => 2);
   for ExpandMode'Size use 64;

   --  A new LineEdit, like LineEdit.new () in GDScript.
   function Create return LineEdit'Class;

   --  Returns true if the user has text in the Input Method Editor (https://en.wikipedia.org/wiki/Input_method)
   --  (IME).
   function Has_Ime_Text (Self : Godot.LineEdit.LineEdit) return Boolean;

   --  Closes the Input Method Editor (https://en.wikipedia.org/wiki/Input_method) (IME) if it is open. Any text
   --  in the IME will be lost.
   procedure Cancel_Ime (Self : Godot.LineEdit.LineEdit);

   --  Applies text from the Input Method Editor (https://en.wikipedia.org/wiki/Input_method) (IME) and closes
   --  the IME if it is open.
   procedure Apply_Ime (Self : Godot.LineEdit.LineEdit);

   --  The text's horizontal alignment.
   procedure Set_Horizontal_Alignment
     (Self      : Godot.LineEdit.LineEdit;
      Alignment : Godot.Global_Scope.HorizontalAlignment);

   --  The text's horizontal alignment.
   function Get_Horizontal_Alignment (Self : Godot.LineEdit.LineEdit) return Godot.Global_Scope.HorizontalAlignment;

   --  Allows entering edit mode whether the LineEdit is focused or not. If Hide_Focus is true, the focused state
   --  will not be shown (see Control.Grab_Focus).
   --  See also keep_editing_on_text_submit.
   procedure Edit (Self : Godot.LineEdit.LineEdit; Hide_Focus : Boolean := False);

   --  Allows exiting edit mode while preserving focus.
   procedure Unedit (Self : Godot.LineEdit.LineEdit);

   --  Returns whether the LineEdit is being edited.
   function Is_Editing (Self : Godot.LineEdit.LineEdit) return Boolean;

   --  If true, the LineEdit will not exit edit mode when text is submitted by pressing ui_text_submit action (by
   --  default: Enter or Kp Enter).
   procedure Set_Keep_Editing_On_Text_Submit (Self : Godot.LineEdit.LineEdit; Enable : Boolean);

   --  If true, the LineEdit will not exit edit mode when text is submitted by pressing ui_text_submit action (by
   --  default: Enter or Kp Enter).
   function Is_Editing_Kept_On_Text_Submit (Self : Godot.LineEdit.LineEdit) return Boolean;

   --  Erases the LineEdit's text.
   procedure Clear (Self : Godot.LineEdit.LineEdit);

   --  Selects characters inside LineEdit between From and To. By default, From is at the beginning and To at the
   --  end.
   --
   --    text = "Welcome"
   --    select() # Will select "Welcome".
   --    select(4) # Will select "ome".
   --    select(2, 5) # Will select "lco".
   procedure Select_Value
     (Self : Godot.LineEdit.LineEdit;
      From : Integer := 0;
      To   : Integer := -1);

   --  Selects the whole String.
   procedure Select_All (Self : Godot.LineEdit.LineEdit);

   --  Clears the current selection.
   procedure Deselect (Self : Godot.LineEdit.LineEdit);

   --  Returns true if an "undo" action is available.
   function Has_Undo (Self : Godot.LineEdit.LineEdit) return Boolean;

   --  Returns true if a "redo" action is available.
   function Has_Redo (Self : Godot.LineEdit.LineEdit) return Boolean;

   --  Returns true if the user has selected text.
   function Has_Selection (Self : Godot.LineEdit.LineEdit) return Boolean;

   --  Returns the text inside the selection.
   function Get_Selected_Text (Self : Godot.LineEdit.LineEdit) return Godot.GString;

   --  Returns the selection begin column.
   function Get_Selection_From_Column (Self : Godot.LineEdit.LineEdit) return Integer;

   --  Returns the selection end column.
   function Get_Selection_To_Column (Self : Godot.LineEdit.LineEdit) return Integer;

   --  String value of the LineEdit.
   --  Note: Changing text using this property won't emit the text_changed signal.
   procedure Set_Text (Self : Godot.LineEdit.LineEdit; Text : Godot.GString);

   --  String value of the LineEdit.
   --  Note: Changing text using this property won't emit the text_changed signal.
   function Get_Text (Self : Godot.LineEdit.LineEdit) return Godot.GString;

   --  If true, control characters are displayed.
   function Get_Draw_Control_Chars (Self : Godot.LineEdit.LineEdit) return Boolean;

   --  If true, control characters are displayed.
   procedure Set_Draw_Control_Chars (Self : Godot.LineEdit.LineEdit; Enable : Boolean);

   --  Base text writing direction.
   procedure Set_Text_Direction (Self : Godot.LineEdit.LineEdit; Direction : Godot.Control.TextDirection);

   --  Base text writing direction.
   function Get_Text_Direction (Self : Godot.LineEdit.LineEdit) return Godot.Control.TextDirection;

   --  Language code used for line-breaking and text shaping algorithms. If left empty, the current locale is
   --  used instead.
   procedure Set_Language (Self : Godot.LineEdit.LineEdit; Language : Godot.GString);

   --  Language code used for line-breaking and text shaping algorithms. If left empty, the current locale is
   --  used instead.
   function Get_Language (Self : Godot.LineEdit.LineEdit) return Godot.GString;

   --  Set BiDi algorithm override for the structured text.
   procedure Set_Structured_Text_Bidi_Override
     (Self   : Godot.LineEdit.LineEdit;
      Parser : Godot.TextServer.StructuredTextParser);

   --  Set BiDi algorithm override for the structured text.
   function Get_Structured_Text_Bidi_Override
     (Self : Godot.LineEdit.LineEdit) return Godot.TextServer.StructuredTextParser;

   --  Set additional options for BiDi override.
   procedure Set_Structured_Text_Bidi_Override_Options (Self : Godot.LineEdit.LineEdit; Args : Godot.GArray);

   --  Set additional options for BiDi override.
   function Get_Structured_Text_Bidi_Override_Options (Self : Godot.LineEdit.LineEdit) return Godot.GArray;

   --  Text shown when the LineEdit is empty. It is not the LineEdit's default value (see text).
   procedure Set_Placeholder (Self : Godot.LineEdit.LineEdit; Text : Godot.GString);

   --  Text shown when the LineEdit is empty. It is not the LineEdit's default value (see text).
   function Get_Placeholder (Self : Godot.LineEdit.LineEdit) return Godot.GString;

   --  The caret's column position inside the LineEdit. When set, the text may scroll to accommodate it.
   procedure Set_Caret_Column (Self : Godot.LineEdit.LineEdit; Position : Integer);

   --  The caret's column position inside the LineEdit. When set, the text may scroll to accommodate it.
   function Get_Caret_Column (Self : Godot.LineEdit.LineEdit) return Integer;

   --  Returns the correct column at the end of a composite character like ???? (mending heart; Unicode: U+2764
   --  U+FE0F U+200D U+1FA79) which is comprised of more than one Unicode code point, if the caret is at the
   --  start of the composite character. Also returns the correct column with the caret at mid grapheme and for
   --  non-composite characters.
   --  Note: To check at caret location use get_next_composite_character_column(get_caret_column())
   function Get_Next_Composite_Character_Column (Self : Godot.LineEdit.LineEdit; Column : Integer) return Integer;

   --  Returns the correct column at the start of a composite character like ???? (mending heart; Unicode: U+2764
   --  U+FE0F U+200D U+1FA79) which is comprised of more than one Unicode code point, if the caret is at the end
   --  of the composite character. Also returns the correct column with the caret at mid grapheme and for
   --  non-composite characters.
   --  Note: To check at caret location use get_previous_composite_character_column(get_caret_column())
   function Get_Previous_Composite_Character_Column (Self : Godot.LineEdit.LineEdit; Column : Integer) return Integer;

   --  Returns the scroll offset due to caret_column, as a number of characters.
   function Get_Scroll_Offset (Self : Godot.LineEdit.LineEdit) return Float;

   --  If true, the LineEdit width will increase to stay longer than the text. It will not compress if the text
   --  is shortened.
   procedure Set_Expand_To_Text_Length_Enabled (Self : Godot.LineEdit.LineEdit; Enabled : Boolean);

   --  If true, the LineEdit width will increase to stay longer than the text. It will not compress if the text
   --  is shortened.
   function Is_Expand_To_Text_Length_Enabled (Self : Godot.LineEdit.LineEdit) return Boolean;

   --  If true, makes the caret blink.
   procedure Set_Caret_Blink_Enabled (Self : Godot.LineEdit.LineEdit; Enabled : Boolean);

   --  If true, makes the caret blink.
   function Is_Caret_Blink_Enabled (Self : Godot.LineEdit.LineEdit) return Boolean;

   --  Allow moving caret, selecting and removing the individual composite character components.
   --  Note: Backspace is always removing individual composite character components.
   procedure Set_Caret_Mid_Grapheme_Enabled (Self : Godot.LineEdit.LineEdit; Enabled : Boolean);

   --  Allow moving caret, selecting and removing the individual composite character components.
   --  Note: Backspace is always removing individual composite character components.
   function Is_Caret_Mid_Grapheme_Enabled (Self : Godot.LineEdit.LineEdit) return Boolean;

   --  If true, the LineEdit will always show the caret, even if not editing or focus is lost.
   procedure Set_Caret_Force_Displayed (Self : Godot.LineEdit.LineEdit; Enabled : Boolean);

   --  If true, the LineEdit will always show the caret, even if not editing or focus is lost.
   function Is_Caret_Force_Displayed (Self : Godot.LineEdit.LineEdit) return Boolean;

   --  The interval at which the caret blinks (in seconds).
   procedure Set_Caret_Blink_Interval (Self : Godot.LineEdit.LineEdit; Interval : Float);

   --  The interval at which the caret blinks (in seconds).
   function Get_Caret_Blink_Interval (Self : Godot.LineEdit.LineEdit) return Float;

   --  Maximum number of characters that can be entered inside the LineEdit. If 0, there is no limit.
   --  When a limit is defined, characters that would exceed max_length are truncated. This happens both for
   --  existing text contents when setting the max length, or for new text inserted in the LineEdit, including
   --  pasting.
   --  If any input text is truncated, the text_change_rejected signal is emitted with the truncated substring as
   --  a parameter:
   --
   --    text = "Hello world"
   --    max_length = 5
   --    # `text` becomes "Hello".
   --    max_length = 10
   --    text += " goodbye"
   --    # `text` becomes "Hello good".
   --    # `text_change_rejected` is emitted with "bye" as a parameter.
   procedure Set_Max_Length (Self : Godot.LineEdit.LineEdit; Chars : Integer);

   --  Maximum number of characters that can be entered inside the LineEdit. If 0, there is no limit.
   --  When a limit is defined, characters that would exceed max_length are truncated. This happens both for
   --  existing text contents when setting the max length, or for new text inserted in the LineEdit, including
   --  pasting.
   --  If any input text is truncated, the text_change_rejected signal is emitted with the truncated substring as
   --  a parameter:
   --
   --    text = "Hello world"
   --    max_length = 5
   --    # `text` becomes "Hello".
   --    max_length = 10
   --    text += " goodbye"
   --    # `text` becomes "Hello good".
   --    # `text_change_rejected` is emitted with "bye" as a parameter.
   function Get_Max_Length (Self : Godot.LineEdit.LineEdit) return Integer;

   --  Inserts Text at the caret. If the resulting value is longer than max_length, nothing happens.
   procedure Insert_Text_At_Caret (Self : Godot.LineEdit.LineEdit; Text : Godot.GString);

   --  Deletes one character at the caret's current position (equivalent to pressing Delete).
   procedure Delete_Char_At_Caret (Self : Godot.LineEdit.LineEdit);

   --  Deletes a section of the text going from position From_Column to To_Column. Both parameters should be
   --  within the text's length.
   procedure Delete_Text
     (Self        : Godot.LineEdit.LineEdit;
      From_Column : Integer;
      To_Column   : Integer);

   --  If false, existing text cannot be modified and new text cannot be added.
   procedure Set_Editable (Self : Godot.LineEdit.LineEdit; Enabled : Boolean);

   --  If false, existing text cannot be modified and new text cannot be added.
   function Is_Editable (Self : Godot.LineEdit.LineEdit) return Boolean;

   --  If true, every character is replaced with the secret character (see secret_character).
   procedure Set_Secret (Self : Godot.LineEdit.LineEdit; Enabled : Boolean);

   --  If true, every character is replaced with the secret character (see secret_character).
   function Is_Secret (Self : Godot.LineEdit.LineEdit) return Boolean;

   --  The character to use to mask secret input. Only a single character can be used as the secret character. If
   --  it is longer than one character, only the first one will be used. If it is empty, a space will be used
   --  instead.
   procedure Set_Secret_Character (Self : Godot.LineEdit.LineEdit; Character : Godot.GString);

   --  The character to use to mask secret input. Only a single character can be used as the secret character. If
   --  it is longer than one character, only the first one will be used. If it is empty, a space will be used
   --  instead.
   function Get_Secret_Character (Self : Godot.LineEdit.LineEdit) return Godot.GString;

   --  Executes a given action as defined in the MenuItems enum.
   procedure Menu_Option (Self : Godot.LineEdit.LineEdit; Option : Integer);

   --  Returns the PopupMenu of this LineEdit. By default, this menu is displayed when right-clicking on the
   --  LineEdit.
   --  You can add custom menu items or remove standard ones. Make sure your IDs don't conflict with the standard
   --  ones (see MenuItems). For example:
   --
   --    func _ready():
   --        var menu = get_menu()
   --        # Remove all items after "Redo".
   --        menu.item_count = menu.get_item_index(MENU_REDO) + 1
   --        # Add custom items.
   --        menu.add_separator()
   --        menu.add_item("Insert Date", MENU_MAX + 1)
   --        # Connect callback.
   --        menu.id_pressed.connect(_on_item_pressed)
   --
   --    func _on_item_pressed(id):
   --        if id == MENU_MAX + 1:
   --            insert_text_at_caret(Time.get_date_string_from_system())
   --
   --  Warning: This is a required internal node, removing and freeing it may cause a crash. If you wish to hide
   --  it or any of its children, use their Window.visible property.
   function Get_Menu (Self : Godot.LineEdit.LineEdit) return Godot.PopupMenu.PopupMenu'Class;

   --  Returns whether the menu is visible. Use this instead of get_menu().visible to improve performance (so the
   --  creation of the menu is avoided).
   function Is_Menu_Visible (Self : Godot.LineEdit.LineEdit) return Boolean;

   --  If true, the context menu will appear when right-clicked.
   procedure Set_Context_Menu_Enabled (Self : Godot.LineEdit.LineEdit; Enable : Boolean);

   --  If true, the context menu will appear when right-clicked.
   function Is_Context_Menu_Enabled (Self : Godot.LineEdit.LineEdit) return Boolean;

   --  If true, "Emoji and Symbols" menu is enabled.
   procedure Set_Emoji_Menu_Enabled (Self : Godot.LineEdit.LineEdit; Enable : Boolean);

   --  If true, "Emoji and Symbols" menu is enabled.
   function Is_Emoji_Menu_Enabled (Self : Godot.LineEdit.LineEdit) return Boolean;

   --  If true and caret_mid_grapheme is false, backspace deletes an entire composite character such as ????,
   --  instead of deleting part of the composite character.
   procedure Set_Backspace_Deletes_Composite_Character_Enabled (Self : Godot.LineEdit.LineEdit; Enable : Boolean);

   --  If true and caret_mid_grapheme is false, backspace deletes an entire composite character such as ????,
   --  instead of deleting part of the composite character.
   function Is_Backspace_Deletes_Composite_Character_Enabled (Self : Godot.LineEdit.LineEdit) return Boolean;

   --  If true, the native virtual keyboard is enabled on platforms that support it.
   procedure Set_Virtual_Keyboard_Enabled (Self : Godot.LineEdit.LineEdit; Enable : Boolean);

   --  If true, the native virtual keyboard is enabled on platforms that support it.
   function Is_Virtual_Keyboard_Enabled (Self : Godot.LineEdit.LineEdit) return Boolean;

   --  If true, the native virtual keyboard is shown on focus events on platforms that support it.
   procedure Set_Virtual_Keyboard_Show_On_Focus (Self : Godot.LineEdit.LineEdit; Show_On_Focus : Boolean);

   --  If true, the native virtual keyboard is shown on focus events on platforms that support it.
   function Get_Virtual_Keyboard_Show_On_Focus (Self : Godot.LineEdit.LineEdit) return Boolean;

   --  Specifies the type of virtual keyboard to show.
   procedure Set_Virtual_Keyboard_Type
     (Self       : Godot.LineEdit.LineEdit;
      Type_Value : Godot.LineEdit.VirtualKeyboardType);

   --  Specifies the type of virtual keyboard to show.
   function Get_Virtual_Keyboard_Type (Self : Godot.LineEdit.LineEdit) return Godot.LineEdit.VirtualKeyboardType;

   --  If true, the LineEdit will show a clear button if text is not empty, which can be used to clear the text
   --  quickly.
   procedure Set_Clear_Button_Enabled (Self : Godot.LineEdit.LineEdit; Enable : Boolean);

   --  If true, the LineEdit will show a clear button if text is not empty, which can be used to clear the text
   --  quickly.
   function Is_Clear_Button_Enabled (Self : Godot.LineEdit.LineEdit) return Boolean;

   --  If true, shortcut keys for context menu items are enabled, even if the context menu is disabled.
   procedure Set_Shortcut_Keys_Enabled (Self : Godot.LineEdit.LineEdit; Enable : Boolean);

   --  If true, shortcut keys for context menu items are enabled, even if the context menu is disabled.
   function Is_Shortcut_Keys_Enabled (Self : Godot.LineEdit.LineEdit) return Boolean;

   --  If false, using middle mouse button to paste clipboard will be disabled.
   --  Note: This method is only implemented on Linux.
   procedure Set_Middle_Mouse_Paste_Enabled (Self : Godot.LineEdit.LineEdit; Enable : Boolean);

   --  If false, using middle mouse button to paste clipboard will be disabled.
   --  Note: This method is only implemented on Linux.
   function Is_Middle_Mouse_Paste_Enabled (Self : Godot.LineEdit.LineEdit) return Boolean;

   --  If false, it's impossible to select the text using mouse nor keyboard.
   procedure Set_Selecting_Enabled (Self : Godot.LineEdit.LineEdit; Enable : Boolean);

   --  If false, it's impossible to select the text using mouse nor keyboard.
   function Is_Selecting_Enabled (Self : Godot.LineEdit.LineEdit) return Boolean;

   --  If true, the selected text will be deselected when focus is lost.
   procedure Set_Deselect_On_Focus_Loss_Enabled (Self : Godot.LineEdit.LineEdit; Enable : Boolean);

   --  If true, the selected text will be deselected when focus is lost.
   function Is_Deselect_On_Focus_Loss_Enabled (Self : Godot.LineEdit.LineEdit) return Boolean;

   --  If true, allow drag and drop of selected text.
   procedure Set_Drag_And_Drop_Selection_Enabled (Self : Godot.LineEdit.LineEdit; Enable : Boolean);

   --  If true, allow drag and drop of selected text.
   function Is_Drag_And_Drop_Selection_Enabled (Self : Godot.LineEdit.LineEdit) return Boolean;

   --  Sets the icon that will appear in the right end of the LineEdit if there's no text, or always, if
   --  clear_button_enabled is set to false.
   procedure Set_Right_Icon (Self : Godot.LineEdit.LineEdit; Icon : Godot.Texture2D.Texture2D'Class);

   --  Sets the icon that will appear in the right end of the LineEdit if there's no text, or always, if
   --  clear_button_enabled is set to false.
   function Get_Right_Icon (Self : Godot.LineEdit.LineEdit) return Godot.Texture2D.Texture2D'Class;

   --  Define the scaling behavior of the right_icon and the clear button.
   procedure Set_Icon_Expand_Mode (Self : Godot.LineEdit.LineEdit; Mode : Godot.LineEdit.ExpandMode);

   --  Define the scaling behavior of the right_icon and the clear button.
   function Get_Icon_Expand_Mode (Self : Godot.LineEdit.LineEdit) return Godot.LineEdit.ExpandMode;

   --  Scale ratio of the icon when icon_expand_mode is set to EXPAND_MODE_FIT_TO_LINE_EDIT.
   procedure Set_Right_Icon_Scale (Self : Godot.LineEdit.LineEdit; Scale : Float);

   --  Scale ratio of the icon when icon_expand_mode is set to EXPAND_MODE_FIT_TO_LINE_EDIT.
   function Get_Right_Icon_Scale (Self : Godot.LineEdit.LineEdit) return Float;

   --  If true, the LineEdit doesn't display decoration.
   procedure Set_Flat (Self : Godot.LineEdit.LineEdit; Enabled : Boolean);

   --  If true, the LineEdit doesn't display decoration.
   function Is_Flat (Self : Godot.LineEdit.LineEdit) return Boolean;

   --  If true, the LineEdit will select the whole text when it gains focus.
   procedure Set_Select_All_On_Focus (Self : Godot.LineEdit.LineEdit; Enabled : Boolean);

   --  If true, the LineEdit will select the whole text when it gains focus.
   function Is_Select_All_On_Focus (Self : Godot.LineEdit.LineEdit) return Boolean;

   --  Make Extended, an Ada type derived from LineEdit, a new Godot class named Name. Give the procedures that
   --  override Godot's virtual methods (Ready => My_Ready'Access...); leave out the others. Instantiate at
   --  library level, and call Register when your library initializes at the Scene level (on the main thread).
   --  Runs_In_Editor: run the class's code in the editor too, as GDScript's @tool does.
   generic
      type Extended is new Godot.LineEdit.LineEdit with private;
      Name : Standard.String;
      Runs_In_Editor : Boolean := False;
      --  Every notification the object receives, as _notification in GDScript: What is one of the
      --  NOTIFICATION_ constants of this class and its ancestors, such as NOTIFICATION_READY.
      Notification : access procedure (Self : in out Extended; What : Integer) := null;
      --  The class options and object callbacks below are documented in Godot.Classes.
      Is_Abstract : Boolean := False;
      Is_Virtual : Boolean := False;
      Icon : Standard.String := "";
      Image : access function (Self : Extended) return Standard.String := null;
      Revert_Property : access function
        (Self : Extended; Property : Standard.String; Value : out Godot.Variant) return Boolean := null;
      Validate_Property : access procedure
        (Self : Extended; Property : Standard.String; Usage : in out Godot.Global_Scope.PropertyUsageFlags)
        := null;
      Get_Property : access function
        (Self : Extended; Property : Standard.String; Value : out Godot.Variant) return Boolean := null;
      Set_Property : access function
        (Self : in out Extended; Property : Standard.String; Value : Godot.Variant) return Boolean := null;
      Property_List : access function (Self : Extended) return Godot.Properties.Property_List := null;
      --  Virtual method to be implemented by the user. Returns whether the given Point is inside this
      --  control. (Godot's _has_point; in full: Godot.Control.Extension)
      Has_Point :
        access function
          (Self  : in out Extended;
           Point : Godot.Vector2)
          return Boolean := null;
      --  User defined BiDi algorithm override function. (Godot's _structured_text_parser; in full:
      --  Godot.Control.Extension)
      Structured_Text_Parser :
        access function
          (Self : in out Extended;
           Args : Godot.GArray;
           Text : Godot.GString)
          return Godot.GArray := null;
      --  Virtual method to be implemented by the user. Returns the maximum size for this control. Alternative
      --  to custom_maximum_size for controlling maximum size via code. The actual maximum size will be the
      --  max value of these two (in each axis separately). (Godot's _get_maximum_size; in full:
      --  Godot.Control.Extension)
      Get_Maximum_Size :
        access function
          (Self : in out Extended)
          return Godot.Vector2 := null;
      --  Virtual method to be implemented by the user. Returns the minimum size for this control. Alternative
      --  to custom_minimum_size for controlling minimum size via code. The actual minimum size will be the
      --  max value of these two (in each axis separately). (Godot's _get_minimum_size; in full:
      --  Godot.Control.Extension)
      Get_Minimum_Size :
        access function
          (Self : in out Extended)
          return Godot.Vector2 := null;
      --  Virtual method to be implemented by the user. Returns the tooltip text for the position At_Position
      --  in the control's local coordinates, which will typically appear when the cursor is resting over this
      --  control. See Get_Tooltip. (Godot's _get_tooltip; in full: Godot.Control.Extension)
      Get_Tooltip :
        access function
          (Self        : in out Extended;
           At_Position : Godot.Vector2)
          return Godot.GString := null;
      --  Return the auto-translation mode at the given At_Position. If not implemented, the
      --  tooltip_auto_translate_mode property will be used instead. (Godot's
      --  _get_tooltip_auto_translate_mode_at; in full: Godot.Control.Extension)
      Get_Tooltip_Auto_Translate_Mode_At :
        access function
          (Self        : in out Extended;
           At_Position : Godot.Vector2)
          return Godot.Node.AutoTranslateMode := null;
      --  Godot calls this method to get data that can be dragged and dropped onto controls that expect drop
      --  data. Returns null if there is no data to drag. Controls that want to receive drop data should
      --  implement Can_Drop_Data and Drop_Data. At_Position is local to this control. Drag may be forced with
      --  Force_Drag. (Godot's _get_drag_data; in full: Godot.Control.Extension)
      Get_Drag_Data :
        access function
          (Self        : in out Extended;
           At_Position : Godot.Vector2)
          return Godot.Variant := null;
      --  Godot calls this method to test if Data from a control's Get_Drag_Data can be dropped at
      --  At_Position. At_Position is local to this control. (Godot's _can_drop_data; in full:
      --  Godot.Control.Extension)
      Can_Drop_Data :
        access function
          (Self        : in out Extended;
           At_Position : Godot.Vector2;
           Data        : Godot.Variant)
          return Boolean := null;
      --  Godot calls this method to pass you the Data from a control's Get_Drag_Data result. Godot first
      --  calls Can_Drop_Data to test if Data is allowed to drop at At_Position where At_Position is local to
      --  this control. (Godot's _drop_data; in full: Godot.Control.Extension)
      Drop_Data :
        access procedure
          (Self        : in out Extended;
           At_Position : Godot.Vector2;
           Data        : Godot.Variant) := null;
      --  Virtual method to be implemented by the user. Returns a Control node that should be used as a
      --  tooltip instead of the default one. For_Text is the return value of Get_Tooltip. (Godot's
      --  _make_custom_tooltip; in full: Godot.Control.Extension)
      Make_Custom_Tooltip :
        access function
          (Self     : in out Extended;
           For_Text : Godot.GString)
          return Godot.Object.Object'Class := null;
      --  Virtual method to be implemented by the user. Returns the cursor shape for the position At_Position
      --  in the control's local coordinates, which will typically be used while hovering over this control.
      --  See Get_Cursor_Shape. (Godot's _get_cursor_shape; in full: Godot.Control.Extension)
      Get_Cursor_Shape :
        access function
          (Self        : in out Extended;
           At_Position : Godot.Vector2)
          return Integer := null;
      --  Return the description of the keyboard shortcuts and other contextual help for this control.
      --  (Godot's _accessibility_get_contextual_info; in full: Godot.Control.Extension)
      Accessibility_Get_Contextual_Info :
        access function
          (Self : in out Extended)
          return Godot.GString := null;
      --  Override this method to return a human-readable description of the position of the child Node in the
      --  custom container, added to the accessibility_name. (Godot's _get_accessibility_container_name; in
      --  full: Godot.Control.Extension)
      Get_Accessibility_Container_Name :
        access function
          (Self       : in out Extended;
           Node_Value : Godot.Node.Node'Class)
          return Godot.GString := null;
      --  Virtual method to be implemented by the user. Override this method to handle and accept inputs on UI
      --  elements. See also Accept_Event. (Godot's _gui_input; in full: Godot.Control.Extension)
      Gui_Input :
        access procedure
          (Self  : in out Extended;
           Event : Godot.InputEvent.InputEvent'Class) := null;
      --  Called when CanvasItem has been requested to redraw (after Queue_Redraw is called, either manually
      --  or by the engine). (Godot's _draw; in full: Godot.CanvasItem.Extension)
      Draw :
        access procedure
          (Self : in out Extended) := null;
      --  Called on each idle frame, prior to rendering, and after physics ticks have been processed.
      --  Delta_Value is the time between frames in seconds. (Godot's _process; in full: Godot.Node.Extension)
      Process :
        access procedure
          (Self        : in out Extended;
           Delta_Value : Long_Float) := null;
      --  Called once on each physics tick, and allows Nodes to synchronize their logic with physics ticks.
      --  Delta_Value is the logical time between physics ticks in seconds and is equal to Engine.time_scale /
      --  Engine.physics_ticks_per_second. (Godot's _physics_process; in full: Godot.Node.Extension)
      Physics_Process :
        access procedure
          (Self        : in out Extended;
           Delta_Value : Long_Float) := null;
      --  Called when the node enters the SceneTree (e.g. upon instantiating, scene changing, or after calling
      --  Add_Child in a script). If the node has children, its Enter_Tree callback will be called first, and
      --  then that of the children. (Godot's _enter_tree; in full: Godot.Node.Extension)
      Enter_Tree :
        access procedure
          (Self : in out Extended) := null;
      --  Called when the node is about to leave the SceneTree (e.g. upon freeing, scene changing, or after
      --  calling Remove_Child in a script). If the node has children, its Exit_Tree callback will be called
      --  last, after all its children have left the tree. (Godot's _exit_tree; in full: Godot.Node.Extension)
      Exit_Tree :
        access procedure
          (Self : in out Extended) := null;
      --  Called when the node is "ready", i.e. when both the node and its children have entered the scene
      --  tree. If the node has children, their Ready callbacks get triggered first, and the parent node will
      --  receive the ready notification afterwards. (Godot's _ready; in full: Godot.Node.Extension)
      Ready :
        access procedure
          (Self : in out Extended) := null;
      --  The elements in the array returned from this method are displayed as warnings in the Scene dock if
      --  the script that overrides it is a tool script. (Godot's _get_configuration_warnings; in full:
      --  Godot.Node.Extension)
      Get_Configuration_Warnings :
        access function
          (Self : in out Extended)
          return Godot.PackedStringArray := null;
      --  The elements in the array returned from this method are displayed as warnings in the Scene dock if
      --  the script that overrides it is a tool script, and accessibility warnings are enabled in the editor
      --  settings. (Godot's _get_accessibility_configuration_warnings; in full: Godot.Node.Extension)
      Get_Accessibility_Configuration_Warnings :
        access function
          (Self : in out Extended)
          return Godot.PackedStringArray := null;
      --  Called when there is an input event. The input event propagates up through the node tree until a
      --  node consumes it. (Godot's _input; in full: Godot.Node.Extension)
      Input :
        access procedure
          (Self  : in out Extended;
           Event : Godot.InputEvent.InputEvent'Class) := null;
      --  Called when an InputEventKey, InputEventShortcut, or InputEventJoypadButton hasn't been consumed by
      --  Input or any GUI Control item. It is called before Unhandled_Key_Input and Unhandled_Input. The
      --  input event propagates up through the node tree until a node consumes it. (Godot's _shortcut_input;
      --  in full: Godot.Node.Extension)
      Shortcut_Input :
        access procedure
          (Self  : in out Extended;
           Event : Godot.InputEvent.InputEvent'Class) := null;
      --  Called when an InputEvent hasn't been consumed by Input or any GUI Control item. It is called after
      --  Shortcut_Input and after Unhandled_Key_Input. The input event propagates up through the node tree
      --  until a node consumes it. (Godot's _unhandled_input; in full: Godot.Node.Extension)
      Unhandled_Input :
        access procedure
          (Self  : in out Extended;
           Event : Godot.InputEvent.InputEvent'Class) := null;
      --  Called when an InputEventKey hasn't been consumed by Input or any GUI Control item. It is called
      --  after Shortcut_Input but before Unhandled_Input. The input event propagates up through the node tree
      --  until a node consumes it. (Godot's _unhandled_key_input; in full: Godot.Node.Extension)
      Unhandled_Key_Input :
        access procedure
          (Self  : in out Extended;
           Event : Godot.InputEvent.InputEvent'Class) := null;
      --  Called during accessibility information updates to determine the currently focused sub-element,
      --  should return a sub-element RID or the value returned by Get_Accessibility_Element. (Godot's
      --  _get_focused_accessibility_element; in full: Godot.Node.Extension)
      Get_Focused_Accessibility_Element :
        access function
          (Self : in out Extended)
          return Godot.RID := null;
   package Extension is

      package Shared is new Godot.Classes
        (Extended, Name, "LineEdit", Runs_In_Editor, Notification, Is_Abstract, Is_Virtual, Icon, Image,
         Revert_Property, Validate_Property, Get_Property, Set_Property, Property_List);

      --  Make the class known to Godot, with the overrides given and every method, property and signal
      --  instantiated so far.
      procedure Register;

      --  Methods, properties and signals: see Godot.Classes, which documents them.
      procedure Add_Signal
        (Signal    : Standard.String;
         Arguments : Godot.Signals.Argument_List := Godot.Signals.NO_ARGUMENTS) renames Shared.Add_Signal;
      subtype Method is Shared.Method;
      function To_Callable (Self : Extended; Call : not null Method) return Godot.Callable
        renames Shared.To_Callable;
      procedure Add_Method
        (Method_Name : Standard.String;
         Call        : not null Method;
         Arguments   : Godot.Signals.Argument_List := Godot.Signals.NO_ARGUMENTS;
         Defaults    : Godot.Variant_Array := Godot.NO_VARIANTS) renames Shared.Add_Method;
      subtype Function_Method is Shared.Function_Method;
      procedure Add_Method
        (Method_Name : Standard.String;
         Call        : not null Function_Method;
         Arguments   : Godot.Signals.Argument_List := Godot.Signals.NO_ARGUMENTS;
         Result      : Godot.Variant_Type := Godot.TYPE_NIL;
         Defaults    : Godot.Variant_Array := Godot.NO_VARIANTS) renames Shared.Add_Method;
      procedure Add_Static_Method
        (Method_Name : Standard.String;
         Call        : not null Godot.Callables.Procedure_Access;
         Arguments   : Godot.Signals.Argument_List := Godot.Signals.NO_ARGUMENTS;
         Defaults    : Godot.Variant_Array := Godot.NO_VARIANTS) renames Shared.Add_Static_Method;
      procedure Add_Static_Method
        (Method_Name : Standard.String;
         Call        : not null Godot.Callables.Function_Access;
         Arguments   : Godot.Signals.Argument_List := Godot.Signals.NO_ARGUMENTS;
         Result      : Godot.Variant_Type := Godot.TYPE_NIL;
         Defaults    : Godot.Variant_Array := Godot.NO_VARIANTS) renames Shared.Add_Static_Method;
      subtype Getter is Shared.Getter;
      subtype Setter is Shared.Setter;
      procedure Add_Property
        (Property    : Standard.String;
         Kind        : Godot.Variant_Type;
         Get         : not null Getter;
         Set         : Setter := null;
         Hint        : Godot.Global_Scope.PropertyHint := Godot.Global_Scope.PROPERTY_HINT_NONE;
         Hint_String : Standard.String := "";
         Usage       : Godot.Global_Scope.PropertyUsageFlags := Godot.Global_Scope.PROPERTY_USAGE_DEFAULT)
        renames Shared.Add_Property;
      function Get (Item : Godot.Wrapper'Class) return access Extended renames Shared.Get;
      procedure Add_Constant
        (Constant_Name : Standard.String;
         Value         : Long_Long_Integer;
         Enum_Name     : Standard.String := "";
         Bitfield      : Boolean := False) renames Shared.Add_Constant;
      procedure Add_Group (Group_Name : Standard.String; Prefix : Standard.String := "")
        renames Shared.Add_Group;
      procedure Add_Subgroup (Subgroup_Name : Standard.String; Prefix : Standard.String := "")
        renames Shared.Add_Subgroup;
      procedure Add_Editor_Plugin renames Shared.Add_Editor_Plugin;

      --  Typed properties of common types, added by plain calls after Register (see Godot.Classes.Typed).
      package Booleans is new Shared.Typed (Boolean, Godot.To_Variant, Godot.From_Variant, Godot.Kind_Of);
      package Integers is new Shared.Typed
        (Long_Long_Integer, Godot.To_Variant, Godot.From_Variant, Godot.Kind_Of);
      package Floats is new Shared.Typed (Long_Float, Godot.To_Variant, Godot.From_Variant, Godot.Kind_Of);
      package Strings is new Shared.Typed
        (Standard.String, Godot.To_Variant, Godot.From_Variant, Godot.Kind_Of);
      package Vector2s is new Shared.Typed
        (Godot.Vector2, Godot.To_Variant, Godot.From_Variant, Godot.Kind_Of);
      package Vector3s is new Shared.Typed
        (Godot.Vector3, Godot.To_Variant, Godot.From_Variant, Godot.Kind_Of);

      generic package Property renames Shared.Property;
      generic package Read_Only_Property renames Shared.Read_Only_Property;
      generic package Indexed_Property renames Shared.Indexed_Property;
      generic package Typed renames Shared.Typed;
      generic package Enumeration renames Shared.Enumeration;
      generic package Group renames Shared.Group;
      generic package Subgroup renames Shared.Subgroup;
      generic package Function_0 renames Shared.Function_0;
      generic package Function_1 renames Shared.Function_1;
      generic package Function_2 renames Shared.Function_2;
      generic package Function_3 renames Shared.Function_3;
      generic package Function_4 renames Shared.Function_4;
      generic package Procedure_0 renames Shared.Procedure_0;
      generic package Procedure_1 renames Shared.Procedure_1;
      generic package Procedure_2 renames Shared.Procedure_2;
      generic package Procedure_3 renames Shared.Procedure_3;
      generic package Procedure_4 renames Shared.Procedure_4;
      generic package Signal_0 renames Shared.Signal_0;
      generic package Signal_1 renames Shared.Signal_1;
      generic package Signal_2 renames Shared.Signal_2;
      generic package Signal_3 renames Shared.Signal_3;
      generic package Signal_4 renames Shared.Signal_4;
      generic package Script_Procedure_0 renames Shared.Script_Procedure_0;
      generic package Script_Procedure_1 renames Shared.Script_Procedure_1;
      generic package Script_Procedure_2 renames Shared.Script_Procedure_2;
      generic package Script_Procedure_3 renames Shared.Script_Procedure_3;
      generic package Script_Procedure_4 renames Shared.Script_Procedure_4;
      generic package Script_Function_0 renames Shared.Script_Function_0;
      generic package Script_Function_1 renames Shared.Script_Function_1;
      generic package Script_Function_2 renames Shared.Script_Function_2;
      generic package Script_Function_3 renames Shared.Script_Function_3;
      generic package Script_Function_4 renames Shared.Script_Function_4;

   end Extension;

private

   --  Tell the runtime about this class, as the package elaborates.
   procedure Register;

end Godot.LineEdit;
