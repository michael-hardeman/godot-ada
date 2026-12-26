--  GENERATED from extension_api.json by tools/generate.py. DO NOT EDIT.
--  Regenerate with: make generate

with Godot.PrimitiveMesh;
with Interfaces;
limited with Godot.Curve;
limited with Godot.Material;

package Godot.RibbonTrailMesh is

   type RibbonTrailMesh is new Godot.PrimitiveMesh.PrimitiveMesh with null record;

   type Shape is
     (SHAPE_FLAT,
      SHAPE_CROSS);
   for Shape use
     (SHAPE_FLAT => 0,
      SHAPE_CROSS => 1);
   for Shape'Size use 64;

   --  A new RibbonTrailMesh, like RibbonTrailMesh.new () in GDScript.
   function Create return RibbonTrailMesh'Class;

   procedure Set_Size (Self : Godot.RibbonTrailMesh.RibbonTrailMesh; Size : Float);

   function Get_Size (Self : Godot.RibbonTrailMesh.RibbonTrailMesh) return Float;

   procedure Set_Sections (Self : Godot.RibbonTrailMesh.RibbonTrailMesh; Sections : Integer);

   function Get_Sections (Self : Godot.RibbonTrailMesh.RibbonTrailMesh) return Integer;

   procedure Set_Section_Length (Self : Godot.RibbonTrailMesh.RibbonTrailMesh; Section_Length : Float);

   function Get_Section_Length (Self : Godot.RibbonTrailMesh.RibbonTrailMesh) return Float;

   procedure Set_Section_Segments (Self : Godot.RibbonTrailMesh.RibbonTrailMesh; Section_Segments : Integer);

   function Get_Section_Segments (Self : Godot.RibbonTrailMesh.RibbonTrailMesh) return Integer;

   procedure Set_Curve (Self : Godot.RibbonTrailMesh.RibbonTrailMesh; Curve_Value : Godot.Curve.Curve'Class);

   function Get_Curve (Self : Godot.RibbonTrailMesh.RibbonTrailMesh) return Godot.Curve.Curve'Class;

   procedure Set_Shape (Self : Godot.RibbonTrailMesh.RibbonTrailMesh; Shape_Value : Godot.RibbonTrailMesh.Shape);

   function Get_Shape (Self : Godot.RibbonTrailMesh.RibbonTrailMesh) return Godot.RibbonTrailMesh.Shape;

   --  Make Extended, an Ada type derived from RibbonTrailMesh, a new Godot class named Name. Give the procedures
   --  that override Godot's virtual methods (Ready => My_Ready'Access...); leave out the others. Instantiate at
   --  library level, and call Register when your library initializes at the Scene level.
   --  Runs_In_Editor: run the class's code in the editor too, as GDScript's @tool does.
   generic
      type Extended is new Godot.RibbonTrailMesh.RibbonTrailMesh with private;
      Name : Standard.String;
      Runs_In_Editor : Boolean := False;
      Create_Mesh_Array :
        access function
          (Self : in out Extended)
          return Godot.GArray := null;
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

end Godot.RibbonTrailMesh;
