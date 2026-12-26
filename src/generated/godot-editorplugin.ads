--  GENERATED from extension_api.json by tools/generate.py. DO NOT EDIT.
--  Regenerate with: make generate

with Godot.Callables;
with Godot.Classes;
with Godot.Global_Scope;
with Godot.Node;
with Godot.Object;
with Godot.Signals;
limited with Godot.Button;
limited with Godot.Camera3D;
limited with Godot.ConfigFile;
limited with Godot.Control;
limited with Godot.EditorContextMenuPlugin;
limited with Godot.EditorDebuggerPlugin;
limited with Godot.EditorDock;
limited with Godot.EditorExportPlatform;
limited with Godot.EditorExportPlugin;
limited with Godot.EditorImportPlugin;
limited with Godot.EditorInspectorPlugin;
limited with Godot.EditorInterface;
limited with Godot.EditorNode3DGizmoPlugin;
limited with Godot.EditorResourceConversionPlugin;
limited with Godot.EditorSceneFormatImporter;
limited with Godot.EditorScenePostImportPlugin;
limited with Godot.EditorTranslationParserPlugin;
limited with Godot.EditorUndoRedoManager;
limited with Godot.InputEvent;
limited with Godot.PopupMenu;
limited with Godot.Script;
limited with Godot.ScriptCreateDialog;
limited with Godot.Shortcut;
limited with Godot.Texture2D;

