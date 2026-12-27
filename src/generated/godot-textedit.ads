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
with Interfaces;
limited with Godot.HScrollBar;
limited with Godot.InputEvent;
limited with Godot.PopupMenu;
limited with Godot.SyntaxHighlighter;
limited with Godot.TextServer;
limited with Godot.Texture2D;
limited with Godot.VScrollBar;

package Godot.TextEdit is

   --  A multiline text editor.
   --
   --  A multiline text editor. It also has limited facilities for editing code, such as syntax highlighting
   --  support. For more advanced facilities for editing code, see CodeEdit.
   --  While entering text, it is possible to insert special characters using Unicode, OEM or Windows alt codes:
   --  - To enter Unicode codepoints, hold Alt and type the codepoint on the numpad. For example, to enter the
   --  character a (U+00E1), hold Alt and type +E1 on the numpad (the leading zeroes can be omitted).
   --  - To enter OEM codepoints, hold Alt and type the code on the numpad. For example, to enter the character a
   --  (OEM 160), hold Alt and type 160 on the numpad.
   --  - To enter Windows codepoints, hold Alt and type the code on the numpad. For example, to enter the
   --  character a (Windows 0225), hold Alt and type 0, 2, 2, 5 on the numpad. The leading zero here must not be
   --  omitted, as this is how Windows codepoints are distinguished from OEM codepoints.
   --  Note: Most viewport, caret, and edit methods contain a caret_index argument for caret_multiple support.
   --  The argument should be one of the following: -1 for all carets, 0 for the main caret, or greater than 0
   --  for secondary carets in the order they were created.
   --  Note: When holding down Alt, the vertical scroll wheel will scroll 5 times as fast as it would normally
   --  do. This also works in the Godot script editor.
   --  [note]Line and column numbers are zero-based, like elements of an array. For example, the first line of
   --  text can be retrieved by get_line(0), the second line by get_line(1), and so on.[/note]
   type TextEdit is new Godot.Control.Control with null record;

   type MenuItems is
      --  Cuts (copies and clears) the selected text.
     (MENU_CUT,
      --  Copies the selected text.
      MENU_COPY,
      --  Pastes the clipboard text over the selected text (or at the cursor's position).
      MENU_PASTE,
      --  Erases the whole TextEdit text.
      MENU_CLEAR,
      --  Selects the whole TextEdit text.
      MENU_SELECT_ALL,
      --  Undoes the previous action.
      MENU_UNDO,
      --  Redoes the previous action.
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

   type EditAction is
      --  No current action.
     (ACTION_NONE,
      --  A typing action.
      ACTION_TYPING,
      --  A backwards delete action.
      ACTION_BACKSPACE,
      --  A forward delete action.
      ACTION_DELETE);
   for EditAction use
     (ACTION_NONE => 0,
      ACTION_TYPING => 1,
      ACTION_BACKSPACE => 2,
      ACTION_DELETE => 3);
   for EditAction'Size use 64;

   type SearchFlags is
      --  Match case when searching.
     (SEARCH_MATCH_CASE,
      --  Match whole words when searching.
      SEARCH_WHOLE_WORDS,
      --  Search from end to beginning.
      SEARCH_BACKWARDS);
   for SearchFlags use
     (SEARCH_MATCH_CASE => 1,
      SEARCH_WHOLE_WORDS => 2,
      SEARCH_BACKWARDS => 4);
   for SearchFlags'Size use 64;

   type CaretType is
      --  Vertical line caret.
     (CARET_TYPE_LINE,
      --  Block caret.
      CARET_TYPE_BLOCK);
   for CaretType use
     (CARET_TYPE_LINE => 0,
      CARET_TYPE_BLOCK => 1);
   for CaretType'Size use 64;

   type SelectionMode is
      --  Not selecting.
     (SELECTION_MODE_NONE,
      --  Select as if shift is pressed.
      SELECTION_MODE_SHIFT,
      --  Select single characters as if the user single clicked.
      SELECTION_MODE_POINTER,
      --  Select whole words as if the user double clicked.
      SELECTION_MODE_WORD,
      --  Select whole lines as if the user triple clicked.
      SELECTION_MODE_LINE);
   for SelectionMode use
     (SELECTION_MODE_NONE => 0,
      SELECTION_MODE_SHIFT => 1,
      SELECTION_MODE_POINTER => 2,
      SELECTION_MODE_WORD => 3,
      SELECTION_MODE_LINE => 4);
   for SelectionMode'Size use 64;

   type LineWrappingMode is
      --  Line wrapping is disabled.
     (LINE_WRAPPING_NONE,
      --  Line wrapping occurs at the control boundary, beyond what would normally be visible.
      LINE_WRAPPING_BOUNDARY);
   for LineWrappingMode use
     (LINE_WRAPPING_NONE => 0,
      LINE_WRAPPING_BOUNDARY => 1);
   for LineWrappingMode'Size use 64;

   type GutterType is
      --  When a gutter is set to string using Set_Gutter_Type, it is used to contain text set via the
      --  Set_Line_Gutter_Text method.
     (GUTTER_TYPE_STRING,
      --  When a gutter is set to icon using Set_Gutter_Type, it is used to contain an icon set via the
      --  Set_Line_Gutter_Icon method.
      GUTTER_TYPE_ICON,
      --  When a gutter is set to custom using Set_Gutter_Type, it is used to contain custom visuals
      --  controlled by a callback method set via the Set_Gutter_Custom_Draw method.
      GUTTER_TYPE_CUSTOM);
   for GutterType use
     (GUTTER_TYPE_STRING => 0,
      GUTTER_TYPE_ICON => 1,
      GUTTER_TYPE_CUSTOM => 2);
   for GutterType'Size use 64;

   --  A new TextEdit, like TextEdit.new () in GDScript.
   function Create return TextEdit'Class;

   --  Returns true if the user has text in the Input Method Editor (https://en.wikipedia.org/wiki/Input_method)
   --  (IME).
   function Has_Ime_Text (Self : Godot.TextEdit.TextEdit) return Boolean;

   --  Closes the Input Method Editor (https://en.wikipedia.org/wiki/Input_method) (IME) if it is open. Any text
   --  in the IME will be lost.
   procedure Cancel_Ime (Self : Godot.TextEdit.TextEdit);

   --  Applies text from the Input Method Editor (https://en.wikipedia.org/wiki/Input_method) (IME) to each caret
   --  and closes the IME if it is open.
   procedure Apply_Ime (Self : Godot.TextEdit.TextEdit);

   --  If false, existing text cannot be modified and new text cannot be added.
   procedure Set_Editable (Self : Godot.TextEdit.TextEdit; Enabled : Boolean);

   --  If false, existing text cannot be modified and new text cannot be added.
   function Is_Editable (Self : Godot.TextEdit.TextEdit) return Boolean;

   --  Base text writing direction.
   procedure Set_Text_Direction (Self : Godot.TextEdit.TextEdit; Direction : Godot.Control.TextDirection);

   --  Base text writing direction.
   function Get_Text_Direction (Self : Godot.TextEdit.TextEdit) return Godot.Control.TextDirection;

   --  Language code used for line-breaking and text shaping algorithms. If left empty, the current locale is
   --  used instead.
   procedure Set_Language (Self : Godot.TextEdit.TextEdit; Language : Godot.GString);

   --  Language code used for line-breaking and text shaping algorithms. If left empty, the current locale is
   --  used instead.
   function Get_Language (Self : Godot.TextEdit.TextEdit) return Godot.GString;

   --  Set BiDi algorithm override for the structured text.
   procedure Set_Structured_Text_Bidi_Override
     (Self   : Godot.TextEdit.TextEdit;
      Parser : Godot.TextServer.StructuredTextParser);

   --  Set BiDi algorithm override for the structured text.
   function Get_Structured_Text_Bidi_Override
     (Self : Godot.TextEdit.TextEdit) return Godot.TextServer.StructuredTextParser;

   --  Set additional options for BiDi override.
   procedure Set_Structured_Text_Bidi_Override_Options (Self : Godot.TextEdit.TextEdit; Args : Godot.GArray);

   --  Set additional options for BiDi override.
   function Get_Structured_Text_Bidi_Override_Options (Self : Godot.TextEdit.TextEdit) return Godot.GArray;

   --  Sets the tab size for the TextEdit to use.
   procedure Set_Tab_Size (Self : Godot.TextEdit.TextEdit; Size : Integer);

   --  Returns the TextEdit's tab size.
   function Get_Tab_Size (Self : Godot.TextEdit.TextEdit) return Integer;

   --  If true, all wrapped lines are indented to the same amount as the unwrapped line.
   procedure Set_Indent_Wrapped_Lines (Self : Godot.TextEdit.TextEdit; Enabled : Boolean);

   --  If true, all wrapped lines are indented to the same amount as the unwrapped line.
   function Is_Indent_Wrapped_Lines (Self : Godot.TextEdit.TextEdit) return Boolean;

   --  If true, ProjectSettings.input/ui_text_indent input Tab character, otherwise it moves keyboard focus to
   --  the next Control in the scene.
   procedure Set_Tab_Input_Mode (Self : Godot.TextEdit.TextEdit; Enabled : Boolean);

   --  If true, ProjectSettings.input/ui_text_indent input Tab character, otherwise it moves keyboard focus to
   --  the next Control in the scene.
   function Get_Tab_Input_Mode (Self : Godot.TextEdit.TextEdit) return Boolean;

   --  If true, enables overtype mode. In this mode, typing overrides existing text instead of inserting text.
   --  The ProjectSettings.input/ui_text_toggle_insert_mode action toggles overtype mode. See
   --  Is_Overtype_Mode_Enabled.
   procedure Set_Overtype_Mode_Enabled (Self : Godot.TextEdit.TextEdit; Enabled : Boolean);

   --  Returns true if overtype mode is enabled. See Set_Overtype_Mode_Enabled.
   function Is_Overtype_Mode_Enabled (Self : Godot.TextEdit.TextEdit) return Boolean;

   --  If true, a right-click displays the context menu.
   procedure Set_Context_Menu_Enabled (Self : Godot.TextEdit.TextEdit; Enabled : Boolean);

   --  If true, a right-click displays the context menu.
   function Is_Context_Menu_Enabled (Self : Godot.TextEdit.TextEdit) return Boolean;

   --  If true, "Emoji and Symbols" menu is enabled.
   procedure Set_Emoji_Menu_Enabled (Self : Godot.TextEdit.TextEdit; Enable : Boolean);

   --  If true, "Emoji and Symbols" menu is enabled.
   function Is_Emoji_Menu_Enabled (Self : Godot.TextEdit.TextEdit) return Boolean;

   --  If true and caret_mid_grapheme is false, backspace deletes an entire composite character such as ????,
   --  instead of deleting part of the composite character.
   procedure Set_Backspace_Deletes_Composite_Character_Enabled (Self : Godot.TextEdit.TextEdit; Enable : Boolean);

   --  If true and caret_mid_grapheme is false, backspace deletes an entire composite character such as ????,
   --  instead of deleting part of the composite character.
   function Is_Backspace_Deletes_Composite_Character_Enabled (Self : Godot.TextEdit.TextEdit) return Boolean;

   --  If true, shortcut keys for context menu items are enabled, even if the context menu is disabled.
   procedure Set_Shortcut_Keys_Enabled (Self : Godot.TextEdit.TextEdit; Enabled : Boolean);

   --  If true, shortcut keys for context menu items are enabled, even if the context menu is disabled.
   function Is_Shortcut_Keys_Enabled (Self : Godot.TextEdit.TextEdit) return Boolean;

   --  If true, the native virtual keyboard is enabled on platforms that support it.
   procedure Set_Virtual_Keyboard_Enabled (Self : Godot.TextEdit.TextEdit; Enabled : Boolean);

   --  If true, the native virtual keyboard is enabled on platforms that support it.
   function Is_Virtual_Keyboard_Enabled (Self : Godot.TextEdit.TextEdit) return Boolean;

   --  If true, the native virtual keyboard is shown on focus events on platforms that support it.
   procedure Set_Virtual_Keyboard_Show_On_Focus (Self : Godot.TextEdit.TextEdit; Show_On_Focus : Boolean);

   --  If true, the native virtual keyboard is shown on focus events on platforms that support it.
   function Get_Virtual_Keyboard_Show_On_Focus (Self : Godot.TextEdit.TextEdit) return Boolean;

   --  If false, using middle mouse button to paste clipboard will be disabled.
   --  Note: This method is only implemented on Linux.
   procedure Set_Middle_Mouse_Paste_Enabled (Self : Godot.TextEdit.TextEdit; Enabled : Boolean);

   --  If false, using middle mouse button to paste clipboard will be disabled.
   --  Note: This method is only implemented on Linux.
   function Is_Middle_Mouse_Paste_Enabled (Self : Godot.TextEdit.TextEdit) return Boolean;

   --  If true, copying or cutting without a selection is performed on all lines with a caret. Otherwise, copy
   --  and cut require a selection.
   procedure Set_Empty_Selection_Clipboard_Enabled (Self : Godot.TextEdit.TextEdit; Enabled : Boolean);

   --  If true, copying or cutting without a selection is performed on all lines with a caret. Otherwise, copy
   --  and cut require a selection.
   function Is_Empty_Selection_Clipboard_Enabled (Self : Godot.TextEdit.TextEdit) return Boolean;

   --  Clears all text and related state. This clears the text content, selections, carets, and gutter line data.
   --  If editable is false, clears the undo history, otherwise preserves it. Does not reset other values (such
   --  as placeholder_text, font, colors) to their defaults.
   procedure Clear (Self : Godot.TextEdit.TextEdit);

   --  String value of the TextEdit.
   procedure Set_Text (Self : Godot.TextEdit.TextEdit; Text : Godot.GString);

   --  String value of the TextEdit.
   function Get_Text (Self : Godot.TextEdit.TextEdit) return Godot.GString;

   --  Returns the number of lines in the text.
   function Get_Line_Count (Self : Godot.TextEdit.TextEdit) return Integer;

   --  Text shown when the TextEdit is empty. It is not the TextEdit's default value (see text).
   procedure Set_Placeholder (Self : Godot.TextEdit.TextEdit; Text : Godot.GString);

   --  Text shown when the TextEdit is empty. It is not the TextEdit's default value (see text).
   function Get_Placeholder (Self : Godot.TextEdit.TextEdit) return Godot.GString;

   --  Sets the text for a specific Line.
   --  Carets on the line will attempt to keep their visual x position.
   procedure Set_Line
     (Self     : Godot.TextEdit.TextEdit;
      Line     : Integer;
      New_Text : Godot.GString);

   --  Returns the text of a specific line.
   function Get_Line (Self : Godot.TextEdit.TextEdit; Line : Integer) return Godot.GString;

   --  Returns line text as it is currently displayed, including IME composition string.
   function Get_Line_With_Ime (Self : Godot.TextEdit.TextEdit; Line : Integer) return Godot.GString;

   --  Returns the width in pixels of the Wrap_Index on Line.
   function Get_Line_Width
     (Self       : Godot.TextEdit.TextEdit;
      Line       : Integer;
      Wrap_Index : Integer := -1) return Integer;

   --  Returns the maximum value of the line height among all lines.
   --  Note: The return value is influenced by line_spacing and font_size. And it will not be less than 1.
   function Get_Line_Height (Self : Godot.TextEdit.TextEdit) return Integer;

   --  Returns the indent level of the given line. This is the number of spaces and tabs at the beginning of the
   --  line, with the tabs taking the tab size into account (see Get_Tab_Size).
   function Get_Indent_Level (Self : Godot.TextEdit.TextEdit; Line : Integer) return Integer;

   --  Returns the first column containing a non-whitespace character on the given line. If there is only
   --  whitespace, returns the number of characters.
   function Get_First_Non_Whitespace_Column (Self : Godot.TextEdit.TextEdit; Line : Integer) return Integer;

   --  Swaps the two lines. Carets will be swapped with the lines.
   procedure Swap_Lines
     (Self      : Godot.TextEdit.TextEdit;
      From_Line : Integer;
      To_Line   : Integer);

   --  Inserts a new line with Text at Line.
   procedure Insert_Line_At
     (Self : Godot.TextEdit.TextEdit;
      Line : Integer;
      Text : Godot.GString);

   --  Removes the line of text at Line. Carets on this line will attempt to match their previous visual x
   --  position.
   --  If Move_Carets_Down is true carets will move to the next line down, otherwise carets will move up.
   procedure Remove_Line_At
     (Self             : Godot.TextEdit.TextEdit;
      Line             : Integer;
      Move_Carets_Down : Boolean := True);

   --  Insert the specified text at the caret position.
   procedure Insert_Text_At_Caret
     (Self        : Godot.TextEdit.TextEdit;
      Text        : Godot.GString;
      Caret_Index : Integer := -1);

   --  Inserts the Text at Line and Column.
   --  If Before_Selection_Begin is true, carets and selections that begin at Line and Column will moved to the
   --  end of the inserted text, along with all carets after it.
   --  If Before_Selection_End is true, selections that end at Line and Column will be extended to the end of the
   --  inserted text. These parameters can be used to insert text inside of or outside of selections.
   procedure Insert_Text
     (Self                   : Godot.TextEdit.TextEdit;
      Text                   : Godot.GString;
      Line                   : Integer;
      Column                 : Integer;
      Before_Selection_Begin : Boolean := True;
      Before_Selection_End   : Boolean := False);

   --  Removes text between the given positions.
   procedure Remove_Text
     (Self        : Godot.TextEdit.TextEdit;
      From_Line   : Integer;
      From_Column : Integer;
      To_Line     : Integer;
      To_Column   : Integer);

   --  Returns the last unhidden line in the entire TextEdit.
   function Get_Last_Unhidden_Line (Self : Godot.TextEdit.TextEdit) return Integer;

   --  Returns the count to the next visible line from Line to line + visible_amount. Can also count backwards.
   --  For example if a TextEdit has 5 lines with lines 2 and 3 hidden, calling this with line = 1,
   --  visible_amount = 1 would return 3.
   function Get_Next_Visible_Line_Offset_From
     (Self           : Godot.TextEdit.TextEdit;
      Line           : Integer;
      Visible_Amount : Integer) return Integer;

   --  Similar to Get_Next_Visible_Line_Offset_From, but takes into account the line wrap indexes. In the
   --  returned vector, x is the line, y is the wrap index.
   function Get_Next_Visible_Line_Index_Offset_From
     (Self           : Godot.TextEdit.TextEdit;
      Line           : Integer;
      Wrap_Index     : Integer;
      Visible_Amount : Integer) return Godot.Vector2i;

   --  Called when the user presses the backspace key. Can be overridden with Backspace.
   procedure Backspace (Self : Godot.TextEdit.TextEdit; Caret_Index : Integer := -1);

   --  Cuts the current selection. Can be overridden with Cut.
   procedure Cut (Self : Godot.TextEdit.TextEdit; Caret_Index : Integer := -1);

   --  Copies the current text selection. Can be overridden with Copy.
   procedure Copy (Self : Godot.TextEdit.TextEdit; Caret_Index : Integer := -1);

   --  Paste at the current location. Can be overridden with Paste.
   procedure Paste (Self : Godot.TextEdit.TextEdit; Caret_Index : Integer := -1);

   --  Pastes the primary clipboard.
   procedure Paste_Primary_Clipboard (Self : Godot.TextEdit.TextEdit; Caret_Index : Integer := -1);

   --  Starts an action, will end the current action if Action is different.
   --  An action will also end after a call to End_Action, after
   --  ProjectSettings.gui/timers/text_edit_idle_detect_sec is triggered or a new undoable step outside the
   --  Start_Action and End_Action calls.
   procedure Start_Action (Self : Godot.TextEdit.TextEdit; Action : Godot.TextEdit.EditAction);

   --  Marks the end of steps in the current action started with Start_Action.
   procedure End_Action (Self : Godot.TextEdit.TextEdit);

   --  Starts a multipart edit. All edits will be treated as one action until End_Complex_Operation is called.
   procedure Begin_Complex_Operation (Self : Godot.TextEdit.TextEdit);

   --  Ends a multipart edit, started with Begin_Complex_Operation. If called outside a complex operation, the
   --  current operation is pushed onto the undo/redo stack.
   procedure End_Complex_Operation (Self : Godot.TextEdit.TextEdit);

   --  Returns true if an "undo" action is available.
   function Has_Undo (Self : Godot.TextEdit.TextEdit) return Boolean;

   --  Returns true if a "redo" action is available.
   function Has_Redo (Self : Godot.TextEdit.TextEdit) return Boolean;

   --  Perform undo operation.
   procedure Undo (Self : Godot.TextEdit.TextEdit);

   --  Perform redo operation.
   procedure Redo (Self : Godot.TextEdit.TextEdit);

   --  Clears the undo history.
   procedure Clear_Undo_History (Self : Godot.TextEdit.TextEdit);

   --  Tag the current version as saved.
   procedure Tag_Saved_Version (Self : Godot.TextEdit.TextEdit);

   --  Returns the current version of the TextEdit. The version is a count of recorded operations by the
   --  undo/redo history.
   function Get_Version (Self : Godot.TextEdit.TextEdit) return Interfaces.Unsigned_32;

   --  Returns the last tagged saved version from Tag_Saved_Version.
   function Get_Saved_Version (Self : Godot.TextEdit.TextEdit) return Interfaces.Unsigned_32;

   --  Sets the search text. See Set_Search_Flags.
   procedure Set_Search_Text (Self : Godot.TextEdit.TextEdit; Search_Text : Godot.GString);

   --  Sets the search Flags. This is used with Set_Search_Text to highlight occurrences of the searched text.
   --  Search flags can be specified from the SearchFlags enum.
   procedure Set_Search_Flags (Self : Godot.TextEdit.TextEdit; Flags : Interfaces.Unsigned_32);

   --  Perform a search inside the text. Search flags can be specified in the SearchFlags enum.
   --  In the returned vector, x is the column, y is the line. If no results are found, both are equal to -1.
   --
   --    var result = search("print", SEARCH_WHOLE_WORDS, 0, 0)
   --    if result.x != -1:
   --        # Result found.
   --        var line_number = result.y
   --        var column_number = result.x
   function Search
     (Self        : Godot.TextEdit.TextEdit;
      Text        : Godot.GString;
      Flags       : Interfaces.Unsigned_32;
      From_Line   : Integer;
      From_Column : Integer) return Godot.Vector2i;

   --  Provide custom tooltip text. The callback method must take the following args: hovered_word: String.
   procedure Set_Tooltip_Request_Func (Self : Godot.TextEdit.TextEdit; Callback : Godot.Callable);

   --  Returns the local mouse position adjusted for the text direction.
   function Get_Local_Mouse_Pos (Self : Godot.TextEdit.TextEdit) return Godot.Vector2;

   --  Returns the word at Position (in pixels).
   function Get_Word_At_Pos (Self : Godot.TextEdit.TextEdit; Position : Godot.Vector2) return Godot.GString;

   --  Returns the line and column at the given position. In the returned vector, x is the column and y is the
   --  line.
   --  If Clamp_Line is false and Position is below the last line, Vector2i(-1, -1) is returned.
   --  If Clamp_Column is false and Position is outside the column range of the line, Vector2i(-1, -1) is
   --  returned.
   function Get_Line_Column_At_Pos
     (Self         : Godot.TextEdit.TextEdit;
      Position     : Godot.Vector2i;
      Clamp_Line   : Boolean := True;
      Clamp_Column : Boolean := True) return Godot.Vector2i;

   --  Returns the local position for the given Line and Column. If x or y of the returned vector equal -1, the
   --  position is outside of the viewable area of the control.
   --  Note: The Y position corresponds to the bottom side of the line. Use Get_Rect_At_Line_Column to get the
   --  top side position.
   function Get_Pos_At_Line_Column
     (Self   : Godot.TextEdit.TextEdit;
      Line   : Integer;
      Column : Integer) return Godot.Vector2i;

   --  Returns the local position and size for the grapheme at the given Line and Column. If x or y position of
   --  the returned rect equal -1, the position is outside of the viewable area of the control.
   --  Note: The Y position of the returned rect corresponds to the top side of the line, unlike
   --  Get_Pos_At_Line_Column which returns the bottom side.
   function Get_Rect_At_Line_Column
     (Self   : Godot.TextEdit.TextEdit;
      Line   : Integer;
      Column : Integer) return Godot.Rect2i;

   --  Returns the equivalent minimap line at Position.
   function Get_Minimap_Line_At_Pos (Self : Godot.TextEdit.TextEdit; Position : Godot.Vector2i) return Integer;

   --  Returns true if the user is dragging their mouse for scrolling, selecting, or text dragging.
   function Is_Dragging_Cursor (Self : Godot.TextEdit.TextEdit) return Boolean;

   --  Returns true if the mouse is over a selection. If Edges is true, the edges are considered part of the
   --  selection.
   function Is_Mouse_Over_Selection
     (Self        : Godot.TextEdit.TextEdit;
      Edges       : Boolean;
      Caret_Index : Integer := -1) return Boolean;

   --  Set the type of caret to draw.
   procedure Set_Caret_Type (Self : Godot.TextEdit.TextEdit; Type_Value : Godot.TextEdit.CaretType);

   --  Set the type of caret to draw.
   function Get_Caret_Type (Self : Godot.TextEdit.TextEdit) return Godot.TextEdit.CaretType;

   --  If true, makes the caret blink.
   procedure Set_Caret_Blink_Enabled (Self : Godot.TextEdit.TextEdit; Enable : Boolean);

   --  If true, makes the caret blink.
   function Is_Caret_Blink_Enabled (Self : Godot.TextEdit.TextEdit) return Boolean;

   --  The interval at which the caret blinks (in seconds).
   procedure Set_Caret_Blink_Interval (Self : Godot.TextEdit.TextEdit; Interval : Float);

   --  The interval at which the caret blinks (in seconds).
   function Get_Caret_Blink_Interval (Self : Godot.TextEdit.TextEdit) return Float;

   --  If true, caret will be visible when editable is disabled.
   procedure Set_Draw_Caret_When_Editable_Disabled (Self : Godot.TextEdit.TextEdit; Enable : Boolean);

   --  If true, caret will be visible when editable is disabled.
   function Is_Drawing_Caret_When_Editable_Disabled (Self : Godot.TextEdit.TextEdit) return Boolean;

   --  If true, a right-click moves the caret at the mouse position before displaying the context menu.
   --  If false, the context menu ignores mouse location.
   procedure Set_Move_Caret_On_Right_Click_Enabled (Self : Godot.TextEdit.TextEdit; Enable : Boolean);

   --  If true, a right-click moves the caret at the mouse position before displaying the context menu.
   --  If false, the context menu ignores mouse location.
   function Is_Move_Caret_On_Right_Click_Enabled (Self : Godot.TextEdit.TextEdit) return Boolean;

   --  Allow moving caret, selecting and removing the individual composite character components.
   --  Note: Backspace is always removing individual composite character components.
   procedure Set_Caret_Mid_Grapheme_Enabled (Self : Godot.TextEdit.TextEdit; Enabled : Boolean);

   --  Allow moving caret, selecting and removing the individual composite character components.
   --  Note: Backspace is always removing individual composite character components.
   function Is_Caret_Mid_Grapheme_Enabled (Self : Godot.TextEdit.TextEdit) return Boolean;

   --  If true, multiple carets are allowed. Left-clicking with Alt adds a new caret. See Add_Caret and
   --  Get_Caret_Count.
   procedure Set_Multiple_Carets_Enabled (Self : Godot.TextEdit.TextEdit; Enabled : Boolean);

   --  If true, multiple carets are allowed. Left-clicking with Alt adds a new caret. See Add_Caret and
   --  Get_Caret_Count.
   function Is_Multiple_Carets_Enabled (Self : Godot.TextEdit.TextEdit) return Boolean;

   --  Adds a new caret at the given location. Returns the index of the new caret, or -1 if the location is
   --  invalid.
   function Add_Caret
     (Self   : Godot.TextEdit.TextEdit;
      Line   : Integer;
      Column : Integer) return Integer;

   --  Removes the given caret index.
   --  Note: This can result in adjustment of all other caret indices.
   procedure Remove_Caret (Self : Godot.TextEdit.TextEdit; Caret : Integer);

   --  Removes all additional carets.
   procedure Remove_Secondary_Carets (Self : Godot.TextEdit.TextEdit);

   --  Returns the number of carets in this TextEdit.
   function Get_Caret_Count (Self : Godot.TextEdit.TextEdit) return Integer;

   --  Adds an additional caret above or below every caret. If Below is true the new caret will be added below
   --  and above otherwise.
   procedure Add_Caret_At_Carets (Self : Godot.TextEdit.TextEdit; Below : Boolean);

   --  Returns the carets sorted by selection beginning from lowest line and column to highest (from top to
   --  bottom of text).
   --  If Include_Ignored_Carets is false, carets from Multicaret_Edit_Ignore_Caret will be ignored.
   function Get_Sorted_Carets
     (Self                   : Godot.TextEdit.TextEdit;
      Include_Ignored_Carets : Boolean := False) return Godot.PackedInt32Array;

   --  Collapse all carets in the given range to the From_Line and From_Column position.
   --  Inclusive applies to both ends.
   --  If Is_In_Mulitcaret_Edit is true, carets that are collapsed will be true for Multicaret_Edit_Ignore_Caret.
   --  Merge_Overlapping_Carets will be called if any carets were collapsed.
   procedure Collapse_Carets
     (Self        : Godot.TextEdit.TextEdit;
      From_Line   : Integer;
      From_Column : Integer;
      To_Line     : Integer;
      To_Column   : Integer;
      Inclusive   : Boolean := False);

   --  Merges any overlapping carets. Will favor the newest caret, or the caret with a selection.
   --  If Is_In_Mulitcaret_Edit is true, the merge will be queued to happen at the end of the multicaret edit.
   --  See Begin_Multicaret_Edit and End_Multicaret_Edit.
   --  Note: This is not called when a caret changes position but after certain actions, so it is possible to get
   --  into a state where carets overlap.
   procedure Merge_Overlapping_Carets (Self : Godot.TextEdit.TextEdit);

   --  Starts an edit for multiple carets. The edit must be ended with End_Multicaret_Edit. Multicaret edits can
   --  be used to edit text at multiple carets and delay merging the carets until the end, so the caret indexes
   --  aren't affected immediately. Begin_Multicaret_Edit and End_Multicaret_Edit can be nested, and the merge
   --  will happen at the last End_Multicaret_Edit.
   --
   --    begin_complex_operation()
   --    begin_multicaret_edit()
   --    for i in range(get_caret_count()):
   --        if multicaret_edit_ignore_caret(i):
   --            continue
   --        # Logic here.
   --    end_multicaret_edit()
   --    end_complex_operation()
   procedure Begin_Multicaret_Edit (Self : Godot.TextEdit.TextEdit);

   --  Ends an edit for multiple carets, that was started with Begin_Multicaret_Edit. If this was the last
   --  End_Multicaret_Edit and Merge_Overlapping_Carets was called, carets will be merged.
   procedure End_Multicaret_Edit (Self : Godot.TextEdit.TextEdit);

   --  Returns true if a Begin_Multicaret_Edit has been called and End_Multicaret_Edit has not yet been called.
   function Is_In_Mulitcaret_Edit (Self : Godot.TextEdit.TextEdit) return Boolean;

   --  Returns true if the given Caret_Index should be ignored as part of a multicaret edit. See
   --  Begin_Multicaret_Edit and End_Multicaret_Edit. Carets that should be ignored are ones that were part of
   --  removed text and will likely be merged at the end of the edit, or carets that were added during the edit.
   --  It is recommended to continue within a loop iterating on multiple carets if a caret should be ignored.
   function Multicaret_Edit_Ignore_Caret (Self : Godot.TextEdit.TextEdit; Caret_Index : Integer) return Boolean;

   --  Returns true if the caret is visible, false otherwise. A caret will be considered hidden if it is outside
   --  the scrollable area when scrolling is enabled.
   --  Note: Is_Caret_Visible does not account for a caret being off-screen if it is still within the scrollable
   --  area. It will return true even if the caret is off-screen as long as it meets TextEdit's own conditions
   --  for being visible. This includes uses of scroll_fit_content_width and scroll_fit_content_height that cause
   --  the TextEdit to expand beyond the viewport's bounds.
   --  Note: This method does not guarantee an accurate visibility check immediately after setting the caret
   --  position. The correct value may only be available in the next frame after the TextEdit has finished
   --  drawing. This also applies to any operation that causes the TextEdit to change in size.
   function Is_Caret_Visible (Self : Godot.TextEdit.TextEdit; Caret_Index : Integer := 0) return Boolean;

   --  Returns the caret pixel draw position.
   function Get_Caret_Draw_Pos (Self : Godot.TextEdit.TextEdit; Caret_Index : Integer := 0) return Godot.Vector2;

   --  Moves the caret to the specified Line index. The caret column will be moved to the same visual position it
   --  was at the last time Set_Caret_Column was called, or clamped to the end of the line.
   --  If Adjust_Viewport is true, the viewport will center at the caret position after the move occurs.
   --  If Can_Be_Hidden is true, the specified Line can be hidden.
   --  If Wrap_Index is -1, the caret column will be clamped to the Line's length. If Wrap_Index is greater than
   --  -1, the column will be moved to attempt to match the visual x position on the line's Wrap_Index to the
   --  position from the last time Set_Caret_Column was called.
   --  Note: If supporting multiple carets this will not check for any overlap. See Merge_Overlapping_Carets.
   procedure Set_Caret_Line
     (Self            : Godot.TextEdit.TextEdit;
      Line            : Integer;
      Adjust_Viewport : Boolean := True;
      Can_Be_Hidden   : Boolean := True;
      Wrap_Index      : Integer := 0;
      Caret_Index     : Integer := 0);

   --  Returns the line the editing caret is on.
   function Get_Caret_Line (Self : Godot.TextEdit.TextEdit; Caret_Index : Integer := 0) return Integer;

   --  Moves the caret to the specified Column index.
   --  If Adjust_Viewport is true, the viewport will center at the caret position after the move occurs.
   --  Note: If supporting multiple carets this will not check for any overlap. See Merge_Overlapping_Carets.
   procedure Set_Caret_Column
     (Self            : Godot.TextEdit.TextEdit;
      Column          : Integer;
      Adjust_Viewport : Boolean := True;
      Caret_Index     : Integer := 0);

   --  Returns the column the editing caret is at.
   function Get_Caret_Column (Self : Godot.TextEdit.TextEdit; Caret_Index : Integer := 0) return Integer;

   --  Returns the correct column at the end of a composite character like ???? (mending heart; Unicode: U+2764
   --  U+FE0F U+200D U+1FA79) which is comprised of more than one Unicode code point, if the caret is at the
   --  start of the composite character. Also returns the correct column with the caret at mid grapheme and for
   --  non-composite characters.
   --  Note: To check at caret location use get_next_composite_character_column(get_caret_line(),
   --  get_caret_column())
   function Get_Next_Composite_Character_Column
     (Self   : Godot.TextEdit.TextEdit;
      Line   : Integer;
      Column : Integer) return Integer;

   --  Returns the correct column at the start of a composite character like ???? (mending heart; Unicode: U+2764
   --  U+FE0F U+200D U+1FA79) which is comprised of more than one Unicode code point, if the caret is at the end
   --  of the composite character. Also returns the correct column with the caret at mid grapheme and for
   --  non-composite characters.
   --  Note: To check at caret location use get_previous_composite_character_column(get_caret_line(),
   --  get_caret_column())
   function Get_Previous_Composite_Character_Column
     (Self   : Godot.TextEdit.TextEdit;
      Line   : Integer;
      Column : Integer) return Integer;

   --  Returns the wrap index the editing caret is on.
   function Get_Caret_Wrap_Index (Self : Godot.TextEdit.TextEdit; Caret_Index : Integer := 0) return Integer;

   --  Returns a String text with the word under the caret's location.
   function Get_Word_Under_Caret (Self : Godot.TextEdit.TextEdit; Caret_Index : Integer := -1) return Godot.GString;

   --  If false, using Ctrl + Left or Ctrl + Right (Cmd + Left or Cmd + Right on macOS) bindings will stop moving
   --  caret only if a space or punctuation is detected. If true, it will also stop the caret if a character is
   --  part of !"#$%&'()*+,-./:;<=>?@[\]^`{|}~, the Unicode General Punctuation table, or the Unicode CJK
   --  Punctuation table. Useful for subword moving. This behavior also will be applied to the behavior of text
   --  selection.
   procedure Set_Use_Default_Word_Separators (Self : Godot.TextEdit.TextEdit; Enabled : Boolean);

   --  If false, using Ctrl + Left or Ctrl + Right (Cmd + Left or Cmd + Right on macOS) bindings will stop moving
   --  caret only if a space or punctuation is detected. If true, it will also stop the caret if a character is
   --  part of !"#$%&'()*+,-./:;<=>?@[\]^`{|}~, the Unicode General Punctuation table, or the Unicode CJK
   --  Punctuation table. Useful for subword moving. This behavior also will be applied to the behavior of text
   --  selection.
   function Is_Default_Word_Separators_Enabled (Self : Godot.TextEdit.TextEdit) return Boolean;

   --  If false, using Ctrl + Left or Ctrl + Right (Cmd + Left or Cmd + Right on macOS) bindings will use the
   --  behavior of use_default_word_separators. If true, it will also stop the caret if a character within
   --  custom_word_separators is detected. Useful for subword moving. This behavior also will be applied to the
   --  behavior of text selection.
   procedure Set_Use_Custom_Word_Separators (Self : Godot.TextEdit.TextEdit; Enabled : Boolean);

   --  If false, using Ctrl + Left or Ctrl + Right (Cmd + Left or Cmd + Right on macOS) bindings will use the
   --  behavior of use_default_word_separators. If true, it will also stop the caret if a character within
   --  custom_word_separators is detected. Useful for subword moving. This behavior also will be applied to the
   --  behavior of text selection.
   function Is_Custom_Word_Separators_Enabled (Self : Godot.TextEdit.TextEdit) return Boolean;

   --  The characters to consider as word delimiters if use_custom_word_separators is true. The characters should
   --  be defined without separation, for example #_!.
   procedure Set_Custom_Word_Separators (Self : Godot.TextEdit.TextEdit; Custom_Word_Separators : Godot.GString);

   --  The characters to consider as word delimiters if use_custom_word_separators is true. The characters should
   --  be defined without separation, for example #_!.
   function Get_Custom_Word_Separators (Self : Godot.TextEdit.TextEdit) return Godot.GString;

   --  If true, text can be selected.
   --  If false, text can not be selected by the user or by the Select_Value or Select_All methods.
   procedure Set_Selecting_Enabled (Self : Godot.TextEdit.TextEdit; Enable : Boolean);

   --  If true, text can be selected.
   --  If false, text can not be selected by the user or by the Select_Value or Select_All methods.
   function Is_Selecting_Enabled (Self : Godot.TextEdit.TextEdit) return Boolean;

   --  If true, the selected text will be deselected when focus is lost.
   procedure Set_Deselect_On_Focus_Loss_Enabled (Self : Godot.TextEdit.TextEdit; Enable : Boolean);

   --  If true, the selected text will be deselected when focus is lost.
   function Is_Deselect_On_Focus_Loss_Enabled (Self : Godot.TextEdit.TextEdit) return Boolean;

   --  If true, allow drag and drop of selected text. Text can still be dropped from other sources.
   procedure Set_Drag_And_Drop_Selection_Enabled (Self : Godot.TextEdit.TextEdit; Enable : Boolean);

   --  If true, allow drag and drop of selected text. Text can still be dropped from other sources.
   function Is_Drag_And_Drop_Selection_Enabled (Self : Godot.TextEdit.TextEdit) return Boolean;

   --  Sets the current selection mode.
   procedure Set_Selection_Mode (Self : Godot.TextEdit.TextEdit; Mode : Godot.TextEdit.SelectionMode);

   --  Returns the current selection mode.
   function Get_Selection_Mode (Self : Godot.TextEdit.TextEdit) return Godot.TextEdit.SelectionMode;

   --  Select all the text.
   --  If selecting_enabled is false, no selection will occur.
   procedure Select_All (Self : Godot.TextEdit.TextEdit);

   --  Selects the word under the caret.
   procedure Select_Word_Under_Caret (Self : Godot.TextEdit.TextEdit; Caret_Index : Integer := -1);

   --  Adds a selection and a caret for the next occurrence of the current selection. If there is no active
   --  selection, selects word under caret.
   procedure Add_Selection_For_Next_Occurrence (Self : Godot.TextEdit.TextEdit);

   --  Moves a selection and a caret for the next occurrence of the current selection. If there is no active
   --  selection, moves to the next occurrence of the word under caret.
   procedure Skip_Selection_For_Next_Occurrence (Self : Godot.TextEdit.TextEdit);

   --  Selects text from Origin_Line and Origin_Column to Caret_Line and Caret_Column for the given Caret_Index.
   --  This moves the selection origin and the caret. If the positions are the same, the selection will be
   --  deselected.
   --  If selecting_enabled is false, no selection will occur.
   --  Note: If supporting multiple carets this will not check for any overlap. See Merge_Overlapping_Carets.
   procedure Select_Value
     (Self          : Godot.TextEdit.TextEdit;
      Origin_Line   : Integer;
      Origin_Column : Integer;
      Caret_Line    : Integer;
      Caret_Column  : Integer;
      Caret_Index   : Integer := 0);

   --  Returns true if the user has selected text.
   function Has_Selection (Self : Godot.TextEdit.TextEdit; Caret_Index : Integer := -1) return Boolean;

   --  Returns the text inside the selection of a caret, or all the carets if Caret_Index is its default value
   --  -1.
   function Get_Selected_Text (Self : Godot.TextEdit.TextEdit; Caret_Index : Integer := -1) return Godot.GString;

   --  Returns the caret index of the selection at the given Line and Column, or -1 if there is none.
   --  If Include_Edges is false, the position must be inside the selection and not at either end. If
   --  Only_Selections is false, carets without a selection will also be considered.
   function Get_Selection_At_Line_Column
     (Self            : Godot.TextEdit.TextEdit;
      Line            : Integer;
      Column          : Integer;
      Include_Edges   : Boolean := True;
      Only_Selections : Boolean := True) return Integer;

   --  Returns an Array of line ranges where x is the first line and y is the last line. All lines within these
   --  ranges will have a caret on them or be part of a selection. Each line will only be part of one line range,
   --  even if it has multiple carets on it.
   --  If a selection's end column (Get_Selection_To_Column) is at column 0, that line will not be included. If a
   --  selection begins on the line after another selection ends and Merge_Adjacent is true, or they begin and
   --  end on the same line, one line range will include both selections.
   --  Godot types: the result is Array[Vector2i].
   function Get_Line_Ranges_From_Carets
     (Self            : Godot.TextEdit.TextEdit;
      Only_Selections : Boolean := False;
      Merge_Adjacent  : Boolean := True) return Godot.GArray;

   --  Returns the origin line of the selection. This is the opposite end from the caret.
   function Get_Selection_Origin_Line (Self : Godot.TextEdit.TextEdit; Caret_Index : Integer := 0) return Integer;

   --  Returns the origin column of the selection. This is the opposite end from the caret.
   function Get_Selection_Origin_Column (Self : Godot.TextEdit.TextEdit; Caret_Index : Integer := 0) return Integer;

   --  Sets the selection origin line to the Line for the given Caret_Index. If the selection origin is moved to
   --  the caret position, the selection will deselect.
   --  If Can_Be_Hidden is false, The line will be set to the nearest unhidden line below or above.
   --  If Wrap_Index is -1, the selection origin column will be clamped to the Line's length. If Wrap_Index is
   --  greater than -1, the column will be moved to attempt to match the visual x position on the line's
   --  Wrap_Index to the position from the last time Set_Selection_Origin_Column or Select_Value was called.
   procedure Set_Selection_Origin_Line
     (Self          : Godot.TextEdit.TextEdit;
      Line          : Integer;
      Can_Be_Hidden : Boolean := True;
      Wrap_Index    : Integer := -1;
      Caret_Index   : Integer := 0);

   --  Sets the selection origin column to the Column for the given Caret_Index. If the selection origin is moved
   --  to the caret position, the selection will deselect.
   procedure Set_Selection_Origin_Column
     (Self        : Godot.TextEdit.TextEdit;
      Column      : Integer;
      Caret_Index : Integer := 0);

   --  Returns the selection begin line. Returns the caret line if there is no selection.
   function Get_Selection_From_Line (Self : Godot.TextEdit.TextEdit; Caret_Index : Integer := 0) return Integer;

   --  Returns the selection begin column. Returns the caret column if there is no selection.
   function Get_Selection_From_Column (Self : Godot.TextEdit.TextEdit; Caret_Index : Integer := 0) return Integer;

   --  Returns the selection end line. Returns the caret line if there is no selection.
   function Get_Selection_To_Line (Self : Godot.TextEdit.TextEdit; Caret_Index : Integer := 0) return Integer;

   --  Returns the selection end column. Returns the caret column if there is no selection.
   function Get_Selection_To_Column (Self : Godot.TextEdit.TextEdit; Caret_Index : Integer := 0) return Integer;

   --  Returns true if the caret of the selection is after the selection origin. This can be used to determine
   --  the direction of the selection.
   function Is_Caret_After_Selection_Origin
     (Self        : Godot.TextEdit.TextEdit;
      Caret_Index : Integer := 0) return Boolean;

   --  Deselects the current selection.
   procedure Deselect (Self : Godot.TextEdit.TextEdit; Caret_Index : Integer := -1);

   --  Deletes the selected text.
   procedure Delete_Selection (Self : Godot.TextEdit.TextEdit; Caret_Index : Integer := -1);

   --  If true, enables the handles used for text selection. These handles are only visible on touchscreen and
   --  can be dragged to adjust the selected text range.
   procedure Set_Selection_Handle_Enabled (Self : Godot.TextEdit.TextEdit; Enable : Boolean);

   --  If true, enables the handles used for text selection. These handles are only visible on touchscreen and
   --  can be dragged to adjust the selected text range.
   function Is_Selection_Handle_Enabled (Self : Godot.TextEdit.TextEdit) return Boolean;

   --  Sets the line wrapping mode to use.
   procedure Set_Line_Wrapping_Mode (Self : Godot.TextEdit.TextEdit; Mode : Godot.TextEdit.LineWrappingMode);

   --  Sets the line wrapping mode to use.
   function Get_Line_Wrapping_Mode (Self : Godot.TextEdit.TextEdit) return Godot.TextEdit.LineWrappingMode;

   --  If wrap_mode is set to LINE_WRAPPING_BOUNDARY, sets text wrapping mode.
   procedure Set_Autowrap_Mode (Self : Godot.TextEdit.TextEdit; Autowrap_Mode : Godot.TextServer.AutowrapMode);

   --  If wrap_mode is set to LINE_WRAPPING_BOUNDARY, sets text wrapping mode.
   function Get_Autowrap_Mode (Self : Godot.TextEdit.TextEdit) return Godot.TextServer.AutowrapMode;

   --  Returns if the given line is wrapped.
   function Is_Line_Wrapped (Self : Godot.TextEdit.TextEdit; Line : Integer) return Boolean;

   --  Returns the number of times the given line is wrapped.
   function Get_Line_Wrap_Count (Self : Godot.TextEdit.TextEdit; Line : Integer) return Integer;

   --  Returns the wrap index of the given column on the given line. This ranges from 0 to Get_Line_Wrap_Count.
   function Get_Line_Wrap_Index_At_Column
     (Self   : Godot.TextEdit.TextEdit;
      Line   : Integer;
      Column : Integer) return Integer;

   --  Returns an array of Strings representing each wrapped index.
   function Get_Line_Wrapped_Text (Self : Godot.TextEdit.TextEdit; Line : Integer) return Godot.PackedStringArray;

   --  Scroll smoothly over the text rather than jumping to the next location.
   procedure Set_Smooth_Scroll_Enabled (Self : Godot.TextEdit.TextEdit; Enable : Boolean);

   --  Scroll smoothly over the text rather than jumping to the next location.
   function Is_Smooth_Scroll_Enabled (Self : Godot.TextEdit.TextEdit) return Boolean;

   --  Returns the VScrollBar of the TextEdit.
   function Get_V_Scroll_Bar (Self : Godot.TextEdit.TextEdit) return Godot.VScrollBar.VScrollBar'Class;

   --  Returns the HScrollBar used by TextEdit.
   function Get_H_Scroll_Bar (Self : Godot.TextEdit.TextEdit) return Godot.HScrollBar.HScrollBar'Class;

   --  If there is a vertical scrollbar, this determines the current vertical scroll value in line numbers,
   --  starting at 0 for the top line.
   procedure Set_V_Scroll (Self : Godot.TextEdit.TextEdit; Value : Long_Float);

   --  If there is a vertical scrollbar, this determines the current vertical scroll value in line numbers,
   --  starting at 0 for the top line.
   function Get_V_Scroll (Self : Godot.TextEdit.TextEdit) return Long_Float;

   --  If there is a horizontal scrollbar, this determines the current horizontal scroll value in pixels.
   procedure Set_H_Scroll (Self : Godot.TextEdit.TextEdit; Value : Integer);

   --  If there is a horizontal scrollbar, this determines the current horizontal scroll value in pixels.
   function Get_H_Scroll (Self : Godot.TextEdit.TextEdit) return Integer;

   --  Allow scrolling past the last line into "virtual" space.
   procedure Set_Scroll_Past_End_Of_File_Enabled (Self : Godot.TextEdit.TextEdit; Enable : Boolean);

   --  Allow scrolling past the last line into "virtual" space.
   function Is_Scroll_Past_End_Of_File_Enabled (Self : Godot.TextEdit.TextEdit) return Boolean;

   --  Sets the scroll speed with the minimap or when scroll_smooth is enabled.
   procedure Set_V_Scroll_Speed (Self : Godot.TextEdit.TextEdit; Speed : Float);

   --  Sets the scroll speed with the minimap or when scroll_smooth is enabled.
   function Get_V_Scroll_Speed (Self : Godot.TextEdit.TextEdit) return Float;

   --  If true, TextEdit fits its minimum height to the number of visible lines instead of scrolling vertically.
   --  If a maximum height is set (for example via Control.custom_maximum_size) and content exceeds it, a
   --  vertical scrollbar is shown.
   procedure Set_Fit_Content_Height_Enabled (Self : Godot.TextEdit.TextEdit; Enabled : Boolean);

   --  If true, TextEdit fits its minimum height to the number of visible lines instead of scrolling vertically.
   --  If a maximum height is set (for example via Control.custom_maximum_size) and content exceeds it, a
   --  vertical scrollbar is shown.
   function Is_Fit_Content_Height_Enabled (Self : Godot.TextEdit.TextEdit) return Boolean;

   --  If true, TextEdit fits its minimum width to the widest line instead of scrolling horizontally. If a
   --  maximum width is set (for example via Control.custom_maximum_size) and content exceeds it, a horizontal
   --  scrollbar is shown.
   procedure Set_Fit_Content_Width_Enabled (Self : Godot.TextEdit.TextEdit; Enabled : Boolean);

   --  If true, TextEdit fits its minimum width to the widest line instead of scrolling horizontally. If a
   --  maximum width is set (for example via Control.custom_maximum_size) and content exceeds it, a horizontal
   --  scrollbar is shown.
   function Is_Fit_Content_Width_Enabled (Self : Godot.TextEdit.TextEdit) return Boolean;

   --  Returns the scroll position for Wrap_Index of Line.
   function Get_Scroll_Pos_For_Line
     (Self       : Godot.TextEdit.TextEdit;
      Line       : Integer;
      Wrap_Index : Integer := 0) return Long_Float;

   --  Positions the Wrap_Index of Line at the top of the viewport.
   procedure Set_Line_As_First_Visible
     (Self       : Godot.TextEdit.TextEdit;
      Line       : Integer;
      Wrap_Index : Integer := 0);

   --  Returns the first visible line.
   function Get_First_Visible_Line (Self : Godot.TextEdit.TextEdit) return Integer;

   --  Returns true if the given line is within the scope of the scrollable area of the viewport.
   function Is_Line_In_Viewport (Self : Godot.TextEdit.TextEdit; Line : Integer) return Boolean;

   --  Positions the Wrap_Index of Line at the center of the viewport.
   procedure Set_Line_As_Center_Visible
     (Self       : Godot.TextEdit.TextEdit;
      Line       : Integer;
      Wrap_Index : Integer := 0);

   --  Positions the Wrap_Index of Line at the bottom of the viewport.
   procedure Set_Line_As_Last_Visible
     (Self       : Godot.TextEdit.TextEdit;
      Line       : Integer;
      Wrap_Index : Integer := 0);

   --  Returns the last visible line. Use Get_Last_Full_Visible_Line_Wrap_Index for the wrap index.
   function Get_Last_Full_Visible_Line (Self : Godot.TextEdit.TextEdit) return Integer;

   --  Returns the last visible wrap index of the last visible line.
   function Get_Last_Full_Visible_Line_Wrap_Index (Self : Godot.TextEdit.TextEdit) return Integer;

   --  Returns the number of lines that can visually fit, rounded down, based on this control's height.
   function Get_Visible_Line_Count (Self : Godot.TextEdit.TextEdit) return Integer;

   --  Returns the total number of lines between From_Line and To_Line (inclusive) in the text. This includes
   --  wrapped lines and excludes folded lines. If the range covers all lines it is equivalent to
   --  Get_Total_Visible_Line_Count.
   function Get_Visible_Line_Count_In_Range
     (Self      : Godot.TextEdit.TextEdit;
      From_Line : Integer;
      To_Line   : Integer) return Integer;

   --  Returns the total number of lines in the text. This includes wrapped lines and excludes folded lines. If
   --  wrap_mode is set to LINE_WRAPPING_NONE and no lines are folded (see CodeEdit.Is_Line_Folded) then this is
   --  equivalent to Get_Line_Count. See Get_Visible_Line_Count_In_Range for a limited range of lines.
   function Get_Total_Visible_Line_Count (Self : Godot.TextEdit.TextEdit) return Integer;

   --  Adjust the viewport so the caret is visible.
   procedure Adjust_Viewport_To_Caret (Self : Godot.TextEdit.TextEdit; Caret_Index : Integer := 0);

   --  Centers the viewport on the line the editing caret is at. This also resets the scroll_horizontal value to
   --  0.
   procedure Center_Viewport_To_Caret (Self : Godot.TextEdit.TextEdit; Caret_Index : Integer := 0);

   --  If true, a minimap is shown, providing an outline of your source code. The minimap uses a fixed-width text
   --  size.
   procedure Set_Draw_Minimap (Self : Godot.TextEdit.TextEdit; Enabled : Boolean);

   --  If true, a minimap is shown, providing an outline of your source code. The minimap uses a fixed-width text
   --  size.
   function Is_Drawing_Minimap (Self : Godot.TextEdit.TextEdit) return Boolean;

   --  The width, in pixels, of the minimap.
   procedure Set_Minimap_Width (Self : Godot.TextEdit.TextEdit; Width : Integer);

   --  The width, in pixels, of the minimap.
   function Get_Minimap_Width (Self : Godot.TextEdit.TextEdit) return Integer;

   --  Returns the number of lines that may be drawn on the minimap.
   function Get_Minimap_Visible_Lines (Self : Godot.TextEdit.TextEdit) return Integer;

   --  Register a new gutter to this TextEdit. Use At_Value to have a specific gutter order. A value of -1
   --  appends the gutter to the right.
   procedure Add_Gutter (Self : Godot.TextEdit.TextEdit; At_Value : Integer := -1);

   --  Removes the gutter at the given index.
   procedure Remove_Gutter (Self : Godot.TextEdit.TextEdit; Gutter : Integer);

   --  Returns the number of gutters registered.
   function Get_Gutter_Count (Self : Godot.TextEdit.TextEdit) return Integer;

   --  Sets the name of the gutter at the given index.
   procedure Set_Gutter_Name
     (Self   : Godot.TextEdit.TextEdit;
      Gutter : Integer;
      Name   : Godot.GString);

   --  Returns the name of the gutter at the given index.
   function Get_Gutter_Name (Self : Godot.TextEdit.TextEdit; Gutter : Integer) return Godot.GString;

   --  Sets the type of gutter at the given index. Gutters can contain icons, text, or custom visuals.
   procedure Set_Gutter_Type
     (Self       : Godot.TextEdit.TextEdit;
      Gutter     : Integer;
      Type_Value : Godot.TextEdit.GutterType);

   --  Returns the type of the gutter at the given index. Gutters can contain icons, text, or custom visuals.
   function Get_Gutter_Type (Self : Godot.TextEdit.TextEdit; Gutter : Integer) return Godot.TextEdit.GutterType;

   --  Set the width of the gutter at the given index.
   procedure Set_Gutter_Width
     (Self   : Godot.TextEdit.TextEdit;
      Gutter : Integer;
      Width  : Integer);

   --  Returns the width of the gutter at the given index.
   function Get_Gutter_Width (Self : Godot.TextEdit.TextEdit; Gutter : Integer) return Integer;

   --  If true, the gutter at the given index is drawn. The gutter type (Set_Gutter_Type) determines how it is
   --  drawn. See Is_Gutter_Drawn.
   procedure Set_Gutter_Draw
     (Self   : Godot.TextEdit.TextEdit;
      Gutter : Integer;
      Draw   : Boolean);

   --  Returns true if the gutter at the given index is currently drawn. See Set_Gutter_Draw.
   function Is_Gutter_Drawn (Self : Godot.TextEdit.TextEdit; Gutter : Integer) return Boolean;

   --  If true, the mouse cursor will change to a pointing hand (Control.CURSOR_POINTING_HAND) when hovering over
   --  the gutter at the given index. See Is_Gutter_Clickable and Set_Line_Gutter_Clickable.
   procedure Set_Gutter_Clickable
     (Self      : Godot.TextEdit.TextEdit;
      Gutter    : Integer;
      Clickable : Boolean);

   --  Returns true if the gutter at the given index is clickable. See Set_Gutter_Clickable.
   function Is_Gutter_Clickable (Self : Godot.TextEdit.TextEdit; Gutter : Integer) return Boolean;

   --  If true, the line data of the gutter at the given index can be overridden when using Merge_Gutters. See
   --  Is_Gutter_Overwritable.
   procedure Set_Gutter_Overwritable
     (Self         : Godot.TextEdit.TextEdit;
      Gutter       : Integer;
      Overwritable : Boolean);

   --  Returns true if the gutter at the given index is overwritable. See Set_Gutter_Overwritable.
   function Is_Gutter_Overwritable (Self : Godot.TextEdit.TextEdit; Gutter : Integer) return Boolean;

   --  Merge the gutters from From_Line into To_Line. Only overwritable gutters will be copied. See
   --  Set_Gutter_Overwritable.
   procedure Merge_Gutters
     (Self      : Godot.TextEdit.TextEdit;
      From_Line : Integer;
      To_Line   : Integer);

   --  Set a custom draw callback for the gutter at the given index. Draw_Callback must take the following
   --  arguments: A line index int, a gutter index int, and an area Rect2. This callback only works when the
   --  gutter type is GUTTER_TYPE_CUSTOM (see Set_Gutter_Type).
   procedure Set_Gutter_Custom_Draw
     (Self          : Godot.TextEdit.TextEdit;
      Column        : Integer;
      Draw_Callback : Godot.Callable);

   --  Returns the total width of all gutters and internal padding.
   function Get_Total_Gutter_Width (Self : Godot.TextEdit.TextEdit) return Integer;

   --  Sets the metadata for Gutter on Line to Metadata.
   procedure Set_Line_Gutter_Metadata
     (Self     : Godot.TextEdit.TextEdit;
      Line     : Integer;
      Gutter   : Integer;
      Metadata : Godot.Variant);

   --  Returns the metadata currently in Gutter at Line.
   function Get_Line_Gutter_Metadata
     (Self   : Godot.TextEdit.TextEdit;
      Line   : Integer;
      Gutter : Integer) return Godot.Variant;

   --  Sets the text for Gutter on Line to Text. This only works when the gutter type is GUTTER_TYPE_STRING (see
   --  Set_Gutter_Type).
   procedure Set_Line_Gutter_Text
     (Self   : Godot.TextEdit.TextEdit;
      Line   : Integer;
      Gutter : Integer;
      Text   : Godot.GString);

   --  Returns the text currently in Gutter at Line. This only works when the gutter type is GUTTER_TYPE_STRING
   --  (see Set_Gutter_Type).
   function Get_Line_Gutter_Text
     (Self   : Godot.TextEdit.TextEdit;
      Line   : Integer;
      Gutter : Integer) return Godot.GString;

   --  Sets the icon for Gutter on Line to Icon. This only works when the gutter type is GUTTER_TYPE_ICON (see
   --  Set_Gutter_Type).
   procedure Set_Line_Gutter_Icon
     (Self   : Godot.TextEdit.TextEdit;
      Line   : Integer;
      Gutter : Integer;
      Icon   : Godot.Texture2D.Texture2D'Class);

   --  Returns the icon currently in Gutter at Line. This only works when the gutter type is GUTTER_TYPE_ICON
   --  (see Set_Gutter_Type).
   function Get_Line_Gutter_Icon
     (Self   : Godot.TextEdit.TextEdit;
      Line   : Integer;
      Gutter : Integer) return Godot.Texture2D.Texture2D'Class;

   --  Sets the color for Gutter on Line to Color.
   procedure Set_Line_Gutter_Item_Color
     (Self        : Godot.TextEdit.TextEdit;
      Line        : Integer;
      Gutter      : Integer;
      Color_Value : Godot.Color);

   --  Returns the color currently in Gutter at Line.
   function Get_Line_Gutter_Item_Color
     (Self   : Godot.TextEdit.TextEdit;
      Line   : Integer;
      Gutter : Integer) return Godot.Color;

   --  If Clickable is true, makes the Gutter on the given Line clickable. This is like Set_Gutter_Clickable, but
   --  for a single line. If Is_Gutter_Clickable is true, this will not have any effect. See
   --  Is_Line_Gutter_Clickable and gutter_clicked.
   procedure Set_Line_Gutter_Clickable
     (Self      : Godot.TextEdit.TextEdit;
      Line      : Integer;
      Gutter    : Integer;
      Clickable : Boolean);

   --  Returns true if the gutter at the given index on the given line is clickable. See
   --  Set_Line_Gutter_Clickable.
   function Is_Line_Gutter_Clickable
     (Self   : Godot.TextEdit.TextEdit;
      Line   : Integer;
      Gutter : Integer) return Boolean;

   --  Sets the custom background color of the given line. If transparent, this color is applied on top of the
   --  default background color (See background_color). If set to Color(0, 0, 0, 0), no additional color is
   --  applied.
   procedure Set_Line_Background_Color
     (Self        : Godot.TextEdit.TextEdit;
      Line        : Integer;
      Color_Value : Godot.Color);

   --  Returns the custom background color of the given line. If no color is set, returns Color(0, 0, 0, 0).
   function Get_Line_Background_Color (Self : Godot.TextEdit.TextEdit; Line : Integer) return Godot.Color;

   --  The syntax highlighter to use.
   --  Note: A SyntaxHighlighter instance should not be used across multiple TextEdit nodes.
   procedure Set_Syntax_Highlighter
     (Self               : Godot.TextEdit.TextEdit;
      Syntax_Highlighter : Godot.SyntaxHighlighter.SyntaxHighlighter'Class);

   --  The syntax highlighter to use.
   --  Note: A SyntaxHighlighter instance should not be used across multiple TextEdit nodes.
   function Get_Syntax_Highlighter
     (Self : Godot.TextEdit.TextEdit) return Godot.SyntaxHighlighter.SyntaxHighlighter'Class;

   --  If true, the line containing the cursor is highlighted.
   procedure Set_Highlight_Current_Line (Self : Godot.TextEdit.TextEdit; Enabled : Boolean);

   --  If true, the line containing the cursor is highlighted.
   function Is_Highlight_Current_Line_Enabled (Self : Godot.TextEdit.TextEdit) return Boolean;

   --  If true, all occurrences of the selected text will be highlighted.
   procedure Set_Highlight_All_Occurrences (Self : Godot.TextEdit.TextEdit; Enabled : Boolean);

   --  If true, all occurrences of the selected text will be highlighted.
   function Is_Highlight_All_Occurrences_Enabled (Self : Godot.TextEdit.TextEdit) return Boolean;

   --  If true, control characters are displayed.
   function Get_Draw_Control_Chars (Self : Godot.TextEdit.TextEdit) return Boolean;

   --  If true, control characters are displayed.
   procedure Set_Draw_Control_Chars (Self : Godot.TextEdit.TextEdit; Enabled : Boolean);

   --  If true, the "tab" character will have a visible representation.
   procedure Set_Draw_Tabs (Self : Godot.TextEdit.TextEdit; Enabled : Boolean);

   --  If true, the "tab" character will have a visible representation.
   function Is_Drawing_Tabs (Self : Godot.TextEdit.TextEdit) return Boolean;

   --  If true, the "space" character will have a visible representation.
   procedure Set_Draw_Spaces (Self : Godot.TextEdit.TextEdit; Enabled : Boolean);

   --  If true, the "space" character will have a visible representation.
   function Is_Drawing_Spaces (Self : Godot.TextEdit.TextEdit) return Boolean;

   --  Returns the PopupMenu of this TextEdit. By default, this menu is displayed when right-clicking on the
   --  TextEdit.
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
   function Get_Menu (Self : Godot.TextEdit.TextEdit) return Godot.PopupMenu.PopupMenu'Class;

   --  Returns true if the menu is visible. Use this instead of get_menu().visible to improve performance (so the
   --  creation of the menu is avoided). See Get_Menu.
   function Is_Menu_Visible (Self : Godot.TextEdit.TextEdit) return Boolean;

   --  Executes a given action as defined in the MenuItems enum.
   procedure Menu_Option (Self : Godot.TextEdit.TextEdit; Option : Integer);

   --  This method does nothing.
   procedure Adjust_Carets_After_Edit
     (Self      : Godot.TextEdit.TextEdit;
      Caret     : Integer;
      From_Line : Integer;
      From_Col  : Integer;
      To_Line   : Integer;
      To_Col    : Integer);

   --  Returns a list of caret indexes in their edit order, this done from bottom to top. Edit order refers to
   --  the way actions such as Insert_Text_At_Caret are applied.
   function Get_Caret_Index_Edit_Order (Self : Godot.TextEdit.TextEdit) return Godot.PackedInt32Array;

   --  Returns the original start line of the selection.
   function Get_Selection_Line (Self : Godot.TextEdit.TextEdit; Caret_Index : Integer := 0) return Integer;

   --  Returns the original start column of the selection.
   function Get_Selection_Column (Self : Godot.TextEdit.TextEdit; Caret_Index : Integer := 0) return Integer;

   --  Make Extended, an Ada type derived from TextEdit, a new Godot class named Name. Give the procedures that
   --  override Godot's virtual methods (Ready => My_Ready'Access...); leave out the others. Instantiate at
   --  library level, and call Register when your library initializes at the Scene level (on the main thread).
   --  Runs_In_Editor: run the class's code in the editor too, as GDScript's @tool does.
   generic
      type Extended is new Godot.TextEdit.TextEdit with private;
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
      --  Override this method to define what happens when the user types in the provided key Unicode_Char.
      Handle_Unicode_Input :
        access procedure
          (Self         : in out Extended;
           Unicode_Char : Integer;
           Caret_Index  : Integer) := null;
      --  Override this method to define what happens when the user presses the backspace key.
      Backspace :
        access procedure
          (Self        : in out Extended;
           Caret_Index : Integer) := null;
      --  Override this method to define what happens when the user performs a cut operation.
      Cut :
        access procedure
          (Self        : in out Extended;
           Caret_Index : Integer) := null;
      --  Override this method to define what happens when the user performs a copy operation.
      Copy :
        access procedure
          (Self        : in out Extended;
           Caret_Index : Integer) := null;
      --  Override this method to define what happens when the user performs a paste operation.
      Paste :
        access procedure
          (Self        : in out Extended;
           Caret_Index : Integer) := null;
      --  Override this method to define what happens when the user performs a paste operation with middle
      --  mouse button.
      --  Note: This method is only implemented on Linux.
      Paste_Primary_Clipboard :
        access procedure
          (Self        : in out Extended;
           Caret_Index : Integer) := null;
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
        (Extended, Name, "TextEdit", Runs_In_Editor, Notification, Is_Abstract, Is_Virtual, Icon, Image,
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

end Godot.TextEdit;
