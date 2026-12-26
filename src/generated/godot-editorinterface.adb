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
        EditorInterface'Tag, Owned => False));
   end Singleton;

   Is_Exiting_Bind : Runtime.Method_Cache;

   function Is_Exiting (Self : Godot.EditorInterface.EditorInterface) return Boolean is
      Result : aliased Interfaces.Unsigned_8 := 0;
   begin
      Runtime.Call (Is_Exiting_Bind, "EditorInterface", "is_exiting", 36873697,
         Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, Result'Address);
      return Result /= 0;
   end Is_Exiting;

   Restart_Editor_Bind : Runtime.Method_Cache;

   procedure Restart_Editor (Self : Godot.EditorInterface.EditorInterface; Save : Boolean := True) is
      Save_Argument : aliased constant Interfaces.Unsigned_8 := Boolean'Pos (Save);
   begin
      Runtime.Call (Restart_Editor_Bind, "EditorInterface", "restart_editor", 3216645846,
         Runtime.Not_Null (Godot.Handle (Self)), [Save_Argument'Address], System.Null_Address);
   end Restart_Editor;

   Get_Command_Palette_Bind : Runtime.Method_Cache;

   function Get_Command_Palette
     (Self : Godot.EditorInterface.EditorInterface) return Godot.EditorCommandPalette.EditorCommandPalette'Class is
      Result : aliased System.Address := System.Null_Address;
   begin
      Runtime.Call (Get_Command_Palette_Bind, "EditorInterface", "get_command_palette", 2471163807,
         Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, Result'Address);
      return Godot.EditorCommandPalette.EditorCommandPalette'Class (Runtime.Wrap (Result,
         Godot.EditorCommandPalette.EditorCommandPalette'Tag, Owned => False));
   end Get_Command_Palette;

   Get_Resource_Filesystem_Bind : Runtime.Method_Cache;

   function Get_Resource_Filesystem
     (Self : Godot.EditorInterface.EditorInterface) return Godot.EditorFileSystem.EditorFileSystem'Class is
      Result : aliased System.Address := System.Null_Address;
   begin
      Runtime.Call (Get_Resource_Filesystem_Bind, "EditorInterface", "get_resource_filesystem", 780151678,
         Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, Result'Address);
      return Godot.EditorFileSystem.EditorFileSystem'Class (Runtime.Wrap (Result,
         Godot.EditorFileSystem.EditorFileSystem'Tag, Owned => False));
   end Get_Resource_Filesystem;

   Get_Editor_Paths_Bind : Runtime.Method_Cache;

   function Get_Editor_Paths
     (Self : Godot.EditorInterface.EditorInterface) return Godot.EditorPaths.EditorPaths'Class is
      Result : aliased System.Address := System.Null_Address;
   begin
      Runtime.Call (Get_Editor_Paths_Bind, "EditorInterface", "get_editor_paths", 1595760068,
         Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, Result'Address);
      return Godot.EditorPaths.EditorPaths'Class (Runtime.Wrap (Result, Godot.EditorPaths.EditorPaths'Tag,
         Owned => False));
   end Get_Editor_Paths;

   Get_Resource_Previewer_Bind : Runtime.Method_Cache;

   function Get_Resource_Previewer
     (Self : Godot.EditorInterface.EditorInterface) return Godot.EditorResourcePreview.EditorResourcePreview'Class is
      Result : aliased System.Address := System.Null_Address;
   begin
      Runtime.Call (Get_Resource_Previewer_Bind, "EditorInterface", "get_resource_previewer", 943486957,
         Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, Result'Address);
      return Godot.EditorResourcePreview.EditorResourcePreview'Class (Runtime.Wrap (Result,
         Godot.EditorResourcePreview.EditorResourcePreview'Tag, Owned => False));
   end Get_Resource_Previewer;

   Get_Selection_Bind : Runtime.Method_Cache;

   function Get_Selection
     (Self : Godot.EditorInterface.EditorInterface) return Godot.EditorSelection.EditorSelection'Class is
      Result : aliased System.Address := System.Null_Address;
   begin
      Runtime.Call (Get_Selection_Bind, "EditorInterface", "get_selection", 2690272531,
         Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, Result'Address);
      return Godot.EditorSelection.EditorSelection'Class (Runtime.Wrap (Result,
         Godot.EditorSelection.EditorSelection'Tag, Owned => False));
   end Get_Selection;

   Get_Editor_Settings_Bind : Runtime.Method_Cache;

   function Get_Editor_Settings
     (Self : Godot.EditorInterface.EditorInterface) return Godot.EditorSettings.EditorSettings'Class is
      Result : aliased System.Address := System.Null_Address;
   begin
      Runtime.Call (Get_Editor_Settings_Bind, "EditorInterface", "get_editor_settings", 4086932459,
         Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, Result'Address);
      return Godot.EditorSettings.EditorSettings'Class (Runtime.Wrap (Result, Godot.EditorSettings.EditorSettings'Tag,
         Owned => True));
   end Get_Editor_Settings;

   Get_Editor_Toaster_Bind : Runtime.Method_Cache;

   function Get_Editor_Toaster
     (Self : Godot.EditorInterface.EditorInterface) return Godot.EditorToaster.EditorToaster'Class is
      Result : aliased System.Address := System.Null_Address;
   begin
      Runtime.Call (Get_Editor_Toaster_Bind, "EditorInterface", "get_editor_toaster", 3612675797,
         Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, Result'Address);
      return Godot.EditorToaster.EditorToaster'Class (Runtime.Wrap (Result, Godot.EditorToaster.EditorToaster'Tag,
         Owned => False));
   end Get_Editor_Toaster;

   Get_Editor_Undo_Redo_Bind : Runtime.Method_Cache;

   function Get_Editor_Undo_Redo
     (Self : Godot.EditorInterface.EditorInterface) return Godot.EditorUndoRedoManager.EditorUndoRedoManager'Class is
      Result : aliased System.Address := System.Null_Address;
   begin
      Runtime.Call (Get_Editor_Undo_Redo_Bind, "EditorInterface", "get_editor_undo_redo", 3819628421,
         Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, Result'Address);
      return Godot.EditorUndoRedoManager.EditorUndoRedoManager'Class (Runtime.Wrap (Result,
         Godot.EditorUndoRedoManager.EditorUndoRedoManager'Tag, Owned => False));
   end Get_Editor_Undo_Redo;

   Get_Scene_Paint_2d_Bind : Runtime.Method_Cache;

   function Get_Scene_Paint_2d
     (Self : Godot.EditorInterface.EditorInterface) return Godot.ScenePaint2DEditor.ScenePaint2DEditor'Class is
      Result : aliased System.Address := System.Null_Address;
   begin
      Runtime.Call (Get_Scene_Paint_2d_Bind, "EditorInterface", "get_scene_paint_2d", 4188778635,
         Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, Result'Address);
      return Godot.ScenePaint2DEditor.ScenePaint2DEditor'Class (Runtime.Wrap (Result,
         Godot.ScenePaint2DEditor.ScenePaint2DEditor'Tag, Owned => False));
   end Get_Scene_Paint_2d;

   Make_Mesh_Previews_Bind : Runtime.Method_Cache;

   function Make_Mesh_Previews
     (Self         : Godot.EditorInterface.EditorInterface;
      Meshes       : Godot.GArray;
      Preview_Size : Integer) return Godot.GArray is
      Preview_Size_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Preview_Size);
      Result : aliased Godot.GArray;
   begin
      Runtime.Call (Make_Mesh_Previews_Bind, "EditorInterface", "make_mesh_previews", 878078554,
         Runtime.Not_Null (Godot.Handle (Self)), [Meshes.Value.Native'Address, Preview_Size_Argument'Address],
         Result.Value.Native'Address);
      return Result;
   end Make_Mesh_Previews;

   Set_Plugin_Enabled_Bind : Runtime.Method_Cache;

   procedure Set_Plugin_Enabled
     (Self    : Godot.EditorInterface.EditorInterface;
      Plugin  : Godot.GString;
      Enabled : Boolean) is
      Enabled_Argument : aliased constant Interfaces.Unsigned_8 := Boolean'Pos (Enabled);
   begin
      Runtime.Call (Set_Plugin_Enabled_Bind, "EditorInterface", "set_plugin_enabled", 2678287736,
         Runtime.Not_Null (Godot.Handle (Self)), [Plugin.Value.Native'Address, Enabled_Argument'Address],
         System.Null_Address);
   end Set_Plugin_Enabled;

   Is_Plugin_Enabled_Bind : Runtime.Method_Cache;

   function Is_Plugin_Enabled (Self : Godot.EditorInterface.EditorInterface; Plugin : Godot.GString) return Boolean is
      Result : aliased Interfaces.Unsigned_8 := 0;
   begin
      Runtime.Call (Is_Plugin_Enabled_Bind, "EditorInterface", "is_plugin_enabled", 3927539163,
         Runtime.Not_Null (Godot.Handle (Self)), [Plugin.Value.Native'Address], Result'Address);
      return Result /= 0;
   end Is_Plugin_Enabled;

   Get_Editor_Theme_Bind : Runtime.Method_Cache;

   function Get_Editor_Theme (Self : Godot.EditorInterface.EditorInterface) return Godot.Theme.Theme'Class is
      Result : aliased System.Address := System.Null_Address;
   begin
      Runtime.Call (Get_Editor_Theme_Bind, "EditorInterface", "get_editor_theme", 3846893731,
         Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, Result'Address);
      return Godot.Theme.Theme'Class (Runtime.Wrap (Result, Godot.Theme.Theme'Tag, Owned => True));
   end Get_Editor_Theme;

   Get_Base_Control_Bind : Runtime.Method_Cache;

   function Get_Base_Control (Self : Godot.EditorInterface.EditorInterface) return Godot.Control.Control'Class is
      Result : aliased System.Address := System.Null_Address;
   begin
      Runtime.Call (Get_Base_Control_Bind, "EditorInterface", "get_base_control", 2783021301,
         Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, Result'Address);
      return Godot.Control.Control'Class (Runtime.Wrap (Result, Godot.Control.Control'Tag, Owned => False));
   end Get_Base_Control;

   Get_Script_Editor_Bind : Runtime.Method_Cache;

   function Get_Script_Editor
     (Self : Godot.EditorInterface.EditorInterface) return Godot.ScriptEditor.ScriptEditor'Class is
      Result : aliased System.Address := System.Null_Address;
   begin
      Runtime.Call (Get_Script_Editor_Bind, "EditorInterface", "get_script_editor", 90868003,
         Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, Result'Address);
      return Godot.ScriptEditor.ScriptEditor'Class (Runtime.Wrap (Result, Godot.ScriptEditor.ScriptEditor'Tag,
         Owned => False));
   end Get_Script_Editor;

   Get_Editor_Viewport_2d_Bind : Runtime.Method_Cache;

   function Get_Editor_Viewport_2d
     (Self : Godot.EditorInterface.EditorInterface) return Godot.SubViewport.SubViewport'Class is
      Result : aliased System.Address := System.Null_Address;
   begin
      Runtime.Call (Get_Editor_Viewport_2d_Bind, "EditorInterface", "get_editor_viewport_2d", 3750751911,
         Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, Result'Address);
      return Godot.SubViewport.SubViewport'Class (Runtime.Wrap (Result, Godot.SubViewport.SubViewport'Tag,
         Owned => False));
   end Get_Editor_Viewport_2d;

   Get_Editor_Viewport_3d_Bind : Runtime.Method_Cache;

   function Get_Editor_Viewport_3d
     (Self : Godot.EditorInterface.EditorInterface;
      Idx  : Integer := 0) return Godot.SubViewport.SubViewport'Class is
      Idx_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Idx);
      Result : aliased System.Address := System.Null_Address;
   begin
      Runtime.Call (Get_Editor_Viewport_3d_Bind, "EditorInterface", "get_editor_viewport_3d", 1970834490,
         Runtime.Not_Null (Godot.Handle (Self)), [Idx_Argument'Address], Result'Address);
      return Godot.SubViewport.SubViewport'Class (Runtime.Wrap (Result, Godot.SubViewport.SubViewport'Tag,
         Owned => False));
   end Get_Editor_Viewport_3d;

   Get_Editor_Main_Screen_Bind : Runtime.Method_Cache;

   function Get_Editor_Main_Screen
     (Self : Godot.EditorInterface.EditorInterface) return Godot.VBoxContainer.VBoxContainer'Class is
      Result : aliased System.Address := System.Null_Address;
   begin
      Runtime.Call (Get_Editor_Main_Screen_Bind, "EditorInterface", "get_editor_main_screen", 1706218421,
         Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, Result'Address);
      return Godot.VBoxContainer.VBoxContainer'Class (Runtime.Wrap (Result, Godot.VBoxContainer.VBoxContainer'Tag,
         Owned => False));
   end Get_Editor_Main_Screen;

   Set_Main_Screen_Editor_Bind : Runtime.Method_Cache;

   procedure Set_Main_Screen_Editor (Self : Godot.EditorInterface.EditorInterface; Name : Godot.GString) is
   begin
      Runtime.Call (Set_Main_Screen_Editor_Bind, "EditorInterface", "set_main_screen_editor", 83702148,
         Runtime.Not_Null (Godot.Handle (Self)), [Name.Value.Native'Address], System.Null_Address);
   end Set_Main_Screen_Editor;

   Get_Dock_By_Name_Bind : Runtime.Method_Cache;

   function Get_Dock_By_Name
     (Self : Godot.EditorInterface.EditorInterface;
      Name : Godot.GString) return Godot.EditorDock.EditorDock'Class is
      Result : aliased System.Address := System.Null_Address;
   begin
      Runtime.Call (Get_Dock_By_Name_Bind, "EditorInterface", "get_dock_by_name", 2597074523,
         Runtime.Not_Null (Godot.Handle (Self)), [Name.Value.Native'Address], Result'Address);
      return Godot.EditorDock.EditorDock'Class (Runtime.Wrap (Result, Godot.EditorDock.EditorDock'Tag, Owned => False));
   end Get_Dock_By_Name;

   Set_Distraction_Free_Mode_Bind : Runtime.Method_Cache;

   procedure Set_Distraction_Free_Mode (Self : Godot.EditorInterface.EditorInterface; Enter : Boolean) is
      Enter_Argument : aliased constant Interfaces.Unsigned_8 := Boolean'Pos (Enter);
   begin
      Runtime.Call (Set_Distraction_Free_Mode_Bind, "EditorInterface", "set_distraction_free_mode", 2586408642,
         Runtime.Not_Null (Godot.Handle (Self)), [Enter_Argument'Address], System.Null_Address);
   end Set_Distraction_Free_Mode;

   Is_Distraction_Free_Mode_Enabled_Bind : Runtime.Method_Cache;

   function Is_Distraction_Free_Mode_Enabled (Self : Godot.EditorInterface.EditorInterface) return Boolean is
      Result : aliased Interfaces.Unsigned_8 := 0;
   begin
      Runtime.Call (Is_Distraction_Free_Mode_Enabled_Bind, "EditorInterface", "is_distraction_free_mode_enabled",
         36873697, Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, Result'Address);
      return Result /= 0;
   end Is_Distraction_Free_Mode_Enabled;

   Is_Multi_Window_Enabled_Bind : Runtime.Method_Cache;

   function Is_Multi_Window_Enabled (Self : Godot.EditorInterface.EditorInterface) return Boolean is
      Result : aliased Interfaces.Unsigned_8 := 0;
   begin
      Runtime.Call (Is_Multi_Window_Enabled_Bind, "EditorInterface", "is_multi_window_enabled", 36873697,
         Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, Result'Address);
      return Result /= 0;
   end Is_Multi_Window_Enabled;

   Get_Editor_Scale_Bind : Runtime.Method_Cache;

   function Get_Editor_Scale (Self : Godot.EditorInterface.EditorInterface) return Float is
      Result : aliased Long_Float := 0.0;
   begin
      Runtime.Call (Get_Editor_Scale_Bind, "EditorInterface", "get_editor_scale", 1740695150,
         Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, Result'Address);
      return Float (Result);
   end Get_Editor_Scale;

   Get_Editor_Language_Bind : Runtime.Method_Cache;

   function Get_Editor_Language (Self : Godot.EditorInterface.EditorInterface) return Godot.GString is
      Result : aliased Godot.GString;
   begin
      Runtime.Call (Get_Editor_Language_Bind, "EditorInterface", "get_editor_language", 201670096,
         Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, Result.Value.Native'Address);
      return Result;
   end Get_Editor_Language;

   Is_Node_3d_Snap_Enabled_Bind : Runtime.Method_Cache;

   function Is_Node_3d_Snap_Enabled (Self : Godot.EditorInterface.EditorInterface) return Boolean is
      Result : aliased Interfaces.Unsigned_8 := 0;
   begin
      Runtime.Call (Is_Node_3d_Snap_Enabled_Bind, "EditorInterface", "is_node_3d_snap_enabled", 36873697,
         Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, Result'Address);
      return Result /= 0;
   end Is_Node_3d_Snap_Enabled;

   Get_Node_3d_Translate_Snap_Bind : Runtime.Method_Cache;

   function Get_Node_3d_Translate_Snap (Self : Godot.EditorInterface.EditorInterface) return Float is
      Result : aliased Long_Float := 0.0;
   begin
      Runtime.Call (Get_Node_3d_Translate_Snap_Bind, "EditorInterface", "get_node_3d_translate_snap", 1740695150,
         Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, Result'Address);
      return Float (Result);
   end Get_Node_3d_Translate_Snap;

   Get_Node_3d_Rotate_Snap_Bind : Runtime.Method_Cache;

   function Get_Node_3d_Rotate_Snap (Self : Godot.EditorInterface.EditorInterface) return Float is
      Result : aliased Long_Float := 0.0;
   begin
      Runtime.Call (Get_Node_3d_Rotate_Snap_Bind, "EditorInterface", "get_node_3d_rotate_snap", 1740695150,
         Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, Result'Address);
      return Float (Result);
   end Get_Node_3d_Rotate_Snap;

   Get_Node_3d_Scale_Snap_Bind : Runtime.Method_Cache;

   function Get_Node_3d_Scale_Snap (Self : Godot.EditorInterface.EditorInterface) return Float is
      Result : aliased Long_Float := 0.0;
   begin
      Runtime.Call (Get_Node_3d_Scale_Snap_Bind, "EditorInterface", "get_node_3d_scale_snap", 1740695150,
         Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, Result'Address);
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
      Runtime.Call (Popup_Dialog_Bind, "EditorInterface", "popup_dialog", 2015770942,
         Runtime.Not_Null (Godot.Handle (Self)), [Dialog_Argument'Address, Rect_Argument'Address], System.Null_Address);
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
         Runtime.Not_Null (Godot.Handle (Self)), [Dialog_Argument'Address, Minsize_Argument'Address],
         System.Null_Address);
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
         Runtime.Not_Null (Godot.Handle (Self)), [Dialog_Argument'Address, Ratio_Argument'Address],
         System.Null_Address);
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
         3763385571, Runtime.Not_Null (Godot.Handle (Self)), [Dialog_Argument'Address, Minsize_Argument'Address,
         Fallback_Ratio_Argument'Address], System.Null_Address);
   end Popup_Dialog_Centered_Clamped;

   Get_Current_Feature_Profile_Bind : Runtime.Method_Cache;

   function Get_Current_Feature_Profile (Self : Godot.EditorInterface.EditorInterface) return Godot.GString is
      Result : aliased Godot.GString;
   begin
      Runtime.Call (Get_Current_Feature_Profile_Bind, "EditorInterface", "get_current_feature_profile", 201670096,
         Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, Result.Value.Native'Address);
      return Result;
   end Get_Current_Feature_Profile;

   Set_Current_Feature_Profile_Bind : Runtime.Method_Cache;

   procedure Set_Current_Feature_Profile (Self : Godot.EditorInterface.EditorInterface; Profile_Name : Godot.GString) is
   begin
      Runtime.Call (Set_Current_Feature_Profile_Bind, "EditorInterface", "set_current_feature_profile", 83702148,
         Runtime.Not_Null (Godot.Handle (Self)), [Profile_Name.Value.Native'Address], System.Null_Address);
   end Set_Current_Feature_Profile;

   Popup_Node_Selector_Bind : Runtime.Method_Cache;

   procedure Popup_Node_Selector
     (Self          : Godot.EditorInterface.EditorInterface;
      Callback      : Godot.Callable;
      Valid_Types   : Godot.GArray := Godot.Empty;
      Current_Value : Godot.Node.Node'Class) is
      Current_Value_Argument : aliased constant System.Address := Godot.Handle (Current_Value);
   begin
      Runtime.Call (Popup_Node_Selector_Bind, "EditorInterface", "popup_node_selector", 2444591477,
         Runtime.Not_Null (Godot.Handle (Self)), [Callback.Value.Native'Address, Valid_Types.Value.Native'Address,
         Current_Value_Argument'Address], System.Null_Address);
   end Popup_Node_Selector;

   procedure Popup_Node_Selector
     (Self        : Godot.EditorInterface.EditorInterface;
      Callback    : Godot.Callable;
      Valid_Types : Godot.GArray := Godot.Empty) is
      Current_Value_Argument : aliased constant System.Address := System.Null_Address;
   begin
      Runtime.Call (Popup_Node_Selector_Bind, "EditorInterface", "popup_node_selector", 2444591477,
         Runtime.Not_Null (Godot.Handle (Self)), [Callback.Value.Native'Address, Valid_Types.Value.Native'Address,
         Current_Value_Argument'Address], System.Null_Address);
   end Popup_Node_Selector;

   Popup_Property_Selector_Bind : Runtime.Method_Cache;

   procedure Popup_Property_Selector
     (Self          : Godot.EditorInterface.EditorInterface;
      Object_Value  : Godot.Object.Object'Class;
      Callback      : Godot.Callable;
      Type_Filter   : Godot.PackedInt32Array := Godot.Empty;
      Current_Value : Godot.GString := "") is
      Object_Value_Argument : aliased constant System.Address := Godot.Handle (Object_Value);
   begin
      Runtime.Call (Popup_Property_Selector_Bind, "EditorInterface", "popup_property_selector", 2955609011,
         Runtime.Not_Null (Godot.Handle (Self)), [Object_Value_Argument'Address, Callback.Value.Native'Address,
         Type_Filter.Value.Native'Address, Current_Value.Value.Native'Address], System.Null_Address);
   end Popup_Property_Selector;

   Popup_Method_Selector_Bind : Runtime.Method_Cache;

   procedure Popup_Method_Selector
     (Self          : Godot.EditorInterface.EditorInterface;
      Object_Value  : Godot.Object.Object'Class;
      Callback      : Godot.Callable;
      Current_Value : Godot.GString := "") is
      Object_Value_Argument : aliased constant System.Address := Godot.Handle (Object_Value);
   begin
      Runtime.Call (Popup_Method_Selector_Bind, "EditorInterface", "popup_method_selector", 3585505226,
         Runtime.Not_Null (Godot.Handle (Self)), [Object_Value_Argument'Address, Callback.Value.Native'Address,
         Current_Value.Value.Native'Address], System.Null_Address);
   end Popup_Method_Selector;

   Popup_Quick_Open_Bind : Runtime.Method_Cache;

   procedure Popup_Quick_Open
     (Self       : Godot.EditorInterface.EditorInterface;
      Callback   : Godot.Callable;
      Base_Types : Godot.GArray := Godot.Empty) is
   begin
      Runtime.Call (Popup_Quick_Open_Bind, "EditorInterface", "popup_quick_open", 2271411043,
         Runtime.Not_Null (Godot.Handle (Self)), [Callback.Value.Native'Address, Base_Types.Value.Native'Address],
         System.Null_Address);
   end Popup_Quick_Open;

   Popup_Create_Dialog_Bind : Runtime.Method_Cache;

   procedure Popup_Create_Dialog
     (Self           : Godot.EditorInterface.EditorInterface;
      Callback       : Godot.Callable;
      Base_Type      : Godot.StringName := "";
      Current_Type   : Godot.GString := "";
      Dialog_Title   : Godot.GString := "";
      Type_Blocklist : Godot.GArray := Godot.Empty) is
   begin
      Runtime.Call (Popup_Create_Dialog_Bind, "EditorInterface", "popup_create_dialog", 495277124,
         Runtime.Not_Null (Godot.Handle (Self)), [Callback.Value.Native'Address, Base_Type.Value.Native'Address,
         Current_Type.Value.Native'Address, Dialog_Title.Value.Native'Address, Type_Blocklist.Value.Native'Address],
         System.Null_Address);
   end Popup_Create_Dialog;

   Get_File_System_Dock_Bind : Runtime.Method_Cache;

   function Get_File_System_Dock
     (Self : Godot.EditorInterface.EditorInterface) return Godot.FileSystemDock.FileSystemDock'Class is
      Result : aliased System.Address := System.Null_Address;
   begin
      Runtime.Call (Get_File_System_Dock_Bind, "EditorInterface", "get_file_system_dock", 3751012327,
         Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, Result'Address);
      return Godot.FileSystemDock.FileSystemDock'Class (Runtime.Wrap (Result, Godot.FileSystemDock.FileSystemDock'Tag,
         Owned => False));
   end Get_File_System_Dock;

   Select_File_Bind : Runtime.Method_Cache;

   procedure Select_File (Self : Godot.EditorInterface.EditorInterface; File : Godot.GString) is
   begin
      Runtime.Call (Select_File_Bind, "EditorInterface", "select_file", 83702148,
         Runtime.Not_Null (Godot.Handle (Self)), [File.Value.Native'Address], System.Null_Address);
   end Select_File;

   Get_Selected_Paths_Bind : Runtime.Method_Cache;

   function Get_Selected_Paths (Self : Godot.EditorInterface.EditorInterface) return Godot.PackedStringArray is
      Result : aliased Godot.PackedStringArray;
   begin
      Runtime.Call (Get_Selected_Paths_Bind, "EditorInterface", "get_selected_paths", 1139954409,
         Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, Result.Value.Native'Address);
      return Result;
   end Get_Selected_Paths;

   Get_Current_Path_Bind : Runtime.Method_Cache;

   function Get_Current_Path (Self : Godot.EditorInterface.EditorInterface) return Godot.GString is
      Result : aliased Godot.GString;
   begin
      Runtime.Call (Get_Current_Path_Bind, "EditorInterface", "get_current_path", 201670096,
         Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, Result.Value.Native'Address);
      return Result;
   end Get_Current_Path;

   Get_Current_Directory_Bind : Runtime.Method_Cache;

   function Get_Current_Directory (Self : Godot.EditorInterface.EditorInterface) return Godot.GString is
      Result : aliased Godot.GString;
   begin
      Runtime.Call (Get_Current_Directory_Bind, "EditorInterface", "get_current_directory", 201670096,
         Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, Result.Value.Native'Address);
      return Result;
   end Get_Current_Directory;

   Get_Inspector_Bind : Runtime.Method_Cache;

   function Get_Inspector
     (Self : Godot.EditorInterface.EditorInterface) return Godot.EditorInspector.EditorInspector'Class is
      Result : aliased System.Address := System.Null_Address;
   begin
      Runtime.Call (Get_Inspector_Bind, "EditorInterface", "get_inspector", 3517113938,
         Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, Result'Address);
      return Godot.EditorInspector.EditorInspector'Class (Runtime.Wrap (Result,
         Godot.EditorInspector.EditorInspector'Tag, Owned => False));
   end Get_Inspector;

   Inspect_Object_Bind : Runtime.Method_Cache;

   procedure Inspect_Object
     (Self           : Godot.EditorInterface.EditorInterface;
      Object_Value   : Godot.Object.Object'Class;
      For_Property   : Godot.GString := "";
      Inspector_Only : Boolean := False) is
      Object_Value_Argument : aliased constant System.Address := Godot.Handle (Object_Value);
      Inspector_Only_Argument : aliased constant Interfaces.Unsigned_8 := Boolean'Pos (Inspector_Only);
   begin
      Runtime.Call (Inspect_Object_Bind, "EditorInterface", "inspect_object", 127962172,
         Runtime.Not_Null (Godot.Handle (Self)), [Object_Value_Argument'Address, For_Property.Value.Native'Address,
         Inspector_Only_Argument'Address], System.Null_Address);
   end Inspect_Object;

   Edit_Resource_Bind : Runtime.Method_Cache;

   procedure Edit_Resource
     (Self           : Godot.EditorInterface.EditorInterface;
      Resource_Value : Godot.Resource.Resource'Class) is
      Resource_Value_Argument : aliased constant System.Address := Godot.Handle (Resource_Value);
   begin
      Runtime.Call (Edit_Resource_Bind, "EditorInterface", "edit_resource", 968641751,
         Runtime.Not_Null (Godot.Handle (Self)), [Resource_Value_Argument'Address], System.Null_Address);
   end Edit_Resource;

   Edit_Node_Bind : Runtime.Method_Cache;

   procedure Edit_Node (Self : Godot.EditorInterface.EditorInterface; Node_Value : Godot.Node.Node'Class) is
      Node_Value_Argument : aliased constant System.Address := Godot.Handle (Node_Value);
   begin
      Runtime.Call (Edit_Node_Bind, "EditorInterface", "edit_node", 1078189570,
         Runtime.Not_Null (Godot.Handle (Self)), [Node_Value_Argument'Address], System.Null_Address);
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
      Runtime.Call (Edit_Script_Bind, "EditorInterface", "edit_script", 219829402,
         Runtime.Not_Null (Godot.Handle (Self)), [Script_Value_Argument'Address, Line_Argument'Address,
         Column_Argument'Address, Grab_Focus_Argument'Address], System.Null_Address);
   end Edit_Script;

   Open_Scene_From_Path_Bind : Runtime.Method_Cache;

   procedure Open_Scene_From_Path
     (Self           : Godot.EditorInterface.EditorInterface;
      Scene_Filepath : Godot.GString;
      Set_Inherited  : Boolean := False) is
      Set_Inherited_Argument : aliased constant Interfaces.Unsigned_8 := Boolean'Pos (Set_Inherited);
   begin
      Runtime.Call (Open_Scene_From_Path_Bind, "EditorInterface", "open_scene_from_path", 1168363258,
         Runtime.Not_Null (Godot.Handle (Self)), [Scene_Filepath.Value.Native'Address,
         Set_Inherited_Argument'Address], System.Null_Address);
   end Open_Scene_From_Path;

   Reload_Scene_From_Path_Bind : Runtime.Method_Cache;

   procedure Reload_Scene_From_Path (Self : Godot.EditorInterface.EditorInterface; Scene_Filepath : Godot.GString) is
   begin
      Runtime.Call (Reload_Scene_From_Path_Bind, "EditorInterface", "reload_scene_from_path", 83702148,
         Runtime.Not_Null (Godot.Handle (Self)), [Scene_Filepath.Value.Native'Address], System.Null_Address);
   end Reload_Scene_From_Path;

   Set_Object_Edited_Bind : Runtime.Method_Cache;

   procedure Set_Object_Edited
     (Self         : Godot.EditorInterface.EditorInterface;
      Object_Value : Godot.Object.Object'Class;
      Edited       : Boolean) is
      Object_Value_Argument : aliased constant System.Address := Godot.Handle (Object_Value);
      Edited_Argument : aliased constant Interfaces.Unsigned_8 := Boolean'Pos (Edited);
   begin
      Runtime.Call (Set_Object_Edited_Bind, "EditorInterface", "set_object_edited", 1462101905,
         Runtime.Not_Null (Godot.Handle (Self)), [Object_Value_Argument'Address, Edited_Argument'Address],
         System.Null_Address);
   end Set_Object_Edited;

   Is_Object_Edited_Bind : Runtime.Method_Cache;

   function Is_Object_Edited
     (Self         : Godot.EditorInterface.EditorInterface;
      Object_Value : Godot.Object.Object'Class) return Boolean is
      Object_Value_Argument : aliased constant System.Address := Godot.Handle (Object_Value);
      Result : aliased Interfaces.Unsigned_8 := 0;
   begin
      Runtime.Call (Is_Object_Edited_Bind, "EditorInterface", "is_object_edited", 397768994,
         Runtime.Not_Null (Godot.Handle (Self)), [Object_Value_Argument'Address], Result'Address);
      return Result /= 0;
   end Is_Object_Edited;

   Get_Open_Scenes_Bind : Runtime.Method_Cache;

   function Get_Open_Scenes (Self : Godot.EditorInterface.EditorInterface) return Godot.PackedStringArray is
      Result : aliased Godot.PackedStringArray;
   begin
      Runtime.Call (Get_Open_Scenes_Bind, "EditorInterface", "get_open_scenes", 1139954409,
         Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, Result.Value.Native'Address);
      return Result;
   end Get_Open_Scenes;

   Get_Unsaved_Scenes_Bind : Runtime.Method_Cache;

   function Get_Unsaved_Scenes (Self : Godot.EditorInterface.EditorInterface) return Godot.PackedStringArray is
      Result : aliased Godot.PackedStringArray;
   begin
      Runtime.Call (Get_Unsaved_Scenes_Bind, "EditorInterface", "get_unsaved_scenes", 1139954409,
         Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, Result.Value.Native'Address);
      return Result;
   end Get_Unsaved_Scenes;

   Get_Open_Scene_Roots_Bind : Runtime.Method_Cache;

   function Get_Open_Scene_Roots (Self : Godot.EditorInterface.EditorInterface) return Godot.GArray is
      Result : aliased Godot.GArray;
   begin
      Runtime.Call (Get_Open_Scene_Roots_Bind, "EditorInterface", "get_open_scene_roots", 3995934104,
         Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, Result.Value.Native'Address);
      return Result;
   end Get_Open_Scene_Roots;

   Get_Edited_Scene_Root_Bind : Runtime.Method_Cache;

   function Get_Edited_Scene_Root (Self : Godot.EditorInterface.EditorInterface) return Godot.Node.Node'Class is
      Result : aliased System.Address := System.Null_Address;
   begin
      Runtime.Call (Get_Edited_Scene_Root_Bind, "EditorInterface", "get_edited_scene_root", 3160264692,
         Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, Result'Address);
      return Godot.Node.Node'Class (Runtime.Wrap (Result, Godot.Node.Node'Tag, Owned => False));
   end Get_Edited_Scene_Root;

   Add_Root_Node_Bind : Runtime.Method_Cache;

   procedure Add_Root_Node (Self : Godot.EditorInterface.EditorInterface; Node_Value : Godot.Node.Node'Class) is
      Node_Value_Argument : aliased constant System.Address := Godot.Handle (Node_Value);
   begin
      Runtime.Call (Add_Root_Node_Bind, "EditorInterface", "add_root_node", 1078189570,
         Runtime.Not_Null (Godot.Handle (Self)), [Node_Value_Argument'Address], System.Null_Address);
   end Add_Root_Node;

   Save_Scene_Bind : Runtime.Method_Cache;

   function Save_Scene (Self : Godot.EditorInterface.EditorInterface) return Godot.Global_Scope.Error is
      Result : aliased Interfaces.Integer_64 := 0;
   begin
      Runtime.Call (Save_Scene_Bind, "EditorInterface", "save_scene", 166280745,
         Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, Result'Address);
      return Godot.Global_Scope.Error'Enum_Val (Result);
   end Save_Scene;

   procedure Save_Scene (Self : Godot.EditorInterface.EditorInterface) is
      Status_Of_Call : constant Godot.Global_Scope.Error := Save_Scene (Self => Self);
   begin
      if Godot.Global_Scope."/=" (Status_Of_Call, Godot.Global_Scope.OK) then
         raise Godot_Error with "EditorInterface.save_scene: " & Status_Of_Call'Image;
      end if;
   end Save_Scene;

   Save_Scene_As_Bind : Runtime.Method_Cache;

   procedure Save_Scene_As
     (Self         : Godot.EditorInterface.EditorInterface;
      Path         : Godot.GString;
      With_Preview : Boolean := True) is
      With_Preview_Argument : aliased constant Interfaces.Unsigned_8 := Boolean'Pos (With_Preview);
   begin
      Runtime.Call (Save_Scene_As_Bind, "EditorInterface", "save_scene_as", 3647332257,
         Runtime.Not_Null (Godot.Handle (Self)), [Path.Value.Native'Address, With_Preview_Argument'Address],
         System.Null_Address);
   end Save_Scene_As;

   Save_All_Scenes_Bind : Runtime.Method_Cache;

   procedure Save_All_Scenes (Self : Godot.EditorInterface.EditorInterface) is
   begin
      Runtime.Call (Save_All_Scenes_Bind, "EditorInterface", "save_all_scenes", 3218959716,
         Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, System.Null_Address);
   end Save_All_Scenes;

   Close_Scene_Bind : Runtime.Method_Cache;

   function Close_Scene (Self : Godot.EditorInterface.EditorInterface) return Godot.Global_Scope.Error is
      Result : aliased Interfaces.Integer_64 := 0;
   begin
      Runtime.Call (Close_Scene_Bind, "EditorInterface", "close_scene", 166280745,
         Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, Result'Address);
      return Godot.Global_Scope.Error'Enum_Val (Result);
   end Close_Scene;

   procedure Close_Scene (Self : Godot.EditorInterface.EditorInterface) is
      Status_Of_Call : constant Godot.Global_Scope.Error := Close_Scene (Self => Self);
   begin
      if Godot.Global_Scope."/=" (Status_Of_Call, Godot.Global_Scope.OK) then
         raise Godot_Error with "EditorInterface.close_scene: " & Status_Of_Call'Image;
      end if;
   end Close_Scene;

   Mark_Scene_As_Unsaved_Bind : Runtime.Method_Cache;

   procedure Mark_Scene_As_Unsaved (Self : Godot.EditorInterface.EditorInterface) is
   begin
      Runtime.Call (Mark_Scene_As_Unsaved_Bind, "EditorInterface", "mark_scene_as_unsaved", 3218959716,
         Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, System.Null_Address);
   end Mark_Scene_As_Unsaved;

   Play_Main_Scene_Bind : Runtime.Method_Cache;

   procedure Play_Main_Scene (Self : Godot.EditorInterface.EditorInterface) is
   begin
      Runtime.Call (Play_Main_Scene_Bind, "EditorInterface", "play_main_scene", 3218959716,
         Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, System.Null_Address);
   end Play_Main_Scene;

   Play_Current_Scene_Bind : Runtime.Method_Cache;

   procedure Play_Current_Scene (Self : Godot.EditorInterface.EditorInterface) is
   begin
      Runtime.Call (Play_Current_Scene_Bind, "EditorInterface", "play_current_scene", 3218959716,
         Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, System.Null_Address);
   end Play_Current_Scene;

   Play_Custom_Scene_Bind : Runtime.Method_Cache;

   procedure Play_Custom_Scene (Self : Godot.EditorInterface.EditorInterface; Scene_Filepath : Godot.GString) is
   begin
      Runtime.Call (Play_Custom_Scene_Bind, "EditorInterface", "play_custom_scene", 83702148,
         Runtime.Not_Null (Godot.Handle (Self)), [Scene_Filepath.Value.Native'Address], System.Null_Address);
   end Play_Custom_Scene;

   Stop_Playing_Scene_Bind : Runtime.Method_Cache;

   procedure Stop_Playing_Scene (Self : Godot.EditorInterface.EditorInterface) is
   begin
      Runtime.Call (Stop_Playing_Scene_Bind, "EditorInterface", "stop_playing_scene", 3218959716,
         Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, System.Null_Address);
   end Stop_Playing_Scene;

   Is_Playing_Scene_Bind : Runtime.Method_Cache;

   function Is_Playing_Scene (Self : Godot.EditorInterface.EditorInterface) return Boolean is
      Result : aliased Interfaces.Unsigned_8 := 0;
   begin
      Runtime.Call (Is_Playing_Scene_Bind, "EditorInterface", "is_playing_scene", 36873697,
         Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, Result'Address);
      return Result /= 0;
   end Is_Playing_Scene;

   Get_Playing_Scene_Bind : Runtime.Method_Cache;

   function Get_Playing_Scene (Self : Godot.EditorInterface.EditorInterface) return Godot.GString is
      Result : aliased Godot.GString;
   begin
      Runtime.Call (Get_Playing_Scene_Bind, "EditorInterface", "get_playing_scene", 201670096,
         Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, Result.Value.Native'Address);
      return Result;
   end Get_Playing_Scene;

   Set_Movie_Maker_Enabled_Bind : Runtime.Method_Cache;

   procedure Set_Movie_Maker_Enabled (Self : Godot.EditorInterface.EditorInterface; Enabled : Boolean) is
      Enabled_Argument : aliased constant Interfaces.Unsigned_8 := Boolean'Pos (Enabled);
   begin
      Runtime.Call (Set_Movie_Maker_Enabled_Bind, "EditorInterface", "set_movie_maker_enabled", 2586408642,
         Runtime.Not_Null (Godot.Handle (Self)), [Enabled_Argument'Address], System.Null_Address);
   end Set_Movie_Maker_Enabled;

   Is_Movie_Maker_Enabled_Bind : Runtime.Method_Cache;

   function Is_Movie_Maker_Enabled (Self : Godot.EditorInterface.EditorInterface) return Boolean is
      Result : aliased Interfaces.Unsigned_8 := 0;
   begin
      Runtime.Call (Is_Movie_Maker_Enabled_Bind, "EditorInterface", "is_movie_maker_enabled", 36873697,
         Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, Result'Address);
      return Result /= 0;
   end Is_Movie_Maker_Enabled;

   function Is_Exiting return Boolean is
   begin
      return Is_Exiting (Singleton);
   end Is_Exiting;

   procedure Restart_Editor (Save : Boolean := True) is
   begin
      Restart_Editor (Singleton, Save => Save);
   end Restart_Editor;

   function Get_Command_Palette return Godot.EditorCommandPalette.EditorCommandPalette'Class is
   begin
      return Get_Command_Palette (Singleton);
   end Get_Command_Palette;

   function Get_Resource_Filesystem return Godot.EditorFileSystem.EditorFileSystem'Class is
   begin
      return Get_Resource_Filesystem (Singleton);
   end Get_Resource_Filesystem;

   function Get_Editor_Paths return Godot.EditorPaths.EditorPaths'Class is
   begin
      return Get_Editor_Paths (Singleton);
   end Get_Editor_Paths;

   function Get_Resource_Previewer return Godot.EditorResourcePreview.EditorResourcePreview'Class is
   begin
      return Get_Resource_Previewer (Singleton);
   end Get_Resource_Previewer;

   function Get_Selection return Godot.EditorSelection.EditorSelection'Class is
   begin
      return Get_Selection (Singleton);
   end Get_Selection;

   function Get_Editor_Settings return Godot.EditorSettings.EditorSettings'Class is
   begin
      return Get_Editor_Settings (Singleton);
   end Get_Editor_Settings;

   function Get_Editor_Toaster return Godot.EditorToaster.EditorToaster'Class is
   begin
      return Get_Editor_Toaster (Singleton);
   end Get_Editor_Toaster;

   function Get_Editor_Undo_Redo return Godot.EditorUndoRedoManager.EditorUndoRedoManager'Class is
   begin
      return Get_Editor_Undo_Redo (Singleton);
   end Get_Editor_Undo_Redo;

   function Get_Scene_Paint_2d return Godot.ScenePaint2DEditor.ScenePaint2DEditor'Class is
   begin
      return Get_Scene_Paint_2d (Singleton);
   end Get_Scene_Paint_2d;

   function Make_Mesh_Previews (Meshes : Godot.GArray; Preview_Size : Integer) return Godot.GArray is
   begin
      return Make_Mesh_Previews (Singleton, Meshes => Meshes, Preview_Size => Preview_Size);
   end Make_Mesh_Previews;

   procedure Set_Plugin_Enabled (Plugin : Godot.GString; Enabled : Boolean) is
   begin
      Set_Plugin_Enabled (Singleton, Plugin => Plugin, Enabled => Enabled);
   end Set_Plugin_Enabled;

   function Is_Plugin_Enabled (Plugin : Godot.GString) return Boolean is
   begin
      return Is_Plugin_Enabled (Singleton, Plugin => Plugin);
   end Is_Plugin_Enabled;

   function Get_Editor_Theme return Godot.Theme.Theme'Class is
   begin
      return Get_Editor_Theme (Singleton);
   end Get_Editor_Theme;

   function Get_Base_Control return Godot.Control.Control'Class is
   begin
      return Get_Base_Control (Singleton);
   end Get_Base_Control;

   function Get_Script_Editor return Godot.ScriptEditor.ScriptEditor'Class is
   begin
      return Get_Script_Editor (Singleton);
   end Get_Script_Editor;

   function Get_Editor_Viewport_2d return Godot.SubViewport.SubViewport'Class is
   begin
      return Get_Editor_Viewport_2d (Singleton);
   end Get_Editor_Viewport_2d;

   function Get_Editor_Viewport_3d (Idx : Integer := 0) return Godot.SubViewport.SubViewport'Class is
   begin
      return Get_Editor_Viewport_3d (Singleton, Idx => Idx);
   end Get_Editor_Viewport_3d;

   function Get_Editor_Main_Screen return Godot.VBoxContainer.VBoxContainer'Class is
   begin
      return Get_Editor_Main_Screen (Singleton);
   end Get_Editor_Main_Screen;

   procedure Set_Main_Screen_Editor (Name : Godot.GString) is
   begin
      Set_Main_Screen_Editor (Singleton, Name => Name);
   end Set_Main_Screen_Editor;

   function Get_Dock_By_Name (Name : Godot.GString) return Godot.EditorDock.EditorDock'Class is
   begin
      return Get_Dock_By_Name (Singleton, Name => Name);
   end Get_Dock_By_Name;

   procedure Set_Distraction_Free_Mode (Enter : Boolean) is
   begin
      Set_Distraction_Free_Mode (Singleton, Enter => Enter);
   end Set_Distraction_Free_Mode;

   function Is_Distraction_Free_Mode_Enabled return Boolean is
   begin
      return Is_Distraction_Free_Mode_Enabled (Singleton);
   end Is_Distraction_Free_Mode_Enabled;

   function Is_Multi_Window_Enabled return Boolean is
   begin
      return Is_Multi_Window_Enabled (Singleton);
   end Is_Multi_Window_Enabled;

   function Get_Editor_Scale return Float is
   begin
      return Get_Editor_Scale (Singleton);
   end Get_Editor_Scale;

   function Get_Editor_Language return Godot.GString is
   begin
      return Get_Editor_Language (Singleton);
   end Get_Editor_Language;

   function Is_Node_3d_Snap_Enabled return Boolean is
   begin
      return Is_Node_3d_Snap_Enabled (Singleton);
   end Is_Node_3d_Snap_Enabled;

   function Get_Node_3d_Translate_Snap return Float is
   begin
      return Get_Node_3d_Translate_Snap (Singleton);
   end Get_Node_3d_Translate_Snap;

   function Get_Node_3d_Rotate_Snap return Float is
   begin
      return Get_Node_3d_Rotate_Snap (Singleton);
   end Get_Node_3d_Rotate_Snap;

   function Get_Node_3d_Scale_Snap return Float is
   begin
      return Get_Node_3d_Scale_Snap (Singleton);
   end Get_Node_3d_Scale_Snap;

   procedure Popup_Dialog (Dialog : Godot.Window.Window'Class; Rect : Godot.Rect2i := Godot.Rect2i'((0, 0), (0, 0))) is
   begin
      Popup_Dialog (Singleton, Dialog => Dialog, Rect => Rect);
   end Popup_Dialog;

   procedure Popup_Dialog_Centered
     (Dialog  : Godot.Window.Window'Class;
      Minsize : Godot.Vector2i := Godot.Vector2i'(0, 0)) is
   begin
      Popup_Dialog_Centered (Singleton, Dialog => Dialog, Minsize => Minsize);
   end Popup_Dialog_Centered;

   procedure Popup_Dialog_Centered_Ratio (Dialog : Godot.Window.Window'Class; Ratio : Float := 0.8) is
   begin
      Popup_Dialog_Centered_Ratio (Singleton, Dialog => Dialog, Ratio => Ratio);
   end Popup_Dialog_Centered_Ratio;

   procedure Popup_Dialog_Centered_Clamped
     (Dialog         : Godot.Window.Window'Class;
      Minsize        : Godot.Vector2i := Godot.Vector2i'(0, 0);
      Fallback_Ratio : Float := 0.75) is
   begin
      Popup_Dialog_Centered_Clamped (Singleton, Dialog => Dialog, Minsize => Minsize, Fallback_Ratio => Fallback_Ratio);
   end Popup_Dialog_Centered_Clamped;

   function Get_Current_Feature_Profile return Godot.GString is
   begin
      return Get_Current_Feature_Profile (Singleton);
   end Get_Current_Feature_Profile;

   procedure Set_Current_Feature_Profile (Profile_Name : Godot.GString) is
   begin
      Set_Current_Feature_Profile (Singleton, Profile_Name => Profile_Name);
   end Set_Current_Feature_Profile;

   procedure Popup_Node_Selector
     (Callback      : Godot.Callable;
      Valid_Types   : Godot.GArray := Godot.Empty;
      Current_Value : Godot.Node.Node'Class) is
   begin
      Popup_Node_Selector (Singleton, Callback => Callback, Valid_Types => Valid_Types, Current_Value => Current_Value);
   end Popup_Node_Selector;

   procedure Popup_Node_Selector (Callback : Godot.Callable; Valid_Types : Godot.GArray := Godot.Empty) is
   begin
      Popup_Node_Selector (Singleton, Callback => Callback, Valid_Types => Valid_Types);
   end Popup_Node_Selector;

   procedure Popup_Property_Selector
     (Object_Value  : Godot.Object.Object'Class;
      Callback      : Godot.Callable;
      Type_Filter   : Godot.PackedInt32Array := Godot.Empty;
      Current_Value : Godot.GString := "") is
   begin
      Popup_Property_Selector (Singleton, Object_Value => Object_Value, Callback => Callback,
        Type_Filter => Type_Filter, Current_Value => Current_Value);
   end Popup_Property_Selector;

   procedure Popup_Method_Selector
     (Object_Value  : Godot.Object.Object'Class;
      Callback      : Godot.Callable;
      Current_Value : Godot.GString := "") is
   begin
      Popup_Method_Selector (Singleton, Object_Value => Object_Value, Callback => Callback,
        Current_Value => Current_Value);
   end Popup_Method_Selector;

   procedure Popup_Quick_Open (Callback : Godot.Callable; Base_Types : Godot.GArray := Godot.Empty) is
   begin
      Popup_Quick_Open (Singleton, Callback => Callback, Base_Types => Base_Types);
   end Popup_Quick_Open;

   procedure Popup_Create_Dialog
     (Callback       : Godot.Callable;
      Base_Type      : Godot.StringName := "";
      Current_Type   : Godot.GString := "";
      Dialog_Title   : Godot.GString := "";
      Type_Blocklist : Godot.GArray := Godot.Empty) is
   begin
      Popup_Create_Dialog (Singleton, Callback => Callback, Base_Type => Base_Type, Current_Type => Current_Type,
        Dialog_Title => Dialog_Title, Type_Blocklist => Type_Blocklist);
   end Popup_Create_Dialog;

   function Get_File_System_Dock return Godot.FileSystemDock.FileSystemDock'Class is
   begin
      return Get_File_System_Dock (Singleton);
   end Get_File_System_Dock;

   procedure Select_File (File : Godot.GString) is
   begin
      Select_File (Singleton, File => File);
   end Select_File;

   function Get_Selected_Paths return Godot.PackedStringArray is
   begin
      return Get_Selected_Paths (Singleton);
   end Get_Selected_Paths;

   function Get_Current_Path return Godot.GString is
   begin
      return Get_Current_Path (Singleton);
   end Get_Current_Path;

   function Get_Current_Directory return Godot.GString is
   begin
      return Get_Current_Directory (Singleton);
   end Get_Current_Directory;

   function Get_Inspector return Godot.EditorInspector.EditorInspector'Class is
   begin
      return Get_Inspector (Singleton);
   end Get_Inspector;

   procedure Inspect_Object
     (Object_Value   : Godot.Object.Object'Class;
      For_Property   : Godot.GString := "";
      Inspector_Only : Boolean := False) is
   begin
      Inspect_Object (Singleton, Object_Value => Object_Value, For_Property => For_Property,
        Inspector_Only => Inspector_Only);
   end Inspect_Object;

   procedure Edit_Resource (Resource_Value : Godot.Resource.Resource'Class) is
   begin
      Edit_Resource (Singleton, Resource_Value => Resource_Value);
   end Edit_Resource;

   procedure Edit_Node (Node_Value : Godot.Node.Node'Class) is
   begin
      Edit_Node (Singleton, Node_Value => Node_Value);
   end Edit_Node;

   procedure Edit_Script
     (Script_Value : Godot.Script.Script'Class;
      Line         : Integer := -1;
      Column       : Integer := 0;
      Grab_Focus   : Boolean := True) is
   begin
      Edit_Script (Singleton, Script_Value => Script_Value, Line => Line, Column => Column, Grab_Focus => Grab_Focus);
   end Edit_Script;

   procedure Open_Scene_From_Path (Scene_Filepath : Godot.GString; Set_Inherited : Boolean := False) is
   begin
      Open_Scene_From_Path (Singleton, Scene_Filepath => Scene_Filepath, Set_Inherited => Set_Inherited);
   end Open_Scene_From_Path;

   procedure Reload_Scene_From_Path (Scene_Filepath : Godot.GString) is
   begin
      Reload_Scene_From_Path (Singleton, Scene_Filepath => Scene_Filepath);
   end Reload_Scene_From_Path;

   procedure Set_Object_Edited (Object_Value : Godot.Object.Object'Class; Edited : Boolean) is
   begin
      Set_Object_Edited (Singleton, Object_Value => Object_Value, Edited => Edited);
   end Set_Object_Edited;

   function Is_Object_Edited (Object_Value : Godot.Object.Object'Class) return Boolean is
   begin
      return Is_Object_Edited (Singleton, Object_Value => Object_Value);
   end Is_Object_Edited;

   function Get_Open_Scenes return Godot.PackedStringArray is
   begin
      return Get_Open_Scenes (Singleton);
   end Get_Open_Scenes;

   function Get_Unsaved_Scenes return Godot.PackedStringArray is
   begin
      return Get_Unsaved_Scenes (Singleton);
   end Get_Unsaved_Scenes;

   function Get_Open_Scene_Roots return Godot.GArray is
   begin
      return Get_Open_Scene_Roots (Singleton);
   end Get_Open_Scene_Roots;

   function Get_Edited_Scene_Root return Godot.Node.Node'Class is
   begin
      return Get_Edited_Scene_Root (Singleton);
   end Get_Edited_Scene_Root;

   procedure Add_Root_Node (Node_Value : Godot.Node.Node'Class) is
   begin
      Add_Root_Node (Singleton, Node_Value => Node_Value);
   end Add_Root_Node;

   function Save_Scene return Godot.Global_Scope.Error is
   begin
      return Save_Scene (Singleton);
   end Save_Scene;

   procedure Save_Scene is
   begin
      Save_Scene (Singleton);
   end Save_Scene;

   procedure Save_Scene_As (Path : Godot.GString; With_Preview : Boolean := True) is
   begin
      Save_Scene_As (Singleton, Path => Path, With_Preview => With_Preview);
   end Save_Scene_As;

   procedure Save_All_Scenes is
   begin
      Save_All_Scenes (Singleton);
   end Save_All_Scenes;

   function Close_Scene return Godot.Global_Scope.Error is
   begin
      return Close_Scene (Singleton);
   end Close_Scene;

   procedure Close_Scene is
   begin
      Close_Scene (Singleton);
   end Close_Scene;

   procedure Mark_Scene_As_Unsaved is
   begin
      Mark_Scene_As_Unsaved (Singleton);
   end Mark_Scene_As_Unsaved;

   procedure Play_Main_Scene is
   begin
      Play_Main_Scene (Singleton);
   end Play_Main_Scene;

   procedure Play_Current_Scene is
   begin
      Play_Current_Scene (Singleton);
   end Play_Current_Scene;

   procedure Play_Custom_Scene (Scene_Filepath : Godot.GString) is
   begin
      Play_Custom_Scene (Singleton, Scene_Filepath => Scene_Filepath);
   end Play_Custom_Scene;

   procedure Stop_Playing_Scene is
   begin
      Stop_Playing_Scene (Singleton);
   end Stop_Playing_Scene;

   function Is_Playing_Scene return Boolean is
   begin
      return Is_Playing_Scene (Singleton);
   end Is_Playing_Scene;

   function Get_Playing_Scene return Godot.GString is
   begin
      return Get_Playing_Scene (Singleton);
   end Get_Playing_Scene;

   procedure Set_Movie_Maker_Enabled (Enabled : Boolean) is
   begin
      Set_Movie_Maker_Enabled (Singleton, Enabled => Enabled);
   end Set_Movie_Maker_Enabled;

   function Is_Movie_Maker_Enabled return Boolean is
   begin
      return Is_Movie_Maker_Enabled (Singleton);
   end Is_Movie_Maker_Enabled;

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


      procedure Register is
      begin
         Class := Registry.New_Class (Name, "EditorInterface", New_Instance'Unrestricted_Access,
           Free_Instance'Unrestricted_Access, Runs_In_Editor);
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
      Runtime.Register_Class ("EditorInterface", Godot.EditorInterface.EditorInterface'Tag, Make'Access,
        Counted => False);
   end Register;

begin
   Register;
end Godot.EditorInterface;
