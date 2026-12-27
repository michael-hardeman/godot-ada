--  GENERATED from extension_api.json by tools/generate.py. DO NOT EDIT.
--  Regenerate with: make generate

with Godot.Callables;
with Godot.Classes;
with Godot.Global_Scope;
with Godot.MainLoop;
with Godot.Object;
with Godot.Properties;
with Godot.Signals;
with Interfaces;
limited with Godot.MultiplayerAPI;
limited with Godot.Node;
limited with Godot.PackedScene;
limited with Godot.SceneTreeTimer;
limited with Godot.Tween;
limited with Godot.Window;

package Godot.SceneTree is

   --  Manages the game loop via a hierarchy of nodes.
   --
   --  As one of the most important classes, the SceneTree manages the hierarchy of nodes in a scene, as well as
   --  scenes themselves. Nodes can be added, fetched and removed. The whole scene tree (and thus the current
   --  scene) can be paused. Scenes can be loaded, switched and reloaded.
   --  You can also use the SceneTree to organize your nodes into groups: every node can be added to as many
   --  groups as you want to create, e.g. an "enemy" group. You can then iterate these groups or even call
   --  methods and set properties on all the nodes belonging to any given group.
   --  SceneTree is the default MainLoop implementation used by the engine, and is thus in charge of the game
   --  loop.
   type SceneTree is new Godot.MainLoop.MainLoop with null record;

   type GroupCallFlags is
      --  Call nodes within a group with no special behavior (default).
     (GROUP_CALL_DEFAULT,
      --  Call nodes within a group in reverse tree hierarchy order (all nested children are called before
      --  their respective parent nodes).
      GROUP_CALL_REVERSE,
      --  Call nodes within a group at the end of the current frame (can be either process or physics frame),
      --  similar to Object.Call_Deferred.
      GROUP_CALL_DEFERRED,
      --  Call nodes within a group only once, even if the call is executed many times in the same frame. Must
      --  be combined with GROUP_CALL_DEFERRED to work.
      --  Note: Different arguments are not taken into account. Therefore, when the same call is executed with
      --  different arguments, only the first call will be performed.
      GROUP_CALL_UNIQUE);
   for GroupCallFlags use
     (GROUP_CALL_DEFAULT => 0,
      GROUP_CALL_REVERSE => 1,
      GROUP_CALL_DEFERRED => 2,
      GROUP_CALL_UNIQUE => 4);
   for GroupCallFlags'Size use 64;

   --  A new SceneTree, like SceneTree.new () in GDScript.
   function Create return SceneTree'Class;

   --  The tree's root Window. This is top-most Node of the scene tree, and is always present. An absolute
   --  NodePath always starts from this node. Children of the root node may include the loaded current_scene, as
   --  well as any AutoLoad ($DOCS_URL/tutorials/scripting/singletons_autoload.html) configured in the Project
   --  Settings.
   --  Warning: Do not delete this node. This will result in unstable behavior, followed by a crash.
   function Get_Root (Self : Godot.SceneTree.SceneTree) return Godot.Window.Window'Class;

   --  Returns true if a node added to the given group Name exists in the tree.
   function Has_Group (Self : Godot.SceneTree.SceneTree; Name : Godot.StringName) return Boolean;

   --  Returns true if accessibility features are enabled, and accessibility information updates are actively
   --  processed.
   function Is_Accessibility_Enabled (Self : Godot.SceneTree.SceneTree) return Boolean;

   --  Returns true if accessibility features are supported by the OS and enabled in project settings.
   function Is_Accessibility_Supported (Self : Godot.SceneTree.SceneTree) return Boolean;

   --  If true, the application automatically accepts quitting requests.
   --  For mobile platforms, see quit_on_go_back.
   function Is_Auto_Accept_Quit (Self : Godot.SceneTree.SceneTree) return Boolean;

   --  If true, the application automatically accepts quitting requests.
   --  For mobile platforms, see quit_on_go_back.
   procedure Set_Auto_Accept_Quit (Self : Godot.SceneTree.SceneTree; Enabled : Boolean);

   --  If true, the application quits automatically when navigating back (e.g. using the system "Back" button on
   --  Android).
   --  To handle 'Go Back' button when this option is disabled, use DisplayServer.WINDOW_EVENT_GO_BACK_REQUEST.
   function Is_Quit_On_Go_Back (Self : Godot.SceneTree.SceneTree) return Boolean;

   --  If true, the application quits automatically when navigating back (e.g. using the system "Back" button on
   --  Android).
   --  To handle 'Go Back' button when this option is disabled, use DisplayServer.WINDOW_EVENT_GO_BACK_REQUEST.
   procedure Set_Quit_On_Go_Back (Self : Godot.SceneTree.SceneTree; Enabled : Boolean);

   --  If true, collision shapes will be visible when running the game from the editor for debugging purposes.
   procedure Set_Debug_Collisions_Hint (Self : Godot.SceneTree.SceneTree; Enable : Boolean);

   --  If true, collision shapes will be visible when running the game from the editor for debugging purposes.
   function Is_Debugging_Collisions_Hint (Self : Godot.SceneTree.SceneTree) return Boolean;

   --  If true, curves from Path2D and Path3D nodes will be visible when running the game from the editor for
   --  debugging purposes.
   --  Note: This property is not designed to be changed at run-time. Changing the value of debug_paths_hint
   --  while the project is running will not have the desired effect.
   procedure Set_Debug_Paths_Hint (Self : Godot.SceneTree.SceneTree; Enable : Boolean);

   --  If true, curves from Path2D and Path3D nodes will be visible when running the game from the editor for
   --  debugging purposes.
   --  Note: This property is not designed to be changed at run-time. Changing the value of debug_paths_hint
   --  while the project is running will not have the desired effect.
   function Is_Debugging_Paths_Hint (Self : Godot.SceneTree.SceneTree) return Boolean;

   --  If true, navigation polygons will be visible when running the game from the editor for debugging purposes.
   --  Note: This property is not designed to be changed at run-time. Changing the value of debug_navigation_hint
   --  while the project is running will not have the desired effect.
   procedure Set_Debug_Navigation_Hint (Self : Godot.SceneTree.SceneTree; Enable : Boolean);

   --  If true, navigation polygons will be visible when running the game from the editor for debugging purposes.
   --  Note: This property is not designed to be changed at run-time. Changing the value of debug_navigation_hint
   --  while the project is running will not have the desired effect.
   function Is_Debugging_Navigation_Hint (Self : Godot.SceneTree.SceneTree) return Boolean;

   --  The root of the scene currently being edited in the editor. This is usually a direct child of root.
   --  Note: This property does nothing in release builds.
   procedure Set_Edited_Scene_Root (Self : Godot.SceneTree.SceneTree; Scene : Godot.Node.Node'Class);

   --  The root of the scene currently being edited in the editor. This is usually a direct child of root.
   --  Note: This property does nothing in release builds.
   function Get_Edited_Scene_Root (Self : Godot.SceneTree.SceneTree) return Godot.Node.Node'Class;

   --  If true, the scene tree is considered paused. This causes the following behavior:
   --  - 2D and 3D physics will be stopped, as well as collision detection and related signals.
   --  - Depending on each node's Node.process_mode, their Node.Process, Node.Physics_Process and Node.Input
   --  callback methods may not called anymore.
   procedure Set_Pause (Self : Godot.SceneTree.SceneTree; Enable : Boolean);

   --  If true, the scene tree is considered paused. This causes the following behavior:
   --  - 2D and 3D physics will be stopped, as well as collision detection and related signals.
   --  - Depending on each node's Node.process_mode, their Node.Process, Node.Physics_Process and Node.Input
   --  callback methods may not called anymore.
   function Is_Paused (Self : Godot.SceneTree.SceneTree) return Boolean;

   --  Returns a new SceneTreeTimer. After Time_Sec in seconds have passed, the timer will emit
   --  SceneTreeTimer.timeout and will be automatically freed.
   --  If Process_Always is false, the timer will be paused when setting SceneTree.paused to true.
   --  If Process_In_Physics is true, the timer will update at the end of the physics frame, instead of the
   --  process frame.
   --  If Ignore_Time_Scale is true, the timer will ignore Engine.time_scale and update with the real, elapsed
   --  time.
   --  This method is commonly used to create a one-shot delay timer, as in the following example:
   --
   --    func some_function():
   --        print("start")
   --        await get_tree().create_timer(1.0).timeout
   --        print("end")
   --
   --  Note: The timer is always updated after all of the nodes in the tree. A node's Node.Process method would
   --  be called before the timer updates (or Node.Physics_Process if Process_In_Physics is set to true).
   function Create_Timer
     (Self               : Godot.SceneTree.SceneTree;
      Time_Sec           : Long_Float;
      Process_Always     : Boolean := True;
      Process_In_Physics : Boolean := False;
      Ignore_Time_Scale  : Boolean := False) return Godot.SceneTreeTimer.SceneTreeTimer'Class;

   --  Creates and returns a new Tween processed in this tree. The Tween will start automatically on the next
   --  process frame or physics frame (depending on its Tween.TweenProcessMode).
   --  Note: A Tween created using this method is not bound to any Node. It may keep working until there is
   --  nothing left to animate. If you want the Tween to be automatically killed when the Node is freed, use
   --  Node.Create_Tween or Tween.Bind_Node.
   function Create_Tween (Self : Godot.SceneTree.SceneTree) return Godot.Tween.Tween'Class;

   --  Returns an Array of currently existing Tweens in the tree, including paused tweens.
   --  Godot types: the result is Array[Tween].
   function Get_Processed_Tweens (Self : Godot.SceneTree.SceneTree) return Godot.GArray;

   --  Returns the number of nodes inside this tree.
   function Get_Node_Count (Self : Godot.SceneTree.SceneTree) return Integer;

   --  Returns how many physics process steps have been processed, since the application started. This is not a
   --  measurement of elapsed time. See also physics_frame. For the number of frames rendered, see
   --  Engine.Get_Process_Frames.
   function Get_Frame (Self : Godot.SceneTree.SceneTree) return Long_Long_Integer;

   --  Quits the application at the end of the current iteration, with the given Exit_Code.
   --  By convention, an exit code of 0 indicates success, whereas any other exit code indicates an error. For
   --  portability reasons, it should be between 0 and 125 (inclusive).
   --  Note: On iOS this method doesn't work. Instead, as recommended by the iOS Human Interface Guidelines
   --  (https://developer.apple.com/library/archive/qa/qa1561/_index.html), the user is expected to close apps
   --  via the Home button.
   procedure Quit (Self : Godot.SceneTree.SceneTree; Exit_Code : Integer := 0);

   --  If true, the renderer will interpolate the transforms of objects (both physics and non-physics) between
   --  the last two transforms, so that smooth motion is seen even when physics ticks do not coincide with
   --  rendered frames.
   --  The default value of this property is controlled by ProjectSettings.physics/common/physics_interpolation.
   --  Note: Although this is a global setting, finer control of individual branches of the SceneTree is possible
   --  using Node.physics_interpolation_mode.
   procedure Set_Physics_Interpolation_Enabled (Self : Godot.SceneTree.SceneTree; Enabled : Boolean);

   --  If true, the renderer will interpolate the transforms of objects (both physics and non-physics) between
   --  the last two transforms, so that smooth motion is seen even when physics ticks do not coincide with
   --  rendered frames.
   --  The default value of this property is controlled by ProjectSettings.physics/common/physics_interpolation.
   --  Note: Although this is a global setting, finer control of individual branches of the SceneTree is possible
   --  using Node.physics_interpolation_mode.
   function Is_Physics_Interpolation_Enabled (Self : Godot.SceneTree.SceneTree) return Boolean;

   --  Queues the given Obj to be deleted, calling its Object.Free at the end of the current frame. This method
   --  is similar to Node.Queue_Free.
   procedure Queue_Delete (Self : Godot.SceneTree.SceneTree; Obj : Godot.Object.Object'Class);

   --  Calls the given Method on each node inside this tree added to the given Group. Use Flags to customize this
   --  method's behavior (see GroupCallFlags). Additional arguments for Method can be passed at the end of this
   --  method. Nodes that cannot call Method (either because the method doesn't exist or the arguments do not
   --  match) are ignored.
   --
   --    # Calls "hide" to all nodes of the "enemies" group, at the end of the frame and in reverse tree order.
   --    get_tree().call_group_flags(
   --            SceneTree.GROUP_CALL_DEFERRED | SceneTree.GROUP_CALL_REVERSE,
   --            "enemies", "hide")
   --
   --  Note: In C#, Method must be in snake_case when referring to built-in Godot methods. Prefer using the names
   --  exposed in the MethodName class to avoid allocating a new StringName on each call.
   procedure Call_Group_Flags
     (Self      : Godot.SceneTree.SceneTree;
      Flags     : Long_Long_Integer;
      Group     : Godot.StringName;
      Method    : Godot.StringName;
      Arguments : Godot.Variant_Array := Godot.NO_VARIANTS);

   --  Calls Object.Notification with the given Notification to all nodes inside this tree added to the Group.
   --  Use Call_Flags to customize this method's behavior (see GroupCallFlags).
   procedure Notify_Group_Flags
     (Self         : Godot.SceneTree.SceneTree;
      Call_Flags   : Interfaces.Unsigned_32;
      Group        : Godot.StringName;
      Notification : Integer);

   --  Sets the given Property to Value on all nodes inside this tree added to the given Group. Nodes that do not
   --  have the Property are ignored. Use Call_Flags to customize this method's behavior (see GroupCallFlags).
   --  Note: In C#, Property must be in snake_case when referring to built-in Godot properties. Prefer using the
   --  names exposed in the PropertyName class to avoid allocating a new StringName on each call.
   procedure Set_Group_Flags
     (Self       : Godot.SceneTree.SceneTree;
      Call_Flags : Interfaces.Unsigned_32;
      Group      : Godot.StringName;
      Property   : Godot.GString;
      Value      : Godot.Variant);

   --  Calls Method on each node inside this tree added to the given Group. You can pass arguments to Method by
   --  specifying them at the end of this method call. Nodes that cannot call Method (either because the method
   --  doesn't exist or the arguments do not match) are ignored. See also Set_Group and Notify_Group.
   --  Note: This method acts immediately on all selected nodes at once, which may cause stuttering in some
   --  performance-intensive situations.
   --  Note: In C#, Method must be in snake_case when referring to built-in Godot methods. Prefer using the names
   --  exposed in the MethodName class to avoid allocating a new StringName on each call.
   procedure Call_Group
     (Self      : Godot.SceneTree.SceneTree;
      Group     : Godot.StringName;
      Method    : Godot.StringName;
      Arguments : Godot.Variant_Array := Godot.NO_VARIANTS);

   --  Calls Object.Notification with the given Notification to all nodes inside this tree added to the Group.
   --  See also Godot notifications ($DOCS_URL/tutorials/best_practices/godot_notifications.html) and Call_Group
   --  and Set_Group.
   --  Note: This method acts immediately on all selected nodes at once, which may cause stuttering in some
   --  performance-intensive situations.
   procedure Notify_Group
     (Self         : Godot.SceneTree.SceneTree;
      Group        : Godot.StringName;
      Notification : Integer);

   --  Sets the given Property to Value on all nodes inside this tree added to the given Group. Nodes that do not
   --  have the Property are ignored. See also Call_Group and Notify_Group.
   --  Note: This method acts immediately on all selected nodes at once, which may cause stuttering in some
   --  performance-intensive situations.
   --  Note: In C#, Property must be in snake_case when referring to built-in Godot properties. Prefer using the
   --  names exposed in the PropertyName class to avoid allocating a new StringName on each call.
   procedure Set_Group
     (Self     : Godot.SceneTree.SceneTree;
      Group    : Godot.StringName;
      Property : Godot.GString;
      Value    : Godot.Variant);

   --  Returns an Array containing all nodes inside this tree, that have been added to the given Group, in scene
   --  hierarchy order.
   --  Godot types: the result is Array[Node].
   function Get_Nodes_In_Group (Self : Godot.SceneTree.SceneTree; Group : Godot.StringName) return Godot.GArray;

   --  Returns the first Node found inside the tree, that has been added to the given Group, in scene hierarchy
   --  order. Returns null if no match is found. See also Get_Nodes_In_Group.
   function Get_First_Node_In_Group
     (Self  : Godot.SceneTree.SceneTree;
      Group : Godot.StringName) return Godot.Node.Node'Class;

   --  Returns the number of nodes assigned to the given group.
   function Get_Node_Count_In_Group (Self : Godot.SceneTree.SceneTree; Group : Godot.StringName) return Integer;

   --  The root node of the currently loaded main scene, usually as a direct child of root. See also
   --  Change_Scene_To_File, Change_Scene_To_Packed, and Reload_Current_Scene.
   --  Warning: Setting this property directly may not work as expected, as it does not add or remove any nodes
   --  from this tree.
   procedure Set_Current_Scene (Self : Godot.SceneTree.SceneTree; Child_Node : Godot.Node.Node'Class);

   --  The root node of the currently loaded main scene, usually as a direct child of root. See also
   --  Change_Scene_To_File, Change_Scene_To_Packed, and Reload_Current_Scene.
   --  Warning: Setting this property directly may not work as expected, as it does not add or remove any nodes
   --  from this tree.
   function Get_Current_Scene (Self : Godot.SceneTree.SceneTree) return Godot.Node.Node'Class;

   --  Changes the running scene to the one at the given Path, after loading it into a PackedScene and creating a
   --  new instance.
   --  Returns OK on success, ERR_CANT_OPEN if the Path cannot be loaded into a PackedScene, or ERR_CANT_CREATE
   --  if that scene cannot be instantiated.
   --  Note: See Change_Scene_To_Node for details on the order of operations.
   function Change_Scene_To_File
     (Self : Godot.SceneTree.SceneTree;
      Path : Godot.GString) return Godot.Global_Scope.Error;

   --  Change_Scene_To_File, raising Godot_Error unless the result is OK.
   procedure Change_Scene_To_File (Self : Godot.SceneTree.SceneTree; Path : Godot.GString);

   --  Changes the running scene to a new instance of the given PackedScene (which must be valid).
   --  Returns OK on success, ERR_CANT_CREATE if the scene cannot be instantiated, or ERR_INVALID_PARAMETER if
   --  the scene is invalid.
   --  Note: See Change_Scene_To_Node for details on the order of operations.
   function Change_Scene_To_Packed
     (Self         : Godot.SceneTree.SceneTree;
      Packed_Scene : Godot.PackedScene.PackedScene'Class) return Godot.Global_Scope.Error;

   --  Change_Scene_To_Packed, raising Godot_Error unless the result is OK.
   procedure Change_Scene_To_Packed
     (Self         : Godot.SceneTree.SceneTree;
      Packed_Scene : Godot.PackedScene.PackedScene'Class);

   --  Changes the running scene to the provided Node. Useful when you want to set up the new scene before
   --  changing.
   --  Returns OK on success, ERR_INVALID_PARAMETER if the Node is null, or ERR_UNCONFIGURED if the Node is
   --  already inside the scene tree.
   --  Note: Operations happen in the following order when Change_Scene_To_Node is called:
   --  1. The current scene node is immediately removed from the tree. From that point, Node.Get_Tree called on
   --  the current (outgoing) scene will return null. current_scene will be null too, because the new scene is
   --  not available yet.
   --  2. At the end of the frame, the formerly current scene, already removed from the tree, will be deleted
   --  (freed from memory) and then the new scene node will be added to the tree. Node.Get_Tree and current_scene
   --  will be back to working as usual.
   --  This ensures that both scenes aren't running at the same time, while still freeing the previous scene in a
   --  safe way similar to Node.Queue_Free.
   --  If you want to reliably access the new scene, await the scene_changed signal.
   --  Warning: After using this method, the SceneTree will take ownership of the node and will free it
   --  automatically when changing scene again. Any references you had to that node will become invalid.
   function Change_Scene_To_Node
     (Self       : Godot.SceneTree.SceneTree;
      Node_Value : Godot.Node.Node'Class) return Godot.Global_Scope.Error;

   --  Change_Scene_To_Node, raising Godot_Error unless the result is OK.
   procedure Change_Scene_To_Node (Self : Godot.SceneTree.SceneTree; Node_Value : Godot.Node.Node'Class);

   --  Reloads the currently active scene, replacing current_scene with a new instance of its original
   --  PackedScene.
   --  Returns OK on success, ERR_UNCONFIGURED if no current_scene is defined, ERR_CANT_OPEN if current_scene
   --  cannot be loaded into a PackedScene, or ERR_CANT_CREATE if the scene cannot be instantiated.
   function Reload_Current_Scene (Self : Godot.SceneTree.SceneTree) return Godot.Global_Scope.Error;

   --  Reload_Current_Scene, raising Godot_Error unless the result is OK.
   procedure Reload_Current_Scene (Self : Godot.SceneTree.SceneTree);

   --  If a current scene is loaded, calling this method will unload it.
   procedure Unload_Current_Scene (Self : Godot.SceneTree.SceneTree);

   --  Sets a custom MultiplayerAPI with the given Root_Path (controlling also the relative subpaths), or
   --  override the default one if Root_Path is empty.
   --  Note: No MultiplayerAPI must be configured for the subpath containing Root_Path, nested custom
   --  multiplayers are not allowed. I.e. if one is configured for "/root/Foo" setting one for "/root/Foo/Bar"
   --  will cause an error.
   --  Note: Set_Multiplayer should be called before the child nodes are ready at the given Root_Path. If
   --  multiplayer nodes like MultiplayerSpawner or MultiplayerSynchronizer are added to the tree before the
   --  custom multiplayer API is set, they will not work.
   procedure Set_Multiplayer
     (Self        : Godot.SceneTree.SceneTree;
      Multiplayer : Godot.MultiplayerAPI.MultiplayerAPI'Class;
      Root_Path   : Godot.NodePath := "");

   --  Searches for the MultiplayerAPI configured for the given path, if one does not exist it searches the
   --  parent paths until one is found. If the path is empty, or none is found, the default one is returned. See
   --  Set_Multiplayer.
   function Get_Multiplayer
     (Self     : Godot.SceneTree.SceneTree;
      For_Path : Godot.NodePath := "") return Godot.MultiplayerAPI.MultiplayerAPI'Class;

   --  If true (default value), enables automatic polling of the MultiplayerAPI for this SceneTree during
   --  process_frame.
   --  If false, you need to manually call MultiplayerAPI.Poll to process network packets and deliver RPCs. This
   --  allows running RPCs in a different loop (e.g. physics, thread, specific time step) and for manual Mutex
   --  protection when accessing the MultiplayerAPI from threads.
   procedure Set_Multiplayer_Poll_Enabled (Self : Godot.SceneTree.SceneTree; Enabled : Boolean);

   --  If true (default value), enables automatic polling of the MultiplayerAPI for this SceneTree during
   --  process_frame.
   --  If false, you need to manually call MultiplayerAPI.Poll to process network packets and deliver RPCs. This
   --  allows running RPCs in a different loop (e.g. physics, thread, specific time step) and for manual Mutex
   --  protection when accessing the MultiplayerAPI from threads.
   function Is_Multiplayer_Poll_Enabled (Self : Godot.SceneTree.SceneTree) return Boolean;

   --  Make Extended, an Ada type derived from SceneTree, a new Godot class named Name. Give the procedures that
   --  override Godot's virtual methods (Ready => My_Ready'Access...); leave out the others. Instantiate at
   --  library level, and call Register when your library initializes at the Scene level (on the main thread).
   --  Runs_In_Editor: run the class's code in the editor too, as GDScript's @tool does.
   generic
      type Extended is new Godot.SceneTree.SceneTree with private;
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
      --  Called once during initialization. (Godot's _initialize; in full: Godot.MainLoop.Extension)
      Initialize :
        access procedure
          (Self : in out Extended) := null;
      --  Called each physics tick. Delta_Value is the logical time between physics ticks in seconds and is
      --  equal to Engine.time_scale / Engine.physics_ticks_per_second. Equivalent to Node.Physics_Process.
      --  (Godot's _physics_process; in full: Godot.MainLoop.Extension)
      Physics_Process :
        access function
          (Self        : in out Extended;
           Delta_Value : Long_Float)
          return Boolean := null;
      --  Called on each idle frame, prior to rendering, and after physics ticks have been processed.
      --  Delta_Value is the time between frames in seconds. Equivalent to Node.Process. (Godot's _process; in
      --  full: Godot.MainLoop.Extension)
      Process :
        access function
          (Self        : in out Extended;
           Delta_Value : Long_Float)
          return Boolean := null;
      --  Called before the program exits. (Godot's _finalize; in full: Godot.MainLoop.Extension)
      Finalize :
        access procedure
          (Self : in out Extended) := null;
   package Extension is

      package Shared is new Godot.Classes
        (Extended, Name, "SceneTree", Runs_In_Editor, Notification, Is_Abstract, Is_Virtual, Icon, Image,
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

end Godot.SceneTree;
