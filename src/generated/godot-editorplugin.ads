--  GENERATED from extension_api.json by tools/generate.py. DO NOT EDIT.
--  Regenerate with: make generate

with Godot.Callables;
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

end Godot.EditorPlugin;
