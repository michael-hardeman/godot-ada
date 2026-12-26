--  GENERATED from extension_api.json by tools/generate.py. DO NOT EDIT.
--  Regenerate with: make generate

with Godot.BoneAttachment3D;
with Godot.Runtime;
with Godot.Skeleton3D;
with Godot.Virtuals;
with Interfaces;
with System;
with Godot.Virtuals.Resource;

package body Godot.GLTFSkeleton is

   pragma Warnings (Off, "use clause for type*");
   use type Interfaces.Integer_64;
   use type Interfaces.Unsigned_8;
   pragma Warnings (On, "use clause for type*");

   function Make (Handle : System.Address; Counted : Boolean) return Godot.Wrapper'Class is
   begin
      return Result : Godot.GLTFSkeleton.GLTFSkeleton do
         Godot.Wrapper (Result).Handle := Handle;
         Godot.Wrapper (Result).Counted := Counted;
      end return;
   end Make;

   function Create return GLTFSkeleton'Class is
   begin
      return GLTFSkeleton'Class (Runtime.Construct_Object ("GLTFSkeleton", GLTFSkeleton'Tag));
   end Create;

   Get_Joints_Bind : Runtime.Method_Cache;

   function Get_Joints (Self : Godot.GLTFSkeleton.GLTFSkeleton) return Godot.PackedInt32Array is
      Result : aliased Godot.PackedInt32Array;
   begin
      Runtime.Call (Get_Joints_Bind, "GLTFSkeleton", "get_joints", 969006518, Runtime.Not_Null (Godot.Handle (Self)),
         Runtime.NO_ARGUMENTS, Result.Value.Native'Address);
      return Result;
   end Get_Joints;

   Set_Joints_Bind : Runtime.Method_Cache;

   procedure Set_Joints (Self : Godot.GLTFSkeleton.GLTFSkeleton; Joints : Godot.PackedInt32Array) is
   begin
      Runtime.Call (Set_Joints_Bind, "GLTFSkeleton", "set_joints", 3614634198, Runtime.Not_Null (Godot.Handle (Self)),
         [Joints.Value.Native'Address], System.Null_Address);
   end Set_Joints;

   Get_Roots_Bind : Runtime.Method_Cache;

   function Get_Roots (Self : Godot.GLTFSkeleton.GLTFSkeleton) return Godot.PackedInt32Array is
      Result : aliased Godot.PackedInt32Array;
   begin
      Runtime.Call (Get_Roots_Bind, "GLTFSkeleton", "get_roots", 969006518, Runtime.Not_Null (Godot.Handle (Self)),
         Runtime.NO_ARGUMENTS, Result.Value.Native'Address);
      return Result;
   end Get_Roots;

   Set_Roots_Bind : Runtime.Method_Cache;

   procedure Set_Roots (Self : Godot.GLTFSkeleton.GLTFSkeleton; Roots : Godot.PackedInt32Array) is
   begin
      Runtime.Call (Set_Roots_Bind, "GLTFSkeleton", "set_roots", 3614634198, Runtime.Not_Null (Godot.Handle (Self)),
         [Roots.Value.Native'Address], System.Null_Address);
   end Set_Roots;

   Get_Godot_Skeleton_Bind : Runtime.Method_Cache;

   function Get_Godot_Skeleton (Self : Godot.GLTFSkeleton.GLTFSkeleton) return Godot.Skeleton3D.Skeleton3D'Class is
      Result : aliased System.Address := System.Null_Address;
   begin
      Runtime.Call (Get_Godot_Skeleton_Bind, "GLTFSkeleton", "get_godot_skeleton", 1814733083,
         Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, Result'Address);
      return Godot.Skeleton3D.Skeleton3D'Class (Runtime.Wrap (Result, Godot.Skeleton3D.Skeleton3D'Tag, Owned => False));
   end Get_Godot_Skeleton;

   Get_Unique_Names_Bind : Runtime.Method_Cache;

   function Get_Unique_Names (Self : Godot.GLTFSkeleton.GLTFSkeleton) return Godot.GArray is
      Result : aliased Godot.GArray;
   begin
      Runtime.Call (Get_Unique_Names_Bind, "GLTFSkeleton", "get_unique_names", 2915620761,
         Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, Result.Value.Native'Address);
      return Result;
   end Get_Unique_Names;

   Set_Unique_Names_Bind : Runtime.Method_Cache;

   procedure Set_Unique_Names (Self : Godot.GLTFSkeleton.GLTFSkeleton; Unique_Names : Godot.GArray) is
   begin
      Runtime.Call (Set_Unique_Names_Bind, "GLTFSkeleton", "set_unique_names", 381264803,
         Runtime.Not_Null (Godot.Handle (Self)), [Unique_Names.Value.Native'Address], System.Null_Address);
   end Set_Unique_Names;

   Get_Godot_Bone_Node_Bind : Runtime.Method_Cache;

   function Get_Godot_Bone_Node (Self : Godot.GLTFSkeleton.GLTFSkeleton) return Godot.Dictionary is
      Result : aliased Godot.Dictionary;
   begin
      Runtime.Call (Get_Godot_Bone_Node_Bind, "GLTFSkeleton", "get_godot_bone_node", 2382534195,
         Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, Result.Value.Native'Address);
      return Result;
   end Get_Godot_Bone_Node;

   Set_Godot_Bone_Node_Bind : Runtime.Method_Cache;

   procedure Set_Godot_Bone_Node (Self : Godot.GLTFSkeleton.GLTFSkeleton; Godot_Bone_Node : Godot.Dictionary) is
   begin
      Runtime.Call (Set_Godot_Bone_Node_Bind, "GLTFSkeleton", "set_godot_bone_node", 4155329257,
         Runtime.Not_Null (Godot.Handle (Self)), [Godot_Bone_Node.Value.Native'Address], System.Null_Address);
   end Set_Godot_Bone_Node;

   Get_Bone_Attachment_Count_Bind : Runtime.Method_Cache;

   function Get_Bone_Attachment_Count (Self : Godot.GLTFSkeleton.GLTFSkeleton) return Integer is
      Result : aliased Interfaces.Integer_64 := 0;
   begin
      Runtime.Call (Get_Bone_Attachment_Count_Bind, "GLTFSkeleton", "get_bone_attachment_count", 2455072627,
         Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, Result'Address);
      return Integer (Result);
   end Get_Bone_Attachment_Count;

   Get_Bone_Attachment_Bind : Runtime.Method_Cache;

   function Get_Bone_Attachment
     (Self : Godot.GLTFSkeleton.GLTFSkeleton;
      Idx  : Integer) return Godot.BoneAttachment3D.BoneAttachment3D'Class is
      Idx_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Idx);
      Result : aliased System.Address := System.Null_Address;
   begin
      Runtime.Call (Get_Bone_Attachment_Bind, "GLTFSkeleton", "get_bone_attachment", 945440495,
         Runtime.Not_Null (Godot.Handle (Self)), [Idx_Argument'Address], Result'Address);
      return Godot.BoneAttachment3D.BoneAttachment3D'Class (Runtime.Wrap (Result,
         Godot.BoneAttachment3D.BoneAttachment3D'Tag, Owned => False));
   end Get_Bone_Attachment;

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
      Runtime.Register_Class ("GLTFSkeleton", Godot.GLTFSkeleton.GLTFSkeleton'Tag, Make'Access, Counted => True);
   end Register;

begin
   Register;
end Godot.GLTFSkeleton;
