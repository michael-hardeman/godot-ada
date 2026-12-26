--  GENERATED from extension_api.json by tools/generate.py. DO NOT EDIT.
--  Regenerate with: make generate

with Godot.ImporterMesh;
with Godot.Runtime;
with Godot.Virtuals;
with Interfaces;
with System;
with Godot.Virtuals.Resource;

package body Godot.GLTFMesh is

   pragma Warnings (Off, "use clause for type*");
   use type Interfaces.Integer_64;
   use type Interfaces.Unsigned_8;
   pragma Warnings (On, "use clause for type*");

   function Make (Handle : System.Address; Counted : Boolean) return Godot.Wrapper'Class is
   begin
      return Result : Godot.GLTFMesh.GLTFMesh do
         Godot.Wrapper (Result).Handle := Handle;
         Godot.Wrapper (Result).Counted := Counted;
      end return;
   end Make;

   function Create return GLTFMesh'Class is
   begin
      return GLTFMesh'Class (Runtime.Construct_Object ("GLTFMesh", GLTFMesh'Tag));
   end Create;

   Get_Original_Name_Bind : Runtime.Method_Cache;

   function Get_Original_Name (Self : Godot.GLTFMesh.GLTFMesh) return Godot.GString is
      Result : aliased Godot.GString;
   begin
      Runtime.Call (Get_Original_Name_Bind, "GLTFMesh", "get_original_name", 2841200299,
         Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, Result.Value.Native'Address);
      return Result;
   end Get_Original_Name;

   Set_Original_Name_Bind : Runtime.Method_Cache;

   procedure Set_Original_Name (Self : Godot.GLTFMesh.GLTFMesh; Original_Name : Godot.GString) is
   begin
      Runtime.Call (Set_Original_Name_Bind, "GLTFMesh", "set_original_name", 83702148,
         Runtime.Not_Null (Godot.Handle (Self)), [Original_Name.Value.Native'Address], System.Null_Address);
   end Set_Original_Name;

   Get_Mesh_Bind : Runtime.Method_Cache;

   function Get_Mesh (Self : Godot.GLTFMesh.GLTFMesh) return Godot.ImporterMesh.ImporterMesh'Class is
      Result : aliased System.Address := System.Null_Address;
   begin
      Runtime.Call (Get_Mesh_Bind, "GLTFMesh", "get_mesh", 3754628756, Runtime.Not_Null (Godot.Handle (Self)),
         Runtime.NO_ARGUMENTS, Result'Address);
      return Godot.ImporterMesh.ImporterMesh'Class (Runtime.Wrap (Result, Godot.ImporterMesh.ImporterMesh'Tag,
         Owned => True));
   end Get_Mesh;

   Set_Mesh_Bind : Runtime.Method_Cache;

   procedure Set_Mesh (Self : Godot.GLTFMesh.GLTFMesh; Mesh : Godot.ImporterMesh.ImporterMesh'Class) is
      Mesh_Argument : aliased constant System.Address := Godot.Handle (Mesh);
   begin
      Runtime.Call (Set_Mesh_Bind, "GLTFMesh", "set_mesh", 2255166972, Runtime.Not_Null (Godot.Handle (Self)),
         [Mesh_Argument'Address], System.Null_Address);
   end Set_Mesh;

   Get_Blend_Weights_Bind : Runtime.Method_Cache;

   function Get_Blend_Weights (Self : Godot.GLTFMesh.GLTFMesh) return Godot.PackedFloat32Array is
      Result : aliased Godot.PackedFloat32Array;
   begin
      Runtime.Call (Get_Blend_Weights_Bind, "GLTFMesh", "get_blend_weights", 2445143706,
         Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, Result.Value.Native'Address);
      return Result;
   end Get_Blend_Weights;

   Set_Blend_Weights_Bind : Runtime.Method_Cache;

   procedure Set_Blend_Weights (Self : Godot.GLTFMesh.GLTFMesh; Blend_Weights : Godot.PackedFloat32Array) is
   begin
      Runtime.Call (Set_Blend_Weights_Bind, "GLTFMesh", "set_blend_weights", 2899603908,
         Runtime.Not_Null (Godot.Handle (Self)), [Blend_Weights.Value.Native'Address], System.Null_Address);
   end Set_Blend_Weights;

   Get_Instance_Materials_Bind : Runtime.Method_Cache;

   function Get_Instance_Materials (Self : Godot.GLTFMesh.GLTFMesh) return Godot.GArray is
      Result : aliased Godot.GArray;
   begin
      Runtime.Call (Get_Instance_Materials_Bind, "GLTFMesh", "get_instance_materials", 2915620761,
         Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, Result.Value.Native'Address);
      return Result;
   end Get_Instance_Materials;

   Set_Instance_Materials_Bind : Runtime.Method_Cache;

   procedure Set_Instance_Materials (Self : Godot.GLTFMesh.GLTFMesh; Instance_Materials : Godot.GArray) is
   begin
      Runtime.Call (Set_Instance_Materials_Bind, "GLTFMesh", "set_instance_materials", 381264803,
         Runtime.Not_Null (Godot.Handle (Self)), [Instance_Materials.Value.Native'Address], System.Null_Address);
   end Set_Instance_Materials;

   Get_Additional_Data_Bind : Runtime.Method_Cache;

   function Get_Additional_Data
     (Self           : Godot.GLTFMesh.GLTFMesh;
      Extension_Name : Godot.StringName) return Godot.Variant is
      Result : aliased Godot.Variant;
   begin
      Runtime.Call (Get_Additional_Data_Bind, "GLTFMesh", "get_additional_data", 2138907829,
         Runtime.Not_Null (Godot.Handle (Self)), [Extension_Name.Value.Native'Address], Result.Value.Native'Address);
      return Result;
   end Get_Additional_Data;

   Set_Additional_Data_Bind : Runtime.Method_Cache;

   procedure Set_Additional_Data
     (Self            : Godot.GLTFMesh.GLTFMesh;
      Extension_Name  : Godot.StringName;
      Additional_Data : Godot.Variant) is
   begin
      Runtime.Call (Set_Additional_Data_Bind, "GLTFMesh", "set_additional_data", 3776071444,
         Runtime.Not_Null (Godot.Handle (Self)), [Extension_Name.Value.Native'Address,
         Additional_Data.Value.Native'Address], System.Null_Address);
   end Set_Additional_Data;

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
      Runtime.Register_Class ("GLTFMesh", Godot.GLTFMesh.GLTFMesh'Tag, Make'Access, Counted => True);
   end Register;

begin
   Register;
end Godot.GLTFMesh;
