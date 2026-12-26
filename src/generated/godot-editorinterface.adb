--  GENERATED from extension_api.json by tools/generate.py. DO NOT EDIT.
--  Regenerate with: make generate

with Godot.Control;
with Godot.EditorCommandPalette;
with Godot.EditorDock;
with Godot.EditorFileSystem;
with Godot.EditorInspector;
with Godot.EditorPaths;
with Godot.EditorResourcePreview;
with Godot.EditorSelection;
with Godot.EditorSettings;
with Godot.EditorToaster;
with Godot.EditorUndoRedoManager;
with Godot.FileSystemDock;
with Godot.Node;
with Godot.Resource;
with Godot.Runtime;
with Godot.ScenePaint2DEditor;
with Godot.Script;
with Godot.ScriptEditor;
with Godot.SubViewport;
with Godot.Theme;
with Godot.VBoxContainer;
with Godot.Window;
with Interfaces;
with System;
with Ada.Unchecked_Deallocation;
with System.Address_To_Access_Conversions;
with Godot.Registry;

package body Godot.EditorInterface is

   pragma Warnings (Off, "use clause for type*");
   use type Interfaces.Integer_64;
   use type Interfaces.Unsigned_8;
   pragma Warnings (On, "use clause for type*");

   function Make (Handle : System.Address; Counted : Boolean) return Godot.Wrapper'Class is
   begin
      return Result : Godot.EditorInterface.EditorInterface do
         Godot.Wrapper (Result).Handle := Handle;
         Godot.Wrapper (Result).Counted := Counted;
      end return;
   end Make;

   Singleton_Object : Runtime.Singleton_Cache;

   function Singleton return EditorInterface is
   begin
      return EditorInterface (Runtime.Wrap (Runtime.Singleton (Singleton_Object, "EditorInterface"),
        EditorInterface'Tag, Counted => False, Owned => False));
   end Singleton;

   Is_Exiting_Bind : Runtime.Method_Cache;

   function Is_Exiting (Self : Godot.EditorInterface.EditorInterface) return Boolean is
      Result : aliased Interfaces.Unsigned_8 := 0;
   begin
      Runtime.Call (Is_Exiting_Bind, "EditorInterface", "is_exiting", 36873697, Godot.Handle (Self),
         Runtime.NO_ARGUMENTS, Result'Address);
      return Result /= 0;
   end Is_Exiting;

   Restart_Editor_Bind : Runtime.Method_Cache;

   procedure Restart_Editor (Self : Godot.EditorInterface.EditorInterface; Save : Boolean := True) is
      Save_Argument : aliased constant Interfaces.Unsigned_8 := Boolean'Pos (Save);
   begin
      Runtime.Call (Restart_Editor_Bind, "EditorInterface", "restart_editor", 3216645846, Godot.Handle (Self),
         [Save_Argument'Address], System.Null_Address);
   end Restart_Editor;

   Get_Command_Palette_Bind : Runtime.Method_Cache;

   function Get_Command_Palette
     (Self : Godot.EditorInterface.EditorInterface) return Godot.EditorCommandPalette.EditorCommandPalette'Class is
      Result : aliased System.Address := System.Null_Address;
   begin
      Runtime.Call (Get_Command_Palette_Bind, "EditorInterface", "get_command_palette", 2471163807,
         Godot.Handle (Self), Runtime.NO_ARGUMENTS, Result'Address);
      return Godot.EditorCommandPalette.EditorCommandPalette'Class (Runtime.Wrap (Result,
         Godot.EditorCommandPalette.EditorCommandPalette'Tag, Counted => False, Owned => True));
   end Get_Command_Palette;

   Get_Resource_Filesystem_Bind : Runtime.Method_Cache;

   function Get_Resource_Filesystem
     (Self : Godot.EditorInterface.EditorInterface) return Godot.EditorFileSystem.EditorFileSystem'Class is
      Result : aliased System.Address := System.Null_Address;
   begin
      Runtime.Call (Get_Resource_Filesystem_Bind, "EditorInterface", "get_resource_filesystem", 780151678,
         Godot.Handle (Self), Runtime.NO_ARGUMENTS, Result'Address);
      return Godot.EditorFileSystem.EditorFileSystem'Class (Runtime.Wrap (Result,
         Godot.EditorFileSystem.EditorFileSystem'Tag, Counted => False, Owned => True));
   end Get_Resource_Filesystem;

   Get_Editor_Paths_Bind : Runtime.Method_Cache;

   function Get_Editor_Paths
     (Self : Godot.EditorInterface.EditorInterface) return Godot.EditorPaths.EditorPaths'Class is
      Result : aliased System.Address := System.Null_Address;
   begin
      Runtime.Call (Get_Editor_Paths_Bind, "EditorInterface", "get_editor_paths", 1595760068, Godot.Handle (Self),
         Runtime.NO_ARGUMENTS, Result'Address);
      return Godot.EditorPaths.EditorPaths'Class (Runtime.Wrap (Result, Godot.EditorPaths.EditorPaths'Tag,
         Counted => False, Owned => True));
   end Get_Editor_Paths;

   Get_Resource_Previewer_Bind : Runtime.Method_Cache;

   function Get_Resource_Previewer
     (Self : Godot.EditorInterface.EditorInterface) return Godot.EditorResourcePreview.EditorResourcePreview'Class is
      Result : aliased System.Address := System.Null_Address;
   begin
      Runtime.Call (Get_Resource_Previewer_Bind, "EditorInterface", "get_resource_previewer", 943486957,
         Godot.Handle (Self), Runtime.NO_ARGUMENTS, Result'Address);
      return Godot.EditorResourcePreview.EditorResourcePreview'Class (Runtime.Wrap (Result,
         Godot.EditorResourcePreview.EditorResourcePreview'Tag, Counted => False, Owned => True));
   end Get_Resource_Previewer;

   Get_Selection_Bind : Runtime.Method_Cache;

   function Get_Selection
     (Self : Godot.EditorInterface.EditorInterface) return Godot.EditorSelection.EditorSelection'Class is
      Result : aliased System.Address := System.Null_Address;
   begin
      Runtime.Call (Get_Selection_Bind, "EditorInterface", "get_selection", 2690272531, Godot.Handle (Self),
         Runtime.NO_ARGUMENTS, Result'Address);
      return Godot.EditorSelection.EditorSelection'Class (Runtime.Wrap (Result,
         Godot.EditorSelection.EditorSelection'Tag, Counted => False, Owned => True));
   end Get_Selection;

   Get_Editor_Settings_Bind : Runtime.Method_Cache;

   function Get_Editor_Settings
     (Self : Godot.EditorInterface.EditorInterface) return Godot.EditorSettings.EditorSettings'Class is
      Result : aliased System.Address := System.Null_Address;
   begin
      Runtime.Call (Get_Editor_Settings_Bind, "EditorInterface", "get_editor_settings", 4086932459,
         Godot.Handle (Self), Runtime.NO_ARGUMENTS, Result'Address);
      return Godot.EditorSettings.EditorSettings'Class (Runtime.Wrap (Result, Godot.EditorSettings.EditorSettings'Tag,
         Counted => True, Owned => True));
   end Get_Editor_Settings;

   Get_Editor_Toaster_Bind : Runtime.Method_Cache;

   function Get_Editor_Toaster
     (Self : Godot.EditorInterface.EditorInterface) return Godot.EditorToaster.EditorToaster'Class is
      Result : aliased System.Address := System.Null_Address;
   begin
      Runtime.Call (Get_Editor_Toaster_Bind, "EditorInterface", "get_editor_toaster", 3612675797, Godot.Handle (Self),
         Runtime.NO_ARGUMENTS, Result'Address);
      return Godot.EditorToaster.EditorToaster'Class (Runtime.Wrap (Result, Godot.EditorToaster.EditorToaster'Tag,
         Counted => False, Owned => True));
   end Get_Editor_Toaster;

   Get_Editor_Undo_Redo_Bind : Runtime.Method_Cache;

   function Get_Editor_Undo_Redo
     (Self : Godot.EditorInterface.EditorInterface) return Godot.EditorUndoRedoManager.EditorUndoRedoManager'Class is
      Result : aliased System.Address := System.Null_Address;
   begin
      Runtime.Call (Get_Editor_Undo_Redo_Bind, "EditorInterface", "get_editor_undo_redo", 3819628421,
         Godot.Handle (Self), Runtime.NO_ARGUMENTS, Result'Address);
      return Godot.EditorUndoRedoManager.EditorUndoRedoManager'Class (Runtime.Wrap (Result,
         Godot.EditorUndoRedoManager.EditorUndoRedoManager'Tag, Counted => False, Owned => True));
   end Get_Editor_Undo_Redo;

   Get_Scene_Paint_2d_Bind : Runtime.Method_Cache;

   function Get_Scene_Paint_2d
     (Self : Godot.EditorInterface.EditorInterface) return Godot.ScenePaint2DEditor.ScenePaint2DEditor'Class is
      Result : aliased System.Address := System.Null_Address;
   begin
      Runtime.Call (Get_Scene_Paint_2d_Bind, "EditorInterface", "get_scene_paint_2d", 4188778635, Godot.Handle (Self),
         Runtime.NO_ARGUMENTS, Result'Address);
      return Godot.ScenePaint2DEditor.ScenePaint2DEditor'Class (Runtime.Wrap (Result,
         Godot.ScenePaint2DEditor.ScenePaint2DEditor'Tag, Counted => False, Owned => True));
   end Get_Scene_Paint_2d;

   Make_Mesh_Previews_Bind : Runtime.Method_Cache;

   function Make_Mesh_Previews
     (Self         : Godot.EditorInterface.EditorInterface;
      Meshes       : Godot.GArray;
      Preview_Size : Integer) return Godot.GArray is
      Preview_Size_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Preview_Size);
      Result : aliased Godot.GArray;
   begin
      Runtime.Call (Make_Mesh_Previews_Bind, "EditorInterface", "make_mesh_previews", 878078554, Godot.Handle (Self),
         [Meshes.Value.Native'Address, Preview_Size_Argument'Address], Result.Value.Native'Address);
      return Result;
   end Make_Mesh_Previews;

   Set_Plugin_Enabled_Bind : Runtime.Method_Cache;

   procedure Set_Plugin_Enabled
     (Self    : Godot.EditorInterface.EditorInterface;
      Plugin  : Godot.GString;
      Enabled : Boolean) is
      Enabled_Argument : aliased constant Interfaces.Unsigned_8 := Boolean'Pos (Enabled);
   begin
      Runtime.Call (Set_Plugin_Enabled_Bind, "EditorInterface", "set_plugin_enabled", 2678287736, Godot.Handle (Self),
         [Plugin.Value.Native'Address, Enabled_Argument'Address], System.Null_Address);
   end Set_Plugin_Enabled;

   Is_Plugin_Enabled_Bind : Runtime.Method_Cache;

   function Is_Plugin_Enabled (Self : Godot.EditorInterface.EditorInterface; Plugin : Godot.GString) return Boolean is
      Result : aliased Interfaces.Unsigned_8 := 0;
   begin
      Runtime.Call (Is_Plugin_Enabled_Bind, "EditorInterface", "is_plugin_enabled", 3927539163, Godot.Handle (Self),
         [Plugin.Value.Native'Address], Result'Address);
      return Result /= 0;
   end Is_Plugin_Enabled;

   Get_Editor_Theme_Bind : Runtime.Method_Cache;

   function Get_Editor_Theme (Self : Godot.EditorInterface.EditorInterface) return Godot.Theme.Theme'Class is
      Result : aliased System.Address := System.Null_Address;
   begin
      Runtime.Call (Get_Editor_Theme_Bind, "EditorInterface", "get_editor_theme", 3846893731, Godot.Handle (Self),
         Runtime.NO_ARGUMENTS, Result'Address);
      return Godot.Theme.Theme'Class (Runtime.Wrap (Result, Godot.Theme.Theme'Tag, Counted => True, Owned => True));
   end Get_Editor_Theme;

   Get_Base_Control_Bind : Runtime.Method_Cache;

   function Get_Base_Control (Self : Godot.EditorInterface.EditorInterface) return Godot.Control.Control'Class is
      Result : aliased System.Address := System.Null_Address;
   begin
      Runtime.Call (Get_Base_Control_Bind, "EditorInterface", "get_base_control", 2783021301, Godot.Handle (Self),
         Runtime.NO_ARGUMENTS, Result'Address);
      return Godot.Control.Control'Class (Runtime.Wrap (Result, Godot.Control.Control'Tag, Counted => False,
         Owned => True));
   end Get_Base_Control;

   Get_Script_Editor_Bind : Runtime.Method_Cache;

   function Get_Script_Editor
     (Self : Godot.EditorInterface.EditorInterface) return Godot.ScriptEditor.ScriptEditor'Class is
      Result : aliased System.Address := System.Null_Address;
   begin
      Runtime.Call (Get_Script_Editor_Bind, "EditorInterface", "get_script_editor", 90868003, Godot.Handle (Self),
         Runtime.NO_ARGUMENTS, Result'Address);
      return Godot.ScriptEditor.ScriptEditor'Class (Runtime.Wrap (Result, Godot.ScriptEditor.ScriptEditor'Tag,
         Counted => False, Owned => True));
   end Get_Script_Editor;

   Get_Editor_Viewport_2d_Bind : Runtime.Method_Cache;

   function Get_Editor_Viewport_2d
     (Self : Godot.EditorInterface.EditorInterface) return Godot.SubViewport.SubViewport'Class is
      Result : aliased System.Address := System.Null_Address;
   begin
      Runtime.Call (Get_Editor_Viewport_2d_Bind, "EditorInterface", "get_editor_viewport_2d", 3750751911,
         Godot.Handle (Self), Runtime.NO_ARGUMENTS, Result'Address);
      return Godot.SubViewport.SubViewport'Class (Runtime.Wrap (Result, Godot.SubViewport.SubViewport'Tag,
         Counted => False, Owned => True));
   end Get_Editor_Viewport_2d;

   Get_Editor_Viewport_3d_Bind : Runtime.Method_Cache;

   function Get_Editor_Viewport_3d
     (Self : Godot.EditorInterface.EditorInterface;
      Idx  : Integer := 0) return Godot.SubViewport.SubViewport'Class is
      Idx_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Idx);
      Result : aliased System.Address := System.Null_Address;
   begin
      Runtime.Call (Get_Editor_Viewport_3d_Bind, "EditorInterface", "get_editor_viewport_3d", 1970834490,
         Godot.Handle (Self), [Idx_Argument'Address], Result'Address);
      return Godot.SubViewport.SubViewport'Class (Runtime.Wrap (Result, Godot.SubViewport.SubViewport'Tag,
         Counted => False, Owned => True));
   end Get_Editor_Viewport_3d;

   Get_Editor_Main_Screen_Bind : Runtime.Method_Cache;

   function Get_Editor_Main_Screen
     (Self : Godot.EditorInterface.EditorInterface) return Godot.VBoxContainer.VBoxContainer'Class is
      Result : aliased System.Address := System.Null_Address;
   begin
      Runtime.Call (Get_Editor_Main_Screen_Bind, "EditorInterface", "get_editor_main_screen", 1706218421,
         Godot.Handle (Self), Runtime.NO_ARGUMENTS, Result'Address);
      return Godot.VBoxContainer.VBoxContainer'Class (Runtime.Wrap (Result, Godot.VBoxContainer.VBoxContainer'Tag,
         Counted => False, Owned => True));
   end Get_Editor_Main_Screen;

   Set_Main_Screen_Editor_Bind : Runtime.Method_Cache;

   procedure Set_Main_Screen_Editor (Self : Godot.EditorInterface.EditorInterface; Name : Godot.GString) is
   begin
      Runtime.Call (Set_Main_Screen_Editor_Bind, "EditorInterface", "set_main_screen_editor", 83702148,
         Godot.Handle (Self), [Name.Value.Native'Address], System.Null_Address);
   end Set_Main_Screen_Editor;

   Get_Dock_By_Name_Bind : Runtime.Method_Cache;

   function Get_Dock_By_Name
     (Self : Godot.EditorInterface.EditorInterface;
      Name : Godot.GString) return Godot.EditorDock.EditorDock'Class is
      Result : aliased System.Address := System.Null_Address;
   begin
      Runtime.Call (Get_Dock_By_Name_Bind, "EditorInterface", "get_dock_by_name", 2597074523, Godot.Handle (Self),
         [Name.Value.Native'Address], Result'Address);
      return Godot.EditorDock.EditorDock'Class (Runtime.Wrap (Result, Godot.EditorDock.EditorDock'Tag,
         Counted => False, Owned => True));
   end Get_Dock_By_Name;

   Set_Distraction_Free_Mode_Bind : Runtime.Method_Cache;

   procedure Set_Distraction_Free_Mode (Self : Godot.EditorInterface.EditorInterface; Enter : Boolean) is
      Enter_Argument : aliased constant Interfaces.Unsigned_8 := Boolean'Pos (Enter);
   begin
      Runtime.Call (Set_Distraction_Free_Mode_Bind, "EditorInterface", "set_distraction_free_mode", 2586408642,
         Godot.Handle (Self), [Enter_Argument'Address], System.Null_Address);
   end Set_Distraction_Free_Mode;

   Is_Distraction_Free_Mode_Enabled_Bind : Runtime.Method_Cache;

   function Is_Distraction_Free_Mode_Enabled (Self : Godot.EditorInterface.EditorInterface) return Boolean is
      Result : aliased Interfaces.Unsigned_8 := 0;
   begin
      Runtime.Call (Is_Distraction_Free_Mode_Enabled_Bind, "EditorInterface", "is_distraction_free_mode_enabled",
         36873697, Godot.Handle (Self), Runtime.NO_ARGUMENTS, Result'Address);
      return Result /= 0;
   end Is_Distraction_Free_Mode_Enabled;

   Is_Multi_Window_Enabled_Bind : Runtime.Method_Cache;

   function Is_Multi_Window_Enabled (Self : Godot.EditorInterface.EditorInterface) return Boolean is
      Result : aliased Interfaces.Unsigned_8 := 0;
   begin
      Runtime.Call (Is_Multi_Window_Enabled_Bind, "EditorInterface", "is_multi_window_enabled", 36873697,
         Godot.Handle (Self), Runtime.NO_ARGUMENTS, Result'Address);
      return Result /= 0;
   end Is_Multi_Window_Enabled;

   Get_Editor_Scale_Bind : Runtime.Method_Cache;

   function Get_Editor_Scale (Self : Godot.EditorInterface.EditorInterface) return Float is
      Result : aliased Long_Float := 0.0;
   begin
      Runtime.Call (Get_Editor_Scale_Bind, "EditorInterface", "get_editor_scale", 1740695150, Godot.Handle (Self),
         Runtime.NO_ARGUMENTS, Result'Address);
      return Float (Result);
   end Get_Editor_Scale;

   Get_Editor_Language_Bind : Runtime.Method_Cache;

   function Get_Editor_Language (Self : Godot.EditorInterface.EditorInterface) return Godot.GString is
      Result : aliased Godot.GString;
   begin
      Runtime.Call (Get_Editor_Language_Bind, "EditorInterface", "get_editor_language", 201670096,
         Godot.Handle (Self), Runtime.NO_ARGUMENTS, Result.Value.Native'Address);
      return Result;
   end Get_Editor_Language;

   Is_Node_3d_Snap_Enabled_Bind : Runtime.Method_Cache;

   function Is_Node_3d_Snap_Enabled (Self : Godot.EditorInterface.EditorInterface) return Boolean is
      Result : aliased Interfaces.Unsigned_8 := 0;
   begin
      Runtime.Call (Is_Node_3d_Snap_Enabled_Bind, "EditorInterface", "is_node_3d_snap_enabled", 36873697,
         Godot.Handle (Self), Runtime.NO_ARGUMENTS, Result'Address);
      return Result /= 0;
   end Is_Node_3d_Snap_Enabled;

   Get_Node_3d_Translate_Snap_Bind : Runtime.Method_Cache;

   function Get_Node_3d_Translate_Snap (Self : Godot.EditorInterface.EditorInterface) return Float is
      Result : aliased Long_Float := 0.0;
   begin
      Runtime.Call (Get_Node_3d_Translate_Snap_Bind, "EditorInterface", "get_node_3d_translate_snap", 1740695150,
         Godot.Handle (Self), Runtime.NO_ARGUMENTS, Result'Address);
      return Float (Result);
   end Get_Node_3d_Translate_Snap;

   Get_Node_3d_Rotate_Snap_Bind : Runtime.Method_Cache;

   function Get_Node_3d_Rotate_Snap (Self : Godot.EditorInterface.EditorInterface) return Float is
      Result : aliased Long_Float := 0.0;
   begin
      Runtime.Call (Get_Node_3d_Rotate_Snap_Bind, "EditorInterface", "get_node_3d_rotate_snap", 1740695150,
         Godot.Handle (Self), Runtime.NO_ARGUMENTS, Result'Address);
      return Float (Result);
   end Get_Node_3d_Rotate_Snap;

   Get_Node_3d_Scale_Snap_Bind : Runtime.Method_Cache;

   function Get_Node_3d_Scale_Snap (Self : Godot.EditorInterface.EditorInterface) return Float is
      Result : aliased Long_Float := 0.0;
   begin
      Runtime.Call (Get_Node_3d_Scale_Snap_Bind, "EditorInterface", "get_node_3d_scale_snap", 1740695150,
         Godot.Handle (Self), Runtime.NO_ARGUMENTS, Result'Address);
      return Float (Result);
   end Get_Node_3d_Scale_Snap;

   Popup_Dialog_Bind : Runtime.Method_Cache;

   procedure Popup_Dialog
     (Self   : Godot.EditorInterface.EditorInterface;
      Dialog : Godot.Window.Window'Class;
      Rect   : Godot.Rect2i := Godot.Rect2i'((0, 0), (0, 0))) is
      Dialog_Argument : aliased constant System.Address := Godot.Handle (Dialog);
      Rect_Argument : aliased constant Godot.Rect2i := Rect;
   begin
      Runtime.Call (Popup_Dialog_Bind, "EditorInterface", "popup_dialog", 2015770942, Godot.Handle (Self),
         [Dialog_Argument'Address, Rect_Argument'Address], System.Null_Address);
   end Popup_Dialog;

   Popup_Dialog_Centered_Bind : Runtime.Method_Cache;

   procedure Popup_Dialog_Centered
     (Self    : Godot.EditorInterface.EditorInterface;
      Dialog  : Godot.Window.Window'Class;
      Minsize : Godot.Vector2i := Godot.Vector2i'(0, 0)) is
      Dialog_Argument : aliased constant System.Address := Godot.Handle (Dialog);
      Minsize_Argument : aliased constant Godot.Vector2i := Minsize;
   begin
      Runtime.Call (Popup_Dialog_Centered_Bind, "EditorInterface", "popup_dialog_centered", 346557367,
         Godot.Handle (Self), [Dialog_Argument'Address, Minsize_Argument'Address], System.Null_Address);
   end Popup_Dialog_Centered;

   Popup_Dialog_Centered_Ratio_Bind : Runtime.Method_Cache;

   procedure Popup_Dialog_Centered_Ratio
     (Self   : Godot.EditorInterface.EditorInterface;
      Dialog : Godot.Window.Window'Class;
      Ratio  : Float := 0.8) is
      Dialog_Argument : aliased constant System.Address := Godot.Handle (Dialog);
      Ratio_Argument : aliased constant Long_Float := Long_Float (Ratio);
   begin
      Runtime.Call (Popup_Dialog_Centered_Ratio_Bind, "EditorInterface", "popup_dialog_centered_ratio", 2093669136,
         Godot.Handle (Self), [Dialog_Argument'Address, Ratio_Argument'Address], System.Null_Address);
   end Popup_Dialog_Centered_Ratio;

   Popup_Dialog_Centered_Clamped_Bind : Runtime.Method_Cache;

   procedure Popup_Dialog_Centered_Clamped
     (Self           : Godot.EditorInterface.EditorInterface;
      Dialog         : Godot.Window.Window'Class;
      Minsize        : Godot.Vector2i := Godot.Vector2i'(0, 0);
      Fallback_Ratio : Float := 0.75) is
      Dialog_Argument : aliased constant System.Address := Godot.Handle (Dialog);
      Minsize_Argument : aliased constant Godot.Vector2i := Minsize;
      Fallback_Ratio_Argument : aliased constant Long_Float := Long_Float (Fallback_Ratio);
   begin
      Runtime.Call (Popup_Dialog_Centered_Clamped_Bind, "EditorInterface", "popup_dialog_centered_clamped",
         3763385571, Godot.Handle (Self), [Dialog_Argument'Address, Minsize_Argument'Address,
         Fallback_Ratio_Argument'Address], System.Null_Address);
   end Popup_Dialog_Centered_Clamped;

   Get_Current_Feature_Profile_Bind : Runtime.Method_Cache;

   function Get_Current_Feature_Profile (Self : Godot.EditorInterface.EditorInterface) return Godot.GString is
      Result : aliased Godot.GString;
   begin
      Runtime.Call (Get_Current_Feature_Profile_Bind, "EditorInterface", "get_current_feature_profile", 201670096,
         Godot.Handle (Self), Runtime.NO_ARGUMENTS, Result.Value.Native'Address);
      return Result;
   end Get_Current_Feature_Profile;

   Set_Current_Feature_Profile_Bind : Runtime.Method_Cache;

   procedure Set_Current_Feature_Profile (Self : Godot.EditorInterface.EditorInterface; Profile_Name : Godot.GString) is
   begin
      Runtime.Call (Set_Current_Feature_Profile_Bind, "EditorInterface", "set_current_feature_profile", 83702148,
         Godot.Handle (Self), [Profile_Name.Value.Native'Address], System.Null_Address);
   end Set_Current_Feature_Profile;

   Popup_Node_Selector_Bind : Runtime.Method_Cache;

   procedure Popup_Node_Selector
     (Self          : Godot.EditorInterface.EditorInterface;
      Callback      : Godot.Callable;
      Valid_Types   : Godot.GArray;
      Current_Value : Godot.Node.Node'Class) is
      Current_Value_Argument : aliased constant System.Address := Godot.Handle (Current_Value);
   begin
      Runtime.Call (Popup_Node_Selector_Bind, "EditorInterface", "popup_node_selector", 2444591477,
         Godot.Handle (Self), [Callback.Value.Native'Address, Valid_Types.Value.Native'Address,
         Current_Value_Argument'Address], System.Null_Address);
   end Popup_Node_Selector;

   Popup_Property_Selector_Bind : Runtime.Method_Cache;

   procedure Popup_Property_Selector
     (Self          : Godot.EditorInterface.EditorInterface;
      Object_Value  : Godot.Object.Object'Class;
      Callback      : Godot.Callable;
      Type_Filter   : Godot.PackedInt32Array := Godot.Empty;
      Current_Value : Godot.GString := +"") is
      Object_Value_Argument : aliased constant System.Address := Godot.Handle (Object_Value);
   begin
      Runtime.Call (Popup_Property_Selector_Bind, "EditorInterface", "popup_property_selector", 2955609011,
         Godot.Handle (Self), [Object_Value_Argument'Address, Callback.Value.Native'Address,
         Type_Filter.Value.Native'Address, Current_Value.Value.Native'Address], System.Null_Address);
   end Popup_Property_Selector;

   Popup_Method_Selector_Bind : Runtime.Method_Cache;

   procedure Popup_Method_Selector
     (Self          : Godot.EditorInterface.EditorInterface;
      Object_Value  : Godot.Object.Object'Class;
      Callback      : Godot.Callable;
      Current_Value : Godot.GString := +"") is
      Object_Value_Argument : aliased constant System.Address := Godot.Handle (Object_Value);
   begin
      Runtime.Call (Popup_Method_Selector_Bind, "EditorInterface", "popup_method_selector", 3585505226,
         Godot.Handle (Self), [Object_Value_Argument'Address, Callback.Value.Native'Address,
         Current_Value.Value.Native'Address], System.Null_Address);
   end Popup_Method_Selector;

   Popup_Quick_Open_Bind : Runtime.Method_Cache;

   procedure Popup_Quick_Open
     (Self       : Godot.EditorInterface.EditorInterface;
      Callback   : Godot.Callable;
      Base_Types : Godot.GArray) is
   begin
      Runtime.Call (Popup_Quick_Open_Bind, "EditorInterface", "popup_quick_open", 2271411043, Godot.Handle (Self),
         [Callback.Value.Native'Address, Base_Types.Value.Native'Address], System.Null_Address);
   end Popup_Quick_Open;

   Popup_Create_Dialog_Bind : Runtime.Method_Cache;

   procedure Popup_Create_Dialog
     (Self           : Godot.EditorInterface.EditorInterface;
      Callback       : Godot.Callable;
      Base_Type      : Godot.StringName := +"";
      Current_Type   : Godot.GString := +"";
      Dialog_Title   : Godot.GString := +"";
      Type_Blocklist : Godot.GArray) is
   begin
      Runtime.Call (Popup_Create_Dialog_Bind, "EditorInterface", "popup_create_dialog", 495277124,
         Godot.Handle (Self), [Callback.Value.Native'Address, Base_Type.Value.Native'Address,
         Current_Type.Value.Native'Address, Dialog_Title.Value.Native'Address, Type_Blocklist.Value.Native'Address],
         System.Null_Address);
   end Popup_Create_Dialog;

   Get_File_System_Dock_Bind : Runtime.Method_Cache;

   function Get_File_System_Dock
     (Self : Godot.EditorInterface.EditorInterface) return Godot.FileSystemDock.FileSystemDock'Class is
      Result : aliased System.Address := System.Null_Address;
   begin
      Runtime.Call (Get_File_System_Dock_Bind, "EditorInterface", "get_file_system_dock", 3751012327,
         Godot.Handle (Self), Runtime.NO_ARGUMENTS, Result'Address);
      return Godot.FileSystemDock.FileSystemDock'Class (Runtime.Wrap (Result, Godot.FileSystemDock.FileSystemDock'Tag,
         Counted => False, Owned => True));
   end Get_File_System_Dock;

   Select_File_Bind : Runtime.Method_Cache;

   procedure Select_File (Self : Godot.EditorInterface.EditorInterface; File : Godot.GString) is
   begin
      Runtime.Call (Select_File_Bind, "EditorInterface", "select_file", 83702148, Godot.Handle (Self),
         [File.Value.Native'Address], System.Null_Address);
   end Select_File;

   Get_Selected_Paths_Bind : Runtime.Method_Cache;

   function Get_Selected_Paths (Self : Godot.EditorInterface.EditorInterface) return Godot.PackedStringArray is
      Result : aliased Godot.PackedStringArray;
   begin
      Runtime.Call (Get_Selected_Paths_Bind, "EditorInterface", "get_selected_paths", 1139954409, Godot.Handle (Self),
         Runtime.NO_ARGUMENTS, Result.Value.Native'Address);
      return Result;
   end Get_Selected_Paths;

   Get_Current_Path_Bind : Runtime.Method_Cache;

   function Get_Current_Path (Self : Godot.EditorInterface.EditorInterface) return Godot.GString is
      Result : aliased Godot.GString;
   begin
      Runtime.Call (Get_Current_Path_Bind, "EditorInterface", "get_current_path", 201670096, Godot.Handle (Self),
         Runtime.NO_ARGUMENTS, Result.Value.Native'Address);
      return Result;
   end Get_Current_Path;

   Get_Current_Directory_Bind : Runtime.Method_Cache;

   function Get_Current_Directory (Self : Godot.EditorInterface.EditorInterface) return Godot.GString is
      Result : aliased Godot.GString;
   begin
      Runtime.Call (Get_Current_Directory_Bind, "EditorInterface", "get_current_directory", 201670096,
         Godot.Handle (Self), Runtime.NO_ARGUMENTS, Result.Value.Native'Address);
      return Result;
   end Get_Current_Directory;

   Get_Inspector_Bind : Runtime.Method_Cache;

   function Get_Inspector
     (Self : Godot.EditorInterface.EditorInterface) return Godot.EditorInspector.EditorInspector'Class is
      Result : aliased System.Address := System.Null_Address;
   begin
      Runtime.Call (Get_Inspector_Bind, "EditorInterface", "get_inspector", 3517113938, Godot.Handle (Self),
         Runtime.NO_ARGUMENTS, Result'Address);
      return Godot.EditorInspector.EditorInspector'Class (Runtime.Wrap (Result,
         Godot.EditorInspector.EditorInspector'Tag, Counted => False, Owned => True));
   end Get_Inspector;

   Inspect_Object_Bind : Runtime.Method_Cache;

   procedure Inspect_Object
     (Self           : Godot.EditorInterface.EditorInterface;
      Object_Value   : Godot.Object.Object'Class;
      For_Property   : Godot.GString := +"";
      Inspector_Only : Boolean := False) is
      Object_Value_Argument : aliased constant System.Address := Godot.Handle (Object_Value);
      Inspector_Only_Argument : aliased constant Interfaces.Unsigned_8 := Boolean'Pos (Inspector_Only);
   begin
      Runtime.Call (Inspect_Object_Bind, "EditorInterface", "inspect_object", 127962172, Godot.Handle (Self),
         [Object_Value_Argument'Address, For_Property.Value.Native'Address, Inspector_Only_Argument'Address],
         System.Null_Address);
   end Inspect_Object;

   Edit_Resource_Bind : Runtime.Method_Cache;

   procedure Edit_Resource
     (Self           : Godot.EditorInterface.EditorInterface;
      Resource_Value : Godot.Resource.Resource'Class) is
      Resource_Value_Argument : aliased constant System.Address := Godot.Handle (Resource_Value);
   begin
      Runtime.Call (Edit_Resource_Bind, "EditorInterface", "edit_resource", 968641751, Godot.Handle (Self),
         [Resource_Value_Argument'Address], System.Null_Address);
   end Edit_Resource;

   Edit_Node_Bind : Runtime.Method_Cache;

   procedure Edit_Node (Self : Godot.EditorInterface.EditorInterface; Node_Value : Godot.Node.Node'Class) is
      Node_Value_Argument : aliased constant System.Address := Godot.Handle (Node_Value);
   begin
      Runtime.Call (Edit_Node_Bind, "EditorInterface", "edit_node", 1078189570, Godot.Handle (Self),
         [Node_Value_Argument'Address], System.Null_Address);
   end Edit_Node;

   Edit_Script_Bind : Runtime.Method_Cache;

   procedure Edit_Script
     (Self         : Godot.EditorInterface.EditorInterface;
      Script_Value : Godot.Script.Script'Class;
      Line         : Integer := -1;
      Column       : Integer := 0;
      Grab_Focus   : Boolean := True) is
      Script_Value_Argument : aliased constant System.Address := Godot.Handle (Script_Value);
      Line_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Line);
      Column_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Column);
      Grab_Focus_Argument : aliased constant Interfaces.Unsigned_8 := Boolean'Pos (Grab_Focus);
   begin
      Runtime.Call (Edit_Script_Bind, "EditorInterface", "edit_script", 219829402, Godot.Handle (Self),
         [Script_Value_Argument'Address, Line_Argument'Address, Column_Argument'Address, Grab_Focus_Argument'Address],
         System.Null_Address);
   end Edit_Script;

   Open_Scene_From_Path_Bind : Runtime.Method_Cache;

   procedure Open_Scene_From_Path
     (Self           : Godot.EditorInterface.EditorInterface;
      Scene_Filepath : Godot.GString;
      Set_Inherited  : Boolean := False) is
      Set_Inherited_Argument : aliased constant Interfaces.Unsigned_8 := Boolean'Pos (Set_Inherited);
   begin
      Runtime.Call (Open_Scene_From_Path_Bind, "EditorInterface", "open_scene_from_path", 1168363258,
         Godot.Handle (Self), [Scene_Filepath.Value.Native'Address, Set_Inherited_Argument'Address],
         System.Null_Address);
   end Open_Scene_From_Path;

   Reload_Scene_From_Path_Bind : Runtime.Method_Cache;

   procedure Reload_Scene_From_Path (Self : Godot.EditorInterface.EditorInterface; Scene_Filepath : Godot.GString) is
   begin
      Runtime.Call (Reload_Scene_From_Path_Bind, "EditorInterface", "reload_scene_from_path", 83702148,
         Godot.Handle (Self), [Scene_Filepath.Value.Native'Address], System.Null_Address);
   end Reload_Scene_From_Path;

   Set_Object_Edited_Bind : Runtime.Method_Cache;

   procedure Set_Object_Edited
     (Self         : Godot.EditorInterface.EditorInterface;
      Object_Value : Godot.Object.Object'Class;
      Edited       : Boolean) is
      Object_Value_Argument : aliased constant System.Address := Godot.Handle (Object_Value);
      Edited_Argument : aliased constant Interfaces.Unsigned_8 := Boolean'Pos (Edited);
   begin
      Runtime.Call (Set_Object_Edited_Bind, "EditorInterface", "set_object_edited", 1462101905, Godot.Handle (Self),
         [Object_Value_Argument'Address, Edited_Argument'Address], System.Null_Address);
   end Set_Object_Edited;

   Is_Object_Edited_Bind : Runtime.Method_Cache;

   function Is_Object_Edited
     (Self         : Godot.EditorInterface.EditorInterface;
      Object_Value : Godot.Object.Object'Class) return Boolean is
      Object_Value_Argument : aliased constant System.Address := Godot.Handle (Object_Value);
      Result : aliased Interfaces.Unsigned_8 := 0;
   begin
      Runtime.Call (Is_Object_Edited_Bind, "EditorInterface", "is_object_edited", 397768994, Godot.Handle (Self),
         [Object_Value_Argument'Address], Result'Address);
      return Result /= 0;
   end Is_Object_Edited;

   Get_Open_Scenes_Bind : Runtime.Method_Cache;

   function Get_Open_Scenes (Self : Godot.EditorInterface.EditorInterface) return Godot.PackedStringArray is
      Result : aliased Godot.PackedStringArray;
   begin
      Runtime.Call (Get_Open_Scenes_Bind, "EditorInterface", "get_open_scenes", 1139954409, Godot.Handle (Self),
         Runtime.NO_ARGUMENTS, Result.Value.Native'Address);
      return Result;
   end Get_Open_Scenes;

   Get_Unsaved_Scenes_Bind : Runtime.Method_Cache;

   function Get_Unsaved_Scenes (Self : Godot.EditorInterface.EditorInterface) return Godot.PackedStringArray is
      Result : aliased Godot.PackedStringArray;
   begin
      Runtime.Call (Get_Unsaved_Scenes_Bind, "EditorInterface", "get_unsaved_scenes", 1139954409, Godot.Handle (Self),
         Runtime.NO_ARGUMENTS, Result.Value.Native'Address);
      return Result;
   end Get_Unsaved_Scenes;

   Get_Open_Scene_Roots_Bind : Runtime.Method_Cache;

   function Get_Open_Scene_Roots (Self : Godot.EditorInterface.EditorInterface) return Godot.GArray is
      Result : aliased Godot.GArray;
   begin
      Runtime.Call (Get_Open_Scene_Roots_Bind, "EditorInterface", "get_open_scene_roots", 3995934104,
         Godot.Handle (Self), Runtime.NO_ARGUMENTS, Result.Value.Native'Address);
      return Result;
   end Get_Open_Scene_Roots;

   Get_Edited_Scene_Root_Bind : Runtime.Method_Cache;

   function Get_Edited_Scene_Root (Self : Godot.EditorInterface.EditorInterface) return Godot.Node.Node'Class is
      Result : aliased System.Address := System.Null_Address;
   begin
      Runtime.Call (Get_Edited_Scene_Root_Bind, "EditorInterface", "get_edited_scene_root", 3160264692,
         Godot.Handle (Self), Runtime.NO_ARGUMENTS, Result'Address);
      return Godot.Node.Node'Class (Runtime.Wrap (Result, Godot.Node.Node'Tag, Counted => False, Owned => True));
   end Get_Edited_Scene_Root;

   Add_Root_Node_Bind : Runtime.Method_Cache;

   procedure Add_Root_Node (Self : Godot.EditorInterface.EditorInterface; Node_Value : Godot.Node.Node'Class) is
      Node_Value_Argument : aliased constant System.Address := Godot.Handle (Node_Value);
   begin
      Runtime.Call (Add_Root_Node_Bind, "EditorInterface", "add_root_node", 1078189570, Godot.Handle (Self),
         [Node_Value_Argument'Address], System.Null_Address);
   end Add_Root_Node;

   Save_Scene_Bind : Runtime.Method_Cache;

   function Save_Scene (Self : Godot.EditorInterface.EditorInterface) return Godot.Global_Scope.Error is
      Result : aliased Interfaces.Integer_64 := 0;
   begin
      Runtime.Call (Save_Scene_Bind, "EditorInterface", "save_scene", 166280745, Godot.Handle (Self),
         Runtime.NO_ARGUMENTS, Result'Address);
      return Godot.Global_Scope.Error'Enum_Val (Result);
   end Save_Scene;

   Save_Scene_As_Bind : Runtime.Method_Cache;

   procedure Save_Scene_As
     (Self         : Godot.EditorInterface.EditorInterface;
      Path         : Godot.GString;
      With_Preview : Boolean := True) is
      With_Preview_Argument : aliased constant Interfaces.Unsigned_8 := Boolean'Pos (With_Preview);
   begin
      Runtime.Call (Save_Scene_As_Bind, "EditorInterface", "save_scene_as", 3647332257, Godot.Handle (Self),
         [Path.Value.Native'Address, With_Preview_Argument'Address], System.Null_Address);
   end Save_Scene_As;

   Save_All_Scenes_Bind : Runtime.Method_Cache;

   procedure Save_All_Scenes (Self : Godot.EditorInterface.EditorInterface) is
   begin
      Runtime.Call (Save_All_Scenes_Bind, "EditorInterface", "save_all_scenes", 3218959716, Godot.Handle (Self),
         Runtime.NO_ARGUMENTS, System.Null_Address);
   end Save_All_Scenes;

   Close_Scene_Bind : Runtime.Method_Cache;

   function Close_Scene (Self : Godot.EditorInterface.EditorInterface) return Godot.Global_Scope.Error is
      Result : aliased Interfaces.Integer_64 := 0;
   begin
      Runtime.Call (Close_Scene_Bind, "EditorInterface", "close_scene", 166280745, Godot.Handle (Self),
         Runtime.NO_ARGUMENTS, Result'Address);
      return Godot.Global_Scope.Error'Enum_Val (Result);
   end Close_Scene;

   Mark_Scene_As_Unsaved_Bind : Runtime.Method_Cache;

   procedure Mark_Scene_As_Unsaved (Self : Godot.EditorInterface.EditorInterface) is
   begin
      Runtime.Call (Mark_Scene_As_Unsaved_Bind, "EditorInterface", "mark_scene_as_unsaved", 3218959716,
         Godot.Handle (Self), Runtime.NO_ARGUMENTS, System.Null_Address);
   end Mark_Scene_As_Unsaved;

   Play_Main_Scene_Bind : Runtime.Method_Cache;

   procedure Play_Main_Scene (Self : Godot.EditorInterface.EditorInterface) is
   begin
      Runtime.Call (Play_Main_Scene_Bind, "EditorInterface", "play_main_scene", 3218959716, Godot.Handle (Self),
         Runtime.NO_ARGUMENTS, System.Null_Address);
   end Play_Main_Scene;

   Play_Current_Scene_Bind : Runtime.Method_Cache;

   procedure Play_Current_Scene (Self : Godot.EditorInterface.EditorInterface) is
   begin
      Runtime.Call (Play_Current_Scene_Bind, "EditorInterface", "play_current_scene", 3218959716, Godot.Handle (Self),
         Runtime.NO_ARGUMENTS, System.Null_Address);
   end Play_Current_Scene;

   Play_Custom_Scene_Bind : Runtime.Method_Cache;

   procedure Play_Custom_Scene (Self : Godot.EditorInterface.EditorInterface; Scene_Filepath : Godot.GString) is
   begin
      Runtime.Call (Play_Custom_Scene_Bind, "EditorInterface", "play_custom_scene", 83702148, Godot.Handle (Self),
         [Scene_Filepath.Value.Native'Address], System.Null_Address);
   end Play_Custom_Scene;

   Stop_Playing_Scene_Bind : Runtime.Method_Cache;

   procedure Stop_Playing_Scene (Self : Godot.EditorInterface.EditorInterface) is
   begin
      Runtime.Call (Stop_Playing_Scene_Bind, "EditorInterface", "stop_playing_scene", 3218959716, Godot.Handle (Self),
         Runtime.NO_ARGUMENTS, System.Null_Address);
   end Stop_Playing_Scene;

   Is_Playing_Scene_Bind : Runtime.Method_Cache;

   function Is_Playing_Scene (Self : Godot.EditorInterface.EditorInterface) return Boolean is
      Result : aliased Interfaces.Unsigned_8 := 0;
   begin
      Runtime.Call (Is_Playing_Scene_Bind, "EditorInterface", "is_playing_scene", 36873697, Godot.Handle (Self),
         Runtime.NO_ARGUMENTS, Result'Address);
      return Result /= 0;
   end Is_Playing_Scene;

   Get_Playing_Scene_Bind : Runtime.Method_Cache;

   function Get_Playing_Scene (Self : Godot.EditorInterface.EditorInterface) return Godot.GString is
      Result : aliased Godot.GString;
   begin
      Runtime.Call (Get_Playing_Scene_Bind, "EditorInterface", "get_playing_scene", 201670096, Godot.Handle (Self),
         Runtime.NO_ARGUMENTS, Result.Value.Native'Address);
      return Result;
   end Get_Playing_Scene;

   Set_Movie_Maker_Enabled_Bind : Runtime.Method_Cache;

   procedure Set_Movie_Maker_Enabled (Self : Godot.EditorInterface.EditorInterface; Enabled : Boolean) is
      Enabled_Argument : aliased constant Interfaces.Unsigned_8 := Boolean'Pos (Enabled);
   begin
      Runtime.Call (Set_Movie_Maker_Enabled_Bind, "EditorInterface", "set_movie_maker_enabled", 2586408642,
         Godot.Handle (Self), [Enabled_Argument'Address], System.Null_Address);
   end Set_Movie_Maker_Enabled;

   Is_Movie_Maker_Enabled_Bind : Runtime.Method_Cache;

   function Is_Movie_Maker_Enabled (Self : Godot.EditorInterface.EditorInterface) return Boolean is
      Result : aliased Interfaces.Unsigned_8 := 0;
   begin
      Runtime.Call (Is_Movie_Maker_Enabled_Bind, "EditorInterface", "is_movie_maker_enabled", 36873697,
         Godot.Handle (Self), Runtime.NO_ARGUMENTS, Result'Address);
      return Result /= 0;
   end Is_Movie_Maker_Enabled;

   package body Extension is

      package Conversions is new System.Address_To_Access_Conversions (Extended);
      procedure Deallocate is new Ada.Unchecked_Deallocation (Extended, Conversions.Object_Pointer);

      Class : Registry.Class_Access;

      function New_Instance (Object : System.Address) return System.Address is
         Instance : constant Conversions.Object_Pointer := new Extended;
      begin
         Godot.Wrapper (Instance.all).Handle := Object;
         return Conversions.To_Address (Instance);
      end New_Instance;

      procedure Free_Instance (Instance : System.Address) is
         Pointer : Conversions.Object_Pointer := Conversions.To_Pointer (Instance);
      begin
         Godot.Wrapper (Pointer.all).Handle := System.Null_Address;
         Deallocate (Pointer);
      end Free_Instance;


      procedure Register is
      begin
         Class := Registry.New_Class (Name, "EditorInterface", New_Instance'Unrestricted_Access,
           Free_Instance'Unrestricted_Access, Runs_In_Editor);
         Registry.Register (Class);
      end Register;

      function Get (Item : Godot.Wrapper'Class) return access Extended is
        (Conversions.To_Pointer (Registry.Instance_Of (Godot.Handle (Item), Class)));

   end Extension;

   procedure Register is
   begin
      Runtime.Register_Class ("EditorInterface", Godot.EditorInterface.EditorInterface'Tag, Make'Access);
   end Register;

begin
   Register;
end Godot.EditorInterface;
