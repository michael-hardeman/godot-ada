--  GENERATED from extension_api.json by tools/generate.py. DO NOT EDIT.
--  Regenerate with: make generate

with Godot.Object;
with Interfaces;
limited with Godot.PhysicsDirectSpaceState3D;

package Godot.PhysicsDirectBodyState3D is

   type PhysicsDirectBodyState3D is new Godot.Object.Object with null record;

   function Get_Total_Gravity (Self : Godot.PhysicsDirectBodyState3D.PhysicsDirectBodyState3D) return Godot.Vector3;

   function Get_Total_Linear_Damp (Self : Godot.PhysicsDirectBodyState3D.PhysicsDirectBodyState3D) return Float;

   function Get_Total_Angular_Damp (Self : Godot.PhysicsDirectBodyState3D.PhysicsDirectBodyState3D) return Float;

   function Get_Center_Of_Mass (Self : Godot.PhysicsDirectBodyState3D.PhysicsDirectBodyState3D) return Godot.Vector3;

   function Get_Center_Of_Mass_Local
     (Self : Godot.PhysicsDirectBodyState3D.PhysicsDirectBodyState3D) return Godot.Vector3;

   function Get_Principal_Inertia_Axes
     (Self : Godot.PhysicsDirectBodyState3D.PhysicsDirectBodyState3D) return Godot.Basis;

   function Get_Inverse_Mass (Self : Godot.PhysicsDirectBodyState3D.PhysicsDirectBodyState3D) return Float;

   function Get_Inverse_Inertia (Self : Godot.PhysicsDirectBodyState3D.PhysicsDirectBodyState3D) return Godot.Vector3;

   function Get_Inverse_Inertia_Tensor
     (Self : Godot.PhysicsDirectBodyState3D.PhysicsDirectBodyState3D) return Godot.Basis;

   procedure Set_Linear_Velocity
     (Self     : Godot.PhysicsDirectBodyState3D.PhysicsDirectBodyState3D;
      Velocity : Godot.Vector3);

   function Get_Linear_Velocity (Self : Godot.PhysicsDirectBodyState3D.PhysicsDirectBodyState3D) return Godot.Vector3;

   procedure Set_Angular_Velocity
     (Self     : Godot.PhysicsDirectBodyState3D.PhysicsDirectBodyState3D;
      Velocity : Godot.Vector3);

   function Get_Angular_Velocity
     (Self : Godot.PhysicsDirectBodyState3D.PhysicsDirectBodyState3D) return Godot.Vector3;

   procedure Set_Transform
     (Self      : Godot.PhysicsDirectBodyState3D.PhysicsDirectBodyState3D;
      Transform : Godot.Transform3D);

   function Get_Transform (Self : Godot.PhysicsDirectBodyState3D.PhysicsDirectBodyState3D) return Godot.Transform3D;

   function Get_Velocity_At_Local_Position
     (Self           : Godot.PhysicsDirectBodyState3D.PhysicsDirectBodyState3D;
      Local_Position : Godot.Vector3) return Godot.Vector3;

   procedure Apply_Central_Impulse
     (Self    : Godot.PhysicsDirectBodyState3D.PhysicsDirectBodyState3D;
      Impulse : Godot.Vector3 := Godot.Vector3'(0.0, 0.0, 0.0));

   procedure Apply_Impulse
     (Self     : Godot.PhysicsDirectBodyState3D.PhysicsDirectBodyState3D;
      Impulse  : Godot.Vector3;
      Position : Godot.Vector3 := Godot.Vector3'(0.0, 0.0, 0.0));

   procedure Apply_Torque_Impulse
     (Self    : Godot.PhysicsDirectBodyState3D.PhysicsDirectBodyState3D;
      Impulse : Godot.Vector3);

   procedure Apply_Central_Force
     (Self  : Godot.PhysicsDirectBodyState3D.PhysicsDirectBodyState3D;
      Force : Godot.Vector3 := Godot.Vector3'(0.0, 0.0, 0.0));

   procedure Apply_Force
     (Self     : Godot.PhysicsDirectBodyState3D.PhysicsDirectBodyState3D;
      Force    : Godot.Vector3;
      Position : Godot.Vector3 := Godot.Vector3'(0.0, 0.0, 0.0));

   procedure Apply_Torque (Self : Godot.PhysicsDirectBodyState3D.PhysicsDirectBodyState3D; Torque : Godot.Vector3);

   procedure Add_Constant_Central_Force
     (Self  : Godot.PhysicsDirectBodyState3D.PhysicsDirectBodyState3D;
      Force : Godot.Vector3 := Godot.Vector3'(0.0, 0.0, 0.0));

   procedure Add_Constant_Force
     (Self     : Godot.PhysicsDirectBodyState3D.PhysicsDirectBodyState3D;
      Force    : Godot.Vector3;
      Position : Godot.Vector3 := Godot.Vector3'(0.0, 0.0, 0.0));

   procedure Add_Constant_Torque
     (Self   : Godot.PhysicsDirectBodyState3D.PhysicsDirectBodyState3D;
      Torque : Godot.Vector3);

   procedure Set_Constant_Force
     (Self  : Godot.PhysicsDirectBodyState3D.PhysicsDirectBodyState3D;
      Force : Godot.Vector3);

   function Get_Constant_Force (Self : Godot.PhysicsDirectBodyState3D.PhysicsDirectBodyState3D) return Godot.Vector3;

   procedure Set_Constant_Torque
     (Self   : Godot.PhysicsDirectBodyState3D.PhysicsDirectBodyState3D;
      Torque : Godot.Vector3);

   function Get_Constant_Torque (Self : Godot.PhysicsDirectBodyState3D.PhysicsDirectBodyState3D) return Godot.Vector3;

   procedure Set_Sleep_State (Self : Godot.PhysicsDirectBodyState3D.PhysicsDirectBodyState3D; Enabled : Boolean);

   function Is_Sleeping (Self : Godot.PhysicsDirectBodyState3D.PhysicsDirectBodyState3D) return Boolean;

   procedure Set_Collision_Layer
     (Self  : Godot.PhysicsDirectBodyState3D.PhysicsDirectBodyState3D;
      Layer : Interfaces.Unsigned_32);

   function Get_Collision_Layer
     (Self : Godot.PhysicsDirectBodyState3D.PhysicsDirectBodyState3D) return Interfaces.Unsigned_32;

   procedure Set_Collision_Mask
     (Self : Godot.PhysicsDirectBodyState3D.PhysicsDirectBodyState3D;
      Mask : Interfaces.Unsigned_32);

   function Get_Collision_Mask
     (Self : Godot.PhysicsDirectBodyState3D.PhysicsDirectBodyState3D) return Interfaces.Unsigned_32;

   function Get_Contact_Count (Self : Godot.PhysicsDirectBodyState3D.PhysicsDirectBodyState3D) return Integer;

   function Get_Contact_Local_Position
     (Self        : Godot.PhysicsDirectBodyState3D.PhysicsDirectBodyState3D;
      Contact_Idx : Integer) return Godot.Vector3;

   function Get_Contact_Local_Normal
     (Self        : Godot.PhysicsDirectBodyState3D.PhysicsDirectBodyState3D;
      Contact_Idx : Integer) return Godot.Vector3;

   function Get_Contact_Impulse
     (Self        : Godot.PhysicsDirectBodyState3D.PhysicsDirectBodyState3D;
      Contact_Idx : Integer) return Godot.Vector3;

   function Get_Contact_Local_Shape
     (Self        : Godot.PhysicsDirectBodyState3D.PhysicsDirectBodyState3D;
      Contact_Idx : Integer) return Integer;

   function Get_Contact_Local_Velocity_At_Position
     (Self        : Godot.PhysicsDirectBodyState3D.PhysicsDirectBodyState3D;
      Contact_Idx : Integer) return Godot.Vector3;

   function Get_Contact_Collider
     (Self        : Godot.PhysicsDirectBodyState3D.PhysicsDirectBodyState3D;
      Contact_Idx : Integer) return Godot.RID;

   function Get_Contact_Collider_Position
     (Self        : Godot.PhysicsDirectBodyState3D.PhysicsDirectBodyState3D;
      Contact_Idx : Integer) return Godot.Vector3;

   function Get_Contact_Collider_Id
     (Self        : Godot.PhysicsDirectBodyState3D.PhysicsDirectBodyState3D;
      Contact_Idx : Integer) return Interfaces.Unsigned_64;

   function Get_Contact_Collider_Object
     (Self        : Godot.PhysicsDirectBodyState3D.PhysicsDirectBodyState3D;
      Contact_Idx : Integer) return Godot.Object.Object'Class;

   function Get_Contact_Collider_Shape
     (Self        : Godot.PhysicsDirectBodyState3D.PhysicsDirectBodyState3D;
      Contact_Idx : Integer) return Integer;

   function Get_Contact_Collider_Velocity_At_Position
     (Self        : Godot.PhysicsDirectBodyState3D.PhysicsDirectBodyState3D;
      Contact_Idx : Integer) return Godot.Vector3;

   function Get_Step (Self : Godot.PhysicsDirectBodyState3D.PhysicsDirectBodyState3D) return Float;

   procedure Integrate_Forces (Self : Godot.PhysicsDirectBodyState3D.PhysicsDirectBodyState3D);

   function Get_Space_State
     (Self : Godot.PhysicsDirectBodyState3D.PhysicsDirectBodyState3D)
     return Godot.PhysicsDirectSpaceState3D.PhysicsDirectSpaceState3D'Class;

   --  Make Extended, an Ada type derived from PhysicsDirectBodyState3D, a new Godot class named Name. Give the
   --  procedures that override Godot's virtual methods (Ready => My_Ready'Access...); leave out the others.
   --  Instantiate at library level, and call Register when your library initializes at the Scene level.
   --  Runs_In_Editor: run the class's code in the editor too, as GDScript's @tool does.
   generic
      type Extended is new Godot.PhysicsDirectBodyState3D.PhysicsDirectBodyState3D with private;
      Name : Standard.String;
      Runs_In_Editor : Boolean := False;
   package Extension is

      procedure Register;

      --  The Ada object of Item, or null if Item is not an instance of this class.
      function Get (Item : Godot.Wrapper'Class) return access Extended;

   end Extension;

private

   --  Tell the runtime about this class, as the package elaborates.
   procedure Register;

end Godot.PhysicsDirectBodyState3D;
