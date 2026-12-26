--  GENERATED from extension_api.json by tools/generate.py. DO NOT EDIT.
--  Regenerate with: make generate

with Godot.ArrayMesh;
with Godot.Material;
with Godot.Mesh;
with Godot.Runtime;
with Godot.Virtuals;
with System;
with Godot.Virtuals.Resource;

package body Godot.ImporterMesh is

   pragma Warnings (Off, "use clause for type*");
   use type Interfaces.Integer_64;
   use type Interfaces.Unsigned_8;
   pragma Warnings (On, "use clause for type*");

   function Make (Handle : System.Address; Counted : Boolean) return Godot.Wrapper'Class is
   begin
      return Result : Godot.ImporterMesh.ImporterMesh do
         Godot.Wrapper (Result).Handle := Handle;
         Godot.Wrapper (Result).Counted := Counted;
      end return;
   end Make;

   function Create return ImporterMesh'Class is
   begin
      return ImporterMesh'Class (Runtime.Construct_Object ("ImporterMesh", ImporterMesh'Tag));
   end Create;

   Merge_Importer_Meshes_Bind : Runtime.Method_Cache;

   function Merge_Importer_Meshes
     (Importer_Meshes      : Godot.GArray;
      Relative_Transforms  : Godot.GArray;
      Deduplicate_Surfaces : Boolean := True) return Godot.ImporterMesh.ImporterMesh'Class is
      Deduplicate_Surfaces_Argument : aliased constant Interfaces.Unsigned_8 := Boolean'Pos (Deduplicate_Surfaces);
      Result : aliased System.Address := System.Null_Address;
   begin
      Runtime.Call (Merge_Importer_Meshes_Bind, "ImporterMesh", "merge_importer_meshes", 1030647649,
         System.Null_Address, [Importer_Meshes.Value.Native'Address, Relative_Transforms.Value.Native'Address,
         Deduplicate_Surfaces_Argument'Address], Result'Address);
      return Godot.ImporterMesh.ImporterMesh'Class (Runtime.Wrap (Result, Godot.ImporterMesh.ImporterMesh'Tag,
         Owned => True));
   end Merge_Importer_Meshes;

   Add_Blend_Shape_Bind : Runtime.Method_Cache;

   procedure Add_Blend_Shape (Self : Godot.ImporterMesh.ImporterMesh; Name : Godot.GString) is
   begin
      Runtime.Call (Add_Blend_Shape_Bind, "ImporterMesh", "add_blend_shape", 83702148,
         Runtime.Not_Null (Godot.Handle (Self)), [Name.Value.Native'Address], System.Null_Address);
   end Add_Blend_Shape;

   Get_Blend_Shape_Count_Bind : Runtime.Method_Cache;

   function Get_Blend_Shape_Count (Self : Godot.ImporterMesh.ImporterMesh) return Integer is
      Result : aliased Interfaces.Integer_64 := 0;
   begin
      Runtime.Call (Get_Blend_Shape_Count_Bind, "ImporterMesh", "get_blend_shape_count", 3905245786,
         Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, Result'Address);
      return Integer (Result);
   end Get_Blend_Shape_Count;

   Get_Blend_Shape_Name_Bind : Runtime.Method_Cache;

   function Get_Blend_Shape_Name
     (Self            : Godot.ImporterMesh.ImporterMesh;
      Blend_Shape_Idx : Integer) return Godot.GString is
      Blend_Shape_Idx_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Blend_Shape_Idx);
      Result : aliased Godot.GString;
   begin
      Runtime.Call (Get_Blend_Shape_Name_Bind, "ImporterMesh", "get_blend_shape_name", 844755477,
         Runtime.Not_Null (Godot.Handle (Self)), [Blend_Shape_Idx_Argument'Address], Result.Value.Native'Address);
      return Result;
   end Get_Blend_Shape_Name;

   Set_Blend_Shape_Mode_Bind : Runtime.Method_Cache;

   procedure Set_Blend_Shape_Mode (Self : Godot.ImporterMesh.ImporterMesh; Mode : Godot.Mesh.BlendShapeMode) is
      Mode_Argument : aliased constant Interfaces.Integer_64 := Godot.Mesh.BlendShapeMode'Enum_Rep (Mode);
   begin
      Runtime.Call (Set_Blend_Shape_Mode_Bind, "ImporterMesh", "set_blend_shape_mode", 227983991,
         Runtime.Not_Null (Godot.Handle (Self)), [Mode_Argument'Address], System.Null_Address);
   end Set_Blend_Shape_Mode;

   Get_Blend_Shape_Mode_Bind : Runtime.Method_Cache;

   function Get_Blend_Shape_Mode (Self : Godot.ImporterMesh.ImporterMesh) return Godot.Mesh.BlendShapeMode is
      Result : aliased Interfaces.Integer_64 := 0;
   begin
      Runtime.Call (Get_Blend_Shape_Mode_Bind, "ImporterMesh", "get_blend_shape_mode", 836485024,
         Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, Result'Address);
      return Godot.Mesh.BlendShapeMode'Enum_Val (Result);
   end Get_Blend_Shape_Mode;

   Add_Surface_Bind : Runtime.Method_Cache;

   procedure Add_Surface
     (Self           : Godot.ImporterMesh.ImporterMesh;
      Primitive      : Godot.Mesh.PrimitiveType;
      Arrays         : Godot.GArray;
      Blend_Shapes   : Godot.GArray := Godot.Empty;
      Lods           : Godot.Dictionary := Godot.Empty;
      Material_Value : Godot.Material.Material'Class;
      Name           : Godot.GString := "";
      Flags          : Interfaces.Unsigned_64 := 0) is
      Primitive_Argument : aliased constant Interfaces.Integer_64 := Godot.Mesh.PrimitiveType'Enum_Rep (Primitive);
      Material_Value_Argument : aliased constant System.Address := Godot.Handle (Material_Value);
      Flags_Argument : aliased constant Interfaces.Integer_64 := Runtime.To_Integer_64 (Flags);
   begin
      Runtime.Call (Add_Surface_Bind, "ImporterMesh", "add_surface", 1740448849,
         Runtime.Not_Null (Godot.Handle (Self)), [Primitive_Argument'Address, Arrays.Value.Native'Address,
         Blend_Shapes.Value.Native'Address, Lods.Value.Native'Address, Material_Value_Argument'Address,
         Name.Value.Native'Address, Flags_Argument'Address], System.Null_Address);
   end Add_Surface;

   procedure Add_Surface
     (Self         : Godot.ImporterMesh.ImporterMesh;
      Primitive    : Godot.Mesh.PrimitiveType;
      Arrays       : Godot.GArray;
      Blend_Shapes : Godot.GArray := Godot.Empty;
      Lods         : Godot.Dictionary := Godot.Empty;
      Name         : Godot.GString := "";
      Flags        : Interfaces.Unsigned_64 := 0) is
      Primitive_Argument : aliased constant Interfaces.Integer_64 := Godot.Mesh.PrimitiveType'Enum_Rep (Primitive);
      Material_Value_Argument : aliased constant System.Address := System.Null_Address;
      Flags_Argument : aliased constant Interfaces.Integer_64 := Runtime.To_Integer_64 (Flags);
   begin
      Runtime.Call (Add_Surface_Bind, "ImporterMesh", "add_surface", 1740448849,
         Runtime.Not_Null (Godot.Handle (Self)), [Primitive_Argument'Address, Arrays.Value.Native'Address,
         Blend_Shapes.Value.Native'Address, Lods.Value.Native'Address, Material_Value_Argument'Address,
         Name.Value.Native'Address, Flags_Argument'Address], System.Null_Address);
   end Add_Surface;

   Get_Surface_Count_Bind : Runtime.Method_Cache;

   function Get_Surface_Count (Self : Godot.ImporterMesh.ImporterMesh) return Integer is
      Result : aliased Interfaces.Integer_64 := 0;
   begin
      Runtime.Call (Get_Surface_Count_Bind, "ImporterMesh", "get_surface_count", 3905245786,
         Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, Result'Address);
      return Integer (Result);
   end Get_Surface_Count;

   Get_Surface_Primitive_Type_Bind : Runtime.Method_Cache;

   function Get_Surface_Primitive_Type
     (Self        : Godot.ImporterMesh.ImporterMesh;
      Surface_Idx : Integer) return Godot.Mesh.PrimitiveType is
      Surface_Idx_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Surface_Idx);
      Result : aliased Interfaces.Integer_64 := 0;
   begin
      Runtime.Call (Get_Surface_Primitive_Type_Bind, "ImporterMesh", "get_surface_primitive_type", 3552571330,
         Runtime.Not_Null (Godot.Handle (Self)), [Surface_Idx_Argument'Address], Result'Address);
      return Godot.Mesh.PrimitiveType'Enum_Val (Result);
   end Get_Surface_Primitive_Type;

   Get_Surface_Name_Bind : Runtime.Method_Cache;

   function Get_Surface_Name (Self : Godot.ImporterMesh.ImporterMesh; Surface_Idx : Integer) return Godot.GString is
      Surface_Idx_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Surface_Idx);
      Result : aliased Godot.GString;
   begin
      Runtime.Call (Get_Surface_Name_Bind, "ImporterMesh", "get_surface_name", 844755477,
         Runtime.Not_Null (Godot.Handle (Self)), [Surface_Idx_Argument'Address], Result.Value.Native'Address);
      return Result;
   end Get_Surface_Name;

   Get_Surface_Arrays_Bind : Runtime.Method_Cache;

   function Get_Surface_Arrays (Self : Godot.ImporterMesh.ImporterMesh; Surface_Idx : Integer) return Godot.GArray is
      Surface_Idx_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Surface_Idx);
      Result : aliased Godot.GArray;
   begin
      Runtime.Call (Get_Surface_Arrays_Bind, "ImporterMesh", "get_surface_arrays", 663333327,
         Runtime.Not_Null (Godot.Handle (Self)), [Surface_Idx_Argument'Address], Result.Value.Native'Address);
      return Result;
   end Get_Surface_Arrays;

   Get_Surface_Blend_Shape_Arrays_Bind : Runtime.Method_Cache;

   function Get_Surface_Blend_Shape_Arrays
     (Self            : Godot.ImporterMesh.ImporterMesh;
      Surface_Idx     : Integer;
      Blend_Shape_Idx : Integer) return Godot.GArray is
      Surface_Idx_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Surface_Idx);
      Blend_Shape_Idx_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Blend_Shape_Idx);
      Result : aliased Godot.GArray;
   begin
      Runtime.Call (Get_Surface_Blend_Shape_Arrays_Bind, "ImporterMesh", "get_surface_blend_shape_arrays", 2345056839,
         Runtime.Not_Null (Godot.Handle (Self)), [Surface_Idx_Argument'Address, Blend_Shape_Idx_Argument'Address],
         Result.Value.Native'Address);
      return Result;
   end Get_Surface_Blend_Shape_Arrays;

   Get_Surface_Lod_Count_Bind : Runtime.Method_Cache;

   function Get_Surface_Lod_Count (Self : Godot.ImporterMesh.ImporterMesh; Surface_Idx : Integer) return Integer is
      Surface_Idx_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Surface_Idx);
      Result : aliased Interfaces.Integer_64 := 0;
   begin
      Runtime.Call (Get_Surface_Lod_Count_Bind, "ImporterMesh", "get_surface_lod_count", 923996154,
         Runtime.Not_Null (Godot.Handle (Self)), [Surface_Idx_Argument'Address], Result'Address);
      return Integer (Result);
   end Get_Surface_Lod_Count;

   Get_Surface_Lod_Size_Bind : Runtime.Method_Cache;

   function Get_Surface_Lod_Size
     (Self        : Godot.ImporterMesh.ImporterMesh;
      Surface_Idx : Integer;
      Lod_Idx     : Integer) return Float is
      Surface_Idx_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Surface_Idx);
      Lod_Idx_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Lod_Idx);
      Result : aliased Long_Float := 0.0;
   begin
      Runtime.Call (Get_Surface_Lod_Size_Bind, "ImporterMesh", "get_surface_lod_size", 3085491603,
         Runtime.Not_Null (Godot.Handle (Self)), [Surface_Idx_Argument'Address, Lod_Idx_Argument'Address],
         Result'Address);
      return Float (Result);
   end Get_Surface_Lod_Size;

   Get_Surface_Lod_Indices_Bind : Runtime.Method_Cache;

   function Get_Surface_Lod_Indices
     (Self        : Godot.ImporterMesh.ImporterMesh;
      Surface_Idx : Integer;
      Lod_Idx     : Integer) return Godot.PackedInt32Array is
      Surface_Idx_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Surface_Idx);
      Lod_Idx_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Lod_Idx);
      Result : aliased Godot.PackedInt32Array;
   begin
      Runtime.Call (Get_Surface_Lod_Indices_Bind, "ImporterMesh", "get_surface_lod_indices", 1265128013,
         Runtime.Not_Null (Godot.Handle (Self)), [Surface_Idx_Argument'Address, Lod_Idx_Argument'Address],
         Result.Value.Native'Address);
      return Result;
   end Get_Surface_Lod_Indices;

   Get_Surface_Material_Bind : Runtime.Method_Cache;

   function Get_Surface_Material
     (Self        : Godot.ImporterMesh.ImporterMesh;
      Surface_Idx : Integer) return Godot.Material.Material'Class is
      Surface_Idx_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Surface_Idx);
      Result : aliased System.Address := System.Null_Address;
   begin
      Runtime.Call (Get_Surface_Material_Bind, "ImporterMesh", "get_surface_material", 2897466400,
         Runtime.Not_Null (Godot.Handle (Self)), [Surface_Idx_Argument'Address], Result'Address);
      return Godot.Material.Material'Class (Runtime.Wrap (Result, Godot.Material.Material'Tag, Owned => True));
   end Get_Surface_Material;

   Get_Surface_Format_Bind : Runtime.Method_Cache;

   function Get_Surface_Format
     (Self        : Godot.ImporterMesh.ImporterMesh;
      Surface_Idx : Integer) return Interfaces.Unsigned_64 is
      Surface_Idx_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Surface_Idx);
      Result : aliased Interfaces.Integer_64 := 0;
   begin
      Runtime.Call (Get_Surface_Format_Bind, "ImporterMesh", "get_surface_format", 923996154,
         Runtime.Not_Null (Godot.Handle (Self)), [Surface_Idx_Argument'Address], Result'Address);
      return Runtime.To_Unsigned_64 (Result);
   end Get_Surface_Format;

   Set_Surface_Name_Bind : Runtime.Method_Cache;

   procedure Set_Surface_Name
     (Self        : Godot.ImporterMesh.ImporterMesh;
      Surface_Idx : Integer;
      Name        : Godot.GString) is
      Surface_Idx_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Surface_Idx);
   begin
      Runtime.Call (Set_Surface_Name_Bind, "ImporterMesh", "set_surface_name", 501894301,
         Runtime.Not_Null (Godot.Handle (Self)), [Surface_Idx_Argument'Address, Name.Value.Native'Address],
         System.Null_Address);
   end Set_Surface_Name;

   Set_Surface_Material_Bind : Runtime.Method_Cache;

   procedure Set_Surface_Material
     (Self           : Godot.ImporterMesh.ImporterMesh;
      Surface_Idx    : Integer;
      Material_Value : Godot.Material.Material'Class) is
      Surface_Idx_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Surface_Idx);
      Material_Value_Argument : aliased constant System.Address := Godot.Handle (Material_Value);
   begin
      Runtime.Call (Set_Surface_Material_Bind, "ImporterMesh", "set_surface_material", 3671737478,
         Runtime.Not_Null (Godot.Handle (Self)), [Surface_Idx_Argument'Address, Material_Value_Argument'Address],
         System.Null_Address);
   end Set_Surface_Material;

   Generate_Lods_Bind : Runtime.Method_Cache;

   procedure Generate_Lods
     (Self                 : Godot.ImporterMesh.ImporterMesh;
      Normal_Merge_Angle   : Float;
      Normal_Split_Angle   : Float;
      Bone_Transform_Array : Godot.GArray) is
      Normal_Merge_Angle_Argument : aliased constant Long_Float := Long_Float (Normal_Merge_Angle);
      Normal_Split_Angle_Argument : aliased constant Long_Float := Long_Float (Normal_Split_Angle);
   begin
      Runtime.Call (Generate_Lods_Bind, "ImporterMesh", "generate_lods", 2491878677,
         Runtime.Not_Null (Godot.Handle (Self)), [Normal_Merge_Angle_Argument'Address,
         Normal_Split_Angle_Argument'Address, Bone_Transform_Array.Value.Native'Address], System.Null_Address);
   end Generate_Lods;

   Get_Mesh_Bind : Runtime.Method_Cache;

   function Get_Mesh
     (Self      : Godot.ImporterMesh.ImporterMesh;
      Base_Mesh : Godot.ArrayMesh.ArrayMesh'Class) return Godot.ArrayMesh.ArrayMesh'Class is
      Base_Mesh_Argument : aliased constant System.Address := Godot.Handle (Base_Mesh);
      Result : aliased System.Address := System.Null_Address;
   begin
      Runtime.Call (Get_Mesh_Bind, "ImporterMesh", "get_mesh", 1457573577, Runtime.Not_Null (Godot.Handle (Self)),
         [Base_Mesh_Argument'Address], Result'Address);
      return Godot.ArrayMesh.ArrayMesh'Class (Runtime.Wrap (Result, Godot.ArrayMesh.ArrayMesh'Tag, Owned => True));
   end Get_Mesh;

   function Get_Mesh (Self : Godot.ImporterMesh.ImporterMesh) return Godot.ArrayMesh.ArrayMesh'Class is
      Base_Mesh_Argument : aliased constant System.Address := System.Null_Address;
      Result : aliased System.Address := System.Null_Address;
   begin
      Runtime.Call (Get_Mesh_Bind, "ImporterMesh", "get_mesh", 1457573577, Runtime.Not_Null (Godot.Handle (Self)),
         [Base_Mesh_Argument'Address], Result'Address);
      return Godot.ArrayMesh.ArrayMesh'Class (Runtime.Wrap (Result, Godot.ArrayMesh.ArrayMesh'Tag, Owned => True));
   end Get_Mesh;

   From_Mesh_Bind : Runtime.Method_Cache;

   function From_Mesh (Mesh_Value : Godot.Mesh.Mesh'Class) return Godot.ImporterMesh.ImporterMesh'Class is
      Mesh_Value_Argument : aliased constant System.Address := Godot.Handle (Mesh_Value);
      Result : aliased System.Address := System.Null_Address;
   begin
      Runtime.Call (From_Mesh_Bind, "ImporterMesh", "from_mesh", 283226343, System.Null_Address,
         [Mesh_Value_Argument'Address], Result'Address);
      return Godot.ImporterMesh.ImporterMesh'Class (Runtime.Wrap (Result, Godot.ImporterMesh.ImporterMesh'Tag,
         Owned => True));
   end From_Mesh;

   Clear_Bind : Runtime.Method_Cache;

   procedure Clear (Self : Godot.ImporterMesh.ImporterMesh) is
   begin
      Runtime.Call (Clear_Bind, "ImporterMesh", "clear", 3218959716, Runtime.Not_Null (Godot.Handle (Self)),
         Runtime.NO_ARGUMENTS, System.Null_Address);
   end Clear;

   Set_Lightmap_Size_Hint_Bind : Runtime.Method_Cache;

   procedure Set_Lightmap_Size_Hint (Self : Godot.ImporterMesh.ImporterMesh; Size : Godot.Vector2i) is
      Size_Argument : aliased constant Godot.Vector2i := Size;
   begin
      Runtime.Call (Set_Lightmap_Size_Hint_Bind, "ImporterMesh", "set_lightmap_size_hint", 1130785943,
         Runtime.Not_Null (Godot.Handle (Self)), [Size_Argument'Address], System.Null_Address);
   end Set_Lightmap_Size_Hint;

   Get_Lightmap_Size_Hint_Bind : Runtime.Method_Cache;

   function Get_Lightmap_Size_Hint (Self : Godot.ImporterMesh.ImporterMesh) return Godot.Vector2i is
      Result : aliased Godot.Vector2i;
   begin
      Runtime.Call (Get_Lightmap_Size_Hint_Bind, "ImporterMesh", "get_lightmap_size_hint", 3690982128,
         Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, Result'Address);
      return Result;
   end Get_Lightmap_Size_Hint;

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
      Runtime.Register_Class ("ImporterMesh", Godot.ImporterMesh.ImporterMesh'Tag, Make'Access, Counted => True);
   end Register;

begin
   Register;
end Godot.ImporterMesh;
