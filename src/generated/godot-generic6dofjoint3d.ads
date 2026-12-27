--  GENERATED from extension_api.json by tools/generate.py. DO NOT EDIT.
--  Regenerate with: make generate

with Godot.Callables;
with Godot.Classes;
with Godot.Global_Scope;
with Godot.Joint3D;
with Godot.Properties;
with Godot.Signals;
limited with Godot.InputEvent;

package Godot.Generic6DOFJoint3D is

   --  A physics joint that allows for complex movement and rotation between two 3D physics bodies.
   --
   --  The Generic6DOFJoint3D (6 Degrees Of Freedom) joint allows for implementing custom types of joints by
   --  locking the rotation and translation of certain axes.
   --  The first 3 DOF represent the linear motion of the physics bodies and the last 3 DOF represent the angular
   --  motion of the physics bodies. Each axis can be either locked, or limited.
   type Generic6DOFJoint3D is new Godot.Joint3D.Joint3D with null record;

   type Param is
      --  The minimum difference between the pivot points' axes.
     (PARAM_LINEAR_LOWER_LIMIT,
      --  The maximum difference between the pivot points' axes.
      PARAM_LINEAR_UPPER_LIMIT,
      --  A factor applied to the movement across the axes. The lower, the slower the movement.
      PARAM_LINEAR_LIMIT_SOFTNESS,
      --  The amount of restitution on the axes' movement. The lower, the more momentum gets lost.
      PARAM_LINEAR_RESTITUTION,
      --  The amount of damping that happens at the linear motion across the axes.
      PARAM_LINEAR_DAMPING,
      --  The velocity the linear motor will try to reach.
      PARAM_LINEAR_MOTOR_TARGET_VELOCITY,
      --  The maximum force the linear motor will apply while trying to reach the velocity target.
      PARAM_LINEAR_MOTOR_FORCE_LIMIT,
      PARAM_LINEAR_SPRING_STIFFNESS,
      PARAM_LINEAR_SPRING_DAMPING,
      PARAM_LINEAR_SPRING_EQUILIBRIUM_POINT,
      --  The minimum rotation in negative direction to break loose and rotate around the axes.
      PARAM_ANGULAR_LOWER_LIMIT,
      --  The minimum rotation in positive direction to break loose and rotate around the axes.
      PARAM_ANGULAR_UPPER_LIMIT,
      --  The speed of all rotations across the axes.
      PARAM_ANGULAR_LIMIT_SOFTNESS,
      --  The amount of rotational damping across the axes. The lower, the more damping occurs.
      PARAM_ANGULAR_DAMPING,
      --  The amount of rotational restitution across the axes. The lower, the more restitution occurs.
      PARAM_ANGULAR_RESTITUTION,
      --  The maximum amount of force that can occur, when rotating around the axes.
      PARAM_ANGULAR_FORCE_LIMIT,
      --  When rotating across the axes, this error tolerance factor defines how much the correction gets
      --  slowed down. The lower, the slower.
      PARAM_ANGULAR_ERP,
      --  Target speed for the motor at the axes.
      PARAM_ANGULAR_MOTOR_TARGET_VELOCITY,
      --  Maximum acceleration for the motor at the axes.
      PARAM_ANGULAR_MOTOR_FORCE_LIMIT,
      PARAM_ANGULAR_SPRING_STIFFNESS,
      PARAM_ANGULAR_SPRING_DAMPING,
      PARAM_ANGULAR_SPRING_EQUILIBRIUM_POINT,
      --  The maximum force the joint can apply along this linear axis.
      --  Used by both the spring drive and the linear motor; supersedes PARAM_LINEAR_MOTOR_FORCE_LIMIT when
      --  set.
      --  Note: Only for Jolt backend. Other 3D physics backends may ignore this value.
      PARAM_LINEAR_DRIVE_FORCE_LIMIT,
      --  The maximum torque the joint can apply around this angular axis.
      --  Used by both the spring drive and the angular motor; supersedes PARAM_ANGULAR_MOTOR_FORCE_LIMIT when
      --  set.
      --  Note: Only for Jolt backend. Other 3D physics backends may ignore this value.
      PARAM_ANGULAR_DRIVE_TORQUE_LIMIT,
      --  Represents the size of the Param enum.
      PARAM_MAX);
   for Param use
     (PARAM_LINEAR_LOWER_LIMIT => 0,
      PARAM_LINEAR_UPPER_LIMIT => 1,
      PARAM_LINEAR_LIMIT_SOFTNESS => 2,
      PARAM_LINEAR_RESTITUTION => 3,
      PARAM_LINEAR_DAMPING => 4,
      PARAM_LINEAR_MOTOR_TARGET_VELOCITY => 5,
      PARAM_LINEAR_MOTOR_FORCE_LIMIT => 6,
      PARAM_LINEAR_SPRING_STIFFNESS => 7,
      PARAM_LINEAR_SPRING_DAMPING => 8,
      PARAM_LINEAR_SPRING_EQUILIBRIUM_POINT => 9,
      PARAM_ANGULAR_LOWER_LIMIT => 10,
      PARAM_ANGULAR_UPPER_LIMIT => 11,
      PARAM_ANGULAR_LIMIT_SOFTNESS => 12,
      PARAM_ANGULAR_DAMPING => 13,
      PARAM_ANGULAR_RESTITUTION => 14,
      PARAM_ANGULAR_FORCE_LIMIT => 15,
      PARAM_ANGULAR_ERP => 16,
      PARAM_ANGULAR_MOTOR_TARGET_VELOCITY => 17,
      PARAM_ANGULAR_MOTOR_FORCE_LIMIT => 18,
      PARAM_ANGULAR_SPRING_STIFFNESS => 19,
      PARAM_ANGULAR_SPRING_DAMPING => 20,
      PARAM_ANGULAR_SPRING_EQUILIBRIUM_POINT => 21,
      PARAM_LINEAR_DRIVE_FORCE_LIMIT => 22,
      PARAM_ANGULAR_DRIVE_TORQUE_LIMIT => 23,
      PARAM_MAX => 24);
   for Param'Size use 64;

   type Flag is
      --  If enabled, linear motion is possible within the given limits.
     (FLAG_ENABLE_LINEAR_LIMIT,
      --  If enabled, rotational motion is possible within the given limits.
      FLAG_ENABLE_ANGULAR_LIMIT,
      FLAG_ENABLE_ANGULAR_SPRING,
      FLAG_ENABLE_LINEAR_SPRING,
      --  If enabled, there is a rotational or angular motor across these axes.
      FLAG_ENABLE_ANGULAR_MOTOR,
      --  If enabled, there is a linear motor across these axes.
      FLAG_ENABLE_LINEAR_MOTOR,
      --  Represents the size of the Flag enum.
      FLAG_MAX);
   for Flag use
     (FLAG_ENABLE_LINEAR_LIMIT => 0,
      FLAG_ENABLE_ANGULAR_LIMIT => 1,
      FLAG_ENABLE_ANGULAR_SPRING => 2,
      FLAG_ENABLE_LINEAR_SPRING => 3,
      FLAG_ENABLE_ANGULAR_MOTOR => 4,
      FLAG_ENABLE_LINEAR_MOTOR => 5,
      FLAG_MAX => 6);
   for Flag'Size use 64;
   --  If enabled, there is a rotational or angular motor across these axes.
   FLAG_ENABLE_MOTOR : constant Flag := FLAG_ENABLE_ANGULAR_MOTOR;

   --  A new Generic6DOFJoint3D, like Generic6DOFJoint3D.new () in GDScript.
   function Create return Generic6DOFJoint3D'Class;

   procedure Set_Param_X
     (Self        : Godot.Generic6DOFJoint3D.Generic6DOFJoint3D;
      Param_Value : Godot.Generic6DOFJoint3D.Param;
      Value       : Float);

   function Get_Param_X
     (Self        : Godot.Generic6DOFJoint3D.Generic6DOFJoint3D;
      Param_Value : Godot.Generic6DOFJoint3D.Param) return Float;

   procedure Set_Param_Y
     (Self        : Godot.Generic6DOFJoint3D.Generic6DOFJoint3D;
      Param_Value : Godot.Generic6DOFJoint3D.Param;
      Value       : Float);

   function Get_Param_Y
     (Self        : Godot.Generic6DOFJoint3D.Generic6DOFJoint3D;
      Param_Value : Godot.Generic6DOFJoint3D.Param) return Float;

   procedure Set_Param_Z
     (Self        : Godot.Generic6DOFJoint3D.Generic6DOFJoint3D;
      Param_Value : Godot.Generic6DOFJoint3D.Param;
      Value       : Float);

   function Get_Param_Z
     (Self        : Godot.Generic6DOFJoint3D.Generic6DOFJoint3D;
      Param_Value : Godot.Generic6DOFJoint3D.Param) return Float;

   procedure Set_Flag_X
     (Self       : Godot.Generic6DOFJoint3D.Generic6DOFJoint3D;
      Flag_Value : Godot.Generic6DOFJoint3D.Flag;
      Value      : Boolean);

   function Get_Flag_X
     (Self       : Godot.Generic6DOFJoint3D.Generic6DOFJoint3D;
      Flag_Value : Godot.Generic6DOFJoint3D.Flag) return Boolean;

   procedure Set_Flag_Y
     (Self       : Godot.Generic6DOFJoint3D.Generic6DOFJoint3D;
      Flag_Value : Godot.Generic6DOFJoint3D.Flag;
      Value      : Boolean);

   function Get_Flag_Y
     (Self       : Godot.Generic6DOFJoint3D.Generic6DOFJoint3D;
      Flag_Value : Godot.Generic6DOFJoint3D.Flag) return Boolean;

   procedure Set_Flag_Z
     (Self       : Godot.Generic6DOFJoint3D.Generic6DOFJoint3D;
      Flag_Value : Godot.Generic6DOFJoint3D.Flag;
      Value      : Boolean);

   function Get_Flag_Z
     (Self       : Godot.Generic6DOFJoint3D.Generic6DOFJoint3D;
      Flag_Value : Godot.Generic6DOFJoint3D.Flag) return Boolean;

   --  Sets the target angular orientation as a body-space quaternion describing the desired orientation of body
   --  B relative to body A. Replaces any previously set target and supersedes
   --  PARAM_ANGULAR_SPRING_EQUILIBRIUM_POINT until Clear_Angular_Target_Rotation is called.
   --  Note: Only for Jolt backend. Other 3D physics backends may ignore this value.
   procedure Set_Angular_Target_Rotation
     (Self            : Godot.Generic6DOFJoint3D.Generic6DOFJoint3D;
      Target_Rotation : Godot.Quaternion);

   --  Returns the joint's current angular target as a body-space quaternion. If no explicit target was set via
   --  Set_Angular_Target_Rotation, the value is derived from PARAM_ANGULAR_SPRING_EQUILIBRIUM_POINT on backends
   --  that support it; other backends return the identity quaternion.
   function Get_Angular_Target_Rotation (Self : Godot.Generic6DOFJoint3D.Generic6DOFJoint3D) return Godot.Quaternion;

   --  Returns true if a quaternion angular target was explicitly set via Set_Angular_Target_Rotation and has not
   --  been cleared. Returns false when the joint is driven by PARAM_ANGULAR_SPRING_EQUILIBRIUM_POINT only.
   function Has_Target_Rotation (Self : Godot.Generic6DOFJoint3D.Generic6DOFJoint3D) return Boolean;

   --  Clears the quaternion angular target. After clearing, the joint is driven by
   --  PARAM_ANGULAR_SPRING_EQUILIBRIUM_POINT on each axis as configured.
   procedure Clear_Angular_Target_Rotation (Self : Godot.Generic6DOFJoint3D.Generic6DOFJoint3D);

   --  Make Extended, an Ada type derived from Generic6DOFJoint3D, a new Godot class named Name. Give the
   --  procedures that override Godot's virtual methods (Ready => My_Ready'Access...); leave out the others.
   --  Instantiate at library level, and call Register when your library initializes at the Scene level (on the
   --  main thread).
   --  Runs_In_Editor: run the class's code in the editor too, as GDScript's @tool does.
   generic
      type Extended is new Godot.Generic6DOFJoint3D.Generic6DOFJoint3D with private;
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
        (Extended, Name, "Generic6DOFJoint3D", Runs_In_Editor, Notification, Is_Abstract, Is_Virtual, Icon, Image,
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

end Godot.Generic6DOFJoint3D;
