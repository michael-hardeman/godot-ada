--  GENERATED from extension_api.json by tools/generate.py. DO NOT EDIT.
--  Regenerate with: make generate

with Godot.Callables;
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

end Godot.EditorInterface;
