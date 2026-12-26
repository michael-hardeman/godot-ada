--  GENERATED from extension_api.json by tools/generate.py. DO NOT EDIT.
--  Regenerate with: make generate

with Godot.Joint3D;
limited with Godot.InputEvent;

package Godot.Generic6DOFJoint3D is

   type Generic6DOFJoint3D is new Godot.Joint3D.Joint3D with null record;

   type Param is
     (PARAM_LINEAR_LOWER_LIMIT,
      PARAM_LINEAR_UPPER_LIMIT,
      PARAM_LINEAR_LIMIT_SOFTNESS,
      PARAM_LINEAR_RESTITUTION,
      PARAM_LINEAR_DAMPING,
      PARAM_LINEAR_MOTOR_TARGET_VELOCITY,
      PARAM_LINEAR_MOTOR_FORCE_LIMIT,
      PARAM_LINEAR_SPRING_STIFFNESS,
      PARAM_LINEAR_SPRING_DAMPING,
      PARAM_LINEAR_SPRING_EQUILIBRIUM_POINT,
      PARAM_ANGULAR_LOWER_LIMIT,
      PARAM_ANGULAR_UPPER_LIMIT,
      PARAM_ANGULAR_LIMIT_SOFTNESS,
      PARAM_ANGULAR_DAMPING,
      PARAM_ANGULAR_RESTITUTION,
      PARAM_ANGULAR_FORCE_LIMIT,
      PARAM_ANGULAR_ERP,
      PARAM_ANGULAR_MOTOR_TARGET_VELOCITY,
      PARAM_ANGULAR_MOTOR_FORCE_LIMIT,
      PARAM_ANGULAR_SPRING_STIFFNESS,
      PARAM_ANGULAR_SPRING_DAMPING,
      PARAM_ANGULAR_SPRING_EQUILIBRIUM_POINT,
      PARAM_LINEAR_DRIVE_FORCE_LIMIT,
      PARAM_ANGULAR_DRIVE_TORQUE_LIMIT,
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
     (FLAG_ENABLE_LINEAR_LIMIT,
      FLAG_ENABLE_ANGULAR_LIMIT,
      FLAG_ENABLE_ANGULAR_SPRING,
      FLAG_ENABLE_LINEAR_SPRING,
      FLAG_ENABLE_ANGULAR_MOTOR,
      FLAG_ENABLE_LINEAR_MOTOR,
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

   procedure Set_Angular_Target_Rotation
     (Self            : Godot.Generic6DOFJoint3D.Generic6DOFJoint3D;
      Target_Rotation : Godot.Quaternion);

   function Get_Angular_Target_Rotation (Self : Godot.Generic6DOFJoint3D.Generic6DOFJoint3D) return Godot.Quaternion;

   function Has_Target_Rotation (Self : Godot.Generic6DOFJoint3D.Generic6DOFJoint3D) return Boolean;

   procedure Clear_Angular_Target_Rotation (Self : Godot.Generic6DOFJoint3D.Generic6DOFJoint3D);

   --  Make Extended, an Ada type derived from Generic6DOFJoint3D, a new Godot class named Name. Give the
   --  procedures that override Godot's virtual methods (Ready => My_Ready'Access...); leave out the others.
   --  Instantiate at library level, and call Register when your library initializes at the Scene level.
   --  Runs_In_Editor: run the class's code in the editor too, as GDScript's @tool does.
   generic
      type Extended is new Godot.Generic6DOFJoint3D.Generic6DOFJoint3D with private;
      Name : Standard.String;
      Runs_In_Editor : Boolean := False;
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

      --  The Ada object of Item, or null if Item is not an instance of this class.
      function Get (Item : Godot.Wrapper'Class) return access Extended;

   end Extension;

private

   --  Tell the runtime about this class, as the package elaborates.
   procedure Register;

end Godot.Generic6DOFJoint3D;
