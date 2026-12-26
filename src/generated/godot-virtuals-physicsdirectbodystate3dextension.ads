--  GENERATED from extension_api.json by tools/generate.py. DO NOT EDIT.
--  Regenerate with: make generate

with Godot.Object;
with Godot.PhysicsDirectBodyState3DExtension;
with Godot.PhysicsDirectSpaceState3D;
with System;

--  Calls from the engine to the Ada procedures overriding the virtual methods of PhysicsDirectBodyState3DExtension.
package Godot.Virtuals.PhysicsDirectBodyState3DExtension is

   pragma Warnings (Off, "unit*is not referenced");

   generic
      type Extended is new Godot.PhysicsDirectBodyState3DExtension.PhysicsDirectBodyState3DExtension with private;
      Callback :
        access function
          (Self : in out Extended)
          return Godot.Vector3;
   procedure Get_Total_Gravity (Instance, Arguments, Result : System.Address);

   generic
      type Extended is new Godot.PhysicsDirectBodyState3DExtension.PhysicsDirectBodyState3DExtension with private;
      Callback :
        access function
          (Self : in out Extended)
          return Float;
   procedure Get_Total_Linear_Damp (Instance, Arguments, Result : System.Address);

   generic
      type Extended is new Godot.PhysicsDirectBodyState3DExtension.PhysicsDirectBodyState3DExtension with private;
      Callback :
        access function
          (Self : in out Extended)
          return Float;
   procedure Get_Total_Angular_Damp (Instance, Arguments, Result : System.Address);

   generic
      type Extended is new Godot.PhysicsDirectBodyState3DExtension.PhysicsDirectBodyState3DExtension with private;
      Callback :
        access function
          (Self : in out Extended)
          return Godot.Vector3;
   procedure Get_Center_Of_Mass (Instance, Arguments, Result : System.Address);

   generic
      type Extended is new Godot.PhysicsDirectBodyState3DExtension.PhysicsDirectBodyState3DExtension with private;
      Callback :
        access function
          (Self : in out Extended)
          return Godot.Vector3;
   procedure Get_Center_Of_Mass_Local (Instance, Arguments, Result : System.Address);

   generic
      type Extended is new Godot.PhysicsDirectBodyState3DExtension.PhysicsDirectBodyState3DExtension with private;
      Callback :
        access function
          (Self : in out Extended)
          return Godot.Basis;
   procedure Get_Principal_Inertia_Axes (Instance, Arguments, Result : System.Address);

   generic
      type Extended is new Godot.PhysicsDirectBodyState3DExtension.PhysicsDirectBodyState3DExtension with private;
      Callback :
        access function
          (Self : in out Extended)
          return Float;
   procedure Get_Inverse_Mass (Instance, Arguments, Result : System.Address);

   generic
      type Extended is new Godot.PhysicsDirectBodyState3DExtension.PhysicsDirectBodyState3DExtension with private;
      Callback :
        access function
          (Self : in out Extended)
          return Godot.Vector3;
   procedure Get_Inverse_Inertia (Instance, Arguments, Result : System.Address);

   generic
      type Extended is new Godot.PhysicsDirectBodyState3DExtension.PhysicsDirectBodyState3DExtension with private;
      Callback :
        access function
          (Self : in out Extended)
          return Godot.Basis;
   procedure Get_Inverse_Inertia_Tensor (Instance, Arguments, Result : System.Address);

   generic
      type Extended is new Godot.PhysicsDirectBodyState3DExtension.PhysicsDirectBodyState3DExtension with private;
      Callback :
        access procedure
          (Self     : in out Extended;
           Velocity : Godot.Vector3);
   procedure Set_Linear_Velocity (Instance, Arguments, Result : System.Address);

   generic
      type Extended is new Godot.PhysicsDirectBodyState3DExtension.PhysicsDirectBodyState3DExtension with private;
      Callback :
        access function
          (Self : in out Extended)
          return Godot.Vector3;
   procedure Get_Linear_Velocity (Instance, Arguments, Result : System.Address);

   generic
      type Extended is new Godot.PhysicsDirectBodyState3DExtension.PhysicsDirectBodyState3DExtension with private;
      Callback :
        access procedure
          (Self     : in out Extended;
           Velocity : Godot.Vector3);
   procedure Set_Angular_Velocity (Instance, Arguments, Result : System.Address);

   generic
      type Extended is new Godot.PhysicsDirectBodyState3DExtension.PhysicsDirectBodyState3DExtension with private;
      Callback :
        access function
          (Self : in out Extended)
          return Godot.Vector3;
   procedure Get_Angular_Velocity (Instance, Arguments, Result : System.Address);

   generic
      type Extended is new Godot.PhysicsDirectBodyState3DExtension.PhysicsDirectBodyState3DExtension with private;
      Callback :
        access procedure
          (Self      : in out Extended;
           Transform : Godot.Transform3D);
   procedure Set_Transform (Instance, Arguments, Result : System.Address);

   generic
      type Extended is new Godot.PhysicsDirectBodyState3DExtension.PhysicsDirectBodyState3DExtension with private;
      Callback :
        access function
          (Self : in out Extended)
          return Godot.Transform3D;
   procedure Get_Transform (Instance, Arguments, Result : System.Address);

   generic
      type Extended is new Godot.PhysicsDirectBodyState3DExtension.PhysicsDirectBodyState3DExtension with private;
      Callback :
        access function
          (Self           : in out Extended;
           Local_Position : Godot.Vector3)
          return Godot.Vector3;
   procedure Get_Velocity_At_Local_Position (Instance, Arguments, Result : System.Address);

   generic
      type Extended is new Godot.PhysicsDirectBodyState3DExtension.PhysicsDirectBodyState3DExtension with private;
      Callback :
        access procedure
          (Self    : in out Extended;
           Impulse : Godot.Vector3);
   procedure Apply_Central_Impulse (Instance, Arguments, Result : System.Address);

   generic
      type Extended is new Godot.PhysicsDirectBodyState3DExtension.PhysicsDirectBodyState3DExtension with private;
      Callback :
        access procedure
          (Self     : in out Extended;
           Impulse  : Godot.Vector3;
           Position : Godot.Vector3);
   procedure Apply_Impulse (Instance, Arguments, Result : System.Address);

   generic
      type Extended is new Godot.PhysicsDirectBodyState3DExtension.PhysicsDirectBodyState3DExtension with private;
      Callback :
        access procedure
          (Self    : in out Extended;
           Impulse : Godot.Vector3);
   procedure Apply_Torque_Impulse (Instance, Arguments, Result : System.Address);

   generic
      type Extended is new Godot.PhysicsDirectBodyState3DExtension.PhysicsDirectBodyState3DExtension with private;
      Callback :
        access procedure
          (Self  : in out Extended;
           Force : Godot.Vector3);
   procedure Apply_Central_Force (Instance, Arguments, Result : System.Address);

   generic
      type Extended is new Godot.PhysicsDirectBodyState3DExtension.PhysicsDirectBodyState3DExtension with private;
      Callback :
        access procedure
          (Self     : in out Extended;
           Force    : Godot.Vector3;
           Position : Godot.Vector3);
   procedure Apply_Force (Instance, Arguments, Result : System.Address);

   generic
      type Extended is new Godot.PhysicsDirectBodyState3DExtension.PhysicsDirectBodyState3DExtension with private;
      Callback :
        access procedure
          (Self   : in out Extended;
           Torque : Godot.Vector3);
   procedure Apply_Torque (Instance, Arguments, Result : System.Address);

   generic
      type Extended is new Godot.PhysicsDirectBodyState3DExtension.PhysicsDirectBodyState3DExtension with private;
      Callback :
        access procedure
          (Self  : in out Extended;
           Force : Godot.Vector3);
   procedure Add_Constant_Central_Force (Instance, Arguments, Result : System.Address);

   generic
      type Extended is new Godot.PhysicsDirectBodyState3DExtension.PhysicsDirectBodyState3DExtension with private;
      Callback :
        access procedure
          (Self     : in out Extended;
           Force    : Godot.Vector3;
           Position : Godot.Vector3);
   procedure Add_Constant_Force (Instance, Arguments, Result : System.Address);

   generic
      type Extended is new Godot.PhysicsDirectBodyState3DExtension.PhysicsDirectBodyState3DExtension with private;
      Callback :
        access procedure
          (Self   : in out Extended;
           Torque : Godot.Vector3);
   procedure Add_Constant_Torque (Instance, Arguments, Result : System.Address);

   generic
      type Extended is new Godot.PhysicsDirectBodyState3DExtension.PhysicsDirectBodyState3DExtension with private;
      Callback :
        access procedure
          (Self  : in out Extended;
           Force : Godot.Vector3);
   procedure Set_Constant_Force (Instance, Arguments, Result : System.Address);

   generic
      type Extended is new Godot.PhysicsDirectBodyState3DExtension.PhysicsDirectBodyState3DExtension with private;
      Callback :
        access function
          (Self : in out Extended)
          return Godot.Vector3;
   procedure Get_Constant_Force (Instance, Arguments, Result : System.Address);

   generic
      type Extended is new Godot.PhysicsDirectBodyState3DExtension.PhysicsDirectBodyState3DExtension with private;
      Callback :
        access procedure
          (Self   : in out Extended;
           Torque : Godot.Vector3);
   procedure Set_Constant_Torque (Instance, Arguments, Result : System.Address);

   generic
      type Extended is new Godot.PhysicsDirectBodyState3DExtension.PhysicsDirectBodyState3DExtension with private;
      Callback :
        access function
          (Self : in out Extended)
          return Godot.Vector3;
   procedure Get_Constant_Torque (Instance, Arguments, Result : System.Address);

   generic
      type Extended is new Godot.PhysicsDirectBodyState3DExtension.PhysicsDirectBodyState3DExtension with private;
      Callback :
        access procedure
          (Self    : in out Extended;
           Enabled : Boolean);
   procedure Set_Sleep_State (Instance, Arguments, Result : System.Address);

   generic
      type Extended is new Godot.PhysicsDirectBodyState3DExtension.PhysicsDirectBodyState3DExtension with private;
      Callback :
        access function
          (Self : in out Extended)
          return Boolean;
   procedure Is_Sleeping (Instance, Arguments, Result : System.Address);

   generic
      type Extended is new Godot.PhysicsDirectBodyState3DExtension.PhysicsDirectBodyState3DExtension with private;
      Callback :
        access procedure
          (Self  : in out Extended;
           Layer : Interfaces.Unsigned_32);
   procedure Set_Collision_Layer (Instance, Arguments, Result : System.Address);

   generic
      type Extended is new Godot.PhysicsDirectBodyState3DExtension.PhysicsDirectBodyState3DExtension with private;
      Callback :
        access function
          (Self : in out Extended)
          return Interfaces.Unsigned_32;
   procedure Get_Collision_Layer (Instance, Arguments, Result : System.Address);

   generic
      type Extended is new Godot.PhysicsDirectBodyState3DExtension.PhysicsDirectBodyState3DExtension with private;
      Callback :
        access procedure
          (Self : in out Extended;
           Mask : Interfaces.Unsigned_32);
   procedure Set_Collision_Mask (Instance, Arguments, Result : System.Address);

   generic
      type Extended is new Godot.PhysicsDirectBodyState3DExtension.PhysicsDirectBodyState3DExtension with private;
      Callback :
        access function
          (Self : in out Extended)
          return Interfaces.Unsigned_32;
   procedure Get_Collision_Mask (Instance, Arguments, Result : System.Address);

   generic
      type Extended is new Godot.PhysicsDirectBodyState3DExtension.PhysicsDirectBodyState3DExtension with private;
      Callback :
        access function
          (Self : in out Extended)
          return Integer;
   procedure Get_Contact_Count (Instance, Arguments, Result : System.Address);

   generic
      type Extended is new Godot.PhysicsDirectBodyState3DExtension.PhysicsDirectBodyState3DExtension with private;
      Callback :
        access function
          (Self        : in out Extended;
           Contact_Idx : Integer)
          return Godot.Vector3;
   procedure Get_Contact_Local_Position (Instance, Arguments, Result : System.Address);

   generic
      type Extended is new Godot.PhysicsDirectBodyState3DExtension.PhysicsDirectBodyState3DExtension with private;
      Callback :
        access function
          (Self        : in out Extended;
           Contact_Idx : Integer)
          return Godot.Vector3;
   procedure Get_Contact_Local_Normal (Instance, Arguments, Result : System.Address);

   generic
      type Extended is new Godot.PhysicsDirectBodyState3DExtension.PhysicsDirectBodyState3DExtension with private;
      Callback :
        access function
          (Self        : in out Extended;
           Contact_Idx : Integer)
          return Godot.Vector3;
   procedure Get_Contact_Impulse (Instance, Arguments, Result : System.Address);

   generic
      type Extended is new Godot.PhysicsDirectBodyState3DExtension.PhysicsDirectBodyState3DExtension with private;
      Callback :
        access function
          (Self        : in out Extended;
           Contact_Idx : Integer)
          return Integer;
   procedure Get_Contact_Local_Shape (Instance, Arguments, Result : System.Address);

   generic
      type Extended is new Godot.PhysicsDirectBodyState3DExtension.PhysicsDirectBodyState3DExtension with private;
      Callback :
        access function
          (Self        : in out Extended;
           Contact_Idx : Integer)
          return Godot.Vector3;
   procedure Get_Contact_Local_Velocity_At_Position (Instance, Arguments, Result : System.Address);

   generic
      type Extended is new Godot.PhysicsDirectBodyState3DExtension.PhysicsDirectBodyState3DExtension with private;
      Callback :
        access function
          (Self        : in out Extended;
           Contact_Idx : Integer)
          return Godot.RID;
   procedure Get_Contact_Collider (Instance, Arguments, Result : System.Address);

   generic
      type Extended is new Godot.PhysicsDirectBodyState3DExtension.PhysicsDirectBodyState3DExtension with private;
      Callback :
        access function
          (Self        : in out Extended;
           Contact_Idx : Integer)
          return Godot.Vector3;
   procedure Get_Contact_Collider_Position (Instance, Arguments, Result : System.Address);

   generic
      type Extended is new Godot.PhysicsDirectBodyState3DExtension.PhysicsDirectBodyState3DExtension with private;
      Callback :
        access function
          (Self        : in out Extended;
           Contact_Idx : Integer)
          return Interfaces.Unsigned_64;
   procedure Get_Contact_Collider_Id (Instance, Arguments, Result : System.Address);

   generic
      type Extended is new Godot.PhysicsDirectBodyState3DExtension.PhysicsDirectBodyState3DExtension with private;
      Callback :
        access function
          (Self        : in out Extended;
           Contact_Idx : Integer)
          return Godot.Object.Object'Class;
   procedure Get_Contact_Collider_Object (Instance, Arguments, Result : System.Address);

   generic
      type Extended is new Godot.PhysicsDirectBodyState3DExtension.PhysicsDirectBodyState3DExtension with private;
      Callback :
        access function
          (Self        : in out Extended;
           Contact_Idx : Integer)
          return Integer;
   procedure Get_Contact_Collider_Shape (Instance, Arguments, Result : System.Address);

   generic
      type Extended is new Godot.PhysicsDirectBodyState3DExtension.PhysicsDirectBodyState3DExtension with private;
      Callback :
        access function
          (Self        : in out Extended;
           Contact_Idx : Integer)
          return Godot.Vector3;
   procedure Get_Contact_Collider_Velocity_At_Position (Instance, Arguments, Result : System.Address);

   generic
      type Extended is new Godot.PhysicsDirectBodyState3DExtension.PhysicsDirectBodyState3DExtension with private;
      Callback :
        access function
          (Self : in out Extended)
          return Float;
   procedure Get_Step (Instance, Arguments, Result : System.Address);

   generic
      type Extended is new Godot.PhysicsDirectBodyState3DExtension.PhysicsDirectBodyState3DExtension with private;
      Callback :
        access procedure
          (Self : in out Extended);
   procedure Integrate_Forces (Instance, Arguments, Result : System.Address);

   generic
      type Extended is new Godot.PhysicsDirectBodyState3DExtension.PhysicsDirectBodyState3DExtension with private;
      Callback :
        access function
          (Self : in out Extended)
          return Godot.PhysicsDirectSpaceState3D.PhysicsDirectSpaceState3D'Class;
   procedure Get_Space_State (Instance, Arguments, Result : System.Address);

end Godot.Virtuals.PhysicsDirectBodyState3DExtension;
