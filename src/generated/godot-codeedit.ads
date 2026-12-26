--  GENERATED from extension_api.json by tools/generate.py. DO NOT EDIT.
--  Regenerate with: make generate

with Godot.Callables;
with Godot.Global_Scope;
with Godot.Node;
with Godot.Object;
with Godot.Signals;
with Godot.TextEdit;
limited with Godot.InputEvent;
limited with Godot.Resource;

package Godot.CodeEdit is

   type CodeEdit is new Godot.TextEdit.TextEdit with null record;

   type CodeCompletionKind is
     (KIND_CLASS,
      KIND_FUNCTION,
      KIND_SIGNAL,
      KIND_VARIABLE,
      KIND_MEMBER,
      KIND_ENUM,
      KIND_CONSTANT,
      KIND_NODE_PATH,
      KIND_FILE_PATH,
      KIND_PLAIN_TEXT,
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
     (LOCATION_LOCAL,
      LOCATION_PARENT_MASK,
      LOCATION_OTHER_USER_CODE,
      LOCATION_OTHER);
   for CodeCompletionLocation use
     (LOCATION_LOCAL => 0,
      LOCATION_PARENT_MASK => 256,
      LOCATION_OTHER_USER_CODE => 512,
      LOCATION_OTHER => 1024);
   for CodeCompletionLocation'Size use 64;

   --  A new CodeEdit, like CodeEdit.new () in GDScript.
   function Create return CodeEdit'Class;

   procedure Set_Indent_Size (Self : Godot.CodeEdit.CodeEdit; Size : Integer);

   function Get_Indent_Size (Self : Godot.CodeEdit.CodeEdit) return Integer;

   procedure Set_Indent_Using_Spaces (Self : Godot.CodeEdit.CodeEdit; Use_Spaces : Boolean);

   function Is_Indent_Using_Spaces (Self : Godot.CodeEdit.CodeEdit) return Boolean;

   procedure Set_Auto_Indent_Enabled (Self : Godot.CodeEdit.CodeEdit; Enable : Boolean);

   function Is_Auto_Indent_Enabled (Self : Godot.CodeEdit.CodeEdit) return Boolean;

   --  Godot types: Prefixes is Array[String].
   procedure Set_Auto_Indent_Prefixes (Self : Godot.CodeEdit.CodeEdit; Prefixes : Godot.GArray);

   --  Godot types: the result is Array[String].
   function Get_Auto_Indent_Prefixes (Self : Godot.CodeEdit.CodeEdit) return Godot.GArray;

   procedure Do_Indent (Self : Godot.CodeEdit.CodeEdit);

   procedure Indent_Lines (Self : Godot.CodeEdit.CodeEdit);

   procedure Unindent_Lines (Self : Godot.CodeEdit.CodeEdit);

   procedure Convert_Indent
     (Self      : Godot.CodeEdit.CodeEdit;
      From_Line : Integer := -1;
      To_Line   : Integer := -1);

   procedure Set_Auto_Brace_Completion_Enabled (Self : Godot.CodeEdit.CodeEdit; Enable : Boolean);

   function Is_Auto_Brace_Completion_Enabled (Self : Godot.CodeEdit.CodeEdit) return Boolean;

   procedure Set_Highlight_Matching_Braces_Enabled (Self : Godot.CodeEdit.CodeEdit; Enable : Boolean);

   function Is_Highlight_Matching_Braces_Enabled (Self : Godot.CodeEdit.CodeEdit) return Boolean;

   procedure Add_Auto_Brace_Completion_Pair
     (Self      : Godot.CodeEdit.CodeEdit;
      Start_Key : Godot.GString;
      End_Key   : Godot.GString);

   procedure Set_Auto_Brace_Completion_Pairs (Self : Godot.CodeEdit.CodeEdit; Pairs : Godot.Dictionary);

   function Get_Auto_Brace_Completion_Pairs (Self : Godot.CodeEdit.CodeEdit) return Godot.Dictionary;

   function Has_Auto_Brace_Completion_Open_Key
     (Self     : Godot.CodeEdit.CodeEdit;
      Open_Key : Godot.GString) return Boolean;

   function Has_Auto_Brace_Completion_Close_Key
     (Self      : Godot.CodeEdit.CodeEdit;
      Close_Key : Godot.GString) return Boolean;

   function Get_Auto_Brace_Completion_Close_Key
     (Self     : Godot.CodeEdit.CodeEdit;
      Open_Key : Godot.GString) return Godot.GString;

   procedure Set_Draw_Breakpoints_Gutter (Self : Godot.CodeEdit.CodeEdit; Enable : Boolean);

   function Is_Drawing_Breakpoints_Gutter (Self : Godot.CodeEdit.CodeEdit) return Boolean;

   procedure Set_Draw_Bookmarks_Gutter (Self : Godot.CodeEdit.CodeEdit; Enable : Boolean);

   function Is_Drawing_Bookmarks_Gutter (Self : Godot.CodeEdit.CodeEdit) return Boolean;

   procedure Set_Draw_Executing_Lines_Gutter (Self : Godot.CodeEdit.CodeEdit; Enable : Boolean);

   function Is_Drawing_Executing_Lines_Gutter (Self : Godot.CodeEdit.CodeEdit) return Boolean;

   procedure Set_Line_As_Breakpoint
     (Self         : Godot.CodeEdit.CodeEdit;
      Line         : Integer;
      Breakpointed : Boolean);

   function Is_Line_Breakpointed (Self : Godot.CodeEdit.CodeEdit; Line : Integer) return Boolean;

   procedure Clear_Breakpointed_Lines (Self : Godot.CodeEdit.CodeEdit);

   function Get_Breakpointed_Lines (Self : Godot.CodeEdit.CodeEdit) return Godot.PackedInt32Array;

   procedure Set_Line_As_Bookmarked
     (Self       : Godot.CodeEdit.CodeEdit;
      Line       : Integer;
      Bookmarked : Boolean);

   function Is_Line_Bookmarked (Self : Godot.CodeEdit.CodeEdit; Line : Integer) return Boolean;

   procedure Clear_Bookmarked_Lines (Self : Godot.CodeEdit.CodeEdit);

   function Get_Bookmarked_Lines (Self : Godot.CodeEdit.CodeEdit) return Godot.PackedInt32Array;

   procedure Set_Line_As_Executing
     (Self      : Godot.CodeEdit.CodeEdit;
      Line      : Integer;
      Executing : Boolean);

   function Is_Line_Executing (Self : Godot.CodeEdit.CodeEdit; Line : Integer) return Boolean;

   procedure Clear_Executing_Lines (Self : Godot.CodeEdit.CodeEdit);

   function Get_Executing_Lines (Self : Godot.CodeEdit.CodeEdit) return Godot.PackedInt32Array;

   procedure Set_Draw_Line_Numbers (Self : Godot.CodeEdit.CodeEdit; Enable : Boolean);

   function Is_Draw_Line_Numbers_Enabled (Self : Godot.CodeEdit.CodeEdit) return Boolean;

   procedure Set_Line_Numbers_Zero_Padded (Self : Godot.CodeEdit.CodeEdit; Enable : Boolean);

   function Is_Line_Numbers_Zero_Padded (Self : Godot.CodeEdit.CodeEdit) return Boolean;

   procedure Set_Line_Numbers_Min_Digits (Self : Godot.CodeEdit.CodeEdit; Count : Integer);

   function Get_Line_Numbers_Min_Digits (Self : Godot.CodeEdit.CodeEdit) return Integer;

   procedure Set_Draw_Fold_Gutter (Self : Godot.CodeEdit.CodeEdit; Enable : Boolean);

   function Is_Drawing_Fold_Gutter (Self : Godot.CodeEdit.CodeEdit) return Boolean;

   procedure Set_Line_Folding_Enabled (Self : Godot.CodeEdit.CodeEdit; Enabled : Boolean);

   function Is_Line_Folding_Enabled (Self : Godot.CodeEdit.CodeEdit) return Boolean;

   function Can_Fold_Line (Self : Godot.CodeEdit.CodeEdit; Line : Integer) return Boolean;

   procedure Fold_Line (Self : Godot.CodeEdit.CodeEdit; Line : Integer);

   procedure Unfold_Line (Self : Godot.CodeEdit.CodeEdit; Line : Integer);

   procedure Fold_All_Lines (Self : Godot.CodeEdit.CodeEdit);

   procedure Unfold_All_Lines (Self : Godot.CodeEdit.CodeEdit);

   procedure Toggle_Foldable_Line (Self : Godot.CodeEdit.CodeEdit; Line : Integer);

   procedure Toggle_Foldable_Lines_At_Carets (Self : Godot.CodeEdit.CodeEdit);

   function Is_Line_Folded (Self : Godot.CodeEdit.CodeEdit; Line : Integer) return Boolean;

   --  Godot types: the result is Array[int].
   function Get_Folded_Lines (Self : Godot.CodeEdit.CodeEdit) return Godot.GArray;

   procedure Create_Code_Region (Self : Godot.CodeEdit.CodeEdit);

   function Get_Code_Region_Start_Tag (Self : Godot.CodeEdit.CodeEdit) return Godot.GString;

   function Get_Code_Region_End_Tag (Self : Godot.CodeEdit.CodeEdit) return Godot.GString;

   procedure Set_Code_Region_Tags
     (Self      : Godot.CodeEdit.CodeEdit;
      Start     : Godot.GString := "region";
      End_Value : Godot.GString := "endregion");

   function Is_Line_Code_Region_Start (Self : Godot.CodeEdit.CodeEdit; Line : Integer) return Boolean;

   function Is_Line_Code_Region_End (Self : Godot.CodeEdit.CodeEdit; Line : Integer) return Boolean;

   procedure Add_String_Delimiter
     (Self      : Godot.CodeEdit.CodeEdit;
      Start_Key : Godot.GString;
      End_Key   : Godot.GString;
      Line_Only : Boolean := False);

   procedure Remove_String_Delimiter (Self : Godot.CodeEdit.CodeEdit; Start_Key : Godot.GString);

   function Has_String_Delimiter (Self : Godot.CodeEdit.CodeEdit; Start_Key : Godot.GString) return Boolean;

   --  Godot types: String_Delimiters is Array[String].
   procedure Set_String_Delimiters (Self : Godot.CodeEdit.CodeEdit; String_Delimiters : Godot.GArray);

   procedure Clear_String_Delimiters (Self : Godot.CodeEdit.CodeEdit);

   --  Godot types: the result is Array[String].
   function Get_String_Delimiters (Self : Godot.CodeEdit.CodeEdit) return Godot.GArray;

   function Is_In_String
     (Self   : Godot.CodeEdit.CodeEdit;
      Line   : Integer;
      Column : Integer := -1) return Integer;

   procedure Add_Comment_Delimiter
     (Self      : Godot.CodeEdit.CodeEdit;
      Start_Key : Godot.GString;
      End_Key   : Godot.GString;
      Line_Only : Boolean := False);

   procedure Remove_Comment_Delimiter (Self : Godot.CodeEdit.CodeEdit; Start_Key : Godot.GString);

   function Has_Comment_Delimiter (Self : Godot.CodeEdit.CodeEdit; Start_Key : Godot.GString) return Boolean;

   --  Godot types: Comment_Delimiters is Array[String].
   procedure Set_Comment_Delimiters (Self : Godot.CodeEdit.CodeEdit; Comment_Delimiters : Godot.GArray);

   procedure Clear_Comment_Delimiters (Self : Godot.CodeEdit.CodeEdit);

   --  Godot types: the result is Array[String].
   function Get_Comment_Delimiters (Self : Godot.CodeEdit.CodeEdit) return Godot.GArray;

   function Is_In_Comment
     (Self   : Godot.CodeEdit.CodeEdit;
      Line   : Integer;
      Column : Integer := -1) return Integer;

   function Get_Delimiter_Start_Key (Self : Godot.CodeEdit.CodeEdit; Delimiter_Index : Integer) return Godot.GString;

   function Get_Delimiter_End_Key (Self : Godot.CodeEdit.CodeEdit; Delimiter_Index : Integer) return Godot.GString;

   function Get_Delimiter_Start_Position
     (Self   : Godot.CodeEdit.CodeEdit;
      Line   : Integer;
      Column : Integer) return Godot.Vector2;

   function Get_Delimiter_End_Position
     (Self   : Godot.CodeEdit.CodeEdit;
      Line   : Integer;
      Column : Integer) return Godot.Vector2;

   procedure Set_Code_Hint (Self : Godot.CodeEdit.CodeEdit; Code_Hint : Godot.GString);

   procedure Set_Code_Hint_Draw_Below (Self : Godot.CodeEdit.CodeEdit; Draw_Below : Boolean);

   function Get_Text_For_Code_Completion (Self : Godot.CodeEdit.CodeEdit) return Godot.GString;

   procedure Request_Code_Completion (Self : Godot.CodeEdit.CodeEdit; Force : Boolean := False);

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

   procedure Update_Code_Completion_Options (Self : Godot.CodeEdit.CodeEdit; Force : Boolean);

   --  Godot types: the result is Array[Dictionary].
   function Get_Code_Completion_Options (Self : Godot.CodeEdit.CodeEdit) return Godot.GArray;

   function Get_Code_Completion_Option (Self : Godot.CodeEdit.CodeEdit; Index : Integer) return Godot.Dictionary;

   function Get_Code_Completion_Selected_Index (Self : Godot.CodeEdit.CodeEdit) return Integer;

   procedure Set_Code_Completion_Selected_Index (Self : Godot.CodeEdit.CodeEdit; Index : Integer);

   procedure Confirm_Code_Completion (Self : Godot.CodeEdit.CodeEdit; Replace : Boolean := False);

   procedure Cancel_Code_Completion (Self : Godot.CodeEdit.CodeEdit);

   procedure Set_Code_Completion_Enabled (Self : Godot.CodeEdit.CodeEdit; Enable : Boolean);

   function Is_Code_Completion_Enabled (Self : Godot.CodeEdit.CodeEdit) return Boolean;

   --  Godot types: Prefixes is Array[String].
   procedure Set_Code_Completion_Prefixes (Self : Godot.CodeEdit.CodeEdit; Prefixes : Godot.GArray);

   --  Godot types: the result is Array[String].
   function Get_Code_Completion_Prefixes (Self : Godot.CodeEdit.CodeEdit) return Godot.GArray;

   --  Godot types: Guideline_Columns is Array[int].
   procedure Set_Line_Length_Guidelines (Self : Godot.CodeEdit.CodeEdit; Guideline_Columns : Godot.GArray);

   --  Godot types: the result is Array[int].
   function Get_Line_Length_Guidelines (Self : Godot.CodeEdit.CodeEdit) return Godot.GArray;

   procedure Set_Symbol_Lookup_On_Click_Enabled (Self : Godot.CodeEdit.CodeEdit; Enable : Boolean);

   function Is_Symbol_Lookup_On_Click_Enabled (Self : Godot.CodeEdit.CodeEdit) return Boolean;

   function Get_Text_For_Symbol_Lookup (Self : Godot.CodeEdit.CodeEdit) return Godot.GString;

   function Get_Text_With_Cursor_Char
     (Self   : Godot.CodeEdit.CodeEdit;
      Line   : Integer;
      Column : Integer) return Godot.GString;

   procedure Set_Symbol_Lookup_Word_As_Valid (Self : Godot.CodeEdit.CodeEdit; Valid : Boolean);

   procedure Set_Symbol_Tooltip_On_Hover_Enabled (Self : Godot.CodeEdit.CodeEdit; Enable : Boolean);

   function Is_Symbol_Tooltip_On_Hover_Enabled (Self : Godot.CodeEdit.CodeEdit) return Boolean;

   procedure Move_Lines_Up (Self : Godot.CodeEdit.CodeEdit);

   procedure Move_Lines_Down (Self : Godot.CodeEdit.CodeEdit);

   procedure Delete_Lines (Self : Godot.CodeEdit.CodeEdit);

   procedure Join_Lines (Self : Godot.CodeEdit.CodeEdit; Line_Ending : Godot.GString := " ");

   procedure Duplicate_Selection (Self : Godot.CodeEdit.CodeEdit);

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
      Confirm_Code_Completion :
        access procedure
          (Self    : in out Extended;
           Replace : Boolean) := null;
      Request_Code_Completion :
        access procedure
          (Self  : in out Extended;
           Force : Boolean) := null;
      Filter_Code_Completion_Candidates :
        access function
          (Self       : in out Extended;
           Candidates : Godot.GArray)
          return Godot.GArray := null;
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

end Godot.CodeEdit;
