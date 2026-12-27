--  GENERATED from extension_api.json by tools/generate.py. DO NOT EDIT.
--  Regenerate with: make generate

with Godot.Callables;
with Godot.Classes;
with Godot.Global_Scope;
with Godot.Node3D;
with Godot.Properties;
with Godot.Signals;
with Interfaces;
limited with Godot.InputEvent;
limited with Godot.Skin;
limited with Godot.SkinReference;

package Godot.Skeleton3D is

   --  A node containing a bone hierarchy, used to create a 3D skeletal animation.
   --
   --  Skeleton3D provides an interface for managing a hierarchy of bones, including pose, rest and animation
   --  (see Animation). It can also use ragdoll physics.
   --  The overall transform of a bone with respect to the skeleton is determined by bone pose. Bone rest defines
   --  the initial transform of the bone pose.
   --  Note that "global pose" below refers to the overall transform of the bone with respect to skeleton, so it
   --  is not the actual global/world transform of the bone.
   type Skeleton3D is new Godot.Node3D.Node3D with null record;

   --  Notification received when this skeleton's pose needs to be updated. In that case, this is called only
   --  once per frame in a deferred process.
   NOTIFICATION_UPDATE_SKELETON : constant := 50;

   type ModifierCallbackModeProcess is
      --  Set a flag to process modification during physics frames (see
      --  Node.NOTIFICATION_INTERNAL_PHYSICS_PROCESS).
     (MODIFIER_CALLBACK_MODE_PROCESS_PHYSICS,
      --  Set a flag to process modification during process frames (see Node.NOTIFICATION_INTERNAL_PROCESS).
      MODIFIER_CALLBACK_MODE_PROCESS_IDLE,
      --  Do not process modification. Use Advance to process the modification manually.
      MODIFIER_CALLBACK_MODE_PROCESS_MANUAL);
   for ModifierCallbackModeProcess use
     (MODIFIER_CALLBACK_MODE_PROCESS_PHYSICS => 0,
      MODIFIER_CALLBACK_MODE_PROCESS_IDLE => 1,
      MODIFIER_CALLBACK_MODE_PROCESS_MANUAL => 2);
   for ModifierCallbackModeProcess'Size use 64;

   --  A new Skeleton3D, like Skeleton3D.new () in GDScript.
   function Create return Skeleton3D'Class;

   --  Adds a new bone with the given name. Returns the new bone's index, or -1 if this method fails.
   --  Note: Bone names should be unique, non empty, and cannot include the : and / characters.
   function Add_Bone (Self : Godot.Skeleton3D.Skeleton3D; Name : Godot.GString) return Integer;

   --  Returns the bone index that matches Name as its name. Returns -1 if no bone with this name exists.
   function Find_Bone (Self : Godot.Skeleton3D.Skeleton3D; Name : Godot.GString) return Integer;

   --  Returns the name of the bone at index Bone_Idx.
   function Get_Bone_Name (Self : Godot.Skeleton3D.Skeleton3D; Bone_Idx : Integer) return Godot.GString;

   --  Sets the bone name, Name, for the bone at Bone_Idx.
   procedure Set_Bone_Name
     (Self     : Godot.Skeleton3D.Skeleton3D;
      Bone_Idx : Integer;
      Name     : Godot.GString);

   --  Returns the metadata with the given Key for the bone at index Bone_Idx.
   function Get_Bone_Meta
     (Self     : Godot.Skeleton3D.Skeleton3D;
      Bone_Idx : Integer;
      Key      : Godot.StringName) return Godot.Variant;

   --  Returns the list of all metadata keys for the bone at index Bone_Idx.
   --  Godot types: the result is Array[StringName].
   function Get_Bone_Meta_List (Self : Godot.Skeleton3D.Skeleton3D; Bone_Idx : Integer) return Godot.GArray;

   --  Returns true if the bone at index Bone_Idx has metadata with the given Key.
   function Has_Bone_Meta
     (Self     : Godot.Skeleton3D.Skeleton3D;
      Bone_Idx : Integer;
      Key      : Godot.StringName) return Boolean;

   --  Sets the metadata with the given Key to Value for the bone at index Bone_Idx.
   procedure Set_Bone_Meta
     (Self     : Godot.Skeleton3D.Skeleton3D;
      Bone_Idx : Integer;
      Key      : Godot.StringName;
      Value    : Godot.Variant);

   --  Returns all bone names concatenated with commas (,) as a single StringName.
   --  It is useful to set it as a hint for the enum property.
   function Get_Concatenated_Bone_Names (Self : Godot.Skeleton3D.Skeleton3D) return Godot.StringName;

   --  Returns the bone index which is the parent of the bone at Bone_Idx. If -1, then bone has no parent.
   --  Note: The parent bone returned will always be less than Bone_Idx.
   function Get_Bone_Parent (Self : Godot.Skeleton3D.Skeleton3D; Bone_Idx : Integer) return Integer;

   --  Sets the bone index Parent_Idx as the parent of the bone at Bone_Idx. If -1, then bone has no parent.
   --  Note: Parent_Idx must be less than Bone_Idx.
   procedure Set_Bone_Parent
     (Self       : Godot.Skeleton3D.Skeleton3D;
      Bone_Idx   : Integer;
      Parent_Idx : Integer);

   --  Returns the number of bones in the skeleton.
   function Get_Bone_Count (Self : Godot.Skeleton3D.Skeleton3D) return Integer;

   --  Returns the number of times the bone hierarchy has changed within this skeleton, including renames.
   --  The Skeleton version is not serialized: only use within a single instance of Skeleton3D.
   --  Use for invalidating caches in IK solvers and other nodes which process bones.
   function Get_Version (Self : Godot.Skeleton3D.Skeleton3D) return Interfaces.Unsigned_64;

   --  Unparents the bone at Bone_Idx and sets its rest position to that of its parent prior to being reset.
   procedure Unparent_Bone_And_Rest (Self : Godot.Skeleton3D.Skeleton3D; Bone_Idx : Integer);

   --  Returns an array containing the bone indexes of all the child node of the passed in bone, Bone_Idx.
   function Get_Bone_Children (Self : Godot.Skeleton3D.Skeleton3D; Bone_Idx : Integer) return Godot.PackedInt32Array;

   --  Returns an array with all of the bones that are parentless. Another way to look at this is that it returns
   --  the indexes of all the bones that are not dependent or modified by other bones in the Skeleton.
   function Get_Parentless_Bones (Self : Godot.Skeleton3D.Skeleton3D) return Godot.PackedInt32Array;

   --  Returns the rest transform for a bone Bone_Idx.
   function Get_Bone_Rest (Self : Godot.Skeleton3D.Skeleton3D; Bone_Idx : Integer) return Godot.Transform3D;

   --  Sets the rest transform for bone Bone_Idx.
   procedure Set_Bone_Rest
     (Self     : Godot.Skeleton3D.Skeleton3D;
      Bone_Idx : Integer;
      Rest     : Godot.Transform3D);

   --  Returns the global rest transform for Bone_Idx.
   function Get_Bone_Global_Rest (Self : Godot.Skeleton3D.Skeleton3D; Bone_Idx : Integer) return Godot.Transform3D;

   function Create_Skin_From_Rest_Transforms (Self : Godot.Skeleton3D.Skeleton3D) return Godot.Skin.Skin'Class;

   --  Binds the given Skin to the Skeleton.
   function Register_Skin
     (Self       : Godot.Skeleton3D.Skeleton3D;
      Skin_Value : Godot.Skin.Skin'Class) return Godot.SkinReference.SkinReference'Class;

   --  Returns all bones in the skeleton to their rest poses.
   procedure Localize_Rests (Self : Godot.Skeleton3D.Skeleton3D);

   --  Clear all the bones in this skeleton.
   procedure Clear_Bones (Self : Godot.Skeleton3D.Skeleton3D);

   --  Returns the pose transform of the specified bone.
   --  Note: This is the pose you set to the skeleton in the process, the final pose can get overridden by
   --  modifiers in the deferred process, if you want to access the final pose, use
   --  SkeletonModifier3D.modification_processed.
   function Get_Bone_Pose (Self : Godot.Skeleton3D.Skeleton3D; Bone_Idx : Integer) return Godot.Transform3D;

   --  Sets the pose transform, Pose, for the bone at Bone_Idx.
   procedure Set_Bone_Pose
     (Self     : Godot.Skeleton3D.Skeleton3D;
      Bone_Idx : Integer;
      Pose     : Godot.Transform3D);

   --  Sets the pose position of the bone at Bone_Idx to Position. Position is a Vector3 describing a position in
   --  the local coordinate space of the bone's parent, or of the Skeleton3D node if the bone has no parent.
   procedure Set_Bone_Pose_Position
     (Self     : Godot.Skeleton3D.Skeleton3D;
      Bone_Idx : Integer;
      Position : Godot.Vector3);

   --  Sets the pose rotation of the bone at Bone_Idx to Rotation. Rotation is a Quaternion describing a rotation
   --  in the bone's local coordinate space with respect to the rotation of any parent bones.
   procedure Set_Bone_Pose_Rotation
     (Self     : Godot.Skeleton3D.Skeleton3D;
      Bone_Idx : Integer;
      Rotation : Godot.Quaternion);

   --  Sets the pose scale of the bone at Bone_Idx to Scale.
   procedure Set_Bone_Pose_Scale
     (Self     : Godot.Skeleton3D.Skeleton3D;
      Bone_Idx : Integer;
      Scale    : Godot.Vector3);

   --  Returns the pose position of the bone at Bone_Idx. The returned Vector3 is in the local coordinate space
   --  of the bone's parent, or of the Skeleton3D node if the bone has no parent.
   function Get_Bone_Pose_Position (Self : Godot.Skeleton3D.Skeleton3D; Bone_Idx : Integer) return Godot.Vector3;

   --  Returns the pose rotation of the bone at Bone_Idx. The returned Quaternion is local to the bone with
   --  respect to the rotation of any parent bones.
   function Get_Bone_Pose_Rotation (Self : Godot.Skeleton3D.Skeleton3D; Bone_Idx : Integer) return Godot.Quaternion;

   --  Returns the pose scale of the bone at Bone_Idx.
   function Get_Bone_Pose_Scale (Self : Godot.Skeleton3D.Skeleton3D; Bone_Idx : Integer) return Godot.Vector3;

   --  Sets the skin scale of the bone at Bone_Idx to Skin_Scale. This scale does not affect bone children. This
   --  is useful for modifying the visual thickness of a skin.
   --  Even if the skin is visually deformed, neither scaling nor repositioning of the bones occurs. This means
   --  that you may need to adjust the origin of the child bone to synchronize its joint position with the
   --  scaling by using BoneSpaceAdjuster3D.
   --  Note: The skin scaling may corrupt the appearance of the gizmo for some SkeletonModifier classes, such as
   --  SpringBoneSimulator and IKModifier3D, which rely on bone lengths for skinning.
   procedure Set_Bone_Skin_Scale
     (Self       : Godot.Skeleton3D.Skeleton3D;
      Bone_Idx   : Integer;
      Skin_Scale : Godot.Vector3);

   --  Returns the skin scale of the bone at Bone_Idx.
   function Get_Bone_Skin_Scale (Self : Godot.Skeleton3D.Skeleton3D; Bone_Idx : Integer) return Godot.Vector3;

   --  Sets the bone pose to rest for Bone_Idx.
   procedure Reset_Bone_Pose
     (Self                  : Godot.Skeleton3D.Skeleton3D;
      Bone_Idx              : Integer;
      Reset_Bone_Skin_Scale : Boolean := False);

   --  Sets all bone poses to rests.
   procedure Reset_Bone_Poses (Self : Godot.Skeleton3D.Skeleton3D; Reset_Bone_Skin_Scale : Boolean := False);

   --  Returns whether the bone pose for the bone at Bone_Idx is enabled.
   function Is_Bone_Enabled (Self : Godot.Skeleton3D.Skeleton3D; Bone_Idx : Integer) return Boolean;

   --  Disables the pose for the bone at Bone_Idx if false, enables the bone pose if true.
   procedure Set_Bone_Enabled
     (Self     : Godot.Skeleton3D.Skeleton3D;
      Bone_Idx : Integer;
      Enabled  : Boolean := True);

   --  Returns the overall transform of the specified bone, with respect to the skeleton. Being relative to the
   --  skeleton frame, this is not the actual "global" transform of the bone.
   --  Note: This is the global pose you set to the skeleton in the process, the final global pose can get
   --  overridden by modifiers in the deferred process, if you want to access the final global pose, use
   --  SkeletonModifier3D.modification_processed.
   function Get_Bone_Global_Pose (Self : Godot.Skeleton3D.Skeleton3D; Bone_Idx : Integer) return Godot.Transform3D;

   --  Sets the global pose transform, Pose, for the bone at Bone_Idx.
   --  Note: If other bone poses have been changed, this method executes a dirty poses recalculation and will
   --  cause performance to deteriorate. If you know that multiple global poses will be applied, consider using
   --  Set_Bone_Pose with precalculation.
   procedure Set_Bone_Global_Pose
     (Self     : Godot.Skeleton3D.Skeleton3D;
      Bone_Idx : Integer;
      Pose     : Godot.Transform3D);

   --  Force updates the bone transforms/poses for all bones in the skeleton.
   procedure Force_Update_All_Bone_Transforms (Self : Godot.Skeleton3D.Skeleton3D);

   --  Force updates the bone transform for the bone at Bone_Idx and all of its children.
   procedure Force_Update_Bone_Child_Transform (Self : Godot.Skeleton3D.Skeleton3D; Bone_Idx : Integer);

   --  Multiplies the 3D position track animation.
   --  Note: Unless this value is 1.0, the key value in animation will not match the actual position value.
   procedure Set_Motion_Scale (Self : Godot.Skeleton3D.Skeleton3D; Motion_Scale : Float);

   --  Multiplies the 3D position track animation.
   --  Note: Unless this value is 1.0, the key value in animation will not match the actual position value.
   function Get_Motion_Scale (Self : Godot.Skeleton3D.Skeleton3D) return Float;

   --  If true, forces the bones in their default rest pose, regardless of their values. In the editor, this also
   --  prevents the bones from being edited.
   procedure Set_Show_Rest_Only (Self : Godot.Skeleton3D.Skeleton3D; Enabled : Boolean);

   --  If true, forces the bones in their default rest pose, regardless of their values. In the editor, this also
   --  prevents the bones from being edited.
   function Is_Show_Rest_Only (Self : Godot.Skeleton3D.Skeleton3D) return Boolean;

   --  Sets the processing timing for the Modifier.
   procedure Set_Modifier_Callback_Mode_Process
     (Self : Godot.Skeleton3D.Skeleton3D;
      Mode : Godot.Skeleton3D.ModifierCallbackModeProcess);

   --  Sets the processing timing for the Modifier.
   function Get_Modifier_Callback_Mode_Process
     (Self : Godot.Skeleton3D.Skeleton3D) return Godot.Skeleton3D.ModifierCallbackModeProcess;

   --  Manually advance the child SkeletonModifier3Ds by the specified time (in seconds).
   --  Note: The Delta_Value is temporarily accumulated in the Skeleton3D, and the deferred process uses the
   --  accumulated value to process the modification.
   procedure Advance (Self : Godot.Skeleton3D.Skeleton3D; Delta_Value : Long_Float);

   --  Removes the global pose override on all bones in the skeleton.
   procedure Clear_Bones_Global_Pose_Override (Self : Godot.Skeleton3D.Skeleton3D);

   --  Sets the global pose transform, Pose, for the bone at Bone_Idx.
   --  Amount is the interpolation strength that will be used when applying the pose, and Persistent determines
   --  if the applied pose will remain.
   --  Note: The pose transform needs to be a global pose! To convert a world transform from a Node3D to a global
   --  bone pose, multiply the Transform3D.Affine_Inverse of the node's Node3D.global_transform by the desired
   --  world transform.
   procedure Set_Bone_Global_Pose_Override
     (Self       : Godot.Skeleton3D.Skeleton3D;
      Bone_Idx   : Integer;
      Pose       : Godot.Transform3D;
      Amount     : Float;
      Persistent : Boolean := False);

   --  Returns the global pose override transform for Bone_Idx.
   function Get_Bone_Global_Pose_Override
     (Self     : Godot.Skeleton3D.Skeleton3D;
      Bone_Idx : Integer) return Godot.Transform3D;

   --  Returns the overall transform of the specified bone, with respect to the skeleton, but without any global
   --  pose overrides. Being relative to the skeleton frame, this is not the actual "global" transform of the
   --  bone.
   function Get_Bone_Global_Pose_No_Override
     (Self     : Godot.Skeleton3D.Skeleton3D;
      Bone_Idx : Integer) return Godot.Transform3D;

   --  If you follow the recommended workflow and explicitly have PhysicalBoneSimulator3D as a child of
   --  Skeleton3D, you can control whether it is affected by raycasting without running
   --  Physical_Bones_Start_Simulation, by its SkeletonModifier3D.active.
   --  However, for old (deprecated) configurations, Skeleton3D has an internal virtual PhysicalBoneSimulator3D
   --  for compatibility. This property controls the internal virtual PhysicalBoneSimulator3D's
   --  SkeletonModifier3D.active.
   procedure Set_Animate_Physical_Bones (Self : Godot.Skeleton3D.Skeleton3D; Enabled : Boolean);

   --  If you follow the recommended workflow and explicitly have PhysicalBoneSimulator3D as a child of
   --  Skeleton3D, you can control whether it is affected by raycasting without running
   --  Physical_Bones_Start_Simulation, by its SkeletonModifier3D.active.
   --  However, for old (deprecated) configurations, Skeleton3D has an internal virtual PhysicalBoneSimulator3D
   --  for compatibility. This property controls the internal virtual PhysicalBoneSimulator3D's
   --  SkeletonModifier3D.active.
   function Get_Animate_Physical_Bones (Self : Godot.Skeleton3D.Skeleton3D) return Boolean;

   --  Tells the PhysicalBone3D nodes in the Skeleton to stop simulating.
   procedure Physical_Bones_Stop_Simulation (Self : Godot.Skeleton3D.Skeleton3D);

   --  Tells the PhysicalBone3D nodes in the Skeleton to start simulating and reacting to the physics world.
   --  Optionally, a list of bone names can be passed-in, allowing only the passed-in bones to be simulated.
   --  Godot types: Bones is Array[StringName].
   procedure Physical_Bones_Start_Simulation
     (Self  : Godot.Skeleton3D.Skeleton3D;
      Bones : Godot.GArray := Godot.Empty);

   --  Adds a collision exception to the physical bone.
   --  Works just like the RigidBody3D node.
   procedure Physical_Bones_Add_Collision_Exception (Self : Godot.Skeleton3D.Skeleton3D; Exception_Value : Godot.RID);

   --  Removes a collision exception to the physical bone.
   --  Works just like the RigidBody3D node.
   procedure Physical_Bones_Remove_Collision_Exception
     (Self            : Godot.Skeleton3D.Skeleton3D;
      Exception_Value : Godot.RID);

   --  Make Extended, an Ada type derived from Skeleton3D, a new Godot class named Name. Give the procedures that
   --  override Godot's virtual methods (Ready => My_Ready'Access...); leave out the others. Instantiate at
   --  library level, and call Register when your library initializes at the Scene level (on the main thread).
   --  Runs_In_Editor: run the class's code in the editor too, as GDScript's @tool does.
   generic
      type Extended is new Godot.Skeleton3D.Skeleton3D with private;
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
        (Extended, Name, "Skeleton3D", Runs_In_Editor, Notification, Is_Abstract, Is_Virtual, Icon, Image,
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

end Godot.Skeleton3D;
