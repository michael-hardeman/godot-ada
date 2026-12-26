--  GENERATED from extension_api.json by tools/generate.py. DO NOT EDIT.
--  Regenerate with: make generate

with Godot.Runtime;
with Godot.SkeletonProfile;
with Godot.Virtuals;
with Interfaces;
with System;
with Ada.Unchecked_Deallocation;
with System.Address_To_Access_Conversions;
with Godot.Registry;
with Godot.Virtuals.Resource;

package body Godot.BoneMap is

   pragma Warnings (Off, "use clause for type*");
   use type Interfaces.Integer_64;
   use type Interfaces.Unsigned_8;
   pragma Warnings (On, "use clause for type*");

   function Make (Handle : System.Address; Counted : Boolean) return Godot.Wrapper'Class is
   begin
      return Result : Godot.BoneMap.BoneMap do
         Godot.Wrapper (Result).Handle := Handle;
         Godot.Wrapper (Result).Counted := Counted;
      end return;
   end Make;

   function Create return BoneMap'Class is
   begin
      return BoneMap'Class (Runtime.Construct_Object ("BoneMap", BoneMap'Tag, Counted => True));
   end Create;

   Get_Profile_Bind : Runtime.Method_Cache;

   function Get_Profile (Self : Godot.BoneMap.BoneMap) return Godot.SkeletonProfile.SkeletonProfile'Class is
      Result : aliased System.Address := System.Null_Address;
   begin
      Runtime.Call (Get_Profile_Bind, "BoneMap", "get_profile", 4291782652, Godot.Handle (Self), Runtime.NO_ARGUMENTS,
         Result'Address);
      return Godot.SkeletonProfile.SkeletonProfile'Class (Runtime.Wrap (Result,
         Godot.SkeletonProfile.SkeletonProfile'Tag, Counted => True, Owned => True));
   end Get_Profile;

   Set_Profile_Bind : Runtime.Method_Cache;

   procedure Set_Profile (Self : Godot.BoneMap.BoneMap; Profile : Godot.SkeletonProfile.SkeletonProfile'Class) is
      Profile_Argument : aliased constant System.Address := Godot.Handle (Profile);
   begin
      Runtime.Call (Set_Profile_Bind, "BoneMap", "set_profile", 3870374136, Godot.Handle (Self),
         [Profile_Argument'Address], System.Null_Address);
   end Set_Profile;

   Get_Skeleton_Bone_Name_Bind : Runtime.Method_Cache;

   function Get_Skeleton_Bone_Name
     (Self              : Godot.BoneMap.BoneMap;
      Profile_Bone_Name : Godot.StringName) return Godot.StringName is
      Result : aliased Godot.StringName;
   begin
      Runtime.Call (Get_Skeleton_Bone_Name_Bind, "BoneMap", "get_skeleton_bone_name", 1965194235, Godot.Handle (Self),
         [Profile_Bone_Name.Value.Native'Address], Result.Value.Native'Address);
      return Result;
   end Get_Skeleton_Bone_Name;

   Set_Skeleton_Bone_Name_Bind : Runtime.Method_Cache;

   procedure Set_Skeleton_Bone_Name
     (Self               : Godot.BoneMap.BoneMap;
      Profile_Bone_Name  : Godot.StringName;
      Skeleton_Bone_Name : Godot.StringName) is
   begin
      Runtime.Call (Set_Skeleton_Bone_Name_Bind, "BoneMap", "set_skeleton_bone_name", 3740211285, Godot.Handle (Self),
         [Profile_Bone_Name.Value.Native'Address, Skeleton_Bone_Name.Value.Native'Address], System.Null_Address);
   end Set_Skeleton_Bone_Name;

   Find_Profile_Bone_Name_Bind : Runtime.Method_Cache;

   function Find_Profile_Bone_Name
     (Self               : Godot.BoneMap.BoneMap;
      Skeleton_Bone_Name : Godot.StringName) return Godot.StringName is
      Result : aliased Godot.StringName;
   begin
      Runtime.Call (Find_Profile_Bone_Name_Bind, "BoneMap", "find_profile_bone_name", 1965194235, Godot.Handle (Self),
         [Skeleton_Bone_Name.Value.Native'Address], Result.Value.Native'Address);
      return Result;
   end Find_Profile_Bone_Name;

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
         Class := Registry.New_Class (Name, "BoneMap", New_Instance'Unrestricted_Access,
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
         Registry.Register (Class);
      end Register;

      function Get (Item : Godot.Wrapper'Class) return access Extended is
        (Conversions.To_Pointer (Registry.Instance_Of (Godot.Handle (Item), Class)));

   end Extension;

   procedure Register is
   begin
      Runtime.Register_Class ("BoneMap", Godot.BoneMap.BoneMap'Tag, Make'Access);
   end Register;

begin
   Register;
end Godot.BoneMap;
