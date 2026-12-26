--  GENERATED from extension_api.json by tools/generate.py. DO NOT EDIT.
--  Regenerate with: make generate

with Godot.Mesh;
with Godot.Runtime;
with Godot.Virtuals;
with Interfaces;
with System;
with Godot.Virtuals.Resource;

package body Godot.VisualShaderNodeParticleMeshEmitter is

   pragma Warnings (Off, "use clause for type*");
   use type Interfaces.Integer_64;
   use type Interfaces.Unsigned_8;
   pragma Warnings (On, "use clause for type*");

   function Make (Handle : System.Address; Counted : Boolean) return Godot.Wrapper'Class is
   begin
      return Result : Godot.VisualShaderNodeParticleMeshEmitter.VisualShaderNodeParticleMeshEmitter do
         Godot.Wrapper (Result).Handle := Handle;
         Godot.Wrapper (Result).Counted := Counted;
      end return;
   end Make;

   function Create return VisualShaderNodeParticleMeshEmitter'Class is
   begin
      return VisualShaderNodeParticleMeshEmitter'Class (Runtime.Construct_Object
        ("VisualShaderNodeParticleMeshEmitter", VisualShaderNodeParticleMeshEmitter'Tag));
   end Create;

   Set_Mesh_Bind : Runtime.Method_Cache;

   procedure Set_Mesh
     (Self       : Godot.VisualShaderNodeParticleMeshEmitter.VisualShaderNodeParticleMeshEmitter;
      Mesh_Value : Godot.Mesh.Mesh'Class) is
      Mesh_Value_Argument : aliased constant System.Address := Godot.Handle (Mesh_Value);
   begin
      Runtime.Call (Set_Mesh_Bind, "VisualShaderNodeParticleMeshEmitter", "set_mesh", 194775623,
         Runtime.Not_Null (Godot.Handle (Self)), [Mesh_Value_Argument'Address], System.Null_Address);
   end Set_Mesh;

   Get_Mesh_Bind : Runtime.Method_Cache;

   function Get_Mesh
     (Self : Godot.VisualShaderNodeParticleMeshEmitter.VisualShaderNodeParticleMeshEmitter)
     return Godot.Mesh.Mesh'Class is
      Result : aliased System.Address := System.Null_Address;
   begin
      Runtime.Call (Get_Mesh_Bind, "VisualShaderNodeParticleMeshEmitter", "get_mesh", 1808005922,
         Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, Result'Address);
      return Godot.Mesh.Mesh'Class (Runtime.Wrap (Result, Godot.Mesh.Mesh'Tag, Owned => True));
   end Get_Mesh;

   Set_Use_All_Surfaces_Bind : Runtime.Method_Cache;

   procedure Set_Use_All_Surfaces
     (Self    : Godot.VisualShaderNodeParticleMeshEmitter.VisualShaderNodeParticleMeshEmitter;
      Enabled : Boolean) is
      Enabled_Argument : aliased constant Interfaces.Unsigned_8 := Boolean'Pos (Enabled);
   begin
      Runtime.Call (Set_Use_All_Surfaces_Bind, "VisualShaderNodeParticleMeshEmitter", "set_use_all_surfaces",
         2586408642, Runtime.Not_Null (Godot.Handle (Self)), [Enabled_Argument'Address], System.Null_Address);
   end Set_Use_All_Surfaces;

   Is_Use_All_Surfaces_Bind : Runtime.Method_Cache;

   function Is_Use_All_Surfaces
     (Self : Godot.VisualShaderNodeParticleMeshEmitter.VisualShaderNodeParticleMeshEmitter) return Boolean is
      Result : aliased Interfaces.Unsigned_8 := 0;
   begin
      Runtime.Call (Is_Use_All_Surfaces_Bind, "VisualShaderNodeParticleMeshEmitter", "is_use_all_surfaces", 36873697,
         Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, Result'Address);
      return Result /= 0;
   end Is_Use_All_Surfaces;

   Set_Surface_Index_Bind : Runtime.Method_Cache;

   procedure Set_Surface_Index
     (Self          : Godot.VisualShaderNodeParticleMeshEmitter.VisualShaderNodeParticleMeshEmitter;
      Surface_Index : Integer) is
      Surface_Index_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Surface_Index);
   begin
      Runtime.Call (Set_Surface_Index_Bind, "VisualShaderNodeParticleMeshEmitter", "set_surface_index", 1286410249,
         Runtime.Not_Null (Godot.Handle (Self)), [Surface_Index_Argument'Address], System.Null_Address);
   end Set_Surface_Index;

   Get_Surface_Index_Bind : Runtime.Method_Cache;

   function Get_Surface_Index
     (Self : Godot.VisualShaderNodeParticleMeshEmitter.VisualShaderNodeParticleMeshEmitter) return Integer is
      Result : aliased Interfaces.Integer_64 := 0;
   begin
      Runtime.Call (Get_Surface_Index_Bind, "VisualShaderNodeParticleMeshEmitter", "get_surface_index", 3905245786,
         Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, Result'Address);
      return Integer (Result);
   end Get_Surface_Index;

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
      Runtime.Register_Class ("VisualShaderNodeParticleMeshEmitter",
        Godot.VisualShaderNodeParticleMeshEmitter.VisualShaderNodeParticleMeshEmitter'Tag, Make'Access,
        Counted => True);
   end Register;

begin
   Register;
end Godot.VisualShaderNodeParticleMeshEmitter;
