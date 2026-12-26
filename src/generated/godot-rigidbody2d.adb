--  GENERATED from extension_api.json by tools/generate.py. DO NOT EDIT.
--  Regenerate with: make generate

with Godot.InputEvent;
with Godot.PhysicsDirectBodyState2D;
with Godot.PhysicsMaterial;
with Godot.Runtime;
with Godot.Viewport;
with Godot.Virtuals;
with Interfaces;
with System;
with Ada.Unchecked_Deallocation;
with System.Address_To_Access_Conversions;
with Godot.Registry;
with Godot.Virtuals.CanvasItem;
with Godot.Virtuals.CollisionObject2D;
with Godot.Virtuals.Node;
with Godot.Virtuals.RigidBody2D;

package body Godot.RigidBody2D is

   pragma Warnings (Off, "use clause for type*");
   use type Interfaces.Integer_64;
   use type Interfaces.Unsigned_8;
   pragma Warnings (On, "use clause for type*");

   function Make (Handle : System.Address; Counted : Boolean) return Godot.Wrapper'Class is
   begin
      return Result : Godot.RigidBody2D.RigidBody2D do
         Godot.Wrapper (Result).Handle := Handle;
         Godot.Wrapper (Result).Counted := Counted;
      end return;
   end Make;

   function Create return RigidBody2D'Class is
   begin
      return RigidBody2D'Class (Runtime.Construct_Object ("RigidBody2D", RigidBody2D'Tag));
   end Create;

   Set_Mass_Bind : Runtime.Method_Cache;

   procedure Set_Mass (Self : Godot.RigidBody2D.RigidBody2D; Mass : Float) is
      Mass_Argument : aliased constant Long_Float := Long_Float (Mass);
   begin
      Runtime.Call (Set_Mass_Bind, "RigidBody2D", "set_mass", 373806689, Runtime.Not_Null (Godot.Handle (Self)),
         [Mass_Argument'Address], System.Null_Address);
   end Set_Mass;

   Get_Mass_Bind : Runtime.Method_Cache;

   function Get_Mass (Self : Godot.RigidBody2D.RigidBody2D) return Float is
      Result : aliased Long_Float := 0.0;
   begin
      Runtime.Call (Get_Mass_Bind, "RigidBody2D", "get_mass", 1740695150, Runtime.Not_Null (Godot.Handle (Self)),
         Runtime.NO_ARGUMENTS, Result'Address);
      return Float (Result);
   end Get_Mass;

   Get_Inertia_Bind : Runtime.Method_Cache;

   function Get_Inertia (Self : Godot.RigidBody2D.RigidBody2D) return Float is
      Result : aliased Long_Float := 0.0;
   begin
      Runtime.Call (Get_Inertia_Bind, "RigidBody2D", "get_inertia", 1740695150,
         Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, Result'Address);
      return Float (Result);
   end Get_Inertia;

   Set_Inertia_Bind : Runtime.Method_Cache;

   procedure Set_Inertia (Self : Godot.RigidBody2D.RigidBody2D; Inertia : Float) is
      Inertia_Argument : aliased constant Long_Float := Long_Float (Inertia);
   begin
      Runtime.Call (Set_Inertia_Bind, "RigidBody2D", "set_inertia", 373806689, Runtime.Not_Null (Godot.Handle (Self)),
         [Inertia_Argument'Address], System.Null_Address);
   end Set_Inertia;

   Set_Center_Of_Mass_Mode_Bind : Runtime.Method_Cache;

   procedure Set_Center_Of_Mass_Mode
     (Self : Godot.RigidBody2D.RigidBody2D;
      Mode : Godot.RigidBody2D.CenterOfMassMode) is
      Mode_Argument : aliased constant Interfaces.Integer_64 := Godot.RigidBody2D.CenterOfMassMode'Enum_Rep (Mode);
   begin
      Runtime.Call (Set_Center_Of_Mass_Mode_Bind, "RigidBody2D", "set_center_of_mass_mode", 1757235706,
         Runtime.Not_Null (Godot.Handle (Self)), [Mode_Argument'Address], System.Null_Address);
   end Set_Center_Of_Mass_Mode;

   Get_Center_Of_Mass_Mode_Bind : Runtime.Method_Cache;

   function Get_Center_Of_Mass_Mode (Self : Godot.RigidBody2D.RigidBody2D) return Godot.RigidBody2D.CenterOfMassMode is
      Result : aliased Interfaces.Integer_64 := 0;
   begin
      Runtime.Call (Get_Center_Of_Mass_Mode_Bind, "RigidBody2D", "get_center_of_mass_mode", 3277132817,
         Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, Result'Address);
      return Godot.RigidBody2D.CenterOfMassMode'Enum_Val (Result);
   end Get_Center_Of_Mass_Mode;

   Set_Center_Of_Mass_Bind : Runtime.Method_Cache;

   procedure Set_Center_Of_Mass (Self : Godot.RigidBody2D.RigidBody2D; Center_Of_Mass : Godot.Vector2) is
      Center_Of_Mass_Argument : aliased constant Godot.Vector2 := Center_Of_Mass;
   begin
      Runtime.Call (Set_Center_Of_Mass_Bind, "RigidBody2D", "set_center_of_mass", 743155724,
         Runtime.Not_Null (Godot.Handle (Self)), [Center_Of_Mass_Argument'Address], System.Null_Address);
   end Set_Center_Of_Mass;

   Get_Center_Of_Mass_Bind : Runtime.Method_Cache;

   function Get_Center_Of_Mass (Self : Godot.RigidBody2D.RigidBody2D) return Godot.Vector2 is
      Result : aliased Godot.Vector2;
   begin
      Runtime.Call (Get_Center_Of_Mass_Bind, "RigidBody2D", "get_center_of_mass", 3341600327,
         Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, Result'Address);
      return Result;
   end Get_Center_Of_Mass;

   Set_Physics_Material_Override_Bind : Runtime.Method_Cache;

   procedure Set_Physics_Material_Override
     (Self                      : Godot.RigidBody2D.RigidBody2D;
      Physics_Material_Override : Godot.PhysicsMaterial.PhysicsMaterial'Class) is
      Physics_Material_Override_Argument : aliased constant System.Address := Godot.Handle (Physics_Material_Override);
   begin
      Runtime.Call (Set_Physics_Material_Override_Bind, "RigidBody2D", "set_physics_material_override", 1784508650,
         Runtime.Not_Null (Godot.Handle (Self)), [Physics_Material_Override_Argument'Address], System.Null_Address);
   end Set_Physics_Material_Override;

   Get_Physics_Material_Override_Bind : Runtime.Method_Cache;

   function Get_Physics_Material_Override
     (Self : Godot.RigidBody2D.RigidBody2D) return Godot.PhysicsMaterial.PhysicsMaterial'Class is
      Result : aliased System.Address := System.Null_Address;
   begin
      Runtime.Call (Get_Physics_Material_Override_Bind, "RigidBody2D", "get_physics_material_override", 2521850424,
         Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, Result'Address);
      return Godot.PhysicsMaterial.PhysicsMaterial'Class (Runtime.Wrap (Result,
         Godot.PhysicsMaterial.PhysicsMaterial'Tag, Owned => True));
   end Get_Physics_Material_Override;

   Set_Gravity_Scale_Bind : Runtime.Method_Cache;

   procedure Set_Gravity_Scale (Self : Godot.RigidBody2D.RigidBody2D; Gravity_Scale : Float) is
      Gravity_Scale_Argument : aliased constant Long_Float := Long_Float (Gravity_Scale);
   begin
      Runtime.Call (Set_Gravity_Scale_Bind, "RigidBody2D", "set_gravity_scale", 373806689,
         Runtime.Not_Null (Godot.Handle (Self)), [Gravity_Scale_Argument'Address], System.Null_Address);
   end Set_Gravity_Scale;

   Get_Gravity_Scale_Bind : Runtime.Method_Cache;

   function Get_Gravity_Scale (Self : Godot.RigidBody2D.RigidBody2D) return Float is
      Result : aliased Long_Float := 0.0;
   begin
      Runtime.Call (Get_Gravity_Scale_Bind, "RigidBody2D", "get_gravity_scale", 1740695150,
         Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, Result'Address);
      return Float (Result);
   end Get_Gravity_Scale;

   Set_Linear_Damp_Mode_Bind : Runtime.Method_Cache;

   procedure Set_Linear_Damp_Mode
     (Self             : Godot.RigidBody2D.RigidBody2D;
      Linear_Damp_Mode : Godot.RigidBody2D.DampMode) is
      Linear_Damp_Mode_Argument : aliased constant Interfaces.Integer_64 :=
        Godot.RigidBody2D.DampMode'Enum_Rep (Linear_Damp_Mode);
   begin
      Runtime.Call (Set_Linear_Damp_Mode_Bind, "RigidBody2D", "set_linear_damp_mode", 3406533708,
         Runtime.Not_Null (Godot.Handle (Self)), [Linear_Damp_Mode_Argument'Address], System.Null_Address);
   end Set_Linear_Damp_Mode;

   Get_Linear_Damp_Mode_Bind : Runtime.Method_Cache;

   function Get_Linear_Damp_Mode (Self : Godot.RigidBody2D.RigidBody2D) return Godot.RigidBody2D.DampMode is
      Result : aliased Interfaces.Integer_64 := 0;
   begin
      Runtime.Call (Get_Linear_Damp_Mode_Bind, "RigidBody2D", "get_linear_damp_mode", 2970511462,
         Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, Result'Address);
      return Godot.RigidBody2D.DampMode'Enum_Val (Result);
   end Get_Linear_Damp_Mode;

   Set_Angular_Damp_Mode_Bind : Runtime.Method_Cache;

   procedure Set_Angular_Damp_Mode
     (Self              : Godot.RigidBody2D.RigidBody2D;
      Angular_Damp_Mode : Godot.RigidBody2D.DampMode) is
      Angular_Damp_Mode_Argument : aliased constant Interfaces.Integer_64 :=
        Godot.RigidBody2D.DampMode'Enum_Rep (Angular_Damp_Mode);
   begin
      Runtime.Call (Set_Angular_Damp_Mode_Bind, "RigidBody2D", "set_angular_damp_mode", 3406533708,
         Runtime.Not_Null (Godot.Handle (Self)), [Angular_Damp_Mode_Argument'Address], System.Null_Address);
   end Set_Angular_Damp_Mode;

   Get_Angular_Damp_Mode_Bind : Runtime.Method_Cache;

   function Get_Angular_Damp_Mode (Self : Godot.RigidBody2D.RigidBody2D) return Godot.RigidBody2D.DampMode is
      Result : aliased Interfaces.Integer_64 := 0;
   begin
      Runtime.Call (Get_Angular_Damp_Mode_Bind, "RigidBody2D", "get_angular_damp_mode", 2970511462,
         Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, Result'Address);
      return Godot.RigidBody2D.DampMode'Enum_Val (Result);
   end Get_Angular_Damp_Mode;

   Set_Linear_Damp_Bind : Runtime.Method_Cache;

   procedure Set_Linear_Damp (Self : Godot.RigidBody2D.RigidBody2D; Linear_Damp : Float) is
      Linear_Damp_Argument : aliased constant Long_Float := Long_Float (Linear_Damp);
   begin
      Runtime.Call (Set_Linear_Damp_Bind, "RigidBody2D", "set_linear_damp", 373806689,
         Runtime.Not_Null (Godot.Handle (Self)), [Linear_Damp_Argument'Address], System.Null_Address);
   end Set_Linear_Damp;

   Get_Linear_Damp_Bind : Runtime.Method_Cache;

   function Get_Linear_Damp (Self : Godot.RigidBody2D.RigidBody2D) return Float is
      Result : aliased Long_Float := 0.0;
   begin
      Runtime.Call (Get_Linear_Damp_Bind, "RigidBody2D", "get_linear_damp", 1740695150,
         Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, Result'Address);
      return Float (Result);
   end Get_Linear_Damp;

   Set_Angular_Damp_Bind : Runtime.Method_Cache;

   procedure Set_Angular_Damp (Self : Godot.RigidBody2D.RigidBody2D; Angular_Damp : Float) is
      Angular_Damp_Argument : aliased constant Long_Float := Long_Float (Angular_Damp);
   begin
      Runtime.Call (Set_Angular_Damp_Bind, "RigidBody2D", "set_angular_damp", 373806689,
         Runtime.Not_Null (Godot.Handle (Self)), [Angular_Damp_Argument'Address], System.Null_Address);
   end Set_Angular_Damp;

   Get_Angular_Damp_Bind : Runtime.Method_Cache;

   function Get_Angular_Damp (Self : Godot.RigidBody2D.RigidBody2D) return Float is
      Result : aliased Long_Float := 0.0;
   begin
      Runtime.Call (Get_Angular_Damp_Bind, "RigidBody2D", "get_angular_damp", 1740695150,
         Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, Result'Address);
      return Float (Result);
   end Get_Angular_Damp;

   Set_Linear_Velocity_Bind : Runtime.Method_Cache;

   procedure Set_Linear_Velocity (Self : Godot.RigidBody2D.RigidBody2D; Linear_Velocity : Godot.Vector2) is
      Linear_Velocity_Argument : aliased constant Godot.Vector2 := Linear_Velocity;
   begin
      Runtime.Call (Set_Linear_Velocity_Bind, "RigidBody2D", "set_linear_velocity", 743155724,
         Runtime.Not_Null (Godot.Handle (Self)), [Linear_Velocity_Argument'Address], System.Null_Address);
   end Set_Linear_Velocity;

   Get_Linear_Velocity_Bind : Runtime.Method_Cache;

   function Get_Linear_Velocity (Self : Godot.RigidBody2D.RigidBody2D) return Godot.Vector2 is
      Result : aliased Godot.Vector2;
   begin
      Runtime.Call (Get_Linear_Velocity_Bind, "RigidBody2D", "get_linear_velocity", 3341600327,
         Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, Result'Address);
      return Result;
   end Get_Linear_Velocity;

   Set_Angular_Velocity_Bind : Runtime.Method_Cache;

   procedure Set_Angular_Velocity (Self : Godot.RigidBody2D.RigidBody2D; Angular_Velocity : Float) is
      Angular_Velocity_Argument : aliased constant Long_Float := Long_Float (Angular_Velocity);
   begin
      Runtime.Call (Set_Angular_Velocity_Bind, "RigidBody2D", "set_angular_velocity", 373806689,
         Runtime.Not_Null (Godot.Handle (Self)), [Angular_Velocity_Argument'Address], System.Null_Address);
   end Set_Angular_Velocity;

   Get_Angular_Velocity_Bind : Runtime.Method_Cache;

   function Get_Angular_Velocity (Self : Godot.RigidBody2D.RigidBody2D) return Float is
      Result : aliased Long_Float := 0.0;
   begin
      Runtime.Call (Get_Angular_Velocity_Bind, "RigidBody2D", "get_angular_velocity", 1740695150,
         Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, Result'Address);
      return Float (Result);
   end Get_Angular_Velocity;

   Set_Max_Contacts_Reported_Bind : Runtime.Method_Cache;

   procedure Set_Max_Contacts_Reported (Self : Godot.RigidBody2D.RigidBody2D; Amount : Integer) is
      Amount_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Amount);
   begin
      Runtime.Call (Set_Max_Contacts_Reported_Bind, "RigidBody2D", "set_max_contacts_reported", 1286410249,
         Runtime.Not_Null (Godot.Handle (Self)), [Amount_Argument'Address], System.Null_Address);
   end Set_Max_Contacts_Reported;

   Get_Max_Contacts_Reported_Bind : Runtime.Method_Cache;

   function Get_Max_Contacts_Reported (Self : Godot.RigidBody2D.RigidBody2D) return Integer is
      Result : aliased Interfaces.Integer_64 := 0;
   begin
      Runtime.Call (Get_Max_Contacts_Reported_Bind, "RigidBody2D", "get_max_contacts_reported", 3905245786,
         Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, Result'Address);
      return Integer (Result);
   end Get_Max_Contacts_Reported;

   Get_Contact_Count_Bind : Runtime.Method_Cache;

   function Get_Contact_Count (Self : Godot.RigidBody2D.RigidBody2D) return Integer is
      Result : aliased Interfaces.Integer_64 := 0;
   begin
      Runtime.Call (Get_Contact_Count_Bind, "RigidBody2D", "get_contact_count", 3905245786,
         Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, Result'Address);
      return Integer (Result);
   end Get_Contact_Count;

   Set_Use_Custom_Integrator_Bind : Runtime.Method_Cache;

   procedure Set_Use_Custom_Integrator (Self : Godot.RigidBody2D.RigidBody2D; Enable : Boolean) is
      Enable_Argument : aliased constant Interfaces.Unsigned_8 := Boolean'Pos (Enable);
   begin
      Runtime.Call (Set_Use_Custom_Integrator_Bind, "RigidBody2D", "set_use_custom_integrator", 2586408642,
         Runtime.Not_Null (Godot.Handle (Self)), [Enable_Argument'Address], System.Null_Address);
   end Set_Use_Custom_Integrator;

   Is_Using_Custom_Integrator_Bind : Runtime.Method_Cache;

   function Is_Using_Custom_Integrator (Self : Godot.RigidBody2D.RigidBody2D) return Boolean is
      Result : aliased Interfaces.Unsigned_8 := 0;
   begin
      Runtime.Call (Is_Using_Custom_Integrator_Bind, "RigidBody2D", "is_using_custom_integrator", 2240911060,
         Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, Result'Address);
      return Result /= 0;
   end Is_Using_Custom_Integrator;

   Set_Contact_Monitor_Bind : Runtime.Method_Cache;

   procedure Set_Contact_Monitor (Self : Godot.RigidBody2D.RigidBody2D; Enabled : Boolean) is
      Enabled_Argument : aliased constant Interfaces.Unsigned_8 := Boolean'Pos (Enabled);
   begin
      Runtime.Call (Set_Contact_Monitor_Bind, "RigidBody2D", "set_contact_monitor", 2586408642,
         Runtime.Not_Null (Godot.Handle (Self)), [Enabled_Argument'Address], System.Null_Address);
   end Set_Contact_Monitor;

   Is_Contact_Monitor_Enabled_Bind : Runtime.Method_Cache;

   function Is_Contact_Monitor_Enabled (Self : Godot.RigidBody2D.RigidBody2D) return Boolean is
      Result : aliased Interfaces.Unsigned_8 := 0;
   begin
      Runtime.Call (Is_Contact_Monitor_Enabled_Bind, "RigidBody2D", "is_contact_monitor_enabled", 36873697,
         Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, Result'Address);
      return Result /= 0;
   end Is_Contact_Monitor_Enabled;

   Set_Continuous_Collision_Detection_Mode_Bind : Runtime.Method_Cache;

   procedure Set_Continuous_Collision_Detection_Mode
     (Self : Godot.RigidBody2D.RigidBody2D;
      Mode : Godot.RigidBody2D.CCDMode) is
      Mode_Argument : aliased constant Interfaces.Integer_64 := Godot.RigidBody2D.CCDMode'Enum_Rep (Mode);
   begin
      Runtime.Call (Set_Continuous_Collision_Detection_Mode_Bind, "RigidBody2D",
         "set_continuous_collision_detection_mode", 1000241384, Runtime.Not_Null (Godot.Handle (Self)),
         [Mode_Argument'Address], System.Null_Address);
   end Set_Continuous_Collision_Detection_Mode;

   Get_Continuous_Collision_Detection_Mode_Bind : Runtime.Method_Cache;

   function Get_Continuous_Collision_Detection_Mode
     (Self : Godot.RigidBody2D.RigidBody2D) return Godot.RigidBody2D.CCDMode is
      Result : aliased Interfaces.Integer_64 := 0;
   begin
      Runtime.Call (Get_Continuous_Collision_Detection_Mode_Bind, "RigidBody2D",
         "get_continuous_collision_detection_mode", 815214376, Runtime.Not_Null (Godot.Handle (Self)),
         Runtime.NO_ARGUMENTS, Result'Address);
      return Godot.RigidBody2D.CCDMode'Enum_Val (Result);
   end Get_Continuous_Collision_Detection_Mode;

   Get_Velocity_At_Local_Position_Bind : Runtime.Method_Cache;

   function Get_Velocity_At_Local_Position
     (Self           : Godot.RigidBody2D.RigidBody2D;
      Local_Position : Godot.Vector2) return Godot.Vector2 is
      Local_Position_Argument : aliased constant Godot.Vector2 := Local_Position;
      Result : aliased Godot.Vector2;
   begin
      Runtime.Call (Get_Velocity_At_Local_Position_Bind, "RigidBody2D", "get_velocity_at_local_position", 2656412154,
         Runtime.Not_Null (Godot.Handle (Self)), [Local_Position_Argument'Address], Result'Address);
      return Result;
   end Get_Velocity_At_Local_Position;

   Get_Velocity_At_Position_Bind : Runtime.Method_Cache;

   function Get_Velocity_At_Position
     (Self         : Godot.RigidBody2D.RigidBody2D;
      Global_Point : Godot.Vector2) return Godot.Vector2 is
      Global_Point_Argument : aliased constant Godot.Vector2 := Global_Point;
      Result : aliased Godot.Vector2;
   begin
      Runtime.Call (Get_Velocity_At_Position_Bind, "RigidBody2D", "get_velocity_at_position", 2656412154,
         Runtime.Not_Null (Godot.Handle (Self)), [Global_Point_Argument'Address], Result'Address);
      return Result;
   end Get_Velocity_At_Position;

   Set_Axis_Velocity_Bind : Runtime.Method_Cache;

   procedure Set_Axis_Velocity (Self : Godot.RigidBody2D.RigidBody2D; Axis_Velocity : Godot.Vector2) is
      Axis_Velocity_Argument : aliased constant Godot.Vector2 := Axis_Velocity;
   begin
      Runtime.Call (Set_Axis_Velocity_Bind, "RigidBody2D", "set_axis_velocity", 743155724,
         Runtime.Not_Null (Godot.Handle (Self)), [Axis_Velocity_Argument'Address], System.Null_Address);
   end Set_Axis_Velocity;

   Apply_Central_Impulse_Bind : Runtime.Method_Cache;

   procedure Apply_Central_Impulse
     (Self    : Godot.RigidBody2D.RigidBody2D;
      Impulse : Godot.Vector2 := Godot.Vector2'(0.0, 0.0)) is
      Impulse_Argument : aliased constant Godot.Vector2 := Impulse;
   begin
      Runtime.Call (Apply_Central_Impulse_Bind, "RigidBody2D", "apply_central_impulse", 3862383994,
         Runtime.Not_Null (Godot.Handle (Self)), [Impulse_Argument'Address], System.Null_Address);
   end Apply_Central_Impulse;

   Apply_Impulse_Bind : Runtime.Method_Cache;

   procedure Apply_Impulse
     (Self     : Godot.RigidBody2D.RigidBody2D;
      Impulse  : Godot.Vector2;
      Position : Godot.Vector2 := Godot.Vector2'(0.0, 0.0)) is
      Impulse_Argument : aliased constant Godot.Vector2 := Impulse;
      Position_Argument : aliased constant Godot.Vector2 := Position;
   begin
      Runtime.Call (Apply_Impulse_Bind, "RigidBody2D", "apply_impulse", 4288681949,
         Runtime.Not_Null (Godot.Handle (Self)), [Impulse_Argument'Address, Position_Argument'Address],
         System.Null_Address);
   end Apply_Impulse;

   Apply_Torque_Impulse_Bind : Runtime.Method_Cache;

   procedure Apply_Torque_Impulse (Self : Godot.RigidBody2D.RigidBody2D; Torque : Float) is
      Torque_Argument : aliased constant Long_Float := Long_Float (Torque);
   begin
      Runtime.Call (Apply_Torque_Impulse_Bind, "RigidBody2D", "apply_torque_impulse", 373806689,
         Runtime.Not_Null (Godot.Handle (Self)), [Torque_Argument'Address], System.Null_Address);
   end Apply_Torque_Impulse;

   Apply_Central_Force_Bind : Runtime.Method_Cache;

   procedure Apply_Central_Force (Self : Godot.RigidBody2D.RigidBody2D; Force : Godot.Vector2) is
      Force_Argument : aliased constant Godot.Vector2 := Force;
   begin
      Runtime.Call (Apply_Central_Force_Bind, "RigidBody2D", "apply_central_force", 743155724,
         Runtime.Not_Null (Godot.Handle (Self)), [Force_Argument'Address], System.Null_Address);
   end Apply_Central_Force;

   Apply_Force_Bind : Runtime.Method_Cache;

   procedure Apply_Force
     (Self     : Godot.RigidBody2D.RigidBody2D;
      Force    : Godot.Vector2;
      Position : Godot.Vector2 := Godot.Vector2'(0.0, 0.0)) is
      Force_Argument : aliased constant Godot.Vector2 := Force;
      Position_Argument : aliased constant Godot.Vector2 := Position;
   begin
      Runtime.Call (Apply_Force_Bind, "RigidBody2D", "apply_force", 4288681949,
         Runtime.Not_Null (Godot.Handle (Self)), [Force_Argument'Address, Position_Argument'Address],
         System.Null_Address);
   end Apply_Force;

   Apply_Torque_Bind : Runtime.Method_Cache;

   procedure Apply_Torque (Self : Godot.RigidBody2D.RigidBody2D; Torque : Float) is
      Torque_Argument : aliased constant Long_Float := Long_Float (Torque);
   begin
      Runtime.Call (Apply_Torque_Bind, "RigidBody2D", "apply_torque", 373806689,
         Runtime.Not_Null (Godot.Handle (Self)), [Torque_Argument'Address], System.Null_Address);
   end Apply_Torque;

   Add_Constant_Central_Force_Bind : Runtime.Method_Cache;

   procedure Add_Constant_Central_Force (Self : Godot.RigidBody2D.RigidBody2D; Force : Godot.Vector2) is
      Force_Argument : aliased constant Godot.Vector2 := Force;
   begin
      Runtime.Call (Add_Constant_Central_Force_Bind, "RigidBody2D", "add_constant_central_force", 743155724,
         Runtime.Not_Null (Godot.Handle (Self)), [Force_Argument'Address], System.Null_Address);
   end Add_Constant_Central_Force;

   Add_Constant_Force_Bind : Runtime.Method_Cache;

   procedure Add_Constant_Force
     (Self     : Godot.RigidBody2D.RigidBody2D;
      Force    : Godot.Vector2;
      Position : Godot.Vector2 := Godot.Vector2'(0.0, 0.0)) is
      Force_Argument : aliased constant Godot.Vector2 := Force;
      Position_Argument : aliased constant Godot.Vector2 := Position;
   begin
      Runtime.Call (Add_Constant_Force_Bind, "RigidBody2D", "add_constant_force", 4288681949,
         Runtime.Not_Null (Godot.Handle (Self)), [Force_Argument'Address, Position_Argument'Address],
         System.Null_Address);
   end Add_Constant_Force;

   Add_Constant_Torque_Bind : Runtime.Method_Cache;

   procedure Add_Constant_Torque (Self : Godot.RigidBody2D.RigidBody2D; Torque : Float) is
      Torque_Argument : aliased constant Long_Float := Long_Float (Torque);
   begin
      Runtime.Call (Add_Constant_Torque_Bind, "RigidBody2D", "add_constant_torque", 373806689,
         Runtime.Not_Null (Godot.Handle (Self)), [Torque_Argument'Address], System.Null_Address);
   end Add_Constant_Torque;

   Set_Constant_Force_Bind : Runtime.Method_Cache;

   procedure Set_Constant_Force (Self : Godot.RigidBody2D.RigidBody2D; Force : Godot.Vector2) is
      Force_Argument : aliased constant Godot.Vector2 := Force;
   begin
      Runtime.Call (Set_Constant_Force_Bind, "RigidBody2D", "set_constant_force", 743155724,
         Runtime.Not_Null (Godot.Handle (Self)), [Force_Argument'Address], System.Null_Address);
   end Set_Constant_Force;

   Get_Constant_Force_Bind : Runtime.Method_Cache;

   function Get_Constant_Force (Self : Godot.RigidBody2D.RigidBody2D) return Godot.Vector2 is
      Result : aliased Godot.Vector2;
   begin
      Runtime.Call (Get_Constant_Force_Bind, "RigidBody2D", "get_constant_force", 3341600327,
         Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, Result'Address);
      return Result;
   end Get_Constant_Force;

   Set_Constant_Torque_Bind : Runtime.Method_Cache;

   procedure Set_Constant_Torque (Self : Godot.RigidBody2D.RigidBody2D; Torque : Float) is
      Torque_Argument : aliased constant Long_Float := Long_Float (Torque);
   begin
      Runtime.Call (Set_Constant_Torque_Bind, "RigidBody2D", "set_constant_torque", 373806689,
         Runtime.Not_Null (Godot.Handle (Self)), [Torque_Argument'Address], System.Null_Address);
   end Set_Constant_Torque;

   Get_Constant_Torque_Bind : Runtime.Method_Cache;

   function Get_Constant_Torque (Self : Godot.RigidBody2D.RigidBody2D) return Float is
      Result : aliased Long_Float := 0.0;
   begin
      Runtime.Call (Get_Constant_Torque_Bind, "RigidBody2D", "get_constant_torque", 1740695150,
         Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, Result'Address);
      return Float (Result);
   end Get_Constant_Torque;

   Set_Sleeping_Bind : Runtime.Method_Cache;

   procedure Set_Sleeping (Self : Godot.RigidBody2D.RigidBody2D; Sleeping : Boolean) is
      Sleeping_Argument : aliased constant Interfaces.Unsigned_8 := Boolean'Pos (Sleeping);
   begin
      Runtime.Call (Set_Sleeping_Bind, "RigidBody2D", "set_sleeping", 2586408642,
         Runtime.Not_Null (Godot.Handle (Self)), [Sleeping_Argument'Address], System.Null_Address);
   end Set_Sleeping;

   Is_Sleeping_Bind : Runtime.Method_Cache;

   function Is_Sleeping (Self : Godot.RigidBody2D.RigidBody2D) return Boolean is
      Result : aliased Interfaces.Unsigned_8 := 0;
   begin
      Runtime.Call (Is_Sleeping_Bind, "RigidBody2D", "is_sleeping", 36873697, Runtime.Not_Null (Godot.Handle (Self)),
         Runtime.NO_ARGUMENTS, Result'Address);
      return Result /= 0;
   end Is_Sleeping;

   Set_Can_Sleep_Bind : Runtime.Method_Cache;

   procedure Set_Can_Sleep (Self : Godot.RigidBody2D.RigidBody2D; Able_To_Sleep : Boolean) is
      Able_To_Sleep_Argument : aliased constant Interfaces.Unsigned_8 := Boolean'Pos (Able_To_Sleep);
   begin
      Runtime.Call (Set_Can_Sleep_Bind, "RigidBody2D", "set_can_sleep", 2586408642,
         Runtime.Not_Null (Godot.Handle (Self)), [Able_To_Sleep_Argument'Address], System.Null_Address);
   end Set_Can_Sleep;

   Is_Able_To_Sleep_Bind : Runtime.Method_Cache;

   function Is_Able_To_Sleep (Self : Godot.RigidBody2D.RigidBody2D) return Boolean is
      Result : aliased Interfaces.Unsigned_8 := 0;
   begin
      Runtime.Call (Is_Able_To_Sleep_Bind, "RigidBody2D", "is_able_to_sleep", 36873697,
         Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, Result'Address);
      return Result /= 0;
   end Is_Able_To_Sleep;

   Set_Lock_Rotation_Enabled_Bind : Runtime.Method_Cache;

   procedure Set_Lock_Rotation_Enabled (Self : Godot.RigidBody2D.RigidBody2D; Lock_Rotation : Boolean) is
      Lock_Rotation_Argument : aliased constant Interfaces.Unsigned_8 := Boolean'Pos (Lock_Rotation);
   begin
      Runtime.Call (Set_Lock_Rotation_Enabled_Bind, "RigidBody2D", "set_lock_rotation_enabled", 2586408642,
         Runtime.Not_Null (Godot.Handle (Self)), [Lock_Rotation_Argument'Address], System.Null_Address);
   end Set_Lock_Rotation_Enabled;

   Is_Lock_Rotation_Enabled_Bind : Runtime.Method_Cache;

   function Is_Lock_Rotation_Enabled (Self : Godot.RigidBody2D.RigidBody2D) return Boolean is
      Result : aliased Interfaces.Unsigned_8 := 0;
   begin
      Runtime.Call (Is_Lock_Rotation_Enabled_Bind, "RigidBody2D", "is_lock_rotation_enabled", 36873697,
         Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, Result'Address);
      return Result /= 0;
   end Is_Lock_Rotation_Enabled;

   Set_Freeze_Enabled_Bind : Runtime.Method_Cache;

   procedure Set_Freeze_Enabled (Self : Godot.RigidBody2D.RigidBody2D; Freeze_Mode : Boolean) is
      Freeze_Mode_Argument : aliased constant Interfaces.Unsigned_8 := Boolean'Pos (Freeze_Mode);
   begin
      Runtime.Call (Set_Freeze_Enabled_Bind, "RigidBody2D", "set_freeze_enabled", 2586408642,
         Runtime.Not_Null (Godot.Handle (Self)), [Freeze_Mode_Argument'Address], System.Null_Address);
   end Set_Freeze_Enabled;

   Is_Freeze_Enabled_Bind : Runtime.Method_Cache;

   function Is_Freeze_Enabled (Self : Godot.RigidBody2D.RigidBody2D) return Boolean is
      Result : aliased Interfaces.Unsigned_8 := 0;
   begin
      Runtime.Call (Is_Freeze_Enabled_Bind, "RigidBody2D", "is_freeze_enabled", 36873697,
         Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, Result'Address);
      return Result /= 0;
   end Is_Freeze_Enabled;

   Set_Freeze_Mode_Bind : Runtime.Method_Cache;

   procedure Set_Freeze_Mode (Self : Godot.RigidBody2D.RigidBody2D; Freeze_Mode : Godot.RigidBody2D.FreezeMode) is
      Freeze_Mode_Argument : aliased constant Interfaces.Integer_64 :=
        Godot.RigidBody2D.FreezeMode'Enum_Rep (Freeze_Mode);
   begin
      Runtime.Call (Set_Freeze_Mode_Bind, "RigidBody2D", "set_freeze_mode", 1705112154,
         Runtime.Not_Null (Godot.Handle (Self)), [Freeze_Mode_Argument'Address], System.Null_Address);
   end Set_Freeze_Mode;

   Get_Freeze_Mode_Bind : Runtime.Method_Cache;

   function Get_Freeze_Mode (Self : Godot.RigidBody2D.RigidBody2D) return Godot.RigidBody2D.FreezeMode is
      Result : aliased Interfaces.Integer_64 := 0;
   begin
      Runtime.Call (Get_Freeze_Mode_Bind, "RigidBody2D", "get_freeze_mode", 2016872314,
         Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, Result'Address);
      return Godot.RigidBody2D.FreezeMode'Enum_Val (Result);
   end Get_Freeze_Mode;

   Get_Colliding_Bodies_Bind : Runtime.Method_Cache;

   function Get_Colliding_Bodies (Self : Godot.RigidBody2D.RigidBody2D) return Godot.GArray is
      Result : aliased Godot.GArray;
   begin
      Runtime.Call (Get_Colliding_Bodies_Bind, "RigidBody2D", "get_colliding_bodies", 3995934104,
         Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, Result.Value.Native'Address);
      return Result;
   end Get_Colliding_Bodies;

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
      Integrate_Forces_Callback :
        access procedure
          (Self  : in out Extended;
           State : Godot.PhysicsDirectBodyState2D.PhysicsDirectBodyState2D'Class) := Integrate_Forces;
      procedure Integrate_Forces_Thunk
        is new Godot.Virtuals.RigidBody2D.Integrate_Forces
          (Extended, Integrate_Forces_Callback);
      Input_Event_Callback :
        access procedure
          (Self           : in out Extended;
           Viewport_Value : Godot.Viewport.Viewport'Class;
           Event          : Godot.InputEvent.InputEvent'Class;
           Shape_Idx      : Integer) := Input_Event;
      procedure Input_Event_Thunk
        is new Godot.Virtuals.CollisionObject2D.Input_Event
          (Extended, Input_Event_Callback);
      Mouse_Enter_Callback :
        access procedure
          (Self : in out Extended) := Mouse_Enter;
      procedure Mouse_Enter_Thunk
        is new Godot.Virtuals.CollisionObject2D.Mouse_Enter
          (Extended, Mouse_Enter_Callback);
      Mouse_Exit_Callback :
        access procedure
          (Self : in out Extended) := Mouse_Exit;
      procedure Mouse_Exit_Thunk
        is new Godot.Virtuals.CollisionObject2D.Mouse_Exit
          (Extended, Mouse_Exit_Callback);
      Mouse_Shape_Enter_Callback :
        access procedure
          (Self      : in out Extended;
           Shape_Idx : Integer) := Mouse_Shape_Enter;
      procedure Mouse_Shape_Enter_Thunk
        is new Godot.Virtuals.CollisionObject2D.Mouse_Shape_Enter
          (Extended, Mouse_Shape_Enter_Callback);
      Mouse_Shape_Exit_Callback :
        access procedure
          (Self      : in out Extended;
           Shape_Idx : Integer) := Mouse_Shape_Exit;
      procedure Mouse_Shape_Exit_Thunk
        is new Godot.Virtuals.CollisionObject2D.Mouse_Shape_Exit
          (Extended, Mouse_Shape_Exit_Callback);
      Draw_Callback :
        access procedure
          (Self : in out Extended) := Draw;
      procedure Draw_Thunk
        is new Godot.Virtuals.CanvasItem.Draw
          (Extended, Draw_Callback);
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
         Class := Registry.New_Class (Name, "RigidBody2D", New_Instance'Unrestricted_Access,
           Free_Instance'Unrestricted_Access, Runs_In_Editor);
         if Integrate_Forces /= null then
            Registry.Add_Virtual (Class, "_integrate_forces", Integrate_Forces_Thunk'Unrestricted_Access);
         end if;
         if Input_Event /= null then
            Registry.Add_Virtual (Class, "_input_event", Input_Event_Thunk'Unrestricted_Access);
         end if;
         if Mouse_Enter /= null then
            Registry.Add_Virtual (Class, "_mouse_enter", Mouse_Enter_Thunk'Unrestricted_Access);
         end if;
         if Mouse_Exit /= null then
            Registry.Add_Virtual (Class, "_mouse_exit", Mouse_Exit_Thunk'Unrestricted_Access);
         end if;
         if Mouse_Shape_Enter /= null then
            Registry.Add_Virtual (Class, "_mouse_shape_enter", Mouse_Shape_Enter_Thunk'Unrestricted_Access);
         end if;
         if Mouse_Shape_Exit /= null then
            Registry.Add_Virtual (Class, "_mouse_shape_exit", Mouse_Shape_Exit_Thunk'Unrestricted_Access);
         end if;
         if Draw /= null then
            Registry.Add_Virtual (Class, "_draw", Draw_Thunk'Unrestricted_Access);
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
      Runtime.Register_Class ("RigidBody2D", Godot.RigidBody2D.RigidBody2D'Tag, Make'Access, Counted => False);
   end Register;

begin
   Register;
end Godot.RigidBody2D;
