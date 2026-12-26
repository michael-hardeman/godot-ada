--  GENERATED from extension_api.json by tools/generate.py. DO NOT EDIT.
--  Regenerate with: make generate

with Godot.Runtime;
with Godot.Texture2D;
with Godot.Virtuals;
with Interfaces;
with System;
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
         Shared.Start_Class;
         if Setup_Local_To_Scene /= null then
            Shared.Add_Virtual ("_setup_local_to_scene", Setup_Local_To_Scene_Thunk'Unrestricted_Access);
         end if;
         if Get_Rid /= null then
            Shared.Add_Virtual ("_get_rid", Get_Rid_Thunk'Unrestricted_Access);
         end if;
         if Reset_State /= null then
            Shared.Add_Virtual ("_reset_state", Reset_State_Thunk'Unrestricted_Access);
         end if;
         if Set_Path_Cache /= null then
            Shared.Add_Virtual ("_set_path_cache", Set_Path_Cache_Thunk'Unrestricted_Access);
         end if;
         Shared.Finish_Class;
      end Register;

   end Extension;

   procedure Register is
   begin
      Runtime.Register_Class ("SkeletonProfile", Godot.SkeletonProfile.SkeletonProfile'Tag, Make'Access,
        Counted => True);
   end Register;

begin
   Register;
end Godot.SkeletonProfile;
