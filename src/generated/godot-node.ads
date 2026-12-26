--  GENERATED from extension_api.json by tools/generate.py. DO NOT EDIT.
--  Regenerate with: make generate

with Godot.Callables;
with Godot.Classes;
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

      package Shared is new Godot.Classes (Extended, Name, "Node", Runs_In_Editor, Notification);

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

end Godot.Node;
