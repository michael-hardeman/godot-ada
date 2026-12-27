--  GENERATED from extension_api.json by tools/generate.py. DO NOT EDIT.
--  Regenerate with: make generate

with Godot.Callables;
with Godot.Classes;
with Godot.Global_Scope;
with Godot.Object;
with Godot.Properties;
with Godot.Signals;
with Interfaces;
limited with Godot.InputEvent;
limited with Godot.MultiplayerAPI;
limited with Godot.SceneTree;
limited with Godot.Tween;
limited with Godot.Viewport;
limited with Godot.Window;

package Godot.Node is

   --  Base class for all scene objects.
   --
   --  Nodes are Godot's building blocks. They can be assigned as the child of another node, resulting in a tree
   --  arrangement. A given node can contain any number of nodes as children with the requirement that all
   --  siblings (direct children of a node) should have unique names.
   --  A tree of nodes is called a scene. Scenes can be saved to the disk and then instantiated into other
   --  scenes. This allows for very high flexibility in the architecture and data model of Godot projects.
   --  Scene tree: The SceneTree contains the active tree of nodes. When a node is added to the scene tree, it
   --  receives the NOTIFICATION_ENTER_TREE notification and its Enter_Tree callback is triggered. Child nodes
   --  are always added after their parent node, i.e. the Enter_Tree callback of a parent node will be triggered
   --  before its child's.
   --  Once all nodes have been added in the scene tree, they receive the NOTIFICATION_READY notification and
   --  their respective Ready callbacks are triggered. For groups of nodes, the Ready callback is called in
   --  reverse order, starting with the children and moving up to the parent nodes.
   --  This means that when adding a node to the scene tree, the following order will be used for the callbacks:
   --  Enter_Tree of the parent, Enter_Tree of the children, Ready of the children and finally Ready of the
   --  parent (recursively for the entire scene tree).
   --  Processing: Nodes can override the "process" state, so that they receive a callback on each frame
   --  requesting them to process (do something). Normal processing (callback Process, toggled with Set_Process)
   --  happens as fast as possible and is dependent on the frame rate, so the processing time delta (in seconds)
   --  is passed as an argument. Physics processing (callback Physics_Process, toggled with Set_Physics_Process)
   --  happens a fixed number of times per second (60 by default) and is useful for code related to the physics
   --  engine.
   --  Nodes can also process input events. When present, the Input function will be called for each input that
   --  the program receives. In many cases, this can be overkill (unless used for simple projects), and the
   --  Unhandled_Input function might be preferred; it is called when the input event was not handled by anyone
   --  else (typically, GUI Control nodes), ensuring that the node only receives the events that were meant for
   --  it.
   --  To keep track of the scene hierarchy (especially when instantiating scenes into other scenes), an "owner"
   --  can be set for the node with the owner property. This keeps track of who instantiated what. This is mostly
   --  useful when writing editors and tools, though.
   --  Finally, when a node is freed with Object.Free or Queue_Free, it will also free all its children.
   --  Groups: Nodes can be added to as many groups as you want to be easy to manage, you could create groups
   --  like "enemies" or "collectables" for example, depending on your game. See Add_To_Group, Is_In_Group and
   --  Remove_From_Group. You can then retrieve all nodes in these groups, iterate them and even call methods on
   --  groups via the methods on SceneTree.
   --  Networking with nodes: After connecting to a server (or making one, see ENetMultiplayerPeer), it is
   --  possible to use the built-in RPC (remote procedure call) system to communicate over the network. By
   --  calling Rpc with a method name, it will be called locally and in all connected peers (peers = clients and
   --  the server that accepts connections). To identify which node receives the RPC call, Godot will use its
   --  NodePath (make sure node names are the same on all peers). Also, take a look at the high-level networking
   --  tutorial and corresponding demos.
   --  Note: The script property is part of the Object class, not Node. It isn't exposed like most properties but
   --  does have a setter and getter (see Object.Set_Script and Object.Get_Script).
   type Node is new Godot.Object.Object with null record;

   --  Notification received when the node enters a SceneTree. See Enter_Tree.
   --  This notification is received before the related tree_entered signal.
   NOTIFICATION_ENTER_TREE : constant := 10;
   --  Notification received when the node is about to exit a SceneTree. See Exit_Tree.
   --  This notification is received after the related tree_exiting signal.
   --  This notification is sent in reversed order.
   NOTIFICATION_EXIT_TREE : constant := 11;
   NOTIFICATION_MOVED_IN_PARENT : constant := 12;
   --  Notification received when the node is ready. See Ready.
   NOTIFICATION_READY : constant := 13;
   --  Notification received when the node is paused. See process_mode.
   NOTIFICATION_PAUSED : constant := 14;
   --  Notification received when the node is unpaused. See process_mode.
   NOTIFICATION_UNPAUSED : constant := 15;
   --  Notification received from the tree every physics frame when Is_Physics_Processing returns true. See
   --  Physics_Process.
   NOTIFICATION_PHYSICS_PROCESS : constant := 16;
   --  Notification received from the tree every rendered frame when Is_Processing returns true. See Process.
   NOTIFICATION_PROCESS : constant := 17;
   --  Notification received when the node is set as a child of another node (see Add_Child and Add_Sibling).
   --  Note: This does not mean that the node entered the SceneTree.
   NOTIFICATION_PARENTED : constant := 18;
   --  Notification received when the parent node calls Remove_Child on this node.
   --  Note: This does not mean that the node exited the SceneTree.
   NOTIFICATION_UNPARENTED : constant := 19;
   --  Notification received only by the newly instantiated scene root node, when PackedScene.Instantiate is
   --  completed.
   NOTIFICATION_SCENE_INSTANTIATED : constant := 20;
   --  Notification received when a drag operation begins. All nodes receive this notification, not only the
   --  dragged one.
   --  Can be triggered either by dragging a Control that provides drag data (see Control.Get_Drag_Data) or using
   --  Control.Force_Drag.
   --  Use Viewport.Gui_Get_Drag_Data to get the dragged data.
   NOTIFICATION_DRAG_BEGIN : constant := 21;
   --  Notification received when a drag operation ends.
   --  Use Viewport.Gui_Is_Drag_Successful to check if the drag succeeded.
   NOTIFICATION_DRAG_END : constant := 22;
   --  Notification received when the node's name or one of its ancestors' name is changed. This notification is
   --  not received when the node is removed from the SceneTree.
   NOTIFICATION_PATH_RENAMED : constant := 23;
   --  Notification received when the list of children is changed. This happens when child nodes are added, moved
   --  or removed.
   NOTIFICATION_CHILD_ORDER_CHANGED : constant := 24;
   --  Notification received from the tree every rendered frame when Is_Processing_Internal returns true.
   NOTIFICATION_INTERNAL_PROCESS : constant := 25;
   --  Notification received from the tree every physics frame when Is_Physics_Processing_Internal returns true.
   NOTIFICATION_INTERNAL_PHYSICS_PROCESS : constant := 26;
   --  Notification received when the node enters the tree, just before NOTIFICATION_READY may be received.
   --  Unlike the latter, it is sent every time the node enters tree, not just once.
   NOTIFICATION_POST_ENTER_TREE : constant := 27;
   --  Notification received when the node is disabled. See PROCESS_MODE_DISABLED.
   NOTIFICATION_DISABLED : constant := 28;
   --  Notification received when the node is enabled again after being disabled. See PROCESS_MODE_DISABLED.
   NOTIFICATION_ENABLED : constant := 29;
   --  Notification received when Reset_Physics_Interpolation is called on the node or its ancestors.
   NOTIFICATION_RESET_PHYSICS_INTERPOLATION : constant := 2001;
   --  Notification received right before the scene with the node is saved in the editor. This notification is
   --  only sent in the Godot editor and will not occur in exported projects.
   NOTIFICATION_EDITOR_PRE_SAVE : constant := 9001;
   --  Notification received right after the scene with the node is saved in the editor. This notification is
   --  only sent in the Godot editor and will not occur in exported projects.
   NOTIFICATION_EDITOR_POST_SAVE : constant := 9002;
   --  Notification received when the mouse enters the window.
   --  Implemented for embedded windows and on desktop and web platforms.
   NOTIFICATION_WM_MOUSE_ENTER : constant := 1002;
   --  Notification received when the mouse leaves the window.
   --  Implemented for embedded windows and on desktop and web platforms.
   NOTIFICATION_WM_MOUSE_EXIT : constant := 1003;
   --  Notification received from the OS when the node's Window ancestor is focused. This may be a change of
   --  focus between two windows of the same engine instance, or from the OS desktop or a third-party application
   --  to a window of the game (in which case NOTIFICATION_APPLICATION_FOCUS_IN is also received).
   --  A Window node receives this notification when it is focused.
   NOTIFICATION_WM_WINDOW_FOCUS_IN : constant := 1004;
   --  Notification received from the OS when the node's Window ancestor is defocused. This may be a change of
   --  focus between two windows of the same engine instance, or from a window of the game to the OS desktop or a
   --  third-party application (in which case NOTIFICATION_APPLICATION_FOCUS_OUT is also received).
   --  A Window node receives this notification when it is defocused.
   NOTIFICATION_WM_WINDOW_FOCUS_OUT : constant := 1005;
   --  Notification received from the OS when a close request is sent (e.g. closing the window with a "Close"
   --  button or Alt + F4).
   --  Implemented on desktop platforms.
   NOTIFICATION_WM_CLOSE_REQUEST : constant := 1006;
   --  Notification received from the OS when a go back request is sent (e.g. pressing the "Back" button on
   --  Android).
   --  Implemented only on Android.
   NOTIFICATION_WM_GO_BACK_REQUEST : constant := 1007;
   --  Notification received when the window is resized.
   --  Note: Only the resized Window node receives this notification, and it's not propagated to the child nodes.
   NOTIFICATION_WM_SIZE_CHANGED : constant := 1008;
   --  Notification received from the OS when the screen's dots per inch (DPI) scale is changed. Only implemented
   --  on macOS.
   NOTIFICATION_WM_DPI_CHANGE : constant := 1009;
   --  Notification received when the mouse cursor enters the Viewport's visible area, that is not occluded
   --  behind other Controls or Windows, provided its Viewport.gui_disable_input is false and regardless if it's
   --  currently focused or not.
   NOTIFICATION_VP_MOUSE_ENTER : constant := 1010;
   --  Notification received when the mouse cursor leaves the Viewport's visible area, that is not occluded
   --  behind other Controls or Windows, provided its Viewport.gui_disable_input is false and regardless if it's
   --  currently focused or not.
   NOTIFICATION_VP_MOUSE_EXIT : constant := 1011;
   --  Notification received when the window is moved.
   NOTIFICATION_WM_POSITION_CHANGED : constant := 1012;
   --  Notification received when the output max linear value returned by Window.Get_Output_Max_Linear_Value has
   --  changed.
   --  This occurs when HDR output is enabled or disabled and when any HDR output luminance values of the window
   --  have changed, such as when the player adjusts their screen brightness setting or moves the window to a
   --  different screen.
   NOTIFICATION_WM_OUTPUT_MAX_LINEAR_VALUE_CHANGED : constant := 1013;
   --  Notification received from the OS when the application is exceeding its allocated memory.
   --  Implemented only on iOS.
   NOTIFICATION_OS_MEMORY_WARNING : constant := 2009;
   --  Notification received when translations may have changed. Can be triggered by the user changing the
   --  locale, changing auto_translate_mode or when the node enters the scene tree. Can be used to respond to
   --  language changes, for example to change the UI strings on the fly. Useful when working with the built-in
   --  translation support, like Object.Tr.
   --  Note: This notification is received alongside NOTIFICATION_ENTER_TREE, so if you are instantiating a
   --  scene, the child nodes will not be initialized yet. You can use it to setup translations for this node,
   --  child nodes created from script, or if you want to access child nodes added in the editor, make sure the
   --  node is ready using Is_Node_Ready.
   --
   --    func _notification(what):
   --        if what == NOTIFICATION_TRANSLATION_CHANGED:
   --            if not is_node_ready():
   --                await ready # Wait until ready signal.
   --            $Label.text = atr("%d Bananas") % banana_counter
   NOTIFICATION_TRANSLATION_CHANGED : constant := 2010;
   --  Notification received from the OS when a request for "About" information is sent.
   --  Implemented only on macOS.
   NOTIFICATION_WM_ABOUT : constant := 2011;
   --  Notification received from Godot's crash handler when the engine is about to crash.
   --  Implemented on desktop platforms, if the crash handler is enabled.
   NOTIFICATION_CRASH : constant := 2012;
   --  Notification received from the OS when an update of the Input Method Engine occurs (e.g. change of IME
   --  cursor position or composition string).
   --  Implemented on desktop and web platforms.
   NOTIFICATION_OS_IME_UPDATE : constant := 2013;
   --  Notification received from the OS when the application is resumed.
   --  Specific to the Android and iOS platforms.
   NOTIFICATION_APPLICATION_RESUMED : constant := 2014;
   --  Notification received from the OS when the application is paused.
   --  Specific to the Android and iOS platforms.
   --  Note: On iOS, you only have approximately 5 seconds to finish a task started by this signal. If you go
   --  over this allotment, iOS will kill the app instead of pausing it.
   NOTIFICATION_APPLICATION_PAUSED : constant := 2015;
   --  Notification received from the OS when the application is focused, i.e. when changing the focus from the
   --  OS desktop or a thirdparty application to any open window of the Godot instance.
   --  Implemented on desktop and mobile platforms.
   NOTIFICATION_APPLICATION_FOCUS_IN : constant := 2016;
   --  Notification received from the OS when the application is defocused, i.e. when changing the focus from any
   --  open window of the Godot instance to the OS desktop or a thirdparty application.
   --  Implemented on desktop and mobile platforms.
   NOTIFICATION_APPLICATION_FOCUS_OUT : constant := 2017;
   --  Notification received when the TextServer is changed.
   NOTIFICATION_TEXT_SERVER_CHANGED : constant := 2018;
   --  Notification received when the application enters picture-in-picture mode.
   NOTIFICATION_APPLICATION_PIP_MODE_ENTERED : constant := 2019;
   --  Notification received when the application exits picture-in-picture mode.
   NOTIFICATION_APPLICATION_PIP_MODE_EXITED : constant := 2020;
   --  Notification received when an accessibility information update is required.
   NOTIFICATION_ACCESSIBILITY_UPDATE : constant := 3000;
   --  Notification received when accessibility elements are invalidated. All node accessibility elements are
   --  automatically deleted after receiving this message, therefore all existing references to such elements
   --  should be discarded.
   NOTIFICATION_ACCESSIBILITY_INVALIDATE : constant := 3001;

   type ProcessMode is
      --  Inherits process_mode from the node's parent. This is the default for any newly created node.
     (PROCESS_MODE_INHERIT,
      --  Processes when SceneTree.paused is false. This is the inverse of PROCESS_MODE_WHEN_PAUSED, and the
      --  default for the root node.
      PROCESS_MODE_PAUSABLE,
      --  Processes only when SceneTree.paused is true. This is the inverse of PROCESS_MODE_PAUSABLE.
      PROCESS_MODE_WHEN_PAUSED,
      --  Always processes. Keeps processing, ignoring SceneTree.paused. This is the inverse of
      --  PROCESS_MODE_DISABLED.
      PROCESS_MODE_ALWAYS,
      --  Never processes. Completely disables processing, ignoring SceneTree.paused. This is the inverse of
      --  PROCESS_MODE_ALWAYS.
      PROCESS_MODE_DISABLED);
   for ProcessMode use
     (PROCESS_MODE_INHERIT => 0,
      PROCESS_MODE_PAUSABLE => 1,
      PROCESS_MODE_WHEN_PAUSED => 2,
      PROCESS_MODE_ALWAYS => 3,
      PROCESS_MODE_DISABLED => 4);
   for ProcessMode'Size use 64;

   type ProcessThreadGroup is
      --  Process this node based on the thread group mode of the first parent (or grandparent) node that has
      --  a thread group mode that is not inherit. See process_thread_group for more information.
     (PROCESS_THREAD_GROUP_INHERIT,
      --  Process this node (and child nodes set to inherit) on the main thread. See process_thread_group for
      --  more information.
      PROCESS_THREAD_GROUP_MAIN_THREAD,
      --  Process this node (and child nodes set to inherit) on a sub-thread. See process_thread_group for
      --  more information.
      PROCESS_THREAD_GROUP_SUB_THREAD);
   for ProcessThreadGroup use
     (PROCESS_THREAD_GROUP_INHERIT => 0,
      PROCESS_THREAD_GROUP_MAIN_THREAD => 1,
      PROCESS_THREAD_GROUP_SUB_THREAD => 2);
   for ProcessThreadGroup'Size use 64;

   type ProcessThreadMessages is new Interfaces.Unsigned_64;
   --  Allows this node to process threaded messages created with Call_Deferred_Thread_Group right before Process
   --  is called.
   FLAG_PROCESS_THREAD_MESSAGES         : constant ProcessThreadMessages := 1;
   --  Allows this node to process threaded messages created with Call_Deferred_Thread_Group right before
   --  Physics_Process is called.
   FLAG_PROCESS_THREAD_MESSAGES_PHYSICS : constant ProcessThreadMessages := 2;
   --  Allows this node to process threaded messages created with Call_Deferred_Thread_Group right before either
   --  Process or Physics_Process are called.
   FLAG_PROCESS_THREAD_MESSAGES_ALL     : constant ProcessThreadMessages := 3;

   type PhysicsInterpolationMode is
      --  Inherits physics_interpolation_mode from the node's parent. This is the default for any newly
      --  created node.
     (PHYSICS_INTERPOLATION_MODE_INHERIT,
      --  Enables physics interpolation for this node and for children set to
      --  PHYSICS_INTERPOLATION_MODE_INHERIT. This is the default for the root node.
      PHYSICS_INTERPOLATION_MODE_ON,
      --  Disables physics interpolation for this node and for children set to
      --  PHYSICS_INTERPOLATION_MODE_INHERIT.
      PHYSICS_INTERPOLATION_MODE_OFF);
   for PhysicsInterpolationMode use
     (PHYSICS_INTERPOLATION_MODE_INHERIT => 0,
      PHYSICS_INTERPOLATION_MODE_ON => 1,
      PHYSICS_INTERPOLATION_MODE_OFF => 2);
   for PhysicsInterpolationMode'Size use 64;

   type DuplicateFlags is
      --  Duplicate the node's signal connections that are connected with the Object.CONNECT_PERSIST flag.
     (DUPLICATE_SIGNALS,
      --  Duplicate the node's groups.
      DUPLICATE_GROUPS,
      --  Duplicate the node's script (also overriding the duplicated children's scripts, if combined with
      --  DUPLICATE_USE_INSTANTIATION).
      DUPLICATE_SCRIPTS,
      --  Duplicate using PackedScene.Instantiate. If the node comes from a scene saved on disk, reuses
      --  PackedScene.Instantiate as the base for the duplicated node and its children.
      DUPLICATE_USE_INSTANTIATION,
      --  Duplicate using default flags. This constant is useful to add or remove a single flag.
      --
      --    # Duplicate non-exported variables.
      --    var dupe = duplicate(DUPLICATE_DEFAULT | DUPLICATE_INTERNAL_STATE)
      DUPLICATE_DEFAULT,
      --  Duplicate also non-serializable variables (i.e. without @GlobalScope.PROPERTY_USAGE_STORAGE).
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
      --  The node will not be internal.
     (INTERNAL_MODE_DISABLED,
      --  The node will be placed at the beginning of the parent's children, before any non-internal sibling.
      INTERNAL_MODE_FRONT,
      --  The node will be placed at the end of the parent's children, after any non-internal sibling.
      INTERNAL_MODE_BACK);
   for InternalMode use
     (INTERNAL_MODE_DISABLED => 0,
      INTERNAL_MODE_FRONT => 1,
      INTERNAL_MODE_BACK => 2);
   for InternalMode'Size use 64;

   type AutoTranslateMode is
      --  Inherits auto_translate_mode from the node's parent. This is the default for any newly created node.
     (AUTO_TRANSLATE_MODE_INHERIT,
      --  Always automatically translate. This is the inverse of AUTO_TRANSLATE_MODE_DISABLED, and the default
      --  for the root node.
      AUTO_TRANSLATE_MODE_ALWAYS,
      --  Never automatically translate. This is the inverse of AUTO_TRANSLATE_MODE_ALWAYS.
      --  String parsing for translation template generation will be skipped for this node and children that
      --  are set to AUTO_TRANSLATE_MODE_INHERIT.
      AUTO_TRANSLATE_MODE_DISABLED);
   for AutoTranslateMode use
     (AUTO_TRANSLATE_MODE_INHERIT => 0,
      AUTO_TRANSLATE_MODE_ALWAYS => 1,
      AUTO_TRANSLATE_MODE_DISABLED => 2);
   for AutoTranslateMode'Size use 64;

   --  A new Node, like Node.new () in GDScript.
   function Create return Node'Class;

   --  Prints all orphan nodes (nodes outside the SceneTree). Useful for debugging.
   --  Note: This method only works in debug builds. It does nothing in a project exported in release mode.
   procedure Print_Orphan_Nodes;

   --  Returns object IDs of all orphan nodes (nodes outside the SceneTree). Used for debugging.
   --  Note: Get_Orphan_Node_Ids only works in debug builds. When called in a project exported in release mode,
   --  Get_Orphan_Node_Ids will return an empty array.
   --  Godot types: the result is Array[int].
   function Get_Orphan_Node_Ids return Godot.GArray;

   --  Adds a Sibling node to this node's parent, and moves the added sibling right below this node.
   --  If Force_Readable_Name is true, improves the readability of the added Sibling. If not named, the Sibling
   --  is renamed to its type, and if it shares name with a sibling, a number is suffixed more appropriately.
   --  This operation is very slow. As such, it is recommended leaving this to false, which assigns a dummy name
   --  featuring @ in both situations.
   --  Use Add_Child instead of this method if you don't need the child node to be added below a specific node in
   --  the list of children.
   --  Note: If this node is internal, the added sibling will be internal too (see Add_Child's internal
   --  parameter).
   procedure Add_Sibling
     (Self                : Godot.Node.Node;
      Sibling             : Godot.Node.Node'Class;
      Force_Readable_Name : Boolean := False);

   --  The name of the node. This name must be unique among the siblings (other child nodes from the same
   --  parent). When set to an existing sibling's name, the node is automatically renamed.
   --  Note: When changing the name, the following characters will be replaced with an underscore: (. : @ / " %).
   --  In particular, the @ character is reserved for auto-generated names. See also String.Validate_Node_Name.
   procedure Set_Name (Self : Godot.Node.Node; Name : Godot.StringName);

   --  The name of the node. This name must be unique among the siblings (other child nodes from the same
   --  parent). When set to an existing sibling's name, the node is automatically renamed.
   --  Note: When changing the name, the following characters will be replaced with an underscore: (. : @ / " %).
   --  In particular, the @ character is reserved for auto-generated names. See also String.Validate_Node_Name.
   function Get_Name (Self : Godot.Node.Node) return Godot.StringName;

   --  Adds a child Node. Nodes can have any number of children, but every child must have a unique name. Child
   --  nodes are automatically deleted when the parent node is deleted, so an entire scene can be removed by
   --  deleting its topmost node.
   --  If Force_Readable_Name is true, improves the readability of the added Node. If not named, the Node is
   --  renamed to its type, and if it shares name with a sibling, a number is suffixed more appropriately. This
   --  operation is very slow. As such, it is recommended leaving this to false, which assigns a dummy name
   --  featuring @ in both situations.
   --  If Internal is different than INTERNAL_MODE_DISABLED, the child will be added as internal node. These
   --  nodes are ignored by methods like Get_Children, unless their parameter include_internal is true. It also
   --  prevents these nodes being duplicated with their parent. The intended usage is to hide the internal nodes
   --  from the user, so the user won't accidentally delete or modify them. Used by some GUI nodes, e.g.
   --  ColorPicker.
   --  Note: If Node already has a parent, this method will fail. Use Remove_Child first to remove Node from its
   --  current parent. For example:
   --
   --    var child_node = get_child(0)
   --    if child_node.get_parent():
   --        child_node.get_parent().remove_child(child_node)
   --    add_child(child_node)
   --
   --  If you need the child node to be added below a specific node in the list of children, use Add_Sibling
   --  instead of this method.
   --  Note: If you want a child to be persisted to a PackedScene, you must set owner in addition to calling
   --  Add_Child. This is typically relevant for tool scripts
   --  ($DOCS_URL/tutorials/plugins/running_code_in_the_editor.html) and editor plugins
   --  ($DOCS_URL/tutorials/plugins/editor/index.html). If Add_Child is called without setting owner, the newly
   --  added Node will not be visible in the scene tree, though it will be visible in the 2D/3D view.
   procedure Add_Child
     (Self                : Godot.Node.Node;
      Node_Value          : Godot.Node.Node'Class;
      Force_Readable_Name : Boolean := False;
      Internal            : Godot.Node.InternalMode := Godot.Node.INTERNAL_MODE_DISABLED);

   --  Removes a child Node. The Node, along with its children, are not deleted. To delete a node, see
   --  Queue_Free.
   --  Note: When this node is inside the tree, this method sets the owner of the removed Node (or its
   --  descendants) to null, if their owner is no longer an ancestor (see Is_Ancestor_Of).
   procedure Remove_Child (Self : Godot.Node.Node; Node_Value : Godot.Node.Node'Class);

   --  Changes the parent of this Node to the New_Parent. The node needs to already have a parent. The node's
   --  owner is preserved if its owner is still reachable from the new location (i.e., the node is still a
   --  descendant of the new parent after the operation).
   --  If Keep_Global_Transform is true, the node's global transform will be preserved if supported. Node2D,
   --  Node3D and Control support this argument (but Control keeps only position).
   --  Warning: If ProjectSettings.physics/common/physics_interpolation is enabled and reparenting causes a large
   --  change in global transform, the object may appear to move from its old position to its new one over the
   --  next physics tick. To avoid this, call Reset_Physics_Interpolation after reparenting.
   procedure Reparent
     (Self                  : Godot.Node.Node;
      New_Parent            : Godot.Node.Node'Class;
      Keep_Global_Transform : Boolean := True);

   --  Returns the number of children of this node.
   --  If Include_Internal is false, internal children are not counted (see Add_Child's internal parameter).
   function Get_Child_Count (Self : Godot.Node.Node; Include_Internal : Boolean := False) return Integer;

   --  Returns all children of this node inside an Array.
   --  If Include_Internal is false, excludes internal children from the returned array (see Add_Child's internal
   --  parameter).
   --  Godot types: the result is Array[Node].
   function Get_Children (Self : Godot.Node.Node; Include_Internal : Boolean := False) return Godot.GArray;

   --  Fetches a child node by its index. Each child node has an index relative to its siblings (see Get_Index).
   --  The first child is at index 0. Negative values can also be used to start from the end of the list. This
   --  method can be used in combination with Get_Child_Count to iterate over this node's children. If no child
   --  exists at the given index, this method returns null and an error is generated.
   --  If Include_Internal is false, internal children are ignored (see Add_Child's internal parameter).
   --
   --    # Assuming the following are children of this node, in order:
   --    # First, Middle, Last.
   --
   --    var a = get_child(0).name  # a is "First"
   --    var b = get_child(1).name  # b is "Middle"
   --    var b = get_child(2).name  # b is "Last"
   --    var c = get_child(-1).name # c is "Last"
   --
   --  Note: To fetch a node by NodePath, use Get_Node.
   function Get_Child
     (Self             : Godot.Node.Node;
      Idx              : Integer;
      Include_Internal : Boolean := False) return Godot.Node.Node'Class;

   --  Returns true if the Path points to a valid node. See also Get_Node.
   function Has_Node (Self : Godot.Node.Node; Path : Godot.NodePath) return Boolean;

   --  Fetches a node. The NodePath can either be a relative path (from this node), or an absolute path (from the
   --  SceneTree.root) to a node. If Path does not point to a valid node, generates an error and returns null.
   --  Attempts to access methods on the return value will result in an "Attempt to call <method> on a null
   --  instance." error.
   --  Note: Fetching by absolute path only works when the node is inside the scene tree (see Is_Inside_Tree).
   --  Example: Assume this method is called from the Character node, inside the following tree:
   --
   --     ++root
   --        |+Character (you are here!)
   --        |  |+Sword
   --        |  ++Backpack
   --        |     ++Dagger
   --        |+MyGame
   --        ++Swamp
   --           |+Alligator
   --           |+Mosquito
   --           ++Goblin
   --
   --  The following calls will return a valid node:
   --
   --    get_node("Sword")
   --    get_node("Backpack/Dagger")
   --    get_node("../Swamp/Alligator")
   --    get_node("/root/MyGame")
   function Get_Node (Self : Godot.Node.Node; Path : Godot.NodePath) return Godot.Node.Node'Class;

   --  Fetches a node by NodePath. Similar to Get_Node, but does not generate an error if Path does not point to
   --  a valid node.
   function Get_Node_Or_Null (Self : Godot.Node.Node; Path : Godot.NodePath) return Godot.Node.Node'Class;

   --  Returns this node's parent node, or null if the node doesn't have a parent.
   function Get_Parent (Self : Godot.Node.Node) return Godot.Node.Node'Class;

   --  Finds the first descendant of this node whose name matches Pattern, returning null if no match is found.
   --  The matching is done against node names, not their paths, through String.Match. As such, it is
   --  case-sensitive, "*" matches zero or more characters, and "?" matches any single character.
   --  If Recursive is false, only this node's direct children are checked. Nodes are checked in tree order, so
   --  this node's first direct child is checked first, then its own direct children, etc., before moving to the
   --  second direct child, and so on. Internal children are also included in the search (see internal parameter
   --  in Add_Child).
   --  If Owned is true, only descendants with a valid owner node are checked.
   --  Note: This method can be very slow. Consider storing a reference to the found node in a variable.
   --  Alternatively, use Get_Node with unique names (see unique_name_in_owner).
   --  Note: To find all descendant nodes matching a pattern or a class type, see Find_Children.
   function Find_Child
     (Self      : Godot.Node.Node;
      Pattern   : Godot.GString;
      Recursive : Boolean := True;
      Owned     : Boolean := True) return Godot.Node.Node'Class;

   --  Finds all descendants of this node whose names match Pattern, returning an empty Array if no match is
   --  found. The matching is done against node names, not their paths, through String.Match. As such, it is
   --  case-sensitive, "*" matches zero or more characters, and "?" matches any single character.
   --  If Type_Value is not empty, only descendants inheriting from Type_Value are included (see
   --  Object.Is_Class).
   --  If Recursive is false, only this node's direct children are checked. Nodes are checked in tree order, so
   --  this node's first direct child is checked first, then its own direct children, etc., before moving to the
   --  second direct child, and so on. Internal children are also included in the search (see internal parameter
   --  in Add_Child).
   --  If Owned is true, only descendants with a valid owner node are checked.
   --  Note: This method can be very slow. Consider storing references to the found nodes in a variable.
   --  Note: To find a single descendant node matching a pattern, see Find_Child.
   --  Godot types: the result is Array[Node].
   function Find_Children
     (Self       : Godot.Node.Node;
      Pattern    : Godot.GString;
      Type_Value : Godot.GString := "";
      Recursive  : Boolean := True;
      Owned      : Boolean := True) return Godot.GArray;

   --  Finds the first ancestor of this node whose name matches Pattern, returning null if no match is found. The
   --  matching is done through String.Match. As such, it is case-sensitive, "*" matches zero or more characters,
   --  and "?" matches any single character. See also Find_Child and Find_Children.
   --  Note: As this method walks upwards in the scene tree, it can be slow in large, deeply nested nodes.
   --  Consider storing a reference to the found node in a variable. Alternatively, use Get_Node with unique
   --  names (see unique_name_in_owner).
   function Find_Parent (Self : Godot.Node.Node; Pattern : Godot.GString) return Godot.Node.Node'Class;

   --  Returns true if Path points to a valid node and its subnames point to a valid Resource, e.g.
   --  Area2D/CollisionShape2D:shape. Properties that are not Resource types (such as nodes or other Variant
   --  types) are not considered. See also Get_Node_And_Resource.
   function Has_Node_And_Resource (Self : Godot.Node.Node; Path : Godot.NodePath) return Boolean;

   --  Fetches a node and its most nested resource as specified by the NodePath's subname. Returns an Array of
   --  size 3 where:
   --  - Element 0 is the Node, or null if not found;
   --  - Element 1 is the subname's last nested Resource, or null if not found;
   --  - Element 2 is the remaining NodePath, referring to an existing, non-Resource property (see
   --  Object.Get_Indexed).
   --  Example: Assume that the child's Sprite2D.texture has been assigned an AtlasTexture:
   --
   --    var a = get_node_and_resource("Area2D/Sprite2D")
   --    print(a[0].name) # Prints Sprite2D
   --    print(a[1])      # Prints <null>
   --    print(a[2])      # Prints ^""
   --
   --    var b = get_node_and_resource("Area2D/Sprite2D:texture:atlas")
   --    print(b[0].name)        # Prints Sprite2D
   --    print(b[1].get_class()) # Prints AtlasTexture
   --    print(b[2])             # Prints ^""
   --
   --    var c = get_node_and_resource("Area2D/Sprite2D:texture:atlas:region")
   --    print(c[0].name)        # Prints Sprite2D
   --    print(c[1].get_class()) # Prints AtlasTexture
   --    print(c[2])             # Prints ^":region"
   function Get_Node_And_Resource (Self : Godot.Node.Node; Path : Godot.NodePath) return Godot.GArray;

   --  Returns true if this node is currently inside a SceneTree. See also Get_Tree.
   function Is_Inside_Tree (Self : Godot.Node.Node) return Boolean;

   --  Returns true if the node is part of the scene currently opened in the editor.
   function Is_Part_Of_Edited_Scene (Self : Godot.Node.Node) return Boolean;

   --  Returns true if the given Node is a direct or indirect child of this node.
   function Is_Ancestor_Of (Self : Godot.Node.Node; Node_Value : Godot.Node.Node'Class) return Boolean;

   --  Returns true if the given Node occurs later in the scene hierarchy than this node. A node occurring later
   --  is usually processed last.
   function Is_Greater_Than (Self : Godot.Node.Node; Node_Value : Godot.Node.Node'Class) return Boolean;

   --  Returns the node's absolute path, relative to the SceneTree.root. If the node is not inside the scene
   --  tree, this method fails and returns an empty NodePath.
   function Get_Path (Self : Godot.Node.Node) return Godot.NodePath;

   --  Returns the relative NodePath from this node to the specified Node. Both nodes must be in the same
   --  SceneTree or scene hierarchy, otherwise this method fails and returns an empty NodePath.
   --  If Use_Unique_Path is true, returns the shortest path accounting for this node's unique name (see
   --  unique_name_in_owner).
   --  Note: If you get a relative path which starts from a unique node, the path may be longer than a normal
   --  relative path, due to the addition of the unique node's name.
   function Get_Path_To
     (Self            : Godot.Node.Node;
      Node_Value      : Godot.Node.Node'Class;
      Use_Unique_Path : Boolean := False) return Godot.NodePath;

   --  Adds the node to the Group. Groups can be helpful to organize a subset of nodes, for example "enemies" or
   --  "collectables". See notes in the description, and the group methods in SceneTree.
   --  If Persistent is true, the group will be stored when saved inside a PackedScene. All groups created and
   --  displayed in the Groups dock are persistent.
   --  Note: To improve performance, the order of group names is not guaranteed and may vary between project
   --  runs. Therefore, do not rely on the group order.
   --  Note: SceneTree's group methods will not work on this node if not inside the tree (see Is_Inside_Tree).
   procedure Add_To_Group
     (Self       : Godot.Node.Node;
      Group      : Godot.StringName;
      Persistent : Boolean := False);

   --  Removes the node from the given Group. Does nothing if the node is not in the Group. See also notes in the
   --  description, and the SceneTree's group methods.
   procedure Remove_From_Group (Self : Godot.Node.Node; Group : Godot.StringName);

   --  Returns true if this node has been added to the given Group. See Add_To_Group and Remove_From_Group. See
   --  also notes in the description, and the SceneTree's group methods.
   function Is_In_Group (Self : Godot.Node.Node; Group : Godot.StringName) return Boolean;

   --  Moves Child_Node to the given index. A node's index is the order among its siblings. If To_Index is
   --  negative, the index is counted from the end of the list. See also Get_Child and Get_Index.
   --  Note: The processing order of several engine callbacks (Ready, Process, etc.) and notifications sent
   --  through Propagate_Notification is affected by tree order. CanvasItem nodes are also rendered in tree
   --  order. See also process_priority.
   procedure Move_Child
     (Self       : Godot.Node.Node;
      Child_Node : Godot.Node.Node'Class;
      To_Index   : Integer);

   --  Returns an Array of group names that the node has been added to.
   --  Note: To improve performance, the order of group names is not guaranteed and may vary between project
   --  runs. Therefore, do not rely on the group order.
   --  Note: This method may also return some group names starting with an underscore (_). These are internally
   --  used by the engine. To avoid conflicts, do not use custom groups starting with underscores. To exclude
   --  internal groups, see the following code snippet:
   --
   --    # Stores the node's non-internal groups only (as an array of StringNames).
   --    var non_internal_groups = []
   --    for group in get_groups():
   --        if not str(group).begins_with("_"):
   --            non_internal_groups.push_back(group)
   --  Godot types: the result is Array[StringName].
   function Get_Groups (Self : Godot.Node.Node) return Godot.GArray;

   --  The owner of this node. The owner must be an ancestor of this node. When packing the owner node in a
   --  PackedScene, all the nodes it owns are also saved with it. See also unique_name_in_owner.
   --  Note: In the editor, nodes not owned by the scene root are usually not displayed in the Scene dock, and
   --  will not be saved. To prevent this, remember to set the owner after calling Add_Child.
   --  Note: The owner needs to be the current scene root. See Instancing scenes
   --  ($DOCS_URL/tutorials/plugins/running_code_in_the_editor.html#instancing-scenes) in the documentation for
   --  more information.
   procedure Set_Owner (Self : Godot.Node.Node; Owner : Godot.Node.Node'Class);

   --  The owner of this node. The owner must be an ancestor of this node. When packing the owner node in a
   --  PackedScene, all the nodes it owns are also saved with it. See also unique_name_in_owner.
   --  Note: In the editor, nodes not owned by the scene root are usually not displayed in the Scene dock, and
   --  will not be saved. To prevent this, remember to set the owner after calling Add_Child.
   --  Note: The owner needs to be the current scene root. See Instancing scenes
   --  ($DOCS_URL/tutorials/plugins/running_code_in_the_editor.html#instancing-scenes) in the documentation for
   --  more information.
   function Get_Owner (Self : Godot.Node.Node) return Godot.Node.Node'Class;

   --  Returns this node's order among its siblings. The first node's index is 0. See also Get_Child.
   --  If Include_Internal is false, returns the index ignoring internal children. The first, non-internal child
   --  will have an index of 0 (see Add_Child's internal parameter).
   function Get_Index (Self : Godot.Node.Node; Include_Internal : Boolean := False) return Integer;

   --  Prints the node and its children to the console, recursively. The node does not have to be inside the
   --  tree. This method outputs NodePaths relative to this node, and is good for copy/pasting into Get_Node. See
   --  also Print_Tree_Pretty.
   --  May print, for example:
   --
   --    .
   --    Menu
   --    Menu/Label
   --    Menu/Camera2D
   --    SplashScreen
   --    SplashScreen/Camera2D
   procedure Print_Tree (Self : Godot.Node.Node);

   --  Prints the node and its children to the console, recursively. The node does not have to be inside the
   --  tree. Similar to Print_Tree, but the graphical representation looks like what is displayed in the editor's
   --  Scene dock. It is useful for inspecting larger trees.
   --  May print, for example:
   --
   --     ++TheGame
   --        |+Menu
   --        |  |+Label
   --        |  ++Camera2D
   --        ++SplashScreen
   --           ++Camera2D
   procedure Print_Tree_Pretty (Self : Godot.Node.Node);

   --  Returns the tree as a String. Used mainly for debugging purposes. This version displays the path relative
   --  to the current node, and is good for copy/pasting into the Get_Node function. It also can be used in game
   --  UI/UX.
   --  May print, for example:
   --
   --    TheGame
   --    TheGame/Menu
   --    TheGame/Menu/Label
   --    TheGame/Menu/Camera2D
   --    TheGame/SplashScreen
   --    TheGame/SplashScreen/Camera2D
   function Get_Tree_String (Self : Godot.Node.Node) return Godot.GString;

   --  Similar to Get_Tree_String, this returns the tree as a String. This version displays a more graphical
   --  representation similar to what is displayed in the Scene Dock. It is useful for inspecting larger trees.
   --  May print, for example:
   --
   --     ++TheGame
   --        |+Menu
   --        |  |+Label
   --        |  ++Camera2D
   --        ++SplashScreen
   --           ++Camera2D
   function Get_Tree_String_Pretty (Self : Godot.Node.Node) return Godot.GString;

   --  The original scene's file path, if the node has been instantiated from a PackedScene file. Only scene root
   --  nodes contains this.
   procedure Set_Scene_File_Path (Self : Godot.Node.Node; Scene_File_Path : Godot.GString);

   --  The original scene's file path, if the node has been instantiated from a PackedScene file. Only scene root
   --  nodes contains this.
   function Get_Scene_File_Path (Self : Godot.Node.Node) return Godot.GString;

   --  Calls Object.Notification with What on this node and all of its children, recursively.
   procedure Propagate_Notification (Self : Godot.Node.Node; What : Integer);

   --  Calls the given Method name, passing Args as arguments, on this node and all of its children, recursively.
   --  If Parent_First is true, the method is called on this node first, then on all of its children. If false,
   --  the children's methods are called first.
   procedure Propagate_Call
     (Self         : Godot.Node.Node;
      Method       : Godot.StringName;
      Args         : Godot.GArray := Godot.Empty;
      Parent_First : Boolean := False);

   --  If set to true, enables physics (fixed framerate) processing. When a node is being processed, it will
   --  receive a NOTIFICATION_PHYSICS_PROCESS at a fixed (usually 60 FPS, see Engine.physics_ticks_per_second to
   --  change) interval (and the Physics_Process callback will be called if it exists).
   --  Note: If Physics_Process is overridden, this will be automatically enabled before Ready is called.
   procedure Set_Physics_Process (Self : Godot.Node.Node; Enable : Boolean);

   --  Returns the time elapsed (in seconds) since the last physics callback. This value is identical to
   --  Physics_Process's delta parameter, and is often consistent at run-time, unless
   --  Engine.physics_ticks_per_second is changed. See also NOTIFICATION_PHYSICS_PROCESS.
   --  Note: The returned value will be larger than expected if running at a framerate lower than
   --  Engine.physics_ticks_per_second / Engine.max_physics_steps_per_frame FPS. This is done to avoid "spiral of
   --  death" scenarios where performance would plummet due to an ever-increasing number of physics steps per
   --  frame. This behavior affects both Process and Physics_Process. As a result, avoid using delta for time
   --  measurements in real-world seconds. Use the Time singleton's methods for this purpose instead, such as
   --  Time.Get_Ticks_Usec.
   function Get_Physics_Process_Delta_Time (Self : Godot.Node.Node) return Long_Float;

   --  Returns true if physics processing is enabled (see Set_Physics_Process).
   function Is_Physics_Processing (Self : Godot.Node.Node) return Boolean;

   --  Returns the time elapsed (in seconds) since the last process callback. This value is identical to
   --  Process's delta parameter, and may vary from frame to frame. See also NOTIFICATION_PROCESS.
   --  Note: The returned value will be larger than expected if running at a framerate lower than
   --  Engine.physics_ticks_per_second / Engine.max_physics_steps_per_frame FPS. This is done to avoid "spiral of
   --  death" scenarios where performance would plummet due to an ever-increasing number of physics steps per
   --  frame. This behavior affects both Process and Physics_Process. As a result, avoid using delta for time
   --  measurements in real-world seconds. Use the Time singleton's methods for this purpose instead, such as
   --  Time.Get_Ticks_Usec.
   function Get_Process_Delta_Time (Self : Godot.Node.Node) return Long_Float;

   --  If set to true, enables processing. When a node is being processed, it will receive a NOTIFICATION_PROCESS
   --  on every drawn frame (and the Process callback will be called if it exists).
   --  Note: If Process is overridden, this will be automatically enabled before Ready is called.
   --  Note: This method only affects the Process callback, i.e. it has no effect on other callbacks like
   --  Physics_Process. If you want to disable all processing for the node, set process_mode to
   --  PROCESS_MODE_DISABLED.
   procedure Set_Process (Self : Godot.Node.Node; Enable : Boolean);

   --  The node's execution order of the process callbacks (Process, NOTIFICATION_PROCESS, and
   --  NOTIFICATION_INTERNAL_PROCESS). Nodes whose priority value is lower call their process callbacks first,
   --  regardless of tree order.
   procedure Set_Process_Priority (Self : Godot.Node.Node; Priority : Integer);

   --  The node's execution order of the process callbacks (Process, NOTIFICATION_PROCESS, and
   --  NOTIFICATION_INTERNAL_PROCESS). Nodes whose priority value is lower call their process callbacks first,
   --  regardless of tree order.
   function Get_Process_Priority (Self : Godot.Node.Node) return Integer;

   --  Similar to process_priority but for NOTIFICATION_PHYSICS_PROCESS, Physics_Process, or
   --  NOTIFICATION_INTERNAL_PHYSICS_PROCESS.
   procedure Set_Physics_Process_Priority (Self : Godot.Node.Node; Priority : Integer);

   --  Similar to process_priority but for NOTIFICATION_PHYSICS_PROCESS, Physics_Process, or
   --  NOTIFICATION_INTERNAL_PHYSICS_PROCESS.
   function Get_Physics_Process_Priority (Self : Godot.Node.Node) return Integer;

   --  Returns true if processing is enabled (see Set_Process).
   function Is_Processing (Self : Godot.Node.Node) return Boolean;

   --  If set to true, enables input processing.
   --  Note: If Input is overridden, this will be automatically enabled before Ready is called. Input processing
   --  is also already enabled for GUI controls, such as Button and TextEdit.
   procedure Set_Process_Input (Self : Godot.Node.Node; Enable : Boolean);

   --  Returns true if the node is processing input (see Set_Process_Input).
   function Is_Processing_Input (Self : Godot.Node.Node) return Boolean;

   --  If set to true, enables shortcut processing for this node.
   --  Note: If Shortcut_Input is overridden, this will be automatically enabled before Ready is called.
   procedure Set_Process_Shortcut_Input (Self : Godot.Node.Node; Enable : Boolean);

   --  Returns true if the node is processing shortcuts (see Set_Process_Shortcut_Input).
   function Is_Processing_Shortcut_Input (Self : Godot.Node.Node) return Boolean;

   --  If set to true, enables unhandled input processing. It enables the node to receive all input that was not
   --  previously handled (usually by a Control).
   --  Note: If Unhandled_Input is overridden, this will be automatically enabled before Ready is called.
   --  Unhandled input processing is also already enabled for GUI controls, such as Button and TextEdit.
   procedure Set_Process_Unhandled_Input (Self : Godot.Node.Node; Enable : Boolean);

   --  Returns true if the node is processing unhandled input (see Set_Process_Unhandled_Input).
   function Is_Processing_Unhandled_Input (Self : Godot.Node.Node) return Boolean;

   --  If set to true, enables unhandled key input processing.
   --  Note: If Unhandled_Key_Input is overridden, this will be automatically enabled before Ready is called.
   procedure Set_Process_Unhandled_Key_Input (Self : Godot.Node.Node; Enable : Boolean);

   --  Returns true if the node is processing unhandled key input (see Set_Process_Unhandled_Key_Input).
   function Is_Processing_Unhandled_Key_Input (Self : Godot.Node.Node) return Boolean;

   --  The node's processing behavior. To check if the node can process in its current mode, use Can_Process.
   procedure Set_Process_Mode (Self : Godot.Node.Node; Mode : Godot.Node.ProcessMode);

   --  The node's processing behavior. To check if the node can process in its current mode, use Can_Process.
   function Get_Process_Mode (Self : Godot.Node.Node) return Godot.Node.ProcessMode;

   --  Returns true if the node can receive processing notifications and input callbacks (NOTIFICATION_PROCESS,
   --  Input, etc.) from the SceneTree and Viewport. The returned value depends on process_mode:
   --  - If set to PROCESS_MODE_PAUSABLE, returns true when the game is processing, i.e. SceneTree.paused is
   --  false;
   --  - If set to PROCESS_MODE_WHEN_PAUSED, returns true when the game is paused, i.e. SceneTree.paused is true;
   --  - If set to PROCESS_MODE_ALWAYS, always returns true;
   --  - If set to PROCESS_MODE_DISABLED, always returns false;
   --  - If set to PROCESS_MODE_INHERIT, use the parent node's process_mode to determine the result.
   --  If the node is not inside the tree, returns false no matter the value of process_mode.
   function Can_Process (Self : Godot.Node.Node) return Boolean;

   --  Set the process thread group for this node (basically, whether it receives NOTIFICATION_PROCESS,
   --  NOTIFICATION_PHYSICS_PROCESS, Process or Physics_Process (and the internal versions) on the main thread or
   --  in a sub-thread.
   --  By default, the thread group is PROCESS_THREAD_GROUP_INHERIT, which means that this node belongs to the
   --  same thread group as the parent node. The thread groups means that nodes in a specific thread group will
   --  process together, separate to other thread groups (depending on process_thread_group_order). If the value
   --  is set is PROCESS_THREAD_GROUP_SUB_THREAD, this thread group will occur on a sub thread (not the main
   --  thread), otherwise if set to PROCESS_THREAD_GROUP_MAIN_THREAD it will process on the main thread. If there
   --  is not a parent or grandparent node set to something other than inherit, the node will belong to the
   --  default thread group. This default group will process on the main thread and its group order is 0.
   --  During processing in a sub-thread, accessing most functions in nodes outside the thread group is forbidden
   --  (and it will result in an error in debug mode). Use Object.Call_Deferred, Call_Thread_Safe,
   --  Call_Deferred_Thread_Group and the likes in order to communicate from the thread groups to the main thread
   --  (or to other thread groups).
   --  To better understand process thread groups, the idea is that any node set to any other value than
   --  PROCESS_THREAD_GROUP_INHERIT will include any child (and grandchild) nodes set to inherit into its process
   --  thread group. This means that the processing of all the nodes in the group will happen together, at the
   --  same time as the node including them.
   procedure Set_Process_Thread_Group (Self : Godot.Node.Node; Mode : Godot.Node.ProcessThreadGroup);

   --  Set the process thread group for this node (basically, whether it receives NOTIFICATION_PROCESS,
   --  NOTIFICATION_PHYSICS_PROCESS, Process or Physics_Process (and the internal versions) on the main thread or
   --  in a sub-thread.
   --  By default, the thread group is PROCESS_THREAD_GROUP_INHERIT, which means that this node belongs to the
   --  same thread group as the parent node. The thread groups means that nodes in a specific thread group will
   --  process together, separate to other thread groups (depending on process_thread_group_order). If the value
   --  is set is PROCESS_THREAD_GROUP_SUB_THREAD, this thread group will occur on a sub thread (not the main
   --  thread), otherwise if set to PROCESS_THREAD_GROUP_MAIN_THREAD it will process on the main thread. If there
   --  is not a parent or grandparent node set to something other than inherit, the node will belong to the
   --  default thread group. This default group will process on the main thread and its group order is 0.
   --  During processing in a sub-thread, accessing most functions in nodes outside the thread group is forbidden
   --  (and it will result in an error in debug mode). Use Object.Call_Deferred, Call_Thread_Safe,
   --  Call_Deferred_Thread_Group and the likes in order to communicate from the thread groups to the main thread
   --  (or to other thread groups).
   --  To better understand process thread groups, the idea is that any node set to any other value than
   --  PROCESS_THREAD_GROUP_INHERIT will include any child (and grandchild) nodes set to inherit into its process
   --  thread group. This means that the processing of all the nodes in the group will happen together, at the
   --  same time as the node including them.
   function Get_Process_Thread_Group (Self : Godot.Node.Node) return Godot.Node.ProcessThreadGroup;

   --  Set whether the current thread group will process messages (calls to Call_Deferred_Thread_Group on
   --  threads), and whether it wants to receive them during regular process or physics process callbacks.
   procedure Set_Process_Thread_Messages (Self : Godot.Node.Node; Flags : Godot.Node.ProcessThreadMessages);

   --  Set whether the current thread group will process messages (calls to Call_Deferred_Thread_Group on
   --  threads), and whether it wants to receive them during regular process or physics process callbacks.
   function Get_Process_Thread_Messages (Self : Godot.Node.Node) return Godot.Node.ProcessThreadMessages;

   --  Change the process thread group order. Groups with a lesser order will process before groups with a
   --  greater order. This is useful when a large amount of nodes process in sub thread and, afterwards, another
   --  group wants to collect their result in the main thread, as an example.
   procedure Set_Process_Thread_Group_Order (Self : Godot.Node.Node; Order : Integer);

   --  Change the process thread group order. Groups with a lesser order will process before groups with a
   --  greater order. This is useful when a large amount of nodes process in sub thread and, afterwards, another
   --  group wants to collect their result in the main thread, as an example.
   function Get_Process_Thread_Group_Order (Self : Godot.Node.Node) return Integer;

   --  Queues an accessibility information update for this node.
   procedure Queue_Accessibility_Update (Self : Godot.Node.Node);

   --  Returns main accessibility element RID.
   --  Note: This method should be called only during accessibility information updates
   --  (NOTIFICATION_ACCESSIBILITY_UPDATE).
   function Get_Accessibility_Element (Self : Godot.Node.Node) return Godot.RID;

   --  If set to true, the node appears folded in the Scene dock. As a result, all of its children are hidden.
   --  This method is intended to be used in editor plugins and tools, but it also works in release builds. See
   --  also Is_Displayed_Folded.
   procedure Set_Display_Folded (Self : Godot.Node.Node; Fold : Boolean);

   --  Returns true if the node is folded (collapsed) in the Scene dock. This method is intended to be used in
   --  editor plugins and tools. See also Set_Display_Folded.
   function Is_Displayed_Folded (Self : Godot.Node.Node) return Boolean;

   --  If set to true, enables internal processing for this node. Internal processing happens in isolation from
   --  the normal Process calls and is used by some nodes internally to guarantee proper functioning even if the
   --  node is paused or processing is disabled for scripting (Set_Process).
   --  Warning: Built-in nodes rely on internal processing for their internal logic. Disabling it is unsafe and
   --  may lead to unexpected behavior. Use this method if you know what you are doing.
   procedure Set_Process_Internal (Self : Godot.Node.Node; Enable : Boolean);

   --  Returns true if internal processing is enabled (see Set_Process_Internal).
   function Is_Processing_Internal (Self : Godot.Node.Node) return Boolean;

   --  If set to true, enables internal physics for this node. Internal physics processing happens in isolation
   --  from the normal Physics_Process calls and is used by some nodes internally to guarantee proper functioning
   --  even if the node is paused or physics processing is disabled for scripting (Set_Physics_Process).
   --  Warning: Built-in nodes rely on internal processing for their internal logic. Disabling it is unsafe and
   --  may lead to unexpected behavior. Use this method if you know what you are doing.
   procedure Set_Physics_Process_Internal (Self : Godot.Node.Node; Enable : Boolean);

   --  Returns true if internal physics processing is enabled (see Set_Physics_Process_Internal).
   function Is_Physics_Processing_Internal (Self : Godot.Node.Node) return Boolean;

   --  The physics interpolation mode to use for this node. Only effective if
   --  ProjectSettings.physics/common/physics_interpolation or SceneTree.physics_interpolation is true.
   --  By default, nodes inherit the physics interpolation mode from their parent. This property can enable or
   --  disable physics interpolation individually for each node, regardless of their parents' physics
   --  interpolation mode.
   --  Note: Some node types like VehicleWheel3D have physics interpolation disabled by default, as they rely on
   --  their own custom solution.
   --  Note: When teleporting a node to a distant position, it's recommended to temporarily disable interpolation
   --  with Node.Reset_Physics_Interpolation after moving the node. This avoids creating a visual streak between
   --  the old and new positions.
   procedure Set_Physics_Interpolation_Mode (Self : Godot.Node.Node; Mode : Godot.Node.PhysicsInterpolationMode);

   --  The physics interpolation mode to use for this node. Only effective if
   --  ProjectSettings.physics/common/physics_interpolation or SceneTree.physics_interpolation is true.
   --  By default, nodes inherit the physics interpolation mode from their parent. This property can enable or
   --  disable physics interpolation individually for each node, regardless of their parents' physics
   --  interpolation mode.
   --  Note: Some node types like VehicleWheel3D have physics interpolation disabled by default, as they rely on
   --  their own custom solution.
   --  Note: When teleporting a node to a distant position, it's recommended to temporarily disable interpolation
   --  with Node.Reset_Physics_Interpolation after moving the node. This avoids creating a visual streak between
   --  the old and new positions.
   function Get_Physics_Interpolation_Mode (Self : Godot.Node.Node) return Godot.Node.PhysicsInterpolationMode;

   --  Returns true if physics interpolation is enabled for this node (see physics_interpolation_mode).
   --  Note: Interpolation will only be active if both the flag is set and physics interpolation is enabled
   --  within the SceneTree. This can be tested using Is_Physics_Interpolated_And_Enabled.
   function Is_Physics_Interpolated (Self : Godot.Node.Node) return Boolean;

   --  Returns true if physics interpolation is enabled (see physics_interpolation_mode) and enabled in the
   --  SceneTree.
   --  This is a convenience version of Is_Physics_Interpolated that also checks whether physics interpolation is
   --  enabled globally.
   --  See SceneTree.physics_interpolation and ProjectSettings.physics/common/physics_interpolation.
   function Is_Physics_Interpolated_And_Enabled (Self : Godot.Node.Node) return Boolean;

   --  When physics interpolation is active, moving a node to a radically different transform (such as placement
   --  within a level) can result in a visible glitch as the object is rendered moving from the old to new
   --  position over the physics tick.
   --  That glitch can be prevented by calling this method, which temporarily disables interpolation until the
   --  physics tick is complete.
   --  The notification NOTIFICATION_RESET_PHYSICS_INTERPOLATION will be received by the node and all children
   --  recursively.
   --  Note: This function should be called after moving the node, rather than before.
   procedure Reset_Physics_Interpolation (Self : Godot.Node.Node);

   --  Defines if any text should automatically change to its translated version depending on the current locale
   --  (for nodes such as Label, RichTextLabel, Window, etc.). Also decides if the node's strings should be
   --  parsed for translation template generation.
   --  Note: For the root node, auto translate mode can also be set via
   --  ProjectSettings.internationalization/rendering/root_node_auto_translate.
   procedure Set_Auto_Translate_Mode (Self : Godot.Node.Node; Mode : Godot.Node.AutoTranslateMode);

   --  Defines if any text should automatically change to its translated version depending on the current locale
   --  (for nodes such as Label, RichTextLabel, Window, etc.). Also decides if the node's strings should be
   --  parsed for translation template generation.
   --  Note: For the root node, auto translate mode can also be set via
   --  ProjectSettings.internationalization/rendering/root_node_auto_translate.
   function Get_Auto_Translate_Mode (Self : Godot.Node.Node) return Godot.Node.AutoTranslateMode;

   --  Returns true if this node can automatically translate messages depending on the current locale. See
   --  auto_translate_mode, Atr, and Atr_N.
   function Can_Auto_Translate (Self : Godot.Node.Node) return Boolean;

   --  Makes this node inherit the translation domain from its parent node. If this node has no parent, the main
   --  translation domain will be used.
   --  This is the default behavior for all nodes. Calling Object.Set_Translation_Domain disables this behavior.
   procedure Set_Translation_Domain_Inherited (Self : Godot.Node.Node);

   --  Returns the Window that contains this node. If the node is in the main window, this is equivalent to
   --  getting the root node (get_tree().get_root()).
   function Get_Window (Self : Godot.Node.Node) return Godot.Window.Window'Class;

   --  Returns the Window that contains this node, or the last exclusive child in a chain of windows starting
   --  with the one that contains this node.
   function Get_Last_Exclusive_Window (Self : Godot.Node.Node) return Godot.Window.Window'Class;

   --  Returns the SceneTree that contains this node. If this node is not inside the tree, generates an error and
   --  returns null. See also Is_Inside_Tree.
   function Get_Tree (Self : Godot.Node.Node) return Godot.SceneTree.SceneTree'Class;

   --  Creates a new Tween and binds it to this node.
   --  This is the equivalent of doing:
   --
   --    get_tree().create_tween().bind_node(self)
   --
   --  The Tween will start automatically on the next process frame or physics frame (depending on
   --  Tween.TweenProcessMode). See Tween.Bind_Node for more info on Tweens bound to nodes.
   --  Note: The method can still be used when the node is not inside SceneTree. It can fail in an unlikely case
   --  of using a custom MainLoop.
   function Create_Tween (Self : Godot.Node.Node) return Godot.Tween.Tween'Class;

   --  Duplicates the node, returning a new node with all of its properties, signals, groups, and children copied
   --  from the original, recursively. The behavior can be tweaked through the Flags (see DuplicateFlags).
   --  Internal nodes are not duplicated.
   --  Note: For nodes with a Script attached, if Object.Init has been defined with required parameters, the
   --  duplicated node will not have a Script.
   --  Note: By default, this method will duplicate only properties marked for serialization (i.e. using
   --  @GlobalScope.PROPERTY_USAGE_STORAGE, or in GDScript, @GDScript.@export). If you want to duplicate all
   --  properties, use DUPLICATE_INTERNAL_STATE.
   function Duplicate (Self : Godot.Node.Node; Flags : Integer := 15) return Godot.Node.Node'Class;

   --  Replaces this node by the given Node. All children of this node are moved to Node.
   --  If Keep_Groups is true, the Node is added to the same groups that the replaced node is in (see
   --  Add_To_Group).
   --  Warning: The replaced node is removed from the tree, but it is not deleted. To prevent memory leaks, store
   --  a reference to the node in a variable, or use Object.Free.
   procedure Replace_By
     (Self        : Godot.Node.Node;
      Node_Value  : Godot.Node.Node'Class;
      Keep_Groups : Boolean := False);

   --  If set to true, the node becomes an InstancePlaceholder when packed and instantiated from a PackedScene.
   --  See also Get_Scene_Instance_Load_Placeholder.
   procedure Set_Scene_Instance_Load_Placeholder (Self : Godot.Node.Node; Load_Placeholder : Boolean);

   --  Returns true if this node is an instance load placeholder. See InstancePlaceholder and
   --  Set_Scene_Instance_Load_Placeholder.
   function Get_Scene_Instance_Load_Placeholder (Self : Godot.Node.Node) return Boolean;

   --  Set to true to allow all nodes owned by Node to be available, and editable, in the Scene dock, even if
   --  their owner is not the scene root. This method is intended to be used in editor plugins and tools, but it
   --  also works in release builds. See also Is_Editable_Instance.
   procedure Set_Editable_Instance
     (Self        : Godot.Node.Node;
      Node_Value  : Godot.Node.Node'Class;
      Is_Editable : Boolean);

   --  Returns true if Node has editable children enabled relative to this node. This method is intended to be
   --  used in editor plugins and tools. See also Set_Editable_Instance.
   function Is_Editable_Instance (Self : Godot.Node.Node; Node_Value : Godot.Node.Node'Class) return Boolean;

   --  Returns the node's closest Viewport ancestor, if the node is inside the tree. Otherwise, returns null.
   function Get_Viewport (Self : Godot.Node.Node) return Godot.Viewport.Viewport'Class;

   --  Queues this node to be deleted at the end of the current frame. When deleted, all of its children are
   --  deleted as well, and all references to the node and its children become invalid.
   --  Unlike with Object.Free, the node is not deleted instantly, and it can still be accessed before deletion.
   --  It is also safe to call Queue_Free multiple times. Use Object.Is_Queued_For_Deletion to check if the node
   --  will be deleted at the end of the frame.
   --  Note: The node will only be freed after all other deferred calls are finished. Using this method is not
   --  always the same as calling Object.Free through Object.Call_Deferred.
   procedure Queue_Free (Self : Godot.Node.Node);

   --  Requests Ready to be called again the next time the node enters the tree. Does not immediately call Ready.
   --  Note: This method only affects the current node. If the node's children also need to request ready, this
   --  method needs to be called for each one of them. When the node and its children enter the tree again, the
   --  order of Ready callbacks will be the same as normal.
   procedure Request_Ready (Self : Godot.Node.Node);

   --  Returns true if the node is ready, i.e. it's inside scene tree and all its children are initialized.
   --  Request_Ready resets it back to false.
   function Is_Node_Ready (Self : Godot.Node.Node) return Boolean;

   --  Sets the node's multiplayer authority to the peer with the given peer Id. The multiplayer authority is the
   --  peer that has authority over the node on the network. Defaults to peer ID 1 (the server). Useful in
   --  conjunction with Rpc_Config and the MultiplayerAPI.
   --  If Recursive is true, the given peer is recursively set as the authority for all children of this node.
   --  Warning: This does not automatically replicate the new authority to other peers. It is the developer's
   --  responsibility to do so. You may replicate the new authority's information using
   --  MultiplayerSpawner.spawn_function, an RPC, or a MultiplayerSynchronizer. Furthermore, the parent's
   --  authority does not propagate to newly added children.
   procedure Set_Multiplayer_Authority
     (Self      : Godot.Node.Node;
      Id        : Integer;
      Recursive : Boolean := True);

   --  Returns the peer ID of the multiplayer authority for this node. See Set_Multiplayer_Authority.
   function Get_Multiplayer_Authority (Self : Godot.Node.Node) return Integer;

   --  Returns true if the local system is the multiplayer authority of this node.
   function Is_Multiplayer_Authority (Self : Godot.Node.Node) return Boolean;

   --  The MultiplayerAPI instance associated with this node. See SceneTree.Get_Multiplayer.
   --  Note: Renaming the node, or moving it in the tree, will not move the MultiplayerAPI to the new path, you
   --  will have to update this manually.
   function Get_Multiplayer (Self : Godot.Node.Node) return Godot.MultiplayerAPI.MultiplayerAPI'Class;

   --  Changes the RPC configuration for the given Method. Config should either be null to disable the feature
   --  (as by default), or a Dictionary containing the following entries:
   --  - rpc_mode: see MultiplayerAPI.RPCMode;
   --  - transfer_mode: see MultiplayerPeer.TransferMode;
   --  - call_local: if true, the method will also be called locally;
   --  - channel: an int representing the channel to send the RPC on.
   --  Note: In GDScript, this method corresponds to the @GDScript.@rpc annotation, with various parameters
   --  passed (@rpc(any), @rpc(authority)...). See also the high-level multiplayer
   --  ($DOCS_URL/tutorials/networking/high_level_multiplayer.html) tutorial.
   procedure Rpc_Config
     (Self   : Godot.Node.Node;
      Method : Godot.StringName;
      Config : Godot.Variant);

   --  Returns a Dictionary mapping method names to their RPC configuration defined for this node using
   --  Rpc_Config.
   --  Note: This method only returns the RPC configuration assigned via Rpc_Config. See Script.Get_Rpc_Config to
   --  retrieve the RPCs defined by the Script.
   function Get_Node_Rpc_Config (Self : Godot.Node.Node) return Godot.Variant;

   --  An optional description to the node. It will be displayed as a tooltip when hovering over the node in the
   --  editor's Scene dock.
   procedure Set_Editor_Description (Self : Godot.Node.Node; Editor_Description : Godot.GString);

   --  An optional description to the node. It will be displayed as a tooltip when hovering over the node in the
   --  editor's Scene dock.
   function Get_Editor_Description (Self : Godot.Node.Node) return Godot.GString;

   --  If true, the node can be accessed from any node sharing the same owner or from the owner itself, with
   --  special %Name syntax in Get_Node.
   --  Note: If another node with the same owner shares the same name as this node, the other node will no longer
   --  be accessible as unique.
   procedure Set_Unique_Name_In_Owner (Self : Godot.Node.Node; Enable : Boolean);

   --  If true, the node can be accessed from any node sharing the same owner or from the owner itself, with
   --  special %Name syntax in Get_Node.
   --  Note: If another node with the same owner shares the same name as this node, the other node will no longer
   --  be accessible as unique.
   function Is_Unique_Name_In_Owner (Self : Godot.Node.Node) return Boolean;

   --  Translates a Message, using the translation catalogs configured in the Project Settings. Further Context
   --  can be specified to help with the translation. Note that most Control nodes automatically translate their
   --  strings, so this method is mostly useful for formatted strings or custom drawn text.
   --  This method works the same as Object.Tr, with the addition of respecting the auto_translate_mode state.
   --  If Object.Can_Translate_Messages is false, or no translation is available, this method returns the Message
   --  without changes. See Object.Set_Message_Translation.
   --  For detailed examples, see Internationalizing games
   --  ($DOCS_URL/tutorials/i18n/internationalizing_games.html).
   function Atr
     (Self    : Godot.Node.Node;
      Message : Godot.GString;
      Context : Godot.StringName := "") return Godot.GString;

   --  Translates a Message or Plural_Message, using the translation catalogs configured in the Project Settings.
   --  Further Context can be specified to help with the translation.
   --  This method works the same as Object.Tr_N, with the addition of respecting the auto_translate_mode state.
   --  If Object.Can_Translate_Messages is false, or no translation is available, this method returns Message or
   --  Plural_Message, without changes. See Object.Set_Message_Translation.
   --  The N is the number, or amount, of the message's subject. It is used by the translation system to fetch
   --  the correct plural form for the current language.
   --  For detailed examples, see Localization using gettext
   --  ($DOCS_URL/tutorials/i18n/localization_using_gettext.html).
   --  Note: Negative and float numbers may not properly apply to some countable subjects. It's recommended to
   --  handle these cases with Atr.
   function Atr_N
     (Self           : Godot.Node.Node;
      Message        : Godot.GString;
      Plural_Message : Godot.StringName;
      N              : Integer;
      Context        : Godot.StringName := "") return Godot.GString;

   --  Sends a remote procedure call request for the given Method to peers on the network (and locally), sending
   --  additional arguments to the method called by the RPC. The call request will only be received by nodes with
   --  the same NodePath, including the exact same name. Behavior depends on the RPC configuration for the given
   --  Method (see Rpc_Config and @GDScript.@rpc). By default, methods are not exposed to RPCs.
   --  May return OK if the call is successful, ERR_INVALID_PARAMETER if the arguments passed in the Method do
   --  not match, ERR_UNCONFIGURED if the node's multiplayer cannot be fetched (such as when the node is not
   --  inside the tree), ERR_CONNECTION_ERROR if multiplayer's connection is not available.
   --  Note: You can only safely use RPCs on clients after you received the MultiplayerAPI.connected_to_server
   --  signal from the MultiplayerAPI. You also need to keep track of the connection state, either by the
   --  MultiplayerAPI signals like MultiplayerAPI.server_disconnected or by checking
   --  (get_multiplayer().peer.get_connection_status() == CONNECTION_CONNECTED).
   function Rpc
     (Self      : Godot.Node.Node;
      Method    : Godot.StringName;
      Arguments : Godot.Variant_Array := Godot.NO_VARIANTS) return Godot.Global_Scope.Error;

   --  Rpc, raising Godot_Error unless the result is OK.
   procedure Rpc
     (Self      : Godot.Node.Node;
      Method    : Godot.StringName;
      Arguments : Godot.Variant_Array := Godot.NO_VARIANTS);

   --  Sends a Rpc to a specific peer identified by Peer_Id (see MultiplayerPeer.Set_Target_Peer).
   --  May return OK if the call is successful, ERR_INVALID_PARAMETER if the arguments passed in the Method do
   --  not match, ERR_UNCONFIGURED if the node's multiplayer cannot be fetched (such as when the node is not
   --  inside the tree), ERR_CONNECTION_ERROR if multiplayer's connection is not available.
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

   --  Refreshes the warnings displayed for this node in the Scene dock. Use Get_Configuration_Warnings to
   --  customize the warning messages to display.
   procedure Update_Configuration_Warnings (Self : Godot.Node.Node);

   --  This function is similar to Object.Call_Deferred except that the call will take place when the node thread
   --  group is processed. If the node thread group processes in sub-threads, then the call will be done on that
   --  thread, right before NOTIFICATION_PROCESS or NOTIFICATION_PHYSICS_PROCESS, the Process or Physics_Process
   --  or their internal versions are called.
   function Call_Deferred_Thread_Group
     (Self      : Godot.Node.Node;
      Method    : Godot.StringName;
      Arguments : Godot.Variant_Array := Godot.NO_VARIANTS) return Godot.Variant;

   --  Similar to Call_Deferred_Thread_Group, but for setting properties.
   procedure Set_Deferred_Thread_Group
     (Self     : Godot.Node.Node;
      Property : Godot.StringName;
      Value    : Godot.Variant);

   --  Similar to Call_Deferred_Thread_Group, but for notifications.
   procedure Notify_Deferred_Thread_Group (Self : Godot.Node.Node; What : Integer);

   --  This function ensures that the calling of this function will succeed, no matter whether it's being done
   --  from a thread or not. If called from a thread that is not allowed to call the function, the call will
   --  become deferred. Otherwise, the call will go through directly.
   function Call_Thread_Safe
     (Self      : Godot.Node.Node;
      Method    : Godot.StringName;
      Arguments : Godot.Variant_Array := Godot.NO_VARIANTS) return Godot.Variant;

   --  Similar to Call_Thread_Safe, but for setting properties.
   procedure Set_Thread_Safe
     (Self     : Godot.Node.Node;
      Property : Godot.StringName;
      Value    : Godot.Variant);

   --  Similar to Call_Thread_Safe, but for notifications.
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
      --  Called on each idle frame, prior to rendering, and after physics ticks have been processed.
      --  Delta_Value is the time between frames in seconds.
      --  It is only called if processing is enabled for this Node, which is done automatically if this method
      --  is overridden, and can be toggled with Set_Process.
      --  Processing happens in order of process_priority, lower priority values are called first. Nodes with
      --  the same priority are processed in tree order, or top to bottom as seen in the editor (also known as
      --  pre-order traversal).
      --  Corresponds to the NOTIFICATION_PROCESS notification in Object.Notification.
      --  Note: This method is only called if the node is present in the scene tree (i.e. if it's not an
      --  orphan).
      --  Note: When the engine is struggling and the frame rate is lowered, Delta_Value will increase. When
      --  Delta_Value is increased, it's capped at a maximum of Engine.time_scale *
      --  Engine.max_physics_steps_per_frame / Engine.physics_ticks_per_second. As a result, accumulated
      --  Delta_Value may not represent real world time.
      --  Note: When --fixed-fps is enabled or the engine is running in Movie Maker mode (see MovieWriter),
      --  process Delta_Value will always be the same for every frame, regardless of how much time the frame
      --  took to render.
      --  Note: Frame delta may be post-processed by OS.delta_smoothing if this is enabled for the project.
      Process :
        access procedure
          (Self        : in out Extended;
           Delta_Value : Long_Float) := null;
      --  Called once on each physics tick, and allows Nodes to synchronize their logic with physics ticks.
      --  Delta_Value is the logical time between physics ticks in seconds and is equal to Engine.time_scale /
      --  Engine.physics_ticks_per_second.
      --  It is only called if physics processing is enabled for this Node, which is done automatically if
      --  this method is overridden, and can be toggled with Set_Physics_Process.
      --  Processing happens in order of process_physics_priority, lower priority values are called first.
      --  Nodes with the same priority are processed in tree order, or top to bottom as seen in the editor
      --  (also known as pre-order traversal).
      --  Corresponds to the NOTIFICATION_PHYSICS_PROCESS notification in Object.Notification.
      --  Note: This method is only called if the node is present in the scene tree (i.e. if it's not an
      --  orphan).
      --  Note: Accumulated Delta_Value may diverge from real world seconds.
      Physics_Process :
        access procedure
          (Self        : in out Extended;
           Delta_Value : Long_Float) := null;
      --  Called when the node enters the SceneTree (e.g. upon instantiating, scene changing, or after calling
      --  Add_Child in a script). If the node has children, its Enter_Tree callback will be called first, and
      --  then that of the children.
      --  Corresponds to the NOTIFICATION_ENTER_TREE notification in Object.Notification.
      Enter_Tree :
        access procedure
          (Self : in out Extended) := null;
      --  Called when the node is about to leave the SceneTree (e.g. upon freeing, scene changing, or after
      --  calling Remove_Child in a script). If the node has children, its Exit_Tree callback will be called
      --  last, after all its children have left the tree.
      --  Corresponds to the NOTIFICATION_EXIT_TREE notification in Object.Notification and signal
      --  tree_exiting. To get notified when the node has already left the active tree, connect to the
      --  tree_exited.
      Exit_Tree :
        access procedure
          (Self : in out Extended) := null;
      --  Called when the node is "ready", i.e. when both the node and its children have entered the scene
      --  tree. If the node has children, their Ready callbacks get triggered first, and the parent node will
      --  receive the ready notification afterwards.
      --  Corresponds to the NOTIFICATION_READY notification in Object.Notification. See also the @onready
      --  annotation for variables.
      --  Usually used for initialization. For even earlier initialization, Object.Init may be used. See also
      --  Enter_Tree.
      --  Note: This method may be called only once for each node. After removing a node from the scene tree
      --  and adding it again, Ready will not be called a second time. This can be bypassed by requesting
      --  another call with Request_Ready, which may be called anywhere before adding the node again.
      Ready :
        access procedure
          (Self : in out Extended) := null;
      --  The elements in the array returned from this method are displayed as warnings in the Scene dock if
      --  the script that overrides it is a tool script.
      --  Returning an empty array produces no warnings.
      --  Call Update_Configuration_Warnings when the warnings need to be updated for this node.
      --
      --    @export var energy = 0:
      --        set(value):
      --            energy = value
      --            update_configuration_warnings()
      --
      --    func _get_configuration_warnings():
      --        if energy < 0:
      --            return ["Energy must be 0 or greater."]
      --        else:
      --            return []
      Get_Configuration_Warnings :
        access function
          (Self : in out Extended)
          return Godot.PackedStringArray := null;
      --  The elements in the array returned from this method are displayed as warnings in the Scene dock if
      --  the script that overrides it is a tool script, and accessibility warnings are enabled in the editor
      --  settings.
      --  Returning an empty array produces no warnings.
      Get_Accessibility_Configuration_Warnings :
        access function
          (Self : in out Extended)
          return Godot.PackedStringArray := null;
      --  Called when there is an input event. The input event propagates up through the node tree until a
      --  node consumes it.
      --  It is only called if input processing is enabled, which is done automatically if this method is
      --  overridden, and can be toggled with Set_Process_Input.
      --  To consume the input event and stop it propagating further to other nodes,
      --  Viewport.Set_Input_As_Handled can be called.
      --  For gameplay input, Unhandled_Input and Unhandled_Key_Input are usually a better fit as they allow
      --  the GUI to intercept the events first.
      --  Note: This method is only called if the node is present in the scene tree (i.e. if it's not an
      --  orphan).
      Input :
        access procedure
          (Self  : in out Extended;
           Event : Godot.InputEvent.InputEvent'Class) := null;
      --  Called when an InputEventKey, InputEventShortcut, or InputEventJoypadButton hasn't been consumed by
      --  Input or any GUI Control item. It is called before Unhandled_Key_Input and Unhandled_Input. The
      --  input event propagates up through the node tree until a node consumes it.
      --  It is only called if shortcut processing is enabled, which is done automatically if this method is
      --  overridden, and can be toggled with Set_Process_Shortcut_Input.
      --  To consume the input event and stop it propagating further to other nodes,
      --  Viewport.Set_Input_As_Handled can be called.
      --  This method can be used to handle shortcuts. For generic GUI events, use Input instead. Gameplay
      --  events should usually be handled with either Unhandled_Input or Unhandled_Key_Input.
      --  Note: This method is only called if the node is present in the scene tree (i.e. if it's not orphan).
      Shortcut_Input :
        access procedure
          (Self  : in out Extended;
           Event : Godot.InputEvent.InputEvent'Class) := null;
      --  Called when an InputEvent hasn't been consumed by Input or any GUI Control item. It is called after
      --  Shortcut_Input and after Unhandled_Key_Input. The input event propagates up through the node tree
      --  until a node consumes it.
      --  It is only called if unhandled input processing is enabled, which is done automatically if this
      --  method is overridden, and can be toggled with Set_Process_Unhandled_Input.
      --  To consume the input event and stop it propagating further to other nodes,
      --  Viewport.Set_Input_As_Handled can be called.
      --  For gameplay input, this method is usually a better fit than Input, as GUI events need a higher
      --  priority. For keyboard shortcuts, consider using Shortcut_Input instead, as it is called before this
      --  method. Finally, to handle keyboard events, consider using Unhandled_Key_Input for performance
      --  reasons.
      --  Note: This method is only called if the node is present in the scene tree (i.e. if it's not an
      --  orphan).
      Unhandled_Input :
        access procedure
          (Self  : in out Extended;
           Event : Godot.InputEvent.InputEvent'Class) := null;
      --  Called when an InputEventKey hasn't been consumed by Input or any GUI Control item. It is called
      --  after Shortcut_Input but before Unhandled_Input. The input event propagates up through the node tree
      --  until a node consumes it.
      --  It is only called if unhandled key input processing is enabled, which is done automatically if this
      --  method is overridden, and can be toggled with Set_Process_Unhandled_Key_Input.
      --  To consume the input event and stop it propagating further to other nodes,
      --  Viewport.Set_Input_As_Handled can be called.
      --  This method can be used to handle Unicode character input with Alt, Alt + Ctrl, and Alt + Shift
      --  modifiers, after shortcuts were handled.
      --  For gameplay input, this and Unhandled_Input are usually a better fit than Input, as GUI events
      --  should be handled first. This method also performs better than Unhandled_Input, since unrelated
      --  events such as InputEventMouseMotion are automatically filtered. For shortcuts, consider using
      --  Shortcut_Input instead.
      --  Note: This method is only called if the node is present in the scene tree (i.e. if it's not an
      --  orphan).
      Unhandled_Key_Input :
        access procedure
          (Self  : in out Extended;
           Event : Godot.InputEvent.InputEvent'Class) := null;
      --  Called during accessibility information updates to determine the currently focused sub-element,
      --  should return a sub-element RID or the value returned by Get_Accessibility_Element.
      Get_Focused_Accessibility_Element :
        access function
          (Self : in out Extended)
          return Godot.RID := null;
   package Extension is

      package Shared is new Godot.Classes
        (Extended, Name, "Node", Runs_In_Editor, Notification, Is_Abstract, Is_Virtual, Icon, Image,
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

end Godot.Node;
