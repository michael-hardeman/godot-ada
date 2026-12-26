--  GENERATED from extension_api.json by tools/generate.py. DO NOT EDIT.
--  Regenerate with: make generate

with Godot.PhysicsDirectSpaceState3D;
with Godot.Runtime;
with System;
with Ada.Unchecked_Deallocation;
with System.Address_To_Access_Conversions;
with Godot.Registry;

package body Godot.PhysicsDirectBodyState3D is

   pragma Warnings (Off, "use clause for type*");
   use type Interfaces.Integer_64;
   use type Interfaces.Unsigned_8;
   pragma Warnings (On, "use clause for type*");

   function Make (Handle : System.Address; Counted : Boolean) return Godot.Wrapper'Class is
   begin
      return Result : Godot.PhysicsDirectBodyState3D.PhysicsDirectBodyState3D do
         Godot.Wrapper (Result).Handle := Handle;
         Godot.Wrapper (Result).Counted := Counted;
      end return;
   end Make;

   Get_Total_Gravity_Bind : Runtime.Method_Cache;

   function Get_Total_Gravity (Self : Godot.PhysicsDirectBodyState3D.PhysicsDirectBodyState3D) return Godot.Vector3 is
      Result : aliased Godot.Vector3;
   begin
      Runtime.Call (Get_Total_Gravity_Bind, "PhysicsDirectBodyState3D", "get_total_gravity", 3360562783,
         Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, Result'Address);
      return Result;
   end Get_Total_Gravity;

   Get_Total_Linear_Damp_Bind : Runtime.Method_Cache;

   function Get_Total_Linear_Damp (Self : Godot.PhysicsDirectBodyState3D.PhysicsDirectBodyState3D) return Float is
      Result : aliased Long_Float := 0.0;
   begin
      Runtime.Call (Get_Total_Linear_Damp_Bind, "PhysicsDirectBodyState3D", "get_total_linear_damp", 1740695150,
         Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, Result'Address);
      return Float (Result);
   end Get_Total_Linear_Damp;

   Get_Total_Angular_Damp_Bind : Runtime.Method_Cache;

   function Get_Total_Angular_Damp (Self : Godot.PhysicsDirectBodyState3D.PhysicsDirectBodyState3D) return Float is
      Result : aliased Long_Float := 0.0;
   begin
      Runtime.Call (Get_Total_Angular_Damp_Bind, "PhysicsDirectBodyState3D", "get_total_angular_damp", 1740695150,
         Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, Result'Address);
      return Float (Result);
   end Get_Total_Angular_Damp;

   Get_Center_Of_Mass_Bind : Runtime.Method_Cache;

   function Get_Center_Of_Mass (Self : Godot.PhysicsDirectBodyState3D.PhysicsDirectBodyState3D) return Godot.Vector3 is
      Result : aliased Godot.Vector3;
   begin
      Runtime.Call (Get_Center_Of_Mass_Bind, "PhysicsDirectBodyState3D", "get_center_of_mass", 3360562783,
         Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, Result'Address);
      return Result;
   end Get_Center_Of_Mass;

   Get_Center_Of_Mass_Local_Bind : Runtime.Method_Cache;

   function Get_Center_Of_Mass_Local
     (Self : Godot.PhysicsDirectBodyState3D.PhysicsDirectBodyState3D) return Godot.Vector3 is
      Result : aliased Godot.Vector3;
   begin
      Runtime.Call (Get_Center_Of_Mass_Local_Bind, "PhysicsDirectBodyState3D", "get_center_of_mass_local", 3360562783,
         Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, Result'Address);
      return Result;
   end Get_Center_Of_Mass_Local;

   Get_Principal_Inertia_Axes_Bind : Runtime.Method_Cache;

   function Get_Principal_Inertia_Axes
     (Self : Godot.PhysicsDirectBodyState3D.PhysicsDirectBodyState3D) return Godot.Basis is
      Result : aliased Godot.Basis;
   begin
      Runtime.Call (Get_Principal_Inertia_Axes_Bind, "PhysicsDirectBodyState3D", "get_principal_inertia_axes",
         2716978435, Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, Result'Address);
      return Result;
   end Get_Principal_Inertia_Axes;

   Get_Inverse_Mass_Bind : Runtime.Method_Cache;

   function Get_Inverse_Mass (Self : Godot.PhysicsDirectBodyState3D.PhysicsDirectBodyState3D) return Float is
      Result : aliased Long_Float := 0.0;
   begin
      Runtime.Call (Get_Inverse_Mass_Bind, "PhysicsDirectBodyState3D", "get_inverse_mass", 1740695150,
         Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, Result'Address);
      return Float (Result);
   end Get_Inverse_Mass;

   Get_Inverse_Inertia_Bind : Runtime.Method_Cache;

   function Get_Inverse_Inertia (Self : Godot.PhysicsDirectBodyState3D.PhysicsDirectBodyState3D) return Godot.Vector3 is
      Result : aliased Godot.Vector3;
   begin
      Runtime.Call (Get_Inverse_Inertia_Bind, "PhysicsDirectBodyState3D", "get_inverse_inertia", 3360562783,
         Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, Result'Address);
      return Result;
   end Get_Inverse_Inertia;

   Get_Inverse_Inertia_Tensor_Bind : Runtime.Method_Cache;

   function Get_Inverse_Inertia_Tensor
     (Self : Godot.PhysicsDirectBodyState3D.PhysicsDirectBodyState3D) return Godot.Basis is
      Result : aliased Godot.Basis;
   begin
      Runtime.Call (Get_Inverse_Inertia_Tensor_Bind, "PhysicsDirectBodyState3D", "get_inverse_inertia_tensor",
         2716978435, Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, Result'Address);
      return Result;
   end Get_Inverse_Inertia_Tensor;

   Set_Linear_Velocity_Bind : Runtime.Method_Cache;

   procedure Set_Linear_Velocity
     (Self     : Godot.PhysicsDirectBodyState3D.PhysicsDirectBodyState3D;
      Velocity : Godot.Vector3) is
      Velocity_Argument : aliased constant Godot.Vector3 := Velocity;
   begin
      Runtime.Call (Set_Linear_Velocity_Bind, "PhysicsDirectBodyState3D", "set_linear_velocity", 3460891852,
         Runtime.Not_Null (Godot.Handle (Self)), [Velocity_Argument'Address], System.Null_Address);
   end Set_Linear_Velocity;

   Get_Linear_Velocity_Bind : Runtime.Method_Cache;

   function Get_Linear_Velocity (Self : Godot.PhysicsDirectBodyState3D.PhysicsDirectBodyState3D) return Godot.Vector3 is
      Result : aliased Godot.Vector3;
   begin
      Runtime.Call (Get_Linear_Velocity_Bind, "PhysicsDirectBodyState3D", "get_linear_velocity", 3360562783,
         Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, Result'Address);
      return Result;
   end Get_Linear_Velocity;

   Set_Angular_Velocity_Bind : Runtime.Method_Cache;

   procedure Set_Angular_Velocity
     (Self     : Godot.PhysicsDirectBodyState3D.PhysicsDirectBodyState3D;
      Velocity : Godot.Vector3) is
      Velocity_Argument : aliased constant Godot.Vector3 := Velocity;
   begin
      Runtime.Call (Set_Angular_Velocity_Bind, "PhysicsDirectBodyState3D", "set_angular_velocity", 3460891852,
         Runtime.Not_Null (Godot.Handle (Self)), [Velocity_Argument'Address], System.Null_Address);
   end Set_Angular_Velocity;

   Get_Angular_Velocity_Bind : Runtime.Method_Cache;

   function Get_Angular_Velocity
     (Self : Godot.PhysicsDirectBodyState3D.PhysicsDirectBodyState3D) return Godot.Vector3 is
      Result : aliased Godot.Vector3;
   begin
      Runtime.Call (Get_Angular_Velocity_Bind, "PhysicsDirectBodyState3D", "get_angular_velocity", 3360562783,
         Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, Result'Address);
      return Result;
   end Get_Angular_Velocity;

   Set_Transform_Bind : Runtime.Method_Cache;

   procedure Set_Transform
     (Self      : Godot.PhysicsDirectBodyState3D.PhysicsDirectBodyState3D;
      Transform : Godot.Transform3D) is
      Transform_Argument : aliased constant Godot.Transform3D := Transform;
   begin
      Runtime.Call (Set_Transform_Bind, "PhysicsDirectBodyState3D", "set_transform", 2952846383,
         Runtime.Not_Null (Godot.Handle (Self)), [Transform_Argument'Address], System.Null_Address);
   end Set_Transform;

   Get_Transform_Bind : Runtime.Method_Cache;

   function Get_Transform (Self : Godot.PhysicsDirectBodyState3D.PhysicsDirectBodyState3D) return Godot.Transform3D is
      Result : aliased Godot.Transform3D;
   begin
      Runtime.Call (Get_Transform_Bind, "PhysicsDirectBodyState3D", "get_transform", 3229777777,
         Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, Result'Address);
      return Result;
   end Get_Transform;

   Get_Velocity_At_Local_Position_Bind : Runtime.Method_Cache;

   function Get_Velocity_At_Local_Position
     (Self           : Godot.PhysicsDirectBodyState3D.PhysicsDirectBodyState3D;
      Local_Position : Godot.Vector3) return Godot.Vector3 is
      Local_Position_Argument : aliased constant Godot.Vector3 := Local_Position;
      Result : aliased Godot.Vector3;
   begin
      Runtime.Call (Get_Velocity_At_Local_Position_Bind, "PhysicsDirectBodyState3D", "get_velocity_at_local_position",
         192990374, Runtime.Not_Null (Godot.Handle (Self)), [Local_Position_Argument'Address], Result'Address);
      return Result;
   end Get_Velocity_At_Local_Position;

   Apply_Central_Impulse_Bind : Runtime.Method_Cache;

   procedure Apply_Central_Impulse
     (Self    : Godot.PhysicsDirectBodyState3D.PhysicsDirectBodyState3D;
      Impulse : Godot.Vector3 := Godot.Vector3'(0.0, 0.0, 0.0)) is
      Impulse_Argument : aliased constant Godot.Vector3 := Impulse;
   begin
      Runtime.Call (Apply_Central_Impulse_Bind, "PhysicsDirectBodyState3D", "apply_central_impulse", 2007698547,
         Runtime.Not_Null (Godot.Handle (Self)), [Impulse_Argument'Address], System.Null_Address);
   end Apply_Central_Impulse;

   Apply_Impulse_Bind : Runtime.Method_Cache;

   procedure Apply_Impulse
     (Self     : Godot.PhysicsDirectBodyState3D.PhysicsDirectBodyState3D;
      Impulse  : Godot.Vector3;
      Position : Godot.Vector3 := Godot.Vector3'(0.0, 0.0, 0.0)) is
      Impulse_Argument : aliased constant Godot.Vector3 := Impulse;
      Position_Argument : aliased constant Godot.Vector3 := Position;
   begin
      Runtime.Call (Apply_Impulse_Bind, "PhysicsDirectBodyState3D", "apply_impulse", 2754756483,
         Runtime.Not_Null (Godot.Handle (Self)), [Impulse_Argument'Address, Position_Argument'Address],
         System.Null_Address);
   end Apply_Impulse;

   Apply_Torque_Impulse_Bind : Runtime.Method_Cache;

   procedure Apply_Torque_Impulse
     (Self    : Godot.PhysicsDirectBodyState3D.PhysicsDirectBodyState3D;
      Impulse : Godot.Vector3) is
      Impulse_Argument : aliased constant Godot.Vector3 := Impulse;
   begin
      Runtime.Call (Apply_Torque_Impulse_Bind, "PhysicsDirectBodyState3D", "apply_torque_impulse", 3460891852,
         Runtime.Not_Null (Godot.Handle (Self)), [Impulse_Argument'Address], System.Null_Address);
   end Apply_Torque_Impulse;

   Apply_Central_Force_Bind : Runtime.Method_Cache;

   procedure Apply_Central_Force
     (Self  : Godot.PhysicsDirectBodyState3D.PhysicsDirectBodyState3D;
      Force : Godot.Vector3 := Godot.Vector3'(0.0, 0.0, 0.0)) is
      Force_Argument : aliased constant Godot.Vector3 := Force;
   begin
      Runtime.Call (Apply_Central_Force_Bind, "PhysicsDirectBodyState3D", "apply_central_force", 2007698547,
         Runtime.Not_Null (Godot.Handle (Self)), [Force_Argument'Address], System.Null_Address);
   end Apply_Central_Force;

   Apply_Force_Bind : Runtime.Method_Cache;

   procedure Apply_Force
     (Self     : Godot.PhysicsDirectBodyState3D.PhysicsDirectBodyState3D;
      Force    : Godot.Vector3;
      Position : Godot.Vector3 := Godot.Vector3'(0.0, 0.0, 0.0)) is
      Force_Argument : aliased constant Godot.Vector3 := Force;
      Position_Argument : aliased constant Godot.Vector3 := Position;
   begin
      Runtime.Call (Apply_Force_Bind, "PhysicsDirectBodyState3D", "apply_force", 2754756483,
         Runtime.Not_Null (Godot.Handle (Self)), [Force_Argument'Address, Position_Argument'Address],
         System.Null_Address);
   end Apply_Force;

   Apply_Torque_Bind : Runtime.Method_Cache;

   procedure Apply_Torque (Self : Godot.PhysicsDirectBodyState3D.PhysicsDirectBodyState3D; Torque : Godot.Vector3) is
      Torque_Argument : aliased constant Godot.Vector3 := Torque;
   begin
      Runtime.Call (Apply_Torque_Bind, "PhysicsDirectBodyState3D", "apply_torque", 3460891852,
         Runtime.Not_Null (Godot.Handle (Self)), [Torque_Argument'Address], System.Null_Address);
   end Apply_Torque;

   Add_Constant_Central_Force_Bind : Runtime.Method_Cache;

   procedure Add_Constant_Central_Force
     (Self  : Godot.PhysicsDirectBodyState3D.PhysicsDirectBodyState3D;
      Force : Godot.Vector3 := Godot.Vector3'(0.0, 0.0, 0.0)) is
      Force_Argument : aliased constant Godot.Vector3 := Force;
   begin
      Runtime.Call (Add_Constant_Central_Force_Bind, "PhysicsDirectBodyState3D", "add_constant_central_force",
         2007698547, Runtime.Not_Null (Godot.Handle (Self)), [Force_Argument'Address], System.Null_Address);
   end Add_Constant_Central_Force;

   Add_Constant_Force_Bind : Runtime.Method_Cache;

   procedure Add_Constant_Force
     (Self     : Godot.PhysicsDirectBodyState3D.PhysicsDirectBodyState3D;
      Force    : Godot.Vector3;
      Position : Godot.Vector3 := Godot.Vector3'(0.0, 0.0, 0.0)) is
      Force_Argument : aliased constant Godot.Vector3 := Force;
      Position_Argument : aliased constant Godot.Vector3 := Position;
   begin
      Runtime.Call (Add_Constant_Force_Bind, "PhysicsDirectBodyState3D", "add_constant_force", 2754756483,
         Runtime.Not_Null (Godot.Handle (Self)), [Force_Argument'Address, Position_Argument'Address],
         System.Null_Address);
   end Add_Constant_Force;

   Add_Constant_Torque_Bind : Runtime.Method_Cache;

   procedure Add_Constant_Torque
     (Self   : Godot.PhysicsDirectBodyState3D.PhysicsDirectBodyState3D;
      Torque : Godot.Vector3) is
      Torque_Argument : aliased constant Godot.Vector3 := Torque;
   begin
      Runtime.Call (Add_Constant_Torque_Bind, "PhysicsDirectBodyState3D", "add_constant_torque", 3460891852,
         Runtime.Not_Null (Godot.Handle (Self)), [Torque_Argument'Address], System.Null_Address);
   end Add_Constant_Torque;

   Set_Constant_Force_Bind : Runtime.Method_Cache;

   procedure Set_Constant_Force
     (Self  : Godot.PhysicsDirectBodyState3D.PhysicsDirectBodyState3D;
      Force : Godot.Vector3) is
      Force_Argument : aliased constant Godot.Vector3 := Force;
   begin
      Runtime.Call (Set_Constant_Force_Bind, "PhysicsDirectBodyState3D", "set_constant_force", 3460891852,
         Runtime.Not_Null (Godot.Handle (Self)), [Force_Argument'Address], System.Null_Address);
   end Set_Constant_Force;

   Get_Constant_Force_Bind : Runtime.Method_Cache;

   function Get_Constant_Force (Self : Godot.PhysicsDirectBodyState3D.PhysicsDirectBodyState3D) return Godot.Vector3 is
      Result : aliased Godot.Vector3;
   begin
      Runtime.Call (Get_Constant_Force_Bind, "PhysicsDirectBodyState3D", "get_constant_force", 3360562783,
         Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, Result'Address);
      return Result;
   end Get_Constant_Force;

   Set_Constant_Torque_Bind : Runtime.Method_Cache;

   procedure Set_Constant_Torque
     (Self   : Godot.PhysicsDirectBodyState3D.PhysicsDirectBodyState3D;
      Torque : Godot.Vector3) is
      Torque_Argument : aliased constant Godot.Vector3 := Torque;
   begin
      Runtime.Call (Set_Constant_Torque_Bind, "PhysicsDirectBodyState3D", "set_constant_torque", 3460891852,
         Runtime.Not_Null (Godot.Handle (Self)), [Torque_Argument'Address], System.Null_Address);
   end Set_Constant_Torque;

   Get_Constant_Torque_Bind : Runtime.Method_Cache;

   function Get_Constant_Torque (Self : Godot.PhysicsDirectBodyState3D.PhysicsDirectBodyState3D) return Godot.Vector3 is
      Result : aliased Godot.Vector3;
   begin
      Runtime.Call (Get_Constant_Torque_Bind, "PhysicsDirectBodyState3D", "get_constant_torque", 3360562783,
         Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, Result'Address);
      return Result;
   end Get_Constant_Torque;

   Set_Sleep_State_Bind : Runtime.Method_Cache;

   procedure Set_Sleep_State (Self : Godot.PhysicsDirectBodyState3D.PhysicsDirectBodyState3D; Enabled : Boolean) is
      Enabled_Argument : aliased constant Interfaces.Unsigned_8 := Boolean'Pos (Enabled);
   begin
      Runtime.Call (Set_Sleep_State_Bind, "PhysicsDirectBodyState3D", "set_sleep_state", 2586408642,
         Runtime.Not_Null (Godot.Handle (Self)), [Enabled_Argument'Address], System.Null_Address);
   end Set_Sleep_State;

   Is_Sleeping_Bind : Runtime.Method_Cache;

   function Is_Sleeping (Self : Godot.PhysicsDirectBodyState3D.PhysicsDirectBodyState3D) return Boolean is
      Result : aliased Interfaces.Unsigned_8 := 0;
   begin
      Runtime.Call (Is_Sleeping_Bind, "PhysicsDirectBodyState3D", "is_sleeping", 36873697,
         Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, Result'Address);
      return Result /= 0;
   end Is_Sleeping;

   Set_Collision_Layer_Bind : Runtime.Method_Cache;

   procedure Set_Collision_Layer
     (Self  : Godot.PhysicsDirectBodyState3D.PhysicsDirectBodyState3D;
      Layer : Interfaces.Unsigned_32) is
      Layer_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Layer);
   begin
      Runtime.Call (Set_Collision_Layer_Bind, "PhysicsDirectBodyState3D", "set_collision_layer", 1286410249,
         Runtime.Not_Null (Godot.Handle (Self)), [Layer_Argument'Address], System.Null_Address);
   end Set_Collision_Layer;

   Get_Collision_Layer_Bind : Runtime.Method_Cache;

   function Get_Collision_Layer
     (Self : Godot.PhysicsDirectBodyState3D.PhysicsDirectBodyState3D) return Interfaces.Unsigned_32 is
      Result : aliased Interfaces.Integer_64 := 0;
   begin
      Runtime.Call (Get_Collision_Layer_Bind, "PhysicsDirectBodyState3D", "get_collision_layer", 3905245786,
         Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, Result'Address);
      return Interfaces.Unsigned_32 (Result);
   end Get_Collision_Layer;

   Set_Collision_Mask_Bind : Runtime.Method_Cache;

   procedure Set_Collision_Mask
     (Self : Godot.PhysicsDirectBodyState3D.PhysicsDirectBodyState3D;
      Mask : Interfaces.Unsigned_32) is
      Mask_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Mask);
   begin
      Runtime.Call (Set_Collision_Mask_Bind, "PhysicsDirectBodyState3D", "set_collision_mask", 1286410249,
         Runtime.Not_Null (Godot.Handle (Self)), [Mask_Argument'Address], System.Null_Address);
   end Set_Collision_Mask;

   Get_Collision_Mask_Bind : Runtime.Method_Cache;

   function Get_Collision_Mask
     (Self : Godot.PhysicsDirectBodyState3D.PhysicsDirectBodyState3D) return Interfaces.Unsigned_32 is
      Result : aliased Interfaces.Integer_64 := 0;
   begin
      Runtime.Call (Get_Collision_Mask_Bind, "PhysicsDirectBodyState3D", "get_collision_mask", 3905245786,
         Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, Result'Address);
      return Interfaces.Unsigned_32 (Result);
   end Get_Collision_Mask;

   Get_Contact_Count_Bind : Runtime.Method_Cache;

   function Get_Contact_Count (Self : Godot.PhysicsDirectBodyState3D.PhysicsDirectBodyState3D) return Integer is
      Result : aliased Interfaces.Integer_64 := 0;
   begin
      Runtime.Call (Get_Contact_Count_Bind, "PhysicsDirectBodyState3D", "get_contact_count", 3905245786,
         Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, Result'Address);
      return Integer (Result);
   end Get_Contact_Count;

   Get_Contact_Local_Position_Bind : Runtime.Method_Cache;

   function Get_Contact_Local_Position
     (Self        : Godot.PhysicsDirectBodyState3D.PhysicsDirectBodyState3D;
      Contact_Idx : Integer) return Godot.Vector3 is
      Contact_Idx_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Contact_Idx);
      Result : aliased Godot.Vector3;
   begin
      Runtime.Call (Get_Contact_Local_Position_Bind, "PhysicsDirectBodyState3D", "get_contact_local_position",
         711720468, Runtime.Not_Null (Godot.Handle (Self)), [Contact_Idx_Argument'Address], Result'Address);
      return Result;
   end Get_Contact_Local_Position;

   Get_Contact_Local_Normal_Bind : Runtime.Method_Cache;

   function Get_Contact_Local_Normal
     (Self        : Godot.PhysicsDirectBodyState3D.PhysicsDirectBodyState3D;
      Contact_Idx : Integer) return Godot.Vector3 is
      Contact_Idx_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Contact_Idx);
      Result : aliased Godot.Vector3;
   begin
      Runtime.Call (Get_Contact_Local_Normal_Bind, "PhysicsDirectBodyState3D", "get_contact_local_normal", 711720468,
         Runtime.Not_Null (Godot.Handle (Self)), [Contact_Idx_Argument'Address], Result'Address);
      return Result;
   end Get_Contact_Local_Normal;

   Get_Contact_Impulse_Bind : Runtime.Method_Cache;

   function Get_Contact_Impulse
     (Self        : Godot.PhysicsDirectBodyState3D.PhysicsDirectBodyState3D;
      Contact_Idx : Integer) return Godot.Vector3 is
      Contact_Idx_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Contact_Idx);
      Result : aliased Godot.Vector3;
   begin
      Runtime.Call (Get_Contact_Impulse_Bind, "PhysicsDirectBodyState3D", "get_contact_impulse", 711720468,
         Runtime.Not_Null (Godot.Handle (Self)), [Contact_Idx_Argument'Address], Result'Address);
      return Result;
   end Get_Contact_Impulse;

   Get_Contact_Local_Shape_Bind : Runtime.Method_Cache;

   function Get_Contact_Local_Shape
     (Self        : Godot.PhysicsDirectBodyState3D.PhysicsDirectBodyState3D;
      Contact_Idx : Integer) return Integer is
      Contact_Idx_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Contact_Idx);
      Result : aliased Interfaces.Integer_64 := 0;
   begin
      Runtime.Call (Get_Contact_Local_Shape_Bind, "PhysicsDirectBodyState3D", "get_contact_local_shape", 923996154,
         Runtime.Not_Null (Godot.Handle (Self)), [Contact_Idx_Argument'Address], Result'Address);
      return Integer (Result);
   end Get_Contact_Local_Shape;

   Get_Contact_Local_Velocity_At_Position_Bind : Runtime.Method_Cache;

   function Get_Contact_Local_Velocity_At_Position
     (Self        : Godot.PhysicsDirectBodyState3D.PhysicsDirectBodyState3D;
      Contact_Idx : Integer) return Godot.Vector3 is
      Contact_Idx_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Contact_Idx);
      Result : aliased Godot.Vector3;
   begin
      Runtime.Call (Get_Contact_Local_Velocity_At_Position_Bind, "PhysicsDirectBodyState3D",
         "get_contact_local_velocity_at_position", 711720468, Runtime.Not_Null (Godot.Handle (Self)),
         [Contact_Idx_Argument'Address], Result'Address);
      return Result;
   end Get_Contact_Local_Velocity_At_Position;

   Get_Contact_Collider_Bind : Runtime.Method_Cache;

   function Get_Contact_Collider
     (Self        : Godot.PhysicsDirectBodyState3D.PhysicsDirectBodyState3D;
      Contact_Idx : Integer) return Godot.RID is
      Contact_Idx_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Contact_Idx);
      Result : aliased Godot.RID;
   begin
      Runtime.Call (Get_Contact_Collider_Bind, "PhysicsDirectBodyState3D", "get_contact_collider", 495598643,
         Runtime.Not_Null (Godot.Handle (Self)), [Contact_Idx_Argument'Address], Result'Address);
      return Result;
   end Get_Contact_Collider;

   Get_Contact_Collider_Position_Bind : Runtime.Method_Cache;

   function Get_Contact_Collider_Position
     (Self        : Godot.PhysicsDirectBodyState3D.PhysicsDirectBodyState3D;
      Contact_Idx : Integer) return Godot.Vector3 is
      Contact_Idx_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Contact_Idx);
      Result : aliased Godot.Vector3;
   begin
      Runtime.Call (Get_Contact_Collider_Position_Bind, "PhysicsDirectBodyState3D", "get_contact_collider_position",
         711720468, Runtime.Not_Null (Godot.Handle (Self)), [Contact_Idx_Argument'Address], Result'Address);
      return Result;
   end Get_Contact_Collider_Position;

   Get_Contact_Collider_Id_Bind : Runtime.Method_Cache;

   function Get_Contact_Collider_Id
     (Self        : Godot.PhysicsDirectBodyState3D.PhysicsDirectBodyState3D;
      Contact_Idx : Integer) return Interfaces.Unsigned_64 is
      Contact_Idx_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Contact_Idx);
      Result : aliased Interfaces.Integer_64 := 0;
   begin
      Runtime.Call (Get_Contact_Collider_Id_Bind, "PhysicsDirectBodyState3D", "get_contact_collider_id", 923996154,
         Runtime.Not_Null (Godot.Handle (Self)), [Contact_Idx_Argument'Address], Result'Address);
      return Runtime.To_Unsigned_64 (Result);
   end Get_Contact_Collider_Id;

   Get_Contact_Collider_Object_Bind : Runtime.Method_Cache;

   function Get_Contact_Collider_Object
     (Self        : Godot.PhysicsDirectBodyState3D.PhysicsDirectBodyState3D;
      Contact_Idx : Integer) return Godot.Object.Object'Class is
      Contact_Idx_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Contact_Idx);
      Result : aliased System.Address := System.Null_Address;
   begin
      Runtime.Call (Get_Contact_Collider_Object_Bind, "PhysicsDirectBodyState3D", "get_contact_collider_object",
         3332903315, Runtime.Not_Null (Godot.Handle (Self)), [Contact_Idx_Argument'Address], Result'Address);
      return Godot.Object.Object'Class (Runtime.Wrap (Result, Godot.Object.Object'Tag, Owned => False));
   end Get_Contact_Collider_Object;

   Get_Contact_Collider_Shape_Bind : Runtime.Method_Cache;

   function Get_Contact_Collider_Shape
     (Self        : Godot.PhysicsDirectBodyState3D.PhysicsDirectBodyState3D;
      Contact_Idx : Integer) return Integer is
      Contact_Idx_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Contact_Idx);
      Result : aliased Interfaces.Integer_64 := 0;
   begin
      Runtime.Call (Get_Contact_Collider_Shape_Bind, "PhysicsDirectBodyState3D", "get_contact_collider_shape",
         923996154, Runtime.Not_Null (Godot.Handle (Self)), [Contact_Idx_Argument'Address], Result'Address);
      return Integer (Result);
   end Get_Contact_Collider_Shape;

   Get_Contact_Collider_Velocity_At_Position_Bind : Runtime.Method_Cache;

   function Get_Contact_Collider_Velocity_At_Position
     (Self        : Godot.PhysicsDirectBodyState3D.PhysicsDirectBodyState3D;
      Contact_Idx : Integer) return Godot.Vector3 is
      Contact_Idx_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Contact_Idx);
      Result : aliased Godot.Vector3;
   begin
      Runtime.Call (Get_Contact_Collider_Velocity_At_Position_Bind, "PhysicsDirectBodyState3D",
         "get_contact_collider_velocity_at_position", 711720468, Runtime.Not_Null (Godot.Handle (Self)),
         [Contact_Idx_Argument'Address], Result'Address);
      return Result;
   end Get_Contact_Collider_Velocity_At_Position;

   Get_Step_Bind : Runtime.Method_Cache;

   function Get_Step (Self : Godot.PhysicsDirectBodyState3D.PhysicsDirectBodyState3D) return Float is
      Result : aliased Long_Float := 0.0;
   begin
      Runtime.Call (Get_Step_Bind, "PhysicsDirectBodyState3D", "get_step", 1740695150,
         Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, Result'Address);
      return Float (Result);
   end Get_Step;

   Integrate_Forces_Bind : Runtime.Method_Cache;

   procedure Integrate_Forces (Self : Godot.PhysicsDirectBodyState3D.PhysicsDirectBodyState3D) is
   begin
      Runtime.Call (Integrate_Forces_Bind, "PhysicsDirectBodyState3D", "integrate_forces", 3218959716,
         Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, System.Null_Address);
   end Integrate_Forces;

   Get_Space_State_Bind : Runtime.Method_Cache;

   function Get_Space_State
     (Self : Godot.PhysicsDirectBodyState3D.PhysicsDirectBodyState3D)
     return Godot.PhysicsDirectSpaceState3D.PhysicsDirectSpaceState3D'Class is
      Result : aliased System.Address := System.Null_Address;
   begin
      Runtime.Call (Get_Space_State_Bind, "PhysicsDirectBodyState3D", "get_space_state", 2069328350,
         Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, Result'Address);
      return Godot.PhysicsDirectSpaceState3D.PhysicsDirectSpaceState3D'Class (Runtime.Wrap (Result,
         Godot.PhysicsDirectSpaceState3D.PhysicsDirectSpaceState3D'Tag, Owned => False));
   end Get_Space_State;

   package body Extension is

      package Conversions is new System.Address_To_Access_Conversions (Extended);
      procedure Deallocate is new Ada.Unchecked_Deallocation (Extended, Conversions.Object_Pointer);

      Class : Registry.Class_Access;

      --  The typed generics' registrations, run by Register; or at once, for one instantiated after it.
      type Registration is access procedure;
      type Queued;
      type Queued_Access is access Queued;
      type Queued is record
         Run  : Registration;
         Next : Queued_Access;
      end record;
      First_Queued, Last_Queued : Queued_Access;

      procedure Enqueue (Run : Registration) is
         Item : constant Queued_Access := new Queued'(Run => Run, Next => null);
      begin
         if Last_Queued = null then
            First_Queued := Item;
         else
            Last_Queued.Next := Item;
         end if;
         Last_Queued := Item;
         if Registry."/=" (Class, null) then
            Run.all;
         end if;
      end Enqueue;

      procedure Run_Queued is
         Item : Queued_Access := First_Queued;
      begin
         while Item /= null loop
            Item.Run.all;
            Item := Item.Next;
         end loop;
      end Run_Queued;

      function New_Instance (Object : System.Address) return System.Address is
         Instance : constant Conversions.Object_Pointer := new Extended;
      begin
         Godot.Wrapper (Instance.all).Handle := Object;
         return Conversions.To_Address (Instance);
      end New_Instance;

      pragma Warnings (Off, "*is not modified, could be declared constant");
      Notification_Callback : access procedure (Self : in out Extended; What : Integer) := Notification;
      pragma Warnings (On, "*is not modified, could be declared constant");

      procedure Notify (Instance : System.Address; What : Integer) is
      begin
         Notification_Callback (Conversions.To_Pointer (Instance).all, What);
      end Notify;

      procedure Free_Instance (Instance : System.Address) is
         Pointer : Conversions.Object_Pointer := Conversions.To_Pointer (Instance);
      begin
         Godot.Wrapper (Pointer.all).Handle := System.Null_Address;
         Deallocate (Pointer);
      end Free_Instance;


      procedure Register is
      begin
         Class := Registry.New_Class (Name, "PhysicsDirectBodyState3D", New_Instance'Unrestricted_Access,
           Free_Instance'Unrestricted_Access, Runs_In_Editor);
         if Notification /= null then
            Registry.Set_Notification (Class, Notify'Unrestricted_Access);
         end if;
         Registry.Register (Class);
         Run_Queued;
      end Register;

      procedure Add_Signal
        (Signal    : Standard.String;
         Arguments : Godot.Signals.Argument_List := Godot.Signals.NO_ARGUMENTS) is
      begin
         Registry.Add_Signal (Class, Signal, Arguments);
      end Add_Signal;

      type Method_Handler is new Godot.Callables.Handler with record
         Object : System.Address;
         Run    : Method;
      end record;

      overriding procedure Call
        (Self : in out Method_Handler; Arguments : Godot.Variant_Array; Result : in out Godot.Variant);

      overriding procedure Call
        (Self : in out Method_Handler; Arguments : Godot.Variant_Array; Result : in out Godot.Variant)
      is
         pragma Unreferenced (Result);
         Instance : constant System.Address := Registry.Instance_Of (Self.Object, Class);
      begin
         if System."=" (Instance, System.Null_Address) then
            raise Godot.Godot_Error with Name & ": the object of this Callable is gone";
         end if;
         Self.Run (Conversions.To_Pointer (Instance).all, Arguments);
      end Call;

      type Procedure_Binding is new Registry.Method_Binding with record
         Call : Method;
      end record;

      overriding procedure Invoke
        (Self      : Procedure_Binding;
         Instance  : System.Address;
         Arguments : Godot.Variant_Array;
         Result    : in out Godot.Variant);

      overriding procedure Invoke
        (Self      : Procedure_Binding;
         Instance  : System.Address;
         Arguments : Godot.Variant_Array;
         Result    : in out Godot.Variant)
      is
         pragma Unreferenced (Result);
      begin
         Self.Call (Conversions.To_Pointer (Instance).all, Arguments);
      end Invoke;

      type Function_Binding is new Registry.Method_Binding with record
         Call : Function_Method;
      end record;

      overriding procedure Invoke
        (Self      : Function_Binding;
         Instance  : System.Address;
         Arguments : Godot.Variant_Array;
         Result    : in out Godot.Variant);

      overriding procedure Invoke
        (Self      : Function_Binding;
         Instance  : System.Address;
         Arguments : Godot.Variant_Array;
         Result    : in out Godot.Variant) is
      begin
         Self.Call (Conversions.To_Pointer (Instance).all, Arguments, Result);
      end Invoke;

      type Getter_Binding is new Registry.Method_Binding with record
         Get : Getter;
      end record;

      overriding procedure Invoke
        (Self      : Getter_Binding;
         Instance  : System.Address;
         Arguments : Godot.Variant_Array;
         Result    : in out Godot.Variant);

      overriding procedure Invoke
        (Self      : Getter_Binding;
         Instance  : System.Address;
         Arguments : Godot.Variant_Array;
         Result    : in out Godot.Variant)
      is
         pragma Unreferenced (Arguments);
      begin
         Result := Self.Get (Conversions.To_Pointer (Instance).all);
      end Invoke;

      type Setter_Binding is new Registry.Method_Binding with record
         Set : Setter;
      end record;

      overriding procedure Invoke
        (Self      : Setter_Binding;
         Instance  : System.Address;
         Arguments : Godot.Variant_Array;
         Result    : in out Godot.Variant);

      overriding procedure Invoke
        (Self      : Setter_Binding;
         Instance  : System.Address;
         Arguments : Godot.Variant_Array;
         Result    : in out Godot.Variant)
      is
         pragma Unreferenced (Result);
      begin
         Self.Set (Conversions.To_Pointer (Instance).all, Arguments (Arguments'First));
      end Invoke;

      procedure Add_Method
        (Method_Name : Standard.String;
         Call        : not null Method;
         Arguments   : Godot.Signals.Argument_List := Godot.Signals.NO_ARGUMENTS;
         Defaults    : Godot.Variant_Array := Godot.NO_VARIANTS) is
      begin
         Registry.Add_Method
           (Class, Method_Name, new Procedure_Binding'(Call => Call), Arguments, Returns => False,
            Result => Godot.TYPE_NIL, Defaults => Defaults);
      end Add_Method;

      procedure Add_Method
        (Method_Name : Standard.String;
         Call        : not null Function_Method;
         Arguments   : Godot.Signals.Argument_List := Godot.Signals.NO_ARGUMENTS;
         Result      : Godot.Variant_Type := Godot.TYPE_NIL;
         Defaults    : Godot.Variant_Array := Godot.NO_VARIANTS) is
      begin
         Registry.Add_Method
           (Class, Method_Name, new Function_Binding'(Call => Call), Arguments, Returns => True,
            Result => Result, Defaults => Defaults);
      end Add_Method;

      procedure Add_Static_Method
        (Method_Name : Standard.String;
         Call        : not null Godot.Callables.Procedure_Access;
         Arguments   : Godot.Signals.Argument_List := Godot.Signals.NO_ARGUMENTS;
         Defaults    : Godot.Variant_Array := Godot.NO_VARIANTS) is
      begin
         Registry.Add_Static_Method (Class, Method_Name, Call, Arguments, Defaults);
      end Add_Static_Method;

      procedure Add_Static_Method
        (Method_Name : Standard.String;
         Call        : not null Godot.Callables.Function_Access;
         Arguments   : Godot.Signals.Argument_List := Godot.Signals.NO_ARGUMENTS;
         Result      : Godot.Variant_Type := Godot.TYPE_NIL;
         Defaults    : Godot.Variant_Array := Godot.NO_VARIANTS) is
      begin
         Registry.Add_Static_Method (Class, Method_Name, Call, Arguments, Result, Defaults);
      end Add_Static_Method;

      procedure Add_Property
        (Property    : Standard.String;
         Kind        : Godot.Variant_Type;
         Get         : not null Getter;
         Set         : Setter := null;
         Hint        : Godot.Global_Scope.PropertyHint := Godot.Global_Scope.PROPERTY_HINT_NONE;
         Hint_String : Standard.String := "";
         Usage       : Godot.Global_Scope.PropertyUsageFlags := Godot.Global_Scope.PROPERTY_USAGE_DEFAULT) is
      begin
         Registry.Add_Method
           (Class, "get_" & Property, new Getter_Binding'(Get => Get), Godot.Signals.NO_ARGUMENTS,
            Returns => True, Result => Kind);
         if Set /= null then
            Registry.Add_Method
              (Class, "set_" & Property, new Setter_Binding'(Set => Set), [("value", Kind)],
               Returns => False, Result => Godot.TYPE_NIL);
         end if;
         Registry.Add_Property
           (Class, Property, Kind, Interfaces.Unsigned_32 (Godot.Global_Scope.PropertyHint'Enum_Rep (Hint)),
            Hint_String, Interfaces.Unsigned_32 (Usage), (if Set = null then "" else "set_" & Property),
            "get_" & Property);
      end Add_Property;

      function To_Callable (Self : Extended; Call : not null Method) return Godot.Callable is
        (Godot.Callables.To_Callable
           (Method_Handler'(Object => Godot.Handle (Self), Run => Call), Target => Self));

      function Get (Item : Godot.Wrapper'Class) return access Extended is
        (Conversions.To_Pointer (Registry.Instance_Of (Godot.Handle (Item), Class)));

      package body Property is

         type Pointer_1 is access all Value;

         function Get_Thunk (Self : Extended) return Godot.Variant is (To_Variant (Get (Self)));

         procedure Set_Thunk (Self : in out Extended; Item : Godot.Variant) is
         begin
            Set (Self, From_Variant (Item));
         end Set_Thunk;

         procedure Add_To_Class is
         begin
            Add_Property
              (Property_Name, Kind_Of (Pointer_1'(null)), Get_Thunk'Unrestricted_Access,
               Set_Thunk'Unrestricted_Access, Hint, Hint_String, Usage);
         end Add_To_Class;

      begin
         Enqueue (Add_To_Class'Unrestricted_Access);
      end Property;

      package body Read_Only_Property is

         type Pointer_1 is access all Value;

         function Get_Thunk (Self : Extended) return Godot.Variant is (To_Variant (Get (Self)));

         procedure Add_To_Class is
         begin
            Add_Property
              (Property_Name, Kind_Of (Pointer_1'(null)), Get_Thunk'Unrestricted_Access,
               null, Hint, Hint_String, Usage);
         end Add_To_Class;

      begin
         Enqueue (Add_To_Class'Unrestricted_Access);
      end Read_Only_Property;

      package body Function_0 is

         type Pointer_0 is access all Result_Type;

         procedure Thunk
           (Self : in out Extended; Arguments : Godot.Variant_Array; Value : in out Godot.Variant) is
            pragma Unreferenced (Arguments);
         begin
            Value := To_Variant (Result_Type'(Call (Self)));
         end Thunk;

         procedure Add_To_Class is
         begin
            Add_Method (Method_Name, Thunk'Unrestricted_Access, Godot.Signals.NO_ARGUMENTS,
              Result => Kind_Of (Pointer_0'(null)));
         end Add_To_Class;

      begin
         Enqueue (Add_To_Class'Unrestricted_Access);
      end Function_0;

      package body Function_1 is

         type Pointer_1 is access all Argument_1;
         type Pointer_0 is access all Result_Type;

         procedure Thunk
           (Self : in out Extended; Arguments : Godot.Variant_Array; Value : in out Godot.Variant) is
         begin
            Value := To_Variant (Result_Type'(Call (Self, From_Variant (Arguments (Arguments'First + 0)))));
         end Thunk;

         procedure Add_To_Class is
         begin
            Add_Method (Method_Name, Thunk'Unrestricted_Access, [(+Name_1, Kind_Of (Pointer_1'(null)))],
              Result => Kind_Of (Pointer_0'(null)));
         end Add_To_Class;

      begin
         Enqueue (Add_To_Class'Unrestricted_Access);
      end Function_1;

      package body Function_2 is

         type Pointer_1 is access all Argument_1;
         type Pointer_2 is access all Argument_2;
         type Pointer_0 is access all Result_Type;

         procedure Thunk
           (Self : in out Extended; Arguments : Godot.Variant_Array; Value : in out Godot.Variant) is
         begin
            Value := To_Variant (Result_Type'(Call (Self, From_Variant (Arguments (Arguments'First + 0)),
              From_Variant (Arguments (Arguments'First + 1)))));
         end Thunk;

         procedure Add_To_Class is
         begin
            Add_Method (Method_Name, Thunk'Unrestricted_Access, [(+Name_1, Kind_Of (Pointer_1'(null))), (+Name_2,
              Kind_Of (Pointer_2'(null)))], Result => Kind_Of (Pointer_0'(null)));
         end Add_To_Class;

      begin
         Enqueue (Add_To_Class'Unrestricted_Access);
      end Function_2;

      package body Function_3 is

         type Pointer_1 is access all Argument_1;
         type Pointer_2 is access all Argument_2;
         type Pointer_3 is access all Argument_3;
         type Pointer_0 is access all Result_Type;

         procedure Thunk
           (Self : in out Extended; Arguments : Godot.Variant_Array; Value : in out Godot.Variant) is
         begin
            Value := To_Variant (Result_Type'(Call (Self, From_Variant (Arguments (Arguments'First + 0)),
              From_Variant (Arguments (Arguments'First + 1)), From_Variant (Arguments (Arguments'First + 2)))));
         end Thunk;

         procedure Add_To_Class is
         begin
            Add_Method (Method_Name, Thunk'Unrestricted_Access, [(+Name_1, Kind_Of (Pointer_1'(null))), (+Name_2,
              Kind_Of (Pointer_2'(null))), (+Name_3, Kind_Of (Pointer_3'(null)))],
              Result => Kind_Of (Pointer_0'(null)));
         end Add_To_Class;

      begin
         Enqueue (Add_To_Class'Unrestricted_Access);
      end Function_3;

      package body Function_4 is

         type Pointer_1 is access all Argument_1;
         type Pointer_2 is access all Argument_2;
         type Pointer_3 is access all Argument_3;
         type Pointer_4 is access all Argument_4;
         type Pointer_0 is access all Result_Type;

         procedure Thunk
           (Self : in out Extended; Arguments : Godot.Variant_Array; Value : in out Godot.Variant) is
         begin
            Value := To_Variant (Result_Type'(Call (Self, From_Variant (Arguments (Arguments'First + 0)),
              From_Variant (Arguments (Arguments'First + 1)), From_Variant (Arguments (Arguments'First + 2)),
              From_Variant (Arguments (Arguments'First + 3)))));
         end Thunk;

         procedure Add_To_Class is
         begin
            Add_Method (Method_Name, Thunk'Unrestricted_Access, [(+Name_1, Kind_Of (Pointer_1'(null))), (+Name_2,
              Kind_Of (Pointer_2'(null))), (+Name_3, Kind_Of (Pointer_3'(null))), (+Name_4,
              Kind_Of (Pointer_4'(null)))], Result => Kind_Of (Pointer_0'(null)));
         end Add_To_Class;

      begin
         Enqueue (Add_To_Class'Unrestricted_Access);
      end Function_4;

      package body Procedure_0 is

         procedure Thunk (Self : in out Extended; Arguments : Godot.Variant_Array) is
            pragma Unreferenced (Arguments);
         begin
            Call (Self);
         end Thunk;

         procedure Add_To_Class is
         begin
            Add_Method (Method_Name, Thunk'Unrestricted_Access, Godot.Signals.NO_ARGUMENTS);
         end Add_To_Class;

      begin
         Enqueue (Add_To_Class'Unrestricted_Access);
      end Procedure_0;

      package body Procedure_1 is

         type Pointer_1 is access all Argument_1;

         procedure Thunk (Self : in out Extended; Arguments : Godot.Variant_Array) is
         begin
            Call (Self, From_Variant (Arguments (Arguments'First + 0)));
         end Thunk;

         procedure Add_To_Class is
         begin
            Add_Method (Method_Name, Thunk'Unrestricted_Access, [(+Name_1, Kind_Of (Pointer_1'(null)))]);
         end Add_To_Class;

      begin
         Enqueue (Add_To_Class'Unrestricted_Access);
      end Procedure_1;

      package body Procedure_2 is

         type Pointer_1 is access all Argument_1;
         type Pointer_2 is access all Argument_2;

         procedure Thunk (Self : in out Extended; Arguments : Godot.Variant_Array) is
         begin
            Call (Self, From_Variant (Arguments (Arguments'First + 0)), From_Variant (Arguments (Arguments'First + 1)));
         end Thunk;

         procedure Add_To_Class is
         begin
            Add_Method (Method_Name, Thunk'Unrestricted_Access, [(+Name_1, Kind_Of (Pointer_1'(null))), (+Name_2,
              Kind_Of (Pointer_2'(null)))]);
         end Add_To_Class;

      begin
         Enqueue (Add_To_Class'Unrestricted_Access);
      end Procedure_2;

      package body Procedure_3 is

         type Pointer_1 is access all Argument_1;
         type Pointer_2 is access all Argument_2;
         type Pointer_3 is access all Argument_3;

         procedure Thunk (Self : in out Extended; Arguments : Godot.Variant_Array) is
         begin
            Call (Self, From_Variant (Arguments (Arguments'First + 0)), From_Variant (Arguments (Arguments'First + 1)),
              From_Variant (Arguments (Arguments'First + 2)));
         end Thunk;

         procedure Add_To_Class is
         begin
            Add_Method (Method_Name, Thunk'Unrestricted_Access, [(+Name_1, Kind_Of (Pointer_1'(null))), (+Name_2,
              Kind_Of (Pointer_2'(null))), (+Name_3, Kind_Of (Pointer_3'(null)))]);
         end Add_To_Class;

      begin
         Enqueue (Add_To_Class'Unrestricted_Access);
      end Procedure_3;

      package body Procedure_4 is

         type Pointer_1 is access all Argument_1;
         type Pointer_2 is access all Argument_2;
         type Pointer_3 is access all Argument_3;
         type Pointer_4 is access all Argument_4;

         procedure Thunk (Self : in out Extended; Arguments : Godot.Variant_Array) is
         begin
            Call (Self, From_Variant (Arguments (Arguments'First + 0)), From_Variant (Arguments (Arguments'First + 1)),
              From_Variant (Arguments (Arguments'First + 2)), From_Variant (Arguments (Arguments'First + 3)));
         end Thunk;

         procedure Add_To_Class is
         begin
            Add_Method (Method_Name, Thunk'Unrestricted_Access, [(+Name_1, Kind_Of (Pointer_1'(null))), (+Name_2,
              Kind_Of (Pointer_2'(null))), (+Name_3, Kind_Of (Pointer_3'(null))), (+Name_4,
              Kind_Of (Pointer_4'(null)))]);
         end Add_To_Class;

      begin
         Enqueue (Add_To_Class'Unrestricted_Access);
      end Procedure_4;

      package body Signal_0 is

         procedure Emit (Self : Extended) is
         begin
            Self.Emit_Signal (Godot.StringName'(Godot."+" (Signal_Name)));
         end Emit;

         procedure Add_To_Class is
         begin
            Add_Signal (Signal_Name, Godot.Signals.NO_ARGUMENTS);
         end Add_To_Class;

      begin
         Enqueue (Add_To_Class'Unrestricted_Access);
      end Signal_0;

      package body Signal_1 is

         type Pointer_1 is access all Argument_1;

         procedure Emit (Self : Extended; Item_1 : Argument_1) is
         begin
            Self.Emit_Signal (Godot.StringName'(Godot."+" (Signal_Name)), [To_Variant (Item_1)]);
         end Emit;

         procedure Add_To_Class is
         begin
            Add_Signal (Signal_Name, [(+Name_1, Kind_Of (Pointer_1'(null)))]);
         end Add_To_Class;

      begin
         Enqueue (Add_To_Class'Unrestricted_Access);
      end Signal_1;

      package body Signal_2 is

         type Pointer_1 is access all Argument_1;
         type Pointer_2 is access all Argument_2;

         procedure Emit (Self : Extended; Item_1 : Argument_1; Item_2 : Argument_2) is
         begin
            Self.Emit_Signal (Godot.StringName'(Godot."+" (Signal_Name)), [To_Variant (Item_1), To_Variant (Item_2)]);
         end Emit;

         procedure Add_To_Class is
         begin
            Add_Signal (Signal_Name, [(+Name_1, Kind_Of (Pointer_1'(null))), (+Name_2, Kind_Of (Pointer_2'(null)))]);
         end Add_To_Class;

      begin
         Enqueue (Add_To_Class'Unrestricted_Access);
      end Signal_2;

      package body Signal_3 is

         type Pointer_1 is access all Argument_1;
         type Pointer_2 is access all Argument_2;
         type Pointer_3 is access all Argument_3;

         procedure Emit (Self : Extended; Item_1 : Argument_1; Item_2 : Argument_2; Item_3 : Argument_3) is
         begin
            Self.Emit_Signal (Godot.StringName'(Godot."+" (Signal_Name)), [To_Variant (Item_1), To_Variant (Item_2),
              To_Variant (Item_3)]);
         end Emit;

         procedure Add_To_Class is
         begin
            Add_Signal (Signal_Name, [(+Name_1, Kind_Of (Pointer_1'(null))), (+Name_2, Kind_Of (Pointer_2'(null))),
              (+Name_3, Kind_Of (Pointer_3'(null)))]);
         end Add_To_Class;

      begin
         Enqueue (Add_To_Class'Unrestricted_Access);
      end Signal_3;

      package body Signal_4 is

         type Pointer_1 is access all Argument_1;
         type Pointer_2 is access all Argument_2;
         type Pointer_3 is access all Argument_3;
         type Pointer_4 is access all Argument_4;

         procedure Emit
           (Self : Extended; Item_1 : Argument_1; Item_2 : Argument_2; Item_3 : Argument_3; Item_4 : Argument_4) is
         begin
            Self.Emit_Signal (Godot.StringName'(Godot."+" (Signal_Name)), [To_Variant (Item_1), To_Variant (Item_2),
              To_Variant (Item_3), To_Variant (Item_4)]);
         end Emit;

         procedure Add_To_Class is
         begin
            Add_Signal (Signal_Name, [(+Name_1, Kind_Of (Pointer_1'(null))), (+Name_2, Kind_Of (Pointer_2'(null))),
              (+Name_3, Kind_Of (Pointer_3'(null))), (+Name_4, Kind_Of (Pointer_4'(null)))]);
         end Add_To_Class;

      begin
         Enqueue (Add_To_Class'Unrestricted_Access);
      end Signal_4;

   end Extension;

   procedure Register is
   begin
      Runtime.Register_Class ("PhysicsDirectBodyState3D", Godot.PhysicsDirectBodyState3D.PhysicsDirectBodyState3D'Tag,
        Make'Access, Counted => False);
   end Register;

begin
   Register;
end Godot.PhysicsDirectBodyState3D;
