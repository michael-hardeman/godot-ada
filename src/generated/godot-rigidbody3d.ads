--  GENERATED from extension_api.json by tools/generate.py. DO NOT EDIT.
--  Regenerate with: make generate

with Godot.PhysicsBody3D;
limited with Godot.Camera3D;
limited with Godot.InputEvent;
limited with Godot.PhysicsDirectBodyState3D;
limited with Godot.PhysicsMaterial;

package Godot.RigidBody3D is

   type RigidBody3D is new Godot.PhysicsBody3D.PhysicsBody3D with null record;

   type FreezeMode is
     (FREEZE_MODE_STATIC,
      FREEZE_MODE_KINEMATIC);
   for FreezeMode use
     (FREEZE_MODE_STATIC => 0,
      FREEZE_MODE_KINEMATIC => 1);
   for FreezeMode'Size use 64;

   type CenterOfMassMode is
     (CENTER_OF_MASS_MODE_AUTO,
      CENTER_OF_MASS_MODE_CUSTOM);
   for CenterOfMassMode use
     (CENTER_OF_MASS_MODE_AUTO => 0,
      CENTER_OF_MASS_MODE_CUSTOM => 1);
   for CenterOfMassMode'Size use 64;

   type DampMode is
     (DAMP_MODE_COMBINE,
      DAMP_MODE_REPLACE);
   for DampMode use
     (DAMP_MODE_COMBINE => 0,
      DAMP_MODE_REPLACE => 1);
   for DampMode'Size use 64;

   --  A new RigidBody3D, like RigidBody3D.new () in GDScript.
   function Create return RigidBody3D'Class;

   procedure Set_Mass (Self : Godot.RigidBody3D.RigidBody3D; Mass : Float);

   function Get_Mass (Self : Godot.RigidBody3D.RigidBody3D) return Float;

   procedure Set_Inertia (Self : Godot.RigidBody3D.RigidBody3D; Inertia : Godot.Vector3);

   function Get_Inertia (Self : Godot.RigidBody3D.RigidBody3D) return Godot.Vector3;

   procedure Set_Center_Of_Mass_Mode
     (Self : Godot.RigidBody3D.RigidBody3D;
      Mode : Godot.RigidBody3D.CenterOfMassMode);

   function Get_Center_Of_Mass_Mode (Self : Godot.RigidBody3D.RigidBody3D) return Godot.RigidBody3D.CenterOfMassMode;

   procedure Set_Center_Of_Mass (Self : Godot.RigidBody3D.RigidBody3D; Center_Of_Mass : Godot.Vector3);

   function Get_Center_Of_Mass (Self : Godot.RigidBody3D.RigidBody3D) return Godot.Vector3;

   procedure Set_Physics_Material_Override
     (Self                      : Godot.RigidBody3D.RigidBody3D;
      Physics_Material_Override : Godot.PhysicsMaterial.PhysicsMaterial'Class);

   function Get_Physics_Material_Override
     (Self : Godot.RigidBody3D.RigidBody3D) return Godot.PhysicsMaterial.PhysicsMaterial'Class;

   procedure Set_Linear_Velocity (Self : Godot.RigidBody3D.RigidBody3D; Linear_Velocity : Godot.Vector3);

   function Get_Linear_Velocity (Self : Godot.RigidBody3D.RigidBody3D) return Godot.Vector3;

   procedure Set_Angular_Velocity (Self : Godot.RigidBody3D.RigidBody3D; Angular_Velocity : Godot.Vector3);

   function Get_Angular_Velocity (Self : Godot.RigidBody3D.RigidBody3D) return Godot.Vector3;

   function Get_Inverse_Inertia_Tensor (Self : Godot.RigidBody3D.RigidBody3D) return Godot.Basis;

   procedure Set_Gravity_Scale (Self : Godot.RigidBody3D.RigidBody3D; Gravity_Scale : Float);

   function Get_Gravity_Scale (Self : Godot.RigidBody3D.RigidBody3D) return Float;

   procedure Set_Linear_Damp_Mode
     (Self             : Godot.RigidBody3D.RigidBody3D;
      Linear_Damp_Mode : Godot.RigidBody3D.DampMode);

   function Get_Linear_Damp_Mode (Self : Godot.RigidBody3D.RigidBody3D) return Godot.RigidBody3D.DampMode;

   procedure Set_Angular_Damp_Mode
     (Self              : Godot.RigidBody3D.RigidBody3D;
      Angular_Damp_Mode : Godot.RigidBody3D.DampMode);

   function Get_Angular_Damp_Mode (Self : Godot.RigidBody3D.RigidBody3D) return Godot.RigidBody3D.DampMode;

   procedure Set_Linear_Damp (Self : Godot.RigidBody3D.RigidBody3D; Linear_Damp : Float);

   function Get_Linear_Damp (Self : Godot.RigidBody3D.RigidBody3D) return Float;

   procedure Set_Angular_Damp (Self : Godot.RigidBody3D.RigidBody3D; Angular_Damp : Float);

   function Get_Angular_Damp (Self : Godot.RigidBody3D.RigidBody3D) return Float;

   procedure Set_Max_Contacts_Reported (Self : Godot.RigidBody3D.RigidBody3D; Amount : Integer);

   function Get_Max_Contacts_Reported (Self : Godot.RigidBody3D.RigidBody3D) return Integer;

   function Get_Contact_Count (Self : Godot.RigidBody3D.RigidBody3D) return Integer;

   procedure Set_Use_Custom_Integrator (Self : Godot.RigidBody3D.RigidBody3D; Enable : Boolean);

   function Is_Using_Custom_Integrator (Self : Godot.RigidBody3D.RigidBody3D) return Boolean;

   procedure Set_Contact_Monitor (Self : Godot.RigidBody3D.RigidBody3D; Enabled : Boolean);

   function Is_Contact_Monitor_Enabled (Self : Godot.RigidBody3D.RigidBody3D) return Boolean;

   procedure Set_Use_Continuous_Collision_Detection (Self : Godot.RigidBody3D.RigidBody3D; Enable : Boolean);

   function Is_Using_Continuous_Collision_Detection (Self : Godot.RigidBody3D.RigidBody3D) return Boolean;

   function Get_Velocity_At_Local_Position
     (Self           : Godot.RigidBody3D.RigidBody3D;
      Local_Position : Godot.Vector3) return Godot.Vector3;

   function Get_Velocity_At_Position
     (Self         : Godot.RigidBody3D.RigidBody3D;
      Global_Point : Godot.Vector3) return Godot.Vector3;

   procedure Set_Axis_Velocity (Self : Godot.RigidBody3D.RigidBody3D; Axis_Velocity : Godot.Vector3);

   procedure Apply_Central_Impulse (Self : Godot.RigidBody3D.RigidBody3D; Impulse : Godot.Vector3);

   procedure Apply_Impulse
     (Self     : Godot.RigidBody3D.RigidBody3D;
      Impulse  : Godot.Vector3;
      Position : Godot.Vector3 := Godot.Vector3'(0.0, 0.0, 0.0));

   procedure Apply_Torque_Impulse (Self : Godot.RigidBody3D.RigidBody3D; Impulse : Godot.Vector3);

   procedure Apply_Central_Force (Self : Godot.RigidBody3D.RigidBody3D; Force : Godot.Vector3);

   procedure Apply_Force
     (Self     : Godot.RigidBody3D.RigidBody3D;
      Force    : Godot.Vector3;
      Position : Godot.Vector3 := Godot.Vector3'(0.0, 0.0, 0.0));

   procedure Apply_Torque (Self : Godot.RigidBody3D.RigidBody3D; Torque : Godot.Vector3);

   procedure Add_Constant_Central_Force (Self : Godot.RigidBody3D.RigidBody3D; Force : Godot.Vector3);

   procedure Add_Constant_Force
     (Self     : Godot.RigidBody3D.RigidBody3D;
      Force    : Godot.Vector3;
      Position : Godot.Vector3 := Godot.Vector3'(0.0, 0.0, 0.0));

   procedure Add_Constant_Torque (Self : Godot.RigidBody3D.RigidBody3D; Torque : Godot.Vector3);

   procedure Set_Constant_Force (Self : Godot.RigidBody3D.RigidBody3D; Force : Godot.Vector3);

   function Get_Constant_Force (Self : Godot.RigidBody3D.RigidBody3D) return Godot.Vector3;

   procedure Set_Constant_Torque (Self : Godot.RigidBody3D.RigidBody3D; Torque : Godot.Vector3);

   function Get_Constant_Torque (Self : Godot.RigidBody3D.RigidBody3D) return Godot.Vector3;

   procedure Set_Sleeping (Self : Godot.RigidBody3D.RigidBody3D; Sleeping : Boolean);

   function Is_Sleeping (Self : Godot.RigidBody3D.RigidBody3D) return Boolean;

   procedure Set_Can_Sleep (Self : Godot.RigidBody3D.RigidBody3D; Able_To_Sleep : Boolean);

   function Is_Able_To_Sleep (Self : Godot.RigidBody3D.RigidBody3D) return Boolean;

   procedure Set_Lock_Rotation_Enabled (Self : Godot.RigidBody3D.RigidBody3D; Lock_Rotation : Boolean);

   function Is_Lock_Rotation_Enabled (Self : Godot.RigidBody3D.RigidBody3D) return Boolean;

   procedure Set_Freeze_Enabled (Self : Godot.RigidBody3D.RigidBody3D; Freeze_Mode : Boolean);

   function Is_Freeze_Enabled (Self : Godot.RigidBody3D.RigidBody3D) return Boolean;

   procedure Set_Freeze_Mode (Self : Godot.RigidBody3D.RigidBody3D; Freeze_Mode : Godot.RigidBody3D.FreezeMode);

   function Get_Freeze_Mode (Self : Godot.RigidBody3D.RigidBody3D) return Godot.RigidBody3D.FreezeMode;

   function Get_Colliding_Bodies (Self : Godot.RigidBody3D.RigidBody3D) return Godot.GArray;

   --  Make Extended, an Ada type derived from RigidBody3D, a new Godot class named Name. Give the procedures
   --  that override Godot's virtual methods (Ready => My_Ready'Access...); leave out the others. Instantiate at
   --  library level, and call Register when your library initializes at the Scene level.
   --  Runs_In_Editor: run the class's code in the editor too, as GDScript's @tool does.
   generic
      type Extended is new Godot.RigidBody3D.RigidBody3D with private;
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

end Godot.RigidBody3D;
