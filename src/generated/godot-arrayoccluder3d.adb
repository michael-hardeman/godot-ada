--  GENERATED from extension_api.json by tools/generate.py. DO NOT EDIT.
--  Regenerate with: make generate

with Godot.Runtime;
with Godot.Virtuals;
with Interfaces;
with System;
with Godot.Virtuals.Resource;

package body Godot.ArrayOccluder3D is

   pragma Warnings (Off, "use clause for type*");
   use type Interfaces.Integer_64;
   use type Interfaces.Unsigned_8;
   pragma Warnings (On, "use clause for type*");

   function Make (Handle : System.Address; Counted : Boolean) return Godot.Wrapper'Class is
   begin
      return Result : Godot.ArrayOccluder3D.ArrayOccluder3D do
         Godot.Wrapper (Result).Handle := Handle;
         Godot.Wrapper (Result).Counted := Counted;
      end return;
   end Make;

   function Create return ArrayOccluder3D'Class is
   begin
      return ArrayOccluder3D'Class (Runtime.Construct_Object ("ArrayOccluder3D", ArrayOccluder3D'Tag));
   end Create;

   Set_Arrays_Bind : Runtime.Method_Cache;

   procedure Set_Arrays
     (Self     : Godot.ArrayOccluder3D.ArrayOccluder3D;
      Vertices : Godot.PackedVector3Array;
      Indices  : Godot.PackedInt32Array) is
   begin
      Runtime.Call (Set_Arrays_Bind, "ArrayOccluder3D", "set_arrays", 3233972621,
         Runtime.Not_Null (Godot.Handle (Self)), [Vertices.Value.Native'Address, Indices.Value.Native'Address],
         System.Null_Address);
   end Set_Arrays;

   Set_Vertices_Bind : Runtime.Method_Cache;

   procedure Set_Vertices (Self : Godot.ArrayOccluder3D.ArrayOccluder3D; Vertices : Godot.PackedVector3Array) is
   begin
      Runtime.Call (Set_Vertices_Bind, "ArrayOccluder3D", "set_vertices", 334873810,
         Runtime.Not_Null (Godot.Handle (Self)), [Vertices.Value.Native'Address], System.Null_Address);
   end Set_Vertices;

   Set_Indices_Bind : Runtime.Method_Cache;

   procedure Set_Indices (Self : Godot.ArrayOccluder3D.ArrayOccluder3D; Indices : Godot.PackedInt32Array) is
   begin
      Runtime.Call (Set_Indices_Bind, "ArrayOccluder3D", "set_indices", 3614634198,
         Runtime.Not_Null (Godot.Handle (Self)), [Indices.Value.Native'Address], System.Null_Address);
   end Set_Indices;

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
      Runtime.Register_Class ("ArrayOccluder3D", Godot.ArrayOccluder3D.ArrayOccluder3D'Tag, Make'Access,
        Counted => True);
   end Register;

begin
   Register;
end Godot.ArrayOccluder3D;
