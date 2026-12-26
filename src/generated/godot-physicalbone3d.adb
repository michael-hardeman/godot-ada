--  GENERATED from extension_api.json by tools/generate.py. DO NOT EDIT.
--  Regenerate with: make generate

with Godot.Camera3D;
with Godot.InputEvent;
with Godot.PhysicsDirectBodyState3D;
with Godot.Runtime;
with Godot.Virtuals;
with Interfaces;
with System;
with Ada.Unchecked_Deallocation;
with System.Address_To_Access_Conversions;
with Godot.Registry;
with Godot.Virtuals.CollisionObject3D;
with Godot.Virtuals.Node;
with Godot.Virtuals.PhysicalBone3D;

package body Godot.PhysicalBone3D is

   pragma Warnings (Off, "use clause for type*");
   use type Interfaces.Integer_64;
   use type Interfaces.Unsigned_8;
   pragma Warnings (On, "use clause for type*");

   function Make (Handle : System.Address; Counted : Boolean) return Godot.Wrapper'Class is
   begin
      return Result : Godot.PhysicalBone3D.PhysicalBone3D do
         Godot.Wrapper (Result).Handle := Handle;
         Godot.Wrapper (Result).Counted := Counted;
      end return;
   end Make;

   function Create return PhysicalBone3D'Class is
   begin
      return PhysicalBone3D'Class (Runtime.Construct_Object ("PhysicalBone3D", PhysicalBone3D'Tag, Counted => False));
   end Create;

   Apply_Central_Impulse_Bind : Runtime.Method_Cache;

   procedure Apply_Central_Impulse (Self : Godot.PhysicalBone3D.PhysicalBone3D; Impulse : Godot.Vector3) is
      Impulse_Argument : aliased constant Godot.Vector3 := Impulse;
   begin
      Runtime.Call (Apply_Central_Impulse_Bind, "PhysicalBone3D", "apply_central_impulse", 3460891852,
         Godot.Handle (Self), [Impulse_Argument'Address], System.Null_Address);
   end Apply_Central_Impulse;

   Apply_Impulse_Bind : Runtime.Method_Cache;

   procedure Apply_Impulse
     (Self     : Godot.PhysicalBone3D.PhysicalBone3D;
      Impulse  : Godot.Vector3;
      Position : Godot.Vector3 := Godot.Vector3'(0.0, 0.0, 0.0)) is
      Impulse_Argument : aliased constant Godot.Vector3 := Impulse;
      Position_Argument : aliased constant Godot.Vector3 := Position;
   begin
      Runtime.Call (Apply_Impulse_Bind, "PhysicalBone3D", "apply_impulse", 2754756483, Godot.Handle (Self),
         [Impulse_Argument'Address, Position_Argument'Address], System.Null_Address);
   end Apply_Impulse;

   Set_Joint_Type_Bind : Runtime.Method_Cache;

   procedure Set_Joint_Type (Self : Godot.PhysicalBone3D.PhysicalBone3D; Joint_Type : Godot.PhysicalBone3D.JointType) is
      Joint_Type_Argument : aliased constant Interfaces.Integer_64 :=
        Godot.PhysicalBone3D.JointType'Enum_Rep (Joint_Type);
   begin
      Runtime.Call (Set_Joint_Type_Bind, "PhysicalBone3D", "set_joint_type", 2289552604, Godot.Handle (Self),
         [Joint_Type_Argument'Address], System.Null_Address);
   end Set_Joint_Type;

   Get_Joint_Type_Bind : Runtime.Method_Cache;

   function Get_Joint_Type (Self : Godot.PhysicalBone3D.PhysicalBone3D) return Godot.PhysicalBone3D.JointType is
      Result : aliased Interfaces.Integer_64 := 0;
   begin
      Runtime.Call (Get_Joint_Type_Bind, "PhysicalBone3D", "get_joint_type", 931347320, Godot.Handle (Self),
         Runtime.NO_ARGUMENTS, Result'Address);
      return Godot.PhysicalBone3D.JointType'Enum_Val (Result);
   end Get_Joint_Type;

   Get_Joint_Rid_Bind : Runtime.Method_Cache;

   function Get_Joint_Rid (Self : Godot.PhysicalBone3D.PhysicalBone3D) return Godot.RID is
      Result : aliased Godot.RID;
   begin
      Runtime.Call (Get_Joint_Rid_Bind, "PhysicalBone3D", "get_joint_rid", 2944877500, Godot.Handle (Self),
         Runtime.NO_ARGUMENTS, Result'Address);
      return Result;
   end Get_Joint_Rid;

   Set_Joint_Offset_Bind : Runtime.Method_Cache;

   procedure Set_Joint_Offset (Self : Godot.PhysicalBone3D.PhysicalBone3D; Offset : Godot.Transform3D) is
      Offset_Argument : aliased constant Godot.Transform3D := Offset;
   begin
      Runtime.Call (Set_Joint_Offset_Bind, "PhysicalBone3D", "set_joint_offset", 2952846383, Godot.Handle (Self),
         [Offset_Argument'Address], System.Null_Address);
   end Set_Joint_Offset;

   Get_Joint_Offset_Bind : Runtime.Method_Cache;

   function Get_Joint_Offset (Self : Godot.PhysicalBone3D.PhysicalBone3D) return Godot.Transform3D is
      Result : aliased Godot.Transform3D;
   begin
      Runtime.Call (Get_Joint_Offset_Bind, "PhysicalBone3D", "get_joint_offset", 3229777777, Godot.Handle (Self),
         Runtime.NO_ARGUMENTS, Result'Address);
      return Result;
   end Get_Joint_Offset;

   Set_Joint_Rotation_Bind : Runtime.Method_Cache;

   procedure Set_Joint_Rotation (Self : Godot.PhysicalBone3D.PhysicalBone3D; Euler : Godot.Vector3) is
      Euler_Argument : aliased constant Godot.Vector3 := Euler;
   begin
      Runtime.Call (Set_Joint_Rotation_Bind, "PhysicalBone3D", "set_joint_rotation", 3460891852, Godot.Handle (Self),
         [Euler_Argument'Address], System.Null_Address);
   end Set_Joint_Rotation;

   Get_Joint_Rotation_Bind : Runtime.Method_Cache;

   function Get_Joint_Rotation (Self : Godot.PhysicalBone3D.PhysicalBone3D) return Godot.Vector3 is
      Result : aliased Godot.Vector3;
   begin
      Runtime.Call (Get_Joint_Rotation_Bind, "PhysicalBone3D", "get_joint_rotation", 3360562783, Godot.Handle (Self),
         Runtime.NO_ARGUMENTS, Result'Address);
      return Result;
   end Get_Joint_Rotation;

   Set_Body_Offset_Bind : Runtime.Method_Cache;

   procedure Set_Body_Offset (Self : Godot.PhysicalBone3D.PhysicalBone3D; Offset : Godot.Transform3D) is
      Offset_Argument : aliased constant Godot.Transform3D := Offset;
   begin
      Runtime.Call (Set_Body_Offset_Bind, "PhysicalBone3D", "set_body_offset", 2952846383, Godot.Handle (Self),
         [Offset_Argument'Address], System.Null_Address);
   end Set_Body_Offset;

   Get_Body_Offset_Bind : Runtime.Method_Cache;

   function Get_Body_Offset (Self : Godot.PhysicalBone3D.PhysicalBone3D) return Godot.Transform3D is
      Result : aliased Godot.Transform3D;
   begin
      Runtime.Call (Get_Body_Offset_Bind, "PhysicalBone3D", "get_body_offset", 3229777777, Godot.Handle (Self),
         Runtime.NO_ARGUMENTS, Result'Address);
      return Result;
   end Get_Body_Offset;

   Get_Simulate_Physics_Bind : Runtime.Method_Cache;

   function Get_Simulate_Physics (Self : Godot.PhysicalBone3D.PhysicalBone3D) return Boolean is
      Result : aliased Interfaces.Unsigned_8 := 0;
   begin
      Runtime.Call (Get_Simulate_Physics_Bind, "PhysicalBone3D", "get_simulate_physics", 2240911060,
         Godot.Handle (Self), Runtime.NO_ARGUMENTS, Result'Address);
      return Result /= 0;
   end Get_Simulate_Physics;

   Is_Simulating_Physics_Bind : Runtime.Method_Cache;

   function Is_Simulating_Physics (Self : Godot.PhysicalBone3D.PhysicalBone3D) return Boolean is
      Result : aliased Interfaces.Unsigned_8 := 0;
   begin
      Runtime.Call (Is_Simulating_Physics_Bind, "PhysicalBone3D", "is_simulating_physics", 2240911060,
         Godot.Handle (Self), Runtime.NO_ARGUMENTS, Result'Address);
      return Result /= 0;
   end Is_Simulating_Physics;

   Get_Bone_Id_Bind : Runtime.Method_Cache;

   function Get_Bone_Id (Self : Godot.PhysicalBone3D.PhysicalBone3D) return Integer is
      Result : aliased Interfaces.Integer_64 := 0;
   begin
      Runtime.Call (Get_Bone_Id_Bind, "PhysicalBone3D", "get_bone_id", 3905245786, Godot.Handle (Self),
         Runtime.NO_ARGUMENTS, Result'Address);
      return Integer (Result);
   end Get_Bone_Id;

   Set_Mass_Bind : Runtime.Method_Cache;

   procedure Set_Mass (Self : Godot.PhysicalBone3D.PhysicalBone3D; Mass : Float) is
      Mass_Argument : aliased constant Long_Float := Long_Float (Mass);
   begin
      Runtime.Call (Set_Mass_Bind, "PhysicalBone3D", "set_mass", 373806689, Godot.Handle (Self),
         [Mass_Argument'Address], System.Null_Address);
   end Set_Mass;

   Get_Mass_Bind : Runtime.Method_Cache;

   function Get_Mass (Self : Godot.PhysicalBone3D.PhysicalBone3D) return Float is
      Result : aliased Long_Float := 0.0;
   begin
      Runtime.Call (Get_Mass_Bind, "PhysicalBone3D", "get_mass", 1740695150, Godot.Handle (Self),
         Runtime.NO_ARGUMENTS, Result'Address);
      return Float (Result);
   end Get_Mass;

   Set_Friction_Bind : Runtime.Method_Cache;

   procedure Set_Friction (Self : Godot.PhysicalBone3D.PhysicalBone3D; Friction : Float) is
      Friction_Argument : aliased constant Long_Float := Long_Float (Friction);
   begin
      Runtime.Call (Set_Friction_Bind, "PhysicalBone3D", "set_friction", 373806689, Godot.Handle (Self),
         [Friction_Argument'Address], System.Null_Address);
   end Set_Friction;

   Get_Friction_Bind : Runtime.Method_Cache;

   function Get_Friction (Self : Godot.PhysicalBone3D.PhysicalBone3D) return Float is
      Result : aliased Long_Float := 0.0;
   begin
      Runtime.Call (Get_Friction_Bind, "PhysicalBone3D", "get_friction", 1740695150, Godot.Handle (Self),
         Runtime.NO_ARGUMENTS, Result'Address);
      return Float (Result);
   end Get_Friction;

   Set_Bounce_Bind : Runtime.Method_Cache;

   procedure Set_Bounce (Self : Godot.PhysicalBone3D.PhysicalBone3D; Bounce : Float) is
      Bounce_Argument : aliased constant Long_Float := Long_Float (Bounce);
   begin
      Runtime.Call (Set_Bounce_Bind, "PhysicalBone3D", "set_bounce", 373806689, Godot.Handle (Self),
         [Bounce_Argument'Address], System.Null_Address);
   end Set_Bounce;

   Get_Bounce_Bind : Runtime.Method_Cache;

   function Get_Bounce (Self : Godot.PhysicalBone3D.PhysicalBone3D) return Float is
      Result : aliased Long_Float := 0.0;
   begin
      Runtime.Call (Get_Bounce_Bind, "PhysicalBone3D", "get_bounce", 1740695150, Godot.Handle (Self),
         Runtime.NO_ARGUMENTS, Result'Address);
      return Float (Result);
   end Get_Bounce;

   Set_Gravity_Scale_Bind : Runtime.Method_Cache;

   procedure Set_Gravity_Scale (Self : Godot.PhysicalBone3D.PhysicalBone3D; Gravity_Scale : Float) is
      Gravity_Scale_Argument : aliased constant Long_Float := Long_Float (Gravity_Scale);
   begin
      Runtime.Call (Set_Gravity_Scale_Bind, "PhysicalBone3D", "set_gravity_scale", 373806689, Godot.Handle (Self),
         [Gravity_Scale_Argument'Address], System.Null_Address);
   end Set_Gravity_Scale;

   Get_Gravity_Scale_Bind : Runtime.Method_Cache;

   function Get_Gravity_Scale (Self : Godot.PhysicalBone3D.PhysicalBone3D) return Float is
      Result : aliased Long_Float := 0.0;
   begin
      Runtime.Call (Get_Gravity_Scale_Bind, "PhysicalBone3D", "get_gravity_scale", 1740695150, Godot.Handle (Self),
         Runtime.NO_ARGUMENTS, Result'Address);
      return Float (Result);
   end Get_Gravity_Scale;

   Set_Linear_Damp_Mode_Bind : Runtime.Method_Cache;

   procedure Set_Linear_Damp_Mode
     (Self             : Godot.PhysicalBone3D.PhysicalBone3D;
      Linear_Damp_Mode : Godot.PhysicalBone3D.DampMode) is
      Linear_Damp_Mode_Argument : aliased constant Interfaces.Integer_64 :=
        Godot.PhysicalBone3D.DampMode'Enum_Rep (Linear_Damp_Mode);
   begin
      Runtime.Call (Set_Linear_Damp_Mode_Bind, "PhysicalBone3D", "set_linear_damp_mode", 1244972221,
         Godot.Handle (Self), [Linear_Damp_Mode_Argument'Address], System.Null_Address);
   end Set_Linear_Damp_Mode;

   Get_Linear_Damp_Mode_Bind : Runtime.Method_Cache;

   function Get_Linear_Damp_Mode (Self : Godot.PhysicalBone3D.PhysicalBone3D) return Godot.PhysicalBone3D.DampMode is
      Result : aliased Interfaces.Integer_64 := 0;
   begin
      Runtime.Call (Get_Linear_Damp_Mode_Bind, "PhysicalBone3D", "get_linear_damp_mode", 205884699,
         Godot.Handle (Self), Runtime.NO_ARGUMENTS, Result'Address);
      return Godot.PhysicalBone3D.DampMode'Enum_Val (Result);
   end Get_Linear_Damp_Mode;

   Set_Angular_Damp_Mode_Bind : Runtime.Method_Cache;

   procedure Set_Angular_Damp_Mode
     (Self              : Godot.PhysicalBone3D.PhysicalBone3D;
      Angular_Damp_Mode : Godot.PhysicalBone3D.DampMode) is
      Angular_Damp_Mode_Argument : aliased constant Interfaces.Integer_64 :=
        Godot.PhysicalBone3D.DampMode'Enum_Rep (Angular_Damp_Mode);
   begin
      Runtime.Call (Set_Angular_Damp_Mode_Bind, "PhysicalBone3D", "set_angular_damp_mode", 1244972221,
         Godot.Handle (Self), [Angular_Damp_Mode_Argument'Address], System.Null_Address);
   end Set_Angular_Damp_Mode;

   Get_Angular_Damp_Mode_Bind : Runtime.Method_Cache;

   function Get_Angular_Damp_Mode (Self : Godot.PhysicalBone3D.PhysicalBone3D) return Godot.PhysicalBone3D.DampMode is
      Result : aliased Interfaces.Integer_64 := 0;
   begin
      Runtime.Call (Get_Angular_Damp_Mode_Bind, "PhysicalBone3D", "get_angular_damp_mode", 205884699,
         Godot.Handle (Self), Runtime.NO_ARGUMENTS, Result'Address);
      return Godot.PhysicalBone3D.DampMode'Enum_Val (Result);
   end Get_Angular_Damp_Mode;

   Set_Linear_Damp_Bind : Runtime.Method_Cache;

   procedure Set_Linear_Damp (Self : Godot.PhysicalBone3D.PhysicalBone3D; Linear_Damp : Float) is
      Linear_Damp_Argument : aliased constant Long_Float := Long_Float (Linear_Damp);
   begin
      Runtime.Call (Set_Linear_Damp_Bind, "PhysicalBone3D", "set_linear_damp", 373806689, Godot.Handle (Self),
         [Linear_Damp_Argument'Address], System.Null_Address);
   end Set_Linear_Damp;

   Get_Linear_Damp_Bind : Runtime.Method_Cache;

   function Get_Linear_Damp (Self : Godot.PhysicalBone3D.PhysicalBone3D) return Float is
      Result : aliased Long_Float := 0.0;
   begin
      Runtime.Call (Get_Linear_Damp_Bind, "PhysicalBone3D", "get_linear_damp", 1740695150, Godot.Handle (Self),
         Runtime.NO_ARGUMENTS, Result'Address);
      return Float (Result);
   end Get_Linear_Damp;

   Set_Angular_Damp_Bind : Runtime.Method_Cache;

   procedure Set_Angular_Damp (Self : Godot.PhysicalBone3D.PhysicalBone3D; Angular_Damp : Float) is
      Angular_Damp_Argument : aliased constant Long_Float := Long_Float (Angular_Damp);
   begin
      Runtime.Call (Set_Angular_Damp_Bind, "PhysicalBone3D", "set_angular_damp", 373806689, Godot.Handle (Self),
         [Angular_Damp_Argument'Address], System.Null_Address);
   end Set_Angular_Damp;

   Get_Angular_Damp_Bind : Runtime.Method_Cache;

   function Get_Angular_Damp (Self : Godot.PhysicalBone3D.PhysicalBone3D) return Float is
      Result : aliased Long_Float := 0.0;
   begin
      Runtime.Call (Get_Angular_Damp_Bind, "PhysicalBone3D", "get_angular_damp", 1740695150, Godot.Handle (Self),
         Runtime.NO_ARGUMENTS, Result'Address);
      return Float (Result);
   end Get_Angular_Damp;

   Set_Linear_Velocity_Bind : Runtime.Method_Cache;

   procedure Set_Linear_Velocity (Self : Godot.PhysicalBone3D.PhysicalBone3D; Linear_Velocity : Godot.Vector3) is
      Linear_Velocity_Argument : aliased constant Godot.Vector3 := Linear_Velocity;
   begin
      Runtime.Call (Set_Linear_Velocity_Bind, "PhysicalBone3D", "set_linear_velocity", 3460891852,
         Godot.Handle (Self), [Linear_Velocity_Argument'Address], System.Null_Address);
   end Set_Linear_Velocity;

   Get_Linear_Velocity_Bind : Runtime.Method_Cache;

   function Get_Linear_Velocity (Self : Godot.PhysicalBone3D.PhysicalBone3D) return Godot.Vector3 is
      Result : aliased Godot.Vector3;
   begin
      Runtime.Call (Get_Linear_Velocity_Bind, "PhysicalBone3D", "get_linear_velocity", 3360562783,
         Godot.Handle (Self), Runtime.NO_ARGUMENTS, Result'Address);
      return Result;
   end Get_Linear_Velocity;

   Set_Angular_Velocity_Bind : Runtime.Method_Cache;

   procedure Set_Angular_Velocity (Self : Godot.PhysicalBone3D.PhysicalBone3D; Angular_Velocity : Godot.Vector3) is
      Angular_Velocity_Argument : aliased constant Godot.Vector3 := Angular_Velocity;
   begin
      Runtime.Call (Set_Angular_Velocity_Bind, "PhysicalBone3D", "set_angular_velocity", 3460891852,
         Godot.Handle (Self), [Angular_Velocity_Argument'Address], System.Null_Address);
   end Set_Angular_Velocity;

   Get_Angular_Velocity_Bind : Runtime.Method_Cache;

   function Get_Angular_Velocity (Self : Godot.PhysicalBone3D.PhysicalBone3D) return Godot.Vector3 is
      Result : aliased Godot.Vector3;
   begin
      Runtime.Call (Get_Angular_Velocity_Bind, "PhysicalBone3D", "get_angular_velocity", 3360562783,
         Godot.Handle (Self), Runtime.NO_ARGUMENTS, Result'Address);
      return Result;
   end Get_Angular_Velocity;

   Set_Use_Custom_Integrator_Bind : Runtime.Method_Cache;

   procedure Set_Use_Custom_Integrator (Self : Godot.PhysicalBone3D.PhysicalBone3D; Enable : Boolean) is
      Enable_Argument : aliased constant Interfaces.Unsigned_8 := Boolean'Pos (Enable);
   begin
      Runtime.Call (Set_Use_Custom_Integrator_Bind, "PhysicalBone3D", "set_use_custom_integrator", 2586408642,
         Godot.Handle (Self), [Enable_Argument'Address], System.Null_Address);
   end Set_Use_Custom_Integrator;

   Is_Using_Custom_Integrator_Bind : Runtime.Method_Cache;

   function Is_Using_Custom_Integrator (Self : Godot.PhysicalBone3D.PhysicalBone3D) return Boolean is
      Result : aliased Interfaces.Unsigned_8 := 0;
   begin
      Runtime.Call (Is_Using_Custom_Integrator_Bind, "PhysicalBone3D", "is_using_custom_integrator", 2240911060,
         Godot.Handle (Self), Runtime.NO_ARGUMENTS, Result'Address);
      return Result /= 0;
   end Is_Using_Custom_Integrator;

   Set_Can_Sleep_Bind : Runtime.Method_Cache;

   procedure Set_Can_Sleep (Self : Godot.PhysicalBone3D.PhysicalBone3D; Able_To_Sleep : Boolean) is
      Able_To_Sleep_Argument : aliased constant Interfaces.Unsigned_8 := Boolean'Pos (Able_To_Sleep);
   begin
      Runtime.Call (Set_Can_Sleep_Bind, "PhysicalBone3D", "set_can_sleep", 2586408642, Godot.Handle (Self),
         [Able_To_Sleep_Argument'Address], System.Null_Address);
   end Set_Can_Sleep;

   Is_Able_To_Sleep_Bind : Runtime.Method_Cache;

   function Is_Able_To_Sleep (Self : Godot.PhysicalBone3D.PhysicalBone3D) return Boolean is
      Result : aliased Interfaces.Unsigned_8 := 0;
   begin
      Runtime.Call (Is_Able_To_Sleep_Bind, "PhysicalBone3D", "is_able_to_sleep", 36873697, Godot.Handle (Self),
         Runtime.NO_ARGUMENTS, Result'Address);
      return Result /= 0;
   end Is_Able_To_Sleep;

   package body Extension is

      package Conversions is new System.Address_To_Access_Conversions (Extended);
      procedure Deallocate is new Ada.Unchecked_Deallocation (Extended, Conversions.Object_Pointer);

      Class : Registry.Class_Access;

      function New_Instance (Object : System.Address) return System.Address is
         Instance : constant Conversions.Object_Pointer := new Extended;
      begin
         Godot.Wrapper (Instance.all).Handle := Object;
         return Conversions.To_Address (Instance);
      end New_Instance;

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
           State : Godot.PhysicsDirectBodyState3D.PhysicsDirectBodyState3D'Class) := Integrate_Forces;
      procedure Integrate_Forces_Thunk
        is new Godot.Virtuals.PhysicalBone3D.Integrate_Forces
          (Extended, Integrate_Forces_Callback);
      Input_Event_Callback :
        access procedure
          (Self           : in out Extended;
           Camera         : Godot.Camera3D.Camera3D'Class;
           Event          : Godot.InputEvent.InputEvent'Class;
           Event_Position : Godot.Vector3;
           Normal         : Godot.Vector3;
           Shape_Idx      : Integer) := Input_Event;
      procedure Input_Event_Thunk
        is new Godot.Virtuals.CollisionObject3D.Input_Event
          (Extended, Input_Event_Callback);
      Mouse_Enter_Callback :
        access procedure
          (Self : in out Extended) := Mouse_Enter;
      procedure Mouse_Enter_Thunk
        is new Godot.Virtuals.CollisionObject3D.Mouse_Enter
          (Extended, Mouse_Enter_Callback);
      Mouse_Exit_Callback :
        access procedure
          (Self : in out Extended) := Mouse_Exit;
      procedure Mouse_Exit_Thunk
        is new Godot.Virtuals.CollisionObject3D.Mouse_Exit
          (Extended, Mouse_Exit_Callback);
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
         Class := Registry.New_Class (Name, "PhysicalBone3D", New_Instance'Unrestricted_Access,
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
         Registry.Register (Class);
      end Register;

      function Get (Item : Godot.Wrapper'Class) return access Extended is
        (Conversions.To_Pointer (Registry.Instance_Of (Godot.Handle (Item), Class)));

   end Extension;

   procedure Register is
   begin
      Runtime.Register_Class ("PhysicalBone3D", Godot.PhysicalBone3D.PhysicalBone3D'Tag, Make'Access);
   end Register;

begin
   Register;
end Godot.PhysicalBone3D;
