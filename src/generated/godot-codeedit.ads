--  GENERATED from extension_api.json by tools/generate.py. DO NOT EDIT.
--  Regenerate with: make generate

with Godot.Callables;
with Godot.Classes;
with Godot.Global_Scope;
with Godot.Node;
with Godot.Object;
with Godot.Properties;
with Godot.Signals;
with Godot.TextEdit;
limited with Godot.InputEvent;
limited with Godot.Resource;

package Godot.CodeEdit is

   --  A multiline text editor designed for editing code.
   --
   --  CodeEdit is a specialized TextEdit designed for editing plain text code files. It has many features
   --  commonly found in code editors such as line numbers, line folding, code completion, indent management, and
   --  string/comment management.
   --  Note: Regardless of locale, CodeEdit will by default always use left-to-right text direction to correctly
   --  display source code.
   --  [note]Being a subclass of TextEdit, line and column numbers are zero-based, like elements of an array. For
   --  example, the first line of text can be retrieved by get_line(0), the second line by get_line(1), and so
   --  on.[/note]
   type CodeEdit is new Godot.TextEdit.TextEdit with null record;

   type CodeCompletionKind is
      --  Marks the option as a class.
     (KIND_CLASS,
      --  Marks the option as a function.
      KIND_FUNCTION,
      --  Marks the option as a Godot signal.
      KIND_SIGNAL,
      --  Marks the option as a variable.
      KIND_VARIABLE,
      --  Marks the option as a member.
      KIND_MEMBER,
      --  Marks the option as an enum entry.
      KIND_ENUM,
      --  Marks the option as a constant.
      KIND_CONSTANT,
      --  Marks the option as a Godot node path.
      KIND_NODE_PATH,
      --  Marks the option as a file path.
      KIND_FILE_PATH,
      --  Marks the option as unclassified or plain text.
      KIND_PLAIN_TEXT,
      --  Marks the option as a keyword.
      KIND_KEYWORD);
   for CodeCompletionKind use
     (KIND_CLASS => 0,
      KIND_FUNCTION => 1,
      KIND_SIGNAL => 2,
      KIND_VARIABLE => 3,
      KIND_MEMBER => 4,
      KIND_ENUM => 5,
      KIND_CONSTANT => 6,
      KIND_NODE_PATH => 7,
      KIND_FILE_PATH => 8,
      KIND_PLAIN_TEXT => 9,
      KIND_KEYWORD => 10);
   for CodeCompletionKind'Size use 64;

   type CodeCompletionLocation is
      --  The option is local to the location of the code completion query - e.g. a local variable. Subsequent
      --  value of location represent options from the outer class, the exact value represent how far they are
      --  (in terms of inner classes).
     (LOCATION_LOCAL,
      --  The option is from the containing class or a parent class, relative to the location of the code
      --  completion query. Perform a bitwise OR with the class depth (e.g. 0 for the local class, 1 for the
      --  parent, 2 for the grandparent, etc.) to store the depth of an option in the class or a parent class.
      LOCATION_PARENT_MASK,
      --  The option is from user code which is not local and not in a derived class (e.g. Autoload
      --  Singletons).
      LOCATION_OTHER_USER_CODE,
      --  The option is from other engine code, not covered by the other enum constants - e.g. built-in
      --  classes.
      LOCATION_OTHER);
   for CodeCompletionLocation use
     (LOCATION_LOCAL => 0,
      LOCATION_PARENT_MASK => 256,
      LOCATION_OTHER_USER_CODE => 512,
      LOCATION_OTHER => 1024);
   for CodeCompletionLocation'Size use 64;

   --  A new CodeEdit, like CodeEdit.new () in GDScript.
   function Create return CodeEdit'Class;

   --  Size of the tabulation indent (one Tab press) in characters. If indent_use_spaces is enabled the number of
   --  spaces to use.
   procedure Set_Indent_Size (Self : Godot.CodeEdit.CodeEdit; Size : Integer);

   --  Size of the tabulation indent (one Tab press) in characters. If indent_use_spaces is enabled the number of
   --  spaces to use.
   function Get_Indent_Size (Self : Godot.CodeEdit.CodeEdit) return Integer;

   --  Use spaces instead of tabs for indentation.
   procedure Set_Indent_Using_Spaces (Self : Godot.CodeEdit.CodeEdit; Use_Spaces : Boolean);

   --  Use spaces instead of tabs for indentation.
   function Is_Indent_Using_Spaces (Self : Godot.CodeEdit.CodeEdit) return Boolean;

   --  If true, an extra indent is automatically inserted when a new line is added and a prefix in
   --  indent_automatic_prefixes is found. If a brace pair opening key is found, the matching closing brace will
   --  be moved to another new line (see auto_brace_completion_pairs).
   procedure Set_Auto_Indent_Enabled (Self : Godot.CodeEdit.CodeEdit; Enable : Boolean);

   --  If true, an extra indent is automatically inserted when a new line is added and a prefix in
   --  indent_automatic_prefixes is found. If a brace pair opening key is found, the matching closing brace will
   --  be moved to another new line (see auto_brace_completion_pairs).
   function Is_Auto_Indent_Enabled (Self : Godot.CodeEdit.CodeEdit) return Boolean;

   --  Prefixes to trigger an automatic indent. Used when indent_automatic is set to true.
   --  Godot types: Prefixes is Array[String].
   procedure Set_Auto_Indent_Prefixes (Self : Godot.CodeEdit.CodeEdit; Prefixes : Godot.GArray);

   --  Prefixes to trigger an automatic indent. Used when indent_automatic is set to true.
   --  Godot types: the result is Array[String].
   function Get_Auto_Indent_Prefixes (Self : Godot.CodeEdit.CodeEdit) return Godot.GArray;

   --  If there is no selection, indentation is inserted at the caret. Otherwise, the selected lines are indented
   --  like Indent_Lines. Equivalent to the ProjectSettings.input/ui_text_indent action. The indentation
   --  characters used depend on indent_use_spaces and indent_size.
   procedure Do_Indent (Self : Godot.CodeEdit.CodeEdit);

   --  Indents all lines that are selected or have a caret on them. Uses spaces or a tab depending on
   --  indent_use_spaces. See Unindent_Lines.
   procedure Indent_Lines (Self : Godot.CodeEdit.CodeEdit);

   --  Unindents all lines that are selected or have a caret on them. Uses spaces or a tab depending on
   --  indent_use_spaces. Equivalent to the ProjectSettings.input/ui_text_dedent action. See Indent_Lines.
   procedure Unindent_Lines (Self : Godot.CodeEdit.CodeEdit);

   --  Converts the indents of lines between From_Line and To_Line to tabs or spaces as set by indent_use_spaces.
   --  Values of -1 convert the entire text.
   procedure Convert_Indent
     (Self      : Godot.CodeEdit.CodeEdit;
      From_Line : Integer := -1;
      To_Line   : Integer := -1);

   --  If true, uses auto_brace_completion_pairs to automatically insert the closing brace when the opening brace
   --  is inserted by typing or autocompletion. Also automatically removes the closing brace when using backspace
   --  on the opening brace.
   procedure Set_Auto_Brace_Completion_Enabled (Self : Godot.CodeEdit.CodeEdit; Enable : Boolean);

   --  If true, uses auto_brace_completion_pairs to automatically insert the closing brace when the opening brace
   --  is inserted by typing or autocompletion. Also automatically removes the closing brace when using backspace
   --  on the opening brace.
   function Is_Auto_Brace_Completion_Enabled (Self : Godot.CodeEdit.CodeEdit) return Boolean;

   --  If true, highlights brace pairs when the caret is on either one, using auto_brace_completion_pairs. If
   --  matching, the pairs will be underlined. If a brace is unmatched, it is colored with brace_mismatch_color.
   procedure Set_Highlight_Matching_Braces_Enabled (Self : Godot.CodeEdit.CodeEdit; Enable : Boolean);

   --  If true, highlights brace pairs when the caret is on either one, using auto_brace_completion_pairs. If
   --  matching, the pairs will be underlined. If a brace is unmatched, it is colored with brace_mismatch_color.
   function Is_Highlight_Matching_Braces_Enabled (Self : Godot.CodeEdit.CodeEdit) return Boolean;

   --  Adds a brace pair.
   --  Both the start and end keys must be symbols. Only the start key has to be unique.
   procedure Add_Auto_Brace_Completion_Pair
     (Self      : Godot.CodeEdit.CodeEdit;
      Start_Key : Godot.GString;
      End_Key   : Godot.GString);

   --  Sets the brace pairs to be autocompleted. For each entry in the dictionary, the key is the opening brace
   --  and the value is the closing brace that matches it. A brace is a String made of symbols. See
   --  auto_brace_completion_enabled and auto_brace_completion_highlight_matching.
   procedure Set_Auto_Brace_Completion_Pairs (Self : Godot.CodeEdit.CodeEdit; Pairs : Godot.Dictionary);

   --  Sets the brace pairs to be autocompleted. For each entry in the dictionary, the key is the opening brace
   --  and the value is the closing brace that matches it. A brace is a String made of symbols. See
   --  auto_brace_completion_enabled and auto_brace_completion_highlight_matching.
   function Get_Auto_Brace_Completion_Pairs (Self : Godot.CodeEdit.CodeEdit) return Godot.Dictionary;

   --  Returns true if open key Open_Key exists.
   function Has_Auto_Brace_Completion_Open_Key
     (Self     : Godot.CodeEdit.CodeEdit;
      Open_Key : Godot.GString) return Boolean;

   --  Returns true if close key Close_Key exists.
   function Has_Auto_Brace_Completion_Close_Key
     (Self      : Godot.CodeEdit.CodeEdit;
      Close_Key : Godot.GString) return Boolean;

   --  Gets the matching auto brace close key for Open_Key.
   function Get_Auto_Brace_Completion_Close_Key
     (Self     : Godot.CodeEdit.CodeEdit;
      Open_Key : Godot.GString) return Godot.GString;

   --  If true, breakpoints are drawn in the gutter. This gutter is shared with bookmarks and executing lines.
   --  Clicking the gutter will toggle the breakpoint for the line, see Set_Line_As_Breakpoint.
   procedure Set_Draw_Breakpoints_Gutter (Self : Godot.CodeEdit.CodeEdit; Enable : Boolean);

   --  If true, breakpoints are drawn in the gutter. This gutter is shared with bookmarks and executing lines.
   --  Clicking the gutter will toggle the breakpoint for the line, see Set_Line_As_Breakpoint.
   function Is_Drawing_Breakpoints_Gutter (Self : Godot.CodeEdit.CodeEdit) return Boolean;

   --  If true, bookmarks are drawn in the gutter. This gutter is shared with breakpoints and executing lines.
   --  See Set_Line_As_Bookmarked.
   procedure Set_Draw_Bookmarks_Gutter (Self : Godot.CodeEdit.CodeEdit; Enable : Boolean);

   --  If true, bookmarks are drawn in the gutter. This gutter is shared with breakpoints and executing lines.
   --  See Set_Line_As_Bookmarked.
   function Is_Drawing_Bookmarks_Gutter (Self : Godot.CodeEdit.CodeEdit) return Boolean;

   --  If true, executing lines are marked in the gutter. This gutter is shared with breakpoints and bookmarks.
   --  See Set_Line_As_Executing.
   procedure Set_Draw_Executing_Lines_Gutter (Self : Godot.CodeEdit.CodeEdit; Enable : Boolean);

   --  If true, executing lines are marked in the gutter. This gutter is shared with breakpoints and bookmarks.
   --  See Set_Line_As_Executing.
   function Is_Drawing_Executing_Lines_Gutter (Self : Godot.CodeEdit.CodeEdit) return Boolean;

   --  Sets the given line as a breakpoint. If true and gutters_draw_breakpoints_gutter is true, draws the
   --  breakpoint icon in the gutter for this line. See Get_Breakpointed_Lines and Is_Line_Breakpointed.
   procedure Set_Line_As_Breakpoint
     (Self         : Godot.CodeEdit.CodeEdit;
      Line         : Integer;
      Breakpointed : Boolean);

   --  Returns true if the given line is breakpointed. See Set_Line_As_Breakpoint.
   function Is_Line_Breakpointed (Self : Godot.CodeEdit.CodeEdit; Line : Integer) return Boolean;

   --  Clears all breakpointed lines.
   procedure Clear_Breakpointed_Lines (Self : Godot.CodeEdit.CodeEdit);

   --  Gets all breakpointed lines.
   function Get_Breakpointed_Lines (Self : Godot.CodeEdit.CodeEdit) return Godot.PackedInt32Array;

   --  Sets the given line as bookmarked. If true and gutters_draw_bookmarks is true, draws the bookmark icon in
   --  the gutter for this line. See Get_Bookmarked_Lines and Is_Line_Bookmarked.
   procedure Set_Line_As_Bookmarked
     (Self       : Godot.CodeEdit.CodeEdit;
      Line       : Integer;
      Bookmarked : Boolean);

   --  Returns true if the given line is bookmarked. See Set_Line_As_Bookmarked.
   function Is_Line_Bookmarked (Self : Godot.CodeEdit.CodeEdit; Line : Integer) return Boolean;

   --  Clears all bookmarked lines.
   procedure Clear_Bookmarked_Lines (Self : Godot.CodeEdit.CodeEdit);

   --  Gets all bookmarked lines.
   function Get_Bookmarked_Lines (Self : Godot.CodeEdit.CodeEdit) return Godot.PackedInt32Array;

   --  Sets the given line as executing. If true and gutters_draw_executing_lines is true, draws the
   --  executing_line icon in the gutter for this line. See Get_Executing_Lines and Is_Line_Executing.
   procedure Set_Line_As_Executing
     (Self      : Godot.CodeEdit.CodeEdit;
      Line      : Integer;
      Executing : Boolean);

   --  Returns true if the given line is marked as executing. See Set_Line_As_Executing.
   function Is_Line_Executing (Self : Godot.CodeEdit.CodeEdit; Line : Integer) return Boolean;

   --  Clears all executed lines.
   procedure Clear_Executing_Lines (Self : Godot.CodeEdit.CodeEdit);

   --  Gets all executing lines.
   function Get_Executing_Lines (Self : Godot.CodeEdit.CodeEdit) return Godot.PackedInt32Array;

   --  If true, the line number gutter is drawn. Line numbers start at 1 and are incremented for each line of
   --  text. Clicking and dragging in the line number gutter will select entire lines of text.
   procedure Set_Draw_Line_Numbers (Self : Godot.CodeEdit.CodeEdit; Enable : Boolean);

   --  If true, the line number gutter is drawn. Line numbers start at 1 and are incremented for each line of
   --  text. Clicking and dragging in the line number gutter will select entire lines of text.
   function Is_Draw_Line_Numbers_Enabled (Self : Godot.CodeEdit.CodeEdit) return Boolean;

   --  If true, line numbers drawn in the gutter are zero padded based on the total line count. Requires
   --  gutters_draw_line_numbers to be set to true.
   procedure Set_Line_Numbers_Zero_Padded (Self : Godot.CodeEdit.CodeEdit; Enable : Boolean);

   --  If true, line numbers drawn in the gutter are zero padded based on the total line count. Requires
   --  gutters_draw_line_numbers to be set to true.
   function Is_Line_Numbers_Zero_Padded (Self : Godot.CodeEdit.CodeEdit) return Boolean;

   --  The minimum width in digits reserved for the line number gutter.
   procedure Set_Line_Numbers_Min_Digits (Self : Godot.CodeEdit.CodeEdit; Count : Integer);

   --  The minimum width in digits reserved for the line number gutter.
   function Get_Line_Numbers_Min_Digits (Self : Godot.CodeEdit.CodeEdit) return Integer;

   --  If true, the fold gutter is drawn. In this gutter, the can_fold_code_region icon is drawn for each
   --  foldable line (see Can_Fold_Line) and the folded_code_region icon is drawn for each folded line (see
   --  Is_Line_Folded). These icons can be clicked to toggle the fold state, see Toggle_Foldable_Line.
   --  line_folding must be true to show icons.
   procedure Set_Draw_Fold_Gutter (Self : Godot.CodeEdit.CodeEdit; Enable : Boolean);

   --  If true, the fold gutter is drawn. In this gutter, the can_fold_code_region icon is drawn for each
   --  foldable line (see Can_Fold_Line) and the folded_code_region icon is drawn for each folded line (see
   --  Is_Line_Folded). These icons can be clicked to toggle the fold state, see Toggle_Foldable_Line.
   --  line_folding must be true to show icons.
   function Is_Drawing_Fold_Gutter (Self : Godot.CodeEdit.CodeEdit) return Boolean;

   --  If true, lines can be folded. Otherwise, line folding methods like Fold_Line will not work and
   --  Can_Fold_Line will always return false. See gutters_draw_fold_gutter.
   procedure Set_Line_Folding_Enabled (Self : Godot.CodeEdit.CodeEdit; Enabled : Boolean);

   --  If true, lines can be folded. Otherwise, line folding methods like Fold_Line will not work and
   --  Can_Fold_Line will always return false. See gutters_draw_fold_gutter.
   function Is_Line_Folding_Enabled (Self : Godot.CodeEdit.CodeEdit) return Boolean;

   --  Returns true if the given line is foldable. A line is foldable if it is the start of a valid code region
   --  (see Get_Code_Region_Start_Tag), if it is the start of a comment or string block, or if the next non-empty
   --  line is more indented (see TextEdit.Get_Indent_Level).
   function Can_Fold_Line (Self : Godot.CodeEdit.CodeEdit; Line : Integer) return Boolean;

   --  Folds the given line, if possible (see Can_Fold_Line).
   procedure Fold_Line (Self : Godot.CodeEdit.CodeEdit; Line : Integer);

   --  Unfolds the given line if it is folded or if it is hidden under a folded line.
   procedure Unfold_Line (Self : Godot.CodeEdit.CodeEdit; Line : Integer);

   --  Folds all lines that are possible to be folded (see Can_Fold_Line).
   procedure Fold_All_Lines (Self : Godot.CodeEdit.CodeEdit);

   --  Unfolds all lines that are folded.
   procedure Unfold_All_Lines (Self : Godot.CodeEdit.CodeEdit);

   --  Toggle the folding of the code block at the given line.
   procedure Toggle_Foldable_Line (Self : Godot.CodeEdit.CodeEdit; Line : Integer);

   --  Toggle the folding of the code block on all lines with a caret on them.
   procedure Toggle_Foldable_Lines_At_Carets (Self : Godot.CodeEdit.CodeEdit);

   --  Returns true if the given line is folded. See Fold_Line.
   function Is_Line_Folded (Self : Godot.CodeEdit.CodeEdit; Line : Integer) return Boolean;

   --  Returns all lines that are currently folded.
   --  Godot types: the result is Array[int].
   function Get_Folded_Lines (Self : Godot.CodeEdit.CodeEdit) return Godot.GArray;

   --  Creates a new code region with the selection. At least one single line comment delimiter have to be
   --  defined (see Add_Comment_Delimiter).
   --  A code region is a part of code that is highlighted when folded and can help organize your script.
   --  Code region start and end tags can be customized (see Set_Code_Region_Tags).
   --  Code regions are delimited using start and end tags (respectively region and endregion by default)
   --  preceded by one line comment delimiter. (eg. #region and #endregion)
   procedure Create_Code_Region (Self : Godot.CodeEdit.CodeEdit);

   --  Returns the code region start tag (without comment delimiter).
   function Get_Code_Region_Start_Tag (Self : Godot.CodeEdit.CodeEdit) return Godot.GString;

   --  Returns the code region end tag (without comment delimiter).
   function Get_Code_Region_End_Tag (Self : Godot.CodeEdit.CodeEdit) return Godot.GString;

   --  Sets the code region start and end tags (without comment delimiter).
   procedure Set_Code_Region_Tags
     (Self      : Godot.CodeEdit.CodeEdit;
      Start     : Godot.GString := "region";
      End_Value : Godot.GString := "endregion");

   --  Returns true if the given line is a code region start. See Set_Code_Region_Tags.
   function Is_Line_Code_Region_Start (Self : Godot.CodeEdit.CodeEdit; Line : Integer) return Boolean;

   --  Returns true if the given line is a code region end. See Set_Code_Region_Tags.
   function Is_Line_Code_Region_End (Self : Godot.CodeEdit.CodeEdit; Line : Integer) return Boolean;

   --  Defines a string delimiter from Start_Key to End_Key. Both keys should be symbols, and Start_Key must not
   --  be shared with other delimiters.
   --  If Line_Only is true or End_Key is an empty String, the region does not carry over to the next line.
   procedure Add_String_Delimiter
     (Self      : Godot.CodeEdit.CodeEdit;
      Start_Key : Godot.GString;
      End_Key   : Godot.GString;
      Line_Only : Boolean := False);

   --  Removes the string delimiter with Start_Key.
   procedure Remove_String_Delimiter (Self : Godot.CodeEdit.CodeEdit; Start_Key : Godot.GString);

   --  Returns true if string Start_Key exists.
   function Has_String_Delimiter (Self : Godot.CodeEdit.CodeEdit; Start_Key : Godot.GString) return Boolean;

   --  Sets the string delimiters. All existing string delimiters will be removed.
   --  Godot types: String_Delimiters is Array[String].
   procedure Set_String_Delimiters (Self : Godot.CodeEdit.CodeEdit; String_Delimiters : Godot.GArray);

   --  Removes all string delimiters.
   procedure Clear_String_Delimiters (Self : Godot.CodeEdit.CodeEdit);

   --  Sets the string delimiters. All existing string delimiters will be removed.
   --  Godot types: the result is Array[String].
   function Get_String_Delimiters (Self : Godot.CodeEdit.CodeEdit) return Godot.GArray;

   --  Returns the delimiter index if Line Column is in a string. If Column is not provided, will return the
   --  delimiter index if the entire Line is a string. Otherwise -1.
   function Is_In_String
     (Self   : Godot.CodeEdit.CodeEdit;
      Line   : Integer;
      Column : Integer := -1) return Integer;

   --  Adds a comment delimiter from Start_Key to End_Key. Both keys should be symbols, and Start_Key must not be
   --  shared with other delimiters.
   --  If Line_Only is true or End_Key is an empty String, the region does not carry over to the next line.
   procedure Add_Comment_Delimiter
     (Self      : Godot.CodeEdit.CodeEdit;
      Start_Key : Godot.GString;
      End_Key   : Godot.GString;
      Line_Only : Boolean := False);

   --  Removes the comment delimiter with Start_Key.
   procedure Remove_Comment_Delimiter (Self : Godot.CodeEdit.CodeEdit; Start_Key : Godot.GString);

   --  Returns true if comment Start_Key exists.
   function Has_Comment_Delimiter (Self : Godot.CodeEdit.CodeEdit; Start_Key : Godot.GString) return Boolean;

   --  Sets the comment delimiters. All existing comment delimiters will be removed.
   --  Godot types: Comment_Delimiters is Array[String].
   procedure Set_Comment_Delimiters (Self : Godot.CodeEdit.CodeEdit; Comment_Delimiters : Godot.GArray);

   --  Removes all comment delimiters.
   procedure Clear_Comment_Delimiters (Self : Godot.CodeEdit.CodeEdit);

   --  Sets the comment delimiters. All existing comment delimiters will be removed.
   --  Godot types: the result is Array[String].
   function Get_Comment_Delimiters (Self : Godot.CodeEdit.CodeEdit) return Godot.GArray;

   --  Returns delimiter index if Line Column is in a comment. If Column is not provided, will return delimiter
   --  index if the entire Line is a comment. Otherwise -1.
   function Is_In_Comment
     (Self   : Godot.CodeEdit.CodeEdit;
      Line   : Integer;
      Column : Integer := -1) return Integer;

   --  Gets the start key for a string or comment region index.
   function Get_Delimiter_Start_Key (Self : Godot.CodeEdit.CodeEdit; Delimiter_Index : Integer) return Godot.GString;

   --  Gets the end key for a string or comment region index.
   function Get_Delimiter_End_Key (Self : Godot.CodeEdit.CodeEdit; Delimiter_Index : Integer) return Godot.GString;

   --  If Line Column is in a string or comment, returns the start position of the region. If not or no start
   --  could be found, both Vector2 values will be -1.
   function Get_Delimiter_Start_Position
     (Self   : Godot.CodeEdit.CodeEdit;
      Line   : Integer;
      Column : Integer) return Godot.Vector2;

   --  If Line Column is in a string or comment, returns the end position of the region. If not or no end could
   --  be found, both Vector2 values will be -1.
   function Get_Delimiter_End_Position
     (Self   : Godot.CodeEdit.CodeEdit;
      Line   : Integer;
      Column : Integer) return Godot.Vector2;

   --  Sets the code hint text. Pass an empty string to clear.
   procedure Set_Code_Hint (Self : Godot.CodeEdit.CodeEdit; Code_Hint : Godot.GString);

   --  If true, the code hint will draw below the main caret. If false, the code hint will draw above the main
   --  caret. See Set_Code_Hint.
   procedure Set_Code_Hint_Draw_Below (Self : Godot.CodeEdit.CodeEdit; Draw_Below : Boolean);

   --  Returns the full text with char 0xFFFF at the caret location.
   function Get_Text_For_Code_Completion (Self : Godot.CodeEdit.CodeEdit) return Godot.GString;

   --  Emits code_completion_requested, if Force is true will bypass all checks. Otherwise will check that the
   --  caret is in a word or in front of a prefix. Will ignore the request if all current options are of type
   --  file path, node path, or signal.
   procedure Request_Code_Completion (Self : Godot.CodeEdit.CodeEdit; Force : Boolean := False);

   --  Submits an item to the queue of potential candidates for the autocomplete menu. Call
   --  Update_Code_Completion_Options to update the list.
   --  Location indicates location of the option relative to the location of the code completion query. See
   --  CodeEdit.CodeCompletionLocation for how to set this value.
   --  Note: This list will replace all current candidates.
   procedure Add_Code_Completion_Option
     (Self         : Godot.CodeEdit.CodeEdit;
      Type_Value   : Godot.CodeEdit.CodeCompletionKind;
      Display_Text : Godot.GString;
      Insert_Text  : Godot.GString;
      Text_Color   : Godot.Color := Godot.Color'(1.0, 1.0, 1.0, 1.0);
      Icon         : Godot.Resource.Resource'Class;
      Value        : Godot.Variant := Godot.NIL;
      Location     : Integer := 1024);

   --  Add_Code_Completion_Option with Icon at its default.
   procedure Add_Code_Completion_Option
     (Self         : Godot.CodeEdit.CodeEdit;
      Type_Value   : Godot.CodeEdit.CodeCompletionKind;
      Display_Text : Godot.GString;
      Insert_Text  : Godot.GString;
      Text_Color   : Godot.Color := Godot.Color'(1.0, 1.0, 1.0, 1.0);
      Value        : Godot.Variant := Godot.NIL;
      Location     : Integer := 1024);

   --  Submits all completion options added with Add_Code_Completion_Option. Will try to force the autocomplete
   --  menu to popup, if Force is true.
   --  Note: This will replace all current candidates.
   procedure Update_Code_Completion_Options (Self : Godot.CodeEdit.CodeEdit; Force : Boolean);

   --  Gets all completion options, see Get_Code_Completion_Option for return content.
   --  Godot types: the result is Array[Dictionary].
   function Get_Code_Completion_Options (Self : Godot.CodeEdit.CodeEdit) return Godot.GArray;

   --  Gets the completion option at Index. The return Dictionary has the following key-values:
   --  kind: CodeCompletionKind
   --  display_text: Text that is shown on the autocomplete menu.
   --  insert_text: Text that is to be inserted when this item is selected.
   --  font_color: Color of the text on the autocomplete menu.
   --  icon: Icon to draw on the autocomplete menu.
   --  default_value: Value of the symbol.
   function Get_Code_Completion_Option (Self : Godot.CodeEdit.CodeEdit; Index : Integer) return Godot.Dictionary;

   --  Gets the index of the current selected completion option.
   function Get_Code_Completion_Selected_Index (Self : Godot.CodeEdit.CodeEdit) return Integer;

   --  Sets the current selected completion option.
   procedure Set_Code_Completion_Selected_Index (Self : Godot.CodeEdit.CodeEdit; Index : Integer);

   --  Inserts the selected entry into the text. If Replace is true, any existing text is replaced rather than
   --  merged.
   procedure Confirm_Code_Completion (Self : Godot.CodeEdit.CodeEdit; Replace : Boolean := False);

   --  Cancels the autocomplete menu.
   procedure Cancel_Code_Completion (Self : Godot.CodeEdit.CodeEdit);

   --  If true, the ProjectSettings.input/ui_text_completion_query action requests code completion. To handle it,
   --  see Request_Code_Completion or code_completion_requested.
   procedure Set_Code_Completion_Enabled (Self : Godot.CodeEdit.CodeEdit; Enable : Boolean);

   --  If true, the ProjectSettings.input/ui_text_completion_query action requests code completion. To handle it,
   --  see Request_Code_Completion or code_completion_requested.
   function Is_Code_Completion_Enabled (Self : Godot.CodeEdit.CodeEdit) return Boolean;

   --  Sets prefixes that will trigger code completion.
   --  Godot types: Prefixes is Array[String].
   procedure Set_Code_Completion_Prefixes (Self : Godot.CodeEdit.CodeEdit; Prefixes : Godot.GArray);

   --  Sets prefixes that will trigger code completion.
   --  Godot types: the result is Array[String].
   function Get_Code_Completion_Prefixes (Self : Godot.CodeEdit.CodeEdit) return Godot.GArray;

   --  Draws vertical lines at the provided columns. The first entry is considered a main hard guideline and is
   --  drawn more prominently.
   --  Godot types: Guideline_Columns is Array[int].
   procedure Set_Line_Length_Guidelines (Self : Godot.CodeEdit.CodeEdit; Guideline_Columns : Godot.GArray);

   --  Draws vertical lines at the provided columns. The first entry is considered a main hard guideline and is
   --  drawn more prominently.
   --  Godot types: the result is Array[int].
   function Get_Line_Length_Guidelines (Self : Godot.CodeEdit.CodeEdit) return Godot.GArray;

   --  Set when a validated word from symbol_validate is clicked, the symbol_lookup should be emitted.
   procedure Set_Symbol_Lookup_On_Click_Enabled (Self : Godot.CodeEdit.CodeEdit; Enable : Boolean);

   --  Set when a validated word from symbol_validate is clicked, the symbol_lookup should be emitted.
   function Is_Symbol_Lookup_On_Click_Enabled (Self : Godot.CodeEdit.CodeEdit) return Boolean;

   --  Returns the full text with char 0xFFFF at the cursor location.
   function Get_Text_For_Symbol_Lookup (Self : Godot.CodeEdit.CodeEdit) return Godot.GString;

   --  Returns the full text with char 0xFFFF at the specified location.
   function Get_Text_With_Cursor_Char
     (Self   : Godot.CodeEdit.CodeEdit;
      Line   : Integer;
      Column : Integer) return Godot.GString;

   --  Sets the symbol emitted by symbol_validate as a valid lookup.
   procedure Set_Symbol_Lookup_Word_As_Valid (Self : Godot.CodeEdit.CodeEdit; Valid : Boolean);

   --  If true, the symbol_hovered signal is emitted when hovering over a word.
   procedure Set_Symbol_Tooltip_On_Hover_Enabled (Self : Godot.CodeEdit.CodeEdit; Enable : Boolean);

   --  If true, the symbol_hovered signal is emitted when hovering over a word.
   function Is_Symbol_Tooltip_On_Hover_Enabled (Self : Godot.CodeEdit.CodeEdit) return Boolean;

   --  Moves all lines up that are selected or have a caret on them.
   procedure Move_Lines_Up (Self : Godot.CodeEdit.CodeEdit);

   --  Moves all lines down that are selected or have a caret on them.
   procedure Move_Lines_Down (Self : Godot.CodeEdit.CodeEdit);

   --  Deletes all lines that are selected or have a caret on them.
   procedure Delete_Lines (Self : Godot.CodeEdit.CodeEdit);

   --  Joins all selected lines or lines containing a caret with their next line. Whitespace in between will be
   --  removed. If the next line has content, the Line_Ending will be inserted in between.
   procedure Join_Lines (Self : Godot.CodeEdit.CodeEdit; Line_Ending : Godot.GString := " ");

   --  Duplicates all selected text and duplicates all lines with a caret on them.
   procedure Duplicate_Selection (Self : Godot.CodeEdit.CodeEdit);

   --  Duplicates all lines currently selected with any caret. Duplicates the entire line beneath the current one
   --  no matter where the caret is within the line.
   procedure Duplicate_Lines (Self : Godot.CodeEdit.CodeEdit);

   --  Make Extended, an Ada type derived from CodeEdit, a new Godot class named Name. Give the procedures that
   --  override Godot's virtual methods (Ready => My_Ready'Access...); leave out the others. Instantiate at
   --  library level, and call Register when your library initializes at the Scene level (on the main thread).
   --  Runs_In_Editor: run the class's code in the editor too, as GDScript's @tool does.
   generic
      type Extended is new Godot.CodeEdit.CodeEdit with private;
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
      --  Override this method to define how the selected entry should be inserted. If Replace is true, any
      --  existing text should be replaced.
      Confirm_Code_Completion :
        access procedure
          (Self    : in out Extended;
           Replace : Boolean) := null;
      --  Override this method to define what happens when the user requests code completion. If Force is
      --  true, any checks should be bypassed.
      Request_Code_Completion :
        access procedure
          (Self  : in out Extended;
           Force : Boolean) := null;
      --  Override this method to define what items in Candidates should be displayed.
      --  Both Candidates and the return is an Array of Dictionary, see Get_Code_Completion_Option for
      --  Dictionary content.
      Filter_Code_Completion_Candidates :
        access function
          (Self       : in out Extended;
           Candidates : Godot.GArray)
          return Godot.GArray := null;
      --  Override this method to define what happens when the user types in the provided key Unicode_Char.
      --  (Godot's _handle_unicode_input; in full: Godot.TextEdit.Extension)
      Handle_Unicode_Input :
        access procedure
          (Self         : in out Extended;
           Unicode_Char : Integer;
           Caret_Index  : Integer) := null;
      --  Override this method to define what happens when the user presses the backspace key. (Godot's
      --  _backspace; in full: Godot.TextEdit.Extension)
      Backspace :
        access procedure
          (Self        : in out Extended;
           Caret_Index : Integer) := null;
      --  Override this method to define what happens when the user performs a cut operation. (Godot's _cut;
      --  in full: Godot.TextEdit.Extension)
      Cut :
        access procedure
          (Self        : in out Extended;
           Caret_Index : Integer) := null;
      --  Override this method to define what happens when the user performs a copy operation. (Godot's _copy;
      --  in full: Godot.TextEdit.Extension)
      Copy :
        access procedure
          (Self        : in out Extended;
           Caret_Index : Integer) := null;
      --  Override this method to define what happens when the user performs a paste operation. (Godot's
      --  _paste; in full: Godot.TextEdit.Extension)
      Paste :
        access procedure
          (Self        : in out Extended;
           Caret_Index : Integer) := null;
      --  Override this method to define what happens when the user performs a paste operation with middle
      --  mouse button. (Godot's _paste_primary_clipboard; in full: Godot.TextEdit.Extension)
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
        (Extended, Name, "CodeEdit", Runs_In_Editor, Notification, Is_Abstract, Is_Virtual, Icon, Image,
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

end Godot.CodeEdit;
