--  GENERATED from extension_api.json by tools/generate.py. DO NOT EDIT.
--  Regenerate with: make generate

with Godot.EditorDock;
with Godot.Global_Scope;
with Godot.Node;
with Godot.Object;
limited with Godot.ConfigFile;
limited with Godot.EditorSyntaxHighlighter;
limited with Godot.InputEvent;
limited with Godot.Script;
limited with Godot.ScriptEditorBase;

package Godot.ScriptEditor is

   type ScriptEditor is new Godot.EditorDock.EditorDock with null record;

   function Get_Current_Editor
     (Self : Godot.ScriptEditor.ScriptEditor) return Godot.ScriptEditorBase.ScriptEditorBase'Class;

   function Get_Open_Script_Editors (Self : Godot.ScriptEditor.ScriptEditor) return Godot.GArray;

   function Get_Breakpoints (Self : Godot.ScriptEditor.ScriptEditor) return Godot.PackedStringArray;

   procedure Register_Syntax_Highlighter
     (Self               : Godot.ScriptEditor.ScriptEditor;
      Syntax_Highlighter : Godot.EditorSyntaxHighlighter.EditorSyntaxHighlighter'Class);

   procedure Unregister_Syntax_Highlighter
     (Self               : Godot.ScriptEditor.ScriptEditor;
      Syntax_Highlighter : Godot.EditorSyntaxHighlighter.EditorSyntaxHighlighter'Class);

   procedure Goto_Line (Self : Godot.ScriptEditor.ScriptEditor; Line_Number : Integer);

   function Get_Current_Script (Self : Godot.ScriptEditor.ScriptEditor) return Godot.Script.Script'Class;

   function Get_Open_Scripts (Self : Godot.ScriptEditor.ScriptEditor) return Godot.GArray;

   procedure Open_Script_Create_Dialog
     (Self      : Godot.ScriptEditor.ScriptEditor;
      Base_Name : Godot.GString;
      Base_Path : Godot.GString);

   procedure Reload_Open_Files (Self : Godot.ScriptEditor.ScriptEditor);

   procedure Goto_Help (Self : Godot.ScriptEditor.ScriptEditor; Topic : Godot.GString);

   procedure Update_Docs_From_Script
     (Self         : Godot.ScriptEditor.ScriptEditor;
      Script_Value : Godot.Script.Script'Class);

   procedure Clear_Docs_From_Script
     (Self         : Godot.ScriptEditor.ScriptEditor;
      Script_Value : Godot.Script.Script'Class);

   function Get_Unsaved_Files (Self : Godot.ScriptEditor.ScriptEditor) return Godot.PackedStringArray;

   procedure Save_All_Scripts (Self : Godot.ScriptEditor.ScriptEditor);

   function Close_File (Self : Godot.ScriptEditor.ScriptEditor; Path : Godot.GString) return Godot.Global_Scope.Error;

   --  Make Extended, an Ada type derived from ScriptEditor, a new Godot class named Name. Give the procedures
   --  that override Godot's virtual methods (Ready => My_Ready'Access...); leave out the others. Instantiate at
   --  library level, and call Register when your library initializes at the Scene level.
   --  Runs_In_Editor: run the class's code in the editor too, as GDScript's @tool does.
   generic
      type Extended is new Godot.ScriptEditor.ScriptEditor with private;
      Name : Standard.String;
      Runs_In_Editor : Boolean := False;
      Update_Layout_And_Slot :
        access procedure
          (Self   : in out Extended;
           Layout : Integer;
           Slot   : Integer) := null;
      Save_Layout_To_Config :
        access procedure
          (Self    : in out Extended;
           Config  : Godot.ConfigFile.ConfigFile'Class;
           Section : Godot.GString) := null;
      Load_Layout_From_Config :
        access procedure
          (Self    : in out Extended;
           Config  : Godot.ConfigFile.ConfigFile'Class;
           Section : Godot.GString) := null;
      Update_Layout :
        access procedure
          (Self   : in out Extended;
           Layout : Integer) := null;
      Get_Allowed_Size_Flags_Horizontal :
        access function
          (Self : in out Extended)
          return Godot.PackedInt32Array := null;
      Get_Allowed_Size_Flags_Vertical :
        access function
          (Self : in out Extended)
          return Godot.PackedInt32Array := null;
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

      --  The Ada object of Item, or null if Item is not an instance of this class.
      function Get (Item : Godot.Wrapper'Class) return access Extended;

   end Extension;

private

   --  Tell the runtime about this class, as the package elaborates.
   procedure Register;

end Godot.ScriptEditor;
