--  GENERATED from extension_api.json by tools/generate.py. DO NOT EDIT.
--  Regenerate with: make generate

with Godot.Mesh;
with Godot.Runtime;
with Godot.Virtuals;
with Interfaces;
with System;
with Godot.Virtuals.Resource;

package body Godot.NavigationMeshSourceGeometryData3D is

   pragma Warnings (Off, "use clause for type*");
   use type Interfaces.Integer_64;
   use type Interfaces.Unsigned_8;
   pragma Warnings (On, "use clause for type*");

   function Make (Handle : System.Address; Counted : Boolean) return Godot.Wrapper'Class is
   begin
      return Result : Godot.NavigationMeshSourceGeometryData3D.NavigationMeshSourceGeometryData3D do
         Godot.Wrapper (Result).Handle := Handle;
         Godot.Wrapper (Result).Counted := Counted;
      end return;
   end Make;

   function Create return NavigationMeshSourceGeometryData3D'Class is
   begin
      return NavigationMeshSourceGeometryData3D'Class (Runtime.Construct_Object ("NavigationMeshSourceGeometryData3D",
        NavigationMeshSourceGeometryData3D'Tag));
   end Create;

   Set_Vertices_Bind : Runtime.Method_Cache;

   procedure Set_Vertices
     (Self     : Godot.NavigationMeshSourceGeometryData3D.NavigationMeshSourceGeometryData3D;
      Vertices : Godot.PackedFloat32Array) is
   begin
      Runtime.Call (Set_Vertices_Bind, "NavigationMeshSourceGeometryData3D", "set_vertices", 2899603908,
         Runtime.Not_Null (Godot.Handle (Self)), [Vertices.Value.Native'Address], System.Null_Address);
   end Set_Vertices;

   Get_Vertices_Bind : Runtime.Method_Cache;

   function Get_Vertices
     (Self : Godot.NavigationMeshSourceGeometryData3D.NavigationMeshSourceGeometryData3D)
     return Godot.PackedFloat32Array is
      Result : aliased Godot.PackedFloat32Array;
   begin
      Runtime.Call (Get_Vertices_Bind, "NavigationMeshSourceGeometryData3D", "get_vertices", 675695659,
         Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, Result.Value.Native'Address);
      return Result;
   end Get_Vertices;

   Set_Indices_Bind : Runtime.Method_Cache;

   procedure Set_Indices
     (Self    : Godot.NavigationMeshSourceGeometryData3D.NavigationMeshSourceGeometryData3D;
      Indices : Godot.PackedInt32Array) is
   begin
      Runtime.Call (Set_Indices_Bind, "NavigationMeshSourceGeometryData3D", "set_indices", 3614634198,
         Runtime.Not_Null (Godot.Handle (Self)), [Indices.Value.Native'Address], System.Null_Address);
   end Set_Indices;

   Get_Indices_Bind : Runtime.Method_Cache;

   function Get_Indices
     (Self : Godot.NavigationMeshSourceGeometryData3D.NavigationMeshSourceGeometryData3D)
     return Godot.PackedInt32Array is
      Result : aliased Godot.PackedInt32Array;
   begin
      Runtime.Call (Get_Indices_Bind, "NavigationMeshSourceGeometryData3D", "get_indices", 1930428628,
         Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, Result.Value.Native'Address);
      return Result;
   end Get_Indices;

   Append_Arrays_Bind : Runtime.Method_Cache;

   procedure Append_Arrays
     (Self     : Godot.NavigationMeshSourceGeometryData3D.NavigationMeshSourceGeometryData3D;
      Vertices : Godot.PackedFloat32Array;
      Indices  : Godot.PackedInt32Array) is
   begin
      Runtime.Call (Append_Arrays_Bind, "NavigationMeshSourceGeometryData3D", "append_arrays", 3117535015,
         Runtime.Not_Null (Godot.Handle (Self)), [Vertices.Value.Native'Address, Indices.Value.Native'Address],
         System.Null_Address);
   end Append_Arrays;

   Clear_Bind : Runtime.Method_Cache;

   procedure Clear (Self : Godot.NavigationMeshSourceGeometryData3D.NavigationMeshSourceGeometryData3D) is
   begin
      Runtime.Call (Clear_Bind, "NavigationMeshSourceGeometryData3D", "clear", 3218959716,
         Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, System.Null_Address);
   end Clear;

   Has_Data_Bind : Runtime.Method_Cache;

   function Has_Data
     (Self : Godot.NavigationMeshSourceGeometryData3D.NavigationMeshSourceGeometryData3D) return Boolean is
      Result : aliased Interfaces.Unsigned_8 := 0;
   begin
      Runtime.Call (Has_Data_Bind, "NavigationMeshSourceGeometryData3D", "has_data", 2240911060,
         Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, Result'Address);
      return Result /= 0;
   end Has_Data;

   Add_Mesh_Bind : Runtime.Method_Cache;

   procedure Add_Mesh
     (Self       : Godot.NavigationMeshSourceGeometryData3D.NavigationMeshSourceGeometryData3D;
      Mesh_Value : Godot.Mesh.Mesh'Class;
      Xform      : Godot.Transform3D) is
      Mesh_Value_Argument : aliased constant System.Address := Godot.Handle (Mesh_Value);
      Xform_Argument : aliased constant Godot.Transform3D := Xform;
   begin
      Runtime.Call (Add_Mesh_Bind, "NavigationMeshSourceGeometryData3D", "add_mesh", 975462459,
         Runtime.Not_Null (Godot.Handle (Self)), [Mesh_Value_Argument'Address, Xform_Argument'Address],
         System.Null_Address);
   end Add_Mesh;

   Add_Mesh_Array_Bind : Runtime.Method_Cache;

   procedure Add_Mesh_Array
     (Self       : Godot.NavigationMeshSourceGeometryData3D.NavigationMeshSourceGeometryData3D;
      Mesh_Array : Godot.GArray;
      Xform      : Godot.Transform3D) is
      Xform_Argument : aliased constant Godot.Transform3D := Xform;
   begin
      Runtime.Call (Add_Mesh_Array_Bind, "NavigationMeshSourceGeometryData3D", "add_mesh_array", 4235710913,
         Runtime.Not_Null (Godot.Handle (Self)), [Mesh_Array.Value.Native'Address, Xform_Argument'Address],
         System.Null_Address);
   end Add_Mesh_Array;

   Add_Faces_Bind : Runtime.Method_Cache;

   procedure Add_Faces
     (Self  : Godot.NavigationMeshSourceGeometryData3D.NavigationMeshSourceGeometryData3D;
      Faces : Godot.PackedVector3Array;
      Xform : Godot.Transform3D) is
      Xform_Argument : aliased constant Godot.Transform3D := Xform;
   begin
      Runtime.Call (Add_Faces_Bind, "NavigationMeshSourceGeometryData3D", "add_faces", 1440358797,
         Runtime.Not_Null (Godot.Handle (Self)), [Faces.Value.Native'Address, Xform_Argument'Address],
         System.Null_Address);
   end Add_Faces;

   Merge_Bind : Runtime.Method_Cache;

   procedure Merge
     (Self           : Godot.NavigationMeshSourceGeometryData3D.NavigationMeshSourceGeometryData3D;
      Other_Geometry : Godot.NavigationMeshSourceGeometryData3D.NavigationMeshSourceGeometryData3D'Class) is
      Other_Geometry_Argument : aliased constant System.Address := Godot.Handle (Other_Geometry);
   begin
      Runtime.Call (Merge_Bind, "NavigationMeshSourceGeometryData3D", "merge", 655828145,
         Runtime.Not_Null (Godot.Handle (Self)), [Other_Geometry_Argument'Address], System.Null_Address);
   end Merge;

   Add_Projected_Obstruction_Bind : Runtime.Method_Cache;

   procedure Add_Projected_Obstruction
     (Self      : Godot.NavigationMeshSourceGeometryData3D.NavigationMeshSourceGeometryData3D;
      Vertices  : Godot.PackedVector3Array;
      Elevation : Float;
      Height    : Float;
      Carve     : Boolean) is
      Elevation_Argument : aliased constant Long_Float := Long_Float (Elevation);
      Height_Argument : aliased constant Long_Float := Long_Float (Height);
      Carve_Argument : aliased constant Interfaces.Unsigned_8 := Boolean'Pos (Carve);
   begin
      Runtime.Call (Add_Projected_Obstruction_Bind, "NavigationMeshSourceGeometryData3D", "add_projected_obstruction",
         3351846707, Runtime.Not_Null (Godot.Handle (Self)), [Vertices.Value.Native'Address,
         Elevation_Argument'Address, Height_Argument'Address, Carve_Argument'Address], System.Null_Address);
   end Add_Projected_Obstruction;

   Clear_Projected_Obstructions_Bind : Runtime.Method_Cache;

   procedure Clear_Projected_Obstructions
     (Self : Godot.NavigationMeshSourceGeometryData3D.NavigationMeshSourceGeometryData3D) is
   begin
      Runtime.Call (Clear_Projected_Obstructions_Bind, "NavigationMeshSourceGeometryData3D",
         "clear_projected_obstructions", 3218959716, Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS,
         System.Null_Address);
   end Clear_Projected_Obstructions;

   Set_Projected_Obstructions_Bind : Runtime.Method_Cache;

   procedure Set_Projected_Obstructions
     (Self                   : Godot.NavigationMeshSourceGeometryData3D.NavigationMeshSourceGeometryData3D;
      Projected_Obstructions : Godot.GArray) is
   begin
      Runtime.Call (Set_Projected_Obstructions_Bind, "NavigationMeshSourceGeometryData3D",
         "set_projected_obstructions", 381264803, Runtime.Not_Null (Godot.Handle (Self)),
         [Projected_Obstructions.Value.Native'Address], System.Null_Address);
   end Set_Projected_Obstructions;

   Get_Projected_Obstructions_Bind : Runtime.Method_Cache;

   function Get_Projected_Obstructions
     (Self : Godot.NavigationMeshSourceGeometryData3D.NavigationMeshSourceGeometryData3D) return Godot.GArray is
      Result : aliased Godot.GArray;
   begin
      Runtime.Call (Get_Projected_Obstructions_Bind, "NavigationMeshSourceGeometryData3D",
         "get_projected_obstructions", 3995934104, Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS,
         Result.Value.Native'Address);
      return Result;
   end Get_Projected_Obstructions;

   Get_Bounds_Bind : Runtime.Method_Cache;

   function Get_Bounds
     (Self : Godot.NavigationMeshSourceGeometryData3D.NavigationMeshSourceGeometryData3D) return Godot.AABB is
      Result : aliased Godot.AABB;
   begin
      Runtime.Call (Get_Bounds_Bind, "NavigationMeshSourceGeometryData3D", "get_bounds", 1021181044,
         Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, Result'Address);
      return Result;
   end Get_Bounds;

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
      Runtime.Register_Class ("NavigationMeshSourceGeometryData3D",
        Godot.NavigationMeshSourceGeometryData3D.NavigationMeshSourceGeometryData3D'Tag, Make'Access, Counted => True);
   end Register;

begin
   Register;
end Godot.NavigationMeshSourceGeometryData3D;
