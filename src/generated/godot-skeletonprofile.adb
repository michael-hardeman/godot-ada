--  GENERATED from extension_api.json by tools/generate.py. DO NOT EDIT.
--  Regenerate with: make generate

with Godot.Runtime;
with Godot.Texture2D;
with Godot.Virtuals;
with Interfaces;
with System;
with Ada.Unchecked_Deallocation;
with System.Address_To_Access_Conversions;
with Godot.Registry;
with Godot.Virtuals.Resource;

package body Godot.SkeletonProfile is

   pragma Warnings (Off, "use clause for type*");
   use type Interfaces.Integer_64;
   use type Interfaces.Unsigned_8;
   pragma Warnings (On, "use clause for type*");

   function Make (Handle : System.Address; Counted : Boolean) return Godot.Wrapper'Class is
   begin
      return Result : Godot.SkeletonProfile.SkeletonProfile do
         Godot.Wrapper (Result).Handle := Handle;
         Godot.Wrapper (Result).Counted := Counted;
      end return;
   end Make;

   function Create return SkeletonProfile'Class is
   begin
      return SkeletonProfile'Class (Runtime.Construct_Object ("SkeletonProfile", SkeletonProfile'Tag));
   end Create;

   Set_Root_Bone_Bind : Runtime.Method_Cache;

   procedure Set_Root_Bone (Self : Godot.SkeletonProfile.SkeletonProfile; Bone_Name : Godot.StringName) is
   begin
      Runtime.Call (Set_Root_Bone_Bind, "SkeletonProfile", "set_root_bone", 3304788590,
         Runtime.Not_Null (Godot.Handle (Self)), [Bone_Name.Value.Native'Address], System.Null_Address);
   end Set_Root_Bone;

   Get_Root_Bone_Bind : Runtime.Method_Cache;

   function Get_Root_Bone (Self : Godot.SkeletonProfile.SkeletonProfile) return Godot.StringName is
      Result : aliased Godot.StringName;
   begin
      Runtime.Call (Get_Root_Bone_Bind, "SkeletonProfile", "get_root_bone", 2737447660,
         Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, Result.Value.Native'Address);
      return Result;
   end Get_Root_Bone;

   Set_Scale_Base_Bone_Bind : Runtime.Method_Cache;

   procedure Set_Scale_Base_Bone (Self : Godot.SkeletonProfile.SkeletonProfile; Bone_Name : Godot.StringName) is
   begin
      Runtime.Call (Set_Scale_Base_Bone_Bind, "SkeletonProfile", "set_scale_base_bone", 3304788590,
         Runtime.Not_Null (Godot.Handle (Self)), [Bone_Name.Value.Native'Address], System.Null_Address);
   end Set_Scale_Base_Bone;

   Get_Scale_Base_Bone_Bind : Runtime.Method_Cache;

   function Get_Scale_Base_Bone (Self : Godot.SkeletonProfile.SkeletonProfile) return Godot.StringName is
      Result : aliased Godot.StringName;
   begin
      Runtime.Call (Get_Scale_Base_Bone_Bind, "SkeletonProfile", "get_scale_base_bone", 2737447660,
         Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, Result.Value.Native'Address);
      return Result;
   end Get_Scale_Base_Bone;

   Set_Group_Size_Bind : Runtime.Method_Cache;

   procedure Set_Group_Size (Self : Godot.SkeletonProfile.SkeletonProfile; Size : Integer) is
      Size_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Size);
   begin
      Runtime.Call (Set_Group_Size_Bind, "SkeletonProfile", "set_group_size", 1286410249,
         Runtime.Not_Null (Godot.Handle (Self)), [Size_Argument'Address], System.Null_Address);
   end Set_Group_Size;

   Get_Group_Size_Bind : Runtime.Method_Cache;

   function Get_Group_Size (Self : Godot.SkeletonProfile.SkeletonProfile) return Integer is
      Result : aliased Interfaces.Integer_64 := 0;
   begin
      Runtime.Call (Get_Group_Size_Bind, "SkeletonProfile", "get_group_size", 2455072627,
         Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, Result'Address);
      return Integer (Result);
   end Get_Group_Size;

   Get_Group_Name_Bind : Runtime.Method_Cache;

   function Get_Group_Name
     (Self      : Godot.SkeletonProfile.SkeletonProfile;
      Group_Idx : Integer) return Godot.StringName is
      Group_Idx_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Group_Idx);
      Result : aliased Godot.StringName;
   begin
      Runtime.Call (Get_Group_Name_Bind, "SkeletonProfile", "get_group_name", 659327637,
         Runtime.Not_Null (Godot.Handle (Self)), [Group_Idx_Argument'Address], Result.Value.Native'Address);
      return Result;
   end Get_Group_Name;

   Set_Group_Name_Bind : Runtime.Method_Cache;

   procedure Set_Group_Name
     (Self       : Godot.SkeletonProfile.SkeletonProfile;
      Group_Idx  : Integer;
      Group_Name : Godot.StringName) is
      Group_Idx_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Group_Idx);
   begin
      Runtime.Call (Set_Group_Name_Bind, "SkeletonProfile", "set_group_name", 3780747571,
         Runtime.Not_Null (Godot.Handle (Self)), [Group_Idx_Argument'Address, Group_Name.Value.Native'Address],
         System.Null_Address);
   end Set_Group_Name;

   Get_Texture_Bind : Runtime.Method_Cache;

   function Get_Texture
     (Self      : Godot.SkeletonProfile.SkeletonProfile;
      Group_Idx : Integer) return Godot.Texture2D.Texture2D'Class is
      Group_Idx_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Group_Idx);
      Result : aliased System.Address := System.Null_Address;
   begin
      Runtime.Call (Get_Texture_Bind, "SkeletonProfile", "get_texture", 3536238170,
         Runtime.Not_Null (Godot.Handle (Self)), [Group_Idx_Argument'Address], Result'Address);
      return Godot.Texture2D.Texture2D'Class (Runtime.Wrap (Result, Godot.Texture2D.Texture2D'Tag, Owned => True));
   end Get_Texture;

   Set_Texture_Bind : Runtime.Method_Cache;

   procedure Set_Texture
     (Self      : Godot.SkeletonProfile.SkeletonProfile;
      Group_Idx : Integer;
      Texture   : Godot.Texture2D.Texture2D'Class) is
      Group_Idx_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Group_Idx);
      Texture_Argument : aliased constant System.Address := Godot.Handle (Texture);
   begin
      Runtime.Call (Set_Texture_Bind, "SkeletonProfile", "set_texture", 666127730,
         Runtime.Not_Null (Godot.Handle (Self)), [Group_Idx_Argument'Address, Texture_Argument'Address],
         System.Null_Address);
   end Set_Texture;

   Set_Bone_Size_Bind : Runtime.Method_Cache;

   procedure Set_Bone_Size (Self : Godot.SkeletonProfile.SkeletonProfile; Size : Integer) is
      Size_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Size);
   begin
      Runtime.Call (Set_Bone_Size_Bind, "SkeletonProfile", "set_bone_size", 1286410249,
         Runtime.Not_Null (Godot.Handle (Self)), [Size_Argument'Address], System.Null_Address);
   end Set_Bone_Size;

   Get_Bone_Size_Bind : Runtime.Method_Cache;

   function Get_Bone_Size (Self : Godot.SkeletonProfile.SkeletonProfile) return Integer is
      Result : aliased Interfaces.Integer_64 := 0;
   begin
      Runtime.Call (Get_Bone_Size_Bind, "SkeletonProfile", "get_bone_size", 2455072627,
         Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, Result'Address);
      return Integer (Result);
   end Get_Bone_Size;

   Find_Bone_Bind : Runtime.Method_Cache;

   function Find_Bone (Self : Godot.SkeletonProfile.SkeletonProfile; Bone_Name : Godot.StringName) return Integer is
      Result : aliased Interfaces.Integer_64 := 0;
   begin
      Runtime.Call (Find_Bone_Bind, "SkeletonProfile", "find_bone", 2458036349,
         Runtime.Not_Null (Godot.Handle (Self)), [Bone_Name.Value.Native'Address], Result'Address);
      return Integer (Result);
   end Find_Bone;

   Get_Bone_Name_Bind : Runtime.Method_Cache;

   function Get_Bone_Name (Self : Godot.SkeletonProfile.SkeletonProfile; Bone_Idx : Integer) return Godot.StringName is
      Bone_Idx_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Bone_Idx);
      Result : aliased Godot.StringName;
   begin
      Runtime.Call (Get_Bone_Name_Bind, "SkeletonProfile", "get_bone_name", 659327637,
         Runtime.Not_Null (Godot.Handle (Self)), [Bone_Idx_Argument'Address], Result.Value.Native'Address);
      return Result;
   end Get_Bone_Name;

   Set_Bone_Name_Bind : Runtime.Method_Cache;

   procedure Set_Bone_Name
     (Self      : Godot.SkeletonProfile.SkeletonProfile;
      Bone_Idx  : Integer;
      Bone_Name : Godot.StringName) is
      Bone_Idx_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Bone_Idx);
   begin
      Runtime.Call (Set_Bone_Name_Bind, "SkeletonProfile", "set_bone_name", 3780747571,
         Runtime.Not_Null (Godot.Handle (Self)), [Bone_Idx_Argument'Address, Bone_Name.Value.Native'Address],
         System.Null_Address);
   end Set_Bone_Name;

   Get_Bone_Parent_Bind : Runtime.Method_Cache;

   function Get_Bone_Parent
     (Self     : Godot.SkeletonProfile.SkeletonProfile;
      Bone_Idx : Integer) return Godot.StringName is
      Bone_Idx_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Bone_Idx);
      Result : aliased Godot.StringName;
   begin
      Runtime.Call (Get_Bone_Parent_Bind, "SkeletonProfile", "get_bone_parent", 659327637,
         Runtime.Not_Null (Godot.Handle (Self)), [Bone_Idx_Argument'Address], Result.Value.Native'Address);
      return Result;
   end Get_Bone_Parent;

   Set_Bone_Parent_Bind : Runtime.Method_Cache;

   procedure Set_Bone_Parent
     (Self        : Godot.SkeletonProfile.SkeletonProfile;
      Bone_Idx    : Integer;
      Bone_Parent : Godot.StringName) is
      Bone_Idx_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Bone_Idx);
   begin
      Runtime.Call (Set_Bone_Parent_Bind, "SkeletonProfile", "set_bone_parent", 3780747571,
         Runtime.Not_Null (Godot.Handle (Self)), [Bone_Idx_Argument'Address, Bone_Parent.Value.Native'Address],
         System.Null_Address);
   end Set_Bone_Parent;

   Get_Tail_Direction_Bind : Runtime.Method_Cache;

   function Get_Tail_Direction
     (Self     : Godot.SkeletonProfile.SkeletonProfile;
      Bone_Idx : Integer) return Godot.SkeletonProfile.TailDirection is
      Bone_Idx_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Bone_Idx);
      Result : aliased Interfaces.Integer_64 := 0;
   begin
      Runtime.Call (Get_Tail_Direction_Bind, "SkeletonProfile", "get_tail_direction", 2675997574,
         Runtime.Not_Null (Godot.Handle (Self)), [Bone_Idx_Argument'Address], Result'Address);
      return Godot.SkeletonProfile.TailDirection'Enum_Val (Result);
   end Get_Tail_Direction;

   Set_Tail_Direction_Bind : Runtime.Method_Cache;

   procedure Set_Tail_Direction
     (Self           : Godot.SkeletonProfile.SkeletonProfile;
      Bone_Idx       : Integer;
      Tail_Direction : Godot.SkeletonProfile.TailDirection) is
      Bone_Idx_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Bone_Idx);
      Tail_Direction_Argument : aliased constant Interfaces.Integer_64 :=
        Godot.SkeletonProfile.TailDirection'Enum_Rep (Tail_Direction);
   begin
      Runtime.Call (Set_Tail_Direction_Bind, "SkeletonProfile", "set_tail_direction", 1231951015,
         Runtime.Not_Null (Godot.Handle (Self)), [Bone_Idx_Argument'Address, Tail_Direction_Argument'Address],
         System.Null_Address);
   end Set_Tail_Direction;

   Get_Bone_Tail_Bind : Runtime.Method_Cache;

   function Get_Bone_Tail (Self : Godot.SkeletonProfile.SkeletonProfile; Bone_Idx : Integer) return Godot.StringName is
      Bone_Idx_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Bone_Idx);
      Result : aliased Godot.StringName;
   begin
      Runtime.Call (Get_Bone_Tail_Bind, "SkeletonProfile", "get_bone_tail", 659327637,
         Runtime.Not_Null (Godot.Handle (Self)), [Bone_Idx_Argument'Address], Result.Value.Native'Address);
      return Result;
   end Get_Bone_Tail;

   Set_Bone_Tail_Bind : Runtime.Method_Cache;

   procedure Set_Bone_Tail
     (Self      : Godot.SkeletonProfile.SkeletonProfile;
      Bone_Idx  : Integer;
      Bone_Tail : Godot.StringName) is
      Bone_Idx_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Bone_Idx);
   begin
      Runtime.Call (Set_Bone_Tail_Bind, "SkeletonProfile", "set_bone_tail", 3780747571,
         Runtime.Not_Null (Godot.Handle (Self)), [Bone_Idx_Argument'Address, Bone_Tail.Value.Native'Address],
         System.Null_Address);
   end Set_Bone_Tail;

   Get_Reference_Pose_Bind : Runtime.Method_Cache;

   function Get_Reference_Pose
     (Self     : Godot.SkeletonProfile.SkeletonProfile;
      Bone_Idx : Integer) return Godot.Transform3D is
      Bone_Idx_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Bone_Idx);
      Result : aliased Godot.Transform3D;
   begin
      Runtime.Call (Get_Reference_Pose_Bind, "SkeletonProfile", "get_reference_pose", 1965739696,
         Runtime.Not_Null (Godot.Handle (Self)), [Bone_Idx_Argument'Address], Result'Address);
      return Result;
   end Get_Reference_Pose;

   Set_Reference_Pose_Bind : Runtime.Method_Cache;

   procedure Set_Reference_Pose
     (Self      : Godot.SkeletonProfile.SkeletonProfile;
      Bone_Idx  : Integer;
      Bone_Name : Godot.Transform3D) is
      Bone_Idx_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Bone_Idx);
      Bone_Name_Argument : aliased constant Godot.Transform3D := Bone_Name;
   begin
      Runtime.Call (Set_Reference_Pose_Bind, "SkeletonProfile", "set_reference_pose", 3616898986,
         Runtime.Not_Null (Godot.Handle (Self)), [Bone_Idx_Argument'Address, Bone_Name_Argument'Address],
         System.Null_Address);
   end Set_Reference_Pose;

   Get_Handle_Offset_Bind : Runtime.Method_Cache;

   function Get_Handle_Offset (Self : Godot.SkeletonProfile.SkeletonProfile; Bone_Idx : Integer) return Godot.Vector2 is
      Bone_Idx_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Bone_Idx);
      Result : aliased Godot.Vector2;
   begin
      Runtime.Call (Get_Handle_Offset_Bind, "SkeletonProfile", "get_handle_offset", 2299179447,
         Runtime.Not_Null (Godot.Handle (Self)), [Bone_Idx_Argument'Address], Result'Address);
      return Result;
   end Get_Handle_Offset;

   Set_Handle_Offset_Bind : Runtime.Method_Cache;

   procedure Set_Handle_Offset
     (Self          : Godot.SkeletonProfile.SkeletonProfile;
      Bone_Idx      : Integer;
      Handle_Offset : Godot.Vector2) is
      Bone_Idx_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Bone_Idx);
      Handle_Offset_Argument : aliased constant Godot.Vector2 := Handle_Offset;
   begin
      Runtime.Call (Set_Handle_Offset_Bind, "SkeletonProfile", "set_handle_offset", 163021252,
         Runtime.Not_Null (Godot.Handle (Self)), [Bone_Idx_Argument'Address, Handle_Offset_Argument'Address],
         System.Null_Address);
   end Set_Handle_Offset;

   Get_Group_Bind : Runtime.Method_Cache;

   function Get_Group (Self : Godot.SkeletonProfile.SkeletonProfile; Bone_Idx : Integer) return Godot.StringName is
      Bone_Idx_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Bone_Idx);
      Result : aliased Godot.StringName;
   begin
      Runtime.Call (Get_Group_Bind, "SkeletonProfile", "get_group", 659327637, Runtime.Not_Null (Godot.Handle (Self)),
         [Bone_Idx_Argument'Address], Result.Value.Native'Address);
      return Result;
   end Get_Group;

   Set_Group_Bind : Runtime.Method_Cache;

   procedure Set_Group
     (Self     : Godot.SkeletonProfile.SkeletonProfile;
      Bone_Idx : Integer;
      Group    : Godot.StringName) is
      Bone_Idx_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Bone_Idx);
   begin
      Runtime.Call (Set_Group_Bind, "SkeletonProfile", "set_group", 3780747571,
         Runtime.Not_Null (Godot.Handle (Self)), [Bone_Idx_Argument'Address, Group.Value.Native'Address],
         System.Null_Address);
   end Set_Group;

   Is_Required_Bind : Runtime.Method_Cache;

   function Is_Required (Self : Godot.SkeletonProfile.SkeletonProfile; Bone_Idx : Integer) return Boolean is
      Bone_Idx_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Bone_Idx);
      Result : aliased Interfaces.Unsigned_8 := 0;
   begin
      Runtime.Call (Is_Required_Bind, "SkeletonProfile", "is_required", 1116898809,
         Runtime.Not_Null (Godot.Handle (Self)), [Bone_Idx_Argument'Address], Result'Address);
      return Result /= 0;
   end Is_Required;

   Set_Required_Bind : Runtime.Method_Cache;

   procedure Set_Required
     (Self     : Godot.SkeletonProfile.SkeletonProfile;
      Bone_Idx : Integer;
      Required : Boolean) is
      Bone_Idx_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Bone_Idx);
      Required_Argument : aliased constant Interfaces.Unsigned_8 := Boolean'Pos (Required);
   begin
      Runtime.Call (Set_Required_Bind, "SkeletonProfile", "set_required", 300928843,
         Runtime.Not_Null (Godot.Handle (Self)), [Bone_Idx_Argument'Address, Required_Argument'Address],
         System.Null_Address);
   end Set_Required;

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
         Class := Registry.New_Class (Name, "SkeletonProfile", New_Instance'Unrestricted_Access,
           Free_Instance'Unrestricted_Access, Runs_In_Editor);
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
      Runtime.Register_Class ("SkeletonProfile", Godot.SkeletonProfile.SkeletonProfile'Tag, Make'Access,
        Counted => True);
   end Register;

begin
   Register;
end Godot.SkeletonProfile;
