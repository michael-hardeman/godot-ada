--  GENERATED from extension_api.json by tools/generate.py. DO NOT EDIT.
--  Regenerate with: make generate

with Godot.Runtime;
with Godot.Virtuals;
with Interfaces;
with System;
with Ada.Unchecked_Deallocation;
with System.Address_To_Access_Conversions;
with Godot.Registry;
with Godot.Virtuals.Resource;

package body Godot.Skin is

   pragma Warnings (Off, "use clause for type*");
   use type Interfaces.Integer_64;
   use type Interfaces.Unsigned_8;
   pragma Warnings (On, "use clause for type*");

   function Make (Handle : System.Address; Counted : Boolean) return Godot.Wrapper'Class is
   begin
      return Result : Godot.Skin.Skin do
         Godot.Wrapper (Result).Handle := Handle;
         Godot.Wrapper (Result).Counted := Counted;
      end return;
   end Make;

   function Create return Skin'Class is
   begin
      return Skin'Class (Runtime.Construct_Object ("Skin", Skin'Tag, Counted => True));
   end Create;

   Set_Bind_Count_Bind : Runtime.Method_Cache;

   procedure Set_Bind_Count (Self : Godot.Skin.Skin; Bind_Count : Integer) is
      Bind_Count_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Bind_Count);
   begin
      Runtime.Call (Set_Bind_Count_Bind, "Skin", "set_bind_count", 1286410249, Godot.Handle (Self),
         [Bind_Count_Argument'Address], System.Null_Address);
   end Set_Bind_Count;

   Get_Bind_Count_Bind : Runtime.Method_Cache;

   function Get_Bind_Count (Self : Godot.Skin.Skin) return Integer is
      Result : aliased Interfaces.Integer_64 := 0;
   begin
      Runtime.Call (Get_Bind_Count_Bind, "Skin", "get_bind_count", 3905245786, Godot.Handle (Self),
         Runtime.NO_ARGUMENTS, Result'Address);
      return Integer (Result);
   end Get_Bind_Count;

   Add_Bind_Bind : Runtime.Method_Cache;

   procedure Add_Bind
     (Self : Godot.Skin.Skin;
      Bone : Integer;
      Pose : Godot.Transform3D) is
      Bone_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Bone);
      Pose_Argument : aliased constant Godot.Transform3D := Pose;
   begin
      Runtime.Call (Add_Bind_Bind, "Skin", "add_bind", 3616898986, Godot.Handle (Self), [Bone_Argument'Address,
         Pose_Argument'Address], System.Null_Address);
   end Add_Bind;

   Add_Named_Bind_Bind : Runtime.Method_Cache;

   procedure Add_Named_Bind
     (Self : Godot.Skin.Skin;
      Name : Godot.GString;
      Pose : Godot.Transform3D) is
      Pose_Argument : aliased constant Godot.Transform3D := Pose;
   begin
      Runtime.Call (Add_Named_Bind_Bind, "Skin", "add_named_bind", 3154712474, Godot.Handle (Self),
         [Name.Value.Native'Address, Pose_Argument'Address], System.Null_Address);
   end Add_Named_Bind;

   Set_Bind_Pose_Bind : Runtime.Method_Cache;

   procedure Set_Bind_Pose
     (Self       : Godot.Skin.Skin;
      Bind_Index : Integer;
      Pose       : Godot.Transform3D) is
      Bind_Index_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Bind_Index);
      Pose_Argument : aliased constant Godot.Transform3D := Pose;
   begin
      Runtime.Call (Set_Bind_Pose_Bind, "Skin", "set_bind_pose", 3616898986, Godot.Handle (Self),
         [Bind_Index_Argument'Address, Pose_Argument'Address], System.Null_Address);
   end Set_Bind_Pose;

   Get_Bind_Pose_Bind : Runtime.Method_Cache;

   function Get_Bind_Pose (Self : Godot.Skin.Skin; Bind_Index : Integer) return Godot.Transform3D is
      Bind_Index_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Bind_Index);
      Result : aliased Godot.Transform3D;
   begin
      Runtime.Call (Get_Bind_Pose_Bind, "Skin", "get_bind_pose", 1965739696, Godot.Handle (Self),
         [Bind_Index_Argument'Address], Result'Address);
      return Result;
   end Get_Bind_Pose;

   Set_Bind_Name_Bind : Runtime.Method_Cache;

   procedure Set_Bind_Name
     (Self       : Godot.Skin.Skin;
      Bind_Index : Integer;
      Name       : Godot.StringName) is
      Bind_Index_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Bind_Index);
   begin
      Runtime.Call (Set_Bind_Name_Bind, "Skin", "set_bind_name", 3780747571, Godot.Handle (Self),
         [Bind_Index_Argument'Address, Name.Value.Native'Address], System.Null_Address);
   end Set_Bind_Name;

   Get_Bind_Name_Bind : Runtime.Method_Cache;

   function Get_Bind_Name (Self : Godot.Skin.Skin; Bind_Index : Integer) return Godot.StringName is
      Bind_Index_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Bind_Index);
      Result : aliased Godot.StringName;
   begin
      Runtime.Call (Get_Bind_Name_Bind, "Skin", "get_bind_name", 659327637, Godot.Handle (Self),
         [Bind_Index_Argument'Address], Result.Value.Native'Address);
      return Result;
   end Get_Bind_Name;

   Set_Bind_Bone_Bind : Runtime.Method_Cache;

   procedure Set_Bind_Bone
     (Self       : Godot.Skin.Skin;
      Bind_Index : Integer;
      Bone       : Integer) is
      Bind_Index_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Bind_Index);
      Bone_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Bone);
   begin
      Runtime.Call (Set_Bind_Bone_Bind, "Skin", "set_bind_bone", 3937882851, Godot.Handle (Self),
         [Bind_Index_Argument'Address, Bone_Argument'Address], System.Null_Address);
   end Set_Bind_Bone;

   Get_Bind_Bone_Bind : Runtime.Method_Cache;

   function Get_Bind_Bone (Self : Godot.Skin.Skin; Bind_Index : Integer) return Integer is
      Bind_Index_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Bind_Index);
      Result : aliased Interfaces.Integer_64 := 0;
   begin
      Runtime.Call (Get_Bind_Bone_Bind, "Skin", "get_bind_bone", 923996154, Godot.Handle (Self),
         [Bind_Index_Argument'Address], Result'Address);
      return Integer (Result);
   end Get_Bind_Bone;

   Clear_Binds_Bind : Runtime.Method_Cache;

   procedure Clear_Binds (Self : Godot.Skin.Skin) is
   begin
      Runtime.Call (Clear_Binds_Bind, "Skin", "clear_binds", 3218959716, Godot.Handle (Self), Runtime.NO_ARGUMENTS,
         System.Null_Address);
   end Clear_Binds;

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
         Class := Registry.New_Class (Name, "Skin", New_Instance'Unrestricted_Access,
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
      Runtime.Register_Class ("Skin", Godot.Skin.Skin'Tag, Make'Access);
   end Register;

begin
   Register;
end Godot.Skin;
