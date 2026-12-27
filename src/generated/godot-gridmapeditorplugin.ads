--  GENERATED from extension_api.json by tools/generate.py. DO NOT EDIT.
--  Regenerate with: make generate

with Godot.Callables;
with Godot.Classes;
with Godot.EditorPlugin;
with Godot.Global_Scope;
with Godot.Object;
with Godot.Properties;
with Godot.Signals;
limited with Godot.Camera3D;
limited with Godot.ConfigFile;
limited with Godot.Control;
limited with Godot.GridMap;
limited with Godot.InputEvent;
limited with Godot.Texture2D;

package Godot.GridMapEditorPlugin is

   --  Editor for GridMap nodes.
   --
   --  GridMapEditorPlugin provides access to the GridMap editor functionality.
   type GridMapEditorPlugin is new Godot.EditorPlugin.EditorPlugin with null record;

   --  A new GridMapEditorPlugin, like GridMapEditorPlugin.new () in GDScript.
   function Create return GridMapEditorPlugin'Class;

   --  Returns the GridMap node currently edited by the grid map editor.
   function Get_Current_Grid_Map
     (Self : Godot.GridMapEditorPlugin.GridMapEditorPlugin) return Godot.GridMap.GridMap'Class;

   --  Selects the cells inside the given bounds from Begin_Value to End_Value.
   procedure Set_Selection
     (Self        : Godot.GridMapEditorPlugin.GridMapEditorPlugin;
      Begin_Value : Godot.Vector3i;
      End_Value   : Godot.Vector3i);

   --  Deselects any currently selected cells.
   procedure Clear_Selection (Self : Godot.GridMapEditorPlugin.GridMapEditorPlugin);

   --  Returns the cell coordinate bounds of the current selection. Use Has_Selection to check if there is an
   --  active selection.
   function Get_Selection (Self : Godot.GridMapEditorPlugin.GridMapEditorPlugin) return Godot.AABB;

   --  Returns true if there are selected cells.
   function Has_Selection (Self : Godot.GridMapEditorPlugin.GridMapEditorPlugin) return Boolean;

   --  Returns an array of Vector3is with the selected cells' coordinates.
   function Get_Selected_Cells (Self : Godot.GridMapEditorPlugin.GridMapEditorPlugin) return Godot.GArray;

   --  Selects the MeshLibrary item with the given index in the grid map editor's palette. If a negative index is
   --  given, no item will be selected. If a value greater than the last index is given, the last item will be
   --  selected.
   --  Note: The indices might not be in the same order as they appear in the editor's interface.
   procedure Set_Selected_Palette_Item (Self : Godot.GridMapEditorPlugin.GridMapEditorPlugin; Item : Integer);

   --  Returns the index of the selected MeshLibrary item in the grid map editor's palette or -1 if no item is
   --  selected.
   --  Note: The indices might not be in the same order as they appear in the editor's interface.
   function Get_Selected_Palette_Item (Self : Godot.GridMapEditorPlugin.GridMapEditorPlugin) return Integer;

   --  Make Extended, an Ada type derived from GridMapEditorPlugin, a new Godot class named Name. Give the
   --  procedures that override Godot's virtual methods (Ready => My_Ready'Access...); leave out the others.
   --  Instantiate at library level, and call Register when your library initializes at the Scene level (on the
   --  main thread).
   --  Runs_In_Editor: run the class's code in the editor too, as GDScript's @tool does.
   generic
      type Extended is new Godot.GridMapEditorPlugin.GridMapEditorPlugin with private;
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
      --  EditorPlugin, otherwise Event is forwarded to other Editor classes. (Godot's
      --  _forward_canvas_gui_input; in full: Godot.EditorPlugin.Extension)
      Forward_Canvas_Gui_Input :
        access function
          (Self  : in out Extended;
           Event : Godot.InputEvent.InputEvent'Class)
          return Boolean := null;
      --  Called by the engine when the 2D editor's viewport is updated. Viewport_Control is an overlay on top
      --  of the viewport and it can be used for drawing. You can update the viewport manually by calling
      --  Update_Overlays. (Godot's _forward_canvas_draw_over_viewport; in full: Godot.EditorPlugin.Extension)
      Forward_Canvas_Draw_Over_Viewport :
        access procedure
          (Self             : in out Extended;
           Viewport_Control : Godot.Control.Control'Class) := null;
      --  This method is the same as Forward_Canvas_Draw_Over_Viewport, except it draws on top of everything.
      --  Useful when you need an extra layer that shows over anything else. (Godot's
      --  _forward_canvas_force_draw_over_viewport; in full: Godot.EditorPlugin.Extension)
      Forward_Canvas_Force_Draw_Over_Viewport :
        access procedure
          (Self             : in out Extended;
           Viewport_Control : Godot.Control.Control'Class) := null;
      --  Called when there is a root node in the current edited scene, Handles is implemented, and an
      --  InputEvent happens in the 3D viewport. The return value decides whether the InputEvent is consumed
      --  or forwarded to other EditorPlugins. See AfterGUIInput for options. (Godot's _forward_3d_gui_input;
      --  in full: Godot.EditorPlugin.Extension)
      Forward_3d_Gui_Input :
        access function
          (Self            : in out Extended;
           Viewport_Camera : Godot.Camera3D.Camera3D'Class;
           Event           : Godot.InputEvent.InputEvent'Class)
          return Integer := null;
      --  Called by the engine when the 3D editor's viewport is updated. Viewport_Control is an overlay on top
      --  of the viewport and it can be used for drawing. You can update the viewport manually by calling
      --  Update_Overlays. (Godot's _forward_3d_draw_over_viewport; in full: Godot.EditorPlugin.Extension)
      Forward_3d_Draw_Over_Viewport :
        access procedure
          (Self             : in out Extended;
           Viewport_Control : Godot.Control.Control'Class) := null;
      --  This method is the same as Forward_3d_Draw_Over_Viewport, except it draws on top of everything.
      --  Useful when you need an extra layer that shows over anything else. (Godot's
      --  _forward_3d_force_draw_over_viewport; in full: Godot.EditorPlugin.Extension)
      Forward_3d_Force_Draw_Over_Viewport :
        access procedure
          (Self             : in out Extended;
           Viewport_Control : Godot.Control.Control'Class) := null;
      --  Override this method in your plugin to provide the name of the plugin when displayed in the Godot
      --  editor. (Godot's _get_plugin_name; in full: Godot.EditorPlugin.Extension)
      Get_Plugin_Name :
        access function
          (Self : in out Extended)
          return Godot.GString := null;
      --  Override this method in your plugin to return a Texture2D in order to give it an icon. (Godot's
      --  _get_plugin_icon; in full: Godot.EditorPlugin.Extension)
      Get_Plugin_Icon :
        access function
          (Self : in out Extended)
          return Godot.Texture2D.Texture2D'Class := null;
      --  Return true if this is a main screen editor plugin (it goes in the workspace selector together with
      --  2D, 3D, Script, Game, and Asset Store). (Godot's _has_main_screen; in full:
      --  Godot.EditorPlugin.Extension)
      Has_Main_Screen :
        access function
          (Self : in out Extended)
          return Boolean := null;
      --  This function will be called when the editor is requested to become visible. It is used for plugins
      --  that edit a specific object type. (Godot's _make_visible; in full: Godot.EditorPlugin.Extension)
      Make_Visible :
        access procedure
          (Self    : in out Extended;
           Visible : Boolean) := null;
      --  This function is used for plugins that edit specific object types (nodes or resources). It requests
      --  the editor to edit the given object. (Godot's _edit; in full: Godot.EditorPlugin.Extension)
      Edit :
        access procedure
          (Self         : in out Extended;
           Object_Value : Godot.Object.Object'Class) := null;
      --  Implement this function if your plugin edits a specific type of object (Resource or Node). If you
      --  return true, then you will get the functions Edit and Make_Visible called when the editor requests
      --  them. If you have declared the methods Forward_Canvas_Gui_Input and Forward_3d_Gui_Input these will
      --  be called too. (Godot's _handles; in full: Godot.EditorPlugin.Extension)
      Handles :
        access function
          (Self         : in out Extended;
           Object_Value : Godot.Object.Object'Class)
          return Boolean := null;
      --  Override this method to provide a state data you want to be saved, like view position, grid
      --  settings, folding, etc. This is used when saving the scene (so state is kept when opening it again)
      --  and for switching tabs (so state can be restored when the tab returns). This data is automatically
      --  saved for each scene in an editstate file in the editor metadata folder. If you want to store global
      --  (scene-independent) editor data for your plugin, you can use Get_Window_Layout instead. (Godot's
      --  _get_state; in full: Godot.EditorPlugin.Extension)
      Get_State :
        access function
          (Self : in out Extended)
          return Godot.Dictionary := null;
      --  Restore the state saved by Get_State. This method is called when the current scene tab is changed in
      --  the editor. (Godot's _set_state; in full: Godot.EditorPlugin.Extension)
      Set_State :
        access procedure
          (Self  : in out Extended;
           State : Godot.Dictionary) := null;
      --  Clear all the state and reset the object being edited to zero. This ensures your plugin does not
      --  keep editing a currently existing node, or a node from the wrong scene. (Godot's _clear; in full:
      --  Godot.EditorPlugin.Extension)
      Clear :
        access procedure
          (Self : in out Extended) := null;
      --  Override this method to provide a custom message that lists unsaved changes. The editor will call
      --  this method when exiting or when closing a scene, and display the returned string in a confirmation
      --  dialog. Return empty string if the plugin has no unsaved changes. (Godot's _get_unsaved_status; in
      --  full: Godot.EditorPlugin.Extension)
      Get_Unsaved_Status :
        access function
          (Self      : in out Extended;
           For_Scene : Godot.GString)
          return Godot.GString := null;
      --  This method is called after the editor saves the project or when it's closed. It asks the plugin to
      --  save edited external scenes/resources. (Godot's _save_external_data; in full:
      --  Godot.EditorPlugin.Extension)
      Save_External_Data :
        access procedure
          (Self : in out Extended) := null;
      --  This method is called when the editor is about to save the project, switch to another tab, etc. It
      --  asks the plugin to apply any pending state changes to ensure consistency. (Godot's _apply_changes;
      --  in full: Godot.EditorPlugin.Extension)
      Apply_Changes :
        access procedure
          (Self : in out Extended) := null;
      --  This is for editors that edit script-based objects. You can return a list of breakpoints in the
      --  format (script:line), for example: res://path_to_script.gd:25. (Godot's _get_breakpoints; in full:
      --  Godot.EditorPlugin.Extension)
      Get_Breakpoints :
        access function
          (Self : in out Extended)
          return Godot.PackedStringArray := null;
      --  Restore the plugin GUI layout and data saved by Get_Window_Layout. This method is called for every
      --  plugin on editor startup. Use the provided Configuration file to read your saved data. (Godot's
      --  _set_window_layout; in full: Godot.EditorPlugin.Extension)
      Set_Window_Layout :
        access procedure
          (Self          : in out Extended;
           Configuration : Godot.ConfigFile.ConfigFile'Class) := null;
      --  Override this method to provide the GUI layout of the plugin or any other data you want to be
      --  stored. This is used to save the project's editor layout when Queue_Save_Layout is called or the
      --  editor layout was changed (for example changing the position of a dock). The data is stored in the
      --  editor_layout.cfg file in the editor metadata directory. (Godot's _get_window_layout; in full:
      --  Godot.EditorPlugin.Extension)
      Get_Window_Layout :
        access procedure
          (Self          : in out Extended;
           Configuration : Godot.ConfigFile.ConfigFile'Class) := null;
      --  This method is called when the editor is about to run the project. The plugin can then perform
      --  required operations before the project runs. (Godot's _build; in full: Godot.EditorPlugin.Extension)
      Build :
        access function
          (Self : in out Extended)
          return Boolean := null;
      --  This function is called when an individual scene is about to be played in the editor. Args is a list
      --  of command line arguments that will be passed to the new Godot instance, which will be replaced by
      --  the list returned by this function. (Godot's _run_scene; in full: Godot.EditorPlugin.Extension)
      Run_Scene :
        access function
          (Self  : in out Extended;
           Scene : Godot.GString;
           Args  : Godot.PackedStringArray)
          return Godot.PackedStringArray := null;
      --  Called by the engine when the user enables the EditorPlugin in the Plugin tab of the project
      --  settings window. (Godot's _enable_plugin; in full: Godot.EditorPlugin.Extension)
      Enable_Plugin :
        access procedure
          (Self : in out Extended) := null;
      --  Called by the engine when the user disables the EditorPlugin in the Plugin tab of the project
      --  settings window. (Godot's _disable_plugin; in full: Godot.EditorPlugin.Extension)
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
        (Extended, Name, "GridMapEditorPlugin", Runs_In_Editor, Notification, Is_Abstract, Is_Virtual, Icon, Image,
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

end Godot.GridMapEditorPlugin;
