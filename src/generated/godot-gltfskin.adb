--  GENERATED from extension_api.json by tools/generate.py. DO NOT EDIT.
--  Regenerate with: make generate

with Godot.Runtime;
with Godot.Skin;
with Godot.Virtuals;
with Interfaces;
with System;
with Ada.Unchecked_Deallocation;
with System.Address_To_Access_Conversions;
with Godot.Registry;
with Godot.Virtuals.Resource;

package body Godot.GLTFSkin is

   pragma Warnings (Off, "use clause for type*");
   use type Interfaces.Integer_64;
   use type Interfaces.Unsigned_8;
   pragma Warnings (On, "use clause for type*");

   function Make (Handle : System.Address; Counted : Boolean) return Godot.Wrapper'Class is
   begin
      return Result : Godot.GLTFSkin.GLTFSkin do
         Godot.Wrapper (Result).Handle := Handle;
         Godot.Wrapper (Result).Counted := Counted;
      end return;
   end Make;

   function Create return GLTFSkin'Class is
   begin
      return GLTFSkin'Class (Runtime.Construct_Object ("GLTFSkin", GLTFSkin'Tag, Counted => True));
   end Create;

   Get_Skin_Root_Bind : Runtime.Method_Cache;

   function Get_Skin_Root (Self : Godot.GLTFSkin.GLTFSkin) return Integer is
      Result : aliased Interfaces.Integer_64 := 0;
   begin
      Runtime.Call (Get_Skin_Root_Bind, "GLTFSkin", "get_skin_root", 2455072627, Godot.Handle (Self),
         Runtime.NO_ARGUMENTS, Result'Address);
      return Integer (Result);
   end Get_Skin_Root;

   Set_Skin_Root_Bind : Runtime.Method_Cache;

   procedure Set_Skin_Root (Self : Godot.GLTFSkin.GLTFSkin; Skin_Root : Integer) is
      Skin_Root_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Skin_Root);
   begin
      Runtime.Call (Set_Skin_Root_Bind, "GLTFSkin", "set_skin_root", 1286410249, Godot.Handle (Self),
         [Skin_Root_Argument'Address], System.Null_Address);
   end Set_Skin_Root;

   Get_Joints_Original_Bind : Runtime.Method_Cache;

   function Get_Joints_Original (Self : Godot.GLTFSkin.GLTFSkin) return Godot.PackedInt32Array is
      Result : aliased Godot.PackedInt32Array;
   begin
      Runtime.Call (Get_Joints_Original_Bind, "GLTFSkin", "get_joints_original", 969006518, Godot.Handle (Self),
         Runtime.NO_ARGUMENTS, Result.Value.Native'Address);
      return Result;
   end Get_Joints_Original;

   Set_Joints_Original_Bind : Runtime.Method_Cache;

   procedure Set_Joints_Original (Self : Godot.GLTFSkin.GLTFSkin; Joints_Original : Godot.PackedInt32Array) is
   begin
      Runtime.Call (Set_Joints_Original_Bind, "GLTFSkin", "set_joints_original", 3614634198, Godot.Handle (Self),
         [Joints_Original.Value.Native'Address], System.Null_Address);
   end Set_Joints_Original;

   Get_Inverse_Binds_Bind : Runtime.Method_Cache;

   function Get_Inverse_Binds (Self : Godot.GLTFSkin.GLTFSkin) return Godot.GArray is
      Result : aliased Godot.GArray;
   begin
      Runtime.Call (Get_Inverse_Binds_Bind, "GLTFSkin", "get_inverse_binds", 2915620761, Godot.Handle (Self),
         Runtime.NO_ARGUMENTS, Result.Value.Native'Address);
      return Result;
   end Get_Inverse_Binds;

   Set_Inverse_Binds_Bind : Runtime.Method_Cache;

   procedure Set_Inverse_Binds (Self : Godot.GLTFSkin.GLTFSkin; Inverse_Binds : Godot.GArray) is
   begin
      Runtime.Call (Set_Inverse_Binds_Bind, "GLTFSkin", "set_inverse_binds", 381264803, Godot.Handle (Self),
         [Inverse_Binds.Value.Native'Address], System.Null_Address);
   end Set_Inverse_Binds;

   Get_Joints_Bind : Runtime.Method_Cache;

   function Get_Joints (Self : Godot.GLTFSkin.GLTFSkin) return Godot.PackedInt32Array is
      Result : aliased Godot.PackedInt32Array;
   begin
      Runtime.Call (Get_Joints_Bind, "GLTFSkin", "get_joints", 969006518, Godot.Handle (Self), Runtime.NO_ARGUMENTS,
         Result.Value.Native'Address);
      return Result;
   end Get_Joints;

   Set_Joints_Bind : Runtime.Method_Cache;

   procedure Set_Joints (Self : Godot.GLTFSkin.GLTFSkin; Joints : Godot.PackedInt32Array) is
   begin
      Runtime.Call (Set_Joints_Bind, "GLTFSkin", "set_joints", 3614634198, Godot.Handle (Self),
         [Joints.Value.Native'Address], System.Null_Address);
   end Set_Joints;

   Get_Non_Joints_Bind : Runtime.Method_Cache;

   function Get_Non_Joints (Self : Godot.GLTFSkin.GLTFSkin) return Godot.PackedInt32Array is
      Result : aliased Godot.PackedInt32Array;
   begin
      Runtime.Call (Get_Non_Joints_Bind, "GLTFSkin", "get_non_joints", 969006518, Godot.Handle (Self),
         Runtime.NO_ARGUMENTS, Result.Value.Native'Address);
      return Result;
   end Get_Non_Joints;

   Set_Non_Joints_Bind : Runtime.Method_Cache;

   procedure Set_Non_Joints (Self : Godot.GLTFSkin.GLTFSkin; Non_Joints : Godot.PackedInt32Array) is
   begin
      Runtime.Call (Set_Non_Joints_Bind, "GLTFSkin", "set_non_joints", 3614634198, Godot.Handle (Self),
         [Non_Joints.Value.Native'Address], System.Null_Address);
   end Set_Non_Joints;

   Get_Roots_Bind : Runtime.Method_Cache;

   function Get_Roots (Self : Godot.GLTFSkin.GLTFSkin) return Godot.PackedInt32Array is
      Result : aliased Godot.PackedInt32Array;
   begin
      Runtime.Call (Get_Roots_Bind, "GLTFSkin", "get_roots", 969006518, Godot.Handle (Self), Runtime.NO_ARGUMENTS,
         Result.Value.Native'Address);
      return Result;
   end Get_Roots;

   Set_Roots_Bind : Runtime.Method_Cache;

   procedure Set_Roots (Self : Godot.GLTFSkin.GLTFSkin; Roots : Godot.PackedInt32Array) is
   begin
      Runtime.Call (Set_Roots_Bind, "GLTFSkin", "set_roots", 3614634198, Godot.Handle (Self),
         [Roots.Value.Native'Address], System.Null_Address);
   end Set_Roots;

   Get_Skeleton_Bind : Runtime.Method_Cache;

   function Get_Skeleton (Self : Godot.GLTFSkin.GLTFSkin) return Integer is
      Result : aliased Interfaces.Integer_64 := 0;
   begin
      Runtime.Call (Get_Skeleton_Bind, "GLTFSkin", "get_skeleton", 2455072627, Godot.Handle (Self),
         Runtime.NO_ARGUMENTS, Result'Address);
      return Integer (Result);
   end Get_Skeleton;

   Set_Skeleton_Bind : Runtime.Method_Cache;

   procedure Set_Skeleton (Self : Godot.GLTFSkin.GLTFSkin; Skeleton : Integer) is
      Skeleton_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Skeleton);
   begin
      Runtime.Call (Set_Skeleton_Bind, "GLTFSkin", "set_skeleton", 1286410249, Godot.Handle (Self),
         [Skeleton_Argument'Address], System.Null_Address);
   end Set_Skeleton;

   Get_Joint_I_To_Bone_I_Bind : Runtime.Method_Cache;

   function Get_Joint_I_To_Bone_I (Self : Godot.GLTFSkin.GLTFSkin) return Godot.Dictionary is
      Result : aliased Godot.Dictionary;
   begin
      Runtime.Call (Get_Joint_I_To_Bone_I_Bind, "GLTFSkin", "get_joint_i_to_bone_i", 2382534195, Godot.Handle (Self),
         Runtime.NO_ARGUMENTS, Result.Value.Native'Address);
      return Result;
   end Get_Joint_I_To_Bone_I;

   Set_Joint_I_To_Bone_I_Bind : Runtime.Method_Cache;

   procedure Set_Joint_I_To_Bone_I (Self : Godot.GLTFSkin.GLTFSkin; Joint_I_To_Bone_I : Godot.Dictionary) is
   begin
      Runtime.Call (Set_Joint_I_To_Bone_I_Bind, "GLTFSkin", "set_joint_i_to_bone_i", 4155329257, Godot.Handle (Self),
         [Joint_I_To_Bone_I.Value.Native'Address], System.Null_Address);
   end Set_Joint_I_To_Bone_I;

   Get_Joint_I_To_Name_Bind : Runtime.Method_Cache;

   function Get_Joint_I_To_Name (Self : Godot.GLTFSkin.GLTFSkin) return Godot.Dictionary is
      Result : aliased Godot.Dictionary;
   begin
      Runtime.Call (Get_Joint_I_To_Name_Bind, "GLTFSkin", "get_joint_i_to_name", 2382534195, Godot.Handle (Self),
         Runtime.NO_ARGUMENTS, Result.Value.Native'Address);
      return Result;
   end Get_Joint_I_To_Name;

   Set_Joint_I_To_Name_Bind : Runtime.Method_Cache;

   procedure Set_Joint_I_To_Name (Self : Godot.GLTFSkin.GLTFSkin; Joint_I_To_Name : Godot.Dictionary) is
   begin
      Runtime.Call (Set_Joint_I_To_Name_Bind, "GLTFSkin", "set_joint_i_to_name", 4155329257, Godot.Handle (Self),
         [Joint_I_To_Name.Value.Native'Address], System.Null_Address);
   end Set_Joint_I_To_Name;

   Get_Godot_Skin_Bind : Runtime.Method_Cache;

   function Get_Godot_Skin (Self : Godot.GLTFSkin.GLTFSkin) return Godot.Skin.Skin'Class is
      Result : aliased System.Address := System.Null_Address;
   begin
      Runtime.Call (Get_Godot_Skin_Bind, "GLTFSkin", "get_godot_skin", 1032037385, Godot.Handle (Self),
         Runtime.NO_ARGUMENTS, Result'Address);
      return Godot.Skin.Skin'Class (Runtime.Wrap (Result, Godot.Skin.Skin'Tag, Counted => True, Owned => True));
   end Get_Godot_Skin;

   Set_Godot_Skin_Bind : Runtime.Method_Cache;

   procedure Set_Godot_Skin (Self : Godot.GLTFSkin.GLTFSkin; Godot_Skin : Godot.Skin.Skin'Class) is
      Godot_Skin_Argument : aliased constant System.Address := Godot.Handle (Godot_Skin);
   begin
      Runtime.Call (Set_Godot_Skin_Bind, "GLTFSkin", "set_godot_skin", 3971435618, Godot.Handle (Self),
         [Godot_Skin_Argument'Address], System.Null_Address);
   end Set_Godot_Skin;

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
         Class := Registry.New_Class (Name, "GLTFSkin", New_Instance'Unrestricted_Access,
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
      Runtime.Register_Class ("GLTFSkin", Godot.GLTFSkin.GLTFSkin'Tag, Make'Access);
   end Register;

begin
   Register;
end Godot.GLTFSkin;
