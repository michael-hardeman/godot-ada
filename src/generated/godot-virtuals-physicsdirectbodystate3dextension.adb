--  GENERATED from extension_api.json by tools/generate.py. DO NOT EDIT.
--  Regenerate with: make generate

with Interfaces;
with Godot.Registry;
with Godot.Runtime;
with System.Address_To_Access_Conversions;

package body Godot.Virtuals.PhysicsDirectBodyState3DExtension is

   pragma Warnings (Off, "use clause for*");
   use type Interfaces.Integer_64;
   use type Interfaces.Unsigned_8;
   use type System.Address;
   pragma Warnings (On, "use clause for*");
   pragma Warnings (Off, "formal parameter*is not referenced");

   procedure Get_Total_Gravity (Instance, Arguments, Result : System.Address) is
      package Conversions is new System.Address_To_Access_Conversions (Extended);
      Self : Extended renames Conversions.To_Pointer (Instance).all;
   begin
      if Callback = null then
         return;
      end if;
      declare
         Stored : Godot.Vector3 with Import, Address => Result;
         Value  : constant Godot.Vector3 := Callback (Self);
      begin
         Stored := Value;
      end;
   end Get_Total_Gravity;

   procedure Get_Total_Linear_Damp (Instance, Arguments, Result : System.Address) is
      package Conversions is new System.Address_To_Access_Conversions (Extended);
      Self : Extended renames Conversions.To_Pointer (Instance).all;
   begin
      if Callback = null then
         return;
      end if;
      declare
         Stored : Long_Float with Import, Address => Result;
         Value  : constant Float := Callback (Self);
      begin
         Stored := Long_Float (Value);
      end;
   end Get_Total_Linear_Damp;

   procedure Get_Total_Angular_Damp (Instance, Arguments, Result : System.Address) is
      package Conversions is new System.Address_To_Access_Conversions (Extended);
      Self : Extended renames Conversions.To_Pointer (Instance).all;
   begin
      if Callback = null then
         return;
      end if;
      declare
         Stored : Long_Float with Import, Address => Result;
         Value  : constant Float := Callback (Self);
      begin
         Stored := Long_Float (Value);
      end;
   end Get_Total_Angular_Damp;

   procedure Get_Center_Of_Mass (Instance, Arguments, Result : System.Address) is
      package Conversions is new System.Address_To_Access_Conversions (Extended);
      Self : Extended renames Conversions.To_Pointer (Instance).all;
   begin
      if Callback = null then
         return;
      end if;
      declare
         Stored : Godot.Vector3 with Import, Address => Result;
         Value  : constant Godot.Vector3 := Callback (Self);
      begin
         Stored := Value;
      end;
   end Get_Center_Of_Mass;

   procedure Get_Center_Of_Mass_Local (Instance, Arguments, Result : System.Address) is
      package Conversions is new System.Address_To_Access_Conversions (Extended);
      Self : Extended renames Conversions.To_Pointer (Instance).all;
   begin
      if Callback = null then
         return;
      end if;
      declare
         Stored : Godot.Vector3 with Import, Address => Result;
         Value  : constant Godot.Vector3 := Callback (Self);
      begin
         Stored := Value;
      end;
   end Get_Center_Of_Mass_Local;

   procedure Get_Principal_Inertia_Axes (Instance, Arguments, Result : System.Address) is
      package Conversions is new System.Address_To_Access_Conversions (Extended);
      Self : Extended renames Conversions.To_Pointer (Instance).all;
   begin
      if Callback = null then
         return;
      end if;
      declare
         Stored : Godot.Basis with Import, Address => Result;
         Value  : constant Godot.Basis := Callback (Self);
      begin
         Stored := Value;
      end;
   end Get_Principal_Inertia_Axes;

   procedure Get_Inverse_Mass (Instance, Arguments, Result : System.Address) is
      package Conversions is new System.Address_To_Access_Conversions (Extended);
      Self : Extended renames Conversions.To_Pointer (Instance).all;
   begin
      if Callback = null then
         return;
      end if;
      declare
         Stored : Long_Float with Import, Address => Result;
         Value  : constant Float := Callback (Self);
      begin
         Stored := Long_Float (Value);
      end;
   end Get_Inverse_Mass;

   procedure Get_Inverse_Inertia (Instance, Arguments, Result : System.Address) is
      package Conversions is new System.Address_To_Access_Conversions (Extended);
      Self : Extended renames Conversions.To_Pointer (Instance).all;
   begin
      if Callback = null then
         return;
      end if;
      declare
         Stored : Godot.Vector3 with Import, Address => Result;
         Value  : constant Godot.Vector3 := Callback (Self);
      begin
         Stored := Value;
      end;
   end Get_Inverse_Inertia;

   procedure Get_Inverse_Inertia_Tensor (Instance, Arguments, Result : System.Address) is
      package Conversions is new System.Address_To_Access_Conversions (Extended);
      Self : Extended renames Conversions.To_Pointer (Instance).all;
   begin
      if Callback = null then
         return;
      end if;
      declare
         Stored : Godot.Basis with Import, Address => Result;
         Value  : constant Godot.Basis := Callback (Self);
      begin
         Stored := Value;
      end;
   end Get_Inverse_Inertia_Tensor;

   procedure Set_Linear_Velocity (Instance, Arguments, Result : System.Address) is
      package Conversions is new System.Address_To_Access_Conversions (Extended);
      Self : Extended renames Conversions.To_Pointer (Instance).all;
      Velocity_Value : Godot.Vector3 with Import, Address => Registry.Argument (Arguments, 1);
   begin
      if Callback = null then
         return;
      end if;
      Callback (Self, Velocity_Value);
   end Set_Linear_Velocity;

   procedure Get_Linear_Velocity (Instance, Arguments, Result : System.Address) is
      package Conversions is new System.Address_To_Access_Conversions (Extended);
      Self : Extended renames Conversions.To_Pointer (Instance).all;
   begin
      if Callback = null then
         return;
      end if;
      declare
         Stored : Godot.Vector3 with Import, Address => Result;
         Value  : constant Godot.Vector3 := Callback (Self);
      begin
         Stored := Value;
      end;
   end Get_Linear_Velocity;

   procedure Set_Angular_Velocity (Instance, Arguments, Result : System.Address) is
      package Conversions is new System.Address_To_Access_Conversions (Extended);
      Self : Extended renames Conversions.To_Pointer (Instance).all;
      Velocity_Value : Godot.Vector3 with Import, Address => Registry.Argument (Arguments, 1);
   begin
      if Callback = null then
         return;
      end if;
      Callback (Self, Velocity_Value);
   end Set_Angular_Velocity;

   procedure Get_Angular_Velocity (Instance, Arguments, Result : System.Address) is
      package Conversions is new System.Address_To_Access_Conversions (Extended);
      Self : Extended renames Conversions.To_Pointer (Instance).all;
   begin
      if Callback = null then
         return;
      end if;
      declare
         Stored : Godot.Vector3 with Import, Address => Result;
         Value  : constant Godot.Vector3 := Callback (Self);
      begin
         Stored := Value;
      end;
   end Get_Angular_Velocity;

   procedure Set_Transform (Instance, Arguments, Result : System.Address) is
      package Conversions is new System.Address_To_Access_Conversions (Extended);
      Self : Extended renames Conversions.To_Pointer (Instance).all;
      Transform_Value : Godot.Transform3D with Import, Address => Registry.Argument (Arguments, 1);
   begin
      if Callback = null then
         return;
      end if;
      Callback (Self, Transform_Value);
   end Set_Transform;

   procedure Get_Transform (Instance, Arguments, Result : System.Address) is
      package Conversions is new System.Address_To_Access_Conversions (Extended);
      Self : Extended renames Conversions.To_Pointer (Instance).all;
   begin
      if Callback = null then
         return;
      end if;
      declare
         Stored : Godot.Transform3D with Import, Address => Result;
         Value  : constant Godot.Transform3D := Callback (Self);
      begin
         Stored := Value;
      end;
   end Get_Transform;

   procedure Get_Velocity_At_Local_Position (Instance, Arguments, Result : System.Address) is
      package Conversions is new System.Address_To_Access_Conversions (Extended);
      Self : Extended renames Conversions.To_Pointer (Instance).all;
      Local_Position_Value : Godot.Vector3 with Import, Address => Registry.Argument (Arguments, 1);
   begin
      if Callback = null then
         return;
      end if;
      declare
         Stored : Godot.Vector3 with Import, Address => Result;
         Value  : constant Godot.Vector3 := Callback (Self, Local_Position_Value);
      begin
         Stored := Value;
      end;
   end Get_Velocity_At_Local_Position;

   procedure Apply_Central_Impulse (Instance, Arguments, Result : System.Address) is
      package Conversions is new System.Address_To_Access_Conversions (Extended);
      Self : Extended renames Conversions.To_Pointer (Instance).all;
      Impulse_Value : Godot.Vector3 with Import, Address => Registry.Argument (Arguments, 1);
   begin
      if Callback = null then
         return;
      end if;
      Callback (Self, Impulse_Value);
   end Apply_Central_Impulse;

   procedure Apply_Impulse (Instance, Arguments, Result : System.Address) is
      package Conversions is new System.Address_To_Access_Conversions (Extended);
      Self : Extended renames Conversions.To_Pointer (Instance).all;
      Impulse_Value : Godot.Vector3 with Import, Address => Registry.Argument (Arguments, 1);
      Position_Value : Godot.Vector3 with Import, Address => Registry.Argument (Arguments, 2);
   begin
      if Callback = null then
         return;
      end if;
      Callback (Self, Impulse_Value, Position_Value);
   end Apply_Impulse;

   procedure Apply_Torque_Impulse (Instance, Arguments, Result : System.Address) is
      package Conversions is new System.Address_To_Access_Conversions (Extended);
      Self : Extended renames Conversions.To_Pointer (Instance).all;
      Impulse_Value : Godot.Vector3 with Import, Address => Registry.Argument (Arguments, 1);
   begin
      if Callback = null then
         return;
      end if;
      Callback (Self, Impulse_Value);
   end Apply_Torque_Impulse;

   procedure Apply_Central_Force (Instance, Arguments, Result : System.Address) is
      package Conversions is new System.Address_To_Access_Conversions (Extended);
      Self : Extended renames Conversions.To_Pointer (Instance).all;
      Force_Value : Godot.Vector3 with Import, Address => Registry.Argument (Arguments, 1);
   begin
      if Callback = null then
         return;
      end if;
      Callback (Self, Force_Value);
   end Apply_Central_Force;

   procedure Apply_Force (Instance, Arguments, Result : System.Address) is
      package Conversions is new System.Address_To_Access_Conversions (Extended);
      Self : Extended renames Conversions.To_Pointer (Instance).all;
      Force_Value : Godot.Vector3 with Import, Address => Registry.Argument (Arguments, 1);
      Position_Value : Godot.Vector3 with Import, Address => Registry.Argument (Arguments, 2);
   begin
      if Callback = null then
         return;
      end if;
      Callback (Self, Force_Value, Position_Value);
   end Apply_Force;

   procedure Apply_Torque (Instance, Arguments, Result : System.Address) is
      package Conversions is new System.Address_To_Access_Conversions (Extended);
      Self : Extended renames Conversions.To_Pointer (Instance).all;
      Torque_Value : Godot.Vector3 with Import, Address => Registry.Argument (Arguments, 1);
   begin
      if Callback = null then
         return;
      end if;
      Callback (Self, Torque_Value);
   end Apply_Torque;

   procedure Add_Constant_Central_Force (Instance, Arguments, Result : System.Address) is
      package Conversions is new System.Address_To_Access_Conversions (Extended);
      Self : Extended renames Conversions.To_Pointer (Instance).all;
      Force_Value : Godot.Vector3 with Import, Address => Registry.Argument (Arguments, 1);
   begin
      if Callback = null then
         return;
      end if;
      Callback (Self, Force_Value);
   end Add_Constant_Central_Force;

   procedure Add_Constant_Force (Instance, Arguments, Result : System.Address) is
      package Conversions is new System.Address_To_Access_Conversions (Extended);
      Self : Extended renames Conversions.To_Pointer (Instance).all;
      Force_Value : Godot.Vector3 with Import, Address => Registry.Argument (Arguments, 1);
      Position_Value : Godot.Vector3 with Import, Address => Registry.Argument (Arguments, 2);
   begin
      if Callback = null then
         return;
      end if;
      Callback (Self, Force_Value, Position_Value);
   end Add_Constant_Force;

   procedure Add_Constant_Torque (Instance, Arguments, Result : System.Address) is
      package Conversions is new System.Address_To_Access_Conversions (Extended);
      Self : Extended renames Conversions.To_Pointer (Instance).all;
      Torque_Value : Godot.Vector3 with Import, Address => Registry.Argument (Arguments, 1);
   begin
      if Callback = null then
         return;
      end if;
      Callback (Self, Torque_Value);
   end Add_Constant_Torque;

   procedure Set_Constant_Force (Instance, Arguments, Result : System.Address) is
      package Conversions is new System.Address_To_Access_Conversions (Extended);
      Self : Extended renames Conversions.To_Pointer (Instance).all;
      Force_Value : Godot.Vector3 with Import, Address => Registry.Argument (Arguments, 1);
   begin
      if Callback = null then
         return;
      end if;
      Callback (Self, Force_Value);
   end Set_Constant_Force;

   procedure Get_Constant_Force (Instance, Arguments, Result : System.Address) is
      package Conversions is new System.Address_To_Access_Conversions (Extended);
      Self : Extended renames Conversions.To_Pointer (Instance).all;
   begin
      if Callback = null then
         return;
      end if;
      declare
         Stored : Godot.Vector3 with Import, Address => Result;
         Value  : constant Godot.Vector3 := Callback (Self);
      begin
         Stored := Value;
      end;
   end Get_Constant_Force;

   procedure Set_Constant_Torque (Instance, Arguments, Result : System.Address) is
      package Conversions is new System.Address_To_Access_Conversions (Extended);
      Self : Extended renames Conversions.To_Pointer (Instance).all;
      Torque_Value : Godot.Vector3 with Import, Address => Registry.Argument (Arguments, 1);
   begin
      if Callback = null then
         return;
      end if;
      Callback (Self, Torque_Value);
   end Set_Constant_Torque;

   procedure Get_Constant_Torque (Instance, Arguments, Result : System.Address) is
      package Conversions is new System.Address_To_Access_Conversions (Extended);
      Self : Extended renames Conversions.To_Pointer (Instance).all;
   begin
      if Callback = null then
         return;
      end if;
      declare
         Stored : Godot.Vector3 with Import, Address => Result;
         Value  : constant Godot.Vector3 := Callback (Self);
      begin
         Stored := Value;
      end;
   end Get_Constant_Torque;

   procedure Set_Sleep_State (Instance, Arguments, Result : System.Address) is
      package Conversions is new System.Address_To_Access_Conversions (Extended);
      Self : Extended renames Conversions.To_Pointer (Instance).all;
      Enabled_Value : Interfaces.Unsigned_8 with Import, Address => Registry.Argument (Arguments, 1);
   begin
      if Callback = null then
         return;
      end if;
      Callback (Self, Enabled_Value /= 0);
   end Set_Sleep_State;

   procedure Is_Sleeping (Instance, Arguments, Result : System.Address) is
      package Conversions is new System.Address_To_Access_Conversions (Extended);
      Self : Extended renames Conversions.To_Pointer (Instance).all;
   begin
      if Callback = null then
         return;
      end if;
      declare
         Stored : Interfaces.Unsigned_8 with Import, Address => Result;
         Value  : constant Boolean := Callback (Self);
      begin
         Stored := Boolean'Pos (Value);
      end;
   end Is_Sleeping;

   procedure Set_Collision_Layer (Instance, Arguments, Result : System.Address) is
      package Conversions is new System.Address_To_Access_Conversions (Extended);
      Self : Extended renames Conversions.To_Pointer (Instance).all;
      Layer_Value : Interfaces.Integer_64 with Import, Address => Registry.Argument (Arguments, 1);
   begin
      if Callback = null then
         return;
      end if;
      Callback (Self, Interfaces.Unsigned_32 (Layer_Value));
   end Set_Collision_Layer;

   procedure Get_Collision_Layer (Instance, Arguments, Result : System.Address) is
      package Conversions is new System.Address_To_Access_Conversions (Extended);
      Self : Extended renames Conversions.To_Pointer (Instance).all;
   begin
      if Callback = null then
         return;
      end if;
      declare
         Stored : Interfaces.Integer_64 with Import, Address => Result;
         Value  : constant Interfaces.Unsigned_32 := Callback (Self);
      begin
         Stored := Interfaces.Integer_64 (Value);
      end;
   end Get_Collision_Layer;

   procedure Set_Collision_Mask (Instance, Arguments, Result : System.Address) is
      package Conversions is new System.Address_To_Access_Conversions (Extended);
      Self : Extended renames Conversions.To_Pointer (Instance).all;
      Mask_Value : Interfaces.Integer_64 with Import, Address => Registry.Argument (Arguments, 1);
   begin
      if Callback = null then
         return;
      end if;
      Callback (Self, Interfaces.Unsigned_32 (Mask_Value));
   end Set_Collision_Mask;

   procedure Get_Collision_Mask (Instance, Arguments, Result : System.Address) is
      package Conversions is new System.Address_To_Access_Conversions (Extended);
      Self : Extended renames Conversions.To_Pointer (Instance).all;
   begin
      if Callback = null then
         return;
      end if;
      declare
         Stored : Interfaces.Integer_64 with Import, Address => Result;
         Value  : constant Interfaces.Unsigned_32 := Callback (Self);
      begin
         Stored := Interfaces.Integer_64 (Value);
      end;
   end Get_Collision_Mask;

   procedure Get_Contact_Count (Instance, Arguments, Result : System.Address) is
      package Conversions is new System.Address_To_Access_Conversions (Extended);
      Self : Extended renames Conversions.To_Pointer (Instance).all;
   begin
      if Callback = null then
         return;
      end if;
      declare
         Stored : Interfaces.Integer_64 with Import, Address => Result;
         Value  : constant Integer := Callback (Self);
      begin
         Stored := Interfaces.Integer_64 (Value);
      end;
   end Get_Contact_Count;

   procedure Get_Contact_Local_Position (Instance, Arguments, Result : System.Address) is
      package Conversions is new System.Address_To_Access_Conversions (Extended);
      Self : Extended renames Conversions.To_Pointer (Instance).all;
      Contact_Idx_Value : Interfaces.Integer_64 with Import, Address => Registry.Argument (Arguments, 1);
   begin
      if Callback = null then
         return;
      end if;
      declare
         Stored : Godot.Vector3 with Import, Address => Result;
         Value  : constant Godot.Vector3 := Callback (Self, Integer (Contact_Idx_Value));
      begin
         Stored := Value;
      end;
   end Get_Contact_Local_Position;

   procedure Get_Contact_Local_Normal (Instance, Arguments, Result : System.Address) is
      package Conversions is new System.Address_To_Access_Conversions (Extended);
      Self : Extended renames Conversions.To_Pointer (Instance).all;
      Contact_Idx_Value : Interfaces.Integer_64 with Import, Address => Registry.Argument (Arguments, 1);
   begin
      if Callback = null then
         return;
      end if;
      declare
         Stored : Godot.Vector3 with Import, Address => Result;
         Value  : constant Godot.Vector3 := Callback (Self, Integer (Contact_Idx_Value));
      begin
         Stored := Value;
      end;
   end Get_Contact_Local_Normal;

   procedure Get_Contact_Impulse (Instance, Arguments, Result : System.Address) is
      package Conversions is new System.Address_To_Access_Conversions (Extended);
      Self : Extended renames Conversions.To_Pointer (Instance).all;
      Contact_Idx_Value : Interfaces.Integer_64 with Import, Address => Registry.Argument (Arguments, 1);
   begin
      if Callback = null then
         return;
      end if;
      declare
         Stored : Godot.Vector3 with Import, Address => Result;
         Value  : constant Godot.Vector3 := Callback (Self, Integer (Contact_Idx_Value));
      begin
         Stored := Value;
      end;
   end Get_Contact_Impulse;

   procedure Get_Contact_Local_Shape (Instance, Arguments, Result : System.Address) is
      package Conversions is new System.Address_To_Access_Conversions (Extended);
      Self : Extended renames Conversions.To_Pointer (Instance).all;
      Contact_Idx_Value : Interfaces.Integer_64 with Import, Address => Registry.Argument (Arguments, 1);
   begin
      if Callback = null then
         return;
      end if;
      declare
         Stored : Interfaces.Integer_64 with Import, Address => Result;
         Value  : constant Integer := Callback (Self, Integer (Contact_Idx_Value));
      begin
         Stored := Interfaces.Integer_64 (Value);
      end;
   end Get_Contact_Local_Shape;

   procedure Get_Contact_Local_Velocity_At_Position (Instance, Arguments, Result : System.Address) is
      package Conversions is new System.Address_To_Access_Conversions (Extended);
      Self : Extended renames Conversions.To_Pointer (Instance).all;
      Contact_Idx_Value : Interfaces.Integer_64 with Import, Address => Registry.Argument (Arguments, 1);
   begin
      if Callback = null then
         return;
      end if;
      declare
         Stored : Godot.Vector3 with Import, Address => Result;
         Value  : constant Godot.Vector3 := Callback (Self, Integer (Contact_Idx_Value));
      begin
         Stored := Value;
      end;
   end Get_Contact_Local_Velocity_At_Position;

   procedure Get_Contact_Collider (Instance, Arguments, Result : System.Address) is
      package Conversions is new System.Address_To_Access_Conversions (Extended);
      Self : Extended renames Conversions.To_Pointer (Instance).all;
      Contact_Idx_Value : Interfaces.Integer_64 with Import, Address => Registry.Argument (Arguments, 1);
   begin
      if Callback = null then
         return;
      end if;
      declare
         Stored : Godot.RID with Import, Address => Result;
         Value  : constant Godot.RID := Callback (Self, Integer (Contact_Idx_Value));
      begin
         Stored := Value;
      end;
   end Get_Contact_Collider;

   procedure Get_Contact_Collider_Position (Instance, Arguments, Result : System.Address) is
      package Conversions is new System.Address_To_Access_Conversions (Extended);
      Self : Extended renames Conversions.To_Pointer (Instance).all;
      Contact_Idx_Value : Interfaces.Integer_64 with Import, Address => Registry.Argument (Arguments, 1);
   begin
      if Callback = null then
         return;
      end if;
      declare
         Stored : Godot.Vector3 with Import, Address => Result;
         Value  : constant Godot.Vector3 := Callback (Self, Integer (Contact_Idx_Value));
      begin
         Stored := Value;
      end;
   end Get_Contact_Collider_Position;

   procedure Get_Contact_Collider_Id (Instance, Arguments, Result : System.Address) is
      package Conversions is new System.Address_To_Access_Conversions (Extended);
      Self : Extended renames Conversions.To_Pointer (Instance).all;
      Contact_Idx_Value : Interfaces.Integer_64 with Import, Address => Registry.Argument (Arguments, 1);
   begin
      if Callback = null then
         return;
      end if;
      declare
         Stored : Interfaces.Integer_64 with Import, Address => Result;
         Value  : constant Interfaces.Unsigned_64 := Callback (Self, Integer (Contact_Idx_Value));
      begin
         Stored := Runtime.To_Integer_64 (Value);
      end;
   end Get_Contact_Collider_Id;

   procedure Get_Contact_Collider_Object (Instance, Arguments, Result : System.Address) is
      package Conversions is new System.Address_To_Access_Conversions (Extended);
      Self : Extended renames Conversions.To_Pointer (Instance).all;
      Contact_Idx_Value : Interfaces.Integer_64 with Import, Address => Registry.Argument (Arguments, 1);
   begin
      if Callback = null then
         return;
      end if;
      declare
         Stored : System.Address with Import, Address => Result;
         Value  : constant Godot.Object.Object'Class := Callback (Self, Integer (Contact_Idx_Value));
      begin
         Stored := Godot.Handle (Value);
      end;
   end Get_Contact_Collider_Object;

   procedure Get_Contact_Collider_Shape (Instance, Arguments, Result : System.Address) is
      package Conversions is new System.Address_To_Access_Conversions (Extended);
      Self : Extended renames Conversions.To_Pointer (Instance).all;
      Contact_Idx_Value : Interfaces.Integer_64 with Import, Address => Registry.Argument (Arguments, 1);
   begin
      if Callback = null then
         return;
      end if;
      declare
         Stored : Interfaces.Integer_64 with Import, Address => Result;
         Value  : constant Integer := Callback (Self, Integer (Contact_Idx_Value));
      begin
         Stored := Interfaces.Integer_64 (Value);
      end;
   end Get_Contact_Collider_Shape;

   procedure Get_Contact_Collider_Velocity_At_Position (Instance, Arguments, Result : System.Address) is
      package Conversions is new System.Address_To_Access_Conversions (Extended);
      Self : Extended renames Conversions.To_Pointer (Instance).all;
      Contact_Idx_Value : Interfaces.Integer_64 with Import, Address => Registry.Argument (Arguments, 1);
   begin
      if Callback = null then
         return;
      end if;
      declare
         Stored : Godot.Vector3 with Import, Address => Result;
         Value  : constant Godot.Vector3 := Callback (Self, Integer (Contact_Idx_Value));
      begin
         Stored := Value;
      end;
   end Get_Contact_Collider_Velocity_At_Position;

   procedure Get_Step (Instance, Arguments, Result : System.Address) is
      package Conversions is new System.Address_To_Access_Conversions (Extended);
      Self : Extended renames Conversions.To_Pointer (Instance).all;
   begin
      if Callback = null then
         return;
      end if;
      declare
         Stored : Long_Float with Import, Address => Result;
         Value  : constant Float := Callback (Self);
      begin
         Stored := Long_Float (Value);
      end;
   end Get_Step;

   procedure Integrate_Forces (Instance, Arguments, Result : System.Address) is
      package Conversions is new System.Address_To_Access_Conversions (Extended);
      Self : Extended renames Conversions.To_Pointer (Instance).all;
   begin
      if Callback = null then
         return;
      end if;
      Callback (Self);
   end Integrate_Forces;

   procedure Get_Space_State (Instance, Arguments, Result : System.Address) is
      package Conversions is new System.Address_To_Access_Conversions (Extended);
      Self : Extended renames Conversions.To_Pointer (Instance).all;
   begin
      if Callback = null then
         return;
      end if;
      declare
         Stored : System.Address with Import, Address => Result;
         Value  : constant Godot.PhysicsDirectSpaceState3D.PhysicsDirectSpaceState3D'Class := Callback (Self);
      begin
         Stored := Godot.Handle (Value);
      end;
   end Get_Space_State;

end Godot.Virtuals.PhysicsDirectBodyState3DExtension;
