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
with Godot.Virtuals.Resource;

package body Godot.ArrayMesh is

   pragma Warnings (Off, "use clause for type*");
   use type Interfaces.Integer_64;
   use type Interfaces.Unsigned_8;
   pragma Warnings (On, "use clause for type*");

   function Make (Handle : System.Address; Counted : Boolean) return Godot.Wrapper'Class is
   begin
      return Result : Godot.ArrayMesh.ArrayMesh do
         Godot.Wrapper (Result).Handle := Handle;
         Godot.Wrapper (Result).Counted := Counted;
      end return;
   end Make;

   function Create return ArrayMesh'Class is
   begin
      return ArrayMesh'Class (Runtime.Construct_Object ("ArrayMesh", ArrayMesh'Tag, Counted => True));
   end Create;

   Add_Blend_Shape_Bind : Runtime.Method_Cache;

   procedure Add_Blend_Shape (Self : Godot.ArrayMesh.ArrayMesh; Name : Godot.StringName) is
   begin
      Runtime.Call (Add_Blend_Shape_Bind, "ArrayMesh", "add_blend_shape", 3304788590, Godot.Handle (Self),
         [Name.Value.Native'Address], System.Null_Address);
   end Add_Blend_Shape;

   Get_Blend_Shape_Count_Bind : Runtime.Method_Cache;

   function Get_Blend_Shape_Count (Self : Godot.ArrayMesh.ArrayMesh) return Integer is
      Result : aliased Interfaces.Integer_64 := 0;
   begin
      Runtime.Call (Get_Blend_Shape_Count_Bind, "ArrayMesh", "get_blend_shape_count", 3905245786, Godot.Handle (Self),
         Runtime.NO_ARGUMENTS, Result'Address);
      return Integer (Result);
   end Get_Blend_Shape_Count;

   Get_Blend_Shape_Name_Bind : Runtime.Method_Cache;

   function Get_Blend_Shape_Name (Self : Godot.ArrayMesh.ArrayMesh; Index : Integer) return Godot.StringName is
      Index_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Index);
      Result : aliased Godot.StringName;
   begin
      Runtime.Call (Get_Blend_Shape_Name_Bind, "ArrayMesh", "get_blend_shape_name", 659327637, Godot.Handle (Self),
         [Index_Argument'Address], Result.Value.Native'Address);
      return Result;
   end Get_Blend_Shape_Name;

   Set_Blend_Shape_Name_Bind : Runtime.Method_Cache;

   procedure Set_Blend_Shape_Name
     (Self  : Godot.ArrayMesh.ArrayMesh;
      Index : Integer;
      Name  : Godot.StringName) is
      Index_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Index);
   begin
      Runtime.Call (Set_Blend_Shape_Name_Bind, "ArrayMesh", "set_blend_shape_name", 3780747571, Godot.Handle (Self),
         [Index_Argument'Address, Name.Value.Native'Address], System.Null_Address);
   end Set_Blend_Shape_Name;

   Clear_Blend_Shapes_Bind : Runtime.Method_Cache;

   procedure Clear_Blend_Shapes (Self : Godot.ArrayMesh.ArrayMesh) is
   begin
      Runtime.Call (Clear_Blend_Shapes_Bind, "ArrayMesh", "clear_blend_shapes", 3218959716, Godot.Handle (Self),
         Runtime.NO_ARGUMENTS, System.Null_Address);
   end Clear_Blend_Shapes;

   Set_Blend_Shape_Mode_Bind : Runtime.Method_Cache;

   procedure Set_Blend_Shape_Mode (Self : Godot.ArrayMesh.ArrayMesh; Mode : Godot.Mesh.BlendShapeMode) is
      Mode_Argument : aliased constant Interfaces.Integer_64 := Godot.Mesh.BlendShapeMode'Enum_Rep (Mode);
   begin
      Runtime.Call (Set_Blend_Shape_Mode_Bind, "ArrayMesh", "set_blend_shape_mode", 227983991, Godot.Handle (Self),
         [Mode_Argument'Address], System.Null_Address);
   end Set_Blend_Shape_Mode;

   Get_Blend_Shape_Mode_Bind : Runtime.Method_Cache;

   function Get_Blend_Shape_Mode (Self : Godot.ArrayMesh.ArrayMesh) return Godot.Mesh.BlendShapeMode is
      Result : aliased Interfaces.Integer_64 := 0;
   begin
      Runtime.Call (Get_Blend_Shape_Mode_Bind, "ArrayMesh", "get_blend_shape_mode", 836485024, Godot.Handle (Self),
         Runtime.NO_ARGUMENTS, Result'Address);
      return Godot.Mesh.BlendShapeMode'Enum_Val (Result);
   end Get_Blend_Shape_Mode;

   Add_Surface_From_Arrays_Bind : Runtime.Method_Cache;

   procedure Add_Surface_From_Arrays
     (Self         : Godot.ArrayMesh.ArrayMesh;
      Primitive    : Godot.Mesh.PrimitiveType;
      Arrays       : Godot.GArray;
      Blend_Shapes : Godot.GArray := Godot.Empty;
      Lods         : Godot.Dictionary := Godot.Empty;
      Flags        : Godot.Mesh.ArrayFormat := Godot.Mesh.ArrayFormat (0)) is
      Primitive_Argument : aliased constant Interfaces.Integer_64 := Godot.Mesh.PrimitiveType'Enum_Rep (Primitive);
      Flags_Argument : aliased constant Interfaces.Integer_64 := Runtime.To_Integer_64 (Interfaces.Unsigned_64 (Flags));
   begin
      Runtime.Call (Add_Surface_From_Arrays_Bind, "ArrayMesh", "add_surface_from_arrays", 1796411378,
         Godot.Handle (Self), [Primitive_Argument'Address, Arrays.Value.Native'Address,
         Blend_Shapes.Value.Native'Address, Lods.Value.Native'Address, Flags_Argument'Address], System.Null_Address);
   end Add_Surface_From_Arrays;

   Clear_Surfaces_Bind : Runtime.Method_Cache;

   procedure Clear_Surfaces (Self : Godot.ArrayMesh.ArrayMesh) is
   begin
      Runtime.Call (Clear_Surfaces_Bind, "ArrayMesh", "clear_surfaces", 3218959716, Godot.Handle (Self),
         Runtime.NO_ARGUMENTS, System.Null_Address);
   end Clear_Surfaces;

   Surface_Remove_Bind : Runtime.Method_Cache;

   procedure Surface_Remove (Self : Godot.ArrayMesh.ArrayMesh; Surf_Idx : Integer) is
      Surf_Idx_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Surf_Idx);
   begin
      Runtime.Call (Surface_Remove_Bind, "ArrayMesh", "surface_remove", 1286410249, Godot.Handle (Self),
         [Surf_Idx_Argument'Address], System.Null_Address);
   end Surface_Remove;

   Surface_Update_Vertex_Region_Bind : Runtime.Method_Cache;

   procedure Surface_Update_Vertex_Region
     (Self     : Godot.ArrayMesh.ArrayMesh;
      Surf_Idx : Integer;
      Offset   : Integer;
      Data     : Godot.PackedByteArray) is
      Surf_Idx_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Surf_Idx);
      Offset_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Offset);
   begin
      Runtime.Call (Surface_Update_Vertex_Region_Bind, "ArrayMesh", "surface_update_vertex_region", 3837166854,
         Godot.Handle (Self), [Surf_Idx_Argument'Address, Offset_Argument'Address, Data.Value.Native'Address],
         System.Null_Address);
   end Surface_Update_Vertex_Region;

   Surface_Update_Attribute_Region_Bind : Runtime.Method_Cache;

   procedure Surface_Update_Attribute_Region
     (Self     : Godot.ArrayMesh.ArrayMesh;
      Surf_Idx : Integer;
      Offset   : Integer;
      Data     : Godot.PackedByteArray) is
      Surf_Idx_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Surf_Idx);
      Offset_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Offset);
   begin
      Runtime.Call (Surface_Update_Attribute_Region_Bind, "ArrayMesh", "surface_update_attribute_region", 3837166854,
         Godot.Handle (Self), [Surf_Idx_Argument'Address, Offset_Argument'Address, Data.Value.Native'Address],
         System.Null_Address);
   end Surface_Update_Attribute_Region;

   Surface_Update_Skin_Region_Bind : Runtime.Method_Cache;

   procedure Surface_Update_Skin_Region
     (Self     : Godot.ArrayMesh.ArrayMesh;
      Surf_Idx : Integer;
      Offset   : Integer;
      Data     : Godot.PackedByteArray) is
      Surf_Idx_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Surf_Idx);
      Offset_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Offset);
   begin
      Runtime.Call (Surface_Update_Skin_Region_Bind, "ArrayMesh", "surface_update_skin_region", 3837166854,
         Godot.Handle (Self), [Surf_Idx_Argument'Address, Offset_Argument'Address, Data.Value.Native'Address],
         System.Null_Address);
   end Surface_Update_Skin_Region;

   Surface_Get_Array_Len_Bind : Runtime.Method_Cache;

   function Surface_Get_Array_Len (Self : Godot.ArrayMesh.ArrayMesh; Surf_Idx : Integer) return Integer is
      Surf_Idx_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Surf_Idx);
      Result : aliased Interfaces.Integer_64 := 0;
   begin
      Runtime.Call (Surface_Get_Array_Len_Bind, "ArrayMesh", "surface_get_array_len", 923996154, Godot.Handle (Self),
         [Surf_Idx_Argument'Address], Result'Address);
      return Integer (Result);
   end Surface_Get_Array_Len;

   Surface_Get_Array_Index_Len_Bind : Runtime.Method_Cache;

   function Surface_Get_Array_Index_Len (Self : Godot.ArrayMesh.ArrayMesh; Surf_Idx : Integer) return Integer is
      Surf_Idx_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Surf_Idx);
      Result : aliased Interfaces.Integer_64 := 0;
   begin
      Runtime.Call (Surface_Get_Array_Index_Len_Bind, "ArrayMesh", "surface_get_array_index_len", 923996154,
         Godot.Handle (Self), [Surf_Idx_Argument'Address], Result'Address);
      return Integer (Result);
   end Surface_Get_Array_Index_Len;

   Surface_Get_Format_Bind : Runtime.Method_Cache;

   function Surface_Get_Format (Self : Godot.ArrayMesh.ArrayMesh; Surf_Idx : Integer) return Godot.Mesh.ArrayFormat is
      Surf_Idx_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Surf_Idx);
      Result : aliased Interfaces.Integer_64 := 0;
   begin
      Runtime.Call (Surface_Get_Format_Bind, "ArrayMesh", "surface_get_format", 3718287884, Godot.Handle (Self),
         [Surf_Idx_Argument'Address], Result'Address);
      return Godot.Mesh.ArrayFormat (Runtime.To_Unsigned_64 (Result));
   end Surface_Get_Format;

   Surface_Get_Primitive_Type_Bind : Runtime.Method_Cache;

   function Surface_Get_Primitive_Type
     (Self     : Godot.ArrayMesh.ArrayMesh;
      Surf_Idx : Integer) return Godot.Mesh.PrimitiveType is
      Surf_Idx_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Surf_Idx);
      Result : aliased Interfaces.Integer_64 := 0;
   begin
      Runtime.Call (Surface_Get_Primitive_Type_Bind, "ArrayMesh", "surface_get_primitive_type", 4141943888,
         Godot.Handle (Self), [Surf_Idx_Argument'Address], Result'Address);
      return Godot.Mesh.PrimitiveType'Enum_Val (Result);
   end Surface_Get_Primitive_Type;

   Surface_Find_By_Name_Bind : Runtime.Method_Cache;

   function Surface_Find_By_Name (Self : Godot.ArrayMesh.ArrayMesh; Name : Godot.GString) return Integer is
      Result : aliased Interfaces.Integer_64 := 0;
   begin
      Runtime.Call (Surface_Find_By_Name_Bind, "ArrayMesh", "surface_find_by_name", 1321353865, Godot.Handle (Self),
         [Name.Value.Native'Address], Result'Address);
      return Integer (Result);
   end Surface_Find_By_Name;

   Surface_Set_Name_Bind : Runtime.Method_Cache;

   procedure Surface_Set_Name
     (Self     : Godot.ArrayMesh.ArrayMesh;
      Surf_Idx : Integer;
      Name     : Godot.GString) is
      Surf_Idx_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Surf_Idx);
   begin
      Runtime.Call (Surface_Set_Name_Bind, "ArrayMesh", "surface_set_name", 501894301, Godot.Handle (Self),
         [Surf_Idx_Argument'Address, Name.Value.Native'Address], System.Null_Address);
   end Surface_Set_Name;

   Surface_Get_Name_Bind : Runtime.Method_Cache;

   function Surface_Get_Name (Self : Godot.ArrayMesh.ArrayMesh; Surf_Idx : Integer) return Godot.GString is
      Surf_Idx_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Surf_Idx);
      Result : aliased Godot.GString;
   begin
      Runtime.Call (Surface_Get_Name_Bind, "ArrayMesh", "surface_get_name", 844755477, Godot.Handle (Self),
         [Surf_Idx_Argument'Address], Result.Value.Native'Address);
      return Result;
   end Surface_Get_Name;

   Regen_Normal_Maps_Bind : Runtime.Method_Cache;

   procedure Regen_Normal_Maps (Self : Godot.ArrayMesh.ArrayMesh) is
   begin
      Runtime.Call (Regen_Normal_Maps_Bind, "ArrayMesh", "regen_normal_maps", 3218959716, Godot.Handle (Self),
         Runtime.NO_ARGUMENTS, System.Null_Address);
   end Regen_Normal_Maps;

   Lightmap_Unwrap_Bind : Runtime.Method_Cache;

   function Lightmap_Unwrap
     (Self       : Godot.ArrayMesh.ArrayMesh;
      Transform  : Godot.Transform3D;
      Texel_Size : Float) return Godot.Global_Scope.Error is
      Transform_Argument : aliased constant Godot.Transform3D := Transform;
      Texel_Size_Argument : aliased constant Long_Float := Long_Float (Texel_Size);
      Result : aliased Interfaces.Integer_64 := 0;
   begin
      Runtime.Call (Lightmap_Unwrap_Bind, "ArrayMesh", "lightmap_unwrap", 1476641071, Godot.Handle (Self),
         [Transform_Argument'Address, Texel_Size_Argument'Address], Result'Address);
      return Godot.Global_Scope.Error'Enum_Val (Result);
   end Lightmap_Unwrap;

   Set_Custom_Aabb_Bind : Runtime.Method_Cache;

   procedure Set_Custom_Aabb (Self : Godot.ArrayMesh.ArrayMesh; Aabb_Value : Godot.AABB) is
      Aabb_Value_Argument : aliased constant Godot.AABB := Aabb_Value;
   begin
      Runtime.Call (Set_Custom_Aabb_Bind, "ArrayMesh", "set_custom_aabb", 259215842, Godot.Handle (Self),
         [Aabb_Value_Argument'Address], System.Null_Address);
   end Set_Custom_Aabb;

   Get_Custom_Aabb_Bind : Runtime.Method_Cache;

   function Get_Custom_Aabb (Self : Godot.ArrayMesh.ArrayMesh) return Godot.AABB is
      Result : aliased Godot.AABB;
   begin
      Runtime.Call (Get_Custom_Aabb_Bind, "ArrayMesh", "get_custom_aabb", 1068685055, Godot.Handle (Self),
         Runtime.NO_ARGUMENTS, Result'Address);
      return Result;
   end Get_Custom_Aabb;

   Set_Shadow_Mesh_Bind : Runtime.Method_Cache;

   procedure Set_Shadow_Mesh (Self : Godot.ArrayMesh.ArrayMesh; Mesh : Godot.ArrayMesh.ArrayMesh'Class) is
      Mesh_Argument : aliased constant System.Address := Godot.Handle (Mesh);
   begin
      Runtime.Call (Set_Shadow_Mesh_Bind, "ArrayMesh", "set_shadow_mesh", 3377897901, Godot.Handle (Self),
         [Mesh_Argument'Address], System.Null_Address);
   end Set_Shadow_Mesh;

   Get_Shadow_Mesh_Bind : Runtime.Method_Cache;

   function Get_Shadow_Mesh (Self : Godot.ArrayMesh.ArrayMesh) return Godot.ArrayMesh.ArrayMesh'Class is
      Result : aliased System.Address := System.Null_Address;
   begin
      Runtime.Call (Get_Shadow_Mesh_Bind, "ArrayMesh", "get_shadow_mesh", 3206942465, Godot.Handle (Self),
         Runtime.NO_ARGUMENTS, Result'Address);
      return Godot.ArrayMesh.ArrayMesh'Class (Runtime.Wrap (Result, Godot.ArrayMesh.ArrayMesh'Tag, Counted => True,
         Owned => True));
   end Get_Shadow_Mesh;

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
         Class := Registry.New_Class (Name, "ArrayMesh", New_Instance'Unrestricted_Access,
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
      Runtime.Register_Class ("ArrayMesh", Godot.ArrayMesh.ArrayMesh'Tag, Make'Access);
   end Register;

begin
   Register;
end Godot.ArrayMesh;
