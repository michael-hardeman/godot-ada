--  GENERATED from extension_api.json by tools/generate.py. DO NOT EDIT.
--  Regenerate with: make generate

with Godot.Global_Scope;
with Godot.Mesh;
with Interfaces;
limited with Godot.Material;

package Godot.ArrayMesh is

   type ArrayMesh is new Godot.Mesh.Mesh with null record;

   --  A new ArrayMesh, like ArrayMesh.new () in GDScript.
   function Create return ArrayMesh'Class;

   procedure Add_Blend_Shape (Self : Godot.ArrayMesh.ArrayMesh; Name : Godot.StringName);

   function Get_Blend_Shape_Count (Self : Godot.ArrayMesh.ArrayMesh) return Integer;

   function Get_Blend_Shape_Name (Self : Godot.ArrayMesh.ArrayMesh; Index : Integer) return Godot.StringName;

   procedure Set_Blend_Shape_Name
     (Self  : Godot.ArrayMesh.ArrayMesh;
      Index : Integer;
      Name  : Godot.StringName);

   procedure Clear_Blend_Shapes (Self : Godot.ArrayMesh.ArrayMesh);

   procedure Set_Blend_Shape_Mode (Self : Godot.ArrayMesh.ArrayMesh; Mode : Godot.Mesh.BlendShapeMode);

   function Get_Blend_Shape_Mode (Self : Godot.ArrayMesh.ArrayMesh) return Godot.Mesh.BlendShapeMode;

   procedure Add_Surface_From_Arrays
     (Self         : Godot.ArrayMesh.ArrayMesh;
      Primitive    : Godot.Mesh.PrimitiveType;
      Arrays       : Godot.GArray;
      Blend_Shapes : Godot.GArray := Godot.Empty;
      Lods         : Godot.Dictionary := Godot.Empty;
      Flags        : Godot.Mesh.ArrayFormat := Godot.Mesh.ArrayFormat (0));

   procedure Clear_Surfaces (Self : Godot.ArrayMesh.ArrayMesh);

   procedure Surface_Remove (Self : Godot.ArrayMesh.ArrayMesh; Surf_Idx : Integer);

   procedure Surface_Update_Vertex_Region
     (Self     : Godot.ArrayMesh.ArrayMesh;
      Surf_Idx : Integer;
      Offset   : Integer;
      Data     : Godot.PackedByteArray);

   procedure Surface_Update_Attribute_Region
     (Self     : Godot.ArrayMesh.ArrayMesh;
      Surf_Idx : Integer;
      Offset   : Integer;
      Data     : Godot.PackedByteArray);

   procedure Surface_Update_Skin_Region
     (Self     : Godot.ArrayMesh.ArrayMesh;
      Surf_Idx : Integer;
      Offset   : Integer;
      Data     : Godot.PackedByteArray);

   function Surface_Get_Array_Len (Self : Godot.ArrayMesh.ArrayMesh; Surf_Idx : Integer) return Integer;

   function Surface_Get_Array_Index_Len (Self : Godot.ArrayMesh.ArrayMesh; Surf_Idx : Integer) return Integer;

   function Surface_Get_Format (Self : Godot.ArrayMesh.ArrayMesh; Surf_Idx : Integer) return Godot.Mesh.ArrayFormat;

   function Surface_Get_Primitive_Type
     (Self     : Godot.ArrayMesh.ArrayMesh;
      Surf_Idx : Integer) return Godot.Mesh.PrimitiveType;

   function Surface_Find_By_Name (Self : Godot.ArrayMesh.ArrayMesh; Name : Godot.GString) return Integer;

   procedure Surface_Set_Name
     (Self     : Godot.ArrayMesh.ArrayMesh;
      Surf_Idx : Integer;
      Name     : Godot.GString);

   function Surface_Get_Name (Self : Godot.ArrayMesh.ArrayMesh; Surf_Idx : Integer) return Godot.GString;

   procedure Regen_Normal_Maps (Self : Godot.ArrayMesh.ArrayMesh);

   function Lightmap_Unwrap
     (Self       : Godot.ArrayMesh.ArrayMesh;
      Transform  : Godot.Transform3D;
      Texel_Size : Float) return Godot.Global_Scope.Error;

   procedure Set_Custom_Aabb (Self : Godot.ArrayMesh.ArrayMesh; Aabb_Value : Godot.AABB);

   function Get_Custom_Aabb (Self : Godot.ArrayMesh.ArrayMesh) return Godot.AABB;

   procedure Set_Shadow_Mesh (Self : Godot.ArrayMesh.ArrayMesh; Mesh : Godot.ArrayMesh.ArrayMesh'Class);

   function Get_Shadow_Mesh (Self : Godot.ArrayMesh.ArrayMesh) return Godot.ArrayMesh.ArrayMesh'Class;

   --  Make Extended, an Ada type derived from ArrayMesh, a new Godot class named Name. Give the procedures that
   --  override Godot's virtual methods (Ready => My_Ready'Access...); leave out the others. Instantiate at
   --  library level, and call Register when your library initializes at the Scene level.
   --  Runs_In_Editor: run the class's code in the editor too, as GDScript's @tool does.
   generic
      type Extended is new Godot.ArrayMesh.ArrayMesh with private;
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

end Godot.ArrayMesh;
