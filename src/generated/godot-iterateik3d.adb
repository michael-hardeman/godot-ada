--  GENERATED from extension_api.json by tools/generate.py. DO NOT EDIT.
--  Regenerate with: make generate

with Godot.InputEvent;
with Godot.JointLimitation3D;
with Godot.Runtime;
with Godot.Skeleton3D;
with Godot.Virtuals;
with Interfaces;
with System;
with Ada.Unchecked_Deallocation;
with System.Address_To_Access_Conversions;
with Godot.Registry;
with Godot.Virtuals.Node;
with Godot.Virtuals.SkeletonModifier3D;

package body Godot.IterateIK3D is

   pragma Warnings (Off, "use clause for type*");
   use type Interfaces.Integer_64;
   use type Interfaces.Unsigned_8;
   pragma Warnings (On, "use clause for type*");

   function Make (Handle : System.Address; Counted : Boolean) return Godot.Wrapper'Class is
   begin
      return Result : Godot.IterateIK3D.IterateIK3D do
         Godot.Wrapper (Result).Handle := Handle;
         Godot.Wrapper (Result).Counted := Counted;
      end return;
   end Make;

   Set_Max_Iterations_Bind : Runtime.Method_Cache;

   procedure Set_Max_Iterations (Self : Godot.IterateIK3D.IterateIK3D; Max_Iterations : Integer) is
      Max_Iterations_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Max_Iterations);
   begin
      Runtime.Call (Set_Max_Iterations_Bind, "IterateIK3D", "set_max_iterations", 1286410249,
         Runtime.Not_Null (Godot.Handle (Self)), [Max_Iterations_Argument'Address], System.Null_Address);
   end Set_Max_Iterations;

   Get_Max_Iterations_Bind : Runtime.Method_Cache;

   function Get_Max_Iterations (Self : Godot.IterateIK3D.IterateIK3D) return Integer is
      Result : aliased Interfaces.Integer_64 := 0;
   begin
      Runtime.Call (Get_Max_Iterations_Bind, "IterateIK3D", "get_max_iterations", 3905245786,
         Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, Result'Address);
      return Integer (Result);
   end Get_Max_Iterations;

   Set_Min_Distance_Bind : Runtime.Method_Cache;

   procedure Set_Min_Distance (Self : Godot.IterateIK3D.IterateIK3D; Min_Distance : Long_Float) is
      Min_Distance_Argument : aliased constant Long_Float := Min_Distance;
   begin
      Runtime.Call (Set_Min_Distance_Bind, "IterateIK3D", "set_min_distance", 373806689,
         Runtime.Not_Null (Godot.Handle (Self)), [Min_Distance_Argument'Address], System.Null_Address);
   end Set_Min_Distance;

   Get_Min_Distance_Bind : Runtime.Method_Cache;

   function Get_Min_Distance (Self : Godot.IterateIK3D.IterateIK3D) return Long_Float is
      Result : aliased Long_Float := 0.0;
   begin
      Runtime.Call (Get_Min_Distance_Bind, "IterateIK3D", "get_min_distance", 1740695150,
         Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, Result'Address);
      return Result;
   end Get_Min_Distance;

   Set_Angular_Delta_Limit_Bind : Runtime.Method_Cache;

   procedure Set_Angular_Delta_Limit (Self : Godot.IterateIK3D.IterateIK3D; Angular_Delta_Limit : Long_Float) is
      Angular_Delta_Limit_Argument : aliased constant Long_Float := Angular_Delta_Limit;
   begin
      Runtime.Call (Set_Angular_Delta_Limit_Bind, "IterateIK3D", "set_angular_delta_limit", 373806689,
         Runtime.Not_Null (Godot.Handle (Self)), [Angular_Delta_Limit_Argument'Address], System.Null_Address);
   end Set_Angular_Delta_Limit;

   Get_Angular_Delta_Limit_Bind : Runtime.Method_Cache;

   function Get_Angular_Delta_Limit (Self : Godot.IterateIK3D.IterateIK3D) return Long_Float is
      Result : aliased Long_Float := 0.0;
   begin
      Runtime.Call (Get_Angular_Delta_Limit_Bind, "IterateIK3D", "get_angular_delta_limit", 1740695150,
         Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, Result'Address);
      return Result;
   end Get_Angular_Delta_Limit;

   Set_Deterministic_Bind : Runtime.Method_Cache;

   procedure Set_Deterministic (Self : Godot.IterateIK3D.IterateIK3D; Deterministic : Boolean) is
      Deterministic_Argument : aliased constant Interfaces.Unsigned_8 := Boolean'Pos (Deterministic);
   begin
      Runtime.Call (Set_Deterministic_Bind, "IterateIK3D", "set_deterministic", 2586408642,
         Runtime.Not_Null (Godot.Handle (Self)), [Deterministic_Argument'Address], System.Null_Address);
   end Set_Deterministic;

   Is_Deterministic_Bind : Runtime.Method_Cache;

   function Is_Deterministic (Self : Godot.IterateIK3D.IterateIK3D) return Boolean is
      Result : aliased Interfaces.Unsigned_8 := 0;
   begin
      Runtime.Call (Is_Deterministic_Bind, "IterateIK3D", "is_deterministic", 36873697,
         Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, Result'Address);
      return Result /= 0;
   end Is_Deterministic;

   Set_Target_Node_Bind : Runtime.Method_Cache;

   procedure Set_Target_Node
     (Self        : Godot.IterateIK3D.IterateIK3D;
      Index       : Integer;
      Target_Node : Godot.NodePath) is
      Index_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Index);
   begin
      Runtime.Call (Set_Target_Node_Bind, "IterateIK3D", "set_target_node", 2761262315,
         Runtime.Not_Null (Godot.Handle (Self)), [Index_Argument'Address, Target_Node.Value.Native'Address],
         System.Null_Address);
   end Set_Target_Node;

   Get_Target_Node_Bind : Runtime.Method_Cache;

   function Get_Target_Node (Self : Godot.IterateIK3D.IterateIK3D; Index : Integer) return Godot.NodePath is
      Index_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Index);
      Result : aliased Godot.NodePath;
   begin
      Runtime.Call (Get_Target_Node_Bind, "IterateIK3D", "get_target_node", 408788394,
         Runtime.Not_Null (Godot.Handle (Self)), [Index_Argument'Address], Result.Value.Native'Address);
      return Result;
   end Get_Target_Node;

   Set_Joint_Rotation_Axis_Bind : Runtime.Method_Cache;

   procedure Set_Joint_Rotation_Axis
     (Self  : Godot.IterateIK3D.IterateIK3D;
      Index : Integer;
      Joint : Integer;
      Axis  : Godot.SkeletonModifier3D.RotationAxis) is
      Index_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Index);
      Joint_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Joint);
      Axis_Argument : aliased constant Interfaces.Integer_64 := Godot.SkeletonModifier3D.RotationAxis'Enum_Rep (Axis);
   begin
      Runtime.Call (Set_Joint_Rotation_Axis_Bind, "IterateIK3D", "set_joint_rotation_axis", 1391134969,
         Runtime.Not_Null (Godot.Handle (Self)), [Index_Argument'Address, Joint_Argument'Address,
         Axis_Argument'Address], System.Null_Address);
   end Set_Joint_Rotation_Axis;

   Get_Joint_Rotation_Axis_Bind : Runtime.Method_Cache;

   function Get_Joint_Rotation_Axis
     (Self  : Godot.IterateIK3D.IterateIK3D;
      Index : Integer;
      Joint : Integer) return Godot.SkeletonModifier3D.RotationAxis is
      Index_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Index);
      Joint_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Joint);
      Result : aliased Interfaces.Integer_64 := 0;
   begin
      Runtime.Call (Get_Joint_Rotation_Axis_Bind, "IterateIK3D", "get_joint_rotation_axis", 3312594080,
         Runtime.Not_Null (Godot.Handle (Self)), [Index_Argument'Address, Joint_Argument'Address], Result'Address);
      return Godot.SkeletonModifier3D.RotationAxis'Enum_Val (Result);
   end Get_Joint_Rotation_Axis;

   Set_Joint_Rotation_Axis_Vector_Bind : Runtime.Method_Cache;

   procedure Set_Joint_Rotation_Axis_Vector
     (Self        : Godot.IterateIK3D.IterateIK3D;
      Index       : Integer;
      Joint       : Integer;
      Axis_Vector : Godot.Vector3) is
      Index_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Index);
      Joint_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Joint);
      Axis_Vector_Argument : aliased constant Godot.Vector3 := Axis_Vector;
   begin
      Runtime.Call (Set_Joint_Rotation_Axis_Vector_Bind, "IterateIK3D", "set_joint_rotation_axis_vector", 2866752138,
         Runtime.Not_Null (Godot.Handle (Self)), [Index_Argument'Address, Joint_Argument'Address,
         Axis_Vector_Argument'Address], System.Null_Address);
   end Set_Joint_Rotation_Axis_Vector;

   Get_Joint_Rotation_Axis_Vector_Bind : Runtime.Method_Cache;

   function Get_Joint_Rotation_Axis_Vector
     (Self  : Godot.IterateIK3D.IterateIK3D;
      Index : Integer;
      Joint : Integer) return Godot.Vector3 is
      Index_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Index);
      Joint_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Joint);
      Result : aliased Godot.Vector3;
   begin
      Runtime.Call (Get_Joint_Rotation_Axis_Vector_Bind, "IterateIK3D", "get_joint_rotation_axis_vector", 1592972041,
         Runtime.Not_Null (Godot.Handle (Self)), [Index_Argument'Address, Joint_Argument'Address], Result'Address);
      return Result;
   end Get_Joint_Rotation_Axis_Vector;

   Set_Joint_Limitation_Bind : Runtime.Method_Cache;

   procedure Set_Joint_Limitation
     (Self       : Godot.IterateIK3D.IterateIK3D;
      Index      : Integer;
      Joint      : Integer;
      Limitation : Godot.JointLimitation3D.JointLimitation3D'Class) is
      Index_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Index);
      Joint_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Joint);
      Limitation_Argument : aliased constant System.Address := Godot.Handle (Limitation);
   begin
      Runtime.Call (Set_Joint_Limitation_Bind, "IterateIK3D", "set_joint_limitation", 1194636955,
         Runtime.Not_Null (Godot.Handle (Self)), [Index_Argument'Address, Joint_Argument'Address,
         Limitation_Argument'Address], System.Null_Address);
   end Set_Joint_Limitation;

   Get_Joint_Limitation_Bind : Runtime.Method_Cache;

   function Get_Joint_Limitation
     (Self  : Godot.IterateIK3D.IterateIK3D;
      Index : Integer;
      Joint : Integer) return Godot.JointLimitation3D.JointLimitation3D'Class is
      Index_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Index);
      Joint_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Joint);
      Result : aliased System.Address := System.Null_Address;
   begin
      Runtime.Call (Get_Joint_Limitation_Bind, "IterateIK3D", "get_joint_limitation", 91665146,
         Runtime.Not_Null (Godot.Handle (Self)), [Index_Argument'Address, Joint_Argument'Address], Result'Address);
      return Godot.JointLimitation3D.JointLimitation3D'Class (Runtime.Wrap (Result,
         Godot.JointLimitation3D.JointLimitation3D'Tag, Owned => True));
   end Get_Joint_Limitation;

   Set_Joint_Limitation_Right_Axis_Bind : Runtime.Method_Cache;

   procedure Set_Joint_Limitation_Right_Axis
     (Self      : Godot.IterateIK3D.IterateIK3D;
      Index     : Integer;
      Joint     : Integer;
      Direction : Godot.SkeletonModifier3D.SecondaryDirection) is
      Index_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Index);
      Joint_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Joint);
      Direction_Argument : aliased constant Interfaces.Integer_64 :=
        Godot.SkeletonModifier3D.SecondaryDirection'Enum_Rep (Direction);
   begin
      Runtime.Call (Set_Joint_Limitation_Right_Axis_Bind, "IterateIK3D", "set_joint_limitation_right_axis",
         3838967147, Runtime.Not_Null (Godot.Handle (Self)), [Index_Argument'Address, Joint_Argument'Address,
         Direction_Argument'Address], System.Null_Address);
   end Set_Joint_Limitation_Right_Axis;

   Get_Joint_Limitation_Right_Axis_Bind : Runtime.Method_Cache;

   function Get_Joint_Limitation_Right_Axis
     (Self  : Godot.IterateIK3D.IterateIK3D;
      Index : Integer;
      Joint : Integer) return Godot.SkeletonModifier3D.SecondaryDirection is
      Index_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Index);
      Joint_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Joint);
      Result : aliased Interfaces.Integer_64 := 0;
   begin
      Runtime.Call (Get_Joint_Limitation_Right_Axis_Bind, "IterateIK3D", "get_joint_limitation_right_axis", 623936134,
         Runtime.Not_Null (Godot.Handle (Self)), [Index_Argument'Address, Joint_Argument'Address], Result'Address);
      return Godot.SkeletonModifier3D.SecondaryDirection'Enum_Val (Result);
   end Get_Joint_Limitation_Right_Axis;

   Set_Joint_Limitation_Right_Axis_Vector_Bind : Runtime.Method_Cache;

   procedure Set_Joint_Limitation_Right_Axis_Vector
     (Self   : Godot.IterateIK3D.IterateIK3D;
      Index  : Integer;
      Joint  : Integer;
      Vector : Godot.Vector3) is
      Index_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Index);
      Joint_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Joint);
      Vector_Argument : aliased constant Godot.Vector3 := Vector;
   begin
      Runtime.Call (Set_Joint_Limitation_Right_Axis_Vector_Bind, "IterateIK3D",
         "set_joint_limitation_right_axis_vector", 2866752138, Runtime.Not_Null (Godot.Handle (Self)),
         [Index_Argument'Address, Joint_Argument'Address, Vector_Argument'Address], System.Null_Address);
   end Set_Joint_Limitation_Right_Axis_Vector;

   Get_Joint_Limitation_Right_Axis_Vector_Bind : Runtime.Method_Cache;

   function Get_Joint_Limitation_Right_Axis_Vector
     (Self  : Godot.IterateIK3D.IterateIK3D;
      Index : Integer;
      Joint : Integer) return Godot.Vector3 is
      Index_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Index);
      Joint_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Joint);
      Result : aliased Godot.Vector3;
   begin
      Runtime.Call (Get_Joint_Limitation_Right_Axis_Vector_Bind, "IterateIK3D",
         "get_joint_limitation_right_axis_vector", 1592972041, Runtime.Not_Null (Godot.Handle (Self)),
         [Index_Argument'Address, Joint_Argument'Address], Result'Address);
      return Result;
   end Get_Joint_Limitation_Right_Axis_Vector;

   Set_Joint_Limitation_Rotation_Offset_Bind : Runtime.Method_Cache;

   procedure Set_Joint_Limitation_Rotation_Offset
     (Self   : Godot.IterateIK3D.IterateIK3D;
      Index  : Integer;
      Joint  : Integer;
      Offset : Godot.Quaternion) is
      Index_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Index);
      Joint_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Joint);
      Offset_Argument : aliased constant Godot.Quaternion := Offset;
   begin
      Runtime.Call (Set_Joint_Limitation_Rotation_Offset_Bind, "IterateIK3D", "set_joint_limitation_rotation_offset",
         4188936002, Runtime.Not_Null (Godot.Handle (Self)), [Index_Argument'Address, Joint_Argument'Address,
         Offset_Argument'Address], System.Null_Address);
   end Set_Joint_Limitation_Rotation_Offset;

   Get_Joint_Limitation_Rotation_Offset_Bind : Runtime.Method_Cache;

   function Get_Joint_Limitation_Rotation_Offset
     (Self  : Godot.IterateIK3D.IterateIK3D;
      Index : Integer;
      Joint : Integer) return Godot.Quaternion is
      Index_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Index);
      Joint_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Joint);
      Result : aliased Godot.Quaternion;
   begin
      Runtime.Call (Get_Joint_Limitation_Rotation_Offset_Bind, "IterateIK3D", "get_joint_limitation_rotation_offset",
         2722473700, Runtime.Not_Null (Godot.Handle (Self)), [Index_Argument'Address, Joint_Argument'Address],
         Result'Address);
      return Result;
   end Get_Joint_Limitation_Rotation_Offset;

   Set_Joint_Use_Rest_For_Limitation_Bind : Runtime.Method_Cache;

   procedure Set_Joint_Use_Rest_For_Limitation
     (Self    : Godot.IterateIK3D.IterateIK3D;
      Index   : Integer;
      Joint   : Integer;
      Enabled : Boolean) is
      Index_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Index);
      Joint_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Joint);
      Enabled_Argument : aliased constant Interfaces.Unsigned_8 := Boolean'Pos (Enabled);
   begin
      Runtime.Call (Set_Joint_Use_Rest_For_Limitation_Bind, "IterateIK3D", "set_joint_use_rest_for_limitation",
         1383440665, Runtime.Not_Null (Godot.Handle (Self)), [Index_Argument'Address, Joint_Argument'Address,
         Enabled_Argument'Address], System.Null_Address);
   end Set_Joint_Use_Rest_For_Limitation;

   Is_Joint_Using_Rest_For_Limitation_Bind : Runtime.Method_Cache;

   function Is_Joint_Using_Rest_For_Limitation
     (Self  : Godot.IterateIK3D.IterateIK3D;
      Index : Integer;
      Joint : Integer) return Boolean is
      Index_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Index);
      Joint_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Joint);
      Result : aliased Interfaces.Unsigned_8 := 0;
   begin
      Runtime.Call (Is_Joint_Using_Rest_For_Limitation_Bind, "IterateIK3D", "is_joint_using_rest_for_limitation",
         2522259332, Runtime.Not_Null (Godot.Handle (Self)), [Index_Argument'Address, Joint_Argument'Address],
         Result'Address);
      return Result /= 0;
   end Is_Joint_Using_Rest_For_Limitation;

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
      Process_Modification_With_Delta_Callback :
        access procedure
          (Self        : in out Extended;
           Delta_Value : Long_Float) := Process_Modification_With_Delta;
      procedure Process_Modification_With_Delta_Thunk
        is new Godot.Virtuals.SkeletonModifier3D.Process_Modification_With_Delta
          (Extended, Process_Modification_With_Delta_Callback);
      Process_Modification_Callback :
        access procedure
          (Self : in out Extended) := Process_Modification;
      procedure Process_Modification_Thunk
        is new Godot.Virtuals.SkeletonModifier3D.Process_Modification
          (Extended, Process_Modification_Callback);
      Skeleton_Changed_Callback :
        access procedure
          (Self         : in out Extended;
           Old_Skeleton : Godot.Skeleton3D.Skeleton3D'Class;
           New_Skeleton : Godot.Skeleton3D.Skeleton3D'Class) := Skeleton_Changed;
      procedure Skeleton_Changed_Thunk
        is new Godot.Virtuals.SkeletonModifier3D.Skeleton_Changed
          (Extended, Skeleton_Changed_Callback);
      Validate_Bone_Names_Callback :
        access procedure
          (Self : in out Extended) := Validate_Bone_Names;
      procedure Validate_Bone_Names_Thunk
        is new Godot.Virtuals.SkeletonModifier3D.Validate_Bone_Names
          (Extended, Validate_Bone_Names_Callback);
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
         Class := Registry.New_Class (Name, "IterateIK3D", New_Instance'Unrestricted_Access,
           Free_Instance'Unrestricted_Access, Runs_In_Editor);
         if Process_Modification_With_Delta /= null then
            Registry.Add_Virtual (Class, "_process_modification_with_delta",
              Process_Modification_With_Delta_Thunk'Unrestricted_Access);
         end if;
         if Process_Modification /= null then
            Registry.Add_Virtual (Class, "_process_modification", Process_Modification_Thunk'Unrestricted_Access);
         end if;
         if Skeleton_Changed /= null then
            Registry.Add_Virtual (Class, "_skeleton_changed", Skeleton_Changed_Thunk'Unrestricted_Access);
         end if;
         if Validate_Bone_Names /= null then
            Registry.Add_Virtual (Class, "_validate_bone_names", Validate_Bone_Names_Thunk'Unrestricted_Access);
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
      Runtime.Register_Class ("IterateIK3D", Godot.IterateIK3D.IterateIK3D'Tag, Make'Access, Counted => False);
   end Register;

begin
   Register;
end Godot.IterateIK3D;
