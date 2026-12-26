--  GENERATED from extension_api.json by tools/generate.py. DO NOT EDIT.
--  Regenerate with: make generate

with Godot.ArrayMesh;
with Godot.Material;
with Godot.Runtime;
with System;
with Ada.Unchecked_Deallocation;
with System.Address_To_Access_Conversions;
with Godot.Registry;

package body Godot.MeshDataTool is

   pragma Warnings (Off, "use clause for type*");
   use type Interfaces.Integer_64;
   use type Interfaces.Unsigned_8;
   pragma Warnings (On, "use clause for type*");

   function Make (Handle : System.Address; Counted : Boolean) return Godot.Wrapper'Class is
   begin
      return Result : Godot.MeshDataTool.MeshDataTool do
         Godot.Wrapper (Result).Handle := Handle;
         Godot.Wrapper (Result).Counted := Counted;
      end return;
   end Make;

   function Create return MeshDataTool'Class is
   begin
      return MeshDataTool'Class (Runtime.Construct_Object ("MeshDataTool", MeshDataTool'Tag));
   end Create;

   Clear_Bind : Runtime.Method_Cache;

   procedure Clear (Self : Godot.MeshDataTool.MeshDataTool) is
   begin
      Runtime.Call (Clear_Bind, "MeshDataTool", "clear", 3218959716, Runtime.Not_Null (Godot.Handle (Self)),
         Runtime.NO_ARGUMENTS, System.Null_Address);
   end Clear;

   Create_From_Surface_Bind : Runtime.Method_Cache;

   function Create_From_Surface
     (Self    : Godot.MeshDataTool.MeshDataTool;
      Mesh    : Godot.ArrayMesh.ArrayMesh'Class;
      Surface : Integer) return Godot.Global_Scope.Error is
      Mesh_Argument : aliased constant System.Address := Godot.Handle (Mesh);
      Surface_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Surface);
      Result : aliased Interfaces.Integer_64 := 0;
   begin
      Runtime.Call (Create_From_Surface_Bind, "MeshDataTool", "create_from_surface", 2727020678,
         Runtime.Not_Null (Godot.Handle (Self)), [Mesh_Argument'Address, Surface_Argument'Address], Result'Address);
      return Godot.Global_Scope.Error'Enum_Val (Result);
   end Create_From_Surface;

   procedure Create_From_Surface
     (Self    : Godot.MeshDataTool.MeshDataTool;
      Mesh    : Godot.ArrayMesh.ArrayMesh'Class;
      Surface : Integer) is
      Status_Of_Call : constant Godot.Global_Scope.Error := Create_From_Surface (Self => Self, Mesh => Mesh,
        Surface => Surface);
   begin
      if Godot.Global_Scope."/=" (Status_Of_Call, Godot.Global_Scope.OK) then
         raise Godot_Error with "MeshDataTool.create_from_surface: " & Status_Of_Call'Image;
      end if;
   end Create_From_Surface;

   Commit_To_Surface_Bind : Runtime.Method_Cache;

   function Commit_To_Surface
     (Self              : Godot.MeshDataTool.MeshDataTool;
      Mesh              : Godot.ArrayMesh.ArrayMesh'Class;
      Compression_Flags : Interfaces.Unsigned_64 := 0) return Godot.Global_Scope.Error is
      Mesh_Argument : aliased constant System.Address := Godot.Handle (Mesh);
      Compression_Flags_Argument : aliased constant Interfaces.Integer_64 := Runtime.To_Integer_64 (Compression_Flags);
      Result : aliased Interfaces.Integer_64 := 0;
   begin
      Runtime.Call (Commit_To_Surface_Bind, "MeshDataTool", "commit_to_surface", 2021686445,
         Runtime.Not_Null (Godot.Handle (Self)), [Mesh_Argument'Address, Compression_Flags_Argument'Address],
         Result'Address);
      return Godot.Global_Scope.Error'Enum_Val (Result);
   end Commit_To_Surface;

   procedure Commit_To_Surface
     (Self              : Godot.MeshDataTool.MeshDataTool;
      Mesh              : Godot.ArrayMesh.ArrayMesh'Class;
      Compression_Flags : Interfaces.Unsigned_64 := 0) is
      Status_Of_Call : constant Godot.Global_Scope.Error := Commit_To_Surface (Self => Self, Mesh => Mesh,
        Compression_Flags => Compression_Flags);
   begin
      if Godot.Global_Scope."/=" (Status_Of_Call, Godot.Global_Scope.OK) then
         raise Godot_Error with "MeshDataTool.commit_to_surface: " & Status_Of_Call'Image;
      end if;
   end Commit_To_Surface;

   Get_Format_Bind : Runtime.Method_Cache;

   function Get_Format (Self : Godot.MeshDataTool.MeshDataTool) return Interfaces.Unsigned_64 is
      Result : aliased Interfaces.Integer_64 := 0;
   begin
      Runtime.Call (Get_Format_Bind, "MeshDataTool", "get_format", 3905245786, Runtime.Not_Null (Godot.Handle (Self)),
         Runtime.NO_ARGUMENTS, Result'Address);
      return Runtime.To_Unsigned_64 (Result);
   end Get_Format;

   Get_Vertex_Count_Bind : Runtime.Method_Cache;

   function Get_Vertex_Count (Self : Godot.MeshDataTool.MeshDataTool) return Integer is
      Result : aliased Interfaces.Integer_64 := 0;
   begin
      Runtime.Call (Get_Vertex_Count_Bind, "MeshDataTool", "get_vertex_count", 3905245786,
         Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, Result'Address);
      return Integer (Result);
   end Get_Vertex_Count;

   Get_Edge_Count_Bind : Runtime.Method_Cache;

   function Get_Edge_Count (Self : Godot.MeshDataTool.MeshDataTool) return Integer is
      Result : aliased Interfaces.Integer_64 := 0;
   begin
      Runtime.Call (Get_Edge_Count_Bind, "MeshDataTool", "get_edge_count", 3905245786,
         Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, Result'Address);
      return Integer (Result);
   end Get_Edge_Count;

   Get_Face_Count_Bind : Runtime.Method_Cache;

   function Get_Face_Count (Self : Godot.MeshDataTool.MeshDataTool) return Integer is
      Result : aliased Interfaces.Integer_64 := 0;
   begin
      Runtime.Call (Get_Face_Count_Bind, "MeshDataTool", "get_face_count", 3905245786,
         Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, Result'Address);
      return Integer (Result);
   end Get_Face_Count;

   Set_Vertex_Bind : Runtime.Method_Cache;

   procedure Set_Vertex
     (Self   : Godot.MeshDataTool.MeshDataTool;
      Idx    : Integer;
      Vertex : Godot.Vector3) is
      Idx_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Idx);
      Vertex_Argument : aliased constant Godot.Vector3 := Vertex;
   begin
      Runtime.Call (Set_Vertex_Bind, "MeshDataTool", "set_vertex", 1530502735, Runtime.Not_Null (Godot.Handle (Self)),
         [Idx_Argument'Address, Vertex_Argument'Address], System.Null_Address);
   end Set_Vertex;

   Get_Vertex_Bind : Runtime.Method_Cache;

   function Get_Vertex (Self : Godot.MeshDataTool.MeshDataTool; Idx : Integer) return Godot.Vector3 is
      Idx_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Idx);
      Result : aliased Godot.Vector3;
   begin
      Runtime.Call (Get_Vertex_Bind, "MeshDataTool", "get_vertex", 711720468, Runtime.Not_Null (Godot.Handle (Self)),
         [Idx_Argument'Address], Result'Address);
      return Result;
   end Get_Vertex;

   Set_Vertex_Normal_Bind : Runtime.Method_Cache;

   procedure Set_Vertex_Normal
     (Self   : Godot.MeshDataTool.MeshDataTool;
      Idx    : Integer;
      Normal : Godot.Vector3) is
      Idx_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Idx);
      Normal_Argument : aliased constant Godot.Vector3 := Normal;
   begin
      Runtime.Call (Set_Vertex_Normal_Bind, "MeshDataTool", "set_vertex_normal", 1530502735,
         Runtime.Not_Null (Godot.Handle (Self)), [Idx_Argument'Address, Normal_Argument'Address], System.Null_Address);
   end Set_Vertex_Normal;

   Get_Vertex_Normal_Bind : Runtime.Method_Cache;

   function Get_Vertex_Normal (Self : Godot.MeshDataTool.MeshDataTool; Idx : Integer) return Godot.Vector3 is
      Idx_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Idx);
      Result : aliased Godot.Vector3;
   begin
      Runtime.Call (Get_Vertex_Normal_Bind, "MeshDataTool", "get_vertex_normal", 711720468,
         Runtime.Not_Null (Godot.Handle (Self)), [Idx_Argument'Address], Result'Address);
      return Result;
   end Get_Vertex_Normal;

   Set_Vertex_Tangent_Bind : Runtime.Method_Cache;

   procedure Set_Vertex_Tangent
     (Self    : Godot.MeshDataTool.MeshDataTool;
      Idx     : Integer;
      Tangent : Godot.Plane) is
      Idx_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Idx);
      Tangent_Argument : aliased constant Godot.Plane := Tangent;
   begin
      Runtime.Call (Set_Vertex_Tangent_Bind, "MeshDataTool", "set_vertex_tangent", 1104099133,
         Runtime.Not_Null (Godot.Handle (Self)), [Idx_Argument'Address, Tangent_Argument'Address], System.Null_Address);
   end Set_Vertex_Tangent;

   Get_Vertex_Tangent_Bind : Runtime.Method_Cache;

   function Get_Vertex_Tangent (Self : Godot.MeshDataTool.MeshDataTool; Idx : Integer) return Godot.Plane is
      Idx_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Idx);
      Result : aliased Godot.Plane;
   begin
      Runtime.Call (Get_Vertex_Tangent_Bind, "MeshDataTool", "get_vertex_tangent", 1372055458,
         Runtime.Not_Null (Godot.Handle (Self)), [Idx_Argument'Address], Result'Address);
      return Result;
   end Get_Vertex_Tangent;

   Set_Vertex_Uv_Bind : Runtime.Method_Cache;

   procedure Set_Vertex_Uv
     (Self : Godot.MeshDataTool.MeshDataTool;
      Idx  : Integer;
      Uv   : Godot.Vector2) is
      Idx_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Idx);
      Uv_Argument : aliased constant Godot.Vector2 := Uv;
   begin
      Runtime.Call (Set_Vertex_Uv_Bind, "MeshDataTool", "set_vertex_uv", 163021252,
         Runtime.Not_Null (Godot.Handle (Self)), [Idx_Argument'Address, Uv_Argument'Address], System.Null_Address);
   end Set_Vertex_Uv;

   Get_Vertex_Uv_Bind : Runtime.Method_Cache;

   function Get_Vertex_Uv (Self : Godot.MeshDataTool.MeshDataTool; Idx : Integer) return Godot.Vector2 is
      Idx_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Idx);
      Result : aliased Godot.Vector2;
   begin
      Runtime.Call (Get_Vertex_Uv_Bind, "MeshDataTool", "get_vertex_uv", 2299179447,
         Runtime.Not_Null (Godot.Handle (Self)), [Idx_Argument'Address], Result'Address);
      return Result;
   end Get_Vertex_Uv;

   Set_Vertex_Uv_2_Bind : Runtime.Method_Cache;

   procedure Set_Vertex_Uv_2
     (Self : Godot.MeshDataTool.MeshDataTool;
      Idx  : Integer;
      Uv_2 : Godot.Vector2) is
      Idx_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Idx);
      Uv_2_Argument : aliased constant Godot.Vector2 := Uv_2;
   begin
      Runtime.Call (Set_Vertex_Uv_2_Bind, "MeshDataTool", "set_vertex_uv2", 163021252,
         Runtime.Not_Null (Godot.Handle (Self)), [Idx_Argument'Address, Uv_2_Argument'Address], System.Null_Address);
   end Set_Vertex_Uv_2;

   Get_Vertex_Uv_2_Bind : Runtime.Method_Cache;

   function Get_Vertex_Uv_2 (Self : Godot.MeshDataTool.MeshDataTool; Idx : Integer) return Godot.Vector2 is
      Idx_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Idx);
      Result : aliased Godot.Vector2;
   begin
      Runtime.Call (Get_Vertex_Uv_2_Bind, "MeshDataTool", "get_vertex_uv2", 2299179447,
         Runtime.Not_Null (Godot.Handle (Self)), [Idx_Argument'Address], Result'Address);
      return Result;
   end Get_Vertex_Uv_2;

   Set_Vertex_Color_Bind : Runtime.Method_Cache;

   procedure Set_Vertex_Color
     (Self        : Godot.MeshDataTool.MeshDataTool;
      Idx         : Integer;
      Color_Value : Godot.Color) is
      Idx_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Idx);
      Color_Value_Argument : aliased constant Godot.Color := Color_Value;
   begin
      Runtime.Call (Set_Vertex_Color_Bind, "MeshDataTool", "set_vertex_color", 2878471219,
         Runtime.Not_Null (Godot.Handle (Self)), [Idx_Argument'Address, Color_Value_Argument'Address],
         System.Null_Address);
   end Set_Vertex_Color;

   Get_Vertex_Color_Bind : Runtime.Method_Cache;

   function Get_Vertex_Color (Self : Godot.MeshDataTool.MeshDataTool; Idx : Integer) return Godot.Color is
      Idx_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Idx);
      Result : aliased Godot.Color;
   begin
      Runtime.Call (Get_Vertex_Color_Bind, "MeshDataTool", "get_vertex_color", 3457211756,
         Runtime.Not_Null (Godot.Handle (Self)), [Idx_Argument'Address], Result'Address);
      return Result;
   end Get_Vertex_Color;

   Set_Vertex_Bones_Bind : Runtime.Method_Cache;

   procedure Set_Vertex_Bones
     (Self  : Godot.MeshDataTool.MeshDataTool;
      Idx   : Integer;
      Bones : Godot.PackedInt32Array) is
      Idx_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Idx);
   begin
      Runtime.Call (Set_Vertex_Bones_Bind, "MeshDataTool", "set_vertex_bones", 3500328261,
         Runtime.Not_Null (Godot.Handle (Self)), [Idx_Argument'Address, Bones.Value.Native'Address],
         System.Null_Address);
   end Set_Vertex_Bones;

   Get_Vertex_Bones_Bind : Runtime.Method_Cache;

   function Get_Vertex_Bones (Self : Godot.MeshDataTool.MeshDataTool; Idx : Integer) return Godot.PackedInt32Array is
      Idx_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Idx);
      Result : aliased Godot.PackedInt32Array;
   begin
      Runtime.Call (Get_Vertex_Bones_Bind, "MeshDataTool", "get_vertex_bones", 1706082319,
         Runtime.Not_Null (Godot.Handle (Self)), [Idx_Argument'Address], Result.Value.Native'Address);
      return Result;
   end Get_Vertex_Bones;

   Set_Vertex_Weights_Bind : Runtime.Method_Cache;

   procedure Set_Vertex_Weights
     (Self    : Godot.MeshDataTool.MeshDataTool;
      Idx     : Integer;
      Weights : Godot.PackedFloat32Array) is
      Idx_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Idx);
   begin
      Runtime.Call (Set_Vertex_Weights_Bind, "MeshDataTool", "set_vertex_weights", 1345852415,
         Runtime.Not_Null (Godot.Handle (Self)), [Idx_Argument'Address, Weights.Value.Native'Address],
         System.Null_Address);
   end Set_Vertex_Weights;

   Get_Vertex_Weights_Bind : Runtime.Method_Cache;

   function Get_Vertex_Weights
     (Self : Godot.MeshDataTool.MeshDataTool;
      Idx  : Integer) return Godot.PackedFloat32Array is
      Idx_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Idx);
      Result : aliased Godot.PackedFloat32Array;
   begin
      Runtime.Call (Get_Vertex_Weights_Bind, "MeshDataTool", "get_vertex_weights", 1542882410,
         Runtime.Not_Null (Godot.Handle (Self)), [Idx_Argument'Address], Result.Value.Native'Address);
      return Result;
   end Get_Vertex_Weights;

   Set_Vertex_Meta_Bind : Runtime.Method_Cache;

   procedure Set_Vertex_Meta
     (Self : Godot.MeshDataTool.MeshDataTool;
      Idx  : Integer;
      Meta : Godot.Variant) is
      Idx_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Idx);
   begin
      Runtime.Call (Set_Vertex_Meta_Bind, "MeshDataTool", "set_vertex_meta", 2152698145,
         Runtime.Not_Null (Godot.Handle (Self)), [Idx_Argument'Address, Meta.Value.Native'Address],
         System.Null_Address);
   end Set_Vertex_Meta;

   Get_Vertex_Meta_Bind : Runtime.Method_Cache;

   function Get_Vertex_Meta (Self : Godot.MeshDataTool.MeshDataTool; Idx : Integer) return Godot.Variant is
      Idx_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Idx);
      Result : aliased Godot.Variant;
   begin
      Runtime.Call (Get_Vertex_Meta_Bind, "MeshDataTool", "get_vertex_meta", 4227898402,
         Runtime.Not_Null (Godot.Handle (Self)), [Idx_Argument'Address], Result.Value.Native'Address);
      return Result;
   end Get_Vertex_Meta;

   Get_Vertex_Edges_Bind : Runtime.Method_Cache;

   function Get_Vertex_Edges (Self : Godot.MeshDataTool.MeshDataTool; Idx : Integer) return Godot.PackedInt32Array is
      Idx_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Idx);
      Result : aliased Godot.PackedInt32Array;
   begin
      Runtime.Call (Get_Vertex_Edges_Bind, "MeshDataTool", "get_vertex_edges", 1706082319,
         Runtime.Not_Null (Godot.Handle (Self)), [Idx_Argument'Address], Result.Value.Native'Address);
      return Result;
   end Get_Vertex_Edges;

   Get_Vertex_Faces_Bind : Runtime.Method_Cache;

   function Get_Vertex_Faces (Self : Godot.MeshDataTool.MeshDataTool; Idx : Integer) return Godot.PackedInt32Array is
      Idx_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Idx);
      Result : aliased Godot.PackedInt32Array;
   begin
      Runtime.Call (Get_Vertex_Faces_Bind, "MeshDataTool", "get_vertex_faces", 1706082319,
         Runtime.Not_Null (Godot.Handle (Self)), [Idx_Argument'Address], Result.Value.Native'Address);
      return Result;
   end Get_Vertex_Faces;

   Get_Edge_Vertex_Bind : Runtime.Method_Cache;

   function Get_Edge_Vertex
     (Self   : Godot.MeshDataTool.MeshDataTool;
      Idx    : Integer;
      Vertex : Integer) return Integer is
      Idx_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Idx);
      Vertex_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Vertex);
      Result : aliased Interfaces.Integer_64 := 0;
   begin
      Runtime.Call (Get_Edge_Vertex_Bind, "MeshDataTool", "get_edge_vertex", 3175239445,
         Runtime.Not_Null (Godot.Handle (Self)), [Idx_Argument'Address, Vertex_Argument'Address], Result'Address);
      return Integer (Result);
   end Get_Edge_Vertex;

   Get_Edge_Faces_Bind : Runtime.Method_Cache;

   function Get_Edge_Faces (Self : Godot.MeshDataTool.MeshDataTool; Idx : Integer) return Godot.PackedInt32Array is
      Idx_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Idx);
      Result : aliased Godot.PackedInt32Array;
   begin
      Runtime.Call (Get_Edge_Faces_Bind, "MeshDataTool", "get_edge_faces", 1706082319,
         Runtime.Not_Null (Godot.Handle (Self)), [Idx_Argument'Address], Result.Value.Native'Address);
      return Result;
   end Get_Edge_Faces;

   Set_Edge_Meta_Bind : Runtime.Method_Cache;

   procedure Set_Edge_Meta
     (Self : Godot.MeshDataTool.MeshDataTool;
      Idx  : Integer;
      Meta : Godot.Variant) is
      Idx_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Idx);
   begin
      Runtime.Call (Set_Edge_Meta_Bind, "MeshDataTool", "set_edge_meta", 2152698145,
         Runtime.Not_Null (Godot.Handle (Self)), [Idx_Argument'Address, Meta.Value.Native'Address],
         System.Null_Address);
   end Set_Edge_Meta;

   Get_Edge_Meta_Bind : Runtime.Method_Cache;

   function Get_Edge_Meta (Self : Godot.MeshDataTool.MeshDataTool; Idx : Integer) return Godot.Variant is
      Idx_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Idx);
      Result : aliased Godot.Variant;
   begin
      Runtime.Call (Get_Edge_Meta_Bind, "MeshDataTool", "get_edge_meta", 4227898402,
         Runtime.Not_Null (Godot.Handle (Self)), [Idx_Argument'Address], Result.Value.Native'Address);
      return Result;
   end Get_Edge_Meta;

   Get_Face_Vertex_Bind : Runtime.Method_Cache;

   function Get_Face_Vertex
     (Self   : Godot.MeshDataTool.MeshDataTool;
      Idx    : Integer;
      Vertex : Integer) return Integer is
      Idx_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Idx);
      Vertex_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Vertex);
      Result : aliased Interfaces.Integer_64 := 0;
   begin
      Runtime.Call (Get_Face_Vertex_Bind, "MeshDataTool", "get_face_vertex", 3175239445,
         Runtime.Not_Null (Godot.Handle (Self)), [Idx_Argument'Address, Vertex_Argument'Address], Result'Address);
      return Integer (Result);
   end Get_Face_Vertex;

   Get_Face_Edge_Bind : Runtime.Method_Cache;

   function Get_Face_Edge
     (Self : Godot.MeshDataTool.MeshDataTool;
      Idx  : Integer;
      Edge : Integer) return Integer is
      Idx_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Idx);
      Edge_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Edge);
      Result : aliased Interfaces.Integer_64 := 0;
   begin
      Runtime.Call (Get_Face_Edge_Bind, "MeshDataTool", "get_face_edge", 3175239445,
         Runtime.Not_Null (Godot.Handle (Self)), [Idx_Argument'Address, Edge_Argument'Address], Result'Address);
      return Integer (Result);
   end Get_Face_Edge;

   Set_Face_Meta_Bind : Runtime.Method_Cache;

   procedure Set_Face_Meta
     (Self : Godot.MeshDataTool.MeshDataTool;
      Idx  : Integer;
      Meta : Godot.Variant) is
      Idx_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Idx);
   begin
      Runtime.Call (Set_Face_Meta_Bind, "MeshDataTool", "set_face_meta", 2152698145,
         Runtime.Not_Null (Godot.Handle (Self)), [Idx_Argument'Address, Meta.Value.Native'Address],
         System.Null_Address);
   end Set_Face_Meta;

   Get_Face_Meta_Bind : Runtime.Method_Cache;

   function Get_Face_Meta (Self : Godot.MeshDataTool.MeshDataTool; Idx : Integer) return Godot.Variant is
      Idx_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Idx);
      Result : aliased Godot.Variant;
   begin
      Runtime.Call (Get_Face_Meta_Bind, "MeshDataTool", "get_face_meta", 4227898402,
         Runtime.Not_Null (Godot.Handle (Self)), [Idx_Argument'Address], Result.Value.Native'Address);
      return Result;
   end Get_Face_Meta;

   Get_Face_Normal_Bind : Runtime.Method_Cache;

   function Get_Face_Normal (Self : Godot.MeshDataTool.MeshDataTool; Idx : Integer) return Godot.Vector3 is
      Idx_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Idx);
      Result : aliased Godot.Vector3;
   begin
      Runtime.Call (Get_Face_Normal_Bind, "MeshDataTool", "get_face_normal", 711720468,
         Runtime.Not_Null (Godot.Handle (Self)), [Idx_Argument'Address], Result'Address);
      return Result;
   end Get_Face_Normal;

   Set_Material_Bind : Runtime.Method_Cache;

   procedure Set_Material (Self : Godot.MeshDataTool.MeshDataTool; Material_Value : Godot.Material.Material'Class) is
      Material_Value_Argument : aliased constant System.Address := Godot.Handle (Material_Value);
   begin
      Runtime.Call (Set_Material_Bind, "MeshDataTool", "set_material", 2757459619,
         Runtime.Not_Null (Godot.Handle (Self)), [Material_Value_Argument'Address], System.Null_Address);
   end Set_Material;

   Get_Material_Bind : Runtime.Method_Cache;

   function Get_Material (Self : Godot.MeshDataTool.MeshDataTool) return Godot.Material.Material'Class is
      Result : aliased System.Address := System.Null_Address;
   begin
      Runtime.Call (Get_Material_Bind, "MeshDataTool", "get_material", 5934680,
         Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, Result'Address);
      return Godot.Material.Material'Class (Runtime.Wrap (Result, Godot.Material.Material'Tag, Owned => True));
   end Get_Material;

   package body Extension is

      package Conversions is new System.Address_To_Access_Conversions (Extended);
      procedure Deallocate is new Ada.Unchecked_Deallocation (Extended, Conversions.Object_Pointer);

      Class : Registry.Class_Access;

      --  The typed generics' registrations, run by Register; or at once, for one instantiated after it.
      type Registration is access procedure;
      type Queued;
      type Queued_Access is access Queued;
      type Queued is record
         Run  : Registration;
         Next : Queued_Access;
      end record;
      First_Queued, Last_Queued : Queued_Access;

      procedure Enqueue (Run : Registration) is
         Item : constant Queued_Access := new Queued'(Run => Run, Next => null);
      begin
         if Last_Queued = null then
            First_Queued := Item;
         else
            Last_Queued.Next := Item;
         end if;
         Last_Queued := Item;
         if Registry."/=" (Class, null) then
            Run.all;
         end if;
      end Enqueue;

      procedure Run_Queued is
         Item : Queued_Access := First_Queued;
      begin
         while Item /= null loop
            Item.Run.all;
            Item := Item.Next;
         end loop;
      end Run_Queued;

      function New_Instance (Object : System.Address) return System.Address is
         Instance : constant Conversions.Object_Pointer := new Extended;
      begin
         Godot.Wrapper (Instance.all).Handle := Object;
         return Conversions.To_Address (Instance);
      end New_Instance;

      pragma Warnings (Off, "*is not modified, could be declared constant");
      Notification_Callback : access procedure (Self : in out Extended; What : Integer) := Notification;
      pragma Warnings (On, "*is not modified, could be declared constant");

      procedure Notify (Instance : System.Address; What : Integer) is
      begin
         Notification_Callback (Conversions.To_Pointer (Instance).all, What);
      end Notify;

      procedure Free_Instance (Instance : System.Address) is
         Pointer : Conversions.Object_Pointer := Conversions.To_Pointer (Instance);
      begin
         Godot.Wrapper (Pointer.all).Handle := System.Null_Address;
         Deallocate (Pointer);
      end Free_Instance;


      procedure Register is
      begin
         Class := Registry.New_Class (Name, "MeshDataTool", New_Instance'Unrestricted_Access,
           Free_Instance'Unrestricted_Access, Runs_In_Editor);
         if Notification /= null then
            Registry.Set_Notification (Class, Notify'Unrestricted_Access);
         end if;
         Registry.Register (Class);
         Run_Queued;
      end Register;

      procedure Add_Signal
        (Signal    : Standard.String;
         Arguments : Godot.Signals.Argument_List := Godot.Signals.NO_ARGUMENTS) is
      begin
         Registry.Add_Signal (Class, Signal, Arguments);
      end Add_Signal;

      type Method_Handler is new Godot.Callables.Handler with record
         Object : System.Address;
         Run    : Method;
      end record;

      overriding procedure Call
        (Self : in out Method_Handler; Arguments : Godot.Variant_Array; Result : in out Godot.Variant);

      overriding procedure Call
        (Self : in out Method_Handler; Arguments : Godot.Variant_Array; Result : in out Godot.Variant)
      is
         pragma Unreferenced (Result);
         Instance : constant System.Address := Registry.Instance_Of (Self.Object, Class);
      begin
         if System."=" (Instance, System.Null_Address) then
            raise Godot.Godot_Error with Name & ": the object of this Callable is gone";
         end if;
         Self.Run (Conversions.To_Pointer (Instance).all, Arguments);
      end Call;

      type Procedure_Binding is new Registry.Method_Binding with record
         Call : Method;
      end record;

      overriding procedure Invoke
        (Self      : Procedure_Binding;
         Instance  : System.Address;
         Arguments : Godot.Variant_Array;
         Result    : in out Godot.Variant);

      overriding procedure Invoke
        (Self      : Procedure_Binding;
         Instance  : System.Address;
         Arguments : Godot.Variant_Array;
         Result    : in out Godot.Variant)
      is
         pragma Unreferenced (Result);
      begin
         Self.Call (Conversions.To_Pointer (Instance).all, Arguments);
      end Invoke;

      type Function_Binding is new Registry.Method_Binding with record
         Call : Function_Method;
      end record;

      overriding procedure Invoke
        (Self      : Function_Binding;
         Instance  : System.Address;
         Arguments : Godot.Variant_Array;
         Result    : in out Godot.Variant);

      overriding procedure Invoke
        (Self      : Function_Binding;
         Instance  : System.Address;
         Arguments : Godot.Variant_Array;
         Result    : in out Godot.Variant) is
      begin
         Self.Call (Conversions.To_Pointer (Instance).all, Arguments, Result);
      end Invoke;

      type Getter_Binding is new Registry.Method_Binding with record
         Get : Getter;
      end record;

      overriding procedure Invoke
        (Self      : Getter_Binding;
         Instance  : System.Address;
         Arguments : Godot.Variant_Array;
         Result    : in out Godot.Variant);

      overriding procedure Invoke
        (Self      : Getter_Binding;
         Instance  : System.Address;
         Arguments : Godot.Variant_Array;
         Result    : in out Godot.Variant)
      is
         pragma Unreferenced (Arguments);
      begin
         Result := Self.Get (Conversions.To_Pointer (Instance).all);
      end Invoke;

      type Setter_Binding is new Registry.Method_Binding with record
         Set : Setter;
      end record;

      overriding procedure Invoke
        (Self      : Setter_Binding;
         Instance  : System.Address;
         Arguments : Godot.Variant_Array;
         Result    : in out Godot.Variant);

      overriding procedure Invoke
        (Self      : Setter_Binding;
         Instance  : System.Address;
         Arguments : Godot.Variant_Array;
         Result    : in out Godot.Variant)
      is
         pragma Unreferenced (Result);
      begin
         Self.Set (Conversions.To_Pointer (Instance).all, Arguments (Arguments'First));
      end Invoke;

      procedure Add_Method
        (Method_Name : Standard.String;
         Call        : not null Method;
         Arguments   : Godot.Signals.Argument_List := Godot.Signals.NO_ARGUMENTS;
         Defaults    : Godot.Variant_Array := Godot.NO_VARIANTS) is
      begin
         Registry.Add_Method
           (Class, Method_Name, new Procedure_Binding'(Call => Call), Arguments, Returns => False,
            Result => Godot.TYPE_NIL, Defaults => Defaults);
      end Add_Method;

      procedure Add_Method
        (Method_Name : Standard.String;
         Call        : not null Function_Method;
         Arguments   : Godot.Signals.Argument_List := Godot.Signals.NO_ARGUMENTS;
         Result      : Godot.Variant_Type := Godot.TYPE_NIL;
         Defaults    : Godot.Variant_Array := Godot.NO_VARIANTS) is
      begin
         Registry.Add_Method
           (Class, Method_Name, new Function_Binding'(Call => Call), Arguments, Returns => True,
            Result => Result, Defaults => Defaults);
      end Add_Method;

      procedure Add_Static_Method
        (Method_Name : Standard.String;
         Call        : not null Godot.Callables.Procedure_Access;
         Arguments   : Godot.Signals.Argument_List := Godot.Signals.NO_ARGUMENTS;
         Defaults    : Godot.Variant_Array := Godot.NO_VARIANTS) is
      begin
         Registry.Add_Static_Method (Class, Method_Name, Call, Arguments, Defaults);
      end Add_Static_Method;

      procedure Add_Static_Method
        (Method_Name : Standard.String;
         Call        : not null Godot.Callables.Function_Access;
         Arguments   : Godot.Signals.Argument_List := Godot.Signals.NO_ARGUMENTS;
         Result      : Godot.Variant_Type := Godot.TYPE_NIL;
         Defaults    : Godot.Variant_Array := Godot.NO_VARIANTS) is
      begin
         Registry.Add_Static_Method (Class, Method_Name, Call, Arguments, Result, Defaults);
      end Add_Static_Method;

      procedure Add_Property
        (Property    : Standard.String;
         Kind        : Godot.Variant_Type;
         Get         : not null Getter;
         Set         : Setter := null;
         Hint        : Godot.Global_Scope.PropertyHint := Godot.Global_Scope.PROPERTY_HINT_NONE;
         Hint_String : Standard.String := "";
         Usage       : Godot.Global_Scope.PropertyUsageFlags := Godot.Global_Scope.PROPERTY_USAGE_DEFAULT) is
      begin
         Registry.Add_Method
           (Class, "get_" & Property, new Getter_Binding'(Get => Get), Godot.Signals.NO_ARGUMENTS,
            Returns => True, Result => Kind);
         if Set /= null then
            Registry.Add_Method
              (Class, "set_" & Property, new Setter_Binding'(Set => Set), [("value", Kind)],
               Returns => False, Result => Godot.TYPE_NIL);
         end if;
         Registry.Add_Property
           (Class, Property, Kind, Interfaces.Unsigned_32 (Godot.Global_Scope.PropertyHint'Enum_Rep (Hint)),
            Hint_String, Interfaces.Unsigned_32 (Usage), (if Set = null then "" else "set_" & Property),
            "get_" & Property);
      end Add_Property;

      function To_Callable (Self : Extended; Call : not null Method) return Godot.Callable is
        (Godot.Callables.To_Callable
           (Method_Handler'(Object => Godot.Handle (Self), Run => Call), Target => Self));

      function Get (Item : Godot.Wrapper'Class) return access Extended is
        (Conversions.To_Pointer (Registry.Instance_Of (Godot.Handle (Item), Class)));

      package body Property is

         type Pointer_1 is access all Value;

         function Get_Thunk (Self : Extended) return Godot.Variant is (To_Variant (Get (Self)));

         procedure Set_Thunk (Self : in out Extended; Item : Godot.Variant) is
         begin
            Set (Self, From_Variant (Item));
         end Set_Thunk;

         procedure Add_To_Class is
         begin
            Add_Property
              (Property_Name, Kind_Of (Pointer_1'(null)), Get_Thunk'Unrestricted_Access,
               Set_Thunk'Unrestricted_Access, Hint, Hint_String, Usage);
         end Add_To_Class;

      begin
         Enqueue (Add_To_Class'Unrestricted_Access);
      end Property;

      package body Read_Only_Property is

         type Pointer_1 is access all Value;

         function Get_Thunk (Self : Extended) return Godot.Variant is (To_Variant (Get (Self)));

         procedure Add_To_Class is
         begin
            Add_Property
              (Property_Name, Kind_Of (Pointer_1'(null)), Get_Thunk'Unrestricted_Access,
               null, Hint, Hint_String, Usage);
         end Add_To_Class;

      begin
         Enqueue (Add_To_Class'Unrestricted_Access);
      end Read_Only_Property;

      package body Function_0 is

         type Pointer_0 is access all Result_Type;

         procedure Thunk
           (Self : in out Extended; Arguments : Godot.Variant_Array; Value : in out Godot.Variant) is
            pragma Unreferenced (Arguments);
         begin
            Value := To_Variant (Result_Type'(Call (Self)));
         end Thunk;

         procedure Add_To_Class is
         begin
            Add_Method (Method_Name, Thunk'Unrestricted_Access, Godot.Signals.NO_ARGUMENTS,
              Result => Kind_Of (Pointer_0'(null)));
         end Add_To_Class;

      begin
         Enqueue (Add_To_Class'Unrestricted_Access);
      end Function_0;

      package body Function_1 is

         type Pointer_1 is access all Argument_1;
         type Pointer_0 is access all Result_Type;

         procedure Thunk
           (Self : in out Extended; Arguments : Godot.Variant_Array; Value : in out Godot.Variant) is
         begin
            Value := To_Variant (Result_Type'(Call (Self, From_Variant (Arguments (Arguments'First + 0)))));
         end Thunk;

         procedure Add_To_Class is
         begin
            Add_Method (Method_Name, Thunk'Unrestricted_Access, [(+Name_1, Kind_Of (Pointer_1'(null)))],
              Result => Kind_Of (Pointer_0'(null)));
         end Add_To_Class;

      begin
         Enqueue (Add_To_Class'Unrestricted_Access);
      end Function_1;

      package body Function_2 is

         type Pointer_1 is access all Argument_1;
         type Pointer_2 is access all Argument_2;
         type Pointer_0 is access all Result_Type;

         procedure Thunk
           (Self : in out Extended; Arguments : Godot.Variant_Array; Value : in out Godot.Variant) is
         begin
            Value := To_Variant (Result_Type'(Call (Self, From_Variant (Arguments (Arguments'First + 0)),
              From_Variant (Arguments (Arguments'First + 1)))));
         end Thunk;

         procedure Add_To_Class is
         begin
            Add_Method (Method_Name, Thunk'Unrestricted_Access, [(+Name_1, Kind_Of (Pointer_1'(null))), (+Name_2,
              Kind_Of (Pointer_2'(null)))], Result => Kind_Of (Pointer_0'(null)));
         end Add_To_Class;

      begin
         Enqueue (Add_To_Class'Unrestricted_Access);
      end Function_2;

      package body Function_3 is

         type Pointer_1 is access all Argument_1;
         type Pointer_2 is access all Argument_2;
         type Pointer_3 is access all Argument_3;
         type Pointer_0 is access all Result_Type;

         procedure Thunk
           (Self : in out Extended; Arguments : Godot.Variant_Array; Value : in out Godot.Variant) is
         begin
            Value := To_Variant (Result_Type'(Call (Self, From_Variant (Arguments (Arguments'First + 0)),
              From_Variant (Arguments (Arguments'First + 1)), From_Variant (Arguments (Arguments'First + 2)))));
         end Thunk;

         procedure Add_To_Class is
         begin
            Add_Method (Method_Name, Thunk'Unrestricted_Access, [(+Name_1, Kind_Of (Pointer_1'(null))), (+Name_2,
              Kind_Of (Pointer_2'(null))), (+Name_3, Kind_Of (Pointer_3'(null)))],
              Result => Kind_Of (Pointer_0'(null)));
         end Add_To_Class;

      begin
         Enqueue (Add_To_Class'Unrestricted_Access);
      end Function_3;

      package body Function_4 is

         type Pointer_1 is access all Argument_1;
         type Pointer_2 is access all Argument_2;
         type Pointer_3 is access all Argument_3;
         type Pointer_4 is access all Argument_4;
         type Pointer_0 is access all Result_Type;

         procedure Thunk
           (Self : in out Extended; Arguments : Godot.Variant_Array; Value : in out Godot.Variant) is
         begin
            Value := To_Variant (Result_Type'(Call (Self, From_Variant (Arguments (Arguments'First + 0)),
              From_Variant (Arguments (Arguments'First + 1)), From_Variant (Arguments (Arguments'First + 2)),
              From_Variant (Arguments (Arguments'First + 3)))));
         end Thunk;

         procedure Add_To_Class is
         begin
            Add_Method (Method_Name, Thunk'Unrestricted_Access, [(+Name_1, Kind_Of (Pointer_1'(null))), (+Name_2,
              Kind_Of (Pointer_2'(null))), (+Name_3, Kind_Of (Pointer_3'(null))), (+Name_4,
              Kind_Of (Pointer_4'(null)))], Result => Kind_Of (Pointer_0'(null)));
         end Add_To_Class;

      begin
         Enqueue (Add_To_Class'Unrestricted_Access);
      end Function_4;

      package body Procedure_0 is

         procedure Thunk (Self : in out Extended; Arguments : Godot.Variant_Array) is
            pragma Unreferenced (Arguments);
         begin
            Call (Self);
         end Thunk;

         procedure Add_To_Class is
         begin
            Add_Method (Method_Name, Thunk'Unrestricted_Access, Godot.Signals.NO_ARGUMENTS);
         end Add_To_Class;

      begin
         Enqueue (Add_To_Class'Unrestricted_Access);
      end Procedure_0;

      package body Procedure_1 is

         type Pointer_1 is access all Argument_1;

         procedure Thunk (Self : in out Extended; Arguments : Godot.Variant_Array) is
         begin
            Call (Self, From_Variant (Arguments (Arguments'First + 0)));
         end Thunk;

         procedure Add_To_Class is
         begin
            Add_Method (Method_Name, Thunk'Unrestricted_Access, [(+Name_1, Kind_Of (Pointer_1'(null)))]);
         end Add_To_Class;

      begin
         Enqueue (Add_To_Class'Unrestricted_Access);
      end Procedure_1;

      package body Procedure_2 is

         type Pointer_1 is access all Argument_1;
         type Pointer_2 is access all Argument_2;

         procedure Thunk (Self : in out Extended; Arguments : Godot.Variant_Array) is
         begin
            Call (Self, From_Variant (Arguments (Arguments'First + 0)), From_Variant (Arguments (Arguments'First + 1)));
         end Thunk;

         procedure Add_To_Class is
         begin
            Add_Method (Method_Name, Thunk'Unrestricted_Access, [(+Name_1, Kind_Of (Pointer_1'(null))), (+Name_2,
              Kind_Of (Pointer_2'(null)))]);
         end Add_To_Class;

      begin
         Enqueue (Add_To_Class'Unrestricted_Access);
      end Procedure_2;

      package body Procedure_3 is

         type Pointer_1 is access all Argument_1;
         type Pointer_2 is access all Argument_2;
         type Pointer_3 is access all Argument_3;

         procedure Thunk (Self : in out Extended; Arguments : Godot.Variant_Array) is
         begin
            Call (Self, From_Variant (Arguments (Arguments'First + 0)), From_Variant (Arguments (Arguments'First + 1)),
              From_Variant (Arguments (Arguments'First + 2)));
         end Thunk;

         procedure Add_To_Class is
         begin
            Add_Method (Method_Name, Thunk'Unrestricted_Access, [(+Name_1, Kind_Of (Pointer_1'(null))), (+Name_2,
              Kind_Of (Pointer_2'(null))), (+Name_3, Kind_Of (Pointer_3'(null)))]);
         end Add_To_Class;

      begin
         Enqueue (Add_To_Class'Unrestricted_Access);
      end Procedure_3;

      package body Procedure_4 is

         type Pointer_1 is access all Argument_1;
         type Pointer_2 is access all Argument_2;
         type Pointer_3 is access all Argument_3;
         type Pointer_4 is access all Argument_4;

         procedure Thunk (Self : in out Extended; Arguments : Godot.Variant_Array) is
         begin
            Call (Self, From_Variant (Arguments (Arguments'First + 0)), From_Variant (Arguments (Arguments'First + 1)),
              From_Variant (Arguments (Arguments'First + 2)), From_Variant (Arguments (Arguments'First + 3)));
         end Thunk;

         procedure Add_To_Class is
         begin
            Add_Method (Method_Name, Thunk'Unrestricted_Access, [(+Name_1, Kind_Of (Pointer_1'(null))), (+Name_2,
              Kind_Of (Pointer_2'(null))), (+Name_3, Kind_Of (Pointer_3'(null))), (+Name_4,
              Kind_Of (Pointer_4'(null)))]);
         end Add_To_Class;

      begin
         Enqueue (Add_To_Class'Unrestricted_Access);
      end Procedure_4;

      package body Signal_0 is

         procedure Emit (Self : Extended) is
         begin
            Self.Emit_Signal (Godot.StringName'(Godot."+" (Signal_Name)));
         end Emit;

         procedure Add_To_Class is
         begin
            Add_Signal (Signal_Name, Godot.Signals.NO_ARGUMENTS);
         end Add_To_Class;

      begin
         Enqueue (Add_To_Class'Unrestricted_Access);
      end Signal_0;

      package body Signal_1 is

         type Pointer_1 is access all Argument_1;

         procedure Emit (Self : Extended; Item_1 : Argument_1) is
         begin
            Self.Emit_Signal (Godot.StringName'(Godot."+" (Signal_Name)), [To_Variant (Item_1)]);
         end Emit;

         procedure Add_To_Class is
         begin
            Add_Signal (Signal_Name, [(+Name_1, Kind_Of (Pointer_1'(null)))]);
         end Add_To_Class;

      begin
         Enqueue (Add_To_Class'Unrestricted_Access);
      end Signal_1;

      package body Signal_2 is

         type Pointer_1 is access all Argument_1;
         type Pointer_2 is access all Argument_2;

         procedure Emit (Self : Extended; Item_1 : Argument_1; Item_2 : Argument_2) is
         begin
            Self.Emit_Signal (Godot.StringName'(Godot."+" (Signal_Name)), [To_Variant (Item_1), To_Variant (Item_2)]);
         end Emit;

         procedure Add_To_Class is
         begin
            Add_Signal (Signal_Name, [(+Name_1, Kind_Of (Pointer_1'(null))), (+Name_2, Kind_Of (Pointer_2'(null)))]);
         end Add_To_Class;

      begin
         Enqueue (Add_To_Class'Unrestricted_Access);
      end Signal_2;

      package body Signal_3 is

         type Pointer_1 is access all Argument_1;
         type Pointer_2 is access all Argument_2;
         type Pointer_3 is access all Argument_3;

         procedure Emit (Self : Extended; Item_1 : Argument_1; Item_2 : Argument_2; Item_3 : Argument_3) is
         begin
            Self.Emit_Signal (Godot.StringName'(Godot."+" (Signal_Name)), [To_Variant (Item_1), To_Variant (Item_2),
              To_Variant (Item_3)]);
         end Emit;

         procedure Add_To_Class is
         begin
            Add_Signal (Signal_Name, [(+Name_1, Kind_Of (Pointer_1'(null))), (+Name_2, Kind_Of (Pointer_2'(null))),
              (+Name_3, Kind_Of (Pointer_3'(null)))]);
         end Add_To_Class;

      begin
         Enqueue (Add_To_Class'Unrestricted_Access);
      end Signal_3;

      package body Signal_4 is

         type Pointer_1 is access all Argument_1;
         type Pointer_2 is access all Argument_2;
         type Pointer_3 is access all Argument_3;
         type Pointer_4 is access all Argument_4;

         procedure Emit
           (Self : Extended; Item_1 : Argument_1; Item_2 : Argument_2; Item_3 : Argument_3; Item_4 : Argument_4) is
         begin
            Self.Emit_Signal (Godot.StringName'(Godot."+" (Signal_Name)), [To_Variant (Item_1), To_Variant (Item_2),
              To_Variant (Item_3), To_Variant (Item_4)]);
         end Emit;

         procedure Add_To_Class is
         begin
            Add_Signal (Signal_Name, [(+Name_1, Kind_Of (Pointer_1'(null))), (+Name_2, Kind_Of (Pointer_2'(null))),
              (+Name_3, Kind_Of (Pointer_3'(null))), (+Name_4, Kind_Of (Pointer_4'(null)))]);
         end Add_To_Class;

      begin
         Enqueue (Add_To_Class'Unrestricted_Access);
      end Signal_4;

   end Extension;

   procedure Register is
   begin
      Runtime.Register_Class ("MeshDataTool", Godot.MeshDataTool.MeshDataTool'Tag, Make'Access, Counted => True);
   end Register;

begin
   Register;
end Godot.MeshDataTool;
