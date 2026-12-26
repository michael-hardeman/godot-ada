--  GENERATED from extension_api.json by tools/generate.py. DO NOT EDIT.
--  Regenerate with: make generate

with Godot.Callables;
with Godot.Global_Scope;
with Godot.Object;
with Godot.Signals;
with Interfaces;
limited with Godot.InputEvent;
limited with Godot.MultiplayerAPI;
limited with Godot.SceneTree;
limited with Godot.Tween;
limited with Godot.Viewport;
limited with Godot.Window;

package Godot.Node is

   type Node is new Godot.Object.Object with null record;

   NOTIFICATION_ENTER_TREE : constant := 10;
   NOTIFICATION_EXIT_TREE : constant := 11;
   NOTIFICATION_MOVED_IN_PARENT : constant := 12;
   NOTIFICATION_READY : constant := 13;
   NOTIFICATION_PAUSED : constant := 14;
   NOTIFICATION_UNPAUSED : constant := 15;
   NOTIFICATION_PHYSICS_PROCESS : constant := 16;
   NOTIFICATION_PROCESS : constant := 17;
   NOTIFICATION_PARENTED : constant := 18;
   NOTIFICATION_UNPARENTED : constant := 19;
   NOTIFICATION_SCENE_INSTANTIATED : constant := 20;
   NOTIFICATION_DRAG_BEGIN : constant := 21;
   NOTIFICATION_DRAG_END : constant := 22;
   NOTIFICATION_PATH_RENAMED : constant := 23;
   NOTIFICATION_CHILD_ORDER_CHANGED : constant := 24;
   NOTIFICATION_INTERNAL_PROCESS : constant := 25;
   NOTIFICATION_INTERNAL_PHYSICS_PROCESS : constant := 26;
   NOTIFICATION_POST_ENTER_TREE : constant := 27;
   NOTIFICATION_DISABLED : constant := 28;
   NOTIFICATION_ENABLED : constant := 29;
   NOTIFICATION_RESET_PHYSICS_INTERPOLATION : constant := 2001;
   NOTIFICATION_EDITOR_PRE_SAVE : constant := 9001;
   NOTIFICATION_EDITOR_POST_SAVE : constant := 9002;
   NOTIFICATION_WM_MOUSE_ENTER : constant := 1002;
   NOTIFICATION_WM_MOUSE_EXIT : constant := 1003;
   NOTIFICATION_WM_WINDOW_FOCUS_IN : constant := 1004;
   NOTIFICATION_WM_WINDOW_FOCUS_OUT : constant := 1005;
   NOTIFICATION_WM_CLOSE_REQUEST : constant := 1006;
   NOTIFICATION_WM_GO_BACK_REQUEST : constant := 1007;
   NOTIFICATION_WM_SIZE_CHANGED : constant := 1008;
   NOTIFICATION_WM_DPI_CHANGE : constant := 1009;
   NOTIFICATION_VP_MOUSE_ENTER : constant := 1010;
   NOTIFICATION_VP_MOUSE_EXIT : constant := 1011;
   NOTIFICATION_WM_POSITION_CHANGED : constant := 1012;
   NOTIFICATION_WM_OUTPUT_MAX_LINEAR_VALUE_CHANGED : constant := 1013;
   NOTIFICATION_OS_MEMORY_WARNING : constant := 2009;
   NOTIFICATION_TRANSLATION_CHANGED : constant := 2010;
   NOTIFICATION_WM_ABOUT : constant := 2011;
   NOTIFICATION_CRASH : constant := 2012;
   NOTIFICATION_OS_IME_UPDATE : constant := 2013;
   NOTIFICATION_APPLICATION_RESUMED : constant := 2014;
   NOTIFICATION_APPLICATION_PAUSED : constant := 2015;
   NOTIFICATION_APPLICATION_FOCUS_IN : constant := 2016;
   NOTIFICATION_APPLICATION_FOCUS_OUT : constant := 2017;
   NOTIFICATION_TEXT_SERVER_CHANGED : constant := 2018;
   NOTIFICATION_APPLICATION_PIP_MODE_ENTERED : constant := 2019;
   NOTIFICATION_APPLICATION_PIP_MODE_EXITED : constant := 2020;
   NOTIFICATION_ACCESSIBILITY_UPDATE : constant := 3000;
   NOTIFICATION_ACCESSIBILITY_INVALIDATE : constant := 3001;

   type ProcessMode is
     (PROCESS_MODE_INHERIT,
      PROCESS_MODE_PAUSABLE,
      PROCESS_MODE_WHEN_PAUSED,
      PROCESS_MODE_ALWAYS,
      PROCESS_MODE_DISABLED);
   for ProcessMode use
     (PROCESS_MODE_INHERIT => 0,
      PROCESS_MODE_PAUSABLE => 1,
      PROCESS_MODE_WHEN_PAUSED => 2,
      PROCESS_MODE_ALWAYS => 3,
      PROCESS_MODE_DISABLED => 4);
   for ProcessMode'Size use 64;

   type ProcessThreadGroup is
     (PROCESS_THREAD_GROUP_INHERIT,
      PROCESS_THREAD_GROUP_MAIN_THREAD,
      PROCESS_THREAD_GROUP_SUB_THREAD);
   for ProcessThreadGroup use
     (PROCESS_THREAD_GROUP_INHERIT => 0,
      PROCESS_THREAD_GROUP_MAIN_THREAD => 1,
      PROCESS_THREAD_GROUP_SUB_THREAD => 2);
   for ProcessThreadGroup'Size use 64;

   type ProcessThreadMessages is new Interfaces.Unsigned_64;
   FLAG_PROCESS_THREAD_MESSAGES         : constant ProcessThreadMessages := 1;
   FLAG_PROCESS_THREAD_MESSAGES_PHYSICS : constant ProcessThreadMessages := 2;
   FLAG_PROCESS_THREAD_MESSAGES_ALL     : constant ProcessThreadMessages := 3;

   type PhysicsInterpolationMode is
     (PHYSICS_INTERPOLATION_MODE_INHERIT,
      PHYSICS_INTERPOLATION_MODE_ON,
      PHYSICS_INTERPOLATION_MODE_OFF);
   for PhysicsInterpolationMode use
     (PHYSICS_INTERPOLATION_MODE_INHERIT => 0,
      PHYSICS_INTERPOLATION_MODE_ON => 1,
      PHYSICS_INTERPOLATION_MODE_OFF => 2);
   for PhysicsInterpolationMode'Size use 64;

   type DuplicateFlags is
     (DUPLICATE_SIGNALS,
      DUPLICATE_GROUPS,
      DUPLICATE_SCRIPTS,
      DUPLICATE_USE_INSTANTIATION,
      DUPLICATE_DEFAULT,
      DUPLICATE_INTERNAL_STATE);
   for DuplicateFlags use
     (DUPLICATE_SIGNALS => 1,
      DUPLICATE_GROUPS => 2,
      DUPLICATE_SCRIPTS => 4,
      DUPLICATE_USE_INSTANTIATION => 8,
      DUPLICATE_DEFAULT => 15,
      DUPLICATE_INTERNAL_STATE => 16);
   for DuplicateFlags'Size use 64;

   type InternalMode is
     (INTERNAL_MODE_DISABLED,
      INTERNAL_MODE_FRONT,
      INTERNAL_MODE_BACK);
   for InternalMode use
     (INTERNAL_MODE_DISABLED => 0,
      INTERNAL_MODE_FRONT => 1,
      INTERNAL_MODE_BACK => 2);
   for InternalMode'Size use 64;

   type AutoTranslateMode is
     (AUTO_TRANSLATE_MODE_INHERIT,
      AUTO_TRANSLATE_MODE_ALWAYS,
      AUTO_TRANSLATE_MODE_DISABLED);
   for AutoTranslateMode use
     (AUTO_TRANSLATE_MODE_INHERIT => 0,
      AUTO_TRANSLATE_MODE_ALWAYS => 1,
      AUTO_TRANSLATE_MODE_DISABLED => 2);
   for AutoTranslateMode'Size use 64;

   --  A new Node, like Node.new () in GDScript.
   function Create return Node'Class;

   procedure Print_Orphan_Nodes;

   --  Godot types: the result is Array[int].
   function Get_Orphan_Node_Ids return Godot.GArray;

   procedure Add_Sibling
     (Self                : Godot.Node.Node;
      Sibling             : Godot.Node.Node'Class;
      Force_Readable_Name : Boolean := False);

   procedure Set_Name (Self : Godot.Node.Node; Name : Godot.StringName);

   function Get_Name (Self : Godot.Node.Node) return Godot.StringName;

   procedure Add_Child
     (Self                : Godot.Node.Node;
      Node_Value          : Godot.Node.Node'Class;
      Force_Readable_Name : Boolean := False;
      Internal            : Godot.Node.InternalMode := Godot.Node.INTERNAL_MODE_DISABLED);

   procedure Remove_Child (Self : Godot.Node.Node; Node_Value : Godot.Node.Node'Class);

   procedure Reparent
     (Self                  : Godot.Node.Node;
      New_Parent            : Godot.Node.Node'Class;
      Keep_Global_Transform : Boolean := True);

   function Get_Child_Count (Self : Godot.Node.Node; Include_Internal : Boolean := False) return Integer;

   --  Godot types: the result is Array[Node].
   function Get_Children (Self : Godot.Node.Node; Include_Internal : Boolean := False) return Godot.GArray;

   function Get_Child
     (Self             : Godot.Node.Node;
      Idx              : Integer;
      Include_Internal : Boolean := False) return Godot.Node.Node'Class;

   function Has_Node (Self : Godot.Node.Node; Path : Godot.NodePath) return Boolean;

   function Get_Node (Self : Godot.Node.Node; Path : Godot.NodePath) return Godot.Node.Node'Class;

   function Get_Node_Or_Null (Self : Godot.Node.Node; Path : Godot.NodePath) return Godot.Node.Node'Class;

   function Get_Parent (Self : Godot.Node.Node) return Godot.Node.Node'Class;

   function Find_Child
     (Self      : Godot.Node.Node;
      Pattern   : Godot.GString;
      Recursive : Boolean := True;
      Owned     : Boolean := True) return Godot.Node.Node'Class;

   --  Godot types: the result is Array[Node].
   function Find_Children
     (Self       : Godot.Node.Node;
      Pattern    : Godot.GString;
      Type_Value : Godot.GString := "";
      Recursive  : Boolean := True;
      Owned      : Boolean := True) return Godot.GArray;

   function Find_Parent (Self : Godot.Node.Node; Pattern : Godot.GString) return Godot.Node.Node'Class;

   function Has_Node_And_Resource (Self : Godot.Node.Node; Path : Godot.NodePath) return Boolean;

   function Get_Node_And_Resource (Self : Godot.Node.Node; Path : Godot.NodePath) return Godot.GArray;

   function Is_Inside_Tree (Self : Godot.Node.Node) return Boolean;

   function Is_Part_Of_Edited_Scene (Self : Godot.Node.Node) return Boolean;

   function Is_Ancestor_Of (Self : Godot.Node.Node; Node_Value : Godot.Node.Node'Class) return Boolean;

   function Is_Greater_Than (Self : Godot.Node.Node; Node_Value : Godot.Node.Node'Class) return Boolean;

   function Get_Path (Self : Godot.Node.Node) return Godot.NodePath;

   function Get_Path_To
     (Self            : Godot.Node.Node;
      Node_Value      : Godot.Node.Node'Class;
      Use_Unique_Path : Boolean := False) return Godot.NodePath;

   procedure Add_To_Group
     (Self       : Godot.Node.Node;
      Group      : Godot.StringName;
      Persistent : Boolean := False);

   procedure Remove_From_Group (Self : Godot.Node.Node; Group : Godot.StringName);

   function Is_In_Group (Self : Godot.Node.Node; Group : Godot.StringName) return Boolean;

   procedure Move_Child
     (Self       : Godot.Node.Node;
      Child_Node : Godot.Node.Node'Class;
      To_Index   : Integer);

   --  Godot types: the result is Array[StringName].
   function Get_Groups (Self : Godot.Node.Node) return Godot.GArray;

   procedure Set_Owner (Self : Godot.Node.Node; Owner : Godot.Node.Node'Class);

   function Get_Owner (Self : Godot.Node.Node) return Godot.Node.Node'Class;

   function Get_Index (Self : Godot.Node.Node; Include_Internal : Boolean := False) return Integer;

   procedure Print_Tree (Self : Godot.Node.Node);

   procedure Print_Tree_Pretty (Self : Godot.Node.Node);

   function Get_Tree_String (Self : Godot.Node.Node) return Godot.GString;

   function Get_Tree_String_Pretty (Self : Godot.Node.Node) return Godot.GString;

   procedure Set_Scene_File_Path (Self : Godot.Node.Node; Scene_File_Path : Godot.GString);

   function Get_Scene_File_Path (Self : Godot.Node.Node) return Godot.GString;

   procedure Propagate_Notification (Self : Godot.Node.Node; What : Integer);

   procedure Propagate_Call
     (Self         : Godot.Node.Node;
      Method       : Godot.StringName;
      Args         : Godot.GArray := Godot.Empty;
      Parent_First : Boolean := False);

   procedure Set_Physics_Process (Self : Godot.Node.Node; Enable : Boolean);

   function Get_Physics_Process_Delta_Time (Self : Godot.Node.Node) return Long_Float;

   function Is_Physics_Processing (Self : Godot.Node.Node) return Boolean;

   function Get_Process_Delta_Time (Self : Godot.Node.Node) return Long_Float;

   procedure Set_Process (Self : Godot.Node.Node; Enable : Boolean);

   procedure Set_Process_Priority (Self : Godot.Node.Node; Priority : Integer);

   function Get_Process_Priority (Self : Godot.Node.Node) return Integer;

   procedure Set_Physics_Process_Priority (Self : Godot.Node.Node; Priority : Integer);

   function Get_Physics_Process_Priority (Self : Godot.Node.Node) return Integer;

   function Is_Processing (Self : Godot.Node.Node) return Boolean;

   procedure Set_Process_Input (Self : Godot.Node.Node; Enable : Boolean);

   function Is_Processing_Input (Self : Godot.Node.Node) return Boolean;

   procedure Set_Process_Shortcut_Input (Self : Godot.Node.Node; Enable : Boolean);

   function Is_Processing_Shortcut_Input (Self : Godot.Node.Node) return Boolean;

   procedure Set_Process_Unhandled_Input (Self : Godot.Node.Node; Enable : Boolean);

   function Is_Processing_Unhandled_Input (Self : Godot.Node.Node) return Boolean;

   procedure Set_Process_Unhandled_Key_Input (Self : Godot.Node.Node; Enable : Boolean);

   function Is_Processing_Unhandled_Key_Input (Self : Godot.Node.Node) return Boolean;

   procedure Set_Process_Mode (Self : Godot.Node.Node; Mode : Godot.Node.ProcessMode);

   function Get_Process_Mode (Self : Godot.Node.Node) return Godot.Node.ProcessMode;

   function Can_Process (Self : Godot.Node.Node) return Boolean;

   procedure Set_Process_Thread_Group (Self : Godot.Node.Node; Mode : Godot.Node.ProcessThreadGroup);

   function Get_Process_Thread_Group (Self : Godot.Node.Node) return Godot.Node.ProcessThreadGroup;

   procedure Set_Process_Thread_Messages (Self : Godot.Node.Node; Flags : Godot.Node.ProcessThreadMessages);

   function Get_Process_Thread_Messages (Self : Godot.Node.Node) return Godot.Node.ProcessThreadMessages;

   procedure Set_Process_Thread_Group_Order (Self : Godot.Node.Node; Order : Integer);

   function Get_Process_Thread_Group_Order (Self : Godot.Node.Node) return Integer;

   procedure Queue_Accessibility_Update (Self : Godot.Node.Node);

   function Get_Accessibility_Element (Self : Godot.Node.Node) return Godot.RID;

   procedure Set_Display_Folded (Self : Godot.Node.Node; Fold : Boolean);

   function Is_Displayed_Folded (Self : Godot.Node.Node) return Boolean;

   procedure Set_Process_Internal (Self : Godot.Node.Node; Enable : Boolean);

   function Is_Processing_Internal (Self : Godot.Node.Node) return Boolean;

   procedure Set_Physics_Process_Internal (Self : Godot.Node.Node; Enable : Boolean);

   function Is_Physics_Processing_Internal (Self : Godot.Node.Node) return Boolean;

   procedure Set_Physics_Interpolation_Mode (Self : Godot.Node.Node; Mode : Godot.Node.PhysicsInterpolationMode);

   function Get_Physics_Interpolation_Mode (Self : Godot.Node.Node) return Godot.Node.PhysicsInterpolationMode;

   function Is_Physics_Interpolated (Self : Godot.Node.Node) return Boolean;

   function Is_Physics_Interpolated_And_Enabled (Self : Godot.Node.Node) return Boolean;

   procedure Reset_Physics_Interpolation (Self : Godot.Node.Node);

   procedure Set_Auto_Translate_Mode (Self : Godot.Node.Node; Mode : Godot.Node.AutoTranslateMode);

   function Get_Auto_Translate_Mode (Self : Godot.Node.Node) return Godot.Node.AutoTranslateMode;

   function Can_Auto_Translate (Self : Godot.Node.Node) return Boolean;

   procedure Set_Translation_Domain_Inherited (Self : Godot.Node.Node);

   function Get_Window (Self : Godot.Node.Node) return Godot.Window.Window'Class;

   function Get_Last_Exclusive_Window (Self : Godot.Node.Node) return Godot.Window.Window'Class;

   function Get_Tree (Self : Godot.Node.Node) return Godot.SceneTree.SceneTree'Class;

   function Create_Tween (Self : Godot.Node.Node) return Godot.Tween.Tween'Class;

   function Duplicate (Self : Godot.Node.Node; Flags : Integer := 15) return Godot.Node.Node'Class;

   procedure Replace_By
     (Self        : Godot.Node.Node;
      Node_Value  : Godot.Node.Node'Class;
      Keep_Groups : Boolean := False);

   procedure Set_Scene_Instance_Load_Placeholder (Self : Godot.Node.Node; Load_Placeholder : Boolean);

   function Get_Scene_Instance_Load_Placeholder (Self : Godot.Node.Node) return Boolean;

   procedure Set_Editable_Instance
     (Self        : Godot.Node.Node;
      Node_Value  : Godot.Node.Node'Class;
      Is_Editable : Boolean);

   function Is_Editable_Instance (Self : Godot.Node.Node; Node_Value : Godot.Node.Node'Class) return Boolean;

   function Get_Viewport (Self : Godot.Node.Node) return Godot.Viewport.Viewport'Class;

   procedure Queue_Free (Self : Godot.Node.Node);

   procedure Request_Ready (Self : Godot.Node.Node);

   function Is_Node_Ready (Self : Godot.Node.Node) return Boolean;

   procedure Set_Multiplayer_Authority
     (Self      : Godot.Node.Node;
      Id        : Integer;
      Recursive : Boolean := True);

   function Get_Multiplayer_Authority (Self : Godot.Node.Node) return Integer;

   function Is_Multiplayer_Authority (Self : Godot.Node.Node) return Boolean;

   function Get_Multiplayer (Self : Godot.Node.Node) return Godot.MultiplayerAPI.MultiplayerAPI'Class;

   procedure Rpc_Config
     (Self   : Godot.Node.Node;
      Method : Godot.StringName;
      Config : Godot.Variant);

   function Get_Node_Rpc_Config (Self : Godot.Node.Node) return Godot.Variant;

   procedure Set_Editor_Description (Self : Godot.Node.Node; Editor_Description : Godot.GString);

   function Get_Editor_Description (Self : Godot.Node.Node) return Godot.GString;

   procedure Set_Unique_Name_In_Owner (Self : Godot.Node.Node; Enable : Boolean);

   function Is_Unique_Name_In_Owner (Self : Godot.Node.Node) return Boolean;

   function Atr
     (Self    : Godot.Node.Node;
      Message : Godot.GString;
      Context : Godot.StringName := "") return Godot.GString;

   function Atr_N
     (Self           : Godot.Node.Node;
      Message        : Godot.GString;
      Plural_Message : Godot.StringName;
      N              : Integer;
      Context        : Godot.StringName := "") return Godot.GString;

   function Rpc
     (Self      : Godot.Node.Node;
      Method    : Godot.StringName;
      Arguments : Godot.Variant_Array := Godot.NO_VARIANTS) return Godot.Global_Scope.Error;

   --  Rpc, raising Godot_Error unless the result is OK.
   procedure Rpc
     (Self      : Godot.Node.Node;
      Method    : Godot.StringName;
      Arguments : Godot.Variant_Array := Godot.NO_VARIANTS);

   function Rpc_Id
     (Self      : Godot.Node.Node;
      Peer_Id   : Long_Long_Integer;
      Method    : Godot.StringName;
      Arguments : Godot.Variant_Array := Godot.NO_VARIANTS) return Godot.Global_Scope.Error;

   --  Rpc_Id, raising Godot_Error unless the result is OK.
   procedure Rpc_Id
     (Self      : Godot.Node.Node;
      Peer_Id   : Long_Long_Integer;
      Method    : Godot.StringName;
      Arguments : Godot.Variant_Array := Godot.NO_VARIANTS);

   procedure Update_Configuration_Warnings (Self : Godot.Node.Node);

   function Call_Deferred_Thread_Group
     (Self      : Godot.Node.Node;
      Method    : Godot.StringName;
      Arguments : Godot.Variant_Array := Godot.NO_VARIANTS) return Godot.Variant;

   procedure Set_Deferred_Thread_Group
     (Self     : Godot.Node.Node;
      Property : Godot.StringName;
      Value    : Godot.Variant);

   procedure Notify_Deferred_Thread_Group (Self : Godot.Node.Node; What : Integer);

   function Call_Thread_Safe
     (Self      : Godot.Node.Node;
      Method    : Godot.StringName;
      Arguments : Godot.Variant_Array := Godot.NO_VARIANTS) return Godot.Variant;

   procedure Set_Thread_Safe
     (Self     : Godot.Node.Node;
      Property : Godot.StringName;
      Value    : Godot.Variant);

   procedure Notify_Thread_Safe (Self : Godot.Node.Node; What : Integer);

   --  Make Extended, an Ada type derived from Node, a new Godot class named Name. Give the procedures that
   --  override Godot's virtual methods (Ready => My_Ready'Access...); leave out the others. Instantiate at
   --  library level, and call Register when your library initializes at the Scene level (on the main thread).
   --  Runs_In_Editor: run the class's code in the editor too, as GDScript's @tool does.
   generic
      type Extended is new Godot.Node.Node with private;
      Name : Standard.String;
      Runs_In_Editor : Boolean := False;
      --  Every notification the object receives, as _notification in GDScript: What is one of the
      --  NOTIFICATION_ constants of this class and its ancestors, such as NOTIFICATION_READY.
      Notification : access procedure (Self : in out Extended; What : Integer) := null;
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

end Godot.Node;
