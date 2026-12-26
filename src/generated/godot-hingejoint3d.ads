--  GENERATED from extension_api.json by tools/generate.py. DO NOT EDIT.
--  Regenerate with: make generate

with Godot.Joint3D;
limited with Godot.InputEvent;

package Godot.HingeJoint3D is

   type HingeJoint3D is new Godot.Joint3D.Joint3D with null record;

   type Param is
     (PARAM_BIAS,
      PARAM_LIMIT_UPPER,
      PARAM_LIMIT_LOWER,
      PARAM_LIMIT_BIAS,
      PARAM_LIMIT_SOFTNESS,
      PARAM_LIMIT_RELAXATION,
      PARAM_MOTOR_TARGET_VELOCITY,
      PARAM_MOTOR_MAX_IMPULSE,
      PARAM_MAX);
   for Param use
     (PARAM_BIAS => 0,
      PARAM_LIMIT_UPPER => 1,
      PARAM_LIMIT_LOWER => 2,
      PARAM_LIMIT_BIAS => 3,
      PARAM_LIMIT_SOFTNESS => 4,
      PARAM_LIMIT_RELAXATION => 5,
      PARAM_MOTOR_TARGET_VELOCITY => 6,
      PARAM_MOTOR_MAX_IMPULSE => 7,
      PARAM_MAX => 8);
   for Param'Size use 64;

   type Flag is
     (FLAG_USE_LIMIT,
      FLAG_ENABLE_MOTOR,
      FLAG_MAX);
   for Flag use
     (FLAG_USE_LIMIT => 0,
      FLAG_ENABLE_MOTOR => 1,
      FLAG_MAX => 2);
   for Flag'Size use 64;

   --  A new HingeJoint3D, like HingeJoint3D.new () in GDScript.
   function Create return HingeJoint3D'Class;

   procedure Set_Param
     (Self        : Godot.HingeJoint3D.HingeJoint3D;
      Param_Value : Godot.HingeJoint3D.Param;
      Value       : Float);

   function Get_Param (Self : Godot.HingeJoint3D.HingeJoint3D; Param_Value : Godot.HingeJoint3D.Param) return Float;

   procedure Set_Flag
     (Self       : Godot.HingeJoint3D.HingeJoint3D;
      Flag_Value : Godot.HingeJoint3D.Flag;
      Enabled    : Boolean);

   function Get_Flag (Self : Godot.HingeJoint3D.HingeJoint3D; Flag_Value : Godot.HingeJoint3D.Flag) return Boolean;

   --  Make Extended, an Ada type derived from HingeJoint3D, a new Godot class named Name. Give the procedures
   --  that override Godot's virtual methods (Ready => My_Ready'Access...); leave out the others. Instantiate at
   --  library level, and call Register when your library initializes at the Scene level.
   --  Runs_In_Editor: run the class's code in the editor too, as GDScript's @tool does.
   generic
      type Extended is new Godot.HingeJoint3D.HingeJoint3D with private;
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

end Godot.HingeJoint3D;
