--  GENERATED from extension_api.json by tools/generate.py. DO NOT EDIT.
--  Regenerate with: make generate

with Godot.Material;
with Godot.Runtime;
with Godot.Virtuals;
with System;
with Ada.Unchecked_Deallocation;
with System.Address_To_Access_Conversions;
with Godot.Registry;
with Godot.Virtuals.Mesh;
with Godot.Virtuals.PrimitiveMesh;
with Godot.Virtuals.Resource;

package body Godot.PrimitiveMesh is

   pragma Warnings (Off, "use clause for type*");
   use type Interfaces.Integer_64;
   use type Interfaces.Unsigned_8;
   pragma Warnings (On, "use clause for type*");

   function Make (Handle : System.Address; Counted : Boolean) return Godot.Wrapper'Class is
   begin
      return Result : Godot.PrimitiveMesh.PrimitiveMesh do
         Godot.Wrapper (Result).Handle := Handle;
         Godot.Wrapper (Result).Counted := Counted;
      end return;
   end Make;

   function Create return PrimitiveMesh'Class is
   begin
      return PrimitiveMesh'Class (Runtime.Construct_Object ("PrimitiveMesh", PrimitiveMesh'Tag, Counted => True));
   end Create;

   Set_Material_Bind : Runtime.Method_Cache;

   procedure Set_Material (Self : Godot.PrimitiveMesh.PrimitiveMesh; Material_Value : Godot.Material.Material'Class) is
      Material_Value_Argument : aliased constant System.Address := Godot.Handle (Material_Value);
   begin
      Runtime.Call (Set_Material_Bind, "PrimitiveMesh", "set_material", 2757459619, Godot.Handle (Self),
         [Material_Value_Argument'Address], System.Null_Address);
   end Set_Material;

   Get_Material_Bind : Runtime.Method_Cache;

   function Get_Material (Self : Godot.PrimitiveMesh.PrimitiveMesh) return Godot.Material.Material'Class is
      Result : aliased System.Address := System.Null_Address;
   begin
      Runtime.Call (Get_Material_Bind, "PrimitiveMesh", "get_material", 5934680, Godot.Handle (Self),
         Runtime.NO_ARGUMENTS, Result'Address);
      return Godot.Material.Material'Class (Runtime.Wrap (Result, Godot.Material.Material'Tag, Counted => True,
         Owned => True));
   end Get_Material;

   Get_Mesh_Arrays_Bind : Runtime.Method_Cache;

   function Get_Mesh_Arrays (Self : Godot.PrimitiveMesh.PrimitiveMesh) return Godot.GArray is
      Result : aliased Godot.GArray;
   begin
      Runtime.Call (Get_Mesh_Arrays_Bind, "PrimitiveMesh", "get_mesh_arrays", 3995934104, Godot.Handle (Self),
         Runtime.NO_ARGUMENTS, Result.Value.Native'Address);
      return Result;
   end Get_Mesh_Arrays;

   Set_Custom_Aabb_Bind : Runtime.Method_Cache;

   procedure Set_Custom_Aabb (Self : Godot.PrimitiveMesh.PrimitiveMesh; Aabb_Value : Godot.AABB) is
      Aabb_Value_Argument : aliased constant Godot.AABB := Aabb_Value;
   begin
      Runtime.Call (Set_Custom_Aabb_Bind, "PrimitiveMesh", "set_custom_aabb", 259215842, Godot.Handle (Self),
         [Aabb_Value_Argument'Address], System.Null_Address);
   end Set_Custom_Aabb;

   Get_Custom_Aabb_Bind : Runtime.Method_Cache;

   function Get_Custom_Aabb (Self : Godot.PrimitiveMesh.PrimitiveMesh) return Godot.AABB is
      Result : aliased Godot.AABB;
   begin
      Runtime.Call (Get_Custom_Aabb_Bind, "PrimitiveMesh", "get_custom_aabb", 1068685055, Godot.Handle (Self),
         Runtime.NO_ARGUMENTS, Result'Address);
      return Result;
   end Get_Custom_Aabb;

   Set_Flip_Faces_Bind : Runtime.Method_Cache;

   procedure Set_Flip_Faces (Self : Godot.PrimitiveMesh.PrimitiveMesh; Flip_Faces : Boolean) is
      Flip_Faces_Argument : aliased constant Interfaces.Unsigned_8 := Boolean'Pos (Flip_Faces);
   begin
      Runtime.Call (Set_Flip_Faces_Bind, "PrimitiveMesh", "set_flip_faces", 2586408642, Godot.Handle (Self),
         [Flip_Faces_Argument'Address], System.Null_Address);
   end Set_Flip_Faces;

   Get_Flip_Faces_Bind : Runtime.Method_Cache;

   function Get_Flip_Faces (Self : Godot.PrimitiveMesh.PrimitiveMesh) return Boolean is
      Result : aliased Interfaces.Unsigned_8 := 0;
   begin
      Runtime.Call (Get_Flip_Faces_Bind, "PrimitiveMesh", "get_flip_faces", 36873697, Godot.Handle (Self),
         Runtime.NO_ARGUMENTS, Result'Address);
      return Result /= 0;
   end Get_Flip_Faces;

   Set_Add_Uv_2_Bind : Runtime.Method_Cache;

   procedure Set_Add_Uv_2 (Self : Godot.PrimitiveMesh.PrimitiveMesh; Add_Uv_2 : Boolean) is
      Add_Uv_2_Argument : aliased constant Interfaces.Unsigned_8 := Boolean'Pos (Add_Uv_2);
   begin
      Runtime.Call (Set_Add_Uv_2_Bind, "PrimitiveMesh", "set_add_uv2", 2586408642, Godot.Handle (Self),
         [Add_Uv_2_Argument'Address], System.Null_Address);
   end Set_Add_Uv_2;

   Get_Add_Uv_2_Bind : Runtime.Method_Cache;

   function Get_Add_Uv_2 (Self : Godot.PrimitiveMesh.PrimitiveMesh) return Boolean is
      Result : aliased Interfaces.Unsigned_8 := 0;
   begin
      Runtime.Call (Get_Add_Uv_2_Bind, "PrimitiveMesh", "get_add_uv2", 36873697, Godot.Handle (Self),
         Runtime.NO_ARGUMENTS, Result'Address);
      return Result /= 0;
   end Get_Add_Uv_2;

   Set_Uv_2_Padding_Bind : Runtime.Method_Cache;

   procedure Set_Uv_2_Padding (Self : Godot.PrimitiveMesh.PrimitiveMesh; Uv_2_Padding : Float) is
      Uv_2_Padding_Argument : aliased constant Long_Float := Long_Float (Uv_2_Padding);
   begin
      Runtime.Call (Set_Uv_2_Padding_Bind, "PrimitiveMesh", "set_uv2_padding", 373806689, Godot.Handle (Self),
         [Uv_2_Padding_Argument'Address], System.Null_Address);
   end Set_Uv_2_Padding;

   Get_Uv_2_Padding_Bind : Runtime.Method_Cache;

   function Get_Uv_2_Padding (Self : Godot.PrimitiveMesh.PrimitiveMesh) return Float is
      Result : aliased Long_Float := 0.0;
   begin
      Runtime.Call (Get_Uv_2_Padding_Bind, "PrimitiveMesh", "get_uv2_padding", 1740695150, Godot.Handle (Self),
         Runtime.NO_ARGUMENTS, Result'Address);
      return Float (Result);
   end Get_Uv_2_Padding;

   Request_Update_Bind : Runtime.Method_Cache;

   procedure Request_Update (Self : Godot.PrimitiveMesh.PrimitiveMesh) is
   begin
      Runtime.Call (Request_Update_Bind, "PrimitiveMesh", "request_update", 3218959716, Godot.Handle (Self),
         Runtime.NO_ARGUMENTS, System.Null_Address);
   end Request_Update;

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
      Create_Mesh_Array_Callback :
        access function
          (Self : in out Extended)
          return Godot.GArray := Create_Mesh_Array;
      procedure Create_Mesh_Array_Thunk
        is new Godot.Virtuals.PrimitiveMesh.Create_Mesh_Array
          (Extended, Create_Mesh_Array_Callback);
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
         Class := Registry.New_Class (Name, "PrimitiveMesh", New_Instance'Unrestricted_Access,
           Free_Instance'Unrestricted_Access, Runs_In_Editor);
         if Create_Mesh_Array /= null then
            Registry.Add_Virtual (Class, "_create_mesh_array", Create_Mesh_Array_Thunk'Unrestricted_Access);
         end if;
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
      Runtime.Register_Class ("PrimitiveMesh", Godot.PrimitiveMesh.PrimitiveMesh'Tag, Make'Access);
   end Register;

begin
   Register;
end Godot.PrimitiveMesh;
