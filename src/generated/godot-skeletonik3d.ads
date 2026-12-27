--  GENERATED from extension_api.json by tools/generate.py. DO NOT EDIT.
--  Regenerate with: make generate

with Godot.Callables;
with Godot.Classes;
with Godot.Global_Scope;
with Godot.Properties;
with Godot.Signals;
with Godot.SkeletonModifier3D;
limited with Godot.InputEvent;
limited with Godot.Skeleton3D;

package Godot.SkeletonIK3D is

   --  A node used to rotate all bones of a Skeleton3D bone chain a way that places the end bone at a desired 3D
   --  position.
   --
   --  SkeletonIK3D is used to rotate all bones of a Skeleton3D bone chain a way that places the end bone at a
   --  desired 3D position. A typical scenario for IK in games is to place a character's feet on the ground or a
   --  character's hands on a currently held object. SkeletonIK uses FabrikInverseKinematic internally to solve
   --  the bone chain and applies the results to the Skeleton3D bones_global_pose_override property for all
   --  affected bones in the chain. If fully applied, this overwrites any bone transform from Animations or bone
   --  custom poses set by users. The applied amount can be controlled with the SkeletonModifier3D.influence
   --  property.
   --
   --    # Apply IK effect automatically on every new frame (not the current)
   --    skeleton_ik_node.start()
   --
   --    # Apply IK effect only on the current frame
   --    skeleton_ik_node.start(true)
   --
   --    # Stop IK effect and reset bones_global_pose_override on Skeleton
   --    skeleton_ik_node.stop()
   --
   --    # Apply full IK effect
   --    skeleton_ik_node.set_influence(1.0)
   --
   --    # Apply half IK effect
   --    skeleton_ik_node.set_influence(0.5)
   --
   --    # Apply zero IK effect (a value at or below 0.01 also removes bones_global_pose_override on Skeleton)
   --    skeleton_ik_node.set_influence(0.0)
   type SkeletonIK3D is new Godot.SkeletonModifier3D.SkeletonModifier3D with null record;

   --  A new SkeletonIK3D, like SkeletonIK3D.new () in GDScript.
   function Create return SkeletonIK3D'Class;

   --  The name of the current root bone, the first bone in the IK chain.
   procedure Set_Root_Bone (Self : Godot.SkeletonIK3D.SkeletonIK3D; Root_Bone : Godot.StringName);

   --  The name of the current root bone, the first bone in the IK chain.
   function Get_Root_Bone (Self : Godot.SkeletonIK3D.SkeletonIK3D) return Godot.StringName;

   --  The name of the current tip bone, the last bone in the IK chain placed at the target transform (or
   --  target_node if defined).
   procedure Set_Tip_Bone (Self : Godot.SkeletonIK3D.SkeletonIK3D; Tip_Bone : Godot.StringName);

   --  The name of the current tip bone, the last bone in the IK chain placed at the target transform (or
   --  target_node if defined).
   function Get_Tip_Bone (Self : Godot.SkeletonIK3D.SkeletonIK3D) return Godot.StringName;

   --  The first target of the IK chain where the tip bone is placed and, if override_tip_basis is true, how the
   --  tip bone is rotated. If target_node points to a valid node, that node's transform is used instead and this
   --  property is ignored.
   procedure Set_Target_Transform (Self : Godot.SkeletonIK3D.SkeletonIK3D; Target : Godot.Transform3D);

   --  The first target of the IK chain where the tip bone is placed and, if override_tip_basis is true, how the
   --  tip bone is rotated. If target_node points to a valid node, that node's transform is used instead and this
   --  property is ignored.
   function Get_Target_Transform (Self : Godot.SkeletonIK3D.SkeletonIK3D) return Godot.Transform3D;

   --  Target node NodePath for the IK chain. If available, the node's current Transform3D is used instead of the
   --  target property.
   procedure Set_Target_Node (Self : Godot.SkeletonIK3D.SkeletonIK3D; Node : Godot.NodePath);

   --  Target node NodePath for the IK chain. If available, the node's current Transform3D is used instead of the
   --  target property.
   function Get_Target_Node (Self : Godot.SkeletonIK3D.SkeletonIK3D) return Godot.NodePath;

   --  If true overwrites the rotation of the tip bone with the rotation of the target (or target_node if
   --  defined).
   procedure Set_Override_Tip_Basis (Self : Godot.SkeletonIK3D.SkeletonIK3D; Override : Boolean);

   --  If true overwrites the rotation of the tip bone with the rotation of the target (or target_node if
   --  defined).
   function Is_Override_Tip_Basis (Self : Godot.SkeletonIK3D.SkeletonIK3D) return Boolean;

   --  If true, instructs the IK solver to consider the secondary magnet target (pole target) when calculating
   --  the bone chain. Use the magnet position (pole target) to control the bending of the IK chain.
   procedure Set_Use_Magnet (Self : Godot.SkeletonIK3D.SkeletonIK3D; Use_Value : Boolean);

   --  If true, instructs the IK solver to consider the secondary magnet target (pole target) when calculating
   --  the bone chain. Use the magnet position (pole target) to control the bending of the IK chain.
   function Is_Using_Magnet (Self : Godot.SkeletonIK3D.SkeletonIK3D) return Boolean;

   --  Secondary target position (first is target property or target_node) for the IK chain. Use magnet position
   --  (pole target) to control the bending of the IK chain. Only works if the bone chain has more than 2 bones.
   --  The middle chain bone position will be linearly interpolated with the magnet position.
   procedure Set_Magnet_Position (Self : Godot.SkeletonIK3D.SkeletonIK3D; Local_Position : Godot.Vector3);

   --  Secondary target position (first is target property or target_node) for the IK chain. Use magnet position
   --  (pole target) to control the bending of the IK chain. Only works if the bone chain has more than 2 bones.
   --  The middle chain bone position will be linearly interpolated with the magnet position.
   function Get_Magnet_Position (Self : Godot.SkeletonIK3D.SkeletonIK3D) return Godot.Vector3;

   --  Returns the parent Skeleton3D node that was present when SkeletonIK entered the scene tree. Returns null
   --  if the parent node was not a Skeleton3D node when SkeletonIK3D entered the scene tree.
   function Get_Parent_Skeleton (Self : Godot.SkeletonIK3D.SkeletonIK3D) return Godot.Skeleton3D.Skeleton3D'Class;

   --  Returns true if SkeletonIK is applying IK effects on continues frames to the Skeleton3D bones. Returns
   --  false if SkeletonIK is stopped or Start was used with the one_time parameter set to true.
   function Is_Running (Self : Godot.SkeletonIK3D.SkeletonIK3D) return Boolean;

   --  The minimum distance between bone and goal target. If the distance is below this value, the IK solver
   --  stops further iterations.
   procedure Set_Min_Distance (Self : Godot.SkeletonIK3D.SkeletonIK3D; Min_Distance : Float);

   --  The minimum distance between bone and goal target. If the distance is below this value, the IK solver
   --  stops further iterations.
   function Get_Min_Distance (Self : Godot.SkeletonIK3D.SkeletonIK3D) return Float;

   --  Number of iteration loops used by the IK solver to produce more accurate (and elegant) bone chain results.
   procedure Set_Max_Iterations (Self : Godot.SkeletonIK3D.SkeletonIK3D; Iterations : Integer);

   --  Number of iteration loops used by the IK solver to produce more accurate (and elegant) bone chain results.
   function Get_Max_Iterations (Self : Godot.SkeletonIK3D.SkeletonIK3D) return Integer;

   --  Starts applying IK effects on each frame to the Skeleton3D bones but will only take effect starting on the
   --  next frame. If One_Time is true, this will take effect immediately but also reset on the next frame.
   procedure Start (Self : Godot.SkeletonIK3D.SkeletonIK3D; One_Time : Boolean := False);

   --  Stops applying IK effects on each frame to the Skeleton3D bones and also calls
   --  Skeleton3D.Clear_Bones_Global_Pose_Override to remove existing overrides on all bones.
   procedure Stop (Self : Godot.SkeletonIK3D.SkeletonIK3D);

   --  Interpolation value for how much the IK results are applied to the current skeleton bone chain. A value of
   --  1.0 will overwrite all skeleton bone transforms completely while a value of 0.0 will visually disable the
   --  SkeletonIK.
   procedure Set_Interpolation (Self : Godot.SkeletonIK3D.SkeletonIK3D; Interpolation : Float);

   --  Interpolation value for how much the IK results are applied to the current skeleton bone chain. A value of
   --  1.0 will overwrite all skeleton bone transforms completely while a value of 0.0 will visually disable the
   --  SkeletonIK.
   function Get_Interpolation (Self : Godot.SkeletonIK3D.SkeletonIK3D) return Float;

   --  Make Extended, an Ada type derived from SkeletonIK3D, a new Godot class named Name. Give the procedures
   --  that override Godot's virtual methods (Ready => My_Ready'Access...); leave out the others. Instantiate at
   --  library level, and call Register when your library initializes at the Scene level (on the main thread).
   --  Runs_In_Editor: run the class's code in the editor too, as GDScript's @tool does.
   generic
      type Extended is new Godot.SkeletonIK3D.SkeletonIK3D with private;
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
        (Extended, Name, "SkeletonIK3D", Runs_In_Editor, Notification, Is_Abstract, Is_Virtual, Icon, Image,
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

end Godot.SkeletonIK3D;
