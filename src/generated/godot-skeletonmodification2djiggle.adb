--  GENERATED from extension_api.json by tools/generate.py. DO NOT EDIT.
--  Regenerate with: make generate

with Godot.Runtime;
with Godot.SkeletonModificationStack2D;
with Godot.Virtuals;
with Interfaces;
with System;
with Ada.Unchecked_Deallocation;
with System.Address_To_Access_Conversions;
with Godot.Registry;
with Godot.Virtuals.Resource;
with Godot.Virtuals.SkeletonModification2D;

package body Godot.SkeletonModification2DJiggle is

   pragma Warnings (Off, "use clause for type*");
   use type Interfaces.Integer_64;
   use type Interfaces.Unsigned_8;
   pragma Warnings (On, "use clause for type*");

   function Make (Handle : System.Address; Counted : Boolean) return Godot.Wrapper'Class is
   begin
      return Result : Godot.SkeletonModification2DJiggle.SkeletonModification2DJiggle do
         Godot.Wrapper (Result).Handle := Handle;
         Godot.Wrapper (Result).Counted := Counted;
      end return;
   end Make;

   function Create return SkeletonModification2DJiggle'Class is
   begin
      return SkeletonModification2DJiggle'Class (Runtime.Construct_Object ("SkeletonModification2DJiggle",
        SkeletonModification2DJiggle'Tag));
   end Create;

   Set_Target_Node_Bind : Runtime.Method_Cache;

   procedure Set_Target_Node
     (Self            : Godot.SkeletonModification2DJiggle.SkeletonModification2DJiggle;
      Target_Nodepath : Godot.NodePath) is
   begin
      Runtime.Call (Set_Target_Node_Bind, "SkeletonModification2DJiggle", "set_target_node", 1348162250,
         Runtime.Not_Null (Godot.Handle (Self)), [Target_Nodepath.Value.Native'Address], System.Null_Address);
   end Set_Target_Node;

   Get_Target_Node_Bind : Runtime.Method_Cache;

   function Get_Target_Node
     (Self : Godot.SkeletonModification2DJiggle.SkeletonModification2DJiggle) return Godot.NodePath is
      Result : aliased Godot.NodePath;
   begin
      Runtime.Call (Get_Target_Node_Bind, "SkeletonModification2DJiggle", "get_target_node", 4075236667,
         Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, Result.Value.Native'Address);
      return Result;
   end Get_Target_Node;

   Set_Jiggle_Data_Chain_Length_Bind : Runtime.Method_Cache;

   procedure Set_Jiggle_Data_Chain_Length
     (Self   : Godot.SkeletonModification2DJiggle.SkeletonModification2DJiggle;
      Length : Integer) is
      Length_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Length);
   begin
      Runtime.Call (Set_Jiggle_Data_Chain_Length_Bind, "SkeletonModification2DJiggle", "set_jiggle_data_chain_length",
         1286410249, Runtime.Not_Null (Godot.Handle (Self)), [Length_Argument'Address], System.Null_Address);
   end Set_Jiggle_Data_Chain_Length;

   Get_Jiggle_Data_Chain_Length_Bind : Runtime.Method_Cache;

   function Get_Jiggle_Data_Chain_Length
     (Self : Godot.SkeletonModification2DJiggle.SkeletonModification2DJiggle) return Integer is
      Result : aliased Interfaces.Integer_64 := 0;
   begin
      Runtime.Call (Get_Jiggle_Data_Chain_Length_Bind, "SkeletonModification2DJiggle", "get_jiggle_data_chain_length",
         2455072627, Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, Result'Address);
      return Integer (Result);
   end Get_Jiggle_Data_Chain_Length;

   Set_Stiffness_Bind : Runtime.Method_Cache;

   procedure Set_Stiffness
     (Self      : Godot.SkeletonModification2DJiggle.SkeletonModification2DJiggle;
      Stiffness : Float) is
      Stiffness_Argument : aliased constant Long_Float := Long_Float (Stiffness);
   begin
      Runtime.Call (Set_Stiffness_Bind, "SkeletonModification2DJiggle", "set_stiffness", 373806689,
         Runtime.Not_Null (Godot.Handle (Self)), [Stiffness_Argument'Address], System.Null_Address);
   end Set_Stiffness;

   Get_Stiffness_Bind : Runtime.Method_Cache;

   function Get_Stiffness (Self : Godot.SkeletonModification2DJiggle.SkeletonModification2DJiggle) return Float is
      Result : aliased Long_Float := 0.0;
   begin
      Runtime.Call (Get_Stiffness_Bind, "SkeletonModification2DJiggle", "get_stiffness", 1740695150,
         Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, Result'Address);
      return Float (Result);
   end Get_Stiffness;

   Set_Mass_Bind : Runtime.Method_Cache;

   procedure Set_Mass (Self : Godot.SkeletonModification2DJiggle.SkeletonModification2DJiggle; Mass : Float) is
      Mass_Argument : aliased constant Long_Float := Long_Float (Mass);
   begin
      Runtime.Call (Set_Mass_Bind, "SkeletonModification2DJiggle", "set_mass", 373806689,
         Runtime.Not_Null (Godot.Handle (Self)), [Mass_Argument'Address], System.Null_Address);
   end Set_Mass;

   Get_Mass_Bind : Runtime.Method_Cache;

   function Get_Mass (Self : Godot.SkeletonModification2DJiggle.SkeletonModification2DJiggle) return Float is
      Result : aliased Long_Float := 0.0;
   begin
      Runtime.Call (Get_Mass_Bind, "SkeletonModification2DJiggle", "get_mass", 1740695150,
         Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, Result'Address);
      return Float (Result);
   end Get_Mass;

   Set_Damping_Bind : Runtime.Method_Cache;

   procedure Set_Damping (Self : Godot.SkeletonModification2DJiggle.SkeletonModification2DJiggle; Damping : Float) is
      Damping_Argument : aliased constant Long_Float := Long_Float (Damping);
   begin
      Runtime.Call (Set_Damping_Bind, "SkeletonModification2DJiggle", "set_damping", 373806689,
         Runtime.Not_Null (Godot.Handle (Self)), [Damping_Argument'Address], System.Null_Address);
   end Set_Damping;

   Get_Damping_Bind : Runtime.Method_Cache;

   function Get_Damping (Self : Godot.SkeletonModification2DJiggle.SkeletonModification2DJiggle) return Float is
      Result : aliased Long_Float := 0.0;
   begin
      Runtime.Call (Get_Damping_Bind, "SkeletonModification2DJiggle", "get_damping", 1740695150,
         Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, Result'Address);
      return Float (Result);
   end Get_Damping;

   Set_Use_Gravity_Bind : Runtime.Method_Cache;

   procedure Set_Use_Gravity
     (Self        : Godot.SkeletonModification2DJiggle.SkeletonModification2DJiggle;
      Use_Gravity : Boolean) is
      Use_Gravity_Argument : aliased constant Interfaces.Unsigned_8 := Boolean'Pos (Use_Gravity);
   begin
      Runtime.Call (Set_Use_Gravity_Bind, "SkeletonModification2DJiggle", "set_use_gravity", 2586408642,
         Runtime.Not_Null (Godot.Handle (Self)), [Use_Gravity_Argument'Address], System.Null_Address);
   end Set_Use_Gravity;

   Get_Use_Gravity_Bind : Runtime.Method_Cache;

   function Get_Use_Gravity (Self : Godot.SkeletonModification2DJiggle.SkeletonModification2DJiggle) return Boolean is
      Result : aliased Interfaces.Unsigned_8 := 0;
   begin
      Runtime.Call (Get_Use_Gravity_Bind, "SkeletonModification2DJiggle", "get_use_gravity", 36873697,
         Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, Result'Address);
      return Result /= 0;
   end Get_Use_Gravity;

   Set_Gravity_Bind : Runtime.Method_Cache;

   procedure Set_Gravity
     (Self    : Godot.SkeletonModification2DJiggle.SkeletonModification2DJiggle;
      Gravity : Godot.Vector2) is
      Gravity_Argument : aliased constant Godot.Vector2 := Gravity;
   begin
      Runtime.Call (Set_Gravity_Bind, "SkeletonModification2DJiggle", "set_gravity", 743155724,
         Runtime.Not_Null (Godot.Handle (Self)), [Gravity_Argument'Address], System.Null_Address);
   end Set_Gravity;

   Get_Gravity_Bind : Runtime.Method_Cache;

   function Get_Gravity (Self : Godot.SkeletonModification2DJiggle.SkeletonModification2DJiggle) return Godot.Vector2 is
      Result : aliased Godot.Vector2;
   begin
      Runtime.Call (Get_Gravity_Bind, "SkeletonModification2DJiggle", "get_gravity", 3341600327,
         Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, Result'Address);
      return Result;
   end Get_Gravity;

   Set_Use_Colliders_Bind : Runtime.Method_Cache;

   procedure Set_Use_Colliders
     (Self          : Godot.SkeletonModification2DJiggle.SkeletonModification2DJiggle;
      Use_Colliders : Boolean) is
      Use_Colliders_Argument : aliased constant Interfaces.Unsigned_8 := Boolean'Pos (Use_Colliders);
   begin
      Runtime.Call (Set_Use_Colliders_Bind, "SkeletonModification2DJiggle", "set_use_colliders", 2586408642,
         Runtime.Not_Null (Godot.Handle (Self)), [Use_Colliders_Argument'Address], System.Null_Address);
   end Set_Use_Colliders;

   Get_Use_Colliders_Bind : Runtime.Method_Cache;

   function Get_Use_Colliders (Self : Godot.SkeletonModification2DJiggle.SkeletonModification2DJiggle) return Boolean is
      Result : aliased Interfaces.Unsigned_8 := 0;
   begin
      Runtime.Call (Get_Use_Colliders_Bind, "SkeletonModification2DJiggle", "get_use_colliders", 36873697,
         Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, Result'Address);
      return Result /= 0;
   end Get_Use_Colliders;

   Set_Collision_Mask_Bind : Runtime.Method_Cache;

   procedure Set_Collision_Mask
     (Self           : Godot.SkeletonModification2DJiggle.SkeletonModification2DJiggle;
      Collision_Mask : Integer) is
      Collision_Mask_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Collision_Mask);
   begin
      Runtime.Call (Set_Collision_Mask_Bind, "SkeletonModification2DJiggle", "set_collision_mask", 1286410249,
         Runtime.Not_Null (Godot.Handle (Self)), [Collision_Mask_Argument'Address], System.Null_Address);
   end Set_Collision_Mask;

   Get_Collision_Mask_Bind : Runtime.Method_Cache;

   function Get_Collision_Mask
     (Self : Godot.SkeletonModification2DJiggle.SkeletonModification2DJiggle) return Integer is
      Result : aliased Interfaces.Integer_64 := 0;
   begin
      Runtime.Call (Get_Collision_Mask_Bind, "SkeletonModification2DJiggle", "get_collision_mask", 3905245786,
         Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, Result'Address);
      return Integer (Result);
   end Get_Collision_Mask;

   Reset_Bind : Runtime.Method_Cache;

   procedure Reset (Self : Godot.SkeletonModification2DJiggle.SkeletonModification2DJiggle) is
   begin
      Runtime.Call (Reset_Bind, "SkeletonModification2DJiggle", "reset", 3218959716,
         Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, System.Null_Address);
   end Reset;

   Set_Jiggle_Joint_Bone_2d_Node_Bind : Runtime.Method_Cache;

   procedure Set_Jiggle_Joint_Bone_2d_Node
     (Self         : Godot.SkeletonModification2DJiggle.SkeletonModification2DJiggle;
      Joint_Idx    : Integer;
      Bone_2d_Node : Godot.NodePath) is
      Joint_Idx_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Joint_Idx);
   begin
      Runtime.Call (Set_Jiggle_Joint_Bone_2d_Node_Bind, "SkeletonModification2DJiggle",
         "set_jiggle_joint_bone2d_node", 2761262315, Runtime.Not_Null (Godot.Handle (Self)),
         [Joint_Idx_Argument'Address, Bone_2d_Node.Value.Native'Address], System.Null_Address);
   end Set_Jiggle_Joint_Bone_2d_Node;

   Get_Jiggle_Joint_Bone_2d_Node_Bind : Runtime.Method_Cache;

   function Get_Jiggle_Joint_Bone_2d_Node
     (Self      : Godot.SkeletonModification2DJiggle.SkeletonModification2DJiggle;
      Joint_Idx : Integer) return Godot.NodePath is
      Joint_Idx_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Joint_Idx);
      Result : aliased Godot.NodePath;
   begin
      Runtime.Call (Get_Jiggle_Joint_Bone_2d_Node_Bind, "SkeletonModification2DJiggle",
         "get_jiggle_joint_bone2d_node", 408788394, Runtime.Not_Null (Godot.Handle (Self)),
         [Joint_Idx_Argument'Address], Result.Value.Native'Address);
      return Result;
   end Get_Jiggle_Joint_Bone_2d_Node;

   Set_Jiggle_Joint_Bone_Index_Bind : Runtime.Method_Cache;

   procedure Set_Jiggle_Joint_Bone_Index
     (Self      : Godot.SkeletonModification2DJiggle.SkeletonModification2DJiggle;
      Joint_Idx : Integer;
      Bone_Idx  : Integer) is
      Joint_Idx_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Joint_Idx);
      Bone_Idx_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Bone_Idx);
   begin
      Runtime.Call (Set_Jiggle_Joint_Bone_Index_Bind, "SkeletonModification2DJiggle", "set_jiggle_joint_bone_index",
         3937882851, Runtime.Not_Null (Godot.Handle (Self)), [Joint_Idx_Argument'Address, Bone_Idx_Argument'Address],
         System.Null_Address);
   end Set_Jiggle_Joint_Bone_Index;

   Get_Jiggle_Joint_Bone_Index_Bind : Runtime.Method_Cache;

   function Get_Jiggle_Joint_Bone_Index
     (Self      : Godot.SkeletonModification2DJiggle.SkeletonModification2DJiggle;
      Joint_Idx : Integer) return Integer is
      Joint_Idx_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Joint_Idx);
      Result : aliased Interfaces.Integer_64 := 0;
   begin
      Runtime.Call (Get_Jiggle_Joint_Bone_Index_Bind, "SkeletonModification2DJiggle", "get_jiggle_joint_bone_index",
         923996154, Runtime.Not_Null (Godot.Handle (Self)), [Joint_Idx_Argument'Address], Result'Address);
      return Integer (Result);
   end Get_Jiggle_Joint_Bone_Index;

   Set_Jiggle_Joint_Override_Bind : Runtime.Method_Cache;

   procedure Set_Jiggle_Joint_Override
     (Self      : Godot.SkeletonModification2DJiggle.SkeletonModification2DJiggle;
      Joint_Idx : Integer;
      Override  : Boolean) is
      Joint_Idx_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Joint_Idx);
      Override_Argument : aliased constant Interfaces.Unsigned_8 := Boolean'Pos (Override);
   begin
      Runtime.Call (Set_Jiggle_Joint_Override_Bind, "SkeletonModification2DJiggle", "set_jiggle_joint_override",
         300928843, Runtime.Not_Null (Godot.Handle (Self)), [Joint_Idx_Argument'Address, Override_Argument'Address],
         System.Null_Address);
   end Set_Jiggle_Joint_Override;

   Get_Jiggle_Joint_Override_Bind : Runtime.Method_Cache;

   function Get_Jiggle_Joint_Override
     (Self      : Godot.SkeletonModification2DJiggle.SkeletonModification2DJiggle;
      Joint_Idx : Integer) return Boolean is
      Joint_Idx_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Joint_Idx);
      Result : aliased Interfaces.Unsigned_8 := 0;
   begin
      Runtime.Call (Get_Jiggle_Joint_Override_Bind, "SkeletonModification2DJiggle", "get_jiggle_joint_override",
         1116898809, Runtime.Not_Null (Godot.Handle (Self)), [Joint_Idx_Argument'Address], Result'Address);
      return Result /= 0;
   end Get_Jiggle_Joint_Override;

   Set_Jiggle_Joint_Stiffness_Bind : Runtime.Method_Cache;

   procedure Set_Jiggle_Joint_Stiffness
     (Self      : Godot.SkeletonModification2DJiggle.SkeletonModification2DJiggle;
      Joint_Idx : Integer;
      Stiffness : Float) is
      Joint_Idx_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Joint_Idx);
      Stiffness_Argument : aliased constant Long_Float := Long_Float (Stiffness);
   begin
      Runtime.Call (Set_Jiggle_Joint_Stiffness_Bind, "SkeletonModification2DJiggle", "set_jiggle_joint_stiffness",
         1602489585, Runtime.Not_Null (Godot.Handle (Self)), [Joint_Idx_Argument'Address, Stiffness_Argument'Address],
         System.Null_Address);
   end Set_Jiggle_Joint_Stiffness;

   Get_Jiggle_Joint_Stiffness_Bind : Runtime.Method_Cache;

   function Get_Jiggle_Joint_Stiffness
     (Self      : Godot.SkeletonModification2DJiggle.SkeletonModification2DJiggle;
      Joint_Idx : Integer) return Float is
      Joint_Idx_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Joint_Idx);
      Result : aliased Long_Float := 0.0;
   begin
      Runtime.Call (Get_Jiggle_Joint_Stiffness_Bind, "SkeletonModification2DJiggle", "get_jiggle_joint_stiffness",
         2339986948, Runtime.Not_Null (Godot.Handle (Self)), [Joint_Idx_Argument'Address], Result'Address);
      return Float (Result);
   end Get_Jiggle_Joint_Stiffness;

   Set_Jiggle_Joint_Mass_Bind : Runtime.Method_Cache;

   procedure Set_Jiggle_Joint_Mass
     (Self      : Godot.SkeletonModification2DJiggle.SkeletonModification2DJiggle;
      Joint_Idx : Integer;
      Mass      : Float) is
      Joint_Idx_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Joint_Idx);
      Mass_Argument : aliased constant Long_Float := Long_Float (Mass);
   begin
      Runtime.Call (Set_Jiggle_Joint_Mass_Bind, "SkeletonModification2DJiggle", "set_jiggle_joint_mass", 1602489585,
         Runtime.Not_Null (Godot.Handle (Self)), [Joint_Idx_Argument'Address, Mass_Argument'Address],
         System.Null_Address);
   end Set_Jiggle_Joint_Mass;

   Get_Jiggle_Joint_Mass_Bind : Runtime.Method_Cache;

   function Get_Jiggle_Joint_Mass
     (Self      : Godot.SkeletonModification2DJiggle.SkeletonModification2DJiggle;
      Joint_Idx : Integer) return Float is
      Joint_Idx_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Joint_Idx);
      Result : aliased Long_Float := 0.0;
   begin
      Runtime.Call (Get_Jiggle_Joint_Mass_Bind, "SkeletonModification2DJiggle", "get_jiggle_joint_mass", 2339986948,
         Runtime.Not_Null (Godot.Handle (Self)), [Joint_Idx_Argument'Address], Result'Address);
      return Float (Result);
   end Get_Jiggle_Joint_Mass;

   Set_Jiggle_Joint_Damping_Bind : Runtime.Method_Cache;

   procedure Set_Jiggle_Joint_Damping
     (Self      : Godot.SkeletonModification2DJiggle.SkeletonModification2DJiggle;
      Joint_Idx : Integer;
      Damping   : Float) is
      Joint_Idx_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Joint_Idx);
      Damping_Argument : aliased constant Long_Float := Long_Float (Damping);
   begin
      Runtime.Call (Set_Jiggle_Joint_Damping_Bind, "SkeletonModification2DJiggle", "set_jiggle_joint_damping",
         1602489585, Runtime.Not_Null (Godot.Handle (Self)), [Joint_Idx_Argument'Address, Damping_Argument'Address],
         System.Null_Address);
   end Set_Jiggle_Joint_Damping;

   Get_Jiggle_Joint_Damping_Bind : Runtime.Method_Cache;

   function Get_Jiggle_Joint_Damping
     (Self      : Godot.SkeletonModification2DJiggle.SkeletonModification2DJiggle;
      Joint_Idx : Integer) return Float is
      Joint_Idx_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Joint_Idx);
      Result : aliased Long_Float := 0.0;
   begin
      Runtime.Call (Get_Jiggle_Joint_Damping_Bind, "SkeletonModification2DJiggle", "get_jiggle_joint_damping",
         2339986948, Runtime.Not_Null (Godot.Handle (Self)), [Joint_Idx_Argument'Address], Result'Address);
      return Float (Result);
   end Get_Jiggle_Joint_Damping;

   Set_Jiggle_Joint_Use_Gravity_Bind : Runtime.Method_Cache;

   procedure Set_Jiggle_Joint_Use_Gravity
     (Self        : Godot.SkeletonModification2DJiggle.SkeletonModification2DJiggle;
      Joint_Idx   : Integer;
      Use_Gravity : Boolean) is
      Joint_Idx_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Joint_Idx);
      Use_Gravity_Argument : aliased constant Interfaces.Unsigned_8 := Boolean'Pos (Use_Gravity);
   begin
      Runtime.Call (Set_Jiggle_Joint_Use_Gravity_Bind, "SkeletonModification2DJiggle", "set_jiggle_joint_use_gravity",
         300928843, Runtime.Not_Null (Godot.Handle (Self)), [Joint_Idx_Argument'Address,
         Use_Gravity_Argument'Address], System.Null_Address);
   end Set_Jiggle_Joint_Use_Gravity;

   Get_Jiggle_Joint_Use_Gravity_Bind : Runtime.Method_Cache;

   function Get_Jiggle_Joint_Use_Gravity
     (Self      : Godot.SkeletonModification2DJiggle.SkeletonModification2DJiggle;
      Joint_Idx : Integer) return Boolean is
      Joint_Idx_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Joint_Idx);
      Result : aliased Interfaces.Unsigned_8 := 0;
   begin
      Runtime.Call (Get_Jiggle_Joint_Use_Gravity_Bind, "SkeletonModification2DJiggle", "get_jiggle_joint_use_gravity",
         1116898809, Runtime.Not_Null (Godot.Handle (Self)), [Joint_Idx_Argument'Address], Result'Address);
      return Result /= 0;
   end Get_Jiggle_Joint_Use_Gravity;

   Set_Jiggle_Joint_Gravity_Bind : Runtime.Method_Cache;

   procedure Set_Jiggle_Joint_Gravity
     (Self      : Godot.SkeletonModification2DJiggle.SkeletonModification2DJiggle;
      Joint_Idx : Integer;
      Gravity   : Godot.Vector2) is
      Joint_Idx_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Joint_Idx);
      Gravity_Argument : aliased constant Godot.Vector2 := Gravity;
   begin
      Runtime.Call (Set_Jiggle_Joint_Gravity_Bind, "SkeletonModification2DJiggle", "set_jiggle_joint_gravity",
         163021252, Runtime.Not_Null (Godot.Handle (Self)), [Joint_Idx_Argument'Address, Gravity_Argument'Address],
         System.Null_Address);
   end Set_Jiggle_Joint_Gravity;

   Get_Jiggle_Joint_Gravity_Bind : Runtime.Method_Cache;

   function Get_Jiggle_Joint_Gravity
     (Self      : Godot.SkeletonModification2DJiggle.SkeletonModification2DJiggle;
      Joint_Idx : Integer) return Godot.Vector2 is
      Joint_Idx_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Joint_Idx);
      Result : aliased Godot.Vector2;
   begin
      Runtime.Call (Get_Jiggle_Joint_Gravity_Bind, "SkeletonModification2DJiggle", "get_jiggle_joint_gravity",
         2299179447, Runtime.Not_Null (Godot.Handle (Self)), [Joint_Idx_Argument'Address], Result'Address);
      return Result;
   end Get_Jiggle_Joint_Gravity;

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
      Execute_Callback :
        access procedure
          (Self        : in out Extended;
           Delta_Value : Long_Float) := Execute;
      procedure Execute_Thunk
        is new Godot.Virtuals.SkeletonModification2D.Execute
          (Extended, Execute_Callback);
      Setup_Modification_Callback :
        access procedure
          (Self               : in out Extended;
           Modification_Stack : Godot.SkeletonModificationStack2D.SkeletonModificationStack2D'Class) :=
             Setup_Modification;
      procedure Setup_Modification_Thunk
        is new Godot.Virtuals.SkeletonModification2D.Setup_Modification
          (Extended, Setup_Modification_Callback);
      Draw_Editor_Gizmo_Callback :
        access procedure
          (Self : in out Extended) := Draw_Editor_Gizmo;
      procedure Draw_Editor_Gizmo_Thunk
        is new Godot.Virtuals.SkeletonModification2D.Draw_Editor_Gizmo
          (Extended, Draw_Editor_Gizmo_Callback);
      Setup_Local_To_Scene_Callback :
        access procedure
          (Self : in out Extended) := Setup_Local_To_Scene;
      procedure Setup_Local_To_Scene_Thunk
        is new Godot.Virtuals.Resource.Setup_Local_To_Scene
          (Extended, Setup_Local_To_Scene_Callback);
      Get_Rid_Callback :
        access function
          (Self : in out Extended)
          return Godot.RID := Get_Rid;
      procedure Get_Rid_Thunk
        is new Godot.Virtuals.Resource.Get_Rid
          (Extended, Get_Rid_Callback);
      Reset_State_Callback :
        access procedure
          (Self : in out Extended) := Reset_State;
      procedure Reset_State_Thunk
        is new Godot.Virtuals.Resource.Reset_State
          (Extended, Reset_State_Callback);
      Set_Path_Cache_Callback :
        access procedure
          (Self : in out Extended;
           Path : Godot.GString) := Set_Path_Cache;
      procedure Set_Path_Cache_Thunk
        is new Godot.Virtuals.Resource.Set_Path_Cache
          (Extended, Set_Path_Cache_Callback);
      pragma Warnings (On, "*is not modified, could be declared constant");

      procedure Register is
      begin
         Class := Registry.New_Class (Name, "SkeletonModification2DJiggle", New_Instance'Unrestricted_Access,
           Free_Instance'Unrestricted_Access, Runs_In_Editor);
         if Execute /= null then
            Registry.Add_Virtual (Class, "_execute", Execute_Thunk'Unrestricted_Access);
         end if;
         if Setup_Modification /= null then
            Registry.Add_Virtual (Class, "_setup_modification", Setup_Modification_Thunk'Unrestricted_Access);
         end if;
         if Draw_Editor_Gizmo /= null then
            Registry.Add_Virtual (Class, "_draw_editor_gizmo", Draw_Editor_Gizmo_Thunk'Unrestricted_Access);
         end if;
         if Setup_Local_To_Scene /= null then
            Registry.Add_Virtual (Class, "_setup_local_to_scene", Setup_Local_To_Scene_Thunk'Unrestricted_Access);
         end if;
         if Get_Rid /= null then
            Registry.Add_Virtual (Class, "_get_rid", Get_Rid_Thunk'Unrestricted_Access);
         end if;
         if Reset_State /= null then
            Registry.Add_Virtual (Class, "_reset_state", Reset_State_Thunk'Unrestricted_Access);
         end if;
         if Set_Path_Cache /= null then
            Registry.Add_Virtual (Class, "_set_path_cache", Set_Path_Cache_Thunk'Unrestricted_Access);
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
      Runtime.Register_Class ("SkeletonModification2DJiggle",
        Godot.SkeletonModification2DJiggle.SkeletonModification2DJiggle'Tag, Make'Access, Counted => True);
   end Register;

begin
   Register;
end Godot.SkeletonModification2DJiggle;
