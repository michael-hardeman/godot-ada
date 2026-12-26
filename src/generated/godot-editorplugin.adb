--  GENERATED from extension_api.json by tools/generate.py. DO NOT EDIT.
--  Regenerate with: make generate

with Godot.Button;
with Godot.Camera3D;
with Godot.ConfigFile;
with Godot.Control;
with Godot.EditorContextMenuPlugin;
with Godot.EditorDebuggerPlugin;
with Godot.EditorDock;
with Godot.EditorExportPlatform;
with Godot.EditorExportPlugin;
with Godot.EditorImportPlugin;
with Godot.EditorInspectorPlugin;
with Godot.EditorInterface;
with Godot.EditorNode3DGizmoPlugin;
with Godot.EditorResourceConversionPlugin;
with Godot.EditorSceneFormatImporter;
with Godot.EditorScenePostImportPlugin;
with Godot.EditorTranslationParserPlugin;
with Godot.EditorUndoRedoManager;
with Godot.InputEvent;
with Godot.PopupMenu;
with Godot.Runtime;
with Godot.Script;
with Godot.ScriptCreateDialog;
with Godot.Shortcut;
with Godot.Texture2D;
with Godot.Virtuals;
with Interfaces;
with System;
with Ada.Unchecked_Deallocation;
with System.Address_To_Access_Conversions;
with Godot.Registry;
with Godot.Virtuals.EditorPlugin;
with Godot.Virtuals.Node;

