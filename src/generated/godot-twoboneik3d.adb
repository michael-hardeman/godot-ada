--  GENERATED from extension_api.json by tools/generate.py. DO NOT EDIT.
--  Regenerate with: make generate

with Godot.InputEvent;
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

package body Godot.TwoBoneIK3D is

   pragma Warnings (Off, "use clause for type*");
   use type Interfaces.Integer_64;
   use type Interfaces.Unsigned_8;
   pragma Warnings (On, "use clause for type*");

   function Make (Handle : System.Address; Counted : Boolean) return Godot.Wrapper'Class is
   begin
      return Result : Godot.TwoBoneIK3D.TwoBoneIK3D do
         Godot.Wrapper (Result).Handle := Handle;
         Godot.Wrapper (Result).Counted := Counted;
      end return;
   end Make;

   function Create return TwoBoneIK3D'Class is
   begin
      return TwoBoneIK3D'Class (Runtime.Construct_Object ("TwoBoneIK3D", TwoBoneIK3D'Tag));
   end Create;

   Set_Target_Node_Bind : Runtime.Method_Cache;

   procedure Set_Target_Node
     (Self        : Godot.TwoBoneIK3D.TwoBoneIK3D;
      Index       : Integer;
      Target_Node : Godot.NodePath) is
      Index_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Index);
   begin
      Runtime.Call (Set_Target_Node_Bind, "TwoBoneIK3D", "set_target_node", 2761262315,
         Runtime.Not_Null (Godot.Handle (Self)), [Index_Argument'Address, Target_Node.Value.Native'Address],
         System.Null_Address);
   end Set_Target_Node;

   Get_Target_Node_Bind : Runtime.Method_Cache;

   function Get_Target_Node (Self : Godot.TwoBoneIK3D.TwoBoneIK3D; Index : Integer) return Godot.NodePath is
      Index_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Index);
      Result : aliased Godot.NodePath;
   begin
      Runtime.Call (Get_Target_Node_Bind, "TwoBoneIK3D", "get_target_node", 408788394,
         Runtime.Not_Null (Godot.Handle (Self)), [Index_Argument'Address], Result.Value.Native'Address);
      return Result;
   end Get_Target_Node;

   Set_Pole_Node_Bind : Runtime.Method_Cache;

   procedure Set_Pole_Node
     (Self      : Godot.TwoBoneIK3D.TwoBoneIK3D;
      Index     : Integer;
      Pole_Node : Godot.NodePath) is
      Index_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Index);
   begin
      Runtime.Call (Set_Pole_Node_Bind, "TwoBoneIK3D", "set_pole_node", 2761262315,
         Runtime.Not_Null (Godot.Handle (Self)), [Index_Argument'Address, Pole_Node.Value.Native'Address],
         System.Null_Address);
   end Set_Pole_Node;

   Get_Pole_Node_Bind : Runtime.Method_Cache;

   function Get_Pole_Node (Self : Godot.TwoBoneIK3D.TwoBoneIK3D; Index : Integer) return Godot.NodePath is
      Index_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Index);
      Result : aliased Godot.NodePath;
   begin
      Runtime.Call (Get_Pole_Node_Bind, "TwoBoneIK3D", "get_pole_node", 408788394,
         Runtime.Not_Null (Godot.Handle (Self)), [Index_Argument'Address], Result.Value.Native'Address);
      return Result;
   end Get_Pole_Node;

   Set_Root_Bone_Name_Bind : Runtime.Method_Cache;

   procedure Set_Root_Bone_Name
     (Self      : Godot.TwoBoneIK3D.TwoBoneIK3D;
      Index     : Integer;
      Bone_Name : Godot.GString) is
      Index_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Index);
   begin
      Runtime.Call (Set_Root_Bone_Name_Bind, "TwoBoneIK3D", "set_root_bone_name", 501894301,
         Runtime.Not_Null (Godot.Handle (Self)), [Index_Argument'Address, Bone_Name.Value.Native'Address],
         System.Null_Address);
   end Set_Root_Bone_Name;

   Get_Root_Bone_Name_Bind : Runtime.Method_Cache;

   function Get_Root_Bone_Name (Self : Godot.TwoBoneIK3D.TwoBoneIK3D; Index : Integer) return Godot.GString is
      Index_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Index);
      Result : aliased Godot.GString;
   begin
      Runtime.Call (Get_Root_Bone_Name_Bind, "TwoBoneIK3D", "get_root_bone_name", 844755477,
         Runtime.Not_Null (Godot.Handle (Self)), [Index_Argument'Address], Result.Value.Native'Address);
      return Result;
   end Get_Root_Bone_Name;

   Set_Root_Bone_Bind : Runtime.Method_Cache;

   procedure Set_Root_Bone
     (Self  : Godot.TwoBoneIK3D.TwoBoneIK3D;
      Index : Integer;
      Bone  : Integer) is
      Index_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Index);
      Bone_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Bone);
   begin
      Runtime.Call (Set_Root_Bone_Bind, "TwoBoneIK3D", "set_root_bone", 3937882851,
         Runtime.Not_Null (Godot.Handle (Self)), [Index_Argument'Address, Bone_Argument'Address], System.Null_Address);
   end Set_Root_Bone;

   Get_Root_Bone_Bind : Runtime.Method_Cache;

   function Get_Root_Bone (Self : Godot.TwoBoneIK3D.TwoBoneIK3D; Index : Integer) return Integer is
      Index_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Index);
      Result : aliased Interfaces.Integer_64 := 0;
   begin
      Runtime.Call (Get_Root_Bone_Bind, "TwoBoneIK3D", "get_root_bone", 923996154,
         Runtime.Not_Null (Godot.Handle (Self)), [Index_Argument'Address], Result'Address);
      return Integer (Result);
   end Get_Root_Bone;

   Set_Middle_Bone_Name_Bind : Runtime.Method_Cache;

   procedure Set_Middle_Bone_Name
     (Self      : Godot.TwoBoneIK3D.TwoBoneIK3D;
      Index     : Integer;
      Bone_Name : Godot.GString) is
      Index_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Index);
   begin
      Runtime.Call (Set_Middle_Bone_Name_Bind, "TwoBoneIK3D", "set_middle_bone_name", 501894301,
         Runtime.Not_Null (Godot.Handle (Self)), [Index_Argument'Address, Bone_Name.Value.Native'Address],
         System.Null_Address);
   end Set_Middle_Bone_Name;

   Get_Middle_Bone_Name_Bind : Runtime.Method_Cache;

   function Get_Middle_Bone_Name (Self : Godot.TwoBoneIK3D.TwoBoneIK3D; Index : Integer) return Godot.GString is
      Index_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Index);
      Result : aliased Godot.GString;
   begin
      Runtime.Call (Get_Middle_Bone_Name_Bind, "TwoBoneIK3D", "get_middle_bone_name", 844755477,
         Runtime.Not_Null (Godot.Handle (Self)), [Index_Argument'Address], Result.Value.Native'Address);
      return Result;
   end Get_Middle_Bone_Name;

   Set_Middle_Bone_Bind : Runtime.Method_Cache;

   procedure Set_Middle_Bone
     (Self  : Godot.TwoBoneIK3D.TwoBoneIK3D;
      Index : Integer;
      Bone  : Integer) is
      Index_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Index);
      Bone_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Bone);
   begin
      Runtime.Call (Set_Middle_Bone_Bind, "TwoBoneIK3D", "set_middle_bone", 3937882851,
         Runtime.Not_Null (Godot.Handle (Self)), [Index_Argument'Address, Bone_Argument'Address], System.Null_Address);
   end Set_Middle_Bone;

   Get_Middle_Bone_Bind : Runtime.Method_Cache;

   function Get_Middle_Bone (Self : Godot.TwoBoneIK3D.TwoBoneIK3D; Index : Integer) return Integer is
      Index_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Index);
      Result : aliased Interfaces.Integer_64 := 0;
   begin
      Runtime.Call (Get_Middle_Bone_Bind, "TwoBoneIK3D", "get_middle_bone", 923996154,
         Runtime.Not_Null (Godot.Handle (Self)), [Index_Argument'Address], Result'Address);
      return Integer (Result);
   end Get_Middle_Bone;

   Set_Pole_Direction_Bind : Runtime.Method_Cache;

   procedure Set_Pole_Direction
     (Self      : Godot.TwoBoneIK3D.TwoBoneIK3D;
      Index     : Integer;
      Direction : Godot.SkeletonModifier3D.SecondaryDirection) is
      Index_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Index);
      Direction_Argument : aliased constant Interfaces.Integer_64 :=
        Godot.SkeletonModifier3D.SecondaryDirection'Enum_Rep (Direction);
   begin
      Runtime.Call (Set_Pole_Direction_Bind, "TwoBoneIK3D", "set_pole_direction", 258741388,
         Runtime.Not_Null (Godot.Handle (Self)), [Index_Argument'Address, Direction_Argument'Address],
         System.Null_Address);
   end Set_Pole_Direction;

   Get_Pole_Direction_Bind : Runtime.Method_Cache;

   function Get_Pole_Direction
     (Self  : Godot.TwoBoneIK3D.TwoBoneIK3D;
      Index : Integer) return Godot.SkeletonModifier3D.SecondaryDirection is
      Index_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Index);
      Result : aliased Interfaces.Integer_64 := 0;
   begin
      Runtime.Call (Get_Pole_Direction_Bind, "TwoBoneIK3D", "get_pole_direction", 377522128,
         Runtime.Not_Null (Godot.Handle (Self)), [Index_Argument'Address], Result'Address);
      return Godot.SkeletonModifier3D.SecondaryDirection'Enum_Val (Result);
   end Get_Pole_Direction;

   Set_Pole_Direction_Vector_Bind : Runtime.Method_Cache;

   procedure Set_Pole_Direction_Vector
     (Self   : Godot.TwoBoneIK3D.TwoBoneIK3D;
      Index  : Integer;
      Vector : Godot.Vector3) is
      Index_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Index);
      Vector_Argument : aliased constant Godot.Vector3 := Vector;
   begin
      Runtime.Call (Set_Pole_Direction_Vector_Bind, "TwoBoneIK3D", "set_pole_direction_vector", 1530502735,
         Runtime.Not_Null (Godot.Handle (Self)), [Index_Argument'Address, Vector_Argument'Address],
         System.Null_Address);
   end Set_Pole_Direction_Vector;

   Get_Pole_Direction_Vector_Bind : Runtime.Method_Cache;

   function Get_Pole_Direction_Vector (Self : Godot.TwoBoneIK3D.TwoBoneIK3D; Index : Integer) return Godot.Vector3 is
      Index_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Index);
      Result : aliased Godot.Vector3;
   begin
      Runtime.Call (Get_Pole_Direction_Vector_Bind, "TwoBoneIK3D", "get_pole_direction_vector", 711720468,
         Runtime.Not_Null (Godot.Handle (Self)), [Index_Argument'Address], Result'Address);
      return Result;
   end Get_Pole_Direction_Vector;

   Set_End_Bone_Name_Bind : Runtime.Method_Cache;

   procedure Set_End_Bone_Name
     (Self      : Godot.TwoBoneIK3D.TwoBoneIK3D;
      Index     : Integer;
      Bone_Name : Godot.GString) is
      Index_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Index);
   begin
      Runtime.Call (Set_End_Bone_Name_Bind, "TwoBoneIK3D", "set_end_bone_name", 501894301,
         Runtime.Not_Null (Godot.Handle (Self)), [Index_Argument'Address, Bone_Name.Value.Native'Address],
         System.Null_Address);
   end Set_End_Bone_Name;

   Get_End_Bone_Name_Bind : Runtime.Method_Cache;

   function Get_End_Bone_Name (Self : Godot.TwoBoneIK3D.TwoBoneIK3D; Index : Integer) return Godot.GString is
      Index_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Index);
      Result : aliased Godot.GString;
   begin
      Runtime.Call (Get_End_Bone_Name_Bind, "TwoBoneIK3D", "get_end_bone_name", 844755477,
         Runtime.Not_Null (Godot.Handle (Self)), [Index_Argument'Address], Result.Value.Native'Address);
      return Result;
   end Get_End_Bone_Name;

   Set_End_Bone_Bind : Runtime.Method_Cache;

   procedure Set_End_Bone
     (Self  : Godot.TwoBoneIK3D.TwoBoneIK3D;
      Index : Integer;
      Bone  : Integer) is
      Index_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Index);
      Bone_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Bone);
   begin
      Runtime.Call (Set_End_Bone_Bind, "TwoBoneIK3D", "set_end_bone", 3937882851,
         Runtime.Not_Null (Godot.Handle (Self)), [Index_Argument'Address, Bone_Argument'Address], System.Null_Address);
   end Set_End_Bone;

   Get_End_Bone_Bind : Runtime.Method_Cache;

   function Get_End_Bone (Self : Godot.TwoBoneIK3D.TwoBoneIK3D; Index : Integer) return Integer is
      Index_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Index);
      Result : aliased Interfaces.Integer_64 := 0;
   begin
      Runtime.Call (Get_End_Bone_Bind, "TwoBoneIK3D", "get_end_bone", 923996154,
         Runtime.Not_Null (Godot.Handle (Self)), [Index_Argument'Address], Result'Address);
      return Integer (Result);
   end Get_End_Bone;

   Set_Use_Virtual_End_Bind : Runtime.Method_Cache;

   procedure Set_Use_Virtual_End
     (Self    : Godot.TwoBoneIK3D.TwoBoneIK3D;
      Index   : Integer;
      Enabled : Boolean) is
      Index_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Index);
      Enabled_Argument : aliased constant Interfaces.Unsigned_8 := Boolean'Pos (Enabled);
   begin
      Runtime.Call (Set_Use_Virtual_End_Bind, "TwoBoneIK3D", "set_use_virtual_end", 300928843,
         Runtime.Not_Null (Godot.Handle (Self)), [Index_Argument'Address, Enabled_Argument'Address],
         System.Null_Address);
   end Set_Use_Virtual_End;

   Is_Using_Virtual_End_Bind : Runtime.Method_Cache;

   function Is_Using_Virtual_End (Self : Godot.TwoBoneIK3D.TwoBoneIK3D; Index : Integer) return Boolean is
      Index_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Index);
      Result : aliased Interfaces.Unsigned_8 := 0;
   begin
      Runtime.Call (Is_Using_Virtual_End_Bind, "TwoBoneIK3D", "is_using_virtual_end", 1116898809,
         Runtime.Not_Null (Godot.Handle (Self)), [Index_Argument'Address], Result'Address);
      return Result /= 0;
   end Is_Using_Virtual_End;

   Set_Extend_End_Bone_Bind : Runtime.Method_Cache;

   procedure Set_Extend_End_Bone
     (Self    : Godot.TwoBoneIK3D.TwoBoneIK3D;
      Index   : Integer;
      Enabled : Boolean) is
      Index_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Index);
      Enabled_Argument : aliased constant Interfaces.Unsigned_8 := Boolean'Pos (Enabled);
   begin
      Runtime.Call (Set_Extend_End_Bone_Bind, "TwoBoneIK3D", "set_extend_end_bone", 300928843,
         Runtime.Not_Null (Godot.Handle (Self)), [Index_Argument'Address, Enabled_Argument'Address],
         System.Null_Address);
   end Set_Extend_End_Bone;

   Is_End_Bone_Extended_Bind : Runtime.Method_Cache;

   function Is_End_Bone_Extended (Self : Godot.TwoBoneIK3D.TwoBoneIK3D; Index : Integer) return Boolean is
      Index_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Index);
      Result : aliased Interfaces.Unsigned_8 := 0;
   begin
      Runtime.Call (Is_End_Bone_Extended_Bind, "TwoBoneIK3D", "is_end_bone_extended", 1116898809,
         Runtime.Not_Null (Godot.Handle (Self)), [Index_Argument'Address], Result'Address);
      return Result /= 0;
   end Is_End_Bone_Extended;

   Set_End_Bone_Direction_Bind : Runtime.Method_Cache;

   procedure Set_End_Bone_Direction
     (Self           : Godot.TwoBoneIK3D.TwoBoneIK3D;
      Index          : Integer;
      Bone_Direction : Godot.SkeletonModifier3D.BoneDirection) is
      Index_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Index);
      Bone_Direction_Argument : aliased constant Interfaces.Integer_64 :=
        Godot.SkeletonModifier3D.BoneDirection'Enum_Rep (Bone_Direction);
   begin
      Runtime.Call (Set_End_Bone_Direction_Bind, "TwoBoneIK3D", "set_end_bone_direction", 2838484201,
         Runtime.Not_Null (Godot.Handle (Self)), [Index_Argument'Address, Bone_Direction_Argument'Address],
         System.Null_Address);
   end Set_End_Bone_Direction;

   Get_End_Bone_Direction_Bind : Runtime.Method_Cache;

   function Get_End_Bone_Direction
     (Self  : Godot.TwoBoneIK3D.TwoBoneIK3D;
      Index : Integer) return Godot.SkeletonModifier3D.BoneDirection is
      Index_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Index);
      Result : aliased Interfaces.Integer_64 := 0;
   begin
      Runtime.Call (Get_End_Bone_Direction_Bind, "TwoBoneIK3D", "get_end_bone_direction", 1843036459,
         Runtime.Not_Null (Godot.Handle (Self)), [Index_Argument'Address], Result'Address);
      return Godot.SkeletonModifier3D.BoneDirection'Enum_Val (Result);
   end Get_End_Bone_Direction;

   Set_End_Bone_Length_Bind : Runtime.Method_Cache;

   procedure Set_End_Bone_Length
     (Self   : Godot.TwoBoneIK3D.TwoBoneIK3D;
      Index  : Integer;
      Length : Float) is
      Index_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Index);
      Length_Argument : aliased constant Long_Float := Long_Float (Length);
   begin
      Runtime.Call (Set_End_Bone_Length_Bind, "TwoBoneIK3D", "set_end_bone_length", 1602489585,
         Runtime.Not_Null (Godot.Handle (Self)), [Index_Argument'Address, Length_Argument'Address],
         System.Null_Address);
   end Set_End_Bone_Length;

   Get_End_Bone_Length_Bind : Runtime.Method_Cache;

   function Get_End_Bone_Length (Self : Godot.TwoBoneIK3D.TwoBoneIK3D; Index : Integer) return Float is
      Index_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Index);
      Result : aliased Long_Float := 0.0;
   begin
      Runtime.Call (Get_End_Bone_Length_Bind, "TwoBoneIK3D", "get_end_bone_length", 2339986948,
         Runtime.Not_Null (Godot.Handle (Self)), [Index_Argument'Address], Result'Address);
      return Float (Result);
   end Get_End_Bone_Length;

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
         Class := Registry.New_Class (Name, "TwoBoneIK3D", New_Instance'Unrestricted_Access,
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
      Runtime.Register_Class ("TwoBoneIK3D", Godot.TwoBoneIK3D.TwoBoneIK3D'Tag, Make'Access, Counted => False);
   end Register;

begin
   Register;
end Godot.TwoBoneIK3D;
