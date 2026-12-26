--  GENERATED from extension_api.json by tools/generate.py. DO NOT EDIT.
--  Regenerate with: make generate

with Godot.GLTFState;
with Godot.Runtime;
with Godot.Virtuals;
with Interfaces;
with System;
with Godot.Virtuals.Resource;

package body Godot.GLTFNode is

   pragma Warnings (Off, "use clause for type*");
   use type Interfaces.Integer_64;
   use type Interfaces.Unsigned_8;
   pragma Warnings (On, "use clause for type*");

   function Make (Handle : System.Address; Counted : Boolean) return Godot.Wrapper'Class is
   begin
      return Result : Godot.GLTFNode.GLTFNode do
         Godot.Wrapper (Result).Handle := Handle;
         Godot.Wrapper (Result).Counted := Counted;
      end return;
   end Make;

   function Create return GLTFNode'Class is
   begin
      return GLTFNode'Class (Runtime.Construct_Object ("GLTFNode", GLTFNode'Tag));
   end Create;

   Get_Original_Name_Bind : Runtime.Method_Cache;

   function Get_Original_Name (Self : Godot.GLTFNode.GLTFNode) return Godot.GString is
      Result : aliased Godot.GString;
   begin
      Runtime.Call (Get_Original_Name_Bind, "GLTFNode", "get_original_name", 2841200299,
         Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, Result.Value.Native'Address);
      return Result;
   end Get_Original_Name;

   Set_Original_Name_Bind : Runtime.Method_Cache;

   procedure Set_Original_Name (Self : Godot.GLTFNode.GLTFNode; Original_Name : Godot.GString) is
   begin
      Runtime.Call (Set_Original_Name_Bind, "GLTFNode", "set_original_name", 83702148,
         Runtime.Not_Null (Godot.Handle (Self)), [Original_Name.Value.Native'Address], System.Null_Address);
   end Set_Original_Name;

   Get_Parent_Bind : Runtime.Method_Cache;

   function Get_Parent (Self : Godot.GLTFNode.GLTFNode) return Integer is
      Result : aliased Interfaces.Integer_64 := 0;
   begin
      Runtime.Call (Get_Parent_Bind, "GLTFNode", "get_parent", 2455072627, Runtime.Not_Null (Godot.Handle (Self)),
         Runtime.NO_ARGUMENTS, Result'Address);
      return Integer (Result);
   end Get_Parent;

   Set_Parent_Bind : Runtime.Method_Cache;

   procedure Set_Parent (Self : Godot.GLTFNode.GLTFNode; Parent : Integer) is
      Parent_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Parent);
   begin
      Runtime.Call (Set_Parent_Bind, "GLTFNode", "set_parent", 1286410249, Runtime.Not_Null (Godot.Handle (Self)),
         [Parent_Argument'Address], System.Null_Address);
   end Set_Parent;

   Get_Height_Bind : Runtime.Method_Cache;

   function Get_Height (Self : Godot.GLTFNode.GLTFNode) return Integer is
      Result : aliased Interfaces.Integer_64 := 0;
   begin
      Runtime.Call (Get_Height_Bind, "GLTFNode", "get_height", 2455072627, Runtime.Not_Null (Godot.Handle (Self)),
         Runtime.NO_ARGUMENTS, Result'Address);
      return Integer (Result);
   end Get_Height;

   Set_Height_Bind : Runtime.Method_Cache;

   procedure Set_Height (Self : Godot.GLTFNode.GLTFNode; Height : Integer) is
      Height_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Height);
   begin
      Runtime.Call (Set_Height_Bind, "GLTFNode", "set_height", 1286410249, Runtime.Not_Null (Godot.Handle (Self)),
         [Height_Argument'Address], System.Null_Address);
   end Set_Height;

   Get_Xform_Bind : Runtime.Method_Cache;

   function Get_Xform (Self : Godot.GLTFNode.GLTFNode) return Godot.Transform3D is
      Result : aliased Godot.Transform3D;
   begin
      Runtime.Call (Get_Xform_Bind, "GLTFNode", "get_xform", 4183770049, Runtime.Not_Null (Godot.Handle (Self)),
         Runtime.NO_ARGUMENTS, Result'Address);
      return Result;
   end Get_Xform;

   Set_Xform_Bind : Runtime.Method_Cache;

   procedure Set_Xform (Self : Godot.GLTFNode.GLTFNode; Xform : Godot.Transform3D) is
      Xform_Argument : aliased constant Godot.Transform3D := Xform;
   begin
      Runtime.Call (Set_Xform_Bind, "GLTFNode", "set_xform", 2952846383, Runtime.Not_Null (Godot.Handle (Self)),
         [Xform_Argument'Address], System.Null_Address);
   end Set_Xform;

   Get_Mesh_Bind : Runtime.Method_Cache;

   function Get_Mesh (Self : Godot.GLTFNode.GLTFNode) return Integer is
      Result : aliased Interfaces.Integer_64 := 0;
   begin
      Runtime.Call (Get_Mesh_Bind, "GLTFNode", "get_mesh", 2455072627, Runtime.Not_Null (Godot.Handle (Self)),
         Runtime.NO_ARGUMENTS, Result'Address);
      return Integer (Result);
   end Get_Mesh;

   Set_Mesh_Bind : Runtime.Method_Cache;

   procedure Set_Mesh (Self : Godot.GLTFNode.GLTFNode; Mesh : Integer) is
      Mesh_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Mesh);
   begin
      Runtime.Call (Set_Mesh_Bind, "GLTFNode", "set_mesh", 1286410249, Runtime.Not_Null (Godot.Handle (Self)),
         [Mesh_Argument'Address], System.Null_Address);
   end Set_Mesh;

   Get_Camera_Bind : Runtime.Method_Cache;

   function Get_Camera (Self : Godot.GLTFNode.GLTFNode) return Integer is
      Result : aliased Interfaces.Integer_64 := 0;
   begin
      Runtime.Call (Get_Camera_Bind, "GLTFNode", "get_camera", 2455072627, Runtime.Not_Null (Godot.Handle (Self)),
         Runtime.NO_ARGUMENTS, Result'Address);
      return Integer (Result);
   end Get_Camera;

   Set_Camera_Bind : Runtime.Method_Cache;

   procedure Set_Camera (Self : Godot.GLTFNode.GLTFNode; Camera : Integer) is
      Camera_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Camera);
   begin
      Runtime.Call (Set_Camera_Bind, "GLTFNode", "set_camera", 1286410249, Runtime.Not_Null (Godot.Handle (Self)),
         [Camera_Argument'Address], System.Null_Address);
   end Set_Camera;

   Get_Skin_Bind : Runtime.Method_Cache;

   function Get_Skin (Self : Godot.GLTFNode.GLTFNode) return Integer is
      Result : aliased Interfaces.Integer_64 := 0;
   begin
      Runtime.Call (Get_Skin_Bind, "GLTFNode", "get_skin", 2455072627, Runtime.Not_Null (Godot.Handle (Self)),
         Runtime.NO_ARGUMENTS, Result'Address);
      return Integer (Result);
   end Get_Skin;

   Set_Skin_Bind : Runtime.Method_Cache;

   procedure Set_Skin (Self : Godot.GLTFNode.GLTFNode; Skin : Integer) is
      Skin_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Skin);
   begin
      Runtime.Call (Set_Skin_Bind, "GLTFNode", "set_skin", 1286410249, Runtime.Not_Null (Godot.Handle (Self)),
         [Skin_Argument'Address], System.Null_Address);
   end Set_Skin;

   Get_Skeleton_Bind : Runtime.Method_Cache;

   function Get_Skeleton (Self : Godot.GLTFNode.GLTFNode) return Integer is
      Result : aliased Interfaces.Integer_64 := 0;
   begin
      Runtime.Call (Get_Skeleton_Bind, "GLTFNode", "get_skeleton", 2455072627, Runtime.Not_Null (Godot.Handle (Self)),
         Runtime.NO_ARGUMENTS, Result'Address);
      return Integer (Result);
   end Get_Skeleton;

   Set_Skeleton_Bind : Runtime.Method_Cache;

   procedure Set_Skeleton (Self : Godot.GLTFNode.GLTFNode; Skeleton : Integer) is
      Skeleton_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Skeleton);
   begin
      Runtime.Call (Set_Skeleton_Bind, "GLTFNode", "set_skeleton", 1286410249, Runtime.Not_Null (Godot.Handle (Self)),
         [Skeleton_Argument'Address], System.Null_Address);
   end Set_Skeleton;

   Get_Position_Bind : Runtime.Method_Cache;

   function Get_Position (Self : Godot.GLTFNode.GLTFNode) return Godot.Vector3 is
      Result : aliased Godot.Vector3;
   begin
      Runtime.Call (Get_Position_Bind, "GLTFNode", "get_position", 3783033775, Runtime.Not_Null (Godot.Handle (Self)),
         Runtime.NO_ARGUMENTS, Result'Address);
      return Result;
   end Get_Position;

   Set_Position_Bind : Runtime.Method_Cache;

   procedure Set_Position (Self : Godot.GLTFNode.GLTFNode; Position : Godot.Vector3) is
      Position_Argument : aliased constant Godot.Vector3 := Position;
   begin
      Runtime.Call (Set_Position_Bind, "GLTFNode", "set_position", 3460891852, Runtime.Not_Null (Godot.Handle (Self)),
         [Position_Argument'Address], System.Null_Address);
   end Set_Position;

   Get_Rotation_Bind : Runtime.Method_Cache;

   function Get_Rotation (Self : Godot.GLTFNode.GLTFNode) return Godot.Quaternion is
      Result : aliased Godot.Quaternion;
   begin
      Runtime.Call (Get_Rotation_Bind, "GLTFNode", "get_rotation", 2916281908, Runtime.Not_Null (Godot.Handle (Self)),
         Runtime.NO_ARGUMENTS, Result'Address);
      return Result;
   end Get_Rotation;

   Set_Rotation_Bind : Runtime.Method_Cache;

   procedure Set_Rotation (Self : Godot.GLTFNode.GLTFNode; Rotation : Godot.Quaternion) is
      Rotation_Argument : aliased constant Godot.Quaternion := Rotation;
   begin
      Runtime.Call (Set_Rotation_Bind, "GLTFNode", "set_rotation", 1727505552, Runtime.Not_Null (Godot.Handle (Self)),
         [Rotation_Argument'Address], System.Null_Address);
   end Set_Rotation;

   Get_Scale_Bind : Runtime.Method_Cache;

   function Get_Scale (Self : Godot.GLTFNode.GLTFNode) return Godot.Vector3 is
      Result : aliased Godot.Vector3;
   begin
      Runtime.Call (Get_Scale_Bind, "GLTFNode", "get_scale", 3783033775, Runtime.Not_Null (Godot.Handle (Self)),
         Runtime.NO_ARGUMENTS, Result'Address);
      return Result;
   end Get_Scale;

   Set_Scale_Bind : Runtime.Method_Cache;

   procedure Set_Scale (Self : Godot.GLTFNode.GLTFNode; Scale : Godot.Vector3) is
      Scale_Argument : aliased constant Godot.Vector3 := Scale;
   begin
      Runtime.Call (Set_Scale_Bind, "GLTFNode", "set_scale", 3460891852, Runtime.Not_Null (Godot.Handle (Self)),
         [Scale_Argument'Address], System.Null_Address);
   end Set_Scale;

   Get_Children_Bind : Runtime.Method_Cache;

   function Get_Children (Self : Godot.GLTFNode.GLTFNode) return Godot.PackedInt32Array is
      Result : aliased Godot.PackedInt32Array;
   begin
      Runtime.Call (Get_Children_Bind, "GLTFNode", "get_children", 969006518, Runtime.Not_Null (Godot.Handle (Self)),
         Runtime.NO_ARGUMENTS, Result.Value.Native'Address);
      return Result;
   end Get_Children;

   Set_Children_Bind : Runtime.Method_Cache;

   procedure Set_Children (Self : Godot.GLTFNode.GLTFNode; Children : Godot.PackedInt32Array) is
   begin
      Runtime.Call (Set_Children_Bind, "GLTFNode", "set_children", 3614634198, Runtime.Not_Null (Godot.Handle (Self)),
         [Children.Value.Native'Address], System.Null_Address);
   end Set_Children;

   Append_Child_Index_Bind : Runtime.Method_Cache;

   procedure Append_Child_Index (Self : Godot.GLTFNode.GLTFNode; Child_Index : Integer) is
      Child_Index_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Child_Index);
   begin
      Runtime.Call (Append_Child_Index_Bind, "GLTFNode", "append_child_index", 1286410249,
         Runtime.Not_Null (Godot.Handle (Self)), [Child_Index_Argument'Address], System.Null_Address);
   end Append_Child_Index;

   Get_Light_Bind : Runtime.Method_Cache;

   function Get_Light (Self : Godot.GLTFNode.GLTFNode) return Integer is
      Result : aliased Interfaces.Integer_64 := 0;
   begin
      Runtime.Call (Get_Light_Bind, "GLTFNode", "get_light", 2455072627, Runtime.Not_Null (Godot.Handle (Self)),
         Runtime.NO_ARGUMENTS, Result'Address);
      return Integer (Result);
   end Get_Light;

   Set_Light_Bind : Runtime.Method_Cache;

   procedure Set_Light (Self : Godot.GLTFNode.GLTFNode; Light : Integer) is
      Light_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Light);
   begin
      Runtime.Call (Set_Light_Bind, "GLTFNode", "set_light", 1286410249, Runtime.Not_Null (Godot.Handle (Self)),
         [Light_Argument'Address], System.Null_Address);
   end Set_Light;

   Get_Visible_Bind : Runtime.Method_Cache;

   function Get_Visible (Self : Godot.GLTFNode.GLTFNode) return Boolean is
      Result : aliased Interfaces.Unsigned_8 := 0;
   begin
      Runtime.Call (Get_Visible_Bind, "GLTFNode", "get_visible", 2240911060, Runtime.Not_Null (Godot.Handle (Self)),
         Runtime.NO_ARGUMENTS, Result'Address);
      return Result /= 0;
   end Get_Visible;

   Set_Visible_Bind : Runtime.Method_Cache;

   procedure Set_Visible (Self : Godot.GLTFNode.GLTFNode; Visible : Boolean) is
      Visible_Argument : aliased constant Interfaces.Unsigned_8 := Boolean'Pos (Visible);
   begin
      Runtime.Call (Set_Visible_Bind, "GLTFNode", "set_visible", 2586408642, Runtime.Not_Null (Godot.Handle (Self)),
         [Visible_Argument'Address], System.Null_Address);
   end Set_Visible;

   Get_Additional_Data_Bind : Runtime.Method_Cache;

   function Get_Additional_Data
     (Self           : Godot.GLTFNode.GLTFNode;
      Extension_Name : Godot.StringName) return Godot.Variant is
      Result : aliased Godot.Variant;
   begin
      Runtime.Call (Get_Additional_Data_Bind, "GLTFNode", "get_additional_data", 2138907829,
         Runtime.Not_Null (Godot.Handle (Self)), [Extension_Name.Value.Native'Address], Result.Value.Native'Address);
      return Result;
   end Get_Additional_Data;

   Set_Additional_Data_Bind : Runtime.Method_Cache;

   procedure Set_Additional_Data
     (Self            : Godot.GLTFNode.GLTFNode;
      Extension_Name  : Godot.StringName;
      Additional_Data : Godot.Variant) is
   begin
      Runtime.Call (Set_Additional_Data_Bind, "GLTFNode", "set_additional_data", 3776071444,
         Runtime.Not_Null (Godot.Handle (Self)), [Extension_Name.Value.Native'Address,
         Additional_Data.Value.Native'Address], System.Null_Address);
   end Set_Additional_Data;

   Get_Scene_Node_Path_Bind : Runtime.Method_Cache;

   function Get_Scene_Node_Path
     (Self             : Godot.GLTFNode.GLTFNode;
      Gltf_State       : Godot.GLTFState.GLTFState'Class;
      Handle_Skeletons : Boolean := True) return Godot.NodePath is
      Gltf_State_Argument : aliased constant System.Address := Godot.Handle (Gltf_State);
      Handle_Skeletons_Argument : aliased constant Interfaces.Unsigned_8 := Boolean'Pos (Handle_Skeletons);
      Result : aliased Godot.NodePath;
   begin
      Runtime.Call (Get_Scene_Node_Path_Bind, "GLTFNode", "get_scene_node_path", 573359477,
         Runtime.Not_Null (Godot.Handle (Self)), [Gltf_State_Argument'Address, Handle_Skeletons_Argument'Address],
         Result.Value.Native'Address);
      return Result;
   end Get_Scene_Node_Path;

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
      Runtime.Register_Class ("GLTFNode", Godot.GLTFNode.GLTFNode'Tag, Make'Access, Counted => True);
   end Register;

begin
   Register;
end Godot.GLTFNode;
