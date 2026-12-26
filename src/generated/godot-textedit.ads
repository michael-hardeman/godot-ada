--  GENERATED from extension_api.json by tools/generate.py. DO NOT EDIT.
--  Regenerate with: make generate

with Godot.Callables;
with Godot.Control;
with Godot.Global_Scope;
with Godot.Node;
with Godot.Object;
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

   type TextEdit is new Godot.Control.Control with null record;

   type MenuItems is
     (MENU_CUT,
      MENU_COPY,
      MENU_PASTE,
      MENU_CLEAR,
      MENU_SELECT_ALL,
      MENU_UNDO,
      MENU_REDO,
      MENU_SUBMENU_TEXT_DIR,
      MENU_DIR_INHERITED,
      MENU_DIR_AUTO,
      MENU_DIR_LTR,
      MENU_DIR_RTL,
      MENU_DISPLAY_UCC,
      MENU_SUBMENU_INSERT_UCC,
      MENU_INSERT_LRM,
      MENU_INSERT_RLM,
      MENU_INSERT_LRE,
      MENU_INSERT_RLE,
      MENU_INSERT_LRO,
      MENU_INSERT_RLO,
      MENU_INSERT_PDF,
      MENU_INSERT_ALM,
      MENU_INSERT_LRI,
      MENU_INSERT_RLI,
      MENU_INSERT_FSI,
      MENU_INSERT_PDI,
      MENU_INSERT_ZWJ,
      MENU_INSERT_ZWNJ,
      MENU_INSERT_WJ,
      MENU_INSERT_SHY,
      MENU_EMOJI_AND_SYMBOL,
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
     (ACTION_NONE,
      ACTION_TYPING,
      ACTION_BACKSPACE,
      ACTION_DELETE);
   for EditAction use
     (ACTION_NONE => 0,
      ACTION_TYPING => 1,
      ACTION_BACKSPACE => 2,
      ACTION_DELETE => 3);
   for EditAction'Size use 64;

   type SearchFlags is
     (SEARCH_MATCH_CASE,
      SEARCH_WHOLE_WORDS,
      SEARCH_BACKWARDS);
   for SearchFlags use
     (SEARCH_MATCH_CASE => 1,
      SEARCH_WHOLE_WORDS => 2,
      SEARCH_BACKWARDS => 4);
   for SearchFlags'Size use 64;

   type CaretType is
     (CARET_TYPE_LINE,
      CARET_TYPE_BLOCK);
   for CaretType use
     (CARET_TYPE_LINE => 0,
      CARET_TYPE_BLOCK => 1);
   for CaretType'Size use 64;

   type SelectionMode is
     (SELECTION_MODE_NONE,
      SELECTION_MODE_SHIFT,
      SELECTION_MODE_POINTER,
      SELECTION_MODE_WORD,
      SELECTION_MODE_LINE);
   for SelectionMode use
     (SELECTION_MODE_NONE => 0,
      SELECTION_MODE_SHIFT => 1,
      SELECTION_MODE_POINTER => 2,
      SELECTION_MODE_WORD => 3,
      SELECTION_MODE_LINE => 4);
   for SelectionMode'Size use 64;

   type LineWrappingMode is
     (LINE_WRAPPING_NONE,
      LINE_WRAPPING_BOUNDARY);
   for LineWrappingMode use
     (LINE_WRAPPING_NONE => 0,
      LINE_WRAPPING_BOUNDARY => 1);
   for LineWrappingMode'Size use 64;

   type GutterType is
     (GUTTER_TYPE_STRING,
      GUTTER_TYPE_ICON,
      GUTTER_TYPE_CUSTOM);
   for GutterType use
     (GUTTER_TYPE_STRING => 0,
      GUTTER_TYPE_ICON => 1,
      GUTTER_TYPE_CUSTOM => 2);
   for GutterType'Size use 64;

   --  A new TextEdit, like TextEdit.new () in GDScript.
   function Create return TextEdit'Class;

   function Has_Ime_Text (Self : Godot.TextEdit.TextEdit) return Boolean;

   procedure Cancel_Ime (Self : Godot.TextEdit.TextEdit);

   procedure Apply_Ime (Self : Godot.TextEdit.TextEdit);

   procedure Set_Editable (Self : Godot.TextEdit.TextEdit; Enabled : Boolean);

   function Is_Editable (Self : Godot.TextEdit.TextEdit) return Boolean;

   procedure Set_Text_Direction (Self : Godot.TextEdit.TextEdit; Direction : Godot.Control.TextDirection);

   function Get_Text_Direction (Self : Godot.TextEdit.TextEdit) return Godot.Control.TextDirection;

   procedure Set_Language (Self : Godot.TextEdit.TextEdit; Language : Godot.GString);

   function Get_Language (Self : Godot.TextEdit.TextEdit) return Godot.GString;

   procedure Set_Structured_Text_Bidi_Override
     (Self   : Godot.TextEdit.TextEdit;
      Parser : Godot.TextServer.StructuredTextParser);

   function Get_Structured_Text_Bidi_Override
     (Self : Godot.TextEdit.TextEdit) return Godot.TextServer.StructuredTextParser;

   procedure Set_Structured_Text_Bidi_Override_Options (Self : Godot.TextEdit.TextEdit; Args : Godot.GArray);

   function Get_Structured_Text_Bidi_Override_Options (Self : Godot.TextEdit.TextEdit) return Godot.GArray;

   procedure Set_Tab_Size (Self : Godot.TextEdit.TextEdit; Size : Integer);

   function Get_Tab_Size (Self : Godot.TextEdit.TextEdit) return Integer;

   procedure Set_Indent_Wrapped_Lines (Self : Godot.TextEdit.TextEdit; Enabled : Boolean);

   function Is_Indent_Wrapped_Lines (Self : Godot.TextEdit.TextEdit) return Boolean;

   procedure Set_Tab_Input_Mode (Self : Godot.TextEdit.TextEdit; Enabled : Boolean);

   function Get_Tab_Input_Mode (Self : Godot.TextEdit.TextEdit) return Boolean;

   procedure Set_Overtype_Mode_Enabled (Self : Godot.TextEdit.TextEdit; Enabled : Boolean);

   function Is_Overtype_Mode_Enabled (Self : Godot.TextEdit.TextEdit) return Boolean;

   procedure Set_Context_Menu_Enabled (Self : Godot.TextEdit.TextEdit; Enabled : Boolean);

   function Is_Context_Menu_Enabled (Self : Godot.TextEdit.TextEdit) return Boolean;

   procedure Set_Emoji_Menu_Enabled (Self : Godot.TextEdit.TextEdit; Enable : Boolean);

   function Is_Emoji_Menu_Enabled (Self : Godot.TextEdit.TextEdit) return Boolean;

   procedure Set_Backspace_Deletes_Composite_Character_Enabled (Self : Godot.TextEdit.TextEdit; Enable : Boolean);

   function Is_Backspace_Deletes_Composite_Character_Enabled (Self : Godot.TextEdit.TextEdit) return Boolean;

   procedure Set_Shortcut_Keys_Enabled (Self : Godot.TextEdit.TextEdit; Enabled : Boolean);

   function Is_Shortcut_Keys_Enabled (Self : Godot.TextEdit.TextEdit) return Boolean;

   procedure Set_Virtual_Keyboard_Enabled (Self : Godot.TextEdit.TextEdit; Enabled : Boolean);

   function Is_Virtual_Keyboard_Enabled (Self : Godot.TextEdit.TextEdit) return Boolean;

   procedure Set_Virtual_Keyboard_Show_On_Focus (Self : Godot.TextEdit.TextEdit; Show_On_Focus : Boolean);

   function Get_Virtual_Keyboard_Show_On_Focus (Self : Godot.TextEdit.TextEdit) return Boolean;

   procedure Set_Middle_Mouse_Paste_Enabled (Self : Godot.TextEdit.TextEdit; Enabled : Boolean);

   function Is_Middle_Mouse_Paste_Enabled (Self : Godot.TextEdit.TextEdit) return Boolean;

   procedure Set_Empty_Selection_Clipboard_Enabled (Self : Godot.TextEdit.TextEdit; Enabled : Boolean);

   function Is_Empty_Selection_Clipboard_Enabled (Self : Godot.TextEdit.TextEdit) return Boolean;

   procedure Clear (Self : Godot.TextEdit.TextEdit);

   procedure Set_Text (Self : Godot.TextEdit.TextEdit; Text : Godot.GString);

   function Get_Text (Self : Godot.TextEdit.TextEdit) return Godot.GString;

   function Get_Line_Count (Self : Godot.TextEdit.TextEdit) return Integer;

   procedure Set_Placeholder (Self : Godot.TextEdit.TextEdit; Text : Godot.GString);

   function Get_Placeholder (Self : Godot.TextEdit.TextEdit) return Godot.GString;

   procedure Set_Line
     (Self     : Godot.TextEdit.TextEdit;
      Line     : Integer;
      New_Text : Godot.GString);

   function Get_Line (Self : Godot.TextEdit.TextEdit; Line : Integer) return Godot.GString;

   function Get_Line_With_Ime (Self : Godot.TextEdit.TextEdit; Line : Integer) return Godot.GString;

   function Get_Line_Width
     (Self       : Godot.TextEdit.TextEdit;
      Line       : Integer;
      Wrap_Index : Integer := -1) return Integer;

   function Get_Line_Height (Self : Godot.TextEdit.TextEdit) return Integer;

   function Get_Indent_Level (Self : Godot.TextEdit.TextEdit; Line : Integer) return Integer;

   function Get_First_Non_Whitespace_Column (Self : Godot.TextEdit.TextEdit; Line : Integer) return Integer;

   procedure Swap_Lines
     (Self      : Godot.TextEdit.TextEdit;
      From_Line : Integer;
      To_Line   : Integer);

   procedure Insert_Line_At
     (Self : Godot.TextEdit.TextEdit;
      Line : Integer;
      Text : Godot.GString);

   procedure Remove_Line_At
     (Self             : Godot.TextEdit.TextEdit;
      Line             : Integer;
      Move_Carets_Down : Boolean := True);

   procedure Insert_Text_At_Caret
     (Self        : Godot.TextEdit.TextEdit;
      Text        : Godot.GString;
      Caret_Index : Integer := -1);

   procedure Insert_Text
     (Self                   : Godot.TextEdit.TextEdit;
      Text                   : Godot.GString;
      Line                   : Integer;
      Column                 : Integer;
      Before_Selection_Begin : Boolean := True;
      Before_Selection_End   : Boolean := False);

   procedure Remove_Text
     (Self        : Godot.TextEdit.TextEdit;
      From_Line   : Integer;
      From_Column : Integer;
      To_Line     : Integer;
      To_Column   : Integer);

   function Get_Last_Unhidden_Line (Self : Godot.TextEdit.TextEdit) return Integer;

   function Get_Next_Visible_Line_Offset_From
     (Self           : Godot.TextEdit.TextEdit;
      Line           : Integer;
      Visible_Amount : Integer) return Integer;

   function Get_Next_Visible_Line_Index_Offset_From
     (Self           : Godot.TextEdit.TextEdit;
      Line           : Integer;
      Wrap_Index     : Integer;
      Visible_Amount : Integer) return Godot.Vector2i;

   procedure Backspace (Self : Godot.TextEdit.TextEdit; Caret_Index : Integer := -1);

   procedure Cut (Self : Godot.TextEdit.TextEdit; Caret_Index : Integer := -1);

   procedure Copy (Self : Godot.TextEdit.TextEdit; Caret_Index : Integer := -1);

   procedure Paste (Self : Godot.TextEdit.TextEdit; Caret_Index : Integer := -1);

   procedure Paste_Primary_Clipboard (Self : Godot.TextEdit.TextEdit; Caret_Index : Integer := -1);

   procedure Start_Action (Self : Godot.TextEdit.TextEdit; Action : Godot.TextEdit.EditAction);

   procedure End_Action (Self : Godot.TextEdit.TextEdit);

   procedure Begin_Complex_Operation (Self : Godot.TextEdit.TextEdit);

   procedure End_Complex_Operation (Self : Godot.TextEdit.TextEdit);

   function Has_Undo (Self : Godot.TextEdit.TextEdit) return Boolean;

   function Has_Redo (Self : Godot.TextEdit.TextEdit) return Boolean;

   procedure Undo (Self : Godot.TextEdit.TextEdit);

   procedure Redo (Self : Godot.TextEdit.TextEdit);

   procedure Clear_Undo_History (Self : Godot.TextEdit.TextEdit);

   procedure Tag_Saved_Version (Self : Godot.TextEdit.TextEdit);

   function Get_Version (Self : Godot.TextEdit.TextEdit) return Interfaces.Unsigned_32;

   function Get_Saved_Version (Self : Godot.TextEdit.TextEdit) return Interfaces.Unsigned_32;

   procedure Set_Search_Text (Self : Godot.TextEdit.TextEdit; Search_Text : Godot.GString);

   procedure Set_Search_Flags (Self : Godot.TextEdit.TextEdit; Flags : Interfaces.Unsigned_32);

   function Search
     (Self        : Godot.TextEdit.TextEdit;
      Text        : Godot.GString;
      Flags       : Interfaces.Unsigned_32;
      From_Line   : Integer;
      From_Column : Integer) return Godot.Vector2i;

   procedure Set_Tooltip_Request_Func (Self : Godot.TextEdit.TextEdit; Callback : Godot.Callable);

   function Get_Local_Mouse_Pos (Self : Godot.TextEdit.TextEdit) return Godot.Vector2;

   function Get_Word_At_Pos (Self : Godot.TextEdit.TextEdit; Position : Godot.Vector2) return Godot.GString;

   function Get_Line_Column_At_Pos
     (Self         : Godot.TextEdit.TextEdit;
      Position     : Godot.Vector2i;
      Clamp_Line   : Boolean := True;
      Clamp_Column : Boolean := True) return Godot.Vector2i;

   function Get_Pos_At_Line_Column
     (Self   : Godot.TextEdit.TextEdit;
      Line   : Integer;
      Column : Integer) return Godot.Vector2i;

   function Get_Rect_At_Line_Column
     (Self   : Godot.TextEdit.TextEdit;
      Line   : Integer;
      Column : Integer) return Godot.Rect2i;

   function Get_Minimap_Line_At_Pos (Self : Godot.TextEdit.TextEdit; Position : Godot.Vector2i) return Integer;

   function Is_Dragging_Cursor (Self : Godot.TextEdit.TextEdit) return Boolean;

   function Is_Mouse_Over_Selection
     (Self        : Godot.TextEdit.TextEdit;
      Edges       : Boolean;
      Caret_Index : Integer := -1) return Boolean;

   procedure Set_Caret_Type (Self : Godot.TextEdit.TextEdit; Type_Value : Godot.TextEdit.CaretType);

   function Get_Caret_Type (Self : Godot.TextEdit.TextEdit) return Godot.TextEdit.CaretType;

   procedure Set_Caret_Blink_Enabled (Self : Godot.TextEdit.TextEdit; Enable : Boolean);

   function Is_Caret_Blink_Enabled (Self : Godot.TextEdit.TextEdit) return Boolean;

   procedure Set_Caret_Blink_Interval (Self : Godot.TextEdit.TextEdit; Interval : Float);

   function Get_Caret_Blink_Interval (Self : Godot.TextEdit.TextEdit) return Float;

   procedure Set_Draw_Caret_When_Editable_Disabled (Self : Godot.TextEdit.TextEdit; Enable : Boolean);

   function Is_Drawing_Caret_When_Editable_Disabled (Self : Godot.TextEdit.TextEdit) return Boolean;

   procedure Set_Move_Caret_On_Right_Click_Enabled (Self : Godot.TextEdit.TextEdit; Enable : Boolean);

   function Is_Move_Caret_On_Right_Click_Enabled (Self : Godot.TextEdit.TextEdit) return Boolean;

   procedure Set_Caret_Mid_Grapheme_Enabled (Self : Godot.TextEdit.TextEdit; Enabled : Boolean);

   function Is_Caret_Mid_Grapheme_Enabled (Self : Godot.TextEdit.TextEdit) return Boolean;

   procedure Set_Multiple_Carets_Enabled (Self : Godot.TextEdit.TextEdit; Enabled : Boolean);

   function Is_Multiple_Carets_Enabled (Self : Godot.TextEdit.TextEdit) return Boolean;

   function Add_Caret
     (Self   : Godot.TextEdit.TextEdit;
      Line   : Integer;
      Column : Integer) return Integer;

   procedure Remove_Caret (Self : Godot.TextEdit.TextEdit; Caret : Integer);

   procedure Remove_Secondary_Carets (Self : Godot.TextEdit.TextEdit);

   function Get_Caret_Count (Self : Godot.TextEdit.TextEdit) return Integer;

   procedure Add_Caret_At_Carets (Self : Godot.TextEdit.TextEdit; Below : Boolean);

   function Get_Sorted_Carets
     (Self                   : Godot.TextEdit.TextEdit;
      Include_Ignored_Carets : Boolean := False) return Godot.PackedInt32Array;

   procedure Collapse_Carets
     (Self        : Godot.TextEdit.TextEdit;
      From_Line   : Integer;
      From_Column : Integer;
      To_Line     : Integer;
      To_Column   : Integer;
      Inclusive   : Boolean := False);

   procedure Merge_Overlapping_Carets (Self : Godot.TextEdit.TextEdit);

   procedure Begin_Multicaret_Edit (Self : Godot.TextEdit.TextEdit);

   procedure End_Multicaret_Edit (Self : Godot.TextEdit.TextEdit);

   function Is_In_Mulitcaret_Edit (Self : Godot.TextEdit.TextEdit) return Boolean;

   function Multicaret_Edit_Ignore_Caret (Self : Godot.TextEdit.TextEdit; Caret_Index : Integer) return Boolean;

   function Is_Caret_Visible (Self : Godot.TextEdit.TextEdit; Caret_Index : Integer := 0) return Boolean;

   function Get_Caret_Draw_Pos (Self : Godot.TextEdit.TextEdit; Caret_Index : Integer := 0) return Godot.Vector2;

   procedure Set_Caret_Line
     (Self            : Godot.TextEdit.TextEdit;
      Line            : Integer;
      Adjust_Viewport : Boolean := True;
      Can_Be_Hidden   : Boolean := True;
      Wrap_Index      : Integer := 0;
      Caret_Index     : Integer := 0);

   function Get_Caret_Line (Self : Godot.TextEdit.TextEdit; Caret_Index : Integer := 0) return Integer;

   procedure Set_Caret_Column
     (Self            : Godot.TextEdit.TextEdit;
      Column          : Integer;
      Adjust_Viewport : Boolean := True;
      Caret_Index     : Integer := 0);

   function Get_Caret_Column (Self : Godot.TextEdit.TextEdit; Caret_Index : Integer := 0) return Integer;

   function Get_Next_Composite_Character_Column
     (Self   : Godot.TextEdit.TextEdit;
      Line   : Integer;
      Column : Integer) return Integer;

   function Get_Previous_Composite_Character_Column
     (Self   : Godot.TextEdit.TextEdit;
      Line   : Integer;
      Column : Integer) return Integer;

   function Get_Caret_Wrap_Index (Self : Godot.TextEdit.TextEdit; Caret_Index : Integer := 0) return Integer;

   function Get_Word_Under_Caret (Self : Godot.TextEdit.TextEdit; Caret_Index : Integer := -1) return Godot.GString;

   procedure Set_Use_Default_Word_Separators (Self : Godot.TextEdit.TextEdit; Enabled : Boolean);

   function Is_Default_Word_Separators_Enabled (Self : Godot.TextEdit.TextEdit) return Boolean;

   procedure Set_Use_Custom_Word_Separators (Self : Godot.TextEdit.TextEdit; Enabled : Boolean);

   function Is_Custom_Word_Separators_Enabled (Self : Godot.TextEdit.TextEdit) return Boolean;

   procedure Set_Custom_Word_Separators (Self : Godot.TextEdit.TextEdit; Custom_Word_Separators : Godot.GString);

   function Get_Custom_Word_Separators (Self : Godot.TextEdit.TextEdit) return Godot.GString;

   procedure Set_Selecting_Enabled (Self : Godot.TextEdit.TextEdit; Enable : Boolean);

   function Is_Selecting_Enabled (Self : Godot.TextEdit.TextEdit) return Boolean;

   procedure Set_Deselect_On_Focus_Loss_Enabled (Self : Godot.TextEdit.TextEdit; Enable : Boolean);

   function Is_Deselect_On_Focus_Loss_Enabled (Self : Godot.TextEdit.TextEdit) return Boolean;

   procedure Set_Drag_And_Drop_Selection_Enabled (Self : Godot.TextEdit.TextEdit; Enable : Boolean);

   function Is_Drag_And_Drop_Selection_Enabled (Self : Godot.TextEdit.TextEdit) return Boolean;

   procedure Set_Selection_Mode (Self : Godot.TextEdit.TextEdit; Mode : Godot.TextEdit.SelectionMode);

   function Get_Selection_Mode (Self : Godot.TextEdit.TextEdit) return Godot.TextEdit.SelectionMode;

   procedure Select_All (Self : Godot.TextEdit.TextEdit);

   procedure Select_Word_Under_Caret (Self : Godot.TextEdit.TextEdit; Caret_Index : Integer := -1);

   procedure Add_Selection_For_Next_Occurrence (Self : Godot.TextEdit.TextEdit);

   procedure Skip_Selection_For_Next_Occurrence (Self : Godot.TextEdit.TextEdit);

   procedure Select_Value
     (Self          : Godot.TextEdit.TextEdit;
      Origin_Line   : Integer;
      Origin_Column : Integer;
      Caret_Line    : Integer;
      Caret_Column  : Integer;
      Caret_Index   : Integer := 0);

   function Has_Selection (Self : Godot.TextEdit.TextEdit; Caret_Index : Integer := -1) return Boolean;

   function Get_Selected_Text (Self : Godot.TextEdit.TextEdit; Caret_Index : Integer := -1) return Godot.GString;

   function Get_Selection_At_Line_Column
     (Self            : Godot.TextEdit.TextEdit;
      Line            : Integer;
      Column          : Integer;
      Include_Edges   : Boolean := True;
      Only_Selections : Boolean := True) return Integer;

   --  Godot types: the result is Array[Vector2i].
   function Get_Line_Ranges_From_Carets
     (Self            : Godot.TextEdit.TextEdit;
      Only_Selections : Boolean := False;
      Merge_Adjacent  : Boolean := True) return Godot.GArray;

   function Get_Selection_Origin_Line (Self : Godot.TextEdit.TextEdit; Caret_Index : Integer := 0) return Integer;

   function Get_Selection_Origin_Column (Self : Godot.TextEdit.TextEdit; Caret_Index : Integer := 0) return Integer;

   procedure Set_Selection_Origin_Line
     (Self          : Godot.TextEdit.TextEdit;
      Line          : Integer;
      Can_Be_Hidden : Boolean := True;
      Wrap_Index    : Integer := -1;
      Caret_Index   : Integer := 0);

   procedure Set_Selection_Origin_Column
     (Self        : Godot.TextEdit.TextEdit;
      Column      : Integer;
      Caret_Index : Integer := 0);

   function Get_Selection_From_Line (Self : Godot.TextEdit.TextEdit; Caret_Index : Integer := 0) return Integer;

   function Get_Selection_From_Column (Self : Godot.TextEdit.TextEdit; Caret_Index : Integer := 0) return Integer;

   function Get_Selection_To_Line (Self : Godot.TextEdit.TextEdit; Caret_Index : Integer := 0) return Integer;

   function Get_Selection_To_Column (Self : Godot.TextEdit.TextEdit; Caret_Index : Integer := 0) return Integer;

   function Is_Caret_After_Selection_Origin
     (Self        : Godot.TextEdit.TextEdit;
      Caret_Index : Integer := 0) return Boolean;

   procedure Deselect (Self : Godot.TextEdit.TextEdit; Caret_Index : Integer := -1);

   procedure Delete_Selection (Self : Godot.TextEdit.TextEdit; Caret_Index : Integer := -1);

   procedure Set_Selection_Handle_Enabled (Self : Godot.TextEdit.TextEdit; Enable : Boolean);

   function Is_Selection_Handle_Enabled (Self : Godot.TextEdit.TextEdit) return Boolean;

   procedure Set_Line_Wrapping_Mode (Self : Godot.TextEdit.TextEdit; Mode : Godot.TextEdit.LineWrappingMode);

   function Get_Line_Wrapping_Mode (Self : Godot.TextEdit.TextEdit) return Godot.TextEdit.LineWrappingMode;

   procedure Set_Autowrap_Mode (Self : Godot.TextEdit.TextEdit; Autowrap_Mode : Godot.TextServer.AutowrapMode);

   function Get_Autowrap_Mode (Self : Godot.TextEdit.TextEdit) return Godot.TextServer.AutowrapMode;

   function Is_Line_Wrapped (Self : Godot.TextEdit.TextEdit; Line : Integer) return Boolean;

   function Get_Line_Wrap_Count (Self : Godot.TextEdit.TextEdit; Line : Integer) return Integer;

   function Get_Line_Wrap_Index_At_Column
     (Self   : Godot.TextEdit.TextEdit;
      Line   : Integer;
      Column : Integer) return Integer;

   function Get_Line_Wrapped_Text (Self : Godot.TextEdit.TextEdit; Line : Integer) return Godot.PackedStringArray;

   procedure Set_Smooth_Scroll_Enabled (Self : Godot.TextEdit.TextEdit; Enable : Boolean);

   function Is_Smooth_Scroll_Enabled (Self : Godot.TextEdit.TextEdit) return Boolean;

   function Get_V_Scroll_Bar (Self : Godot.TextEdit.TextEdit) return Godot.VScrollBar.VScrollBar'Class;

   function Get_H_Scroll_Bar (Self : Godot.TextEdit.TextEdit) return Godot.HScrollBar.HScrollBar'Class;

   procedure Set_V_Scroll (Self : Godot.TextEdit.TextEdit; Value : Long_Float);

   function Get_V_Scroll (Self : Godot.TextEdit.TextEdit) return Long_Float;

   procedure Set_H_Scroll (Self : Godot.TextEdit.TextEdit; Value : Integer);

   function Get_H_Scroll (Self : Godot.TextEdit.TextEdit) return Integer;

   procedure Set_Scroll_Past_End_Of_File_Enabled (Self : Godot.TextEdit.TextEdit; Enable : Boolean);

   function Is_Scroll_Past_End_Of_File_Enabled (Self : Godot.TextEdit.TextEdit) return Boolean;

   procedure Set_V_Scroll_Speed (Self : Godot.TextEdit.TextEdit; Speed : Float);

   function Get_V_Scroll_Speed (Self : Godot.TextEdit.TextEdit) return Float;

   procedure Set_Fit_Content_Height_Enabled (Self : Godot.TextEdit.TextEdit; Enabled : Boolean);

   function Is_Fit_Content_Height_Enabled (Self : Godot.TextEdit.TextEdit) return Boolean;

   procedure Set_Fit_Content_Width_Enabled (Self : Godot.TextEdit.TextEdit; Enabled : Boolean);

   function Is_Fit_Content_Width_Enabled (Self : Godot.TextEdit.TextEdit) return Boolean;

   function Get_Scroll_Pos_For_Line
     (Self       : Godot.TextEdit.TextEdit;
      Line       : Integer;
      Wrap_Index : Integer := 0) return Long_Float;

   procedure Set_Line_As_First_Visible
     (Self       : Godot.TextEdit.TextEdit;
      Line       : Integer;
      Wrap_Index : Integer := 0);

   function Get_First_Visible_Line (Self : Godot.TextEdit.TextEdit) return Integer;

   function Is_Line_In_Viewport (Self : Godot.TextEdit.TextEdit; Line : Integer) return Boolean;

   procedure Set_Line_As_Center_Visible
     (Self       : Godot.TextEdit.TextEdit;
      Line       : Integer;
      Wrap_Index : Integer := 0);

   procedure Set_Line_As_Last_Visible
     (Self       : Godot.TextEdit.TextEdit;
      Line       : Integer;
      Wrap_Index : Integer := 0);

   function Get_Last_Full_Visible_Line (Self : Godot.TextEdit.TextEdit) return Integer;

   function Get_Last_Full_Visible_Line_Wrap_Index (Self : Godot.TextEdit.TextEdit) return Integer;

   function Get_Visible_Line_Count (Self : Godot.TextEdit.TextEdit) return Integer;

   function Get_Visible_Line_Count_In_Range
     (Self      : Godot.TextEdit.TextEdit;
      From_Line : Integer;
      To_Line   : Integer) return Integer;

   function Get_Total_Visible_Line_Count (Self : Godot.TextEdit.TextEdit) return Integer;

   procedure Adjust_Viewport_To_Caret (Self : Godot.TextEdit.TextEdit; Caret_Index : Integer := 0);

   procedure Center_Viewport_To_Caret (Self : Godot.TextEdit.TextEdit; Caret_Index : Integer := 0);

   procedure Set_Draw_Minimap (Self : Godot.TextEdit.TextEdit; Enabled : Boolean);

   function Is_Drawing_Minimap (Self : Godot.TextEdit.TextEdit) return Boolean;

   procedure Set_Minimap_Width (Self : Godot.TextEdit.TextEdit; Width : Integer);

   function Get_Minimap_Width (Self : Godot.TextEdit.TextEdit) return Integer;

   function Get_Minimap_Visible_Lines (Self : Godot.TextEdit.TextEdit) return Integer;

   procedure Add_Gutter (Self : Godot.TextEdit.TextEdit; At_Value : Integer := -1);

   procedure Remove_Gutter (Self : Godot.TextEdit.TextEdit; Gutter : Integer);

   function Get_Gutter_Count (Self : Godot.TextEdit.TextEdit) return Integer;

   procedure Set_Gutter_Name
     (Self   : Godot.TextEdit.TextEdit;
      Gutter : Integer;
      Name   : Godot.GString);

   function Get_Gutter_Name (Self : Godot.TextEdit.TextEdit; Gutter : Integer) return Godot.GString;

   procedure Set_Gutter_Type
     (Self       : Godot.TextEdit.TextEdit;
      Gutter     : Integer;
      Type_Value : Godot.TextEdit.GutterType);

   function Get_Gutter_Type (Self : Godot.TextEdit.TextEdit; Gutter : Integer) return Godot.TextEdit.GutterType;

   procedure Set_Gutter_Width
     (Self   : Godot.TextEdit.TextEdit;
      Gutter : Integer;
      Width  : Integer);

   function Get_Gutter_Width (Self : Godot.TextEdit.TextEdit; Gutter : Integer) return Integer;

   procedure Set_Gutter_Draw
     (Self   : Godot.TextEdit.TextEdit;
      Gutter : Integer;
      Draw   : Boolean);

   function Is_Gutter_Drawn (Self : Godot.TextEdit.TextEdit; Gutter : Integer) return Boolean;

   procedure Set_Gutter_Clickable
     (Self      : Godot.TextEdit.TextEdit;
      Gutter    : Integer;
      Clickable : Boolean);

   function Is_Gutter_Clickable (Self : Godot.TextEdit.TextEdit; Gutter : Integer) return Boolean;

   procedure Set_Gutter_Overwritable
     (Self         : Godot.TextEdit.TextEdit;
      Gutter       : Integer;
      Overwritable : Boolean);

   function Is_Gutter_Overwritable (Self : Godot.TextEdit.TextEdit; Gutter : Integer) return Boolean;

   procedure Merge_Gutters
     (Self      : Godot.TextEdit.TextEdit;
      From_Line : Integer;
      To_Line   : Integer);

   procedure Set_Gutter_Custom_Draw
     (Self          : Godot.TextEdit.TextEdit;
      Column        : Integer;
      Draw_Callback : Godot.Callable);

   function Get_Total_Gutter_Width (Self : Godot.TextEdit.TextEdit) return Integer;

   procedure Set_Line_Gutter_Metadata
     (Self     : Godot.TextEdit.TextEdit;
      Line     : Integer;
      Gutter   : Integer;
      Metadata : Godot.Variant);

   function Get_Line_Gutter_Metadata
     (Self   : Godot.TextEdit.TextEdit;
      Line   : Integer;
      Gutter : Integer) return Godot.Variant;

   procedure Set_Line_Gutter_Text
     (Self   : Godot.TextEdit.TextEdit;
      Line   : Integer;
      Gutter : Integer;
      Text   : Godot.GString);

   function Get_Line_Gutter_Text
     (Self   : Godot.TextEdit.TextEdit;
      Line   : Integer;
      Gutter : Integer) return Godot.GString;

   procedure Set_Line_Gutter_Icon
     (Self   : Godot.TextEdit.TextEdit;
      Line   : Integer;
      Gutter : Integer;
      Icon   : Godot.Texture2D.Texture2D'Class);

   function Get_Line_Gutter_Icon
     (Self   : Godot.TextEdit.TextEdit;
      Line   : Integer;
      Gutter : Integer) return Godot.Texture2D.Texture2D'Class;

   procedure Set_Line_Gutter_Item_Color
     (Self        : Godot.TextEdit.TextEdit;
      Line        : Integer;
      Gutter      : Integer;
      Color_Value : Godot.Color);

   function Get_Line_Gutter_Item_Color
     (Self   : Godot.TextEdit.TextEdit;
      Line   : Integer;
      Gutter : Integer) return Godot.Color;

   procedure Set_Line_Gutter_Clickable
     (Self      : Godot.TextEdit.TextEdit;
      Line      : Integer;
      Gutter    : Integer;
      Clickable : Boolean);

   function Is_Line_Gutter_Clickable
     (Self   : Godot.TextEdit.TextEdit;
      Line   : Integer;
      Gutter : Integer) return Boolean;

   procedure Set_Line_Background_Color
     (Self        : Godot.TextEdit.TextEdit;
      Line        : Integer;
      Color_Value : Godot.Color);

   function Get_Line_Background_Color (Self : Godot.TextEdit.TextEdit; Line : Integer) return Godot.Color;

   procedure Set_Syntax_Highlighter
     (Self               : Godot.TextEdit.TextEdit;
      Syntax_Highlighter : Godot.SyntaxHighlighter.SyntaxHighlighter'Class);

   function Get_Syntax_Highlighter
     (Self : Godot.TextEdit.TextEdit) return Godot.SyntaxHighlighter.SyntaxHighlighter'Class;

   procedure Set_Highlight_Current_Line (Self : Godot.TextEdit.TextEdit; Enabled : Boolean);

   function Is_Highlight_Current_Line_Enabled (Self : Godot.TextEdit.TextEdit) return Boolean;

   procedure Set_Highlight_All_Occurrences (Self : Godot.TextEdit.TextEdit; Enabled : Boolean);

   function Is_Highlight_All_Occurrences_Enabled (Self : Godot.TextEdit.TextEdit) return Boolean;

   function Get_Draw_Control_Chars (Self : Godot.TextEdit.TextEdit) return Boolean;

   procedure Set_Draw_Control_Chars (Self : Godot.TextEdit.TextEdit; Enabled : Boolean);

   procedure Set_Draw_Tabs (Self : Godot.TextEdit.TextEdit; Enabled : Boolean);

   function Is_Drawing_Tabs (Self : Godot.TextEdit.TextEdit) return Boolean;

   procedure Set_Draw_Spaces (Self : Godot.TextEdit.TextEdit; Enabled : Boolean);

   function Is_Drawing_Spaces (Self : Godot.TextEdit.TextEdit) return Boolean;

   function Get_Menu (Self : Godot.TextEdit.TextEdit) return Godot.PopupMenu.PopupMenu'Class;

   function Is_Menu_Visible (Self : Godot.TextEdit.TextEdit) return Boolean;

   procedure Menu_Option (Self : Godot.TextEdit.TextEdit; Option : Integer);

   procedure Adjust_Carets_After_Edit
     (Self      : Godot.TextEdit.TextEdit;
      Caret     : Integer;
      From_Line : Integer;
      From_Col  : Integer;
      To_Line   : Integer;
      To_Col    : Integer);

   function Get_Caret_Index_Edit_Order (Self : Godot.TextEdit.TextEdit) return Godot.PackedInt32Array;

   function Get_Selection_Line (Self : Godot.TextEdit.TextEdit; Caret_Index : Integer := 0) return Integer;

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
      Handle_Unicode_Input :
        access procedure
          (Self         : in out Extended;
           Unicode_Char : Integer;
           Caret_Index  : Integer) := null;
      Backspace :
        access procedure
          (Self        : in out Extended;
           Caret_Index : Integer) := null;
      Cut :
        access procedure
          (Self        : in out Extended;
           Caret_Index : Integer) := null;
      Copy :
        access procedure
          (Self        : in out Extended;
           Caret_Index : Integer) := null;
      Paste :
        access procedure
          (Self        : in out Extended;
           Caret_Index : Integer) := null;
      Paste_Primary_Clipboard :
        access procedure
          (Self        : in out Extended;
           Caret_Index : Integer) := null;
      Has_Point :
        access function
          (Self  : in out Extended;
           Point : Godot.Vector2)
          return Boolean := null;
      Structured_Text_Parser :
        access function
          (Self : in out Extended;
           Args : Godot.GArray;
           Text : Godot.GString)
          return Godot.GArray := null;
      Get_Maximum_Size :
        access function
          (Self : in out Extended)
          return Godot.Vector2 := null;
      Get_Minimum_Size :
        access function
          (Self : in out Extended)
          return Godot.Vector2 := null;
      Get_Tooltip :
        access function
          (Self        : in out Extended;
           At_Position : Godot.Vector2)
          return Godot.GString := null;
      Get_Tooltip_Auto_Translate_Mode_At :
        access function
          (Self        : in out Extended;
           At_Position : Godot.Vector2)
          return Godot.Node.AutoTranslateMode := null;
      Get_Drag_Data :
        access function
          (Self        : in out Extended;
           At_Position : Godot.Vector2)
          return Godot.Variant := null;
      Can_Drop_Data :
        access function
          (Self        : in out Extended;
           At_Position : Godot.Vector2;
           Data        : Godot.Variant)
          return Boolean := null;
      Drop_Data :
        access procedure
          (Self        : in out Extended;
           At_Position : Godot.Vector2;
           Data        : Godot.Variant) := null;
      Make_Custom_Tooltip :
        access function
          (Self     : in out Extended;
           For_Text : Godot.GString)
          return Godot.Object.Object'Class := null;
      Get_Cursor_Shape :
        access function
          (Self        : in out Extended;
           At_Position : Godot.Vector2)
          return Integer := null;
      Accessibility_Get_Contextual_Info :
        access function
          (Self : in out Extended)
          return Godot.GString := null;
      Get_Accessibility_Container_Name :
        access function
          (Self       : in out Extended;
           Node_Value : Godot.Node.Node'Class)
          return Godot.GString := null;
      Gui_Input :
        access procedure
          (Self  : in out Extended;
           Event : Godot.InputEvent.InputEvent'Class) := null;
      Draw :
        access procedure
          (Self : in out Extended) := null;
      Process :
        access procedure
          (Self        : in out Extended;
           Delta_Value : Long_Float) := null;
      Physics_Process :
        access procedure
          (Self        : in out Extended;
           Delta_Value : Long_Float) := null;
      Enter_Tree :
        access procedure
          (Self : in out Extended) := null;
      Exit_Tree :
        access procedure
          (Self : in out Extended) := null;
      Ready :
        access procedure
          (Self : in out Extended) := null;
      Get_Configuration_Warnings :
        access function
          (Self : in out Extended)
          return Godot.PackedStringArray := null;
      Get_Accessibility_Configuration_Warnings :
        access function
          (Self : in out Extended)
          return Godot.PackedStringArray := null;
      Input :
        access procedure
          (Self  : in out Extended;
           Event : Godot.InputEvent.InputEvent'Class) := null;
      Shortcut_Input :
        access procedure
          (Self  : in out Extended;
           Event : Godot.InputEvent.InputEvent'Class) := null;
      Unhandled_Input :
        access procedure
          (Self  : in out Extended;
           Event : Godot.InputEvent.InputEvent'Class) := null;
      Unhandled_Key_Input :
        access procedure
          (Self  : in out Extended;
           Event : Godot.InputEvent.InputEvent'Class) := null;
      Get_Focused_Accessibility_Element :
        access function
          (Self : in out Extended)
          return Godot.RID := null;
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

end Godot.TextEdit;
