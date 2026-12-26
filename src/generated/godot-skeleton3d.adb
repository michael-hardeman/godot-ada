--  GENERATED from extension_api.json by tools/generate.py. DO NOT EDIT.
--  Regenerate with: make generate

with Godot.InputEvent;
with Godot.Runtime;
with Godot.Skin;
with Godot.SkinReference;
with Godot.Virtuals;
with System;
with Ada.Unchecked_Deallocation;
with System.Address_To_Access_Conversions;
with Godot.Registry;
with Godot.Virtuals.Node;

package body Godot.Skeleton3D is

   pragma Warnings (Off, "use clause for type*");
   use type Interfaces.Integer_64;
   use type Interfaces.Unsigned_8;
   pragma Warnings (On, "use clause for type*");

   function Make (Handle : System.Address; Counted : Boolean) return Godot.Wrapper'Class is
   begin
      return Result : Godot.Skeleton3D.Skeleton3D do
         Godot.Wrapper (Result).Handle := Handle;
         Godot.Wrapper (Result).Counted := Counted;
      end return;
   end Make;

   function Create return Skeleton3D'Class is
   begin
      return Skeleton3D'Class (Runtime.Construct_Object ("Skeleton3D", Skeleton3D'Tag));
   end Create;

   Add_Bone_Bind : Runtime.Method_Cache;

   function Add_Bone (Self : Godot.Skeleton3D.Skeleton3D; Name : Godot.GString) return Integer is
      Result : aliased Interfaces.Integer_64 := 0;
   begin
      Runtime.Call (Add_Bone_Bind, "Skeleton3D", "add_bone", 1597066294, Runtime.Not_Null (Godot.Handle (Self)),
         [Name.Value.Native'Address], Result'Address);
      return Integer (Result);
   end Add_Bone;

   Find_Bone_Bind : Runtime.Method_Cache;

   function Find_Bone (Self : Godot.Skeleton3D.Skeleton3D; Name : Godot.GString) return Integer is
      Result : aliased Interfaces.Integer_64 := 0;
   begin
      Runtime.Call (Find_Bone_Bind, "Skeleton3D", "find_bone", 1321353865, Runtime.Not_Null (Godot.Handle (Self)),
         [Name.Value.Native'Address], Result'Address);
      return Integer (Result);
   end Find_Bone;

   Get_Bone_Name_Bind : Runtime.Method_Cache;

   function Get_Bone_Name (Self : Godot.Skeleton3D.Skeleton3D; Bone_Idx : Integer) return Godot.GString is
      Bone_Idx_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Bone_Idx);
      Result : aliased Godot.GString;
   begin
      Runtime.Call (Get_Bone_Name_Bind, "Skeleton3D", "get_bone_name", 844755477,
         Runtime.Not_Null (Godot.Handle (Self)), [Bone_Idx_Argument'Address], Result.Value.Native'Address);
      return Result;
   end Get_Bone_Name;

   Set_Bone_Name_Bind : Runtime.Method_Cache;

   procedure Set_Bone_Name
     (Self     : Godot.Skeleton3D.Skeleton3D;
      Bone_Idx : Integer;
      Name     : Godot.GString) is
      Bone_Idx_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Bone_Idx);
   begin
      Runtime.Call (Set_Bone_Name_Bind, "Skeleton3D", "set_bone_name", 501894301,
         Runtime.Not_Null (Godot.Handle (Self)), [Bone_Idx_Argument'Address, Name.Value.Native'Address],
         System.Null_Address);
   end Set_Bone_Name;

   Get_Bone_Meta_Bind : Runtime.Method_Cache;

   function Get_Bone_Meta
     (Self     : Godot.Skeleton3D.Skeleton3D;
      Bone_Idx : Integer;
      Key      : Godot.StringName) return Godot.Variant is
      Bone_Idx_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Bone_Idx);
      Result : aliased Godot.Variant;
   begin
      Runtime.Call (Get_Bone_Meta_Bind, "Skeleton3D", "get_bone_meta", 203112058,
         Runtime.Not_Null (Godot.Handle (Self)), [Bone_Idx_Argument'Address, Key.Value.Native'Address],
         Result.Value.Native'Address);
      return Result;
   end Get_Bone_Meta;

   Get_Bone_Meta_List_Bind : Runtime.Method_Cache;

   function Get_Bone_Meta_List (Self : Godot.Skeleton3D.Skeleton3D; Bone_Idx : Integer) return Godot.GArray is
      Bone_Idx_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Bone_Idx);
      Result : aliased Godot.GArray;
   begin
      Runtime.Call (Get_Bone_Meta_List_Bind, "Skeleton3D", "get_bone_meta_list", 663333327,
         Runtime.Not_Null (Godot.Handle (Self)), [Bone_Idx_Argument'Address], Result.Value.Native'Address);
      return Result;
   end Get_Bone_Meta_List;

   Has_Bone_Meta_Bind : Runtime.Method_Cache;

   function Has_Bone_Meta
     (Self     : Godot.Skeleton3D.Skeleton3D;
      Bone_Idx : Integer;
      Key      : Godot.StringName) return Boolean is
      Bone_Idx_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Bone_Idx);
      Result : aliased Interfaces.Unsigned_8 := 0;
   begin
      Runtime.Call (Has_Bone_Meta_Bind, "Skeleton3D", "has_bone_meta", 921227809,
         Runtime.Not_Null (Godot.Handle (Self)), [Bone_Idx_Argument'Address, Key.Value.Native'Address], Result'Address);
      return Result /= 0;
   end Has_Bone_Meta;

   Set_Bone_Meta_Bind : Runtime.Method_Cache;

   procedure Set_Bone_Meta
     (Self     : Godot.Skeleton3D.Skeleton3D;
      Bone_Idx : Integer;
      Key      : Godot.StringName;
      Value    : Godot.Variant) is
      Bone_Idx_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Bone_Idx);
   begin
      Runtime.Call (Set_Bone_Meta_Bind, "Skeleton3D", "set_bone_meta", 702482756,
         Runtime.Not_Null (Godot.Handle (Self)), [Bone_Idx_Argument'Address, Key.Value.Native'Address,
         Value.Value.Native'Address], System.Null_Address);
   end Set_Bone_Meta;

   Get_Concatenated_Bone_Names_Bind : Runtime.Method_Cache;

   function Get_Concatenated_Bone_Names (Self : Godot.Skeleton3D.Skeleton3D) return Godot.StringName is
      Result : aliased Godot.StringName;
   begin
      Runtime.Call (Get_Concatenated_Bone_Names_Bind, "Skeleton3D", "get_concatenated_bone_names", 2002593661,
         Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, Result.Value.Native'Address);
      return Result;
   end Get_Concatenated_Bone_Names;

   Get_Bone_Parent_Bind : Runtime.Method_Cache;

   function Get_Bone_Parent (Self : Godot.Skeleton3D.Skeleton3D; Bone_Idx : Integer) return Integer is
      Bone_Idx_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Bone_Idx);
      Result : aliased Interfaces.Integer_64 := 0;
   begin
      Runtime.Call (Get_Bone_Parent_Bind, "Skeleton3D", "get_bone_parent", 923996154,
         Runtime.Not_Null (Godot.Handle (Self)), [Bone_Idx_Argument'Address], Result'Address);
      return Integer (Result);
   end Get_Bone_Parent;

   Set_Bone_Parent_Bind : Runtime.Method_Cache;

   procedure Set_Bone_Parent
     (Self       : Godot.Skeleton3D.Skeleton3D;
      Bone_Idx   : Integer;
      Parent_Idx : Integer) is
      Bone_Idx_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Bone_Idx);
      Parent_Idx_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Parent_Idx);
   begin
      Runtime.Call (Set_Bone_Parent_Bind, "Skeleton3D", "set_bone_parent", 3937882851,
         Runtime.Not_Null (Godot.Handle (Self)), [Bone_Idx_Argument'Address, Parent_Idx_Argument'Address],
         System.Null_Address);
   end Set_Bone_Parent;

   Get_Bone_Count_Bind : Runtime.Method_Cache;

   function Get_Bone_Count (Self : Godot.Skeleton3D.Skeleton3D) return Integer is
      Result : aliased Interfaces.Integer_64 := 0;
   begin
      Runtime.Call (Get_Bone_Count_Bind, "Skeleton3D", "get_bone_count", 3905245786,
         Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, Result'Address);
      return Integer (Result);
   end Get_Bone_Count;

   Get_Version_Bind : Runtime.Method_Cache;

   function Get_Version (Self : Godot.Skeleton3D.Skeleton3D) return Interfaces.Unsigned_64 is
      Result : aliased Interfaces.Integer_64 := 0;
   begin
      Runtime.Call (Get_Version_Bind, "Skeleton3D", "get_version", 3905245786, Runtime.Not_Null (Godot.Handle (Self)),
         Runtime.NO_ARGUMENTS, Result'Address);
      return Runtime.To_Unsigned_64 (Result);
   end Get_Version;

   Unparent_Bone_And_Rest_Bind : Runtime.Method_Cache;

   procedure Unparent_Bone_And_Rest (Self : Godot.Skeleton3D.Skeleton3D; Bone_Idx : Integer) is
      Bone_Idx_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Bone_Idx);
   begin
      Runtime.Call (Unparent_Bone_And_Rest_Bind, "Skeleton3D", "unparent_bone_and_rest", 1286410249,
         Runtime.Not_Null (Godot.Handle (Self)), [Bone_Idx_Argument'Address], System.Null_Address);
   end Unparent_Bone_And_Rest;

   Get_Bone_Children_Bind : Runtime.Method_Cache;

   function Get_Bone_Children (Self : Godot.Skeleton3D.Skeleton3D; Bone_Idx : Integer) return Godot.PackedInt32Array is
      Bone_Idx_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Bone_Idx);
      Result : aliased Godot.PackedInt32Array;
   begin
      Runtime.Call (Get_Bone_Children_Bind, "Skeleton3D", "get_bone_children", 1706082319,
         Runtime.Not_Null (Godot.Handle (Self)), [Bone_Idx_Argument'Address], Result.Value.Native'Address);
      return Result;
   end Get_Bone_Children;

   Get_Parentless_Bones_Bind : Runtime.Method_Cache;

   function Get_Parentless_Bones (Self : Godot.Skeleton3D.Skeleton3D) return Godot.PackedInt32Array is
      Result : aliased Godot.PackedInt32Array;
   begin
      Runtime.Call (Get_Parentless_Bones_Bind, "Skeleton3D", "get_parentless_bones", 1930428628,
         Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, Result.Value.Native'Address);
      return Result;
   end Get_Parentless_Bones;

   Get_Bone_Rest_Bind : Runtime.Method_Cache;

   function Get_Bone_Rest (Self : Godot.Skeleton3D.Skeleton3D; Bone_Idx : Integer) return Godot.Transform3D is
      Bone_Idx_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Bone_Idx);
      Result : aliased Godot.Transform3D;
   begin
      Runtime.Call (Get_Bone_Rest_Bind, "Skeleton3D", "get_bone_rest", 1965739696,
         Runtime.Not_Null (Godot.Handle (Self)), [Bone_Idx_Argument'Address], Result'Address);
      return Result;
   end Get_Bone_Rest;

   Set_Bone_Rest_Bind : Runtime.Method_Cache;

   procedure Set_Bone_Rest
     (Self     : Godot.Skeleton3D.Skeleton3D;
      Bone_Idx : Integer;
      Rest     : Godot.Transform3D) is
      Bone_Idx_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Bone_Idx);
      Rest_Argument : aliased constant Godot.Transform3D := Rest;
   begin
      Runtime.Call (Set_Bone_Rest_Bind, "Skeleton3D", "set_bone_rest", 3616898986,
         Runtime.Not_Null (Godot.Handle (Self)), [Bone_Idx_Argument'Address, Rest_Argument'Address],
         System.Null_Address);
   end Set_Bone_Rest;

   Get_Bone_Global_Rest_Bind : Runtime.Method_Cache;

   function Get_Bone_Global_Rest (Self : Godot.Skeleton3D.Skeleton3D; Bone_Idx : Integer) return Godot.Transform3D is
      Bone_Idx_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Bone_Idx);
      Result : aliased Godot.Transform3D;
   begin
      Runtime.Call (Get_Bone_Global_Rest_Bind, "Skeleton3D", "get_bone_global_rest", 1965739696,
         Runtime.Not_Null (Godot.Handle (Self)), [Bone_Idx_Argument'Address], Result'Address);
      return Result;
   end Get_Bone_Global_Rest;

   Create_Skin_From_Rest_Transforms_Bind : Runtime.Method_Cache;

   function Create_Skin_From_Rest_Transforms (Self : Godot.Skeleton3D.Skeleton3D) return Godot.Skin.Skin'Class is
      Result : aliased System.Address := System.Null_Address;
   begin
      Runtime.Call (Create_Skin_From_Rest_Transforms_Bind, "Skeleton3D", "create_skin_from_rest_transforms",
         1032037385, Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, Result'Address);
      return Godot.Skin.Skin'Class (Runtime.Wrap (Result, Godot.Skin.Skin'Tag, Owned => True));
   end Create_Skin_From_Rest_Transforms;

   Register_Skin_Bind : Runtime.Method_Cache;

   function Register_Skin
     (Self       : Godot.Skeleton3D.Skeleton3D;
      Skin_Value : Godot.Skin.Skin'Class) return Godot.SkinReference.SkinReference'Class is
      Skin_Value_Argument : aliased constant System.Address := Godot.Handle (Skin_Value);
      Result : aliased System.Address := System.Null_Address;
   begin
      Runtime.Call (Register_Skin_Bind, "Skeleton3D", "register_skin", 3405789568,
         Runtime.Not_Null (Godot.Handle (Self)), [Skin_Value_Argument'Address], Result'Address);
      return Godot.SkinReference.SkinReference'Class (Runtime.Wrap (Result, Godot.SkinReference.SkinReference'Tag,
         Owned => True));
   end Register_Skin;

   Localize_Rests_Bind : Runtime.Method_Cache;

   procedure Localize_Rests (Self : Godot.Skeleton3D.Skeleton3D) is
   begin
      Runtime.Call (Localize_Rests_Bind, "Skeleton3D", "localize_rests", 3218959716,
         Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, System.Null_Address);
   end Localize_Rests;

   Clear_Bones_Bind : Runtime.Method_Cache;

   procedure Clear_Bones (Self : Godot.Skeleton3D.Skeleton3D) is
   begin
      Runtime.Call (Clear_Bones_Bind, "Skeleton3D", "clear_bones", 3218959716, Runtime.Not_Null (Godot.Handle (Self)),
         Runtime.NO_ARGUMENTS, System.Null_Address);
   end Clear_Bones;

   Get_Bone_Pose_Bind : Runtime.Method_Cache;

   function Get_Bone_Pose (Self : Godot.Skeleton3D.Skeleton3D; Bone_Idx : Integer) return Godot.Transform3D is
      Bone_Idx_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Bone_Idx);
      Result : aliased Godot.Transform3D;
   begin
      Runtime.Call (Get_Bone_Pose_Bind, "Skeleton3D", "get_bone_pose", 1965739696,
         Runtime.Not_Null (Godot.Handle (Self)), [Bone_Idx_Argument'Address], Result'Address);
      return Result;
   end Get_Bone_Pose;

   Set_Bone_Pose_Bind : Runtime.Method_Cache;

   procedure Set_Bone_Pose
     (Self     : Godot.Skeleton3D.Skeleton3D;
      Bone_Idx : Integer;
      Pose     : Godot.Transform3D) is
      Bone_Idx_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Bone_Idx);
      Pose_Argument : aliased constant Godot.Transform3D := Pose;
   begin
      Runtime.Call (Set_Bone_Pose_Bind, "Skeleton3D", "set_bone_pose", 3616898986,
         Runtime.Not_Null (Godot.Handle (Self)), [Bone_Idx_Argument'Address, Pose_Argument'Address],
         System.Null_Address);
   end Set_Bone_Pose;

   Set_Bone_Pose_Position_Bind : Runtime.Method_Cache;

   procedure Set_Bone_Pose_Position
     (Self     : Godot.Skeleton3D.Skeleton3D;
      Bone_Idx : Integer;
      Position : Godot.Vector3) is
      Bone_Idx_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Bone_Idx);
      Position_Argument : aliased constant Godot.Vector3 := Position;
   begin
      Runtime.Call (Set_Bone_Pose_Position_Bind, "Skeleton3D", "set_bone_pose_position", 1530502735,
         Runtime.Not_Null (Godot.Handle (Self)), [Bone_Idx_Argument'Address, Position_Argument'Address],
         System.Null_Address);
   end Set_Bone_Pose_Position;

   Set_Bone_Pose_Rotation_Bind : Runtime.Method_Cache;

   procedure Set_Bone_Pose_Rotation
     (Self     : Godot.Skeleton3D.Skeleton3D;
      Bone_Idx : Integer;
      Rotation : Godot.Quaternion) is
      Bone_Idx_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Bone_Idx);
      Rotation_Argument : aliased constant Godot.Quaternion := Rotation;
   begin
      Runtime.Call (Set_Bone_Pose_Rotation_Bind, "Skeleton3D", "set_bone_pose_rotation", 2823819782,
         Runtime.Not_Null (Godot.Handle (Self)), [Bone_Idx_Argument'Address, Rotation_Argument'Address],
         System.Null_Address);
   end Set_Bone_Pose_Rotation;

   Set_Bone_Pose_Scale_Bind : Runtime.Method_Cache;

   procedure Set_Bone_Pose_Scale
     (Self     : Godot.Skeleton3D.Skeleton3D;
      Bone_Idx : Integer;
      Scale    : Godot.Vector3) is
      Bone_Idx_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Bone_Idx);
      Scale_Argument : aliased constant Godot.Vector3 := Scale;
   begin
      Runtime.Call (Set_Bone_Pose_Scale_Bind, "Skeleton3D", "set_bone_pose_scale", 1530502735,
         Runtime.Not_Null (Godot.Handle (Self)), [Bone_Idx_Argument'Address, Scale_Argument'Address],
         System.Null_Address);
   end Set_Bone_Pose_Scale;

   Get_Bone_Pose_Position_Bind : Runtime.Method_Cache;

   function Get_Bone_Pose_Position (Self : Godot.Skeleton3D.Skeleton3D; Bone_Idx : Integer) return Godot.Vector3 is
      Bone_Idx_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Bone_Idx);
      Result : aliased Godot.Vector3;
   begin
      Runtime.Call (Get_Bone_Pose_Position_Bind, "Skeleton3D", "get_bone_pose_position", 711720468,
         Runtime.Not_Null (Godot.Handle (Self)), [Bone_Idx_Argument'Address], Result'Address);
      return Result;
   end Get_Bone_Pose_Position;

   Get_Bone_Pose_Rotation_Bind : Runtime.Method_Cache;

   function Get_Bone_Pose_Rotation (Self : Godot.Skeleton3D.Skeleton3D; Bone_Idx : Integer) return Godot.Quaternion is
      Bone_Idx_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Bone_Idx);
      Result : aliased Godot.Quaternion;
   begin
      Runtime.Call (Get_Bone_Pose_Rotation_Bind, "Skeleton3D", "get_bone_pose_rotation", 476865136,
         Runtime.Not_Null (Godot.Handle (Self)), [Bone_Idx_Argument'Address], Result'Address);
      return Result;
   end Get_Bone_Pose_Rotation;

   Get_Bone_Pose_Scale_Bind : Runtime.Method_Cache;

   function Get_Bone_Pose_Scale (Self : Godot.Skeleton3D.Skeleton3D; Bone_Idx : Integer) return Godot.Vector3 is
      Bone_Idx_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Bone_Idx);
      Result : aliased Godot.Vector3;
   begin
      Runtime.Call (Get_Bone_Pose_Scale_Bind, "Skeleton3D", "get_bone_pose_scale", 711720468,
         Runtime.Not_Null (Godot.Handle (Self)), [Bone_Idx_Argument'Address], Result'Address);
      return Result;
   end Get_Bone_Pose_Scale;

   Set_Bone_Skin_Scale_Bind : Runtime.Method_Cache;

   procedure Set_Bone_Skin_Scale
     (Self       : Godot.Skeleton3D.Skeleton3D;
      Bone_Idx   : Integer;
      Skin_Scale : Godot.Vector3) is
      Bone_Idx_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Bone_Idx);
      Skin_Scale_Argument : aliased constant Godot.Vector3 := Skin_Scale;
   begin
      Runtime.Call (Set_Bone_Skin_Scale_Bind, "Skeleton3D", "set_bone_skin_scale", 1530502735,
         Runtime.Not_Null (Godot.Handle (Self)), [Bone_Idx_Argument'Address, Skin_Scale_Argument'Address],
         System.Null_Address);
   end Set_Bone_Skin_Scale;

   Get_Bone_Skin_Scale_Bind : Runtime.Method_Cache;

   function Get_Bone_Skin_Scale (Self : Godot.Skeleton3D.Skeleton3D; Bone_Idx : Integer) return Godot.Vector3 is
      Bone_Idx_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Bone_Idx);
      Result : aliased Godot.Vector3;
   begin
      Runtime.Call (Get_Bone_Skin_Scale_Bind, "Skeleton3D", "get_bone_skin_scale", 711720468,
         Runtime.Not_Null (Godot.Handle (Self)), [Bone_Idx_Argument'Address], Result'Address);
      return Result;
   end Get_Bone_Skin_Scale;

   Reset_Bone_Pose_Bind : Runtime.Method_Cache;

   procedure Reset_Bone_Pose
     (Self                  : Godot.Skeleton3D.Skeleton3D;
      Bone_Idx              : Integer;
      Reset_Bone_Skin_Scale : Boolean := False) is
      Bone_Idx_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Bone_Idx);
      Reset_Bone_Skin_Scale_Argument : aliased constant Interfaces.Unsigned_8 := Boolean'Pos (Reset_Bone_Skin_Scale);
   begin
      Runtime.Call (Reset_Bone_Pose_Bind, "Skeleton3D", "reset_bone_pose", 4023243586,
         Runtime.Not_Null (Godot.Handle (Self)), [Bone_Idx_Argument'Address, Reset_Bone_Skin_Scale_Argument'Address],
         System.Null_Address);
   end Reset_Bone_Pose;

   Reset_Bone_Poses_Bind : Runtime.Method_Cache;

   procedure Reset_Bone_Poses (Self : Godot.Skeleton3D.Skeleton3D; Reset_Bone_Skin_Scale : Boolean := False) is
      Reset_Bone_Skin_Scale_Argument : aliased constant Interfaces.Unsigned_8 := Boolean'Pos (Reset_Bone_Skin_Scale);
   begin
      Runtime.Call (Reset_Bone_Poses_Bind, "Skeleton3D", "reset_bone_poses", 107499316,
         Runtime.Not_Null (Godot.Handle (Self)), [Reset_Bone_Skin_Scale_Argument'Address], System.Null_Address);
   end Reset_Bone_Poses;

   Is_Bone_Enabled_Bind : Runtime.Method_Cache;

   function Is_Bone_Enabled (Self : Godot.Skeleton3D.Skeleton3D; Bone_Idx : Integer) return Boolean is
      Bone_Idx_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Bone_Idx);
      Result : aliased Interfaces.Unsigned_8 := 0;
   begin
      Runtime.Call (Is_Bone_Enabled_Bind, "Skeleton3D", "is_bone_enabled", 1116898809,
         Runtime.Not_Null (Godot.Handle (Self)), [Bone_Idx_Argument'Address], Result'Address);
      return Result /= 0;
   end Is_Bone_Enabled;

   Set_Bone_Enabled_Bind : Runtime.Method_Cache;

   procedure Set_Bone_Enabled
     (Self     : Godot.Skeleton3D.Skeleton3D;
      Bone_Idx : Integer;
      Enabled  : Boolean := True) is
      Bone_Idx_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Bone_Idx);
      Enabled_Argument : aliased constant Interfaces.Unsigned_8 := Boolean'Pos (Enabled);
   begin
      Runtime.Call (Set_Bone_Enabled_Bind, "Skeleton3D", "set_bone_enabled", 972357352,
         Runtime.Not_Null (Godot.Handle (Self)), [Bone_Idx_Argument'Address, Enabled_Argument'Address],
         System.Null_Address);
   end Set_Bone_Enabled;

   Get_Bone_Global_Pose_Bind : Runtime.Method_Cache;

   function Get_Bone_Global_Pose (Self : Godot.Skeleton3D.Skeleton3D; Bone_Idx : Integer) return Godot.Transform3D is
      Bone_Idx_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Bone_Idx);
      Result : aliased Godot.Transform3D;
   begin
      Runtime.Call (Get_Bone_Global_Pose_Bind, "Skeleton3D", "get_bone_global_pose", 1965739696,
         Runtime.Not_Null (Godot.Handle (Self)), [Bone_Idx_Argument'Address], Result'Address);
      return Result;
   end Get_Bone_Global_Pose;

   Set_Bone_Global_Pose_Bind : Runtime.Method_Cache;

   procedure Set_Bone_Global_Pose
     (Self     : Godot.Skeleton3D.Skeleton3D;
      Bone_Idx : Integer;
      Pose     : Godot.Transform3D) is
      Bone_Idx_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Bone_Idx);
      Pose_Argument : aliased constant Godot.Transform3D := Pose;
   begin
      Runtime.Call (Set_Bone_Global_Pose_Bind, "Skeleton3D", "set_bone_global_pose", 3616898986,
         Runtime.Not_Null (Godot.Handle (Self)), [Bone_Idx_Argument'Address, Pose_Argument'Address],
         System.Null_Address);
   end Set_Bone_Global_Pose;

   Force_Update_All_Bone_Transforms_Bind : Runtime.Method_Cache;

   procedure Force_Update_All_Bone_Transforms (Self : Godot.Skeleton3D.Skeleton3D) is
   begin
      Runtime.Call (Force_Update_All_Bone_Transforms_Bind, "Skeleton3D", "force_update_all_bone_transforms",
         3218959716, Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, System.Null_Address);
   end Force_Update_All_Bone_Transforms;

   Force_Update_Bone_Child_Transform_Bind : Runtime.Method_Cache;

   procedure Force_Update_Bone_Child_Transform (Self : Godot.Skeleton3D.Skeleton3D; Bone_Idx : Integer) is
      Bone_Idx_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Bone_Idx);
   begin
      Runtime.Call (Force_Update_Bone_Child_Transform_Bind, "Skeleton3D", "force_update_bone_child_transform",
         1286410249, Runtime.Not_Null (Godot.Handle (Self)), [Bone_Idx_Argument'Address], System.Null_Address);
   end Force_Update_Bone_Child_Transform;

   Set_Motion_Scale_Bind : Runtime.Method_Cache;

   procedure Set_Motion_Scale (Self : Godot.Skeleton3D.Skeleton3D; Motion_Scale : Float) is
      Motion_Scale_Argument : aliased constant Long_Float := Long_Float (Motion_Scale);
   begin
      Runtime.Call (Set_Motion_Scale_Bind, "Skeleton3D", "set_motion_scale", 373806689,
         Runtime.Not_Null (Godot.Handle (Self)), [Motion_Scale_Argument'Address], System.Null_Address);
   end Set_Motion_Scale;

   Get_Motion_Scale_Bind : Runtime.Method_Cache;

   function Get_Motion_Scale (Self : Godot.Skeleton3D.Skeleton3D) return Float is
      Result : aliased Long_Float := 0.0;
   begin
      Runtime.Call (Get_Motion_Scale_Bind, "Skeleton3D", "get_motion_scale", 1740695150,
         Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, Result'Address);
      return Float (Result);
   end Get_Motion_Scale;

   Set_Show_Rest_Only_Bind : Runtime.Method_Cache;

   procedure Set_Show_Rest_Only (Self : Godot.Skeleton3D.Skeleton3D; Enabled : Boolean) is
      Enabled_Argument : aliased constant Interfaces.Unsigned_8 := Boolean'Pos (Enabled);
   begin
      Runtime.Call (Set_Show_Rest_Only_Bind, "Skeleton3D", "set_show_rest_only", 2586408642,
         Runtime.Not_Null (Godot.Handle (Self)), [Enabled_Argument'Address], System.Null_Address);
   end Set_Show_Rest_Only;

   Is_Show_Rest_Only_Bind : Runtime.Method_Cache;

   function Is_Show_Rest_Only (Self : Godot.Skeleton3D.Skeleton3D) return Boolean is
      Result : aliased Interfaces.Unsigned_8 := 0;
   begin
      Runtime.Call (Is_Show_Rest_Only_Bind, "Skeleton3D", "is_show_rest_only", 36873697,
         Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, Result'Address);
      return Result /= 0;
   end Is_Show_Rest_Only;

   Set_Modifier_Callback_Mode_Process_Bind : Runtime.Method_Cache;

   procedure Set_Modifier_Callback_Mode_Process
     (Self : Godot.Skeleton3D.Skeleton3D;
      Mode : Godot.Skeleton3D.ModifierCallbackModeProcess) is
      Mode_Argument : aliased constant Interfaces.Integer_64 :=
        Godot.Skeleton3D.ModifierCallbackModeProcess'Enum_Rep (Mode);
   begin
      Runtime.Call (Set_Modifier_Callback_Mode_Process_Bind, "Skeleton3D", "set_modifier_callback_mode_process",
         3916362634, Runtime.Not_Null (Godot.Handle (Self)), [Mode_Argument'Address], System.Null_Address);
   end Set_Modifier_Callback_Mode_Process;

   Get_Modifier_Callback_Mode_Process_Bind : Runtime.Method_Cache;

   function Get_Modifier_Callback_Mode_Process
     (Self : Godot.Skeleton3D.Skeleton3D) return Godot.Skeleton3D.ModifierCallbackModeProcess is
      Result : aliased Interfaces.Integer_64 := 0;
   begin
      Runtime.Call (Get_Modifier_Callback_Mode_Process_Bind, "Skeleton3D", "get_modifier_callback_mode_process",
         997182536, Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, Result'Address);
      return Godot.Skeleton3D.ModifierCallbackModeProcess'Enum_Val (Result);
   end Get_Modifier_Callback_Mode_Process;

   Advance_Bind : Runtime.Method_Cache;

   procedure Advance (Self : Godot.Skeleton3D.Skeleton3D; Delta_Value : Long_Float) is
      Delta_Value_Argument : aliased constant Long_Float := Delta_Value;
   begin
      Runtime.Call (Advance_Bind, "Skeleton3D", "advance", 373806689, Runtime.Not_Null (Godot.Handle (Self)),
         [Delta_Value_Argument'Address], System.Null_Address);
   end Advance;

   Clear_Bones_Global_Pose_Override_Bind : Runtime.Method_Cache;

   procedure Clear_Bones_Global_Pose_Override (Self : Godot.Skeleton3D.Skeleton3D) is
   begin
      Runtime.Call (Clear_Bones_Global_Pose_Override_Bind, "Skeleton3D", "clear_bones_global_pose_override",
         3218959716, Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, System.Null_Address);
   end Clear_Bones_Global_Pose_Override;

   Set_Bone_Global_Pose_Override_Bind : Runtime.Method_Cache;

   procedure Set_Bone_Global_Pose_Override
     (Self       : Godot.Skeleton3D.Skeleton3D;
      Bone_Idx   : Integer;
      Pose       : Godot.Transform3D;
      Amount     : Float;
      Persistent : Boolean := False) is
      Bone_Idx_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Bone_Idx);
      Pose_Argument : aliased constant Godot.Transform3D := Pose;
      Amount_Argument : aliased constant Long_Float := Long_Float (Amount);
      Persistent_Argument : aliased constant Interfaces.Unsigned_8 := Boolean'Pos (Persistent);
   begin
      Runtime.Call (Set_Bone_Global_Pose_Override_Bind, "Skeleton3D", "set_bone_global_pose_override", 3483398371,
         Runtime.Not_Null (Godot.Handle (Self)), [Bone_Idx_Argument'Address, Pose_Argument'Address,
         Amount_Argument'Address, Persistent_Argument'Address], System.Null_Address);
   end Set_Bone_Global_Pose_Override;

   Get_Bone_Global_Pose_Override_Bind : Runtime.Method_Cache;

   function Get_Bone_Global_Pose_Override
     (Self     : Godot.Skeleton3D.Skeleton3D;
      Bone_Idx : Integer) return Godot.Transform3D is
      Bone_Idx_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Bone_Idx);
      Result : aliased Godot.Transform3D;
   begin
      Runtime.Call (Get_Bone_Global_Pose_Override_Bind, "Skeleton3D", "get_bone_global_pose_override", 1965739696,
         Runtime.Not_Null (Godot.Handle (Self)), [Bone_Idx_Argument'Address], Result'Address);
      return Result;
   end Get_Bone_Global_Pose_Override;

   Get_Bone_Global_Pose_No_Override_Bind : Runtime.Method_Cache;

   function Get_Bone_Global_Pose_No_Override
     (Self     : Godot.Skeleton3D.Skeleton3D;
      Bone_Idx : Integer) return Godot.Transform3D is
      Bone_Idx_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Bone_Idx);
      Result : aliased Godot.Transform3D;
   begin
      Runtime.Call (Get_Bone_Global_Pose_No_Override_Bind, "Skeleton3D", "get_bone_global_pose_no_override",
         1965739696, Runtime.Not_Null (Godot.Handle (Self)), [Bone_Idx_Argument'Address], Result'Address);
      return Result;
   end Get_Bone_Global_Pose_No_Override;

   Set_Animate_Physical_Bones_Bind : Runtime.Method_Cache;

   procedure Set_Animate_Physical_Bones (Self : Godot.Skeleton3D.Skeleton3D; Enabled : Boolean) is
      Enabled_Argument : aliased constant Interfaces.Unsigned_8 := Boolean'Pos (Enabled);
   begin
      Runtime.Call (Set_Animate_Physical_Bones_Bind, "Skeleton3D", "set_animate_physical_bones", 2586408642,
         Runtime.Not_Null (Godot.Handle (Self)), [Enabled_Argument'Address], System.Null_Address);
   end Set_Animate_Physical_Bones;

   Get_Animate_Physical_Bones_Bind : Runtime.Method_Cache;

   function Get_Animate_Physical_Bones (Self : Godot.Skeleton3D.Skeleton3D) return Boolean is
      Result : aliased Interfaces.Unsigned_8 := 0;
   begin
      Runtime.Call (Get_Animate_Physical_Bones_Bind, "Skeleton3D", "get_animate_physical_bones", 36873697,
         Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, Result'Address);
      return Result /= 0;
   end Get_Animate_Physical_Bones;

   Physical_Bones_Stop_Simulation_Bind : Runtime.Method_Cache;

   procedure Physical_Bones_Stop_Simulation (Self : Godot.Skeleton3D.Skeleton3D) is
   begin
      Runtime.Call (Physical_Bones_Stop_Simulation_Bind, "Skeleton3D", "physical_bones_stop_simulation", 3218959716,
         Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, System.Null_Address);
   end Physical_Bones_Stop_Simulation;

   Physical_Bones_Start_Simulation_Bind : Runtime.Method_Cache;

   procedure Physical_Bones_Start_Simulation
     (Self  : Godot.Skeleton3D.Skeleton3D;
      Bones : Godot.GArray := Godot.Empty) is
   begin
      Runtime.Call (Physical_Bones_Start_Simulation_Bind, "Skeleton3D", "physical_bones_start_simulation", 2787316981,
         Runtime.Not_Null (Godot.Handle (Self)), [Bones.Value.Native'Address], System.Null_Address);
   end Physical_Bones_Start_Simulation;

   Physical_Bones_Add_Collision_Exception_Bind : Runtime.Method_Cache;

   procedure Physical_Bones_Add_Collision_Exception (Self : Godot.Skeleton3D.Skeleton3D; Exception_Value : Godot.RID) is
      Exception_Value_Argument : aliased constant Godot.RID := Exception_Value;
   begin
      Runtime.Call (Physical_Bones_Add_Collision_Exception_Bind, "Skeleton3D",
         "physical_bones_add_collision_exception", 2722037293, Runtime.Not_Null (Godot.Handle (Self)),
         [Exception_Value_Argument'Address], System.Null_Address);
   end Physical_Bones_Add_Collision_Exception;

   Physical_Bones_Remove_Collision_Exception_Bind : Runtime.Method_Cache;

   procedure Physical_Bones_Remove_Collision_Exception
     (Self            : Godot.Skeleton3D.Skeleton3D;
      Exception_Value : Godot.RID) is
      Exception_Value_Argument : aliased constant Godot.RID := Exception_Value;
   begin
      Runtime.Call (Physical_Bones_Remove_Collision_Exception_Bind, "Skeleton3D",
         "physical_bones_remove_collision_exception", 2722037293, Runtime.Not_Null (Godot.Handle (Self)),
         [Exception_Value_Argument'Address], System.Null_Address);
   end Physical_Bones_Remove_Collision_Exception;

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
         Class := Registry.New_Class (Name, "Skeleton3D", New_Instance'Unrestricted_Access,
           Free_Instance'Unrestricted_Access, Runs_In_Editor);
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
      Runtime.Register_Class ("Skeleton3D", Godot.Skeleton3D.Skeleton3D'Tag, Make'Access, Counted => False);
   end Register;

begin
   Register;
end Godot.Skeleton3D;
