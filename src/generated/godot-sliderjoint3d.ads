--  GENERATED from extension_api.json by tools/generate.py. DO NOT EDIT.
--  Regenerate with: make generate

with Godot.Joint3D;
limited with Godot.InputEvent;

package Godot.SliderJoint3D is

   type SliderJoint3D is new Godot.Joint3D.Joint3D with null record;

   type Param is
     (PARAM_LINEAR_LIMIT_UPPER,
      PARAM_LINEAR_LIMIT_LOWER,
      PARAM_LINEAR_LIMIT_SOFTNESS,
      PARAM_LINEAR_LIMIT_RESTITUTION,
      PARAM_LINEAR_LIMIT_DAMPING,
      PARAM_LINEAR_MOTION_SOFTNESS,
      PARAM_LINEAR_MOTION_RESTITUTION,
      PARAM_LINEAR_MOTION_DAMPING,
      PARAM_LINEAR_ORTHOGONAL_SOFTNESS,
      PARAM_LINEAR_ORTHOGONAL_RESTITUTION,
      PARAM_LINEAR_ORTHOGONAL_DAMPING,
      PARAM_ANGULAR_LIMIT_UPPER,
      PARAM_ANGULAR_LIMIT_LOWER,
      PARAM_ANGULAR_LIMIT_SOFTNESS,
      PARAM_ANGULAR_LIMIT_RESTITUTION,
      PARAM_ANGULAR_LIMIT_DAMPING,
      PARAM_ANGULAR_MOTION_SOFTNESS,
      PARAM_ANGULAR_MOTION_RESTITUTION,
      PARAM_ANGULAR_MOTION_DAMPING,
      PARAM_ANGULAR_ORTHOGONAL_SOFTNESS,
      PARAM_ANGULAR_ORTHOGONAL_RESTITUTION,
      PARAM_ANGULAR_ORTHOGONAL_DAMPING,
      PARAM_MAX);
   for Param use
     (PARAM_LINEAR_LIMIT_UPPER => 0,
      PARAM_LINEAR_LIMIT_LOWER => 1,
      PARAM_LINEAR_LIMIT_SOFTNESS => 2,
      PARAM_LINEAR_LIMIT_RESTITUTION => 3,
      PARAM_LINEAR_LIMIT_DAMPING => 4,
      PARAM_LINEAR_MOTION_SOFTNESS => 5,
      PARAM_LINEAR_MOTION_RESTITUTION => 6,
      PARAM_LINEAR_MOTION_DAMPING => 7,
      PARAM_LINEAR_ORTHOGONAL_SOFTNESS => 8,
      PARAM_LINEAR_ORTHOGONAL_RESTITUTION => 9,
      PARAM_LINEAR_ORTHOGONAL_DAMPING => 10,
      PARAM_ANGULAR_LIMIT_UPPER => 11,
      PARAM_ANGULAR_LIMIT_LOWER => 12,
      PARAM_ANGULAR_LIMIT_SOFTNESS => 13,
      PARAM_ANGULAR_LIMIT_RESTITUTION => 14,
      PARAM_ANGULAR_LIMIT_DAMPING => 15,
      PARAM_ANGULAR_MOTION_SOFTNESS => 16,
      PARAM_ANGULAR_MOTION_RESTITUTION => 17,
      PARAM_ANGULAR_MOTION_DAMPING => 18,
      PARAM_ANGULAR_ORTHOGONAL_SOFTNESS => 19,
      PARAM_ANGULAR_ORTHOGONAL_RESTITUTION => 20,
      PARAM_ANGULAR_ORTHOGONAL_DAMPING => 21,
      PARAM_MAX => 22);
   for Param'Size use 64;

   --  A new SliderJoint3D, like SliderJoint3D.new () in GDScript.
   function Create return SliderJoint3D'Class;

   procedure Set_Param
     (Self        : Godot.SliderJoint3D.SliderJoint3D;
      Param_Value : Godot.SliderJoint3D.Param;
      Value       : Float);

   function Get_Param
     (Self        : Godot.SliderJoint3D.SliderJoint3D;
      Param_Value : Godot.SliderJoint3D.Param) return Float;

   --  Make Extended, an Ada type derived from SliderJoint3D, a new Godot class named Name. Give the procedures
   --  that override Godot's virtual methods (Ready => My_Ready'Access...); leave out the others. Instantiate at
   --  library level, and call Register when your library initializes at the Scene level.
   --  Runs_In_Editor: run the class's code in the editor too, as GDScript's @tool does.
   generic
      type Extended is new Godot.SliderJoint3D.SliderJoint3D with private;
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

end Godot.SliderJoint3D;