package body Godot.EditorPlugin is

   pragma Warnings (Off, "use clause for type*");
   use type Interfaces.Integer_64;
   use type Interfaces.Unsigned_8;
   pragma Warnings (On, "use clause for type*");

   function Make (Handle : System.Address; Counted : Boolean) return Godot.Wrapper'Class is
   begin
      return Result : Godot.EditorPlugin.EditorPlugin do
         Godot.Wrapper (Result).Handle := Handle;
         Godot.Wrapper (Result).Counted := Counted;
      end return;
   end Make;

   function Create return EditorPlugin'Class is
   begin
      return EditorPlugin'Class (Runtime.Construct_Object ("EditorPlugin", EditorPlugin'Tag));
   end Create;

   Add_Dock_Bind : Runtime.Method_Cache;

   procedure Add_Dock (Self : Godot.EditorPlugin.EditorPlugin; Dock : Godot.EditorDock.EditorDock'Class) is
      Dock_Argument : aliased constant System.Address := Godot.Handle (Dock);
   begin
      Runtime.Call (Add_Dock_Bind, "EditorPlugin", "add_dock", 158651717, Runtime.Not_Null (Godot.Handle (Self)),
         [Dock_Argument'Address], System.Null_Address);
   end Add_Dock;

   Remove_Dock_Bind : Runtime.Method_Cache;

   procedure Remove_Dock (Self : Godot.EditorPlugin.EditorPlugin; Dock : Godot.EditorDock.EditorDock'Class) is
      Dock_Argument : aliased constant System.Address := Godot.Handle (Dock);
   begin
      Runtime.Call (Remove_Dock_Bind, "EditorPlugin", "remove_dock", 158651717,
         Runtime.Not_Null (Godot.Handle (Self)), [Dock_Argument'Address], System.Null_Address);
   end Remove_Dock;

   Add_Control_To_Container_Bind : Runtime.Method_Cache;

   procedure Add_Control_To_Container
     (Self          : Godot.EditorPlugin.EditorPlugin;
      Container     : Godot.EditorPlugin.CustomControlContainer;
      Control_Value : Godot.Control.Control'Class) is
      Container_Argument : aliased constant Interfaces.Integer_64 :=
        Godot.EditorPlugin.CustomControlContainer'Enum_Rep (Container);
      Control_Value_Argument : aliased constant System.Address := Godot.Handle (Control_Value);
   begin
      Runtime.Call (Add_Control_To_Container_Bind, "EditorPlugin", "add_control_to_container", 3092750152,
         Runtime.Not_Null (Godot.Handle (Self)), [Container_Argument'Address, Control_Value_Argument'Address],
         System.Null_Address);
   end Add_Control_To_Container;

   Remove_Control_From_Container_Bind : Runtime.Method_Cache;

   procedure Remove_Control_From_Container
     (Self          : Godot.EditorPlugin.EditorPlugin;
      Container     : Godot.EditorPlugin.CustomControlContainer;
      Control_Value : Godot.Control.Control'Class) is
      Container_Argument : aliased constant Interfaces.Integer_64 :=
        Godot.EditorPlugin.CustomControlContainer'Enum_Rep (Container);
      Control_Value_Argument : aliased constant System.Address := Godot.Handle (Control_Value);
   begin
      Runtime.Call (Remove_Control_From_Container_Bind, "EditorPlugin", "remove_control_from_container", 3092750152,
         Runtime.Not_Null (Godot.Handle (Self)), [Container_Argument'Address, Control_Value_Argument'Address],
         System.Null_Address);
   end Remove_Control_From_Container;

   Add_Tool_Menu_Item_Bind : Runtime.Method_Cache;

   procedure Add_Tool_Menu_Item
     (Self           : Godot.EditorPlugin.EditorPlugin;
      Name           : Godot.GString;
      Callable_Value : Godot.Callable) is
   begin
      Runtime.Call (Add_Tool_Menu_Item_Bind, "EditorPlugin", "add_tool_menu_item", 2137474292,
         Runtime.Not_Null (Godot.Handle (Self)), [Name.Value.Native'Address, Callable_Value.Value.Native'Address],
         System.Null_Address);
   end Add_Tool_Menu_Item;

   Add_Tool_Submenu_Item_Bind : Runtime.Method_Cache;

   procedure Add_Tool_Submenu_Item
     (Self    : Godot.EditorPlugin.EditorPlugin;
      Name    : Godot.GString;
      Submenu : Godot.PopupMenu.PopupMenu'Class) is
      Submenu_Argument : aliased constant System.Address := Godot.Handle (Submenu);
   begin
      Runtime.Call (Add_Tool_Submenu_Item_Bind, "EditorPlugin", "add_tool_submenu_item", 1019428915,
         Runtime.Not_Null (Godot.Handle (Self)), [Name.Value.Native'Address, Submenu_Argument'Address],
         System.Null_Address);
   end Add_Tool_Submenu_Item;

   Remove_Tool_Menu_Item_Bind : Runtime.Method_Cache;

   procedure Remove_Tool_Menu_Item (Self : Godot.EditorPlugin.EditorPlugin; Name : Godot.GString) is
   begin
      Runtime.Call (Remove_Tool_Menu_Item_Bind, "EditorPlugin", "remove_tool_menu_item", 83702148,
         Runtime.Not_Null (Godot.Handle (Self)), [Name.Value.Native'Address], System.Null_Address);
   end Remove_Tool_Menu_Item;

   Get_Export_As_Menu_Bind : Runtime.Method_Cache;

   function Get_Export_As_Menu (Self : Godot.EditorPlugin.EditorPlugin) return Godot.PopupMenu.PopupMenu'Class is
      Result : aliased System.Address := System.Null_Address;
   begin
      Runtime.Call (Get_Export_As_Menu_Bind, "EditorPlugin", "get_export_as_menu", 1775878644,
         Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, Result'Address);
      return Godot.PopupMenu.PopupMenu'Class (Runtime.Wrap (Result, Godot.PopupMenu.PopupMenu'Tag, Owned => False));
   end Get_Export_As_Menu;

   Add_Custom_Type_Bind : Runtime.Method_Cache;

   procedure Add_Custom_Type
     (Self         : Godot.EditorPlugin.EditorPlugin;
      Type_Value   : Godot.GString;
      Base         : Godot.GString;
      Script_Value : Godot.Script.Script'Class;
      Icon         : Godot.Texture2D.Texture2D'Class) is
      Script_Value_Argument : aliased constant System.Address := Godot.Handle (Script_Value);
      Icon_Argument : aliased constant System.Address := Godot.Handle (Icon);
   begin
      Runtime.Call (Add_Custom_Type_Bind, "EditorPlugin", "add_custom_type", 1986814599,
         Runtime.Not_Null (Godot.Handle (Self)), [Type_Value.Value.Native'Address, Base.Value.Native'Address,
         Script_Value_Argument'Address, Icon_Argument'Address], System.Null_Address);
   end Add_Custom_Type;

   Remove_Custom_Type_Bind : Runtime.Method_Cache;

   procedure Remove_Custom_Type (Self : Godot.EditorPlugin.EditorPlugin; Type_Value : Godot.GString) is
   begin
      Runtime.Call (Remove_Custom_Type_Bind, "EditorPlugin", "remove_custom_type", 83702148,
         Runtime.Not_Null (Godot.Handle (Self)), [Type_Value.Value.Native'Address], System.Null_Address);
   end Remove_Custom_Type;

   Add_Control_To_Dock_Bind : Runtime.Method_Cache;

   procedure Add_Control_To_Dock
     (Self           : Godot.EditorPlugin.EditorPlugin;
      Slot           : Godot.EditorPlugin.DockSlot;
      Control_Value  : Godot.Control.Control'Class;
      Shortcut_Value : Godot.Shortcut.Shortcut'Class) is
      Slot_Argument : aliased constant Interfaces.Integer_64 := Godot.EditorPlugin.DockSlot'Enum_Rep (Slot);
      Control_Value_Argument : aliased constant System.Address := Godot.Handle (Control_Value);
      Shortcut_Value_Argument : aliased constant System.Address := Godot.Handle (Shortcut_Value);
   begin
      Runtime.Call (Add_Control_To_Dock_Bind, "EditorPlugin", "add_control_to_dock", 2994930786,
         Runtime.Not_Null (Godot.Handle (Self)), [Slot_Argument'Address, Control_Value_Argument'Address,
         Shortcut_Value_Argument'Address], System.Null_Address);
   end Add_Control_To_Dock;

   procedure Add_Control_To_Dock
     (Self          : Godot.EditorPlugin.EditorPlugin;
      Slot          : Godot.EditorPlugin.DockSlot;
      Control_Value : Godot.Control.Control'Class) is
      Slot_Argument : aliased constant Interfaces.Integer_64 := Godot.EditorPlugin.DockSlot'Enum_Rep (Slot);
      Control_Value_Argument : aliased constant System.Address := Godot.Handle (Control_Value);
      Shortcut_Value_Argument : aliased constant System.Address := System.Null_Address;
   begin
      Runtime.Call (Add_Control_To_Dock_Bind, "EditorPlugin", "add_control_to_dock", 2994930786,
         Runtime.Not_Null (Godot.Handle (Self)), [Slot_Argument'Address, Control_Value_Argument'Address,
         Shortcut_Value_Argument'Address], System.Null_Address);
   end Add_Control_To_Dock;

   Remove_Control_From_Docks_Bind : Runtime.Method_Cache;

   procedure Remove_Control_From_Docks
     (Self          : Godot.EditorPlugin.EditorPlugin;
      Control_Value : Godot.Control.Control'Class) is
      Control_Value_Argument : aliased constant System.Address := Godot.Handle (Control_Value);
   begin
      Runtime.Call (Remove_Control_From_Docks_Bind, "EditorPlugin", "remove_control_from_docks", 1496901182,
         Runtime.Not_Null (Godot.Handle (Self)), [Control_Value_Argument'Address], System.Null_Address);
   end Remove_Control_From_Docks;

   Set_Dock_Tab_Icon_Bind : Runtime.Method_Cache;

   procedure Set_Dock_Tab_Icon
     (Self          : Godot.EditorPlugin.EditorPlugin;
      Control_Value : Godot.Control.Control'Class;
      Icon          : Godot.Texture2D.Texture2D'Class) is
      Control_Value_Argument : aliased constant System.Address := Godot.Handle (Control_Value);
      Icon_Argument : aliased constant System.Address := Godot.Handle (Icon);
   begin
      Runtime.Call (Set_Dock_Tab_Icon_Bind, "EditorPlugin", "set_dock_tab_icon", 3450529724,
         Runtime.Not_Null (Godot.Handle (Self)), [Control_Value_Argument'Address, Icon_Argument'Address],
         System.Null_Address);
   end Set_Dock_Tab_Icon;

   Add_Control_To_Bottom_Panel_Bind : Runtime.Method_Cache;

   function Add_Control_To_Bottom_Panel
     (Self           : Godot.EditorPlugin.EditorPlugin;
      Control_Value  : Godot.Control.Control'Class;
      Title          : Godot.GString;
      Shortcut_Value : Godot.Shortcut.Shortcut'Class) return Godot.Button.Button'Class is
      Control_Value_Argument : aliased constant System.Address := Godot.Handle (Control_Value);
      Shortcut_Value_Argument : aliased constant System.Address := Godot.Handle (Shortcut_Value);
      Result : aliased System.Address := System.Null_Address;
   begin
      Runtime.Call (Add_Control_To_Bottom_Panel_Bind, "EditorPlugin", "add_control_to_bottom_panel", 111032269,
         Runtime.Not_Null (Godot.Handle (Self)), [Control_Value_Argument'Address, Title.Value.Native'Address,
         Shortcut_Value_Argument'Address], Result'Address);
      return Godot.Button.Button'Class (Runtime.Wrap (Result, Godot.Button.Button'Tag, Owned => False));
   end Add_Control_To_Bottom_Panel;

   function Add_Control_To_Bottom_Panel
     (Self          : Godot.EditorPlugin.EditorPlugin;
      Control_Value : Godot.Control.Control'Class;
      Title         : Godot.GString) return Godot.Button.Button'Class is
      Control_Value_Argument : aliased constant System.Address := Godot.Handle (Control_Value);
      Shortcut_Value_Argument : aliased constant System.Address := System.Null_Address;
      Result : aliased System.Address := System.Null_Address;
   begin
      Runtime.Call (Add_Control_To_Bottom_Panel_Bind, "EditorPlugin", "add_control_to_bottom_panel", 111032269,
         Runtime.Not_Null (Godot.Handle (Self)), [Control_Value_Argument'Address, Title.Value.Native'Address,
         Shortcut_Value_Argument'Address], Result'Address);
      return Godot.Button.Button'Class (Runtime.Wrap (Result, Godot.Button.Button'Tag, Owned => False));
   end Add_Control_To_Bottom_Panel;

   Remove_Control_From_Bottom_Panel_Bind : Runtime.Method_Cache;

   procedure Remove_Control_From_Bottom_Panel
     (Self          : Godot.EditorPlugin.EditorPlugin;
      Control_Value : Godot.Control.Control'Class) is
      Control_Value_Argument : aliased constant System.Address := Godot.Handle (Control_Value);
   begin
      Runtime.Call (Remove_Control_From_Bottom_Panel_Bind, "EditorPlugin", "remove_control_from_bottom_panel",
         1496901182, Runtime.Not_Null (Godot.Handle (Self)), [Control_Value_Argument'Address], System.Null_Address);
   end Remove_Control_From_Bottom_Panel;

   Add_Autoload_Singleton_Bind : Runtime.Method_Cache;

   procedure Add_Autoload_Singleton
     (Self : Godot.EditorPlugin.EditorPlugin;
      Name : Godot.GString;
      Path : Godot.GString) is
   begin
      Runtime.Call (Add_Autoload_Singleton_Bind, "EditorPlugin", "add_autoload_singleton", 3186203200,
         Runtime.Not_Null (Godot.Handle (Self)), [Name.Value.Native'Address, Path.Value.Native'Address],
         System.Null_Address);
   end Add_Autoload_Singleton;

   Remove_Autoload_Singleton_Bind : Runtime.Method_Cache;

   procedure Remove_Autoload_Singleton (Self : Godot.EditorPlugin.EditorPlugin; Name : Godot.GString) is
   begin
      Runtime.Call (Remove_Autoload_Singleton_Bind, "EditorPlugin", "remove_autoload_singleton", 83702148,
         Runtime.Not_Null (Godot.Handle (Self)), [Name.Value.Native'Address], System.Null_Address);
   end Remove_Autoload_Singleton;

   Update_Overlays_Bind : Runtime.Method_Cache;

   function Update_Overlays (Self : Godot.EditorPlugin.EditorPlugin) return Integer is
      Result : aliased Interfaces.Integer_64 := 0;
   begin
      Runtime.Call (Update_Overlays_Bind, "EditorPlugin", "update_overlays", 3905245786,
         Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, Result'Address);
      return Integer (Result);
   end Update_Overlays;

   Make_Bottom_Panel_Item_Visible_Bind : Runtime.Method_Cache;

   procedure Make_Bottom_Panel_Item_Visible
     (Self : Godot.EditorPlugin.EditorPlugin;
      Item : Godot.Control.Control'Class) is
      Item_Argument : aliased constant System.Address := Godot.Handle (Item);
   begin
      Runtime.Call (Make_Bottom_Panel_Item_Visible_Bind, "EditorPlugin", "make_bottom_panel_item_visible", 1496901182,
         Runtime.Not_Null (Godot.Handle (Self)), [Item_Argument'Address], System.Null_Address);
   end Make_Bottom_Panel_Item_Visible;

   Hide_Bottom_Panel_Bind : Runtime.Method_Cache;

   procedure Hide_Bottom_Panel (Self : Godot.EditorPlugin.EditorPlugin) is
   begin
      Runtime.Call (Hide_Bottom_Panel_Bind, "EditorPlugin", "hide_bottom_panel", 3218959716,
         Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, System.Null_Address);
   end Hide_Bottom_Panel;

   Get_Undo_Redo_Bind : Runtime.Method_Cache;

   function Get_Undo_Redo
     (Self : Godot.EditorPlugin.EditorPlugin) return Godot.EditorUndoRedoManager.EditorUndoRedoManager'Class is
      Result : aliased System.Address := System.Null_Address;
   begin
      Runtime.Call (Get_Undo_Redo_Bind, "EditorPlugin", "get_undo_redo", 773492341,
         Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, Result'Address);
      return Godot.EditorUndoRedoManager.EditorUndoRedoManager'Class (Runtime.Wrap (Result,
         Godot.EditorUndoRedoManager.EditorUndoRedoManager'Tag, Owned => False));
   end Get_Undo_Redo;

   Add_Undo_Redo_Inspector_Hook_Callback_Bind : Runtime.Method_Cache;

   procedure Add_Undo_Redo_Inspector_Hook_Callback
     (Self           : Godot.EditorPlugin.EditorPlugin;
      Callable_Value : Godot.Callable) is
   begin
      Runtime.Call (Add_Undo_Redo_Inspector_Hook_Callback_Bind, "EditorPlugin",
         "add_undo_redo_inspector_hook_callback", 1611583062, Runtime.Not_Null (Godot.Handle (Self)),
         [Callable_Value.Value.Native'Address], System.Null_Address);
   end Add_Undo_Redo_Inspector_Hook_Callback;

   Remove_Undo_Redo_Inspector_Hook_Callback_Bind : Runtime.Method_Cache;

   procedure Remove_Undo_Redo_Inspector_Hook_Callback
     (Self           : Godot.EditorPlugin.EditorPlugin;
      Callable_Value : Godot.Callable) is
   begin
      Runtime.Call (Remove_Undo_Redo_Inspector_Hook_Callback_Bind, "EditorPlugin",
         "remove_undo_redo_inspector_hook_callback", 1611583062, Runtime.Not_Null (Godot.Handle (Self)),
         [Callable_Value.Value.Native'Address], System.Null_Address);
   end Remove_Undo_Redo_Inspector_Hook_Callback;

   Queue_Save_Layout_Bind : Runtime.Method_Cache;

   procedure Queue_Save_Layout (Self : Godot.EditorPlugin.EditorPlugin) is
   begin
      Runtime.Call (Queue_Save_Layout_Bind, "EditorPlugin", "queue_save_layout", 3218959716,
         Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, System.Null_Address);
   end Queue_Save_Layout;

   Add_Translation_Parser_Plugin_Bind : Runtime.Method_Cache;

   procedure Add_Translation_Parser_Plugin
     (Self   : Godot.EditorPlugin.EditorPlugin;
      Parser : Godot.EditorTranslationParserPlugin.EditorTranslationParserPlugin'Class) is
      Parser_Argument : aliased constant System.Address := Godot.Handle (Parser);
   begin
      Runtime.Call (Add_Translation_Parser_Plugin_Bind, "EditorPlugin", "add_translation_parser_plugin", 3116463128,
         Runtime.Not_Null (Godot.Handle (Self)), [Parser_Argument'Address], System.Null_Address);
   end Add_Translation_Parser_Plugin;

   Remove_Translation_Parser_Plugin_Bind : Runtime.Method_Cache;

   procedure Remove_Translation_Parser_Plugin
     (Self   : Godot.EditorPlugin.EditorPlugin;
      Parser : Godot.EditorTranslationParserPlugin.EditorTranslationParserPlugin'Class) is
      Parser_Argument : aliased constant System.Address := Godot.Handle (Parser);
   begin
      Runtime.Call (Remove_Translation_Parser_Plugin_Bind, "EditorPlugin", "remove_translation_parser_plugin",
         3116463128, Runtime.Not_Null (Godot.Handle (Self)), [Parser_Argument'Address], System.Null_Address);
   end Remove_Translation_Parser_Plugin;

   Add_Import_Plugin_Bind : Runtime.Method_Cache;

   procedure Add_Import_Plugin
     (Self           : Godot.EditorPlugin.EditorPlugin;
      Importer       : Godot.EditorImportPlugin.EditorImportPlugin'Class;
      First_Priority : Boolean := False) is
      Importer_Argument : aliased constant System.Address := Godot.Handle (Importer);
      First_Priority_Argument : aliased constant Interfaces.Unsigned_8 := Boolean'Pos (First_Priority);
   begin
      Runtime.Call (Add_Import_Plugin_Bind, "EditorPlugin", "add_import_plugin", 3113975762,
         Runtime.Not_Null (Godot.Handle (Self)), [Importer_Argument'Address, First_Priority_Argument'Address],
         System.Null_Address);
   end Add_Import_Plugin;

   Remove_Import_Plugin_Bind : Runtime.Method_Cache;

   procedure Remove_Import_Plugin
     (Self     : Godot.EditorPlugin.EditorPlugin;
      Importer : Godot.EditorImportPlugin.EditorImportPlugin'Class) is
      Importer_Argument : aliased constant System.Address := Godot.Handle (Importer);
   begin
      Runtime.Call (Remove_Import_Plugin_Bind, "EditorPlugin", "remove_import_plugin", 2312482773,
         Runtime.Not_Null (Godot.Handle (Self)), [Importer_Argument'Address], System.Null_Address);
   end Remove_Import_Plugin;

   Add_Export_Plugin_Bind : Runtime.Method_Cache;

   procedure Add_Export_Plugin
     (Self   : Godot.EditorPlugin.EditorPlugin;
      Plugin : Godot.EditorExportPlugin.EditorExportPlugin'Class) is
      Plugin_Argument : aliased constant System.Address := Godot.Handle (Plugin);
   begin
      Runtime.Call (Add_Export_Plugin_Bind, "EditorPlugin", "add_export_plugin", 4095952207,
         Runtime.Not_Null (Godot.Handle (Self)), [Plugin_Argument'Address], System.Null_Address);
   end Add_Export_Plugin;

   Remove_Export_Plugin_Bind : Runtime.Method_Cache;

   procedure Remove_Export_Plugin
     (Self   : Godot.EditorPlugin.EditorPlugin;
      Plugin : Godot.EditorExportPlugin.EditorExportPlugin'Class) is
      Plugin_Argument : aliased constant System.Address := Godot.Handle (Plugin);
   begin
      Runtime.Call (Remove_Export_Plugin_Bind, "EditorPlugin", "remove_export_plugin", 4095952207,
         Runtime.Not_Null (Godot.Handle (Self)), [Plugin_Argument'Address], System.Null_Address);
   end Remove_Export_Plugin;

   Add_Export_Platform_Bind : Runtime.Method_Cache;

   procedure Add_Export_Platform
     (Self     : Godot.EditorPlugin.EditorPlugin;
      Platform : Godot.EditorExportPlatform.EditorExportPlatform'Class) is
      Platform_Argument : aliased constant System.Address := Godot.Handle (Platform);
   begin
      Runtime.Call (Add_Export_Platform_Bind, "EditorPlugin", "add_export_platform", 3431312373,
         Runtime.Not_Null (Godot.Handle (Self)), [Platform_Argument'Address], System.Null_Address);
   end Add_Export_Platform;

   Remove_Export_Platform_Bind : Runtime.Method_Cache;

   procedure Remove_Export_Platform
     (Self     : Godot.EditorPlugin.EditorPlugin;
      Platform : Godot.EditorExportPlatform.EditorExportPlatform'Class) is
      Platform_Argument : aliased constant System.Address := Godot.Handle (Platform);
   begin
      Runtime.Call (Remove_Export_Platform_Bind, "EditorPlugin", "remove_export_platform", 3431312373,
         Runtime.Not_Null (Godot.Handle (Self)), [Platform_Argument'Address], System.Null_Address);
   end Remove_Export_Platform;

   Add_Inspector_Plugin_Bind : Runtime.Method_Cache;

   procedure Add_Inspector_Plugin
     (Self   : Godot.EditorPlugin.EditorPlugin;
      Plugin : Godot.EditorInspectorPlugin.EditorInspectorPlugin'Class) is
      Plugin_Argument : aliased constant System.Address := Godot.Handle (Plugin);
   begin
      Runtime.Call (Add_Inspector_Plugin_Bind, "EditorPlugin", "add_inspector_plugin", 546395733,
         Runtime.Not_Null (Godot.Handle (Self)), [Plugin_Argument'Address], System.Null_Address);
   end Add_Inspector_Plugin;

   Remove_Inspector_Plugin_Bind : Runtime.Method_Cache;

   procedure Remove_Inspector_Plugin
     (Self   : Godot.EditorPlugin.EditorPlugin;
      Plugin : Godot.EditorInspectorPlugin.EditorInspectorPlugin'Class) is
      Plugin_Argument : aliased constant System.Address := Godot.Handle (Plugin);
   begin
      Runtime.Call (Remove_Inspector_Plugin_Bind, "EditorPlugin", "remove_inspector_plugin", 546395733,
         Runtime.Not_Null (Godot.Handle (Self)), [Plugin_Argument'Address], System.Null_Address);
   end Remove_Inspector_Plugin;

   Add_Resource_Conversion_Plugin_Bind : Runtime.Method_Cache;

   procedure Add_Resource_Conversion_Plugin
     (Self   : Godot.EditorPlugin.EditorPlugin;
      Plugin : Godot.EditorResourceConversionPlugin.EditorResourceConversionPlugin'Class) is
      Plugin_Argument : aliased constant System.Address := Godot.Handle (Plugin);
   begin
      Runtime.Call (Add_Resource_Conversion_Plugin_Bind, "EditorPlugin", "add_resource_conversion_plugin", 2124849111,
         Runtime.Not_Null (Godot.Handle (Self)), [Plugin_Argument'Address], System.Null_Address);
   end Add_Resource_Conversion_Plugin;

   Remove_Resource_Conversion_Plugin_Bind : Runtime.Method_Cache;

   procedure Remove_Resource_Conversion_Plugin
     (Self   : Godot.EditorPlugin.EditorPlugin;
      Plugin : Godot.EditorResourceConversionPlugin.EditorResourceConversionPlugin'Class) is
      Plugin_Argument : aliased constant System.Address := Godot.Handle (Plugin);
   begin
      Runtime.Call (Remove_Resource_Conversion_Plugin_Bind, "EditorPlugin", "remove_resource_conversion_plugin",
         2124849111, Runtime.Not_Null (Godot.Handle (Self)), [Plugin_Argument'Address], System.Null_Address);
   end Remove_Resource_Conversion_Plugin;

   Set_Input_Event_Forwarding_Always_Enabled_Bind : Runtime.Method_Cache;

   procedure Set_Input_Event_Forwarding_Always_Enabled (Self : Godot.EditorPlugin.EditorPlugin) is
   begin
      Runtime.Call (Set_Input_Event_Forwarding_Always_Enabled_Bind, "EditorPlugin",
         "set_input_event_forwarding_always_enabled", 3218959716, Runtime.Not_Null (Godot.Handle (Self)),
         Runtime.NO_ARGUMENTS, System.Null_Address);
   end Set_Input_Event_Forwarding_Always_Enabled;

   Set_Force_Draw_Over_Forwarding_Enabled_Bind : Runtime.Method_Cache;

   procedure Set_Force_Draw_Over_Forwarding_Enabled (Self : Godot.EditorPlugin.EditorPlugin) is
   begin
      Runtime.Call (Set_Force_Draw_Over_Forwarding_Enabled_Bind, "EditorPlugin",
         "set_force_draw_over_forwarding_enabled", 3218959716, Runtime.Not_Null (Godot.Handle (Self)),
         Runtime.NO_ARGUMENTS, System.Null_Address);
   end Set_Force_Draw_Over_Forwarding_Enabled;

   Add_Context_Menu_Plugin_Bind : Runtime.Method_Cache;

   procedure Add_Context_Menu_Plugin
     (Self   : Godot.EditorPlugin.EditorPlugin;
      Slot   : Godot.EditorContextMenuPlugin.ContextMenuSlot;
      Plugin : Godot.EditorContextMenuPlugin.EditorContextMenuPlugin'Class) is
      Slot_Argument : aliased constant Interfaces.Integer_64 :=
        Godot.EditorContextMenuPlugin.ContextMenuSlot'Enum_Rep (Slot);
      Plugin_Argument : aliased constant System.Address := Godot.Handle (Plugin);
   begin
      Runtime.Call (Add_Context_Menu_Plugin_Bind, "EditorPlugin", "add_context_menu_plugin", 1904221872,
         Runtime.Not_Null (Godot.Handle (Self)), [Slot_Argument'Address, Plugin_Argument'Address], System.Null_Address);
   end Add_Context_Menu_Plugin;

   Remove_Context_Menu_Plugin_Bind : Runtime.Method_Cache;

   procedure Remove_Context_Menu_Plugin
     (Self   : Godot.EditorPlugin.EditorPlugin;
      Plugin : Godot.EditorContextMenuPlugin.EditorContextMenuPlugin'Class) is
      Plugin_Argument : aliased constant System.Address := Godot.Handle (Plugin);
   begin
      Runtime.Call (Remove_Context_Menu_Plugin_Bind, "EditorPlugin", "remove_context_menu_plugin", 2281511854,
         Runtime.Not_Null (Godot.Handle (Self)), [Plugin_Argument'Address], System.Null_Address);
   end Remove_Context_Menu_Plugin;

   Add_Node_3d_Gizmo_Plugin_Bind : Runtime.Method_Cache;

   procedure Add_Node_3d_Gizmo_Plugin
     (Self   : Godot.EditorPlugin.EditorPlugin;
      Plugin : Godot.EditorNode3DGizmoPlugin.EditorNode3DGizmoPlugin'Class) is
      Plugin_Argument : aliased constant System.Address := Godot.Handle (Plugin);
   begin
      Runtime.Call (Add_Node_3d_Gizmo_Plugin_Bind, "EditorPlugin", "add_node_3d_gizmo_plugin", 1541015022,
         Runtime.Not_Null (Godot.Handle (Self)), [Plugin_Argument'Address], System.Null_Address);
   end Add_Node_3d_Gizmo_Plugin;

   Remove_Node_3d_Gizmo_Plugin_Bind : Runtime.Method_Cache;

   procedure Remove_Node_3d_Gizmo_Plugin
     (Self   : Godot.EditorPlugin.EditorPlugin;
      Plugin : Godot.EditorNode3DGizmoPlugin.EditorNode3DGizmoPlugin'Class) is
      Plugin_Argument : aliased constant System.Address := Godot.Handle (Plugin);
   begin
      Runtime.Call (Remove_Node_3d_Gizmo_Plugin_Bind, "EditorPlugin", "remove_node_3d_gizmo_plugin", 1541015022,
         Runtime.Not_Null (Godot.Handle (Self)), [Plugin_Argument'Address], System.Null_Address);
   end Remove_Node_3d_Gizmo_Plugin;

   Add_Scene_Format_Importer_Plugin_Bind : Runtime.Method_Cache;

   procedure Add_Scene_Format_Importer_Plugin
     (Self                  : Godot.EditorPlugin.EditorPlugin;
      Scene_Format_Importer : Godot.EditorSceneFormatImporter.EditorSceneFormatImporter'Class;
      First_Priority        : Boolean := False) is
      Scene_Format_Importer_Argument : aliased constant System.Address := Godot.Handle (Scene_Format_Importer);
      First_Priority_Argument : aliased constant Interfaces.Unsigned_8 := Boolean'Pos (First_Priority);
   begin
      Runtime.Call (Add_Scene_Format_Importer_Plugin_Bind, "EditorPlugin", "add_scene_format_importer_plugin",
         2764104752, Runtime.Not_Null (Godot.Handle (Self)), [Scene_Format_Importer_Argument'Address,
         First_Priority_Argument'Address], System.Null_Address);
   end Add_Scene_Format_Importer_Plugin;

   Remove_Scene_Format_Importer_Plugin_Bind : Runtime.Method_Cache;

   procedure Remove_Scene_Format_Importer_Plugin
     (Self                  : Godot.EditorPlugin.EditorPlugin;
      Scene_Format_Importer : Godot.EditorSceneFormatImporter.EditorSceneFormatImporter'Class) is
      Scene_Format_Importer_Argument : aliased constant System.Address := Godot.Handle (Scene_Format_Importer);
   begin
      Runtime.Call (Remove_Scene_Format_Importer_Plugin_Bind, "EditorPlugin", "remove_scene_format_importer_plugin",
         2637776123, Runtime.Not_Null (Godot.Handle (Self)), [Scene_Format_Importer_Argument'Address],
         System.Null_Address);
   end Remove_Scene_Format_Importer_Plugin;

   Add_Scene_Post_Import_Plugin_Bind : Runtime.Method_Cache;

   procedure Add_Scene_Post_Import_Plugin
     (Self                : Godot.EditorPlugin.EditorPlugin;
      Scene_Import_Plugin : Godot.EditorScenePostImportPlugin.EditorScenePostImportPlugin'Class;
      First_Priority      : Boolean := False) is
      Scene_Import_Plugin_Argument : aliased constant System.Address := Godot.Handle (Scene_Import_Plugin);
      First_Priority_Argument : aliased constant Interfaces.Unsigned_8 := Boolean'Pos (First_Priority);
   begin
      Runtime.Call (Add_Scene_Post_Import_Plugin_Bind, "EditorPlugin", "add_scene_post_import_plugin", 3492436322,
         Runtime.Not_Null (Godot.Handle (Self)), [Scene_Import_Plugin_Argument'Address,
         First_Priority_Argument'Address], System.Null_Address);
   end Add_Scene_Post_Import_Plugin;

   Remove_Scene_Post_Import_Plugin_Bind : Runtime.Method_Cache;

   procedure Remove_Scene_Post_Import_Plugin
     (Self                : Godot.EditorPlugin.EditorPlugin;
      Scene_Import_Plugin : Godot.EditorScenePostImportPlugin.EditorScenePostImportPlugin'Class) is
      Scene_Import_Plugin_Argument : aliased constant System.Address := Godot.Handle (Scene_Import_Plugin);
   begin
      Runtime.Call (Remove_Scene_Post_Import_Plugin_Bind, "EditorPlugin", "remove_scene_post_import_plugin",
         3045178206, Runtime.Not_Null (Godot.Handle (Self)), [Scene_Import_Plugin_Argument'Address],
         System.Null_Address);
   end Remove_Scene_Post_Import_Plugin;

   Get_Editor_Interface_Bind : Runtime.Method_Cache;

   function Get_Editor_Interface
     (Self : Godot.EditorPlugin.EditorPlugin) return Godot.EditorInterface.EditorInterface'Class is
      Result : aliased System.Address := System.Null_Address;
   begin
      Runtime.Call (Get_Editor_Interface_Bind, "EditorPlugin", "get_editor_interface", 4223731786,
         Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, Result'Address);
      return Godot.EditorInterface.EditorInterface'Class (Runtime.Wrap (Result,
         Godot.EditorInterface.EditorInterface'Tag, Owned => False));
   end Get_Editor_Interface;

   Get_Script_Create_Dialog_Bind : Runtime.Method_Cache;

   function Get_Script_Create_Dialog
     (Self : Godot.EditorPlugin.EditorPlugin) return Godot.ScriptCreateDialog.ScriptCreateDialog'Class is
      Result : aliased System.Address := System.Null_Address;
   begin
      Runtime.Call (Get_Script_Create_Dialog_Bind, "EditorPlugin", "get_script_create_dialog", 3121871482,
         Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, Result'Address);
      return Godot.ScriptCreateDialog.ScriptCreateDialog'Class (Runtime.Wrap (Result,
         Godot.ScriptCreateDialog.ScriptCreateDialog'Tag, Owned => False));
   end Get_Script_Create_Dialog;

   Add_Debugger_Plugin_Bind : Runtime.Method_Cache;

   procedure Add_Debugger_Plugin
     (Self   : Godot.EditorPlugin.EditorPlugin;
      Script : Godot.EditorDebuggerPlugin.EditorDebuggerPlugin'Class) is
      Script_Argument : aliased constant System.Address := Godot.Handle (Script);
   begin
      Runtime.Call (Add_Debugger_Plugin_Bind, "EditorPlugin", "add_debugger_plugin", 3749880309,
         Runtime.Not_Null (Godot.Handle (Self)), [Script_Argument'Address], System.Null_Address);
   end Add_Debugger_Plugin;

   Remove_Debugger_Plugin_Bind : Runtime.Method_Cache;

   procedure Remove_Debugger_Plugin
     (Self   : Godot.EditorPlugin.EditorPlugin;
      Script : Godot.EditorDebuggerPlugin.EditorDebuggerPlugin'Class) is
      Script_Argument : aliased constant System.Address := Godot.Handle (Script);
   begin
      Runtime.Call (Remove_Debugger_Plugin_Bind, "EditorPlugin", "remove_debugger_plugin", 3749880309,
         Runtime.Not_Null (Godot.Handle (Self)), [Script_Argument'Address], System.Null_Address);
   end Remove_Debugger_Plugin;

   Get_Plugin_Version_Bind : Runtime.Method_Cache;

   function Get_Plugin_Version (Self : Godot.EditorPlugin.EditorPlugin) return Godot.GString is
      Result : aliased Godot.GString;
   begin
      Runtime.Call (Get_Plugin_Version_Bind, "EditorPlugin", "get_plugin_version", 201670096,
         Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, Result.Value.Native'Address);
      return Result;
   end Get_Plugin_Version;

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
      Forward_Canvas_Gui_Input_Callback :
        access function
          (Self  : in out Extended;
           Event : Godot.InputEvent.InputEvent'Class)
          return Boolean := Forward_Canvas_Gui_Input;
      procedure Forward_Canvas_Gui_Input_Thunk
        is new Godot.Virtuals.EditorPlugin.Forward_Canvas_Gui_Input
          (Extended, Forward_Canvas_Gui_Input_Callback);
      Forward_Canvas_Draw_Over_Viewport_Callback :
        access procedure
          (Self             : in out Extended;
           Viewport_Control : Godot.Control.Control'Class) := Forward_Canvas_Draw_Over_Viewport;
      procedure Forward_Canvas_Draw_Over_Viewport_Thunk
        is new Godot.Virtuals.EditorPlugin.Forward_Canvas_Draw_Over_Viewport
          (Extended, Forward_Canvas_Draw_Over_Viewport_Callback);
      Forward_Canvas_Force_Draw_Over_Viewport_Callback :
        access procedure
          (Self             : in out Extended;
           Viewport_Control : Godot.Control.Control'Class) := Forward_Canvas_Force_Draw_Over_Viewport;
      procedure Forward_Canvas_Force_Draw_Over_Viewport_Thunk
        is new Godot.Virtuals.EditorPlugin.Forward_Canvas_Force_Draw_Over_Viewport
          (Extended, Forward_Canvas_Force_Draw_Over_Viewport_Callback);
      Forward_3d_Gui_Input_Callback :
        access function
          (Self            : in out Extended;
           Viewport_Camera : Godot.Camera3D.Camera3D'Class;
           Event           : Godot.InputEvent.InputEvent'Class)
          return Integer := Forward_3d_Gui_Input;
      procedure Forward_3d_Gui_Input_Thunk
        is new Godot.Virtuals.EditorPlugin.Forward_3d_Gui_Input
          (Extended, Forward_3d_Gui_Input_Callback);
      Forward_3d_Draw_Over_Viewport_Callback :
        access procedure
          (Self             : in out Extended;
           Viewport_Control : Godot.Control.Control'Class) := Forward_3d_Draw_Over_Viewport;
      procedure Forward_3d_Draw_Over_Viewport_Thunk
        is new Godot.Virtuals.EditorPlugin.Forward_3d_Draw_Over_Viewport
          (Extended, Forward_3d_Draw_Over_Viewport_Callback);
      Forward_3d_Force_Draw_Over_Viewport_Callback :
        access procedure
          (Self             : in out Extended;
           Viewport_Control : Godot.Control.Control'Class) := Forward_3d_Force_Draw_Over_Viewport;
      procedure Forward_3d_Force_Draw_Over_Viewport_Thunk
        is new Godot.Virtuals.EditorPlugin.Forward_3d_Force_Draw_Over_Viewport
          (Extended, Forward_3d_Force_Draw_Over_Viewport_Callback);
      Get_Plugin_Name_Callback :
        access function
          (Self : in out Extended)
          return Godot.GString := Get_Plugin_Name;
      procedure Get_Plugin_Name_Thunk
        is new Godot.Virtuals.EditorPlugin.Get_Plugin_Name
          (Extended, Get_Plugin_Name_Callback);
      Get_Plugin_Icon_Callback :
        access function
          (Self : in out Extended)
          return Godot.Texture2D.Texture2D'Class := Get_Plugin_Icon;
      procedure Get_Plugin_Icon_Thunk
        is new Godot.Virtuals.EditorPlugin.Get_Plugin_Icon
          (Extended, Get_Plugin_Icon_Callback);
      Has_Main_Screen_Callback :
        access function
          (Self : in out Extended)
          return Boolean := Has_Main_Screen;
      procedure Has_Main_Screen_Thunk
        is new Godot.Virtuals.EditorPlugin.Has_Main_Screen
          (Extended, Has_Main_Screen_Callback);
      Make_Visible_Callback :
        access procedure
          (Self    : in out Extended;
           Visible : Boolean) := Make_Visible;
      procedure Make_Visible_Thunk
        is new Godot.Virtuals.EditorPlugin.Make_Visible
          (Extended, Make_Visible_Callback);
      Edit_Callback :
        access procedure
          (Self         : in out Extended;
           Object_Value : Godot.Object.Object'Class) := Edit;
      procedure Edit_Thunk
        is new Godot.Virtuals.EditorPlugin.Edit
          (Extended, Edit_Callback);
      Handles_Callback :
        access function
          (Self         : in out Extended;
           Object_Value : Godot.Object.Object'Class)
          return Boolean := Handles;
      procedure Handles_Thunk
        is new Godot.Virtuals.EditorPlugin.Handles
          (Extended, Handles_Callback);
      Get_State_Callback :
        access function
          (Self : in out Extended)
          return Godot.Dictionary := Get_State;
      procedure Get_State_Thunk
        is new Godot.Virtuals.EditorPlugin.Get_State
          (Extended, Get_State_Callback);
      Set_State_Callback :
        access procedure
          (Self  : in out Extended;
           State : Godot.Dictionary) := Set_State;
      procedure Set_State_Thunk
        is new Godot.Virtuals.EditorPlugin.Set_State
          (Extended, Set_State_Callback);
      Clear_Callback :
        access procedure
          (Self : in out Extended) := Clear;
      procedure Clear_Thunk
        is new Godot.Virtuals.EditorPlugin.Clear
          (Extended, Clear_Callback);
      Get_Unsaved_Status_Callback :
        access function
          (Self      : in out Extended;
           For_Scene : Godot.GString)
          return Godot.GString := Get_Unsaved_Status;
      procedure Get_Unsaved_Status_Thunk
        is new Godot.Virtuals.EditorPlugin.Get_Unsaved_Status
          (Extended, Get_Unsaved_Status_Callback);
      Save_External_Data_Callback :
        access procedure
          (Self : in out Extended) := Save_External_Data;
      procedure Save_External_Data_Thunk
        is new Godot.Virtuals.EditorPlugin.Save_External_Data
          (Extended, Save_External_Data_Callback);
      Apply_Changes_Callback :
        access procedure
          (Self : in out Extended) := Apply_Changes;
      procedure Apply_Changes_Thunk
        is new Godot.Virtuals.EditorPlugin.Apply_Changes
          (Extended, Apply_Changes_Callback);
      Get_Breakpoints_Callback :
        access function
          (Self : in out Extended)
          return Godot.PackedStringArray := Get_Breakpoints;
      procedure Get_Breakpoints_Thunk
        is new Godot.Virtuals.EditorPlugin.Get_Breakpoints
          (Extended, Get_Breakpoints_Callback);
      Set_Window_Layout_Callback :
        access procedure
          (Self          : in out Extended;
           Configuration : Godot.ConfigFile.ConfigFile'Class) := Set_Window_Layout;
      procedure Set_Window_Layout_Thunk
        is new Godot.Virtuals.EditorPlugin.Set_Window_Layout
          (Extended, Set_Window_Layout_Callback);
      Get_Window_Layout_Callback :
        access procedure
          (Self          : in out Extended;
           Configuration : Godot.ConfigFile.ConfigFile'Class) := Get_Window_Layout;
      procedure Get_Window_Layout_Thunk
        is new Godot.Virtuals.EditorPlugin.Get_Window_Layout
          (Extended, Get_Window_Layout_Callback);
      Build_Callback :
        access function
          (Self : in out Extended)
          return Boolean := Build;
      procedure Build_Thunk
        is new Godot.Virtuals.EditorPlugin.Build
          (Extended, Build_Callback);
      Run_Scene_Callback :
        access function
          (Self  : in out Extended;
           Scene : Godot.GString;
           Args  : Godot.PackedStringArray)
          return Godot.PackedStringArray := Run_Scene;
      procedure Run_Scene_Thunk
        is new Godot.Virtuals.EditorPlugin.Run_Scene
          (Extended, Run_Scene_Callback);
      Enable_Plugin_Callback :
        access procedure
          (Self : in out Extended) := Enable_Plugin;
      procedure Enable_Plugin_Thunk
        is new Godot.Virtuals.EditorPlugin.Enable_Plugin
          (Extended, Enable_Plugin_Callback);
      Disable_Plugin_Callback :
        access procedure
          (Self : in out Extended) := Disable_Plugin;
      procedure Disable_Plugin_Thunk
        is new Godot.Virtuals.EditorPlugin.Disable_Plugin
          (Extended, Disable_Plugin_Callback);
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
         Class := Registry.New_Class (Name, "EditorPlugin", New_Instance'Unrestricted_Access,
           Free_Instance'Unrestricted_Access, Runs_In_Editor);
         if Forward_Canvas_Gui_Input /= null then
            Registry.Add_Virtual (Class, "_forward_canvas_gui_input",
              Forward_Canvas_Gui_Input_Thunk'Unrestricted_Access);
         end if;
         if Forward_Canvas_Draw_Over_Viewport /= null then
            Registry.Add_Virtual (Class, "_forward_canvas_draw_over_viewport",
              Forward_Canvas_Draw_Over_Viewport_Thunk'Unrestricted_Access);
         end if;
         if Forward_Canvas_Force_Draw_Over_Viewport /= null then
            Registry.Add_Virtual (Class, "_forward_canvas_force_draw_over_viewport",
              Forward_Canvas_Force_Draw_Over_Viewport_Thunk'Unrestricted_Access);
         end if;
         if Forward_3d_Gui_Input /= null then
            Registry.Add_Virtual (Class, "_forward_3d_gui_input", Forward_3d_Gui_Input_Thunk'Unrestricted_Access);
         end if;
         if Forward_3d_Draw_Over_Viewport /= null then
            Registry.Add_Virtual (Class, "_forward_3d_draw_over_viewport",
              Forward_3d_Draw_Over_Viewport_Thunk'Unrestricted_Access);
         end if;
         if Forward_3d_Force_Draw_Over_Viewport /= null then
            Registry.Add_Virtual (Class, "_forward_3d_force_draw_over_viewport",
              Forward_3d_Force_Draw_Over_Viewport_Thunk'Unrestricted_Access);
         end if;
         if Get_Plugin_Name /= null then
            Registry.Add_Virtual (Class, "_get_plugin_name", Get_Plugin_Name_Thunk'Unrestricted_Access);
         end if;
         if Get_Plugin_Icon /= null then
            Registry.Add_Virtual (Class, "_get_plugin_icon", Get_Plugin_Icon_Thunk'Unrestricted_Access);
         end if;
         if Has_Main_Screen /= null then
            Registry.Add_Virtual (Class, "_has_main_screen", Has_Main_Screen_Thunk'Unrestricted_Access);
         end if;
         if Make_Visible /= null then
            Registry.Add_Virtual (Class, "_make_visible", Make_Visible_Thunk'Unrestricted_Access);
         end if;
         if Edit /= null then
            Registry.Add_Virtual (Class, "_edit", Edit_Thunk'Unrestricted_Access);
         end if;
         if Handles /= null then
            Registry.Add_Virtual (Class, "_handles", Handles_Thunk'Unrestricted_Access);
         end if;
         if Get_State /= null then
            Registry.Add_Virtual (Class, "_get_state", Get_State_Thunk'Unrestricted_Access);
         end if;
         if Set_State /= null then
            Registry.Add_Virtual (Class, "_set_state", Set_State_Thunk'Unrestricted_Access);
         end if;
         if Clear /= null then
            Registry.Add_Virtual (Class, "_clear", Clear_Thunk'Unrestricted_Access);
         end if;
         if Get_Unsaved_Status /= null then
            Registry.Add_Virtual (Class, "_get_unsaved_status", Get_Unsaved_Status_Thunk'Unrestricted_Access);
         end if;
         if Save_External_Data /= null then
            Registry.Add_Virtual (Class, "_save_external_data", Save_External_Data_Thunk'Unrestricted_Access);
         end if;
         if Apply_Changes /= null then
            Registry.Add_Virtual (Class, "_apply_changes", Apply_Changes_Thunk'Unrestricted_Access);
         end if;
         if Get_Breakpoints /= null then
            Registry.Add_Virtual (Class, "_get_breakpoints", Get_Breakpoints_Thunk'Unrestricted_Access);
         end if;
         if Set_Window_Layout /= null then
            Registry.Add_Virtual (Class, "_set_window_layout", Set_Window_Layout_Thunk'Unrestricted_Access);
         end if;
         if Get_Window_Layout /= null then
            Registry.Add_Virtual (Class, "_get_window_layout", Get_Window_Layout_Thunk'Unrestricted_Access);
         end if;
         if Build /= null then
            Registry.Add_Virtual (Class, "_build", Build_Thunk'Unrestricted_Access);
         end if;
         if Run_Scene /= null then
            Registry.Add_Virtual (Class, "_run_scene", Run_Scene_Thunk'Unrestricted_Access);
         end if;
         if Enable_Plugin /= null then
            Registry.Add_Virtual (Class, "_enable_plugin", Enable_Plugin_Thunk'Unrestricted_Access);
         end if;
         if Disable_Plugin /= null then
            Registry.Add_Virtual (Class, "_disable_plugin", Disable_Plugin_Thunk'Unrestricted_Access);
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
      Runtime.Register_Class ("EditorPlugin", Godot.EditorPlugin.EditorPlugin'Tag, Make'Access, Counted => False);
   end Register;

begin
   Register;
end Godot.EditorPlugin;
