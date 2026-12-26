--  GENERATED from extension_api.json by tools/generate.py. DO NOT EDIT.
--  Regenerate with: make generate

with Godot.Resource;
with Interfaces;
limited with Godot.ConcavePolygonShape3D;
limited with Godot.ConvexPolygonShape3D;
limited with Godot.Material;
limited with Godot.TriangleMesh;

package Godot.Mesh is

   type Mesh is new Godot.Resource.Resource with null record;

   type PrimitiveType is
     (PRIMITIVE_POINTS,
      PRIMITIVE_LINES,
      PRIMITIVE_LINE_STRIP,
      PRIMITIVE_TRIANGLES,
      PRIMITIVE_TRIANGLE_STRIP);
   for PrimitiveType use
     (PRIMITIVE_POINTS => 0,
      PRIMITIVE_LINES => 1,
      PRIMITIVE_LINE_STRIP => 2,
      PRIMITIVE_TRIANGLES => 3,
      PRIMITIVE_TRIANGLE_STRIP => 4);
   for PrimitiveType'Size use 64;

   type ArrayType is
     (ARRAY_VERTEX,
      ARRAY_NORMAL,
      ARRAY_TANGENT,
      ARRAY_COLOR,
      ARRAY_TEX_UV,
      ARRAY_TEX_UV2,
      ARRAY_CUSTOM0,
      ARRAY_CUSTOM1,
      ARRAY_CUSTOM2,
      ARRAY_CUSTOM3,
      ARRAY_BONES,
      ARRAY_WEIGHTS,
      ARRAY_INDEX,
      ARRAY_MAX);
   for ArrayType use
     (ARRAY_VERTEX => 0,
      ARRAY_NORMAL => 1,
      ARRAY_TANGENT => 2,
      ARRAY_COLOR => 3,
      ARRAY_TEX_UV => 4,
      ARRAY_TEX_UV2 => 5,
      ARRAY_CUSTOM0 => 6,
      ARRAY_CUSTOM1 => 7,
      ARRAY_CUSTOM2 => 8,
      ARRAY_CUSTOM3 => 9,
      ARRAY_BONES => 10,
      ARRAY_WEIGHTS => 11,
      ARRAY_INDEX => 12,
      ARRAY_MAX => 13);
   for ArrayType'Size use 64;

   type ArrayCustomFormat is
     (ARRAY_CUSTOM_RGBA8_UNORM,
      ARRAY_CUSTOM_RGBA8_SNORM,
      ARRAY_CUSTOM_RG_HALF,
      ARRAY_CUSTOM_RGBA_HALF,
      ARRAY_CUSTOM_R_FLOAT,
      ARRAY_CUSTOM_RG_FLOAT,
      ARRAY_CUSTOM_RGB_FLOAT,
      ARRAY_CUSTOM_RGBA_FLOAT,
      ARRAY_CUSTOM_MAX);
   for ArrayCustomFormat use
     (ARRAY_CUSTOM_RGBA8_UNORM => 0,
      ARRAY_CUSTOM_RGBA8_SNORM => 1,
      ARRAY_CUSTOM_RG_HALF => 2,
      ARRAY_CUSTOM_RGBA_HALF => 3,
      ARRAY_CUSTOM_R_FLOAT => 4,
      ARRAY_CUSTOM_RG_FLOAT => 5,
      ARRAY_CUSTOM_RGB_FLOAT => 6,
      ARRAY_CUSTOM_RGBA_FLOAT => 7,
      ARRAY_CUSTOM_MAX => 8);
   for ArrayCustomFormat'Size use 64;

   type ArrayFormat is new Interfaces.Unsigned_64;
   ARRAY_FORMAT_VERTEX                : constant ArrayFormat := 1;
   ARRAY_FORMAT_NORMAL                : constant ArrayFormat := 2;
   ARRAY_FORMAT_CUSTOM_BITS           : constant ArrayFormat := 3;
   ARRAY_FORMAT_TANGENT               : constant ArrayFormat := 4;
   ARRAY_FORMAT_BLEND_SHAPE_MASK      : constant ArrayFormat := 7;
   ARRAY_FORMAT_CUSTOM_MASK           : constant ArrayFormat := 7;
   ARRAY_FORMAT_COLOR                 : constant ArrayFormat := 8;
   ARRAY_FORMAT_CUSTOM_BASE           : constant ArrayFormat := 13;
   ARRAY_FORMAT_CUSTOM0_SHIFT         : constant ArrayFormat := 13;
   ARRAY_FORMAT_TEX_UV                : constant ArrayFormat := 16;
   ARRAY_FORMAT_CUSTOM1_SHIFT         : constant ArrayFormat := 16;
   ARRAY_FORMAT_CUSTOM2_SHIFT         : constant ArrayFormat := 19;
   ARRAY_FORMAT_CUSTOM3_SHIFT         : constant ArrayFormat := 22;
   ARRAY_COMPRESS_FLAGS_BASE          : constant ArrayFormat := 25;
   ARRAY_FORMAT_TEX_UV2               : constant ArrayFormat := 32;
   ARRAY_FORMAT_CUSTOM0               : constant ArrayFormat := 64;
   ARRAY_FORMAT_CUSTOM1               : constant ArrayFormat := 128;
   ARRAY_FORMAT_CUSTOM2               : constant ArrayFormat := 256;
   ARRAY_FORMAT_CUSTOM3               : constant ArrayFormat := 512;
   ARRAY_FORMAT_BONES                 : constant ArrayFormat := 1024;
   ARRAY_FORMAT_WEIGHTS               : constant ArrayFormat := 2048;
   ARRAY_FORMAT_INDEX                 : constant ArrayFormat := 4096;
   ARRAY_FLAG_USE_2D_VERTICES         : constant ArrayFormat := 33554432;
   ARRAY_FLAG_USE_DYNAMIC_UPDATE      : constant ArrayFormat := 67108864;
   ARRAY_FLAG_USE_8_BONE_WEIGHTS      : constant ArrayFormat := 134217728;
   ARRAY_FLAG_USES_EMPTY_VERTEX_ARRAY : constant ArrayFormat := 268435456;
   ARRAY_FLAG_COMPRESS_ATTRIBUTES     : constant ArrayFormat := 536870912;
   ARRAY_FLAG_USE_STORAGE_BUFFER      : constant ArrayFormat := 1073741824;

   type BlendShapeMode is
     (BLEND_SHAPE_MODE_NORMALIZED,
      BLEND_SHAPE_MODE_RELATIVE);
   for BlendShapeMode use
     (BLEND_SHAPE_MODE_NORMALIZED => 0,
      BLEND_SHAPE_MODE_RELATIVE => 1);
   for BlendShapeMode'Size use 64;

   --  A new Mesh, like Mesh.new () in GDScript.
   function Create return Mesh'Class;

   procedure Set_Lightmap_Size_Hint (Self : Godot.Mesh.Mesh; Size : Godot.Vector2i);

   function Get_Lightmap_Size_Hint (Self : Godot.Mesh.Mesh) return Godot.Vector2i;

   function Get_Aabb (Self : Godot.Mesh.Mesh) return Godot.AABB;

   function Get_Faces (Self : Godot.Mesh.Mesh) return Godot.PackedVector3Array;

   function Get_Surface_Count (Self : Godot.Mesh.Mesh) return Integer;

   function Surface_Get_Arrays (Self : Godot.Mesh.Mesh; Surf_Idx : Integer) return Godot.GArray;

   function Surface_Get_Blend_Shape_Arrays (Self : Godot.Mesh.Mesh; Surf_Idx : Integer) return Godot.GArray;

   procedure Surface_Set_Material
     (Self           : Godot.Mesh.Mesh;
      Surf_Idx       : Integer;
      Material_Value : Godot.Material.Material'Class);

   function Surface_Get_Material (Self : Godot.Mesh.Mesh; Surf_Idx : Integer) return Godot.Material.Material'Class;

   function Create_Placeholder (Self : Godot.Mesh.Mesh) return Godot.Resource.Resource'Class;

   function Create_Outline (Self : Godot.Mesh.Mesh; Margin : Float) return Godot.Mesh.Mesh'Class;

   function Generate_Triangle_Mesh (Self : Godot.Mesh.Mesh) return Godot.TriangleMesh.TriangleMesh'Class;

   function Create_Trimesh_Shape
     (Self : Godot.Mesh.Mesh) return Godot.ConcavePolygonShape3D.ConcavePolygonShape3D'Class;

   function Create_Convex_Shape
     (Self     : Godot.Mesh.Mesh;
      Clean    : Boolean := True;
      Simplify : Boolean := False) return Godot.ConvexPolygonShape3D.ConvexPolygonShape3D'Class;

   --  Make Extended, an Ada type derived from Mesh, a new Godot class named Name. Give the procedures that
   --  override Godot's virtual methods (Ready => My_Ready'Access...); leave out the others. Instantiate at
   --  library level, and call Register when your library initializes at the Scene level.
   --  Runs_In_Editor: run the class's code in the editor too, as GDScript's @tool does.
   generic
      type Extended is new Godot.Mesh.Mesh with private;
      Name : Standard.String;
      Runs_In_Editor : Boolean := False;
      Get_Surface_Count :
        access function
          (Self : in out Extended)
          return Integer := null;
      Surface_Get_Array_Len :
        access function
          (Self  : in out Extended;
           Index : Integer)
          return Integer := null;
      Surface_Get_Array_Index_Len :
        access function
          (Self  : in out Extended;
           Index : Integer)
          return Integer := null;
      Surface_Get_Arrays :
        access function
          (Self  : in out Extended;
           Index : Integer)
          return Godot.GArray := null;
      Surface_Get_Blend_Shape_Arrays :
        access function
          (Self  : in out Extended;
           Index : Integer)
          return Godot.GArray := null;
      Surface_Get_Lods :
        access function
          (Self  : in out Extended;
           Index : Integer)
          return Godot.Dictionary := null;
      Surface_Get_Format :
        access function
          (Self  : in out Extended;
           Index : Integer)
          return Interfaces.Unsigned_32 := null;
      Surface_Get_Primitive_Type :
        access function
          (Self  : in out Extended;
           Index : Integer)
          return Interfaces.Unsigned_32 := null;
      Surface_Set_Material :
        access procedure
          (Self           : in out Extended;
           Index          : Integer;
           Material_Value : Godot.Material.Material'Class) := null;
      Surface_Get_Material :
        access function
          (Self  : in out Extended;
           Index : Integer)
          return Godot.Material.Material'Class := null;
      Get_Blend_Shape_Count :
        access function
          (Self : in out Extended)
          return Integer := null;
      Get_Blend_Shape_Name :
        access function
          (Self  : in out Extended;
           Index : Integer)
          return Godot.StringName := null;
      Set_Blend_Shape_Name :
        access procedure
          (Self  : in out Extended;
           Index : Integer;
           Name  : Godot.StringName) := null;
      Get_Aabb :
        access function
          (Self : in out Extended)
          return Godot.AABB := null;
      Setup_Local_To_Scene :
        access procedure
          (Self : in out Extended) := null;
      Get_Rid :
        access function
          (Self : in out Extended)
          return Godot.RID := null;
      Reset_State :
        access procedure
          (Self : in out Extended) := null;
      Set_Path_Cache :
        access procedure
          (Self : in out Extended;
           Path : Godot.GString) := null;
   package Extension is

      procedure Register;

      --  The Ada object of Item, or null if Item is not an instance of this class.
      function Get (Item : Godot.Wrapper'Class) return access Extended;

   end Extension;

private

   --  Tell the runtime about this class, as the package elaborates.
   procedure Register;

end Godot.Mesh;
