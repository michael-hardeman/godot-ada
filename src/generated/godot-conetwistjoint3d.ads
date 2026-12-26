--  GENERATED from extension_api.json by tools/generate.py. DO NOT EDIT.
--  Regenerate with: make generate

with Godot.Joint3D;
limited with Godot.InputEvent;

package Godot.ConeTwistJoint3D is

   type ConeTwistJoint3D is new Godot.Joint3D.Joint3D with null record;

   type Param is
     (PARAM_SWING_SPAN,
      PARAM_TWIST_SPAN,
      PARAM_BIAS,
      PARAM_SOFTNESS,
      PARAM_RELAXATION,
      PARAM_MAX);
   for Param use
     (PARAM_SWING_SPAN => 0,
      PARAM_TWIST_SPAN => 1,
      PARAM_BIAS => 2,
      PARAM_SOFTNESS => 3,
      PARAM_RELAXATION => 4,
      PARAM_MAX => 5);
   for Param'Size use 64;

   --  A new ConeTwistJoint3D, like ConeTwistJoint3D.new () in GDScript.
   function Create return ConeTwistJoint3D'Class;

   procedure Set_Param
     (Self        : Godot.ConeTwistJoint3D.ConeTwistJoint3D;
      Param_Value : Godot.ConeTwistJoint3D.Param;
      Value       : Float);

   function Get_Param
     (Self        : Godot.ConeTwistJoint3D.ConeTwistJoint3D;
      Param_Value : Godot.ConeTwistJoint3D.Param) return Float;

   --  Make Extended, an Ada type derived from ConeTwistJoint3D, a new Godot class named Name. Give the
   --  procedures that override Godot's virtual methods (Ready => My_Ready'Access...); leave out the others.
   --  Instantiate at library level, and call Register when your library initializes at the Scene level.
   --  Runs_In_Editor: run the class's code in the editor too, as GDScript's @tool does.
   generic
      type Extended is new Godot.ConeTwistJoint3D.ConeTwistJoint3D with private;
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

end Godot.ConeTwistJoint3D;
