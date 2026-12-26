--  GENERATED from extension_api.json by tools/generate.py. DO NOT EDIT.
--  Regenerate with: make generate

with Godot.InputEvent;
with Godot.Runtime;
with Godot.Virtuals;
with System;
with Ada.Unchecked_Deallocation;
with System.Address_To_Access_Conversions;
with Godot.Registry;
with Godot.Virtuals.Node;
with Godot.Virtuals.VisualInstance3D;

package body Godot.SoftBody3D is

   pragma Warnings (Off, "use clause for type*");
   use type Interfaces.Integer_64;
   use type Interfaces.Unsigned_8;
   pragma Warnings (On, "use clause for type*");

   function Make (Handle : System.Address; Counted : Boolean) return Godot.Wrapper'Class is
   begin
      return Result : Godot.SoftBody3D.SoftBody3D do
         Godot.Wrapper (Result).Handle := Handle;
         Godot.Wrapper (Result).Counted := Counted;
      end return;
   end Make;

   function Create return SoftBody3D'Class is
   begin
      return SoftBody3D'Class (Runtime.Construct_Object ("SoftBody3D", SoftBody3D'Tag));
   end Create;

   Get_Physics_Rid_Bind : Runtime.Method_Cache;

   function Get_Physics_Rid (Self : Godot.SoftBody3D.SoftBody3D) return Godot.RID is
      Result : aliased Godot.RID;
   begin
      Runtime.Call (Get_Physics_Rid_Bind, "SoftBody3D", "get_physics_rid", 2944877500,
         Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, Result'Address);
      return Result;
   end Get_Physics_Rid;

   Set_Collision_Mask_Bind : Runtime.Method_Cache;

   procedure Set_Collision_Mask (Self : Godot.SoftBody3D.SoftBody3D; Collision_Mask : Interfaces.Unsigned_32) is
      Collision_Mask_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Collision_Mask);
   begin
      Runtime.Call (Set_Collision_Mask_Bind, "SoftBody3D", "set_collision_mask", 1286410249,
         Runtime.Not_Null (Godot.Handle (Self)), [Collision_Mask_Argument'Address], System.Null_Address);
   end Set_Collision_Mask;

   Get_Collision_Mask_Bind : Runtime.Method_Cache;

   function Get_Collision_Mask (Self : Godot.SoftBody3D.SoftBody3D) return Interfaces.Unsigned_32 is
      Result : aliased Interfaces.Integer_64 := 0;
   begin
      Runtime.Call (Get_Collision_Mask_Bind, "SoftBody3D", "get_collision_mask", 3905245786,
         Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, Result'Address);
      return Interfaces.Unsigned_32 (Result);
   end Get_Collision_Mask;

   Set_Collision_Layer_Bind : Runtime.Method_Cache;

   procedure Set_Collision_Layer (Self : Godot.SoftBody3D.SoftBody3D; Collision_Layer : Interfaces.Unsigned_32) is
      Collision_Layer_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Collision_Layer);
   begin
      Runtime.Call (Set_Collision_Layer_Bind, "SoftBody3D", "set_collision_layer", 1286410249,
         Runtime.Not_Null (Godot.Handle (Self)), [Collision_Layer_Argument'Address], System.Null_Address);
   end Set_Collision_Layer;

   Get_Collision_Layer_Bind : Runtime.Method_Cache;

   function Get_Collision_Layer (Self : Godot.SoftBody3D.SoftBody3D) return Interfaces.Unsigned_32 is
      Result : aliased Interfaces.Integer_64 := 0;
   begin
      Runtime.Call (Get_Collision_Layer_Bind, "SoftBody3D", "get_collision_layer", 3905245786,
         Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, Result'Address);
      return Interfaces.Unsigned_32 (Result);
   end Get_Collision_Layer;

   Set_Collision_Mask_Value_Bind : Runtime.Method_Cache;

   procedure Set_Collision_Mask_Value
     (Self         : Godot.SoftBody3D.SoftBody3D;
      Layer_Number : Integer;
      Value        : Boolean) is
      Layer_Number_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Layer_Number);
      Value_Argument : aliased constant Interfaces.Unsigned_8 := Boolean'Pos (Value);
   begin
      Runtime.Call (Set_Collision_Mask_Value_Bind, "SoftBody3D", "set_collision_mask_value", 300928843,
         Runtime.Not_Null (Godot.Handle (Self)), [Layer_Number_Argument'Address, Value_Argument'Address],
         System.Null_Address);
   end Set_Collision_Mask_Value;

   Get_Collision_Mask_Value_Bind : Runtime.Method_Cache;

   function Get_Collision_Mask_Value (Self : Godot.SoftBody3D.SoftBody3D; Layer_Number : Integer) return Boolean is
      Layer_Number_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Layer_Number);
      Result : aliased Interfaces.Unsigned_8 := 0;
   begin
      Runtime.Call (Get_Collision_Mask_Value_Bind, "SoftBody3D", "get_collision_mask_value", 1116898809,
         Runtime.Not_Null (Godot.Handle (Self)), [Layer_Number_Argument'Address], Result'Address);
      return Result /= 0;
   end Get_Collision_Mask_Value;

   Set_Collision_Layer_Value_Bind : Runtime.Method_Cache;

   procedure Set_Collision_Layer_Value
     (Self         : Godot.SoftBody3D.SoftBody3D;
      Layer_Number : Integer;
      Value        : Boolean) is
      Layer_Number_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Layer_Number);
      Value_Argument : aliased constant Interfaces.Unsigned_8 := Boolean'Pos (Value);
   begin
      Runtime.Call (Set_Collision_Layer_Value_Bind, "SoftBody3D", "set_collision_layer_value", 300928843,
         Runtime.Not_Null (Godot.Handle (Self)), [Layer_Number_Argument'Address, Value_Argument'Address],
         System.Null_Address);
   end Set_Collision_Layer_Value;

   Get_Collision_Layer_Value_Bind : Runtime.Method_Cache;

   function Get_Collision_Layer_Value (Self : Godot.SoftBody3D.SoftBody3D; Layer_Number : Integer) return Boolean is
      Layer_Number_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Layer_Number);
      Result : aliased Interfaces.Unsigned_8 := 0;
   begin
      Runtime.Call (Get_Collision_Layer_Value_Bind, "SoftBody3D", "get_collision_layer_value", 1116898809,
         Runtime.Not_Null (Godot.Handle (Self)), [Layer_Number_Argument'Address], Result'Address);
      return Result /= 0;
   end Get_Collision_Layer_Value;

   Set_Parent_Collision_Ignore_Bind : Runtime.Method_Cache;

   procedure Set_Parent_Collision_Ignore
     (Self                    : Godot.SoftBody3D.SoftBody3D;
      Parent_Collision_Ignore : Godot.NodePath) is
   begin
      Runtime.Call (Set_Parent_Collision_Ignore_Bind, "SoftBody3D", "set_parent_collision_ignore", 1348162250,
         Runtime.Not_Null (Godot.Handle (Self)), [Parent_Collision_Ignore.Value.Native'Address], System.Null_Address);
   end Set_Parent_Collision_Ignore;

   Get_Parent_Collision_Ignore_Bind : Runtime.Method_Cache;

   function Get_Parent_Collision_Ignore (Self : Godot.SoftBody3D.SoftBody3D) return Godot.NodePath is
      Result : aliased Godot.NodePath;
   begin
      Runtime.Call (Get_Parent_Collision_Ignore_Bind, "SoftBody3D", "get_parent_collision_ignore", 4075236667,
         Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, Result.Value.Native'Address);
      return Result;
   end Get_Parent_Collision_Ignore;

   Set_Disable_Mode_Bind : Runtime.Method_Cache;

   procedure Set_Disable_Mode (Self : Godot.SoftBody3D.SoftBody3D; Mode : Godot.SoftBody3D.DisableMode) is
      Mode_Argument : aliased constant Interfaces.Integer_64 := Godot.SoftBody3D.DisableMode'Enum_Rep (Mode);
   begin
      Runtime.Call (Set_Disable_Mode_Bind, "SoftBody3D", "set_disable_mode", 1104158384,
         Runtime.Not_Null (Godot.Handle (Self)), [Mode_Argument'Address], System.Null_Address);
   end Set_Disable_Mode;

   Get_Disable_Mode_Bind : Runtime.Method_Cache;

   function Get_Disable_Mode (Self : Godot.SoftBody3D.SoftBody3D) return Godot.SoftBody3D.DisableMode is
      Result : aliased Interfaces.Integer_64 := 0;
   begin
      Runtime.Call (Get_Disable_Mode_Bind, "SoftBody3D", "get_disable_mode", 4135042476,
         Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, Result'Address);
      return Godot.SoftBody3D.DisableMode'Enum_Val (Result);
   end Get_Disable_Mode;

   Get_Collision_Exceptions_Bind : Runtime.Method_Cache;

   function Get_Collision_Exceptions (Self : Godot.SoftBody3D.SoftBody3D) return Godot.GArray is
      Result : aliased Godot.GArray;
   begin
      Runtime.Call (Get_Collision_Exceptions_Bind, "SoftBody3D", "get_collision_exceptions", 2915620761,
         Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, Result.Value.Native'Address);
      return Result;
   end Get_Collision_Exceptions;

   Add_Collision_Exception_With_Bind : Runtime.Method_Cache;

   procedure Add_Collision_Exception_With (Self : Godot.SoftBody3D.SoftBody3D; Body_Value : Godot.Node.Node'Class) is
      Body_Value_Argument : aliased constant System.Address := Godot.Handle (Body_Value);
   begin
      Runtime.Call (Add_Collision_Exception_With_Bind, "SoftBody3D", "add_collision_exception_with", 1078189570,
         Runtime.Not_Null (Godot.Handle (Self)), [Body_Value_Argument'Address], System.Null_Address);
   end Add_Collision_Exception_With;

   Remove_Collision_Exception_With_Bind : Runtime.Method_Cache;

   procedure Remove_Collision_Exception_With (Self : Godot.SoftBody3D.SoftBody3D; Body_Value : Godot.Node.Node'Class) is
      Body_Value_Argument : aliased constant System.Address := Godot.Handle (Body_Value);
   begin
      Runtime.Call (Remove_Collision_Exception_With_Bind, "SoftBody3D", "remove_collision_exception_with", 1078189570,
         Runtime.Not_Null (Godot.Handle (Self)), [Body_Value_Argument'Address], System.Null_Address);
   end Remove_Collision_Exception_With;

   Set_Simulation_Precision_Bind : Runtime.Method_Cache;

   procedure Set_Simulation_Precision (Self : Godot.SoftBody3D.SoftBody3D; Simulation_Precision : Integer) is
      Simulation_Precision_Argument : aliased constant Interfaces.Integer_64 :=
        Interfaces.Integer_64 (Simulation_Precision);
   begin
      Runtime.Call (Set_Simulation_Precision_Bind, "SoftBody3D", "set_simulation_precision", 1286410249,
         Runtime.Not_Null (Godot.Handle (Self)), [Simulation_Precision_Argument'Address], System.Null_Address);
   end Set_Simulation_Precision;

   Get_Simulation_Precision_Bind : Runtime.Method_Cache;

   function Get_Simulation_Precision (Self : Godot.SoftBody3D.SoftBody3D) return Integer is
      Result : aliased Interfaces.Integer_64 := 0;
   begin
      Runtime.Call (Get_Simulation_Precision_Bind, "SoftBody3D", "get_simulation_precision", 2455072627,
         Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, Result'Address);
      return Integer (Result);
   end Get_Simulation_Precision;

   Set_Total_Mass_Bind : Runtime.Method_Cache;

   procedure Set_Total_Mass (Self : Godot.SoftBody3D.SoftBody3D; Mass : Float) is
      Mass_Argument : aliased constant Long_Float := Long_Float (Mass);
   begin
      Runtime.Call (Set_Total_Mass_Bind, "SoftBody3D", "set_total_mass", 373806689,
         Runtime.Not_Null (Godot.Handle (Self)), [Mass_Argument'Address], System.Null_Address);
   end Set_Total_Mass;

   Get_Total_Mass_Bind : Runtime.Method_Cache;

   function Get_Total_Mass (Self : Godot.SoftBody3D.SoftBody3D) return Float is
      Result : aliased Long_Float := 0.0;
   begin
      Runtime.Call (Get_Total_Mass_Bind, "SoftBody3D", "get_total_mass", 191475506,
         Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, Result'Address);
      return Float (Result);
   end Get_Total_Mass;

   Set_Linear_Stiffness_Bind : Runtime.Method_Cache;

   procedure Set_Linear_Stiffness (Self : Godot.SoftBody3D.SoftBody3D; Linear_Stiffness : Float) is
      Linear_Stiffness_Argument : aliased constant Long_Float := Long_Float (Linear_Stiffness);
   begin
      Runtime.Call (Set_Linear_Stiffness_Bind, "SoftBody3D", "set_linear_stiffness", 373806689,
         Runtime.Not_Null (Godot.Handle (Self)), [Linear_Stiffness_Argument'Address], System.Null_Address);
   end Set_Linear_Stiffness;

   Get_Linear_Stiffness_Bind : Runtime.Method_Cache;

   function Get_Linear_Stiffness (Self : Godot.SoftBody3D.SoftBody3D) return Float is
      Result : aliased Long_Float := 0.0;
   begin
      Runtime.Call (Get_Linear_Stiffness_Bind, "SoftBody3D", "get_linear_stiffness", 191475506,
         Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, Result'Address);
      return Float (Result);
   end Get_Linear_Stiffness;

   Set_Shrinking_Factor_Bind : Runtime.Method_Cache;

   procedure Set_Shrinking_Factor (Self : Godot.SoftBody3D.SoftBody3D; Shrinking_Factor : Float) is
      Shrinking_Factor_Argument : aliased constant Long_Float := Long_Float (Shrinking_Factor);
   begin
      Runtime.Call (Set_Shrinking_Factor_Bind, "SoftBody3D", "set_shrinking_factor", 373806689,
         Runtime.Not_Null (Godot.Handle (Self)), [Shrinking_Factor_Argument'Address], System.Null_Address);
   end Set_Shrinking_Factor;

   Get_Shrinking_Factor_Bind : Runtime.Method_Cache;

   function Get_Shrinking_Factor (Self : Godot.SoftBody3D.SoftBody3D) return Float is
      Result : aliased Long_Float := 0.0;
   begin
      Runtime.Call (Get_Shrinking_Factor_Bind, "SoftBody3D", "get_shrinking_factor", 191475506,
         Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, Result'Address);
      return Float (Result);
   end Get_Shrinking_Factor;

   Set_Pressure_Coefficient_Bind : Runtime.Method_Cache;

   procedure Set_Pressure_Coefficient (Self : Godot.SoftBody3D.SoftBody3D; Pressure_Coefficient : Float) is
      Pressure_Coefficient_Argument : aliased constant Long_Float := Long_Float (Pressure_Coefficient);
   begin
      Runtime.Call (Set_Pressure_Coefficient_Bind, "SoftBody3D", "set_pressure_coefficient", 373806689,
         Runtime.Not_Null (Godot.Handle (Self)), [Pressure_Coefficient_Argument'Address], System.Null_Address);
   end Set_Pressure_Coefficient;

   Get_Pressure_Coefficient_Bind : Runtime.Method_Cache;

   function Get_Pressure_Coefficient (Self : Godot.SoftBody3D.SoftBody3D) return Float is
      Result : aliased Long_Float := 0.0;
   begin
      Runtime.Call (Get_Pressure_Coefficient_Bind, "SoftBody3D", "get_pressure_coefficient", 191475506,
         Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, Result'Address);
      return Float (Result);
   end Get_Pressure_Coefficient;

   Set_Damping_Coefficient_Bind : Runtime.Method_Cache;

   procedure Set_Damping_Coefficient (Self : Godot.SoftBody3D.SoftBody3D; Damping_Coefficient : Float) is
      Damping_Coefficient_Argument : aliased constant Long_Float := Long_Float (Damping_Coefficient);
   begin
      Runtime.Call (Set_Damping_Coefficient_Bind, "SoftBody3D", "set_damping_coefficient", 373806689,
         Runtime.Not_Null (Godot.Handle (Self)), [Damping_Coefficient_Argument'Address], System.Null_Address);
   end Set_Damping_Coefficient;

   Get_Damping_Coefficient_Bind : Runtime.Method_Cache;

   function Get_Damping_Coefficient (Self : Godot.SoftBody3D.SoftBody3D) return Float is
      Result : aliased Long_Float := 0.0;
   begin
      Runtime.Call (Get_Damping_Coefficient_Bind, "SoftBody3D", "get_damping_coefficient", 191475506,
         Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, Result'Address);
      return Float (Result);
   end Get_Damping_Coefficient;

   Set_Drag_Coefficient_Bind : Runtime.Method_Cache;

   procedure Set_Drag_Coefficient (Self : Godot.SoftBody3D.SoftBody3D; Drag_Coefficient : Float) is
      Drag_Coefficient_Argument : aliased constant Long_Float := Long_Float (Drag_Coefficient);
   begin
      Runtime.Call (Set_Drag_Coefficient_Bind, "SoftBody3D", "set_drag_coefficient", 373806689,
         Runtime.Not_Null (Godot.Handle (Self)), [Drag_Coefficient_Argument'Address], System.Null_Address);
   end Set_Drag_Coefficient;

   Get_Drag_Coefficient_Bind : Runtime.Method_Cache;

   function Get_Drag_Coefficient (Self : Godot.SoftBody3D.SoftBody3D) return Float is
      Result : aliased Long_Float := 0.0;
   begin
      Runtime.Call (Get_Drag_Coefficient_Bind, "SoftBody3D", "get_drag_coefficient", 191475506,
         Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, Result'Address);
      return Float (Result);
   end Get_Drag_Coefficient;

   Get_Point_Transform_Bind : Runtime.Method_Cache;

   function Get_Point_Transform (Self : Godot.SoftBody3D.SoftBody3D; Point_Index : Integer) return Godot.Vector3 is
      Point_Index_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Point_Index);
      Result : aliased Godot.Vector3;
   begin
      Runtime.Call (Get_Point_Transform_Bind, "SoftBody3D", "get_point_transform", 871989493,
         Runtime.Not_Null (Godot.Handle (Self)), [Point_Index_Argument'Address], Result'Address);
      return Result;
   end Get_Point_Transform;

   Apply_Impulse_Bind : Runtime.Method_Cache;

   procedure Apply_Impulse
     (Self        : Godot.SoftBody3D.SoftBody3D;
      Point_Index : Integer;
      Impulse     : Godot.Vector3) is
      Point_Index_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Point_Index);
      Impulse_Argument : aliased constant Godot.Vector3 := Impulse;
   begin
      Runtime.Call (Apply_Impulse_Bind, "SoftBody3D", "apply_impulse", 1530502735,
         Runtime.Not_Null (Godot.Handle (Self)), [Point_Index_Argument'Address, Impulse_Argument'Address],
         System.Null_Address);
   end Apply_Impulse;

   Apply_Force_Bind : Runtime.Method_Cache;

   procedure Apply_Force
     (Self        : Godot.SoftBody3D.SoftBody3D;
      Point_Index : Integer;
      Force       : Godot.Vector3) is
      Point_Index_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Point_Index);
      Force_Argument : aliased constant Godot.Vector3 := Force;
   begin
      Runtime.Call (Apply_Force_Bind, "SoftBody3D", "apply_force", 1530502735, Runtime.Not_Null (Godot.Handle (Self)),
         [Point_Index_Argument'Address, Force_Argument'Address], System.Null_Address);
   end Apply_Force;

   Apply_Central_Impulse_Bind : Runtime.Method_Cache;

   procedure Apply_Central_Impulse (Self : Godot.SoftBody3D.SoftBody3D; Impulse : Godot.Vector3) is
      Impulse_Argument : aliased constant Godot.Vector3 := Impulse;
   begin
      Runtime.Call (Apply_Central_Impulse_Bind, "SoftBody3D", "apply_central_impulse", 3460891852,
         Runtime.Not_Null (Godot.Handle (Self)), [Impulse_Argument'Address], System.Null_Address);
   end Apply_Central_Impulse;

   Apply_Central_Force_Bind : Runtime.Method_Cache;

   procedure Apply_Central_Force (Self : Godot.SoftBody3D.SoftBody3D; Force : Godot.Vector3) is
      Force_Argument : aliased constant Godot.Vector3 := Force;
   begin
      Runtime.Call (Apply_Central_Force_Bind, "SoftBody3D", "apply_central_force", 3460891852,
         Runtime.Not_Null (Godot.Handle (Self)), [Force_Argument'Address], System.Null_Address);
   end Apply_Central_Force;

   Set_Point_Pinned_Bind : Runtime.Method_Cache;

   procedure Set_Point_Pinned
     (Self            : Godot.SoftBody3D.SoftBody3D;
      Point_Index     : Integer;
      Pinned          : Boolean;
      Attachment_Path : Godot.NodePath := "";
      Insert_At       : Integer := -1) is
      Point_Index_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Point_Index);
      Pinned_Argument : aliased constant Interfaces.Unsigned_8 := Boolean'Pos (Pinned);
      Insert_At_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Insert_At);
   begin
      Runtime.Call (Set_Point_Pinned_Bind, "SoftBody3D", "set_point_pinned", 528784402,
         Runtime.Not_Null (Godot.Handle (Self)), [Point_Index_Argument'Address, Pinned_Argument'Address,
         Attachment_Path.Value.Native'Address, Insert_At_Argument'Address], System.Null_Address);
   end Set_Point_Pinned;

   Is_Point_Pinned_Bind : Runtime.Method_Cache;

   function Is_Point_Pinned (Self : Godot.SoftBody3D.SoftBody3D; Point_Index : Integer) return Boolean is
      Point_Index_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Point_Index);
      Result : aliased Interfaces.Unsigned_8 := 0;
   begin
      Runtime.Call (Is_Point_Pinned_Bind, "SoftBody3D", "is_point_pinned", 1116898809,
         Runtime.Not_Null (Godot.Handle (Self)), [Point_Index_Argument'Address], Result'Address);
      return Result /= 0;
   end Is_Point_Pinned;

   Get_Point_Count_Bind : Runtime.Method_Cache;

   function Get_Point_Count (Self : Godot.SoftBody3D.SoftBody3D) return Integer is
      Result : aliased Interfaces.Integer_64 := 0;
   begin
      Runtime.Call (Get_Point_Count_Bind, "SoftBody3D", "get_point_count", 3905245786,
         Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, Result'Address);
      return Integer (Result);
   end Get_Point_Count;

   Set_Ray_Pickable_Bind : Runtime.Method_Cache;

   procedure Set_Ray_Pickable (Self : Godot.SoftBody3D.SoftBody3D; Ray_Pickable : Boolean) is
      Ray_Pickable_Argument : aliased constant Interfaces.Unsigned_8 := Boolean'Pos (Ray_Pickable);
   begin
      Runtime.Call (Set_Ray_Pickable_Bind, "SoftBody3D", "set_ray_pickable", 2586408642,
         Runtime.Not_Null (Godot.Handle (Self)), [Ray_Pickable_Argument'Address], System.Null_Address);
   end Set_Ray_Pickable;

   Is_Ray_Pickable_Bind : Runtime.Method_Cache;

   function Is_Ray_Pickable (Self : Godot.SoftBody3D.SoftBody3D) return Boolean is
      Result : aliased Interfaces.Unsigned_8 := 0;
   begin
      Runtime.Call (Is_Ray_Pickable_Bind, "SoftBody3D", "is_ray_pickable", 36873697,
         Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, Result'Address);
      return Result /= 0;
   end Is_Ray_Pickable;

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
      Get_Aabb_Callback :
        access function
          (Self : in out Extended)
          return Godot.AABB := Get_Aabb;
      procedure Get_Aabb_Thunk
        is new Godot.Virtuals.VisualInstance3D.Get_Aabb
          (Extended, Get_Aabb_Callback);
      Process_Callback :
        access procedure
          (Self        : in out Extended;
           Delta_Value : Long_Float) := Process;
      procedure Process_Thunk
        is new Godot.Virtuals.Node.Process
          (Extended, Process_Callback);
      Physics_Process_Callback :
        access procedure
          (Self        : in out Extended;
           Delta_Value : Long_Float) := Physics_Process;
      procedure Physics_Process_Thunk
        is new Godot.Virtuals.Node.Physics_Process
          (Extended, Physics_Process_Callback);
      Enter_Tree_Callback :
        access procedure
          (Self : in out Extended) := Enter_Tree;
      procedure Enter_Tree_Thunk
        is new Godot.Virtuals.Node.Enter_Tree
          (Extended, Enter_Tree_Callback);
      Exit_Tree_Callback :
        access procedure
          (Self : in out Extended) := Exit_Tree;
      procedure Exit_Tree_Thunk
        is new Godot.Virtuals.Node.Exit_Tree
          (Extended, Exit_Tree_Callback);
      Ready_Callback :
        access procedure
          (Self : in out Extended) := Ready;
      procedure Ready_Thunk
        is new Godot.Virtuals.Node.Ready
          (Extended, Ready_Callback);
      Get_Configuration_Warnings_Callback :
        access function
          (Self : in out Extended)
          return Godot.PackedStringArray := Get_Configuration_Warnings;
      procedure Get_Configuration_Warnings_Thunk
        is new Godot.Virtuals.Node.Get_Configuration_Warnings
          (Extended, Get_Configuration_Warnings_Callback);
      Get_Accessibility_Configuration_Warnings_Callback :
        access function
          (Self : in out Extended)
          return Godot.PackedStringArray := Get_Accessibility_Configuration_Warnings;
      procedure Get_Accessibility_Configuration_Warnings_Thunk
        is new Godot.Virtuals.Node.Get_Accessibility_Configuration_Warnings
          (Extended, Get_Accessibility_Configuration_Warnings_Callback);
      Input_Callback :
        access procedure
          (Self  : in out Extended;
           Event : Godot.InputEvent.InputEvent'Class) := Input;
      procedure Input_Thunk
        is new Godot.Virtuals.Node.Input
          (Extended, Input_Callback);
      Shortcut_Input_Callback :
        access procedure
          (Self  : in out Extended;
           Event : Godot.InputEvent.InputEvent'Class) := Shortcut_Input;
      procedure Shortcut_Input_Thunk
        is new Godot.Virtuals.Node.Shortcut_Input
          (Extended, Shortcut_Input_Callback);
      Unhandled_Input_Callback :
        access procedure
          (Self  : in out Extended;
           Event : Godot.InputEvent.InputEvent'Class) := Unhandled_Input;
      procedure Unhandled_Input_Thunk
        is new Godot.Virtuals.Node.Unhandled_Input
          (Extended, Unhandled_Input_Callback);
      Unhandled_Key_Input_Callback :
        access procedure
          (Self  : in out Extended;
           Event : Godot.InputEvent.InputEvent'Class) := Unhandled_Key_Input;
      procedure Unhandled_Key_Input_Thunk
        is new Godot.Virtuals.Node.Unhandled_Key_Input
          (Extended, Unhandled_Key_Input_Callback);
      Get_Focused_Accessibility_Element_Callback :
        access function
          (Self : in out Extended)
          return Godot.RID := Get_Focused_Accessibility_Element;
      procedure Get_Focused_Accessibility_Element_Thunk
        is new Godot.Virtuals.Node.Get_Focused_Accessibility_Element
          (Extended, Get_Focused_Accessibility_Element_Callback);
      pragma Warnings (On, "*is not modified, could be declared constant");

      procedure Register is
      begin
         Class := Registry.New_Class (Name, "SoftBody3D", New_Instance'Unrestricted_Access,
           Free_Instance'Unrestricted_Access, Runs_In_Editor);
         if Get_Aabb /= null then
            Registry.Add_Virtual (Class, "_get_aabb", Get_Aabb_Thunk'Unrestricted_Access);
         end if;
         if Process /= null then
            Registry.Add_Virtual (Class, "_process", Process_Thunk'Unrestricted_Access);
         end if;
         if Physics_Process /= null then
            Registry.Add_Virtual (Class, "_physics_process", Physics_Process_Thunk'Unrestricted_Access);
         end if;
         if Enter_Tree /= null then
            Registry.Add_Virtual (Class, "_enter_tree", Enter_Tree_Thunk'Unrestricted_Access);
         end if;
         if Exit_Tree /= null then
            Registry.Add_Virtual (Class, "_exit_tree", Exit_Tree_Thunk'Unrestricted_Access);
         end if;
         if Ready /= null then
            Registry.Add_Virtual (Class, "_ready", Ready_Thunk'Unrestricted_Access);
         end if;
         if Get_Configuration_Warnings /= null then
            Registry.Add_Virtual (Class, "_get_configuration_warnings",
              Get_Configuration_Warnings_Thunk'Unrestricted_Access);
         end if;
         if Get_Accessibility_Configuration_Warnings /= null then
            Registry.Add_Virtual (Class, "_get_accessibility_configuration_warnings",
              Get_Accessibility_Configuration_Warnings_Thunk'Unrestricted_Access);
         end if;
         if Input /= null then
            Registry.Add_Virtual (Class, "_input", Input_Thunk'Unrestricted_Access);
         end if;
         if Shortcut_Input /= null then
            Registry.Add_Virtual (Class, "_shortcut_input", Shortcut_Input_Thunk'Unrestricted_Access);
         end if;
         if Unhandled_Input /= null then
            Registry.Add_Virtual (Class, "_unhandled_input", Unhandled_Input_Thunk'Unrestricted_Access);
         end if;
         if Unhandled_Key_Input /= null then
            Registry.Add_Virtual (Class, "_unhandled_key_input", Unhandled_Key_Input_Thunk'Unrestricted_Access);
         end if;
         if Get_Focused_Accessibility_Element /= null then
            Registry.Add_Virtual (Class, "_get_focused_accessibility_element",
              Get_Focused_Accessibility_Element_Thunk'Unrestricted_Access);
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
      Runtime.Register_Class ("SoftBody3D", Godot.SoftBody3D.SoftBody3D'Tag, Make'Access, Counted => False);
   end Register;

begin
   Register;
end Godot.SoftBody3D;
