--  GENERATED from extension_api.json by tools/generate.py. DO NOT EDIT.
--  Regenerate with: make generate

with Godot.PhysicsDirectSpaceState3D;
with Godot.Runtime;
with Godot.Virtuals;
with System;
with Ada.Unchecked_Deallocation;
with System.Address_To_Access_Conversions;
with Godot.Registry;
with Godot.Virtuals.PhysicsDirectBodyState3DExtension;

package body Godot.PhysicsDirectBodyState3DExtension is

   pragma Warnings (Off, "use clause for type*");
   use type Interfaces.Integer_64;
   use type Interfaces.Unsigned_8;
   pragma Warnings (On, "use clause for type*");

   function Make (Handle : System.Address; Counted : Boolean) return Godot.Wrapper'Class is
   begin
      return Result : Godot.PhysicsDirectBodyState3DExtension.PhysicsDirectBodyState3DExtension do
         Godot.Wrapper (Result).Handle := Handle;
         Godot.Wrapper (Result).Counted := Counted;
      end return;
   end Make;

   function Create return PhysicsDirectBodyState3DExtension'Class is
   begin
      return PhysicsDirectBodyState3DExtension'Class (Runtime.Construct_Object ("PhysicsDirectBodyState3DExtension",
        PhysicsDirectBodyState3DExtension'Tag));
   end Create;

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

      pragma Warnings (Off, "*is not modified, could be declared constant");
      Get_Total_Gravity_Callback :
        access function
          (Self : in out Extended)
          return Godot.Vector3 := Get_Total_Gravity;
      procedure Get_Total_Gravity_Thunk
        is new Godot.Virtuals.PhysicsDirectBodyState3DExtension.Get_Total_Gravity
          (Extended, Get_Total_Gravity_Callback);
      Get_Total_Linear_Damp_Callback :
        access function
          (Self : in out Extended)
          return Float := Get_Total_Linear_Damp;
      procedure Get_Total_Linear_Damp_Thunk
        is new Godot.Virtuals.PhysicsDirectBodyState3DExtension.Get_Total_Linear_Damp
          (Extended, Get_Total_Linear_Damp_Callback);
      Get_Total_Angular_Damp_Callback :
        access function
          (Self : in out Extended)
          return Float := Get_Total_Angular_Damp;
      procedure Get_Total_Angular_Damp_Thunk
        is new Godot.Virtuals.PhysicsDirectBodyState3DExtension.Get_Total_Angular_Damp
          (Extended, Get_Total_Angular_Damp_Callback);
      Get_Center_Of_Mass_Callback :
        access function
          (Self : in out Extended)
          return Godot.Vector3 := Get_Center_Of_Mass;
      procedure Get_Center_Of_Mass_Thunk
        is new Godot.Virtuals.PhysicsDirectBodyState3DExtension.Get_Center_Of_Mass
          (Extended, Get_Center_Of_Mass_Callback);
      Get_Center_Of_Mass_Local_Callback :
        access function
          (Self : in out Extended)
          return Godot.Vector3 := Get_Center_Of_Mass_Local;
      procedure Get_Center_Of_Mass_Local_Thunk
        is new Godot.Virtuals.PhysicsDirectBodyState3DExtension.Get_Center_Of_Mass_Local
          (Extended, Get_Center_Of_Mass_Local_Callback);
      Get_Principal_Inertia_Axes_Callback :
        access function
          (Self : in out Extended)
          return Godot.Basis := Get_Principal_Inertia_Axes;
      procedure Get_Principal_Inertia_Axes_Thunk
        is new Godot.Virtuals.PhysicsDirectBodyState3DExtension.Get_Principal_Inertia_Axes
          (Extended, Get_Principal_Inertia_Axes_Callback);
      Get_Inverse_Mass_Callback :
        access function
          (Self : in out Extended)
          return Float := Get_Inverse_Mass;
      procedure Get_Inverse_Mass_Thunk
        is new Godot.Virtuals.PhysicsDirectBodyState3DExtension.Get_Inverse_Mass
          (Extended, Get_Inverse_Mass_Callback);
      Get_Inverse_Inertia_Callback :
        access function
          (Self : in out Extended)
          return Godot.Vector3 := Get_Inverse_Inertia;
      procedure Get_Inverse_Inertia_Thunk
        is new Godot.Virtuals.PhysicsDirectBodyState3DExtension.Get_Inverse_Inertia
          (Extended, Get_Inverse_Inertia_Callback);
      Get_Inverse_Inertia_Tensor_Callback :
        access function
          (Self : in out Extended)
          return Godot.Basis := Get_Inverse_Inertia_Tensor;
      procedure Get_Inverse_Inertia_Tensor_Thunk
        is new Godot.Virtuals.PhysicsDirectBodyState3DExtension.Get_Inverse_Inertia_Tensor
          (Extended, Get_Inverse_Inertia_Tensor_Callback);
      Set_Linear_Velocity_Callback :
        access procedure
          (Self     : in out Extended;
           Velocity : Godot.Vector3) := Set_Linear_Velocity;
      procedure Set_Linear_Velocity_Thunk
        is new Godot.Virtuals.PhysicsDirectBodyState3DExtension.Set_Linear_Velocity
          (Extended, Set_Linear_Velocity_Callback);
      Get_Linear_Velocity_Callback :
        access function
          (Self : in out Extended)
          return Godot.Vector3 := Get_Linear_Velocity;
      procedure Get_Linear_Velocity_Thunk
        is new Godot.Virtuals.PhysicsDirectBodyState3DExtension.Get_Linear_Velocity
          (Extended, Get_Linear_Velocity_Callback);
      Set_Angular_Velocity_Callback :
        access procedure
          (Self     : in out Extended;
           Velocity : Godot.Vector3) := Set_Angular_Velocity;
      procedure Set_Angular_Velocity_Thunk
        is new Godot.Virtuals.PhysicsDirectBodyState3DExtension.Set_Angular_Velocity
          (Extended, Set_Angular_Velocity_Callback);
      Get_Angular_Velocity_Callback :
        access function
          (Self : in out Extended)
          return Godot.Vector3 := Get_Angular_Velocity;
      procedure Get_Angular_Velocity_Thunk
        is new Godot.Virtuals.PhysicsDirectBodyState3DExtension.Get_Angular_Velocity
          (Extended, Get_Angular_Velocity_Callback);
      Set_Transform_Callback :
        access procedure
          (Self      : in out Extended;
           Transform : Godot.Transform3D) := Set_Transform;
      procedure Set_Transform_Thunk
        is new Godot.Virtuals.PhysicsDirectBodyState3DExtension.Set_Transform
          (Extended, Set_Transform_Callback);
      Get_Transform_Callback :
        access function
          (Self : in out Extended)
          return Godot.Transform3D := Get_Transform;
      procedure Get_Transform_Thunk
        is new Godot.Virtuals.PhysicsDirectBodyState3DExtension.Get_Transform
          (Extended, Get_Transform_Callback);
      Get_Velocity_At_Local_Position_Callback :
        access function
          (Self           : in out Extended;
           Local_Position : Godot.Vector3)
          return Godot.Vector3 := Get_Velocity_At_Local_Position;
      procedure Get_Velocity_At_Local_Position_Thunk
        is new Godot.Virtuals.PhysicsDirectBodyState3DExtension.Get_Velocity_At_Local_Position
          (Extended, Get_Velocity_At_Local_Position_Callback);
      Apply_Central_Impulse_Callback :
        access procedure
          (Self    : in out Extended;
           Impulse : Godot.Vector3) := Apply_Central_Impulse;
      procedure Apply_Central_Impulse_Thunk
        is new Godot.Virtuals.PhysicsDirectBodyState3DExtension.Apply_Central_Impulse
          (Extended, Apply_Central_Impulse_Callback);
      Apply_Impulse_Callback :
        access procedure
          (Self     : in out Extended;
           Impulse  : Godot.Vector3;
           Position : Godot.Vector3) := Apply_Impulse;
      procedure Apply_Impulse_Thunk
        is new Godot.Virtuals.PhysicsDirectBodyState3DExtension.Apply_Impulse
          (Extended, Apply_Impulse_Callback);
      Apply_Torque_Impulse_Callback :
        access procedure
          (Self    : in out Extended;
           Impulse : Godot.Vector3) := Apply_Torque_Impulse;
      procedure Apply_Torque_Impulse_Thunk
        is new Godot.Virtuals.PhysicsDirectBodyState3DExtension.Apply_Torque_Impulse
          (Extended, Apply_Torque_Impulse_Callback);
      Apply_Central_Force_Callback :
        access procedure
          (Self  : in out Extended;
           Force : Godot.Vector3) := Apply_Central_Force;
      procedure Apply_Central_Force_Thunk
        is new Godot.Virtuals.PhysicsDirectBodyState3DExtension.Apply_Central_Force
          (Extended, Apply_Central_Force_Callback);
      Apply_Force_Callback :
        access procedure
          (Self     : in out Extended;
           Force    : Godot.Vector3;
           Position : Godot.Vector3) := Apply_Force;
      procedure Apply_Force_Thunk
        is new Godot.Virtuals.PhysicsDirectBodyState3DExtension.Apply_Force
          (Extended, Apply_Force_Callback);
      Apply_Torque_Callback :
        access procedure
          (Self   : in out Extended;
           Torque : Godot.Vector3) := Apply_Torque;
      procedure Apply_Torque_Thunk
        is new Godot.Virtuals.PhysicsDirectBodyState3DExtension.Apply_Torque
          (Extended, Apply_Torque_Callback);
      Add_Constant_Central_Force_Callback :
        access procedure
          (Self  : in out Extended;
           Force : Godot.Vector3) := Add_Constant_Central_Force;
      procedure Add_Constant_Central_Force_Thunk
        is new Godot.Virtuals.PhysicsDirectBodyState3DExtension.Add_Constant_Central_Force
          (Extended, Add_Constant_Central_Force_Callback);
      Add_Constant_Force_Callback :
        access procedure
          (Self     : in out Extended;
           Force    : Godot.Vector3;
           Position : Godot.Vector3) := Add_Constant_Force;
      procedure Add_Constant_Force_Thunk
        is new Godot.Virtuals.PhysicsDirectBodyState3DExtension.Add_Constant_Force
          (Extended, Add_Constant_Force_Callback);
      Add_Constant_Torque_Callback :
        access procedure
          (Self   : in out Extended;
           Torque : Godot.Vector3) := Add_Constant_Torque;
      procedure Add_Constant_Torque_Thunk
        is new Godot.Virtuals.PhysicsDirectBodyState3DExtension.Add_Constant_Torque
          (Extended, Add_Constant_Torque_Callback);
      Set_Constant_Force_Callback :
        access procedure
          (Self  : in out Extended;
           Force : Godot.Vector3) := Set_Constant_Force;
      procedure Set_Constant_Force_Thunk
        is new Godot.Virtuals.PhysicsDirectBodyState3DExtension.Set_Constant_Force
          (Extended, Set_Constant_Force_Callback);
      Get_Constant_Force_Callback :
        access function
          (Self : in out Extended)
          return Godot.Vector3 := Get_Constant_Force;
      procedure Get_Constant_Force_Thunk
        is new Godot.Virtuals.PhysicsDirectBodyState3DExtension.Get_Constant_Force
          (Extended, Get_Constant_Force_Callback);
      Set_Constant_Torque_Callback :
        access procedure
          (Self   : in out Extended;
           Torque : Godot.Vector3) := Set_Constant_Torque;
      procedure Set_Constant_Torque_Thunk
        is new Godot.Virtuals.PhysicsDirectBodyState3DExtension.Set_Constant_Torque
          (Extended, Set_Constant_Torque_Callback);
      Get_Constant_Torque_Callback :
        access function
          (Self : in out Extended)
          return Godot.Vector3 := Get_Constant_Torque;
      procedure Get_Constant_Torque_Thunk
        is new Godot.Virtuals.PhysicsDirectBodyState3DExtension.Get_Constant_Torque
          (Extended, Get_Constant_Torque_Callback);
      Set_Sleep_State_Callback :
        access procedure
          (Self    : in out Extended;
           Enabled : Boolean) := Set_Sleep_State;
      procedure Set_Sleep_State_Thunk
        is new Godot.Virtuals.PhysicsDirectBodyState3DExtension.Set_Sleep_State
          (Extended, Set_Sleep_State_Callback);
      Is_Sleeping_Callback :
        access function
          (Self : in out Extended)
          return Boolean := Is_Sleeping;
      procedure Is_Sleeping_Thunk
        is new Godot.Virtuals.PhysicsDirectBodyState3DExtension.Is_Sleeping
          (Extended, Is_Sleeping_Callback);
      Set_Collision_Layer_Callback :
        access procedure
          (Self  : in out Extended;
           Layer : Interfaces.Unsigned_32) := Set_Collision_Layer;
      procedure Set_Collision_Layer_Thunk
        is new Godot.Virtuals.PhysicsDirectBodyState3DExtension.Set_Collision_Layer
          (Extended, Set_Collision_Layer_Callback);
      Get_Collision_Layer_Callback :
        access function
          (Self : in out Extended)
          return Interfaces.Unsigned_32 := Get_Collision_Layer;
      procedure Get_Collision_Layer_Thunk
        is new Godot.Virtuals.PhysicsDirectBodyState3DExtension.Get_Collision_Layer
          (Extended, Get_Collision_Layer_Callback);
      Set_Collision_Mask_Callback :
        access procedure
          (Self : in out Extended;
           Mask : Interfaces.Unsigned_32) := Set_Collision_Mask;
      procedure Set_Collision_Mask_Thunk
        is new Godot.Virtuals.PhysicsDirectBodyState3DExtension.Set_Collision_Mask
          (Extended, Set_Collision_Mask_Callback);
      Get_Collision_Mask_Callback :
        access function
          (Self : in out Extended)
          return Interfaces.Unsigned_32 := Get_Collision_Mask;
      procedure Get_Collision_Mask_Thunk
        is new Godot.Virtuals.PhysicsDirectBodyState3DExtension.Get_Collision_Mask
          (Extended, Get_Collision_Mask_Callback);
      Get_Contact_Count_Callback :
        access function
          (Self : in out Extended)
          return Integer := Get_Contact_Count;
      procedure Get_Contact_Count_Thunk
        is new Godot.Virtuals.PhysicsDirectBodyState3DExtension.Get_Contact_Count
          (Extended, Get_Contact_Count_Callback);
      Get_Contact_Local_Position_Callback :
        access function
          (Self        : in out Extended;
           Contact_Idx : Integer)
          return Godot.Vector3 := Get_Contact_Local_Position;
      procedure Get_Contact_Local_Position_Thunk
        is new Godot.Virtuals.PhysicsDirectBodyState3DExtension.Get_Contact_Local_Position
          (Extended, Get_Contact_Local_Position_Callback);
      Get_Contact_Local_Normal_Callback :
        access function
          (Self        : in out Extended;
           Contact_Idx : Integer)
          return Godot.Vector3 := Get_Contact_Local_Normal;
      procedure Get_Contact_Local_Normal_Thunk
        is new Godot.Virtuals.PhysicsDirectBodyState3DExtension.Get_Contact_Local_Normal
          (Extended, Get_Contact_Local_Normal_Callback);
      Get_Contact_Impulse_Callback :
        access function
          (Self        : in out Extended;
           Contact_Idx : Integer)
          return Godot.Vector3 := Get_Contact_Impulse;
      procedure Get_Contact_Impulse_Thunk
        is new Godot.Virtuals.PhysicsDirectBodyState3DExtension.Get_Contact_Impulse
          (Extended, Get_Contact_Impulse_Callback);
      Get_Contact_Local_Shape_Callback :
        access function
          (Self        : in out Extended;
           Contact_Idx : Integer)
          return Integer := Get_Contact_Local_Shape;
      procedure Get_Contact_Local_Shape_Thunk
        is new Godot.Virtuals.PhysicsDirectBodyState3DExtension.Get_Contact_Local_Shape
          (Extended, Get_Contact_Local_Shape_Callback);
      Get_Contact_Local_Velocity_At_Position_Callback :
        access function
          (Self        : in out Extended;
           Contact_Idx : Integer)
          return Godot.Vector3 := Get_Contact_Local_Velocity_At_Position;
      procedure Get_Contact_Local_Velocity_At_Position_Thunk
        is new Godot.Virtuals.PhysicsDirectBodyState3DExtension.Get_Contact_Local_Velocity_At_Position
          (Extended, Get_Contact_Local_Velocity_At_Position_Callback);
      Get_Contact_Collider_Callback :
        access function
          (Self        : in out Extended;
           Contact_Idx : Integer)
          return Godot.RID := Get_Contact_Collider;
      procedure Get_Contact_Collider_Thunk
        is new Godot.Virtuals.PhysicsDirectBodyState3DExtension.Get_Contact_Collider
          (Extended, Get_Contact_Collider_Callback);
      Get_Contact_Collider_Position_Callback :
        access function
          (Self        : in out Extended;
           Contact_Idx : Integer)
          return Godot.Vector3 := Get_Contact_Collider_Position;
      procedure Get_Contact_Collider_Position_Thunk
        is new Godot.Virtuals.PhysicsDirectBodyState3DExtension.Get_Contact_Collider_Position
          (Extended, Get_Contact_Collider_Position_Callback);
      Get_Contact_Collider_Id_Callback :
        access function
          (Self        : in out Extended;
           Contact_Idx : Integer)
          return Interfaces.Unsigned_64 := Get_Contact_Collider_Id;
      procedure Get_Contact_Collider_Id_Thunk
        is new Godot.Virtuals.PhysicsDirectBodyState3DExtension.Get_Contact_Collider_Id
          (Extended, Get_Contact_Collider_Id_Callback);
      Get_Contact_Collider_Object_Callback :
        access function
          (Self        : in out Extended;
           Contact_Idx : Integer)
          return Godot.Object.Object'Class := Get_Contact_Collider_Object;
      procedure Get_Contact_Collider_Object_Thunk
        is new Godot.Virtuals.PhysicsDirectBodyState3DExtension.Get_Contact_Collider_Object
          (Extended, Get_Contact_Collider_Object_Callback);
      Get_Contact_Collider_Shape_Callback :
        access function
          (Self        : in out Extended;
           Contact_Idx : Integer)
          return Integer := Get_Contact_Collider_Shape;
      procedure Get_Contact_Collider_Shape_Thunk
        is new Godot.Virtuals.PhysicsDirectBodyState3DExtension.Get_Contact_Collider_Shape
          (Extended, Get_Contact_Collider_Shape_Callback);
      Get_Contact_Collider_Velocity_At_Position_Callback :
        access function
          (Self        : in out Extended;
           Contact_Idx : Integer)
          return Godot.Vector3 := Get_Contact_Collider_Velocity_At_Position;
      procedure Get_Contact_Collider_Velocity_At_Position_Thunk
        is new Godot.Virtuals.PhysicsDirectBodyState3DExtension.Get_Contact_Collider_Velocity_At_Position
          (Extended, Get_Contact_Collider_Velocity_At_Position_Callback);
      Get_Step_Callback :
        access function
          (Self : in out Extended)
          return Float := Get_Step;
      procedure Get_Step_Thunk
        is new Godot.Virtuals.PhysicsDirectBodyState3DExtension.Get_Step
          (Extended, Get_Step_Callback);
      Integrate_Forces_Callback :
        access procedure
          (Self : in out Extended) := Integrate_Forces;
      procedure Integrate_Forces_Thunk
        is new Godot.Virtuals.PhysicsDirectBodyState3DExtension.Integrate_Forces
          (Extended, Integrate_Forces_Callback);
      Get_Space_State_Callback :
        access function
          (Self : in out Extended)
          return Godot.PhysicsDirectSpaceState3D.PhysicsDirectSpaceState3D'Class := Get_Space_State;
      procedure Get_Space_State_Thunk
        is new Godot.Virtuals.PhysicsDirectBodyState3DExtension.Get_Space_State
          (Extended, Get_Space_State_Callback);
      pragma Warnings (On, "*is not modified, could be declared constant");

      procedure Register is
      begin
         Class := Registry.New_Class (Name, "PhysicsDirectBodyState3DExtension", New_Instance'Unrestricted_Access,
           Free_Instance'Unrestricted_Access, Runs_In_Editor);
         if Get_Total_Gravity /= null then
            Registry.Add_Virtual (Class, "_get_total_gravity", Get_Total_Gravity_Thunk'Unrestricted_Access);
         end if;
         if Get_Total_Linear_Damp /= null then
            Registry.Add_Virtual (Class, "_get_total_linear_damp", Get_Total_Linear_Damp_Thunk'Unrestricted_Access);
         end if;
         if Get_Total_Angular_Damp /= null then
            Registry.Add_Virtual (Class, "_get_total_angular_damp", Get_Total_Angular_Damp_Thunk'Unrestricted_Access);
         end if;
         if Get_Center_Of_Mass /= null then
            Registry.Add_Virtual (Class, "_get_center_of_mass", Get_Center_Of_Mass_Thunk'Unrestricted_Access);
         end if;
         if Get_Center_Of_Mass_Local /= null then
            Registry.Add_Virtual (Class, "_get_center_of_mass_local",
              Get_Center_Of_Mass_Local_Thunk'Unrestricted_Access);
         end if;
         if Get_Principal_Inertia_Axes /= null then
            Registry.Add_Virtual (Class, "_get_principal_inertia_axes",
              Get_Principal_Inertia_Axes_Thunk'Unrestricted_Access);
         end if;
         if Get_Inverse_Mass /= null then
            Registry.Add_Virtual (Class, "_get_inverse_mass", Get_Inverse_Mass_Thunk'Unrestricted_Access);
         end if;
         if Get_Inverse_Inertia /= null then
            Registry.Add_Virtual (Class, "_get_inverse_inertia", Get_Inverse_Inertia_Thunk'Unrestricted_Access);
         end if;
         if Get_Inverse_Inertia_Tensor /= null then
            Registry.Add_Virtual (Class, "_get_inverse_inertia_tensor",
              Get_Inverse_Inertia_Tensor_Thunk'Unrestricted_Access);
         end if;
         if Set_Linear_Velocity /= null then
            Registry.Add_Virtual (Class, "_set_linear_velocity", Set_Linear_Velocity_Thunk'Unrestricted_Access);
         end if;
         if Get_Linear_Velocity /= null then
            Registry.Add_Virtual (Class, "_get_linear_velocity", Get_Linear_Velocity_Thunk'Unrestricted_Access);
         end if;
         if Set_Angular_Velocity /= null then
            Registry.Add_Virtual (Class, "_set_angular_velocity", Set_Angular_Velocity_Thunk'Unrestricted_Access);
         end if;
         if Get_Angular_Velocity /= null then
            Registry.Add_Virtual (Class, "_get_angular_velocity", Get_Angular_Velocity_Thunk'Unrestricted_Access);
         end if;
         if Set_Transform /= null then
            Registry.Add_Virtual (Class, "_set_transform", Set_Transform_Thunk'Unrestricted_Access);
         end if;
         if Get_Transform /= null then
            Registry.Add_Virtual (Class, "_get_transform", Get_Transform_Thunk'Unrestricted_Access);
         end if;
         if Get_Velocity_At_Local_Position /= null then
            Registry.Add_Virtual (Class, "_get_velocity_at_local_position",
              Get_Velocity_At_Local_Position_Thunk'Unrestricted_Access);
         end if;
         if Apply_Central_Impulse /= null then
            Registry.Add_Virtual (Class, "_apply_central_impulse", Apply_Central_Impulse_Thunk'Unrestricted_Access);
         end if;
         if Apply_Impulse /= null then
            Registry.Add_Virtual (Class, "_apply_impulse", Apply_Impulse_Thunk'Unrestricted_Access);
         end if;
         if Apply_Torque_Impulse /= null then
            Registry.Add_Virtual (Class, "_apply_torque_impulse", Apply_Torque_Impulse_Thunk'Unrestricted_Access);
         end if;
         if Apply_Central_Force /= null then
            Registry.Add_Virtual (Class, "_apply_central_force", Apply_Central_Force_Thunk'Unrestricted_Access);
         end if;
         if Apply_Force /= null then
            Registry.Add_Virtual (Class, "_apply_force", Apply_Force_Thunk'Unrestricted_Access);
         end if;
         if Apply_Torque /= null then
            Registry.Add_Virtual (Class, "_apply_torque", Apply_Torque_Thunk'Unrestricted_Access);
         end if;
         if Add_Constant_Central_Force /= null then
            Registry.Add_Virtual (Class, "_add_constant_central_force",
              Add_Constant_Central_Force_Thunk'Unrestricted_Access);
         end if;
         if Add_Constant_Force /= null then
            Registry.Add_Virtual (Class, "_add_constant_force", Add_Constant_Force_Thunk'Unrestricted_Access);
         end if;
         if Add_Constant_Torque /= null then
            Registry.Add_Virtual (Class, "_add_constant_torque", Add_Constant_Torque_Thunk'Unrestricted_Access);
         end if;
         if Set_Constant_Force /= null then
            Registry.Add_Virtual (Class, "_set_constant_force", Set_Constant_Force_Thunk'Unrestricted_Access);
         end if;
         if Get_Constant_Force /= null then
            Registry.Add_Virtual (Class, "_get_constant_force", Get_Constant_Force_Thunk'Unrestricted_Access);
         end if;
         if Set_Constant_Torque /= null then
            Registry.Add_Virtual (Class, "_set_constant_torque", Set_Constant_Torque_Thunk'Unrestricted_Access);
         end if;
         if Get_Constant_Torque /= null then
            Registry.Add_Virtual (Class, "_get_constant_torque", Get_Constant_Torque_Thunk'Unrestricted_Access);
         end if;
         if Set_Sleep_State /= null then
            Registry.Add_Virtual (Class, "_set_sleep_state", Set_Sleep_State_Thunk'Unrestricted_Access);
         end if;
         if Is_Sleeping /= null then
            Registry.Add_Virtual (Class, "_is_sleeping", Is_Sleeping_Thunk'Unrestricted_Access);
         end if;
         if Set_Collision_Layer /= null then
            Registry.Add_Virtual (Class, "_set_collision_layer", Set_Collision_Layer_Thunk'Unrestricted_Access);
         end if;
         if Get_Collision_Layer /= null then
            Registry.Add_Virtual (Class, "_get_collision_layer", Get_Collision_Layer_Thunk'Unrestricted_Access);
         end if;
         if Set_Collision_Mask /= null then
            Registry.Add_Virtual (Class, "_set_collision_mask", Set_Collision_Mask_Thunk'Unrestricted_Access);
         end if;
         if Get_Collision_Mask /= null then
            Registry.Add_Virtual (Class, "_get_collision_mask", Get_Collision_Mask_Thunk'Unrestricted_Access);
         end if;
         if Get_Contact_Count /= null then
            Registry.Add_Virtual (Class, "_get_contact_count", Get_Contact_Count_Thunk'Unrestricted_Access);
         end if;
         if Get_Contact_Local_Position /= null then
            Registry.Add_Virtual (Class, "_get_contact_local_position",
              Get_Contact_Local_Position_Thunk'Unrestricted_Access);
         end if;
         if Get_Contact_Local_Normal /= null then
            Registry.Add_Virtual (Class, "_get_contact_local_normal",
              Get_Contact_Local_Normal_Thunk'Unrestricted_Access);
         end if;
         if Get_Contact_Impulse /= null then
            Registry.Add_Virtual (Class, "_get_contact_impulse", Get_Contact_Impulse_Thunk'Unrestricted_Access);
         end if;
         if Get_Contact_Local_Shape /= null then
            Registry.Add_Virtual (Class, "_get_contact_local_shape", Get_Contact_Local_Shape_Thunk'Unrestricted_Access);
         end if;
         if Get_Contact_Local_Velocity_At_Position /= null then
            Registry.Add_Virtual (Class, "_get_contact_local_velocity_at_position",
              Get_Contact_Local_Velocity_At_Position_Thunk'Unrestricted_Access);
         end if;
         if Get_Contact_Collider /= null then
            Registry.Add_Virtual (Class, "_get_contact_collider", Get_Contact_Collider_Thunk'Unrestricted_Access);
         end if;
         if Get_Contact_Collider_Position /= null then
            Registry.Add_Virtual (Class, "_get_contact_collider_position",
              Get_Contact_Collider_Position_Thunk'Unrestricted_Access);
         end if;
         if Get_Contact_Collider_Id /= null then
            Registry.Add_Virtual (Class, "_get_contact_collider_id", Get_Contact_Collider_Id_Thunk'Unrestricted_Access);
         end if;
         if Get_Contact_Collider_Object /= null then
            Registry.Add_Virtual (Class, "_get_contact_collider_object",
              Get_Contact_Collider_Object_Thunk'Unrestricted_Access);
         end if;
         if Get_Contact_Collider_Shape /= null then
            Registry.Add_Virtual (Class, "_get_contact_collider_shape",
              Get_Contact_Collider_Shape_Thunk'Unrestricted_Access);
         end if;
         if Get_Contact_Collider_Velocity_At_Position /= null then
            Registry.Add_Virtual (Class, "_get_contact_collider_velocity_at_position",
              Get_Contact_Collider_Velocity_At_Position_Thunk'Unrestricted_Access);
         end if;
         if Get_Step /= null then
            Registry.Add_Virtual (Class, "_get_step", Get_Step_Thunk'Unrestricted_Access);
         end if;
         if Integrate_Forces /= null then
            Registry.Add_Virtual (Class, "_integrate_forces", Integrate_Forces_Thunk'Unrestricted_Access);
         end if;
         if Get_Space_State /= null then
            Registry.Add_Virtual (Class, "_get_space_state", Get_Space_State_Thunk'Unrestricted_Access);
         end if;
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
      Runtime.Register_Class ("PhysicsDirectBodyState3DExtension",
        Godot.PhysicsDirectBodyState3DExtension.PhysicsDirectBodyState3DExtension'Tag, Make'Access, Counted => False);
   end Register;

begin
   Register;
end Godot.PhysicsDirectBodyState3DExtension;
