--  GENERATED from extension_api.json by tools/generate.py. DO NOT EDIT.
--  Regenerate with: make generate

with Godot.Callables;
with Godot.ChainIK3D;
with Godot.Classes;
with Godot.Global_Scope;
with Godot.Properties;
with Godot.Signals;
with Godot.SkeletonModifier3D;
limited with Godot.InputEvent;
limited with Godot.JointLimitation3D;
limited with Godot.Skeleton3D;

package Godot.IterateIK3D is

   --  A SkeletonModifier3D to approach the goal by repeating small rotations.
   --
   --  Base class of SkeletonModifier3D to approach the goal by repeating small rotations.
   --  Each bone chain (setting) has one effector, which is processed in order of the setting list. You can set
   --  some limitations for each joint.
   --  Note: All the methods in this class take an index parameter. This parameter specifies which setting list
   --  entry to return if the IK has multiple entries (e.g. settings/<index>/target_node).
   --  Note: When Set_Joint_Rotation_Axis or Set_Joint_Limitation is set, the IK tip may not reach the target.
   --  This occurs because IK calculates the path through iterations, and in some cases, it may hit a limit
   --  during the process and fail to resolve. In some cases, this can be resolved by splitting the IK into
   --  several SkeletonModifier3Ds and setting the iteration order manually.
   type IterateIK3D is new Godot.ChainIK3D.ChainIK3D with null record;

   --  The number of iteration loops used by the IK solver to produce more accurate results.
   procedure Set_Max_Iterations (Self : Godot.IterateIK3D.IterateIK3D; Max_Iterations : Integer);

   --  The number of iteration loops used by the IK solver to produce more accurate results.
   function Get_Max_Iterations (Self : Godot.IterateIK3D.IterateIK3D) return Integer;

   --  The minimum distance between the end bone and the target. If the distance is below this value, the IK
   --  solver stops any further iterations.
   procedure Set_Min_Distance (Self : Godot.IterateIK3D.IterateIK3D; Min_Distance : Long_Float);

   --  The minimum distance between the end bone and the target. If the distance is below this value, the IK
   --  solver stops any further iterations.
   function Get_Min_Distance (Self : Godot.IterateIK3D.IterateIK3D) return Long_Float;

   --  The maximum amount each bone can rotate in a single iteration.
   --  Note: This limitation is applied during each iteration. For example, if max_iterations is 4 and
   --  angular_delta_limit is 5 degrees, the maximum rotation possible in a single frame is 20 degrees.
   procedure Set_Angular_Delta_Limit (Self : Godot.IterateIK3D.IterateIK3D; Angular_Delta_Limit : Long_Float);

   --  The maximum amount each bone can rotate in a single iteration.
   --  Note: This limitation is applied during each iteration. For example, if max_iterations is 4 and
   --  angular_delta_limit is 5 degrees, the maximum rotation possible in a single frame is 20 degrees.
   function Get_Angular_Delta_Limit (Self : Godot.IterateIK3D.IterateIK3D) return Long_Float;

   --  If false, the result is calculated from the previous frame's IterateIK3D result as the initial state.
   --  If true, the previous frame's IterateIK3D result is discarded. At this point, the new result is calculated
   --  from the bone pose excluding the IterateIK3D as the initial state. This means the result will be always
   --  equal as long as the target position and the previous bone pose are the same. However, if
   --  angular_delta_limit and max_iterations are set too small, the end bone of the chain will never reach the
   --  target.
   procedure Set_Deterministic (Self : Godot.IterateIK3D.IterateIK3D; Deterministic : Boolean);

   --  If false, the result is calculated from the previous frame's IterateIK3D result as the initial state.
   --  If true, the previous frame's IterateIK3D result is discarded. At this point, the new result is calculated
   --  from the bone pose excluding the IterateIK3D as the initial state. This means the result will be always
   --  equal as long as the target position and the previous bone pose are the same. However, if
   --  angular_delta_limit and max_iterations are set too small, the end bone of the chain will never reach the
   --  target.
   function Is_Deterministic (Self : Godot.IterateIK3D.IterateIK3D) return Boolean;

   --  Sets the target node that the end bone is trying to reach.
   procedure Set_Target_Node
     (Self        : Godot.IterateIK3D.IterateIK3D;
      Index       : Integer;
      Target_Node : Godot.NodePath);

   --  Returns the target node that the end bone is trying to reach.
   function Get_Target_Node (Self : Godot.IterateIK3D.IterateIK3D; Index : Integer) return Godot.NodePath;

   --  Sets the rotation axis at Joint in the bone chain's joint list.
   --  The axes are based on the reference pose's space, if Axis is SkeletonModifier3D.ROTATION_AXIS_CUSTOM, you
   --  can specify any axis.
   --  In here, the reference pose is the bone pose immediately before processing IK.
   --  Note: The rotation axis and the forward vector shouldn't be colinear to avoid unintended rotation since
   --  ChainIK3D does not factor in twisting forces.
   --  Note: Since IterateIK3D never modifies the twist, the twist is not fixed by Set_Joint_Rotation_Axis even
   --  if Is_Joint_Using_Rest_For_Limitation is true.
   procedure Set_Joint_Rotation_Axis
     (Self  : Godot.IterateIK3D.IterateIK3D;
      Index : Integer;
      Joint : Integer;
      Axis  : Godot.SkeletonModifier3D.RotationAxis);

   --  Returns the rotation axis at Joint in the bone chain's joint list.
   function Get_Joint_Rotation_Axis
     (Self  : Godot.IterateIK3D.IterateIK3D;
      Index : Integer;
      Joint : Integer) return Godot.SkeletonModifier3D.RotationAxis;

   --  Sets the rotation axis vector for the specified joint in the bone chain.
   --  This vector is normalized by an internal process and represents the axis around which the bone chain can
   --  rotate.
   --  If the vector length is 0, it is considered synonymous with SkeletonModifier3D.ROTATION_AXIS_ALL.
   procedure Set_Joint_Rotation_Axis_Vector
     (Self        : Godot.IterateIK3D.IterateIK3D;
      Index       : Integer;
      Joint       : Integer;
      Axis_Vector : Godot.Vector3);

   --  Returns the rotation axis vector for the specified joint in the bone chain. This vector represents the
   --  axis around which the joint can rotate. It is determined based on the rotation axis set for the joint.
   --  If Get_Joint_Rotation_Axis is SkeletonModifier3D.ROTATION_AXIS_ALL, this method returns Vector3(0, 0, 0).
   function Get_Joint_Rotation_Axis_Vector
     (Self  : Godot.IterateIK3D.IterateIK3D;
      Index : Integer;
      Joint : Integer) return Godot.Vector3;

   --  Sets the joint limitation at Joint in the bone chain's joint list.
   procedure Set_Joint_Limitation
     (Self       : Godot.IterateIK3D.IterateIK3D;
      Index      : Integer;
      Joint      : Integer;
      Limitation : Godot.JointLimitation3D.JointLimitation3D'Class);

   --  Returns the joint limitation at Joint in the bone chain's joint list.
   function Get_Joint_Limitation
     (Self  : Godot.IterateIK3D.IterateIK3D;
      Index : Integer;
      Joint : Integer) return Godot.JointLimitation3D.JointLimitation3D'Class;

   --  Sets the joint limitation right axis at Joint in the bone chain's joint list.
   procedure Set_Joint_Limitation_Right_Axis
     (Self      : Godot.IterateIK3D.IterateIK3D;
      Index     : Integer;
      Joint     : Integer;
      Direction : Godot.SkeletonModifier3D.SecondaryDirection);

   --  Returns the joint limitation right axis at Joint in the bone chain's joint list.
   function Get_Joint_Limitation_Right_Axis
     (Self  : Godot.IterateIK3D.IterateIK3D;
      Index : Integer;
      Joint : Integer) return Godot.SkeletonModifier3D.SecondaryDirection;

   --  Sets the optional joint limitation right axis vector at Joint in the bone chain's joint list.
   procedure Set_Joint_Limitation_Right_Axis_Vector
     (Self   : Godot.IterateIK3D.IterateIK3D;
      Index  : Integer;
      Joint  : Integer;
      Vector : Godot.Vector3);

   --  Returns the joint limitation right axis vector at Joint in the bone chain's joint list.
   --  If Get_Joint_Limitation_Right_Axis is SkeletonModifier3D.SECONDARY_DIRECTION_NONE, this method returns
   --  Vector3(0, 0, 0).
   function Get_Joint_Limitation_Right_Axis_Vector
     (Self  : Godot.IterateIK3D.IterateIK3D;
      Index : Integer;
      Joint : Integer) return Godot.Vector3;

   --  Sets the joint limitation rotation offset at Joint in the bone chain's joint list.
   --  Rotation is done in the local space which is constructed by the bone direction (in general parent to
   --  child) as the +Y axis and Get_Joint_Limitation_Right_Axis_Vector as the +X axis.
   --  If the +X and +Y axes are not orthogonal, the +X axis is implicitly modified to make it orthogonal.
   --  Also, if the length of Get_Joint_Limitation_Right_Axis_Vector is zero, the space is created by rotating
   --  the reference pose using the shortest arc that rotates the +Y axis of the reference pose to match the bone
   --  direction.
   --  In here, the reference pose is the bone pose immediately before processing IK.
   procedure Set_Joint_Limitation_Rotation_Offset
     (Self   : Godot.IterateIK3D.IterateIK3D;
      Index  : Integer;
      Joint  : Integer;
      Offset : Godot.Quaternion);

   --  Returns the joint limitation rotation offset at Joint in the bone chain's joint list.
   --  Rotation is done in the local space which is constructed by the bone direction (in general parent to
   --  child) as the +Y axis and Get_Joint_Limitation_Right_Axis_Vector as the +X axis.
   --  If the +X and +Y axes are not orthogonal, the +X axis is implicitly modified to make it orthogonal.
   --  Also, if the length of Get_Joint_Limitation_Right_Axis_Vector is zero, the space is created by rotating
   --  the reference pose using the shortest arc that rotates the +Y axis of the reference pose to match the bone
   --  direction.
   --  In here, the reference pose is the bone rest or bone pose immediately before processing IK depending on
   --  the Is_Joint_Using_Rest_For_Limitation.
   function Get_Joint_Limitation_Rotation_Offset
     (Self  : Godot.IterateIK3D.IterateIK3D;
      Index : Integer;
      Joint : Integer) return Godot.Quaternion;

   --  Sets whether the limitation and the rotation axis at Joint in the bone chain's joint list are applied
   --  based on the Skeleton3D.Get_Bone_Rest. See also Set_Joint_Rotation_Axis.
   --  Note: The limitation is applied to the rotation computed by this modifier. If the reference pose is
   --  rotated around the same axis, the limitation behaves as if it also limits the rotation of the reference
   --  pose. A rotation that this modifier does not change, such as the twist, is not limited.
   --  Note: The rendered gizmo's limitation shape will only respect the reference pose when this option is false
   --  and the modifier is active.
   procedure Set_Joint_Use_Rest_For_Limitation
     (Self    : Godot.IterateIK3D.IterateIK3D;
      Index   : Integer;
      Joint   : Integer;
      Enabled : Boolean);

   --  Returns whether the limitation at Joint in the bone chain's joint list is applied based on the
   --  Skeleton3D.Get_Bone_Rest.
   function Is_Joint_Using_Rest_For_Limitation
     (Self  : Godot.IterateIK3D.IterateIK3D;
      Index : Integer;
      Joint : Integer) return Boolean;

   --  Make Extended, an Ada type derived from IterateIK3D, a new Godot class named Name. Give the procedures
   --  that override Godot's virtual methods (Ready => My_Ready'Access...); leave out the others. Instantiate at
   --  library level, and call Register when your library initializes at the Scene level (on the main thread).
   --  Runs_In_Editor: run the class's code in the editor too, as GDScript's @tool does.
   generic
      type Extended is new Godot.IterateIK3D.IterateIK3D with private;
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
      --  Override this virtual method to implement a custom skeleton modifier. You should do things like get
      --  the Skeleton3D's current pose and apply the pose here. (Godot's _process_modification_with_delta; in
      --  full: Godot.SkeletonModifier3D.Extension)
      Process_Modification_With_Delta :
        access procedure
          (Self        : in out Extended;
           Delta_Value : Long_Float) := null;
      --  Override this virtual method to implement a custom skeleton modifier. You should do things like get
      --  the Skeleton3D's current pose and apply the pose here. (Godot's _process_modification; in full:
      --  Godot.SkeletonModifier3D.Extension)
      Process_Modification :
        access procedure
          (Self : in out Extended) := null;
      --  Called when the skeleton is changed. (Godot's _skeleton_changed; in full:
      --  Godot.SkeletonModifier3D.Extension)
      Skeleton_Changed :
        access procedure
          (Self         : in out Extended;
           Old_Skeleton : Godot.Skeleton3D.Skeleton3D'Class;
           New_Skeleton : Godot.Skeleton3D.Skeleton3D'Class) := null;
      --  Called when bone names and indices need to be validated, such as when entering the scene tree or
      --  changing skeleton. (Godot's _validate_bone_names; in full: Godot.SkeletonModifier3D.Extension)
      Validate_Bone_Names :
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
        (Extended, Name, "IterateIK3D", Runs_In_Editor, Notification, Is_Abstract, Is_Virtual, Icon, Image,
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

end Godot.IterateIK3D;