package Godot.EditorPlugin is

   type EditorPlugin is new Godot.Node.Node with null record;

   type CustomControlContainer is
     (CONTAINER_TOOLBAR,
      CONTAINER_SPATIAL_EDITOR_MENU,
      CONTAINER_SPATIAL_EDITOR_SIDE_LEFT,
      CONTAINER_SPATIAL_EDITOR_SIDE_RIGHT,
      CONTAINER_SPATIAL_EDITOR_BOTTOM,
      CONTAINER_CANVAS_EDITOR_MENU,
      CONTAINER_CANVAS_EDITOR_SIDE_LEFT,
      CONTAINER_CANVAS_EDITOR_SIDE_RIGHT,
      CONTAINER_CANVAS_EDITOR_BOTTOM,
      CONTAINER_INSPECTOR_BOTTOM,
      CONTAINER_PROJECT_SETTING_TAB_LEFT,
      CONTAINER_PROJECT_SETTING_TAB_RIGHT);
   for CustomControlContainer use
     (CONTAINER_TOOLBAR => 0,
      CONTAINER_SPATIAL_EDITOR_MENU => 1,
      CONTAINER_SPATIAL_EDITOR_SIDE_LEFT => 2,
      CONTAINER_SPATIAL_EDITOR_SIDE_RIGHT => 3,
      CONTAINER_SPATIAL_EDITOR_BOTTOM => 4,
      CONTAINER_CANVAS_EDITOR_MENU => 5,
      CONTAINER_CANVAS_EDITOR_SIDE_LEFT => 6,
      CONTAINER_CANVAS_EDITOR_SIDE_RIGHT => 7,
      CONTAINER_CANVAS_EDITOR_BOTTOM => 8,
      CONTAINER_INSPECTOR_BOTTOM => 9,
      CONTAINER_PROJECT_SETTING_TAB_LEFT => 10,
      CONTAINER_PROJECT_SETTING_TAB_RIGHT => 11);
   for CustomControlContainer'Size use 64;

   type DockSlot is
     (DOCK_SLOT_NONE,
      DOCK_SLOT_LEFT_UL,
      DOCK_SLOT_LEFT_BL,
      DOCK_SLOT_LEFT_UR,
      DOCK_SLOT_LEFT_BR,
      DOCK_SLOT_RIGHT_UL,
      DOCK_SLOT_RIGHT_BL,
      DOCK_SLOT_RIGHT_UR,
      DOCK_SLOT_RIGHT_BR,
      DOCK_SLOT_BOTTOM,
      DOCK_SLOT_MAX);
   for DockSlot use
     (DOCK_SLOT_NONE => -1,
      DOCK_SLOT_LEFT_UL => 0,
      DOCK_SLOT_LEFT_BL => 1,
      DOCK_SLOT_LEFT_UR => 2,
      DOCK_SLOT_LEFT_BR => 3,
      DOCK_SLOT_RIGHT_UL => 4,
      DOCK_SLOT_RIGHT_BL => 5,
      DOCK_SLOT_RIGHT_UR => 6,
      DOCK_SLOT_RIGHT_BR => 7,
      DOCK_SLOT_BOTTOM => 8,
      DOCK_SLOT_MAX => 9);
   for DockSlot'Size use 64;

   type AfterGUIInput is
     (AFTER_GUI_INPUT_PASS,
      AFTER_GUI_INPUT_STOP,
      AFTER_GUI_INPUT_CUSTOM);
   for AfterGUIInput use
     (AFTER_GUI_INPUT_PASS => 0,
      AFTER_GUI_INPUT_STOP => 1,
      AFTER_GUI_INPUT_CUSTOM => 2);
   for AfterGUIInput'Size use 64;

   --  A new EditorPlugin, like EditorPlugin.new () in GDScript.
   function Create return EditorPlugin'Class;

   procedure Add_Dock (Self : Godot.EditorPlugin.EditorPlugin; Dock : Godot.EditorDock.EditorDock'Class);

   procedure Remove_Dock (Self : Godot.EditorPlugin.EditorPlugin; Dock : Godot.EditorDock.EditorDock'Class);

   procedure Add_Control_To_Container
     (Self          : Godot.EditorPlugin.EditorPlugin;
      Container     : Godot.EditorPlugin.CustomControlContainer;
      Control_Value : Godot.Control.Control'Class);

   procedure Remove_Control_From_Container
     (Self          : Godot.EditorPlugin.EditorPlugin;
      Container     : Godot.EditorPlugin.CustomControlContainer;
      Control_Value : Godot.Control.Control'Class);

   procedure Add_Tool_Menu_Item
     (Self           : Godot.EditorPlugin.EditorPlugin;
      Name           : Godot.GString;
      Callable_Value : Godot.Callable);

   procedure Add_Tool_Submenu_Item
     (Self    : Godot.EditorPlugin.EditorPlugin;
      Name    : Godot.GString;
      Submenu : Godot.PopupMenu.PopupMenu'Class);

   procedure Remove_Tool_Menu_Item (Self : Godot.EditorPlugin.EditorPlugin; Name : Godot.GString);

   function Get_Export_As_Menu (Self : Godot.EditorPlugin.EditorPlugin) return Godot.PopupMenu.PopupMenu'Class;

   procedure Add_Custom_Type
     (Self         : Godot.EditorPlugin.EditorPlugin;
      Type_Value   : Godot.GString;
      Base         : Godot.GString;
      Script_Value : Godot.Script.Script'Class;
      Icon         : Godot.Texture2D.Texture2D'Class);

   procedure Remove_Custom_Type (Self : Godot.EditorPlugin.EditorPlugin; Type_Value : Godot.GString);

   procedure Add_Control_To_Dock
     (Self           : Godot.EditorPlugin.EditorPlugin;
      Slot           : Godot.EditorPlugin.DockSlot;
      Control_Value  : Godot.Control.Control'Class;
      Shortcut_Value : Godot.Shortcut.Shortcut'Class);

   --  Add_Control_To_Dock with Shortcut_Value at its default.
   procedure Add_Control_To_Dock
     (Self          : Godot.EditorPlugin.EditorPlugin;
      Slot          : Godot.EditorPlugin.DockSlot;
      Control_Value : Godot.Control.Control'Class);

   procedure Remove_Control_From_Docks
     (Self          : Godot.EditorPlugin.EditorPlugin;
      Control_Value : Godot.Control.Control'Class);

   procedure Set_Dock_Tab_Icon
     (Self          : Godot.EditorPlugin.EditorPlugin;
      Control_Value : Godot.Control.Control'Class;
      Icon          : Godot.Texture2D.Texture2D'Class);

   function Add_Control_To_Bottom_Panel
     (Self           : Godot.EditorPlugin.EditorPlugin;
      Control_Value  : Godot.Control.Control'Class;
      Title          : Godot.GString;
      Shortcut_Value : Godot.Shortcut.Shortcut'Class) return Godot.Button.Button'Class;

   --  Add_Control_To_Bottom_Panel with Shortcut_Value at its default.
   function Add_Control_To_Bottom_Panel
     (Self          : Godot.EditorPlugin.EditorPlugin;
      Control_Value : Godot.Control.Control'Class;
      Title         : Godot.GString) return Godot.Button.Button'Class;

   procedure Remove_Control_From_Bottom_Panel
     (Self          : Godot.EditorPlugin.EditorPlugin;
      Control_Value : Godot.Control.Control'Class);

   procedure Add_Autoload_Singleton
     (Self : Godot.EditorPlugin.EditorPlugin;
      Name : Godot.GString;
      Path : Godot.GString);

   procedure Remove_Autoload_Singleton (Self : Godot.EditorPlugin.EditorPlugin; Name : Godot.GString);

   function Update_Overlays (Self : Godot.EditorPlugin.EditorPlugin) return Integer;

   procedure Make_Bottom_Panel_Item_Visible
     (Self : Godot.EditorPlugin.EditorPlugin;
      Item : Godot.Control.Control'Class);

   procedure Hide_Bottom_Panel (Self : Godot.EditorPlugin.EditorPlugin);

   function Get_Undo_Redo
     (Self : Godot.EditorPlugin.EditorPlugin) return Godot.EditorUndoRedoManager.EditorUndoRedoManager'Class;

   procedure Add_Undo_Redo_Inspector_Hook_Callback
     (Self           : Godot.EditorPlugin.EditorPlugin;
      Callable_Value : Godot.Callable);

   procedure Remove_Undo_Redo_Inspector_Hook_Callback
     (Self           : Godot.EditorPlugin.EditorPlugin;
      Callable_Value : Godot.Callable);

   procedure Queue_Save_Layout (Self : Godot.EditorPlugin.EditorPlugin);

   procedure Add_Translation_Parser_Plugin
     (Self   : Godot.EditorPlugin.EditorPlugin;
      Parser : Godot.EditorTranslationParserPlugin.EditorTranslationParserPlugin'Class);

   procedure Remove_Translation_Parser_Plugin
     (Self   : Godot.EditorPlugin.EditorPlugin;
      Parser : Godot.EditorTranslationParserPlugin.EditorTranslationParserPlugin'Class);

   procedure Add_Import_Plugin
     (Self           : Godot.EditorPlugin.EditorPlugin;
      Importer       : Godot.EditorImportPlugin.EditorImportPlugin'Class;
      First_Priority : Boolean := False);

   procedure Remove_Import_Plugin
     (Self     : Godot.EditorPlugin.EditorPlugin;
      Importer : Godot.EditorImportPlugin.EditorImportPlugin'Class);

   procedure Add_Export_Plugin
     (Self   : Godot.EditorPlugin.EditorPlugin;
      Plugin : Godot.EditorExportPlugin.EditorExportPlugin'Class);

   procedure Remove_Export_Plugin
     (Self   : Godot.EditorPlugin.EditorPlugin;
      Plugin : Godot.EditorExportPlugin.EditorExportPlugin'Class);

   procedure Add_Export_Platform
     (Self     : Godot.EditorPlugin.EditorPlugin;
      Platform : Godot.EditorExportPlatform.EditorExportPlatform'Class);

   procedure Remove_Export_Platform
     (Self     : Godot.EditorPlugin.EditorPlugin;
      Platform : Godot.EditorExportPlatform.EditorExportPlatform'Class);

   procedure Add_Inspector_Plugin
     (Self   : Godot.EditorPlugin.EditorPlugin;
      Plugin : Godot.EditorInspectorPlugin.EditorInspectorPlugin'Class);

   procedure Remove_Inspector_Plugin
     (Self   : Godot.EditorPlugin.EditorPlugin;
      Plugin : Godot.EditorInspectorPlugin.EditorInspectorPlugin'Class);

   procedure Add_Resource_Conversion_Plugin
     (Self   : Godot.EditorPlugin.EditorPlugin;
      Plugin : Godot.EditorResourceConversionPlugin.EditorResourceConversionPlugin'Class);

   procedure Remove_Resource_Conversion_Plugin
     (Self   : Godot.EditorPlugin.EditorPlugin;
      Plugin : Godot.EditorResourceConversionPlugin.EditorResourceConversionPlugin'Class);

   procedure Set_Input_Event_Forwarding_Always_Enabled (Self : Godot.EditorPlugin.EditorPlugin);

   procedure Set_Force_Draw_Over_Forwarding_Enabled (Self : Godot.EditorPlugin.EditorPlugin);

   procedure Add_Context_Menu_Plugin
     (Self   : Godot.EditorPlugin.EditorPlugin;
      Slot   : Godot.EditorContextMenuPlugin.ContextMenuSlot;
      Plugin : Godot.EditorContextMenuPlugin.EditorContextMenuPlugin'Class);

   procedure Remove_Context_Menu_Plugin
     (Self   : Godot.EditorPlugin.EditorPlugin;
      Plugin : Godot.EditorContextMenuPlugin.EditorContextMenuPlugin'Class);

   procedure Add_Node_3d_Gizmo_Plugin
     (Self   : Godot.EditorPlugin.EditorPlugin;
      Plugin : Godot.EditorNode3DGizmoPlugin.EditorNode3DGizmoPlugin'Class);

   procedure Remove_Node_3d_Gizmo_Plugin
     (Self   : Godot.EditorPlugin.EditorPlugin;
      Plugin : Godot.EditorNode3DGizmoPlugin.EditorNode3DGizmoPlugin'Class);

   procedure Add_Scene_Format_Importer_Plugin
     (Self                  : Godot.EditorPlugin.EditorPlugin;
      Scene_Format_Importer : Godot.EditorSceneFormatImporter.EditorSceneFormatImporter'Class;
      First_Priority        : Boolean := False);

   procedure Remove_Scene_Format_Importer_Plugin
     (Self                  : Godot.EditorPlugin.EditorPlugin;
      Scene_Format_Importer : Godot.EditorSceneFormatImporter.EditorSceneFormatImporter'Class);

   procedure Add_Scene_Post_Import_Plugin
     (Self                : Godot.EditorPlugin.EditorPlugin;
      Scene_Import_Plugin : Godot.EditorScenePostImportPlugin.EditorScenePostImportPlugin'Class;
      First_Priority      : Boolean := False);

   procedure Remove_Scene_Post_Import_Plugin
     (Self                : Godot.EditorPlugin.EditorPlugin;
      Scene_Import_Plugin : Godot.EditorScenePostImportPlugin.EditorScenePostImportPlugin'Class);

   function Get_Editor_Interface
     (Self : Godot.EditorPlugin.EditorPlugin) return Godot.EditorInterface.EditorInterface'Class;

   function Get_Script_Create_Dialog
     (Self : Godot.EditorPlugin.EditorPlugin) return Godot.ScriptCreateDialog.ScriptCreateDialog'Class;

   procedure Add_Debugger_Plugin
     (Self   : Godot.EditorPlugin.EditorPlugin;
      Script : Godot.EditorDebuggerPlugin.EditorDebuggerPlugin'Class);

   procedure Remove_Debugger_Plugin
     (Self   : Godot.EditorPlugin.EditorPlugin;
      Script : Godot.EditorDebuggerPlugin.EditorDebuggerPlugin'Class);

   function Get_Plugin_Version (Self : Godot.EditorPlugin.EditorPlugin) return Godot.GString;

   --  Make Extended, an Ada type derived from EditorPlugin, a new Godot class named Name. Give the procedures
   --  that override Godot's virtual methods (Ready => My_Ready'Access...); leave out the others. Instantiate at
   --  library level, and call Register when your library initializes at the Scene level (on the main thread).
   --  Runs_In_Editor: run the class's code in the editor too, as GDScript's @tool does.
   generic
      type Extended is new Godot.EditorPlugin.EditorPlugin with private;
      Name : Standard.String;
      Runs_In_Editor : Boolean := False;
      --  Every notification the object receives, as _notification in GDScript: What is one of the
      --  NOTIFICATION_ constants of this class and its ancestors, such as NOTIFICATION_READY.
      Notification : access procedure (Self : in out Extended; What : Integer) := null;
      Forward_Canvas_Gui_Input :
        access function
          (Self  : in out Extended;
           Event : Godot.InputEvent.InputEvent'Class)
          return Boolean := null;
      Forward_Canvas_Draw_Over_Viewport :
        access procedure
          (Self             : in out Extended;
           Viewport_Control : Godot.Control.Control'Class) := null;
      Forward_Canvas_Force_Draw_Over_Viewport :
        access procedure
          (Self             : in out Extended;
           Viewport_Control : Godot.Control.Control'Class) := null;
      Forward_3d_Gui_Input :
        access function
          (Self            : in out Extended;
           Viewport_Camera : Godot.Camera3D.Camera3D'Class;
           Event           : Godot.InputEvent.InputEvent'Class)
          return Integer := null;
      Forward_3d_Draw_Over_Viewport :
        access procedure
          (Self             : in out Extended;
           Viewport_Control : Godot.Control.Control'Class) := null;
      Forward_3d_Force_Draw_Over_Viewport :
        access procedure
          (Self             : in out Extended;
           Viewport_Control : Godot.Control.Control'Class) := null;
      Get_Plugin_Name :
        access function
          (Self : in out Extended)
          return Godot.GString := null;
      Get_Plugin_Icon :
        access function
          (Self : in out Extended)
          return Godot.Texture2D.Texture2D'Class := null;
      Has_Main_Screen :
        access function
          (Self : in out Extended)
          return Boolean := null;
      Make_Visible :
        access procedure
          (Self    : in out Extended;
           Visible : Boolean) := null;
      Edit :
        access procedure
          (Self         : in out Extended;
           Object_Value : Godot.Object.Object'Class) := null;
      Handles :
        access function
          (Self         : in out Extended;
           Object_Value : Godot.Object.Object'Class)
          return Boolean := null;
      Get_State :
        access function
          (Self : in out Extended)
          return Godot.Dictionary := null;
      Set_State :
        access procedure
          (Self  : in out Extended;
           State : Godot.Dictionary) := null;
      Clear :
        access procedure
          (Self : in out Extended) := null;
      Get_Unsaved_Status :
        access function
          (Self      : in out Extended;
           For_Scene : Godot.GString)
          return Godot.GString := null;
      Save_External_Data :
        access procedure
          (Self : in out Extended) := null;
      Apply_Changes :
        access procedure
          (Self : in out Extended) := null;
      Get_Breakpoints :
        access function
          (Self : in out Extended)
          return Godot.PackedStringArray := null;
      Set_Window_Layout :
        access procedure
          (Self          : in out Extended;
           Configuration : Godot.ConfigFile.ConfigFile'Class) := null;
      Get_Window_Layout :
        access procedure
          (Self          : in out Extended;
           Configuration : Godot.ConfigFile.ConfigFile'Class) := null;
      Build :
        access function
          (Self : in out Extended)
          return Boolean := null;
      Run_Scene :
        access function
          (Self  : in out Extended;
           Scene : Godot.GString;
           Args  : Godot.PackedStringArray)
          return Godot.PackedStringArray := null;
      Enable_Plugin :
        access procedure
          (Self : in out Extended) := null;
      Disable_Plugin :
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

      package Shared is new Godot.Classes (Extended, Name, "EditorPlugin", Runs_In_Editor, Notification);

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
      generic package Property renames Shared.Property;
      generic package Read_Only_Property renames Shared.Read_Only_Property;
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

   end Extension;

private

   --  Tell the runtime about this class, as the package elaborates.
   procedure Register;

end Godot.EditorPlugin;
