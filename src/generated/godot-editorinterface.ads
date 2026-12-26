--  GENERATED from extension_api.json by tools/generate.py. DO NOT EDIT.
--  Regenerate with: make generate

with Godot.Callables;
with Godot.Classes;
with Godot.Global_Scope;
with Godot.Object;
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

   type EditorInterface is new Godot.Object.Object with null record;

   --  The engine's one instance of this class.
   function Singleton return EditorInterface;

   function Is_Exiting (Self : Godot.EditorInterface.EditorInterface) return Boolean;

   procedure Restart_Editor (Self : Godot.EditorInterface.EditorInterface; Save : Boolean := True);

   function Get_Command_Palette
     (Self : Godot.EditorInterface.EditorInterface) return Godot.EditorCommandPalette.EditorCommandPalette'Class;

   function Get_Resource_Filesystem
     (Self : Godot.EditorInterface.EditorInterface) return Godot.EditorFileSystem.EditorFileSystem'Class;

   function Get_Editor_Paths
     (Self : Godot.EditorInterface.EditorInterface) return Godot.EditorPaths.EditorPaths'Class;

   function Get_Resource_Previewer
     (Self : Godot.EditorInterface.EditorInterface) return Godot.EditorResourcePreview.EditorResourcePreview'Class;

   function Get_Selection
     (Self : Godot.EditorInterface.EditorInterface) return Godot.EditorSelection.EditorSelection'Class;

   function Get_Editor_Settings
     (Self : Godot.EditorInterface.EditorInterface) return Godot.EditorSettings.EditorSettings'Class;

   function Get_Editor_Toaster
     (Self : Godot.EditorInterface.EditorInterface) return Godot.EditorToaster.EditorToaster'Class;

   function Get_Editor_Undo_Redo
     (Self : Godot.EditorInterface.EditorInterface) return Godot.EditorUndoRedoManager.EditorUndoRedoManager'Class;

   function Get_Scene_Paint_2d
     (Self : Godot.EditorInterface.EditorInterface) return Godot.ScenePaint2DEditor.ScenePaint2DEditor'Class;

   --  Godot types: Meshes is Array[Mesh]; the result is Array[Texture2D].
   function Make_Mesh_Previews
     (Self         : Godot.EditorInterface.EditorInterface;
      Meshes       : Godot.GArray;
      Preview_Size : Integer) return Godot.GArray;

   procedure Set_Plugin_Enabled
     (Self    : Godot.EditorInterface.EditorInterface;
      Plugin  : Godot.GString;
      Enabled : Boolean);

   function Is_Plugin_Enabled (Self : Godot.EditorInterface.EditorInterface; Plugin : Godot.GString) return Boolean;

   function Get_Editor_Theme (Self : Godot.EditorInterface.EditorInterface) return Godot.Theme.Theme'Class;

   function Get_Base_Control (Self : Godot.EditorInterface.EditorInterface) return Godot.Control.Control'Class;

   function Get_Script_Editor
     (Self : Godot.EditorInterface.EditorInterface) return Godot.ScriptEditor.ScriptEditor'Class;

   function Get_Editor_Viewport_2d
     (Self : Godot.EditorInterface.EditorInterface) return Godot.SubViewport.SubViewport'Class;

   function Get_Editor_Viewport_3d
     (Self : Godot.EditorInterface.EditorInterface;
      Idx  : Integer := 0) return Godot.SubViewport.SubViewport'Class;

   function Get_Editor_Main_Screen
     (Self : Godot.EditorInterface.EditorInterface) return Godot.VBoxContainer.VBoxContainer'Class;

   procedure Set_Main_Screen_Editor (Self : Godot.EditorInterface.EditorInterface; Name : Godot.GString);

   function Get_Dock_By_Name
     (Self : Godot.EditorInterface.EditorInterface;
      Name : Godot.GString) return Godot.EditorDock.EditorDock'Class;

   procedure Set_Distraction_Free_Mode (Self : Godot.EditorInterface.EditorInterface; Enter : Boolean);

   function Is_Distraction_Free_Mode_Enabled (Self : Godot.EditorInterface.EditorInterface) return Boolean;

   function Is_Multi_Window_Enabled (Self : Godot.EditorInterface.EditorInterface) return Boolean;

   function Get_Editor_Scale (Self : Godot.EditorInterface.EditorInterface) return Float;

   function Get_Editor_Language (Self : Godot.EditorInterface.EditorInterface) return Godot.GString;

   function Is_Node_3d_Snap_Enabled (Self : Godot.EditorInterface.EditorInterface) return Boolean;

   function Get_Node_3d_Translate_Snap (Self : Godot.EditorInterface.EditorInterface) return Float;

   function Get_Node_3d_Rotate_Snap (Self : Godot.EditorInterface.EditorInterface) return Float;

   function Get_Node_3d_Scale_Snap (Self : Godot.EditorInterface.EditorInterface) return Float;

   procedure Popup_Dialog
     (Self   : Godot.EditorInterface.EditorInterface;
      Dialog : Godot.Window.Window'Class;
      Rect   : Godot.Rect2i := Godot.Rect2i'((0, 0), (0, 0)));

   procedure Popup_Dialog_Centered
     (Self    : Godot.EditorInterface.EditorInterface;
      Dialog  : Godot.Window.Window'Class;
      Minsize : Godot.Vector2i := Godot.Vector2i'(0, 0));

   procedure Popup_Dialog_Centered_Ratio
     (Self   : Godot.EditorInterface.EditorInterface;
      Dialog : Godot.Window.Window'Class;
      Ratio  : Float := 0.8);

   procedure Popup_Dialog_Centered_Clamped
     (Self           : Godot.EditorInterface.EditorInterface;
      Dialog         : Godot.Window.Window'Class;
      Minsize        : Godot.Vector2i := Godot.Vector2i'(0, 0);
      Fallback_Ratio : Float := 0.75);

   function Get_Current_Feature_Profile (Self : Godot.EditorInterface.EditorInterface) return Godot.GString;

   procedure Set_Current_Feature_Profile (Self : Godot.EditorInterface.EditorInterface; Profile_Name : Godot.GString);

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

   procedure Popup_Property_Selector
     (Self          : Godot.EditorInterface.EditorInterface;
      Object_Value  : Godot.Object.Object'Class;
      Callback      : Godot.Callable;
      Type_Filter   : Godot.PackedInt32Array := Godot.Empty;
      Current_Value : Godot.GString := "");

   procedure Popup_Method_Selector
     (Self          : Godot.EditorInterface.EditorInterface;
      Object_Value  : Godot.Object.Object'Class;
      Callback      : Godot.Callable;
      Current_Value : Godot.GString := "");

   --  Godot types: Base_Types is Array[StringName].
   procedure Popup_Quick_Open
     (Self       : Godot.EditorInterface.EditorInterface;
      Callback   : Godot.Callable;
      Base_Types : Godot.GArray := Godot.Empty);

   --  Godot types: Type_Blocklist is Array[StringName].
   procedure Popup_Create_Dialog
     (Self           : Godot.EditorInterface.EditorInterface;
      Callback       : Godot.Callable;
      Base_Type      : Godot.StringName := "";
      Current_Type   : Godot.GString := "";
      Dialog_Title   : Godot.GString := "";
      Type_Blocklist : Godot.GArray := Godot.Empty);

   function Get_File_System_Dock
     (Self : Godot.EditorInterface.EditorInterface) return Godot.FileSystemDock.FileSystemDock'Class;

   procedure Select_File (Self : Godot.EditorInterface.EditorInterface; File : Godot.GString);

   function Get_Selected_Paths (Self : Godot.EditorInterface.EditorInterface) return Godot.PackedStringArray;

   function Get_Current_Path (Self : Godot.EditorInterface.EditorInterface) return Godot.GString;

   function Get_Current_Directory (Self : Godot.EditorInterface.EditorInterface) return Godot.GString;

   function Get_Inspector
     (Self : Godot.EditorInterface.EditorInterface) return Godot.EditorInspector.EditorInspector'Class;

   procedure Inspect_Object
     (Self           : Godot.EditorInterface.EditorInterface;
      Object_Value   : Godot.Object.Object'Class;
      For_Property   : Godot.GString := "";
      Inspector_Only : Boolean := False);

   procedure Edit_Resource
     (Self           : Godot.EditorInterface.EditorInterface;
      Resource_Value : Godot.Resource.Resource'Class);

   procedure Edit_Node (Self : Godot.EditorInterface.EditorInterface; Node_Value : Godot.Node.Node'Class);

   procedure Edit_Script
     (Self         : Godot.EditorInterface.EditorInterface;
      Script_Value : Godot.Script.Script'Class;
      Line         : Integer := -1;
      Column       : Integer := 0;
      Grab_Focus   : Boolean := True);

   procedure Open_Scene_From_Path
     (Self           : Godot.EditorInterface.EditorInterface;
      Scene_Filepath : Godot.GString;
      Set_Inherited  : Boolean := False);

   procedure Reload_Scene_From_Path (Self : Godot.EditorInterface.EditorInterface; Scene_Filepath : Godot.GString);

   procedure Set_Object_Edited
     (Self         : Godot.EditorInterface.EditorInterface;
      Object_Value : Godot.Object.Object'Class;
      Edited       : Boolean);

   function Is_Object_Edited
     (Self         : Godot.EditorInterface.EditorInterface;
      Object_Value : Godot.Object.Object'Class) return Boolean;

   function Get_Open_Scenes (Self : Godot.EditorInterface.EditorInterface) return Godot.PackedStringArray;

   function Get_Unsaved_Scenes (Self : Godot.EditorInterface.EditorInterface) return Godot.PackedStringArray;

   --  Godot types: the result is Array[Node].
   function Get_Open_Scene_Roots (Self : Godot.EditorInterface.EditorInterface) return Godot.GArray;

   function Get_Edited_Scene_Root (Self : Godot.EditorInterface.EditorInterface) return Godot.Node.Node'Class;

   procedure Add_Root_Node (Self : Godot.EditorInterface.EditorInterface; Node_Value : Godot.Node.Node'Class);

   function Save_Scene (Self : Godot.EditorInterface.EditorInterface) return Godot.Global_Scope.Error;

   --  Save_Scene, raising Godot_Error unless the result is OK.
   procedure Save_Scene (Self : Godot.EditorInterface.EditorInterface);

   procedure Save_Scene_As
     (Self         : Godot.EditorInterface.EditorInterface;
      Path         : Godot.GString;
      With_Preview : Boolean := True);

   procedure Save_All_Scenes (Self : Godot.EditorInterface.EditorInterface);

   function Close_Scene (Self : Godot.EditorInterface.EditorInterface) return Godot.Global_Scope.Error;

   --  Close_Scene, raising Godot_Error unless the result is OK.
   procedure Close_Scene (Self : Godot.EditorInterface.EditorInterface);

   procedure Mark_Scene_As_Unsaved (Self : Godot.EditorInterface.EditorInterface);

   procedure Play_Main_Scene (Self : Godot.EditorInterface.EditorInterface);

   procedure Play_Current_Scene (Self : Godot.EditorInterface.EditorInterface);

   procedure Play_Custom_Scene (Self : Godot.EditorInterface.EditorInterface; Scene_Filepath : Godot.GString);

   procedure Stop_Playing_Scene (Self : Godot.EditorInterface.EditorInterface);

   function Is_Playing_Scene (Self : Godot.EditorInterface.EditorInterface) return Boolean;

   function Get_Playing_Scene (Self : Godot.EditorInterface.EditorInterface) return Godot.GString;

   procedure Set_Movie_Maker_Enabled (Self : Godot.EditorInterface.EditorInterface; Enabled : Boolean);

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
   package Extension is

      package Shared is new Godot.Classes (Extended, Name, "EditorInterface", Runs_In_Editor, Notification);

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

end Godot.EditorInterface;
