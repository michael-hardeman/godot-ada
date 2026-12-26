--  GENERATED from extension_api.json by tools/generate.py. DO NOT EDIT.
--  Regenerate with: make generate

with Godot.ConcavePolygonShape3D;
with Godot.ConvexPolygonShape3D;
with Godot.Material;
with Godot.Runtime;
with Godot.TriangleMesh;
with Godot.Virtuals;
with System;
with Ada.Unchecked_Deallocation;
with System.Address_To_Access_Conversions;
with Godot.Registry;
with Godot.Virtuals.Mesh;
with Godot.Virtuals.Resource;

package body Godot.Mesh is

   pragma Warnings (Off, "use clause for type*");
   use type Interfaces.Integer_64;
   use type Interfaces.Unsigned_8;
   pragma Warnings (On, "use clause for type*");

   function Make (Handle : System.Address; Counted : Boolean) return Godot.Wrapper'Class is
   begin
      return Result : Godot.Mesh.Mesh do
         Godot.Wrapper (Result).Handle := Handle;
         Godot.Wrapper (Result).Counted := Counted;
      end return;
   end Make;

   function Create return Mesh'Class is
   begin
      return Mesh'Class (Runtime.Construct_Object ("Mesh", Mesh'Tag, Counted => True));
   end Create;

   Set_Lightmap_Size_Hint_Bind : Runtime.Method_Cache;

   procedure Set_Lightmap_Size_Hint (Self : Godot.Mesh.Mesh; Size : Godot.Vector2i) is
      Size_Argument : aliased constant Godot.Vector2i := Size;
   begin
      Runtime.Call (Set_Lightmap_Size_Hint_Bind, "Mesh", "set_lightmap_size_hint", 1130785943, Godot.Handle (Self),
         [Size_Argument'Address], System.Null_Address);
   end Set_Lightmap_Size_Hint;

   Get_Lightmap_Size_Hint_Bind : Runtime.Method_Cache;

   function Get_Lightmap_Size_Hint (Self : Godot.Mesh.Mesh) return Godot.Vector2i is
      Result : aliased Godot.Vector2i;
   begin
      Runtime.Call (Get_Lightmap_Size_Hint_Bind, "Mesh", "get_lightmap_size_hint", 3690982128, Godot.Handle (Self),
         Runtime.NO_ARGUMENTS, Result'Address);
      return Result;
   end Get_Lightmap_Size_Hint;

   Get_Aabb_Bind : Runtime.Method_Cache;

   function Get_Aabb (Self : Godot.Mesh.Mesh) return Godot.AABB is
      Result : aliased Godot.AABB;
   begin
      Runtime.Call (Get_Aabb_Bind, "Mesh", "get_aabb", 1068685055, Godot.Handle (Self), Runtime.NO_ARGUMENTS,
         Result'Address);
      return Result;
   end Get_Aabb;

   Get_Faces_Bind : Runtime.Method_Cache;

   function Get_Faces (Self : Godot.Mesh.Mesh) return Godot.PackedVector3Array is
      Result : aliased Godot.PackedVector3Array;
   begin
      Runtime.Call (Get_Faces_Bind, "Mesh", "get_faces", 497664490, Godot.Handle (Self), Runtime.NO_ARGUMENTS,
         Result.Value.Native'Address);
      return Result;
   end Get_Faces;

   Get_Surface_Count_Bind : Runtime.Method_Cache;

   function Get_Surface_Count (Self : Godot.Mesh.Mesh) return Integer is
      Result : aliased Interfaces.Integer_64 := 0;
   begin
      Runtime.Call (Get_Surface_Count_Bind, "Mesh", "get_surface_count", 3905245786, Godot.Handle (Self),
         Runtime.NO_ARGUMENTS, Result'Address);
      return Integer (Result);
   end Get_Surface_Count;

   Surface_Get_Arrays_Bind : Runtime.Method_Cache;

   function Surface_Get_Arrays (Self : Godot.Mesh.Mesh; Surf_Idx : Integer) return Godot.GArray is
      Surf_Idx_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Surf_Idx);
      Result : aliased Godot.GArray;
   begin
      Runtime.Call (Surface_Get_Arrays_Bind, "Mesh", "surface_get_arrays", 663333327, Godot.Handle (Self),
         [Surf_Idx_Argument'Address], Result.Value.Native'Address);
      return Result;
   end Surface_Get_Arrays;

   Surface_Get_Blend_Shape_Arrays_Bind : Runtime.Method_Cache;

   function Surface_Get_Blend_Shape_Arrays (Self : Godot.Mesh.Mesh; Surf_Idx : Integer) return Godot.GArray is
      Surf_Idx_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Surf_Idx);
      Result : aliased Godot.GArray;
   begin
      Runtime.Call (Surface_Get_Blend_Shape_Arrays_Bind, "Mesh", "surface_get_blend_shape_arrays", 663333327,
         Godot.Handle (Self), [Surf_Idx_Argument'Address], Result.Value.Native'Address);
      return Result;
   end Surface_Get_Blend_Shape_Arrays;

   Surface_Set_Material_Bind : Runtime.Method_Cache;

   procedure Surface_Set_Material
     (Self           : Godot.Mesh.Mesh;
      Surf_Idx       : Integer;
      Material_Value : Godot.Material.Material'Class) is
      Surf_Idx_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Surf_Idx);
      Material_Value_Argument : aliased constant System.Address := Godot.Handle (Material_Value);
   begin
      Runtime.Call (Surface_Set_Material_Bind, "Mesh", "surface_set_material", 3671737478, Godot.Handle (Self),
         [Surf_Idx_Argument'Address, Material_Value_Argument'Address], System.Null_Address);
   end Surface_Set_Material;

   Surface_Get_Material_Bind : Runtime.Method_Cache;

   function Surface_Get_Material (Self : Godot.Mesh.Mesh; Surf_Idx : Integer) return Godot.Material.Material'Class is
      Surf_Idx_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Surf_Idx);
      Result : aliased System.Address := System.Null_Address;
   begin
      Runtime.Call (Surface_Get_Material_Bind, "Mesh", "surface_get_material", 2897466400, Godot.Handle (Self),
         [Surf_Idx_Argument'Address], Result'Address);
      return Godot.Material.Material'Class (Runtime.Wrap (Result, Godot.Material.Material'Tag, Counted => True,
         Owned => True));
   end Surface_Get_Material;

   Create_Placeholder_Bind : Runtime.Method_Cache;

   function Create_Placeholder (Self : Godot.Mesh.Mesh) return Godot.Resource.Resource'Class is
      Result : aliased System.Address := System.Null_Address;
   begin
      Runtime.Call (Create_Placeholder_Bind, "Mesh", "create_placeholder", 121922552, Godot.Handle (Self),
         Runtime.NO_ARGUMENTS, Result'Address);
      return Godot.Resource.Resource'Class (Runtime.Wrap (Result, Godot.Resource.Resource'Tag, Counted => True,
         Owned => True));
   end Create_Placeholder;

   Create_Outline_Bind : Runtime.Method_Cache;

   function Create_Outline (Self : Godot.Mesh.Mesh; Margin : Float) return Godot.Mesh.Mesh'Class is
      Margin_Argument : aliased constant Long_Float := Long_Float (Margin);
      Result : aliased System.Address := System.Null_Address;
   begin
      Runtime.Call (Create_Outline_Bind, "Mesh", "create_outline", 1208642001, Godot.Handle (Self),
         [Margin_Argument'Address], Result'Address);
      return Godot.Mesh.Mesh'Class (Runtime.Wrap (Result, Godot.Mesh.Mesh'Tag, Counted => True, Owned => True));
   end Create_Outline;

   Generate_Triangle_Mesh_Bind : Runtime.Method_Cache;

   function Generate_Triangle_Mesh (Self : Godot.Mesh.Mesh) return Godot.TriangleMesh.TriangleMesh'Class is
      Result : aliased System.Address := System.Null_Address;
   begin
      Runtime.Call (Generate_Triangle_Mesh_Bind, "Mesh", "generate_triangle_mesh", 3476533166, Godot.Handle (Self),
         Runtime.NO_ARGUMENTS, Result'Address);
      return Godot.TriangleMesh.TriangleMesh'Class (Runtime.Wrap (Result, Godot.TriangleMesh.TriangleMesh'Tag,
         Counted => True, Owned => True));
   end Generate_Triangle_Mesh;

   Create_Trimesh_Shape_Bind : Runtime.Method_Cache;

   function Create_Trimesh_Shape
     (Self : Godot.Mesh.Mesh) return Godot.ConcavePolygonShape3D.ConcavePolygonShape3D'Class is
      Result : aliased System.Address := System.Null_Address;
   begin
      Runtime.Call (Create_Trimesh_Shape_Bind, "Mesh", "create_trimesh_shape", 4160111210, Godot.Handle (Self),
         Runtime.NO_ARGUMENTS, Result'Address);
      return Godot.ConcavePolygonShape3D.ConcavePolygonShape3D'Class (Runtime.Wrap (Result,
         Godot.ConcavePolygonShape3D.ConcavePolygonShape3D'Tag, Counted => True, Owned => True));
   end Create_Trimesh_Shape;

   Create_Convex_Shape_Bind : Runtime.Method_Cache;

   function Create_Convex_Shape
     (Self     : Godot.Mesh.Mesh;
      Clean    : Boolean := True;
      Simplify : Boolean := False) return Godot.ConvexPolygonShape3D.ConvexPolygonShape3D'Class is
      Clean_Argument : aliased constant Interfaces.Unsigned_8 := Boolean'Pos (Clean);
      Simplify_Argument : aliased constant Interfaces.Unsigned_8 := Boolean'Pos (Simplify);
      Result : aliased System.Address := System.Null_Address;
   begin
      Runtime.Call (Create_Convex_Shape_Bind, "Mesh", "create_convex_shape", 2529984628, Godot.Handle (Self),
         [Clean_Argument'Address, Simplify_Argument'Address], Result'Address);
      return Godot.ConvexPolygonShape3D.ConvexPolygonShape3D'Class (Runtime.Wrap (Result,
         Godot.ConvexPolygonShape3D.ConvexPolygonShape3D'Tag, Counted => True, Owned => True));
   end Create_Convex_Shape;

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
      Get_Surface_Count_Callback :
        access function
          (Self : in out Extended)
          return Integer := Get_Surface_Count;
      procedure Get_Surface_Count_Thunk
        is new Godot.Virtuals.Mesh.Get_Surface_Count
          (Extended, Get_Surface_Count_Callback);
      Surface_Get_Array_Len_Callback :
        access function
          (Self  : in out Extended;
           Index : Integer)
          return Integer := Surface_Get_Array_Len;
      procedure Surface_Get_Array_Len_Thunk
        is new Godot.Virtuals.Mesh.Surface_Get_Array_Len
          (Extended, Surface_Get_Array_Len_Callback);
      Surface_Get_Array_Index_Len_Callback :
        access function
          (Self  : in out Extended;
           Index : Integer)
          return Integer := Surface_Get_Array_Index_Len;
      procedure Surface_Get_Array_Index_Len_Thunk
        is new Godot.Virtuals.Mesh.Surface_Get_Array_Index_Len
          (Extended, Surface_Get_Array_Index_Len_Callback);
      Surface_Get_Arrays_Callback :
        access function
          (Self  : in out Extended;
           Index : Integer)
          return Godot.GArray := Surface_Get_Arrays;
      procedure Surface_Get_Arrays_Thunk
        is new Godot.Virtuals.Mesh.Surface_Get_Arrays
          (Extended, Surface_Get_Arrays_Callback);
      Surface_Get_Blend_Shape_Arrays_Callback :
        access function
          (Self  : in out Extended;
           Index : Integer)
          return Godot.GArray := Surface_Get_Blend_Shape_Arrays;
      procedure Surface_Get_Blend_Shape_Arrays_Thunk
        is new Godot.Virtuals.Mesh.Surface_Get_Blend_Shape_Arrays
          (Extended, Surface_Get_Blend_Shape_Arrays_Callback);
      Surface_Get_Lods_Callback :
        access function
          (Self  : in out Extended;
           Index : Integer)
          return Godot.Dictionary := Surface_Get_Lods;
      procedure Surface_Get_Lods_Thunk
        is new Godot.Virtuals.Mesh.Surface_Get_Lods
          (Extended, Surface_Get_Lods_Callback);
      Surface_Get_Format_Callback :
        access function
          (Self  : in out Extended;
           Index : Integer)
          return Interfaces.Unsigned_32 := Surface_Get_Format;
      procedure Surface_Get_Format_Thunk
        is new Godot.Virtuals.Mesh.Surface_Get_Format
          (Extended, Surface_Get_Format_Callback);
      Surface_Get_Primitive_Type_Callback :
        access function
          (Self  : in out Extended;
           Index : Integer)
          return Interfaces.Unsigned_32 := Surface_Get_Primitive_Type;
      procedure Surface_Get_Primitive_Type_Thunk
        is new Godot.Virtuals.Mesh.Surface_Get_Primitive_Type
          (Extended, Surface_Get_Primitive_Type_Callback);
      Surface_Set_Material_Callback :
        access procedure
          (Self           : in out Extended;
           Index          : Integer;
           Material_Value : Godot.Material.Material'Class) := Surface_Set_Material;
      procedure Surface_Set_Material_Thunk
        is new Godot.Virtuals.Mesh.Surface_Set_Material
          (Extended, Surface_Set_Material_Callback);
      Surface_Get_Material_Callback :
        access function
          (Self  : in out Extended;
           Index : Integer)
          return Godot.Material.Material'Class := Surface_Get_Material;
      procedure Surface_Get_Material_Thunk
        is new Godot.Virtuals.Mesh.Surface_Get_Material
          (Extended, Surface_Get_Material_Callback);
      Get_Blend_Shape_Count_Callback :
        access function
          (Self : in out Extended)
          return Integer := Get_Blend_Shape_Count;
      procedure Get_Blend_Shape_Count_Thunk
        is new Godot.Virtuals.Mesh.Get_Blend_Shape_Count
          (Extended, Get_Blend_Shape_Count_Callback);
      Get_Blend_Shape_Name_Callback :
        access function
          (Self  : in out Extended;
           Index : Integer)
          return Godot.StringName := Get_Blend_Shape_Name;
      procedure Get_Blend_Shape_Name_Thunk
        is new Godot.Virtuals.Mesh.Get_Blend_Shape_Name
          (Extended, Get_Blend_Shape_Name_Callback);
      Set_Blend_Shape_Name_Callback :
        access procedure
          (Self  : in out Extended;
           Index : Integer;
           Name  : Godot.StringName) := Set_Blend_Shape_Name;
      procedure Set_Blend_Shape_Name_Thunk
        is new Godot.Virtuals.Mesh.Set_Blend_Shape_Name
          (Extended, Set_Blend_Shape_Name_Callback);
      Get_Aabb_Callback :
        access function
          (Self : in out Extended)
          return Godot.AABB := Get_Aabb;
      procedure Get_Aabb_Thunk
        is new Godot.Virtuals.Mesh.Get_Aabb
          (Extended, Get_Aabb_Callback);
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
         Class := Registry.New_Class (Name, "Mesh", New_Instance'Unrestricted_Access,
           Free_Instance'Unrestricted_Access, Runs_In_Editor);
         if Get_Surface_Count /= null then
            Registry.Add_Virtual (Class, "_get_surface_count", Get_Surface_Count_Thunk'Unrestricted_Access);
         end if;
         if Surface_Get_Array_Len /= null then
            Registry.Add_Virtual (Class, "_surface_get_array_len", Surface_Get_Array_Len_Thunk'Unrestricted_Access);
         end if;
         if Surface_Get_Array_Index_Len /= null then
            Registry.Add_Virtual (Class, "_surface_get_array_index_len",
              Surface_Get_Array_Index_Len_Thunk'Unrestricted_Access);
         end if;
         if Surface_Get_Arrays /= null then
            Registry.Add_Virtual (Class, "_surface_get_arrays", Surface_Get_Arrays_Thunk'Unrestricted_Access);
         end if;
         if Surface_Get_Blend_Shape_Arrays /= null then
            Registry.Add_Virtual (Class, "_surface_get_blend_shape_arrays",
              Surface_Get_Blend_Shape_Arrays_Thunk'Unrestricted_Access);
         end if;
         if Surface_Get_Lods /= null then
            Registry.Add_Virtual (Class, "_surface_get_lods", Surface_Get_Lods_Thunk'Unrestricted_Access);
         end if;
         if Surface_Get_Format /= null then
            Registry.Add_Virtual (Class, "_surface_get_format", Surface_Get_Format_Thunk'Unrestricted_Access);
         end if;
         if Surface_Get_Primitive_Type /= null then
            Registry.Add_Virtual (Class, "_surface_get_primitive_type",
              Surface_Get_Primitive_Type_Thunk'Unrestricted_Access);
         end if;
         if Surface_Set_Material /= null then
            Registry.Add_Virtual (Class, "_surface_set_material", Surface_Set_Material_Thunk'Unrestricted_Access);
         end if;
         if Surface_Get_Material /= null then
            Registry.Add_Virtual (Class, "_surface_get_material", Surface_Get_Material_Thunk'Unrestricted_Access);
         end if;
         if Get_Blend_Shape_Count /= null then
            Registry.Add_Virtual (Class, "_get_blend_shape_count", Get_Blend_Shape_Count_Thunk'Unrestricted_Access);
         end if;
         if Get_Blend_Shape_Name /= null then
            Registry.Add_Virtual (Class, "_get_blend_shape_name", Get_Blend_Shape_Name_Thunk'Unrestricted_Access);
         end if;
         if Set_Blend_Shape_Name /= null then
            Registry.Add_Virtual (Class, "_set_blend_shape_name", Set_Blend_Shape_Name_Thunk'Unrestricted_Access);
         end if;
         if Get_Aabb /= null then
            Registry.Add_Virtual (Class, "_get_aabb", Get_Aabb_Thunk'Unrestricted_Access);
         end if;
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
      Runtime.Register_Class ("Mesh", Godot.Mesh.Mesh'Tag, Make'Access);
   end Register;

begin
   Register;
end Godot.Mesh;
