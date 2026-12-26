--  GENERATED from extension_api.json by tools/generate.py. DO NOT EDIT.
--  Regenerate with: make generate

with Godot.Global_Scope;
with Godot.RefCounted;
with Interfaces;
limited with Godot.ArrayMesh;
limited with Godot.Material;

package Godot.MeshDataTool is

   type MeshDataTool is new Godot.RefCounted.RefCounted with null record;

   --  A new MeshDataTool, like MeshDataTool.new () in GDScript.
   function Create return MeshDataTool'Class;

   procedure Clear (Self : Godot.MeshDataTool.MeshDataTool);

   function Create_From_Surface
     (Self    : Godot.MeshDataTool.MeshDataTool;
      Mesh    : Godot.ArrayMesh.ArrayMesh'Class;
      Surface : Integer) return Godot.Global_Scope.Error;

   function Commit_To_Surface
     (Self              : Godot.MeshDataTool.MeshDataTool;
      Mesh              : Godot.ArrayMesh.ArrayMesh'Class;
      Compression_Flags : Interfaces.Unsigned_64 := 0) return Godot.Global_Scope.Error;

   function Get_Format (Self : Godot.MeshDataTool.MeshDataTool) return Interfaces.Unsigned_64;

   function Get_Vertex_Count (Self : Godot.MeshDataTool.MeshDataTool) return Integer;

   function Get_Edge_Count (Self : Godot.MeshDataTool.MeshDataTool) return Integer;

   function Get_Face_Count (Self : Godot.MeshDataTool.MeshDataTool) return Integer;

   procedure Set_Vertex
     (Self   : Godot.MeshDataTool.MeshDataTool;
      Idx    : Integer;
      Vertex : Godot.Vector3);

   function Get_Vertex (Self : Godot.MeshDataTool.MeshDataTool; Idx : Integer) return Godot.Vector3;

   procedure Set_Vertex_Normal
     (Self   : Godot.MeshDataTool.MeshDataTool;
      Idx    : Integer;
      Normal : Godot.Vector3);

   function Get_Vertex_Normal (Self : Godot.MeshDataTool.MeshDataTool; Idx : Integer) return Godot.Vector3;

   procedure Set_Vertex_Tangent
     (Self    : Godot.MeshDataTool.MeshDataTool;
      Idx     : Integer;
      Tangent : Godot.Plane);

   function Get_Vertex_Tangent (Self : Godot.MeshDataTool.MeshDataTool; Idx : Integer) return Godot.Plane;

   procedure Set_Vertex_Uv
     (Self : Godot.MeshDataTool.MeshDataTool;
      Idx  : Integer;
      Uv   : Godot.Vector2);

   function Get_Vertex_Uv (Self : Godot.MeshDataTool.MeshDataTool; Idx : Integer) return Godot.Vector2;

   procedure Set_Vertex_Uv_2
     (Self : Godot.MeshDataTool.MeshDataTool;
      Idx  : Integer;
      Uv_2 : Godot.Vector2);

   function Get_Vertex_Uv_2 (Self : Godot.MeshDataTool.MeshDataTool; Idx : Integer) return Godot.Vector2;

   procedure Set_Vertex_Color
     (Self        : Godot.MeshDataTool.MeshDataTool;
      Idx         : Integer;
      Color_Value : Godot.Color);

   function Get_Vertex_Color (Self : Godot.MeshDataTool.MeshDataTool; Idx : Integer) return Godot.Color;

   procedure Set_Vertex_Bones
     (Self  : Godot.MeshDataTool.MeshDataTool;
      Idx   : Integer;
      Bones : Godot.PackedInt32Array);

   function Get_Vertex_Bones (Self : Godot.MeshDataTool.MeshDataTool; Idx : Integer) return Godot.PackedInt32Array;

   procedure Set_Vertex_Weights
     (Self    : Godot.MeshDataTool.MeshDataTool;
      Idx     : Integer;
      Weights : Godot.PackedFloat32Array);

   function Get_Vertex_Weights
     (Self : Godot.MeshDataTool.MeshDataTool;
      Idx  : Integer) return Godot.PackedFloat32Array;

   procedure Set_Vertex_Meta
     (Self : Godot.MeshDataTool.MeshDataTool;
      Idx  : Integer;
      Meta : Godot.Variant);

   function Get_Vertex_Meta (Self : Godot.MeshDataTool.MeshDataTool; Idx : Integer) return Godot.Variant;

   function Get_Vertex_Edges (Self : Godot.MeshDataTool.MeshDataTool; Idx : Integer) return Godot.PackedInt32Array;

   function Get_Vertex_Faces (Self : Godot.MeshDataTool.MeshDataTool; Idx : Integer) return Godot.PackedInt32Array;

   function Get_Edge_Vertex
     (Self   : Godot.MeshDataTool.MeshDataTool;
      Idx    : Integer;
      Vertex : Integer) return Integer;

   function Get_Edge_Faces (Self : Godot.MeshDataTool.MeshDataTool; Idx : Integer) return Godot.PackedInt32Array;

   procedure Set_Edge_Meta
     (Self : Godot.MeshDataTool.MeshDataTool;
      Idx  : Integer;
      Meta : Godot.Variant);

   function Get_Edge_Meta (Self : Godot.MeshDataTool.MeshDataTool; Idx : Integer) return Godot.Variant;

   function Get_Face_Vertex
     (Self   : Godot.MeshDataTool.MeshDataTool;
      Idx    : Integer;
      Vertex : Integer) return Integer;

   function Get_Face_Edge
     (Self : Godot.MeshDataTool.MeshDataTool;
      Idx  : Integer;
      Edge : Integer) return Integer;

   procedure Set_Face_Meta
     (Self : Godot.MeshDataTool.MeshDataTool;
      Idx  : Integer;
      Meta : Godot.Variant);

   function Get_Face_Meta (Self : Godot.MeshDataTool.MeshDataTool; Idx : Integer) return Godot.Variant;

   function Get_Face_Normal (Self : Godot.MeshDataTool.MeshDataTool; Idx : Integer) return Godot.Vector3;

   procedure Set_Material (Self : Godot.MeshDataTool.MeshDataTool; Material_Value : Godot.Material.Material'Class);

   function Get_Material (Self : Godot.MeshDataTool.MeshDataTool) return Godot.Material.Material'Class;

   --  Make Extended, an Ada type derived from MeshDataTool, a new Godot class named Name. Give the procedures
   --  that override Godot's virtual methods (Ready => My_Ready'Access...); leave out the others. Instantiate at
   --  library level, and call Register when your library initializes at the Scene level.
   --  Runs_In_Editor: run the class's code in the editor too, as GDScript's @tool does.
   generic
      type Extended is new Godot.MeshDataTool.MeshDataTool with private;
      Name : Standard.String;
      Runs_In_Editor : Boolean := False;
   package Extension is

      procedure Register;

      --  The Ada object of Item, or null if Item is not an instance of this class.
      function Get (Item : Godot.Wrapper'Class) return access Extended;

   end Extension;

private

   --  Tell the runtime about this class, as the package elaborates.
   procedure Register;

end Godot.MeshDataTool;
