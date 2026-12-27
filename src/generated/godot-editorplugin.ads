--  GENERATED from extension_api.json by tools/generate.py. DO NOT EDIT.
--  Regenerate with: make generate

with Godot.Callables;
with Godot.Classes;
with Godot.Global_Scope;
with Godot.Node;
with Godot.Object;
with Godot.Properties;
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

   --  Used by the editor to extend its functionality.
   --
   --  Plugins are used by the editor to extend functionality. The most common types of plugins are those which
   --  edit a given node or resource type, import plugins and export plugins. See also EditorScript to add
   --  functions to the editor.
   --  Note: Some names in this class contain "left" or "right" (e.g. DOCK_SLOT_LEFT_UL). These APIs assume
   --  left-to-right layout, and would be backwards when using right-to-left layout. These names are kept for
   --  compatibility reasons.
   type EditorPlugin is new Godot.Node.Node with null record;

   type CustomControlContainer is
      --  Main editor toolbar, next to play buttons.
     (CONTAINER_TOOLBAR,
      --  The toolbar that appears when 3D editor is active.
      CONTAINER_SPATIAL_EDITOR_MENU,
      --  Left sidebar of the 3D editor.
      CONTAINER_SPATIAL_EDITOR_SIDE_LEFT,
      --  Right sidebar of the 3D editor.
      CONTAINER_SPATIAL_EDITOR_SIDE_RIGHT,
      --  Bottom panel of the 3D editor.
      CONTAINER_SPATIAL_EDITOR_BOTTOM,
      --  The toolbar that appears when 2D editor is active.
      CONTAINER_CANVAS_EDITOR_MENU,
      --  Left sidebar of the 2D editor.
      CONTAINER_CANVAS_EDITOR_SIDE_LEFT,
      --  Right sidebar of the 2D editor.
      CONTAINER_CANVAS_EDITOR_SIDE_RIGHT,
      --  Bottom panel of the 2D editor.
      CONTAINER_CANVAS_EDITOR_BOTTOM,
      --  Bottom section of the inspector.
      CONTAINER_INSPECTOR_BOTTOM,
      --  Tab of Project Settings dialog, to the left of other tabs.
      CONTAINER_PROJECT_SETTING_TAB_LEFT,
      --  Tab of Project Settings dialog, to the right of other tabs.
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
      --  The dock is closed.
     (DOCK_SLOT_NONE,
      --  Dock slot, left side, upper-left (empty in default layout).
      DOCK_SLOT_LEFT_UL,
      --  Dock slot, left side, bottom-left (empty in default layout).
      DOCK_SLOT_LEFT_BL,
      --  Dock slot, left side, upper-right (in default layout includes Scene and Import docks).
      DOCK_SLOT_LEFT_UR,
      --  Dock slot, left side, bottom-right (in default layout includes FileSystem dock).
      DOCK_SLOT_LEFT_BR,
      --  Dock slot, right side, upper-left (in default layout includes Inspector, Node, and History docks).
      DOCK_SLOT_RIGHT_UL,
      --  Dock slot, right side, bottom-left (empty in default layout).
      DOCK_SLOT_RIGHT_BL,
      --  Dock slot, right side, upper-right (empty in default layout).
      DOCK_SLOT_RIGHT_UR,
      --  Dock slot, right side, bottom-right (empty in default layout).
      DOCK_SLOT_RIGHT_BR,
      --  Bottom panel.
      DOCK_SLOT_BOTTOM,
      --  Represents the size of the DockSlot enum.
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
      --  Forwards the InputEvent to other EditorPlugins.
     (AFTER_GUI_INPUT_PASS,
      --  Prevents the InputEvent from reaching other Editor classes.
      AFTER_GUI_INPUT_STOP,
      --  Pass the InputEvent to other editor plugins except the main Node3D one. This can be used to prevent
      --  node selection changes and work with sub-gizmos instead.
      AFTER_GUI_INPUT_CUSTOM);
   for AfterGUIInput use
     (AFTER_GUI_INPUT_PASS => 0,
      AFTER_GUI_INPUT_STOP => 1,
      AFTER_GUI_INPUT_CUSTOM => 2);
   for AfterGUIInput'Size use 64;

   --  A new EditorPlugin, like EditorPlugin.new () in GDScript.
   function Create return EditorPlugin'Class;

   --  Adds a new dock.
   --  When your plugin is deactivated, make sure to remove your custom dock with Remove_Dock and free it with
   --  Node.Queue_Free.
   procedure Add_Dock (Self : Godot.EditorPlugin.EditorPlugin; Dock : Godot.EditorDock.EditorDock'Class);

   --  Removes Dock from the available docks. You should manually call Node.Queue_Free to free it.
   procedure Remove_Dock (Self : Godot.EditorPlugin.EditorPlugin; Dock : Godot.EditorDock.EditorDock'Class);

   --  Adds a custom control to a container in the editor UI.
   --  Please remember that you have to manage the visibility of your custom controls yourself (and likely hide
   --  it after adding it).
   --  When your plugin is deactivated, make sure to remove your custom control with
   --  Remove_Control_From_Container and free it with Node.Queue_Free.
   procedure Add_Control_To_Container
     (Self          : Godot.EditorPlugin.EditorPlugin;
      Container     : Godot.EditorPlugin.CustomControlContainer;
      Control_Value : Godot.Control.Control'Class);

   --  Removes the control from the specified container. You have to manually Node.Queue_Free the control.
   procedure Remove_Control_From_Container
     (Self          : Godot.EditorPlugin.EditorPlugin;
      Container     : Godot.EditorPlugin.CustomControlContainer;
      Control_Value : Godot.Control.Control'Class);

   --  Adds a custom menu item to Project > Tools named Name. When clicked, the provided Callable will be called.
   procedure Add_Tool_Menu_Item
     (Self           : Godot.EditorPlugin.EditorPlugin;
      Name           : Godot.GString;
      Callable_Value : Godot.Callable);

   --  Adds a custom PopupMenu submenu under Project > Tools > Name. Use Remove_Tool_Menu_Item on plugin clean up
   --  to remove the menu.
   procedure Add_Tool_Submenu_Item
     (Self    : Godot.EditorPlugin.EditorPlugin;
      Name    : Godot.GString;
      Submenu : Godot.PopupMenu.PopupMenu'Class);

   --  Removes a menu Name from Project > Tools.
   procedure Remove_Tool_Menu_Item (Self : Godot.EditorPlugin.EditorPlugin; Name : Godot.GString);

   --  Returns the PopupMenu under Scene > Export As....
   function Get_Export_As_Menu (Self : Godot.EditorPlugin.EditorPlugin) return Godot.PopupMenu.PopupMenu'Class;

   --  Adds a custom type, which will appear in the list of nodes or resources.
   --  When a given node or resource is selected, the base type will be instantiated (e.g. "Node3D", "Control",
   --  "Resource"), then the script will be loaded and set to this object.
   --  Note: The base type is the base engine class which this type's class hierarchy inherits, not any custom
   --  type parent classes.
   --  You can use the virtual method Handles to check if your custom object is being edited by checking the
   --  script or using the is keyword.
   --  During run-time, this will be a simple object with a script so this function does not need to be called
   --  then.
   --  Note: Custom types added this way are not true classes. They are just a helper to create a node with
   --  specific script.
   procedure Add_Custom_Type
     (Self         : Godot.EditorPlugin.EditorPlugin;
      Type_Value   : Godot.GString;
      Base         : Godot.GString;
      Script_Value : Godot.Script.Script'Class;
      Icon         : Godot.Texture2D.Texture2D'Class);

   --  Removes a custom type added by Add_Custom_Type.
   procedure Remove_Custom_Type (Self : Godot.EditorPlugin.EditorPlugin; Type_Value : Godot.GString);

   --  Adds the control to a specific dock slot.
   --  If the dock is repositioned and as long as the plugin is active, the editor will save the dock position on
   --  further sessions.
   --  When your plugin is deactivated, make sure to remove your custom control with Remove_Control_From_Docks
   --  and free it with Node.Queue_Free.
   --  Optionally, you can specify a shortcut parameter. When pressed, this shortcut will open and focus the
   --  dock.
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

   --  Removes the control from the dock. You have to manually Node.Queue_Free the control.
   procedure Remove_Control_From_Docks
     (Self          : Godot.EditorPlugin.EditorPlugin;
      Control_Value : Godot.Control.Control'Class);

   --  Sets the tab icon for the given control in a dock slot. Setting to null removes the icon.
   procedure Set_Dock_Tab_Icon
     (Self          : Godot.EditorPlugin.EditorPlugin;
      Control_Value : Godot.Control.Control'Class;
      Icon          : Godot.Texture2D.Texture2D'Class);

   --  Adds a control to the bottom panel (together with Output, Debug, Animation, etc.). Returns a reference to
   --  a button that is outside the scene tree. It's up to you to hide/show the button when needed. When your
   --  plugin is deactivated, make sure to remove your custom control with Remove_Control_From_Bottom_Panel and
   --  free it with Node.Queue_Free.
   --  Shortcut is a shortcut that, when activated, will toggle the bottom panel's visibility. The shortcut
   --  object is only set when this control is added to the bottom panel.
   --  Note: See the default editor bottom panel shortcuts in the Editor Settings for inspiration. By convention,
   --  they all use the Alt modifier.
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

   --  Removes the control from the bottom panel. You have to manually Node.Queue_Free the control.
   procedure Remove_Control_From_Bottom_Panel
     (Self          : Godot.EditorPlugin.EditorPlugin;
      Control_Value : Godot.Control.Control'Class);

   --  Adds a script at Path to the Autoload list as Name.
   procedure Add_Autoload_Singleton
     (Self : Godot.EditorPlugin.EditorPlugin;
      Name : Godot.GString;
      Path : Godot.GString);

   --  Removes an Autoload Name from the list.
   procedure Remove_Autoload_Singleton (Self : Godot.EditorPlugin.EditorPlugin; Name : Godot.GString);

   --  Updates the overlays of the 2D and 3D editor viewport. Causes methods Forward_Canvas_Draw_Over_Viewport,
   --  Forward_Canvas_Force_Draw_Over_Viewport, Forward_3d_Draw_Over_Viewport and
   --  Forward_3d_Force_Draw_Over_Viewport to be called.
   function Update_Overlays (Self : Godot.EditorPlugin.EditorPlugin) return Integer;

   --  Makes a specific item in the bottom panel visible.
   procedure Make_Bottom_Panel_Item_Visible
     (Self : Godot.EditorPlugin.EditorPlugin;
      Item : Godot.Control.Control'Class);

   --  Minimizes the bottom panel.
   procedure Hide_Bottom_Panel (Self : Godot.EditorPlugin.EditorPlugin);

   --  Gets the undo/redo object. Most actions in the editor can be undoable, so use this object to make sure
   --  this happens when it's worth it.
   function Get_Undo_Redo
     (Self : Godot.EditorPlugin.EditorPlugin) return Godot.EditorUndoRedoManager.EditorUndoRedoManager'Class;

   --  Hooks a callback into the undo/redo action creation when a property is modified in the inspector. This
   --  allows, for example, to save other properties that may be lost when a given property is modified.
   --  The callback should have 4 arguments: Object undo_redo, Object modified_object, String property and
   --  Variant new_value. They are, respectively, the UndoRedo object used by the inspector, the currently
   --  modified object, the name of the modified property and the new value the property is about to take.
   procedure Add_Undo_Redo_Inspector_Hook_Callback
     (Self           : Godot.EditorPlugin.EditorPlugin;
      Callable_Value : Godot.Callable);

   --  Removes a callback previously added by Add_Undo_Redo_Inspector_Hook_Callback.
   procedure Remove_Undo_Redo_Inspector_Hook_Callback
     (Self           : Godot.EditorPlugin.EditorPlugin;
      Callable_Value : Godot.Callable);

   --  Queue save the project's editor layout.
   procedure Queue_Save_Layout (Self : Godot.EditorPlugin.EditorPlugin);

   --  Registers a custom translation parser plugin for extracting translatable strings from custom files.
   procedure Add_Translation_Parser_Plugin
     (Self   : Godot.EditorPlugin.EditorPlugin;
      Parser : Godot.EditorTranslationParserPlugin.EditorTranslationParserPlugin'Class);

   --  Removes a custom translation parser plugin registered by Add_Translation_Parser_Plugin.
   procedure Remove_Translation_Parser_Plugin
     (Self   : Godot.EditorPlugin.EditorPlugin;
      Parser : Godot.EditorTranslationParserPlugin.EditorTranslationParserPlugin'Class);

   --  Registers a new EditorImportPlugin. Import plugins are used to import custom and unsupported assets as a
   --  custom Resource type.
   --  If First_Priority is true, the new import plugin is inserted first in the list and takes precedence over
   --  pre-existing plugins.
   --  Note: If you want to import custom 3D asset formats use Add_Scene_Format_Importer_Plugin instead.
   --  See Add_Inspector_Plugin for an example of how to register a plugin.
   procedure Add_Import_Plugin
     (Self           : Godot.EditorPlugin.EditorPlugin;
      Importer       : Godot.EditorImportPlugin.EditorImportPlugin'Class;
      First_Priority : Boolean := False);

   --  Removes an import plugin registered by Add_Import_Plugin.
   procedure Remove_Import_Plugin
     (Self     : Godot.EditorPlugin.EditorPlugin;
      Importer : Godot.EditorImportPlugin.EditorImportPlugin'Class);

   --  Registers a new EditorExportPlugin. Export plugins are used to perform tasks when the project is being
   --  exported.
   --  See Add_Inspector_Plugin for an example of how to register a plugin.
   procedure Add_Export_Plugin
     (Self   : Godot.EditorPlugin.EditorPlugin;
      Plugin : Godot.EditorExportPlugin.EditorExportPlugin'Class);

   --  Removes an export plugin registered by Add_Export_Plugin.
   procedure Remove_Export_Plugin
     (Self   : Godot.EditorPlugin.EditorPlugin;
      Plugin : Godot.EditorExportPlugin.EditorExportPlugin'Class);

   --  Registers a new EditorExportPlatform. Export platforms provides functionality of exporting to the specific
   --  platform.
   procedure Add_Export_Platform
     (Self     : Godot.EditorPlugin.EditorPlugin;
      Platform : Godot.EditorExportPlatform.EditorExportPlatform'Class);

   --  Removes an export platform registered by Add_Export_Platform.
   procedure Remove_Export_Platform
     (Self     : Godot.EditorPlugin.EditorPlugin;
      Platform : Godot.EditorExportPlatform.EditorExportPlatform'Class);

   --  Registers a new EditorInspectorPlugin. Inspector plugins are used to extend EditorInspector and provide
   --  custom configuration tools for your object's properties.
   --  Note: Always use Remove_Inspector_Plugin to remove the registered EditorInspectorPlugin when your
   --  EditorPlugin is disabled to prevent leaks and an unexpected behavior.
   --
   --    const MyInspectorPlugin = preload("res://addons/your_addon/path/to/your/script.gd")
   --    var inspector_plugin = MyInspectorPlugin.new()
   --
   --    func _enter_tree():
   --        add_inspector_plugin(inspector_plugin)
   --
   --    func _exit_tree():
   --        remove_inspector_plugin(inspector_plugin)
   procedure Add_Inspector_Plugin
     (Self   : Godot.EditorPlugin.EditorPlugin;
      Plugin : Godot.EditorInspectorPlugin.EditorInspectorPlugin'Class);

   --  Removes an inspector plugin registered by Add_Inspector_Plugin.
   procedure Remove_Inspector_Plugin
     (Self   : Godot.EditorPlugin.EditorPlugin;
      Plugin : Godot.EditorInspectorPlugin.EditorInspectorPlugin'Class);

   --  Registers a new EditorResourceConversionPlugin. Resource conversion plugins are used to add custom
   --  resource converters to the editor inspector.
   --  See EditorResourceConversionPlugin for an example of how to create a resource conversion plugin.
   procedure Add_Resource_Conversion_Plugin
     (Self   : Godot.EditorPlugin.EditorPlugin;
      Plugin : Godot.EditorResourceConversionPlugin.EditorResourceConversionPlugin'Class);

   --  Removes a resource conversion plugin registered by Add_Resource_Conversion_Plugin.
   procedure Remove_Resource_Conversion_Plugin
     (Self   : Godot.EditorPlugin.EditorPlugin;
      Plugin : Godot.EditorResourceConversionPlugin.EditorResourceConversionPlugin'Class);

   --  Use this method if you always want to receive inputs from 3D view screen inside Forward_3d_Gui_Input. It
   --  might be especially usable if your plugin will want to use raycast in the scene.
   procedure Set_Input_Event_Forwarding_Always_Enabled (Self : Godot.EditorPlugin.EditorPlugin);

   --  Enables calling of Forward_Canvas_Force_Draw_Over_Viewport for the 2D editor and
   --  Forward_3d_Force_Draw_Over_Viewport for the 3D editor when their viewports are updated. You need to call
   --  this method only once and it will work permanently for this plugin.
   procedure Set_Force_Draw_Over_Forwarding_Enabled (Self : Godot.EditorPlugin.EditorPlugin);

   --  Adds a plugin to the context menu. Slot is the context menu where the plugin will be added.
   --  Note: A plugin instance can belong only to a single context menu slot.
   procedure Add_Context_Menu_Plugin
     (Self   : Godot.EditorPlugin.EditorPlugin;
      Slot   : Godot.EditorContextMenuPlugin.ContextMenuSlot;
      Plugin : Godot.EditorContextMenuPlugin.EditorContextMenuPlugin'Class);

   --  Removes the specified context menu plugin.
   procedure Remove_Context_Menu_Plugin
     (Self   : Godot.EditorPlugin.EditorPlugin;
      Plugin : Godot.EditorContextMenuPlugin.EditorContextMenuPlugin'Class);

   --  Registers a new EditorNode3DGizmoPlugin. Gizmo plugins are used to add custom gizmos to the 3D preview
   --  viewport for a Node3D.
   --  See Add_Inspector_Plugin for an example of how to register a plugin.
   procedure Add_Node_3d_Gizmo_Plugin
     (Self   : Godot.EditorPlugin.EditorPlugin;
      Plugin : Godot.EditorNode3DGizmoPlugin.EditorNode3DGizmoPlugin'Class);

   --  Removes a gizmo plugin registered by Add_Node_3d_Gizmo_Plugin.
   procedure Remove_Node_3d_Gizmo_Plugin
     (Self   : Godot.EditorPlugin.EditorPlugin;
      Plugin : Godot.EditorNode3DGizmoPlugin.EditorNode3DGizmoPlugin'Class);

   --  Registers a new EditorSceneFormatImporter. Scene importers are used to import custom 3D asset formats as
   --  scenes.
   --  If First_Priority is true, the new import plugin is inserted first in the list and takes precedence over
   --  pre-existing plugins.
   procedure Add_Scene_Format_Importer_Plugin
     (Self                  : Godot.EditorPlugin.EditorPlugin;
      Scene_Format_Importer : Godot.EditorSceneFormatImporter.EditorSceneFormatImporter'Class;
      First_Priority        : Boolean := False);

   --  Removes a scene format importer registered by Add_Scene_Format_Importer_Plugin.
   procedure Remove_Scene_Format_Importer_Plugin
     (Self                  : Godot.EditorPlugin.EditorPlugin;
      Scene_Format_Importer : Godot.EditorSceneFormatImporter.EditorSceneFormatImporter'Class);

   --  Add an EditorScenePostImportPlugin. These plugins allow customizing the import process of 3D assets by
   --  adding new options to the import dialogs.
   --  If First_Priority is true, the new import plugin is inserted first in the list and takes precedence over
   --  pre-existing plugins.
   procedure Add_Scene_Post_Import_Plugin
     (Self                : Godot.EditorPlugin.EditorPlugin;
      Scene_Import_Plugin : Godot.EditorScenePostImportPlugin.EditorScenePostImportPlugin'Class;
      First_Priority      : Boolean := False);

   --  Remove the EditorScenePostImportPlugin, added with Add_Scene_Post_Import_Plugin.
   procedure Remove_Scene_Post_Import_Plugin
     (Self                : Godot.EditorPlugin.EditorPlugin;
      Scene_Import_Plugin : Godot.EditorScenePostImportPlugin.EditorScenePostImportPlugin'Class);

   --  Returns the EditorInterface singleton instance.
   function Get_Editor_Interface
     (Self : Godot.EditorPlugin.EditorPlugin) return Godot.EditorInterface.EditorInterface'Class;

   --  Gets the Editor's dialog used for making scripts.
   --  Note: Users can configure it before use.
   --  Warning: Removing and freeing this node will render a part of the editor useless and may cause a crash.
   function Get_Script_Create_Dialog
     (Self : Godot.EditorPlugin.EditorPlugin) return Godot.ScriptCreateDialog.ScriptCreateDialog'Class;

   --  Adds a Script as debugger plugin to the Debugger. The script must extend EditorDebuggerPlugin.
   procedure Add_Debugger_Plugin
     (Self   : Godot.EditorPlugin.EditorPlugin;
      Script : Godot.EditorDebuggerPlugin.EditorDebuggerPlugin'Class);

   --  Removes the debugger plugin with given script from the Debugger.
   procedure Remove_Debugger_Plugin
     (Self   : Godot.EditorPlugin.EditorPlugin;
      Script : Godot.EditorDebuggerPlugin.EditorDebuggerPlugin'Class);

   --  Provide the version of the plugin declared in the plugin.cfg config file.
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
      --  Called when there is a root node in the current edited scene, Handles is implemented, and an
      --  InputEvent happens in the 2D viewport. If this method returns true, Event is intercepted by this
      --  EditorPlugin, otherwise Event is forwarded to other Editor classes.
      --
      --    # Prevents the InputEvent from reaching other Editor classes.
      --    func _forward_canvas_gui_input(event):
      --        return true
      --
      --  This method must return false in order to forward the InputEvent to other Editor classes.
      --
      --    # Consumes InputEventMouseMotion and forwards other InputEvent types.
      --    func _forward_canvas_gui_input(event):
      --        if (event is InputEventMouseMotion):
      --            return true
      --        return false
      Forward_Canvas_Gui_Input :
        access function
          (Self  : in out Extended;
           Event : Godot.InputEvent.InputEvent'Class)
          return Boolean := null;
      --  Called by the engine when the 2D editor's viewport is updated. Viewport_Control is an overlay on top
      --  of the viewport and it can be used for drawing. You can update the viewport manually by calling
      --  Update_Overlays.
      --
      --    func _forward_canvas_draw_over_viewport(overlay):
      --        # Draw a circle at the cursor's position.
      --        overlay.draw_circle(overlay.get_local_mouse_position(), 64, Color.WHITE)
      --
      --    func _forward_canvas_gui_input(event):
      --        if event is InputEventMouseMotion:
      --            # Redraw the viewport when the cursor is moved.
      --            update_overlays()
      --            return true
      --        return false
      Forward_Canvas_Draw_Over_Viewport :
        access procedure
          (Self             : in out Extended;
           Viewport_Control : Godot.Control.Control'Class) := null;
      --  This method is the same as Forward_Canvas_Draw_Over_Viewport, except it draws on top of everything.
      --  Useful when you need an extra layer that shows over anything else.
      --  You need to enable calling of this method by using Set_Force_Draw_Over_Forwarding_Enabled.
      Forward_Canvas_Force_Draw_Over_Viewport :
        access procedure
          (Self             : in out Extended;
           Viewport_Control : Godot.Control.Control'Class) := null;
      --  Called when there is a root node in the current edited scene, Handles is implemented, and an
      --  InputEvent happens in the 3D viewport. The return value decides whether the InputEvent is consumed
      --  or forwarded to other EditorPlugins. See AfterGUIInput for options.
      --
      --    # Prevents the InputEvent from reaching other Editor classes.
      --    func _forward_3d_gui_input(camera, event):
      --        return EditorPlugin.AFTER_GUI_INPUT_STOP
      --
      --  This method must return AFTER_GUI_INPUT_PASS in order to forward the InputEvent to other Editor
      --  classes.
      --
      --    # Consumes InputEventMouseMotion and forwards other InputEvent types.
      --    func _forward_3d_gui_input(camera, event):
      --        return EditorPlugin.AFTER_GUI_INPUT_STOP if event is InputEventMouseMotion else EditorPlugin.AFTER_GUI_I
      --  NPUT_PASS
      Forward_3d_Gui_Input :
        access function
          (Self            : in out Extended;
           Viewport_Camera : Godot.Camera3D.Camera3D'Class;
           Event           : Godot.InputEvent.InputEvent'Class)
          return Integer := null;
      --  Called by the engine when the 3D editor's viewport is updated. Viewport_Control is an overlay on top
      --  of the viewport and it can be used for drawing. You can update the viewport manually by calling
      --  Update_Overlays.
      --
      --    func _forward_3d_draw_over_viewport(overlay):
      --        # Draw a circle at the cursor's position.
      --        overlay.draw_circle(overlay.get_local_mouse_position(), 64, Color.WHITE)
      --
      --    func _forward_3d_gui_input(camera, event):
      --        if event is InputEventMouseMotion:
      --            # Redraw the viewport when the cursor is moved.
      --            update_overlays()
      --            return EditorPlugin.AFTER_GUI_INPUT_STOP
      --        return EditorPlugin.AFTER_GUI_INPUT_PASS
      Forward_3d_Draw_Over_Viewport :
        access procedure
          (Self             : in out Extended;
           Viewport_Control : Godot.Control.Control'Class) := null;
      --  This method is the same as Forward_3d_Draw_Over_Viewport, except it draws on top of everything.
      --  Useful when you need an extra layer that shows over anything else.
      --  You need to enable calling of this method by using Set_Force_Draw_Over_Forwarding_Enabled.
      Forward_3d_Force_Draw_Over_Viewport :
        access procedure
          (Self             : in out Extended;
           Viewport_Control : Godot.Control.Control'Class) := null;
      --  Override this method in your plugin to provide the name of the plugin when displayed in the Godot
      --  editor.
      --  For main screen plugins, this appears at the top of the screen, to the right of the "2D", "3D",
      --  "Script", "Game", and "Asset Store" buttons.
      --  Note: Main screen plugins should instead use EditorDock.title of a main screen dock.
      Get_Plugin_Name :
        access function
          (Self : in out Extended)
          return Godot.GString := null;
      --  Override this method in your plugin to return a Texture2D in order to give it an icon.
      --  For main screen plugins, this appears at the top of the screen, to the right of the "2D", "3D",
      --  "Script", "Game", and "Asset Store" buttons.
      --  Ideally, the plugin icon should be white with a transparent background and 16x16 pixels in size.
      --
      --    func _get_plugin_icon():
      --        # You can use a custom icon:
      --        return preload("res://addons/my_plugin/my_plugin_icon.svg")
      --        # Or use a built-in icon:
      --        return EditorInterface.get_editor_theme().get_icon("Node", "EditorIcons")
      Get_Plugin_Icon :
        access function
          (Self : in out Extended)
          return Godot.Texture2D.Texture2D'Class := null;
      --  Return true if this is a main screen editor plugin (it goes in the workspace selector together with
      --  2D, 3D, Script, Game, and Asset Store).
      --  You can add a main screen dock by using EditorDock with EditorDock.DOCK_LAYOUT_MAIN_SCREEN as
      --  available layout.
      Has_Main_Screen :
        access function
          (Self : in out Extended)
          return Boolean := null;
      --  This function will be called when the editor is requested to become visible. It is used for plugins
      --  that edit a specific object type.
      --  Remember that you have to manage the visibility of all your editor controls manually.
      Make_Visible :
        access procedure
          (Self    : in out Extended;
           Visible : Boolean) := null;
      --  This function is used for plugins that edit specific object types (nodes or resources). It requests
      --  the editor to edit the given object.
      --  Object can be null if the plugin was editing an object, but there is no longer any selected object
      --  handled by this plugin. It can be used to cleanup editing state.
      Edit :
        access procedure
          (Self         : in out Extended;
           Object_Value : Godot.Object.Object'Class) := null;
      --  Implement this function if your plugin edits a specific type of object (Resource or Node). If you
      --  return true, then you will get the functions Edit and Make_Visible called when the editor requests
      --  them. If you have declared the methods Forward_Canvas_Gui_Input and Forward_3d_Gui_Input these will
      --  be called too.
      --  Note: Each plugin should handle only one type of objects at a time. If a plugin handles more types
      --  of objects and they are edited at the same time, it will result in errors.
      Handles :
        access function
          (Self         : in out Extended;
           Object_Value : Godot.Object.Object'Class)
          return Boolean := null;
      --  Override this method to provide a state data you want to be saved, like view position, grid
      --  settings, folding, etc. This is used when saving the scene (so state is kept when opening it again)
      --  and for switching tabs (so state can be restored when the tab returns). This data is automatically
      --  saved for each scene in an editstate file in the editor metadata folder. If you want to store global
      --  (scene-independent) editor data for your plugin, you can use Get_Window_Layout instead.
      --  Use Set_State to restore your saved state.
      --  Note: This method should not be used to save important settings that should persist with the
      --  project.
      --  Note: You must implement Get_Plugin_Name for the state to be stored and restored correctly.
      --
      --    func _get_state():
      --        var state = { "zoom": zoom, "preferred_color": my_color }
      --        return state
      Get_State :
        access function
          (Self : in out Extended)
          return Godot.Dictionary := null;
      --  Restore the state saved by Get_State. This method is called when the current scene tab is changed in
      --  the editor.
      --  Note: Your plugin must implement Get_Plugin_Name, otherwise it will not be recognized and this
      --  method will not be called.
      --
      --    func _set_state(data):
      --        zoom = data.get("zoom", 1.0)
      --        preferred_color = data.get("my_color", Color.WHITE)
      Set_State :
        access procedure
          (Self  : in out Extended;
           State : Godot.Dictionary) := null;
      --  Clear all the state and reset the object being edited to zero. This ensures your plugin does not
      --  keep editing a currently existing node, or a node from the wrong scene.
      Clear :
        access procedure
          (Self : in out Extended) := null;
      --  Override this method to provide a custom message that lists unsaved changes. The editor will call
      --  this method when exiting or when closing a scene, and display the returned string in a confirmation
      --  dialog. Return empty string if the plugin has no unsaved changes.
      --  When closing a scene, For_Scene is the path to the scene being closed. You can use it to handle
      --  built-in resources in that scene.
      --  If the user confirms saving, Save_External_Data will be called, before closing the editor.
      --
      --    func _get_unsaved_status(for_scene):
      --        if not unsaved:
      --            return ""
      --
      --        if for_scene.is_empty():
      --            return "Save changes in MyCustomPlugin before closing?"
      --        else:
      --            return "Scene %s has changes from MyCustomPlugin. Save before closing?" % for_scene.get_file()
      --
      --    func _save_external_data():
      --        unsaved = false
      --
      --  If the plugin has no scene-specific changes, you can ignore the calls when closing scenes:
      --
      --    func _get_unsaved_status(for_scene):
      --        if not for_scene.is_empty():
      --            return ""
      Get_Unsaved_Status :
        access function
          (Self      : in out Extended;
           For_Scene : Godot.GString)
          return Godot.GString := null;
      --  This method is called after the editor saves the project or when it's closed. It asks the plugin to
      --  save edited external scenes/resources.
      Save_External_Data :
        access procedure
          (Self : in out Extended) := null;
      --  This method is called when the editor is about to save the project, switch to another tab, etc. It
      --  asks the plugin to apply any pending state changes to ensure consistency.
      --  This is used, for example, in shader editors to let the plugin know that it must apply the shader
      --  code being written by the user to the object.
      Apply_Changes :
        access procedure
          (Self : in out Extended) := null;
      --  This is for editors that edit script-based objects. You can return a list of breakpoints in the
      --  format (script:line), for example: res://path_to_script.gd:25.
      Get_Breakpoints :
        access function
          (Self : in out Extended)
          return Godot.PackedStringArray := null;
      --  Restore the plugin GUI layout and data saved by Get_Window_Layout. This method is called for every
      --  plugin on editor startup. Use the provided Configuration file to read your saved data.
      --
      --    func _set_window_layout(configuration):
      --        $Window.position = configuration.get_value("MyPlugin", "window_position", Vector2())
      --        $Icon.modulate = configuration.get_value("MyPlugin", "icon_color", Color.WHITE)
      Set_Window_Layout :
        access procedure
          (Self          : in out Extended;
           Configuration : Godot.ConfigFile.ConfigFile'Class) := null;
      --  Override this method to provide the GUI layout of the plugin or any other data you want to be
      --  stored. This is used to save the project's editor layout when Queue_Save_Layout is called or the
      --  editor layout was changed (for example changing the position of a dock). The data is stored in the
      --  editor_layout.cfg file in the editor metadata directory.
      --  Use Set_Window_Layout to restore your saved layout.
      --
      --    func _get_window_layout(configuration):
      --        configuration.set_value("MyPlugin", "window_position", $Window.position)
      --        configuration.set_value("MyPlugin", "icon_color", $Icon.modulate)
      Get_Window_Layout :
        access procedure
          (Self          : in out Extended;
           Configuration : Godot.ConfigFile.ConfigFile'Class) := null;
      --  This method is called when the editor is about to run the project. The plugin can then perform
      --  required operations before the project runs.
      --  This method must return a boolean. If this method returns false, the project will not run. The run
      --  is aborted immediately, so this also prevents all other plugins' Build methods from running.
      Build :
        access function
          (Self : in out Extended)
          return Boolean := null;
      --  This function is called when an individual scene is about to be played in the editor. Args is a list
      --  of command line arguments that will be passed to the new Godot instance, which will be replaced by
      --  the list returned by this function.
      --
      --    func _run_scene(scene, args):
      --        args.append("--an-extra-argument")
      --        return args
      --
      --  Note: Text that is printed in this method will not be visible in the editor's Output panel unless
      --  EditorSettings.run/output/always_clear_output_on_play is false.
      Run_Scene :
        access function
          (Self  : in out Extended;
           Scene : Godot.GString;
           Args  : Godot.PackedStringArray)
          return Godot.PackedStringArray := null;
      --  Called by the engine when the user enables the EditorPlugin in the Plugin tab of the project
      --  settings window.
      Enable_Plugin :
        access procedure
          (Self : in out Extended) := null;
      --  Called by the engine when the user disables the EditorPlugin in the Plugin tab of the project
      --  settings window.
      Disable_Plugin :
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
        (Extended, Name, "EditorPlugin", Runs_In_Editor, Notification, Is_Abstract, Is_Virtual, Icon, Image,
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

end Godot.EditorPlugin;
