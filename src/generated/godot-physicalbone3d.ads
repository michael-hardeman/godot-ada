--  GENERATED from extension_api.json by tools/generate.py. DO NOT EDIT.
--  Regenerate with: make generate

with Godot.PhysicsBody3D;
limited with Godot.Camera3D;
limited with Godot.InputEvent;
limited with Godot.PhysicsDirectBodyState3D;

package Godot.PhysicalBone3D is

   type PhysicalBone3D is new Godot.PhysicsBody3D.PhysicsBody3D with null record;

   type DampMode is
     (DAMP_MODE_COMBINE,
      DAMP_MODE_REPLACE);
   for DampMode use
     (DAMP_MODE_COMBINE => 0,
      DAMP_MODE_REPLACE => 1);
   for DampMode'Size use 64;

   type JointType is
     (JOINT_TYPE_NONE,
      JOINT_TYPE_PIN,
      JOINT_TYPE_CONE,
      JOINT_TYPE_HINGE,
      JOINT_TYPE_SLIDER,
      JOINT_TYPE_6DOF);
   for JointType use
     (JOINT_TYPE_NONE => 0,
      JOINT_TYPE_PIN => 1,
      JOINT_TYPE_CONE => 2,
      JOINT_TYPE_HINGE => 3,
      JOINT_TYPE_SLIDER => 4,
      JOINT_TYPE_6DOF => 5);
   for JointType'Size use 64;

   --  A new PhysicalBone3D, like PhysicalBone3D.new () in GDScript.
   function Create return PhysicalBone3D'Class;

   procedure Apply_Central_Impulse (Self : Godot.PhysicalBone3D.PhysicalBone3D; Impulse : Godot.Vector3);

   procedure Apply_Impulse
     (Self     : Godot.PhysicalBone3D.PhysicalBone3D;
      Impulse  : Godot.Vector3;
      Position : Godot.Vector3 := Godot.Vector3'(0.0, 0.0, 0.0));

   procedure Set_Joint_Type (Self : Godot.PhysicalBone3D.PhysicalBone3D; Joint_Type : Godot.PhysicalBone3D.JointType);

   function Get_Joint_Type (Self : Godot.PhysicalBone3D.PhysicalBone3D) return Godot.PhysicalBone3D.JointType;

   function Get_Joint_Rid (Self : Godot.PhysicalBone3D.PhysicalBone3D) return Godot.RID;

   procedure Set_Joint_Offset (Self : Godot.PhysicalBone3D.PhysicalBone3D; Offset : Godot.Transform3D);

   function Get_Joint_Offset (Self : Godot.PhysicalBone3D.PhysicalBone3D) return Godot.Transform3D;

   procedure Set_Joint_Rotation (Self : Godot.PhysicalBone3D.PhysicalBone3D; Euler : Godot.Vector3);

   function Get_Joint_Rotation (Self : Godot.PhysicalBone3D.PhysicalBone3D) return Godot.Vector3;

   procedure Set_Body_Offset (Self : Godot.PhysicalBone3D.PhysicalBone3D; Offset : Godot.Transform3D);

   function Get_Body_Offset (Self : Godot.PhysicalBone3D.PhysicalBone3D) return Godot.Transform3D;

   function Get_Simulate_Physics (Self : Godot.PhysicalBone3D.PhysicalBone3D) return Boolean;

   function Is_Simulating_Physics (Self : Godot.PhysicalBone3D.PhysicalBone3D) return Boolean;

   function Get_Bone_Id (Self : Godot.PhysicalBone3D.PhysicalBone3D) return Integer;

   procedure Set_Mass (Self : Godot.PhysicalBone3D.PhysicalBone3D; Mass : Float);

   function Get_Mass (Self : Godot.PhysicalBone3D.PhysicalBone3D) return Float;

   procedure Set_Friction (Self : Godot.PhysicalBone3D.PhysicalBone3D; Friction : Float);

   function Get_Friction (Self : Godot.PhysicalBone3D.PhysicalBone3D) return Float;

   procedure Set_Bounce (Self : Godot.PhysicalBone3D.PhysicalBone3D; Bounce : Float);

   function Get_Bounce (Self : Godot.PhysicalBone3D.PhysicalBone3D) return Float;

   procedure Set_Gravity_Scale (Self : Godot.PhysicalBone3D.PhysicalBone3D; Gravity_Scale : Float);

   function Get_Gravity_Scale (Self : Godot.PhysicalBone3D.PhysicalBone3D) return Float;

   procedure Set_Linear_Damp_Mode
     (Self             : Godot.PhysicalBone3D.PhysicalBone3D;
      Linear_Damp_Mode : Godot.PhysicalBone3D.DampMode);

   function Get_Linear_Damp_Mode (Self : Godot.PhysicalBone3D.PhysicalBone3D) return Godot.PhysicalBone3D.DampMode;

   procedure Set_Angular_Damp_Mode
     (Self              : Godot.PhysicalBone3D.PhysicalBone3D;
      Angular_Damp_Mode : Godot.PhysicalBone3D.DampMode);

   function Get_Angular_Damp_Mode (Self : Godot.PhysicalBone3D.PhysicalBone3D) return Godot.PhysicalBone3D.DampMode;

   procedure Set_Linear_Damp (Self : Godot.PhysicalBone3D.PhysicalBone3D; Linear_Damp : Float);

   function Get_Linear_Damp (Self : Godot.PhysicalBone3D.PhysicalBone3D) return Float;

   procedure Set_Angular_Damp (Self : Godot.PhysicalBone3D.PhysicalBone3D; Angular_Damp : Float);

   function Get_Angular_Damp (Self : Godot.PhysicalBone3D.PhysicalBone3D) return Float;

   procedure Set_Linear_Velocity (Self : Godot.PhysicalBone3D.PhysicalBone3D; Linear_Velocity : Godot.Vector3);

   function Get_Linear_Velocity (Self : Godot.PhysicalBone3D.PhysicalBone3D) return Godot.Vector3;

   procedure Set_Angular_Velocity (Self : Godot.PhysicalBone3D.PhysicalBone3D; Angular_Velocity : Godot.Vector3);

   function Get_Angular_Velocity (Self : Godot.PhysicalBone3D.PhysicalBone3D) return Godot.Vector3;

   procedure Set_Use_Custom_Integrator (Self : Godot.PhysicalBone3D.PhysicalBone3D; Enable : Boolean);

   function Is_Using_Custom_Integrator (Self : Godot.PhysicalBone3D.PhysicalBone3D) return Boolean;

   procedure Set_Can_Sleep (Self : Godot.PhysicalBone3D.PhysicalBone3D; Able_To_Sleep : Boolean);

   function Is_Able_To_Sleep (Self : Godot.PhysicalBone3D.PhysicalBone3D) return Boolean;

   --  Make Extended, an Ada type derived from PhysicalBone3D, a new Godot class named Name. Give the procedures
   --  that override Godot's virtual methods (Ready => My_Ready'Access...); leave out the others. Instantiate at
   --  library level, and call Register when your library initializes at the Scene level.
   --  Runs_In_Editor: run the class's code in the editor too, as GDScript's @tool does.
   generic
      type Extended is new Godot.PhysicalBone3D.PhysicalBone3D with private;
      Name : Standard.String;
      Runs_In_Editor : Boolean := False;
      Integrate_Forces :
        access procedure
          (Self  : in out Extended;
           State : Godot.PhysicsDirectBodyState3D.PhysicsDirectBodyState3D'Class) := null;
      Input_Event :
        access procedure
          (Self           : in out Extended;
           Camera         : Godot.Camera3D.Camera3D'Class;
           Event          : Godot.InputEvent.InputEvent'Class;
           Event_Position : Godot.Vector3;
           Normal         : Godot.Vector3;
           Shape_Idx      : Integer) := null;
      Mouse_Enter :
        access procedure
          (Self : in out Extended) := null;
      Mouse_Exit :
        access procedure
          (Self : in out Extended) := null;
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

end Godot.PhysicalBone3D;
