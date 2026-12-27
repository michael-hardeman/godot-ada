--  GENERATED from extension_api.json by tools/generate.py. DO NOT EDIT.
--  Regenerate with: make generate

with Godot.Callables;
with Godot.Classes;
with Godot.Global_Scope;
with Godot.Object;
with Godot.Properties;
with Godot.Signals;
limited with Godot.Control;
limited with Godot.EditorCommandPalette;
limited with Godot.EditorDock;
limited with Godot.EditorFileSystem;
limited with Godot.EditorInspector;
limited with Godot.EditorPaths;
limited with Godot.EditorResourcePreview;
limited with Godot.EditorSelection;
limited with Godot.EditorSettings;
limited with Godot.EditorToaster;
limited with Godot.EditorUndoRedoManager;
limited with Godot.FileSystemDock;
limited with Godot.Node;
limited with Godot.Resource;
limited with Godot.ScenePaint2DEditor;
limited with Godot.Script;
limited with Godot.ScriptEditor;
limited with Godot.SubViewport;
limited with Godot.Theme;
limited with Godot.VBoxContainer;
limited with Godot.Window;

package Godot.EditorInterface is

   --  Godot editor's interface.
   --
   --  EditorInterface gives you control over Godot editor's window. It allows customizing the window, saving and
   --  (re-)loading scenes, rendering mesh previews, inspecting and editing resources and objects, and provides
   --  access to EditorSettings, EditorFileSystem, EditorResourcePreview, ScriptEditor, the editor viewport, and
   --  information about scenes.
   --  Note: This class shouldn't be instantiated directly. Instead, access the singleton directly by its name.
   --
   --    var editor_settings = EditorInterface.get_editor_settings()
   type EditorInterface is new Godot.Object.Object with null record;

   --  The engine's one instance of this class.
   function Singleton return EditorInterface;

   --  Returns true if the editor is currently exiting.
   function Is_Exiting (Self : Godot.EditorInterface.EditorInterface) return Boolean;

   --  Restarts the editor. This closes the editor and then opens the same project. If Save is true, the project
   --  will be saved before restarting.
   procedure Restart_Editor (Self : Godot.EditorInterface.EditorInterface; Save : Boolean := True);

   --  Returns the editor's EditorCommandPalette instance.
   --  Warning: Removing and freeing this node will render a part of the editor useless and may cause a crash.
   function Get_Command_Palette
     (Self : Godot.EditorInterface.EditorInterface) return Godot.EditorCommandPalette.EditorCommandPalette'Class;

   --  Returns the editor's EditorFileSystem instance.
   function Get_Resource_Filesystem
     (Self : Godot.EditorInterface.EditorInterface) return Godot.EditorFileSystem.EditorFileSystem'Class;

   --  Returns the EditorPaths singleton.
   function Get_Editor_Paths
     (Self : Godot.EditorInterface.EditorInterface) return Godot.EditorPaths.EditorPaths'Class;

   --  Returns the editor's EditorResourcePreview instance.
   function Get_Resource_Previewer
     (Self : Godot.EditorInterface.EditorInterface) return Godot.EditorResourcePreview.EditorResourcePreview'Class;

   --  Returns the editor's EditorSelection instance.
   function Get_Selection
     (Self : Godot.EditorInterface.EditorInterface) return Godot.EditorSelection.EditorSelection'Class;

   --  Returns the editor's EditorSettings instance.
   function Get_Editor_Settings
     (Self : Godot.EditorInterface.EditorInterface) return Godot.EditorSettings.EditorSettings'Class;

   --  Returns the editor's EditorToaster.
   function Get_Editor_Toaster
     (Self : Godot.EditorInterface.EditorInterface) return Godot.EditorToaster.EditorToaster'Class;

   --  Returns the editor's EditorUndoRedoManager.
   function Get_Editor_Undo_Redo
     (Self : Godot.EditorInterface.EditorInterface) return Godot.EditorUndoRedoManager.EditorUndoRedoManager'Class;

   --  Returns the editor's ScenePaint2DEditor instance.
   --  Warning: Removing and freeing this node will render a part of the editor useless and may cause a crash.
   function Get_Scene_Paint_2d
     (Self : Godot.EditorInterface.EditorInterface) return Godot.ScenePaint2DEditor.ScenePaint2DEditor'Class;

   --  Returns mesh previews rendered at the given size as an Array of Texture2Ds.
   --  Godot types: Meshes is Array[Mesh]; the result is Array[Texture2D].
   function Make_Mesh_Previews
     (Self         : Godot.EditorInterface.EditorInterface;
      Meshes       : Godot.GArray;
      Preview_Size : Integer) return Godot.GArray;

   --  Sets the enabled status of a plugin. The plugin name is the same as its directory name.
   procedure Set_Plugin_Enabled
     (Self    : Godot.EditorInterface.EditorInterface;
      Plugin  : Godot.GString;
      Enabled : Boolean);

   --  Returns true if the specified Plugin is enabled. The plugin name is the same as its directory name.
   function Is_Plugin_Enabled (Self : Godot.EditorInterface.EditorInterface; Plugin : Godot.GString) return Boolean;

   --  Returns the editor's Theme.
   --  Note: When creating custom editor UI, prefer accessing theme items directly from your GUI nodes using the
   --  get_theme_* methods.
   function Get_Editor_Theme (Self : Godot.EditorInterface.EditorInterface) return Godot.Theme.Theme'Class;

   --  Returns the main container of Godot editor's window. For example, you can use it to retrieve the size of
   --  the container and place your controls accordingly.
   --  Warning: Removing and freeing this node will render the editor useless and may cause a crash.
   function Get_Base_Control (Self : Godot.EditorInterface.EditorInterface) return Godot.Control.Control'Class;

   --  Returns the editor's ScriptEditor instance.
   --  Warning: Removing and freeing this node will render a part of the editor useless and may cause a crash.
   function Get_Script_Editor
     (Self : Godot.EditorInterface.EditorInterface) return Godot.ScriptEditor.ScriptEditor'Class;

   --  Returns the 2D editor SubViewport. It does not have a camera. Instead, the view transforms are done
   --  directly and can be accessed with Viewport.global_canvas_transform.
   function Get_Editor_Viewport_2d
     (Self : Godot.EditorInterface.EditorInterface) return Godot.SubViewport.SubViewport'Class;

   --  Returns the specified 3D editor SubViewport, from 0 to 3. The viewport can be used to access the active
   --  editor cameras with Viewport.Get_Camera_3d.
   function Get_Editor_Viewport_3d
     (Self : Godot.EditorInterface.EditorInterface;
      Idx  : Integer := 0) return Godot.SubViewport.SubViewport'Class;

   --  Returns the editor control responsible for legacy main screen plugins and tools.
   function Get_Editor_Main_Screen
     (Self : Godot.EditorInterface.EditorInterface) return Godot.VBoxContainer.VBoxContainer'Class;

   --  Sets the editor's current main screen to the one specified in Name. Name must match the title of the tab
   --  in question exactly (e.g. 2D, 3D, [code skip-lint]Script[/code], Game, or Asset Store for default tabs).
   procedure Set_Main_Screen_Editor (Self : Godot.EditorInterface.EditorInterface; Name : Godot.GString);

   --  Returns an EditorDock with the specified Name. Name must match the original (untranslated) title of the
   --  tab in question exactly (e.g., 2D, Scene, Audio). Returns null if the dock was not found.
   function Get_Dock_By_Name
     (Self : Godot.EditorInterface.EditorInterface;
      Name : Godot.GString) return Godot.EditorDock.EditorDock'Class;

   --  If true, enables distraction-free mode which hides side docks to increase the space available for the main
   --  view.
   procedure Set_Distraction_Free_Mode (Self : Godot.EditorInterface.EditorInterface; Enter : Boolean);

   --  If true, enables distraction-free mode which hides side docks to increase the space available for the main
   --  view.
   function Is_Distraction_Free_Mode_Enabled (Self : Godot.EditorInterface.EditorInterface) return Boolean;

   --  Returns true if multiple window support is enabled in the editor. Multiple window support is enabled if
   --  all of these statements are true:
   --  - EditorSettings.interface/multi_window/enable is true.
   --  - EditorSettings.interface/editor/display/single_window_mode is false.
   --  - Viewport.gui_embed_subwindows is false. This is forced to true on platforms that don't support multiple
   --  windows such as Web, or when the --single-window command line argument
   --  ($DOCS_URL/tutorials/editor/command_line_tutorial.html) is used.
   function Is_Multi_Window_Enabled (Self : Godot.EditorInterface.EditorInterface) return Boolean;

   --  Returns the actual scale of the editor UI (1.0 being 100% scale). This can be used to adjust position and
   --  dimensions of the UI added by plugins.
   --  Note: This value is set via the EditorSettings.interface/editor/appearance/display_scale and
   --  EditorSettings.interface/editor/appearance/custom_display_scale settings. The editor must be restarted for
   --  changes to be properly applied.
   function Get_Editor_Scale (Self : Godot.EditorInterface.EditorInterface) return Float;

   --  Returns the language currently used for the editor interface.
   function Get_Editor_Language (Self : Godot.EditorInterface.EditorInterface) return Godot.GString;

   --  Returns true if the 3D editor currently has snapping mode enabled, and false otherwise.
   function Is_Node_3d_Snap_Enabled (Self : Godot.EditorInterface.EditorInterface) return Boolean;

   --  Returns the amount of units the 3D editor's translation snapping is set to.
   function Get_Node_3d_Translate_Snap (Self : Godot.EditorInterface.EditorInterface) return Float;

   --  Returns the amount of degrees the 3D editor's rotational snapping is set to.
   function Get_Node_3d_Rotate_Snap (Self : Godot.EditorInterface.EditorInterface) return Float;

   --  Returns the amount of units the 3D editor's scale snapping is set to.
   function Get_Node_3d_Scale_Snap (Self : Godot.EditorInterface.EditorInterface) return Float;

   --  Pops up the Dialog in the editor UI with Window.Popup_Exclusive. The dialog must have no current parent,
   --  otherwise the method fails.
   --  See also Window.Set_Unparent_When_Invisible.
   procedure Popup_Dialog
     (Self   : Godot.EditorInterface.EditorInterface;
      Dialog : Godot.Window.Window'Class;
      Rect   : Godot.Rect2i := Godot.Rect2i'((0, 0), (0, 0)));

   --  Pops up the Dialog in the editor UI with Window.Popup_Exclusive_Centered. The dialog must have no current
   --  parent, otherwise the method fails.
   --  See also Window.Set_Unparent_When_Invisible.
   procedure Popup_Dialog_Centered
     (Self    : Godot.EditorInterface.EditorInterface;
      Dialog  : Godot.Window.Window'Class;
      Minsize : Godot.Vector2i := Godot.Vector2i'(0, 0));

   --  Pops up the Dialog in the editor UI with Window.Popup_Exclusive_Centered_Ratio. The dialog must have no
   --  current parent, otherwise the method fails.
   --  See also Window.Set_Unparent_When_Invisible.
   procedure Popup_Dialog_Centered_Ratio
     (Self   : Godot.EditorInterface.EditorInterface;
      Dialog : Godot.Window.Window'Class;
      Ratio  : Float := 0.8);

   --  Pops up the Dialog in the editor UI with Window.Popup_Exclusive_Centered_Clamped. The dialog must have no
   --  current parent, otherwise the method fails.
   --  See also Window.Set_Unparent_When_Invisible.
   procedure Popup_Dialog_Centered_Clamped
     (Self           : Godot.EditorInterface.EditorInterface;
      Dialog         : Godot.Window.Window'Class;
      Minsize        : Godot.Vector2i := Godot.Vector2i'(0, 0);
      Fallback_Ratio : Float := 0.75);

   --  Returns the name of the currently activated feature profile. If the default profile is currently active,
   --  an empty string is returned instead.
   --  In order to get a reference to the EditorFeatureProfile, you must load the feature profile using
   --  EditorFeatureProfile.Load_From_File.
   --  Note: Feature profiles created via the user interface are loaded from the feature_profiles directory, as a
   --  file with the .profile extension. The editor configuration folder can be found by using
   --  EditorPaths.Get_Config_Dir.
   function Get_Current_Feature_Profile (Self : Godot.EditorInterface.EditorInterface) return Godot.GString;

   --  Selects and activates the specified feature profile with the given Profile_Name. Set Profile_Name to an
   --  empty string to reset to the default feature profile.
   --  A feature profile can be created programmatically using the EditorFeatureProfile class.
   --  Note: The feature profile that gets activated must be located in the feature_profiles directory, as a file
   --  with the .profile extension. If a profile could not be found, an error occurs. The editor configuration
   --  folder can be found by using EditorPaths.Get_Config_Dir.
   procedure Set_Current_Feature_Profile (Self : Godot.EditorInterface.EditorInterface; Profile_Name : Godot.GString);

   --  Pops up an editor dialog for selecting a Node from the edited scene. The Callback must take a single
   --  argument of type NodePath. It is called on the selected NodePath or the empty path ^"" if the dialog is
   --  canceled. If Valid_Types is provided, the dialog will only show Nodes that match one of the listed Node
   --  types. If Current_Value is provided, the Node will be automatically selected in the tree, if it exists.
   --  Example: Display the node selection dialog as soon as this node is added to the tree for the first time:
   --
   --    func _ready():
   --        if Engine.is_editor_hint():
   --            EditorInterface.popup_node_selector(_on_node_selected, ["Button"])
   --
   --    func _on_node_selected(node_path):
   --        if node_path.is_empty():
   --            print("node selection canceled")
   --        else:
   --            print("selected ", node_path)
   --  Godot types: Valid_Types is Array[StringName].
   procedure Popup_Node_Selector
     (Self          : Godot.EditorInterface.EditorInterface;
      Callback      : Godot.Callable;
      Valid_Types   : Godot.GArray := Godot.Empty;
      Current_Value : Godot.Node.Node'Class);

   --  Popup_Node_Selector with Current_Value at its default.
   procedure Popup_Node_Selector
     (Self        : Godot.EditorInterface.EditorInterface;
      Callback    : Godot.Callable;
      Valid_Types : Godot.GArray := Godot.Empty);

   --  Pops up an editor dialog for selecting properties from Object. The Callback must take a single argument of
   --  type NodePath. It is called on the selected property path (see NodePath.Get_As_Property_Path) or the empty
   --  path ^"" if the dialog is canceled. If Type_Filter is provided, the dialog will only show properties that
   --  match one of the listed Variant.Type values. If Current_Value is provided, the property will be selected
   --  automatically in the property list, if it exists.
   --
   --    func _ready():
   --        if Engine.is_editor_hint():
   --            EditorInterface.popup_property_selector(this, _on_property_selected, [TYPE_INT])
   --
   --    func _on_property_selected(property_path):
   --        if property_path.is_empty():
   --            print("property selection canceled")
   --        else:
   --            print("selected ", property_path)
   procedure Popup_Property_Selector
     (Self          : Godot.EditorInterface.EditorInterface;
      Object_Value  : Godot.Object.Object'Class;
      Callback      : Godot.Callable;
      Type_Filter   : Godot.PackedInt32Array := Godot.Empty;
      Current_Value : Godot.GString := "");

   --  Pops up an editor dialog for selecting a method from Object. The Callback must take a single argument of
   --  type String which will contain the name of the selected method or be empty if the dialog is canceled. If
   --  Current_Value is provided, the method will be selected automatically in the method list, if it exists.
   procedure Popup_Method_Selector
     (Self          : Godot.EditorInterface.EditorInterface;
      Object_Value  : Godot.Object.Object'Class;
      Callback      : Godot.Callable;
      Current_Value : Godot.GString := "");

   --  Pops up an editor dialog for quick selecting a resource file. The Callback must take a single argument of
   --  type String which will contain the path of the selected resource or be empty if the dialog is canceled. If
   --  Base_Types is provided, the dialog will only show resources that match these types. Only types deriving
   --  from Resource are supported.
   --  Godot types: Base_Types is Array[StringName].
   procedure Popup_Quick_Open
     (Self       : Godot.EditorInterface.EditorInterface;
      Callback   : Godot.Callable;
      Base_Types : Godot.GArray := Godot.Empty);

   --  Pops up an editor dialog for creating an object.
   --  The Callback must take a single argument of type String, which will contain the type name of the selected
   --  object (or the script path of the type, if the type is created from a script), or be an empty string if no
   --  item is selected.
   --  The Base_Type specifies the base type of objects to display. For example, if you set this to "Resource",
   --  all types derived from Resource will display in the create dialog.
   --  The Current_Type will be passed in the search box of the create dialog, and the specified type can be
   --  immediately selected when the dialog pops up. If the Current_Type is not derived from Base_Type, there
   --  will be no result of the type in the dialog.
   --  The Dialog_Title allows you to define a custom title for the dialog. This is useful if you want to
   --  accurately hint the usage of the dialog. If the Dialog_Title is an empty string, the dialog will use
   --  "Create New 'Base Type'" as the default title.
   --  The Type_Blocklist contains a list of type names, and the types in the blocklist will be hidden from the
   --  create dialog.
   --  Note: Trying to list the base type in the Type_Blocklist will hide all types derived from the base type
   --  from the create dialog.
   --  Godot types: Type_Blocklist is Array[StringName].
   procedure Popup_Create_Dialog
     (Self           : Godot.EditorInterface.EditorInterface;
      Callback       : Godot.Callable;
      Base_Type      : Godot.StringName := "";
      Current_Type   : Godot.GString := "";
      Dialog_Title   : Godot.GString := "";
      Type_Blocklist : Godot.GArray := Godot.Empty);

   --  Returns the editor's FileSystemDock instance.
   --  Warning: Removing and freeing this node will render a part of the editor useless and may cause a crash.
   function Get_File_System_Dock
     (Self : Godot.EditorInterface.EditorInterface) return Godot.FileSystemDock.FileSystemDock'Class;

   --  Selects the file, with the path provided by File, in the FileSystem dock.
   procedure Select_File (Self : Godot.EditorInterface.EditorInterface; File : Godot.GString);

   --  Returns an array containing the paths of the currently selected files (and directories) in the
   --  FileSystemDock.
   function Get_Selected_Paths (Self : Godot.EditorInterface.EditorInterface) return Godot.PackedStringArray;

   --  Returns the current path being viewed in the FileSystemDock.
   function Get_Current_Path (Self : Godot.EditorInterface.EditorInterface) return Godot.GString;

   --  Returns the current directory being viewed in the FileSystemDock. If a file is selected, its base
   --  directory will be returned using String.Get_Base_Dir instead.
   function Get_Current_Directory (Self : Godot.EditorInterface.EditorInterface) return Godot.GString;

   --  Returns the editor's EditorInspector instance.
   --  Warning: Removing and freeing this node will render a part of the editor useless and may cause a crash.
   function Get_Inspector
     (Self : Godot.EditorInterface.EditorInterface) return Godot.EditorInspector.EditorInspector'Class;

   --  Shows the given property on the given Object in the editor's Inspector dock. If Inspector_Only is true,
   --  plugins will not attempt to edit Object.
   procedure Inspect_Object
     (Self           : Godot.EditorInterface.EditorInterface;
      Object_Value   : Godot.Object.Object'Class;
      For_Property   : Godot.GString := "";
      Inspector_Only : Boolean := False);

   --  Edits the given Resource. If the resource is a Script you can also edit it with Edit_Script to specify the
   --  line and column position.
   procedure Edit_Resource
     (Self           : Godot.EditorInterface.EditorInterface;
      Resource_Value : Godot.Resource.Resource'Class);

   --  Edits the given Node. The node will be also selected if it's inside the scene tree.
   procedure Edit_Node (Self : Godot.EditorInterface.EditorInterface; Node_Value : Godot.Node.Node'Class);

   --  Edits the given Script. The line and column on which to open the script can also be specified. The script
   --  will be open with the user-configured editor for the script's language which may be an external editor.
   procedure Edit_Script
     (Self         : Godot.EditorInterface.EditorInterface;
      Script_Value : Godot.Script.Script'Class;
      Line         : Integer := -1;
      Column       : Integer := 0;
      Grab_Focus   : Boolean := True);

   --  Opens the scene at the given path. If Set_Inherited is true, creates a new inherited scene.
   procedure Open_Scene_From_Path
     (Self           : Godot.EditorInterface.EditorInterface;
      Scene_Filepath : Godot.GString;
      Set_Inherited  : Boolean := False);

   --  Reloads the scene at the given path. Fails if the scene is not open.
   procedure Reload_Scene_From_Path (Self : Godot.EditorInterface.EditorInterface; Scene_Filepath : Godot.GString);

   --  If Edited is true, the object is marked as edited.
   --  Note: This is primarily used by the editor for Resource based objects to track their modified state. For
   --  example, any changes to an open scene, a resource in the inspector, or an edited script will cause this
   --  method to be called with true. Saving the scene, script, or resource resets the edited state by calling
   --  this method with false.
   --  Note: Each call to this method increments the object's edited version. This is used to track changes in
   --  the editor and to trigger when thumbnails should be regenerated for resources.
   procedure Set_Object_Edited
     (Self         : Godot.EditorInterface.EditorInterface;
      Object_Value : Godot.Object.Object'Class;
      Edited       : Boolean);

   --  Returns true if the object has been marked as edited through Set_Object_Edited.
   function Is_Object_Edited
     (Self         : Godot.EditorInterface.EditorInterface;
      Object_Value : Godot.Object.Object'Class) return Boolean;

   --  Returns an array with the file paths of the currently opened scenes.
   function Get_Open_Scenes (Self : Godot.EditorInterface.EditorInterface) return Godot.PackedStringArray;

   --  Returns an array of file paths of currently unsaved scenes.
   function Get_Unsaved_Scenes (Self : Godot.EditorInterface.EditorInterface) return Godot.PackedStringArray;

   --  Returns an array with references to the root nodes of the currently opened scenes.
   --  Godot types: the result is Array[Node].
   function Get_Open_Scene_Roots (Self : Godot.EditorInterface.EditorInterface) return Godot.GArray;

   --  Returns the edited (current) scene's root Node.
   function Get_Edited_Scene_Root (Self : Godot.EditorInterface.EditorInterface) return Godot.Node.Node'Class;

   --  Makes Node root of the currently opened scene. Only works if the scene is empty. If the Node is a scene
   --  instance, an inheriting scene will be created.
   procedure Add_Root_Node (Self : Godot.EditorInterface.EditorInterface; Node_Value : Godot.Node.Node'Class);

   --  Saves the currently active scene. Returns either OK or ERR_CANT_CREATE.
   function Save_Scene (Self : Godot.EditorInterface.EditorInterface) return Godot.Global_Scope.Error;

   --  Save_Scene, raising Godot_Error unless the result is OK.
   procedure Save_Scene (Self : Godot.EditorInterface.EditorInterface);

   --  Saves the currently active scene as a file at Path.
   procedure Save_Scene_As
     (Self         : Godot.EditorInterface.EditorInterface;
      Path         : Godot.GString;
      With_Preview : Boolean := True);

   --  Saves all opened scenes in the editor.
   procedure Save_All_Scenes (Self : Godot.EditorInterface.EditorInterface);

   --  Closes the currently active scene, discarding any pending changes in the process. Returns OK on success or
   --  ERR_DOES_NOT_EXIST if there is no scene to close.
   function Close_Scene (Self : Godot.EditorInterface.EditorInterface) return Godot.Global_Scope.Error;

   --  Close_Scene, raising Godot_Error unless the result is OK.
   procedure Close_Scene (Self : Godot.EditorInterface.EditorInterface);

   --  Marks the current scene tab as unsaved.
   procedure Mark_Scene_As_Unsaved (Self : Godot.EditorInterface.EditorInterface);

   --  Plays the main scene.
   procedure Play_Main_Scene (Self : Godot.EditorInterface.EditorInterface);

   --  Plays the currently active scene.
   procedure Play_Current_Scene (Self : Godot.EditorInterface.EditorInterface);

   --  Plays the scene specified by its filepath.
   procedure Play_Custom_Scene (Self : Godot.EditorInterface.EditorInterface; Scene_Filepath : Godot.GString);

   --  Stops the scene that is currently playing.
   procedure Stop_Playing_Scene (Self : Godot.EditorInterface.EditorInterface);

   --  Returns true if a scene is currently being played, false otherwise. Paused scenes are considered as being
   --  played.
   function Is_Playing_Scene (Self : Godot.EditorInterface.EditorInterface) return Boolean;

   --  Returns the name of the scene that is being played. If no scene is currently being played, returns an
   --  empty string.
   function Get_Playing_Scene (Self : Godot.EditorInterface.EditorInterface) return Godot.GString;

   --  If true, the Movie Maker mode is enabled in the editor. See MovieWriter for more information.
   procedure Set_Movie_Maker_Enabled (Self : Godot.EditorInterface.EditorInterface; Enabled : Boolean);

   --  If true, the Movie Maker mode is enabled in the editor. See MovieWriter for more information.
   function Is_Movie_Maker_Enabled (Self : Godot.EditorInterface.EditorInterface) return Boolean;

   --  The methods above, called on the Singleton.
   function Is_Exiting return Boolean;
   procedure Restart_Editor (Save : Boolean := True);
   function Get_Command_Palette return Godot.EditorCommandPalette.EditorCommandPalette'Class;
   function Get_Resource_Filesystem return Godot.EditorFileSystem.EditorFileSystem'Class;
   function Get_Editor_Paths return Godot.EditorPaths.EditorPaths'Class;
   function Get_Resource_Previewer return Godot.EditorResourcePreview.EditorResourcePreview'Class;
   function Get_Selection return Godot.EditorSelection.EditorSelection'Class;
   function Get_Editor_Settings return Godot.EditorSettings.EditorSettings'Class;
   function Get_Editor_Toaster return Godot.EditorToaster.EditorToaster'Class;
   function Get_Editor_Undo_Redo return Godot.EditorUndoRedoManager.EditorUndoRedoManager'Class;
   function Get_Scene_Paint_2d return Godot.ScenePaint2DEditor.ScenePaint2DEditor'Class;
   function Make_Mesh_Previews (Meshes : Godot.GArray; Preview_Size : Integer) return Godot.GArray;
   procedure Set_Plugin_Enabled (Plugin : Godot.GString; Enabled : Boolean);
   function Is_Plugin_Enabled (Plugin : Godot.GString) return Boolean;
   function Get_Editor_Theme return Godot.Theme.Theme'Class;
   function Get_Base_Control return Godot.Control.Control'Class;
   function Get_Script_Editor return Godot.ScriptEditor.ScriptEditor'Class;
   function Get_Editor_Viewport_2d return Godot.SubViewport.SubViewport'Class;
   function Get_Editor_Viewport_3d (Idx : Integer := 0) return Godot.SubViewport.SubViewport'Class;
   function Get_Editor_Main_Screen return Godot.VBoxContainer.VBoxContainer'Class;
   procedure Set_Main_Screen_Editor (Name : Godot.GString);
   function Get_Dock_By_Name (Name : Godot.GString) return Godot.EditorDock.EditorDock'Class;
   procedure Set_Distraction_Free_Mode (Enter : Boolean);
   function Is_Distraction_Free_Mode_Enabled return Boolean;
   function Is_Multi_Window_Enabled return Boolean;
   function Get_Editor_Scale return Float;
   function Get_Editor_Language return Godot.GString;
   function Is_Node_3d_Snap_Enabled return Boolean;
   function Get_Node_3d_Translate_Snap return Float;
   function Get_Node_3d_Rotate_Snap return Float;
   function Get_Node_3d_Scale_Snap return Float;
   procedure Popup_Dialog (Dialog : Godot.Window.Window'Class; Rect : Godot.Rect2i := Godot.Rect2i'((0, 0), (0, 0)));
   procedure Popup_Dialog_Centered
     (Dialog  : Godot.Window.Window'Class;
      Minsize : Godot.Vector2i := Godot.Vector2i'(0, 0));
   procedure Popup_Dialog_Centered_Ratio (Dialog : Godot.Window.Window'Class; Ratio : Float := 0.8);
   procedure Popup_Dialog_Centered_Clamped
     (Dialog         : Godot.Window.Window'Class;
      Minsize        : Godot.Vector2i := Godot.Vector2i'(0, 0);
      Fallback_Ratio : Float := 0.75);
   function Get_Current_Feature_Profile return Godot.GString;
   procedure Set_Current_Feature_Profile (Profile_Name : Godot.GString);
   procedure Popup_Node_Selector
     (Callback      : Godot.Callable;
      Valid_Types   : Godot.GArray := Godot.Empty;
      Current_Value : Godot.Node.Node'Class);
   procedure Popup_Node_Selector (Callback : Godot.Callable; Valid_Types : Godot.GArray := Godot.Empty);
   procedure Popup_Property_Selector
     (Object_Value  : Godot.Object.Object'Class;
      Callback      : Godot.Callable;
      Type_Filter   : Godot.PackedInt32Array := Godot.Empty;
      Current_Value : Godot.GString := "");
   procedure Popup_Method_Selector
     (Object_Value  : Godot.Object.Object'Class;
      Callback      : Godot.Callable;
      Current_Value : Godot.GString := "");
   procedure Popup_Quick_Open (Callback : Godot.Callable; Base_Types : Godot.GArray := Godot.Empty);
   procedure Popup_Create_Dialog
     (Callback       : Godot.Callable;
      Base_Type      : Godot.StringName := "";
      Current_Type   : Godot.GString := "";
      Dialog_Title   : Godot.GString := "";
      Type_Blocklist : Godot.GArray := Godot.Empty);
   function Get_File_System_Dock return Godot.FileSystemDock.FileSystemDock'Class;
   procedure Select_File (File : Godot.GString);
   function Get_Selected_Paths return Godot.PackedStringArray;
   function Get_Current_Path return Godot.GString;
   function Get_Current_Directory return Godot.GString;
   function Get_Inspector return Godot.EditorInspector.EditorInspector'Class;
   procedure Inspect_Object
     (Object_Value   : Godot.Object.Object'Class;
      For_Property   : Godot.GString := "";
      Inspector_Only : Boolean := False);
   procedure Edit_Resource (Resource_Value : Godot.Resource.Resource'Class);
   procedure Edit_Node (Node_Value : Godot.Node.Node'Class);
   procedure Edit_Script
     (Script_Value : Godot.Script.Script'Class;
      Line         : Integer := -1;
      Column       : Integer := 0;
      Grab_Focus   : Boolean := True);
   procedure Open_Scene_From_Path (Scene_Filepath : Godot.GString; Set_Inherited : Boolean := False);
   procedure Reload_Scene_From_Path (Scene_Filepath : Godot.GString);
   procedure Set_Object_Edited (Object_Value : Godot.Object.Object'Class; Edited : Boolean);
   function Is_Object_Edited (Object_Value : Godot.Object.Object'Class) return Boolean;
   function Get_Open_Scenes return Godot.PackedStringArray;
   function Get_Unsaved_Scenes return Godot.PackedStringArray;
   function Get_Open_Scene_Roots return Godot.GArray;
   function Get_Edited_Scene_Root return Godot.Node.Node'Class;
   procedure Add_Root_Node (Node_Value : Godot.Node.Node'Class);
   function Save_Scene return Godot.Global_Scope.Error;
   procedure Save_Scene;
   procedure Save_Scene_As (Path : Godot.GString; With_Preview : Boolean := True);
   procedure Save_All_Scenes;
   function Close_Scene return Godot.Global_Scope.Error;
   procedure Close_Scene;
   procedure Mark_Scene_As_Unsaved;
   procedure Play_Main_Scene;
   procedure Play_Current_Scene;
   procedure Play_Custom_Scene (Scene_Filepath : Godot.GString);
   procedure Stop_Playing_Scene;
   function Is_Playing_Scene return Boolean;
   function Get_Playing_Scene return Godot.GString;
   procedure Set_Movie_Maker_Enabled (Enabled : Boolean);
   function Is_Movie_Maker_Enabled return Boolean;

   --  Make Extended, an Ada type derived from EditorInterface, a new Godot class named Name. Give the procedures
   --  that override Godot's virtual methods (Ready => My_Ready'Access...); leave out the others. Instantiate at
   --  library level, and call Register when your library initializes at the Scene level (on the main thread).
   --  Runs_In_Editor: run the class's code in the editor too, as GDScript's @tool does.
   generic
      type Extended is new Godot.EditorInterface.EditorInterface with private;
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
   package Extension is

      package Shared is new Godot.Classes
        (Extended, Name, "EditorInterface", Runs_In_Editor, Notification, Is_Abstract, Is_Virtual, Icon, Image,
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

end Godot.EditorInterface;
