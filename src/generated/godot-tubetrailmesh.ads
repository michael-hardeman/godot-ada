--  GENERATED from extension_api.json by tools/generate.py. DO NOT EDIT.
--  Regenerate with: make generate

with Godot.PrimitiveMesh;
with Interfaces;
limited with Godot.Curve;
limited with Godot.Material;

package Godot.TubeTrailMesh is

   type TubeTrailMesh is new Godot.PrimitiveMesh.PrimitiveMesh with null record;

   --  A new TubeTrailMesh, like TubeTrailMesh.new () in GDScript.
   function Create return TubeTrailMesh'Class;

   procedure Set_Radius (Self : Godot.TubeTrailMesh.TubeTrailMesh; Radius : Float);

   function Get_Radius (Self : Godot.TubeTrailMesh.TubeTrailMesh) return Float;

   procedure Set_Radial_Steps (Self : Godot.TubeTrailMesh.TubeTrailMesh; Radial_Steps : Integer);

   function Get_Radial_Steps (Self : Godot.TubeTrailMesh.TubeTrailMesh) return Integer;

   procedure Set_Sections (Self : Godot.TubeTrailMesh.TubeTrailMesh; Sections : Integer);

   function Get_Sections (Self : Godot.TubeTrailMesh.TubeTrailMesh) return Integer;

   procedure Set_Section_Length (Self : Godot.TubeTrailMesh.TubeTrailMesh; Section_Length : Float);

   function Get_Section_Length (Self : Godot.TubeTrailMesh.TubeTrailMesh) return Float;

   procedure Set_Section_Rings (Self : Godot.TubeTrailMesh.TubeTrailMesh; Section_Rings : Integer);

   function Get_Section_Rings (Self : Godot.TubeTrailMesh.TubeTrailMesh) return Integer;

   procedure Set_Cap_Top (Self : Godot.TubeTrailMesh.TubeTrailMesh; Cap_Top : Boolean);

   function Is_Cap_Top (Self : Godot.TubeTrailMesh.TubeTrailMesh) return Boolean;

   procedure Set_Cap_Bottom (Self : Godot.TubeTrailMesh.TubeTrailMesh; Cap_Bottom : Boolean);

   function Is_Cap_Bottom (Self : Godot.TubeTrailMesh.TubeTrailMesh) return Boolean;

   procedure Set_Curve (Self : Godot.TubeTrailMesh.TubeTrailMesh; Curve_Value : Godot.Curve.Curve'Class);

   function Get_Curve (Self : Godot.TubeTrailMesh.TubeTrailMesh) return Godot.Curve.Curve'Class;

   --  Make Extended, an Ada type derived from TubeTrailMesh, a new Godot class named Name. Give the procedures
   --  that override Godot's virtual methods (Ready => My_Ready'Access...); leave out the others. Instantiate at
   --  library level, and call Register when your library initializes at the Scene level.
   --  Runs_In_Editor: run the class's code in the editor too, as GDScript's @tool does.
   generic
      type Extended is new Godot.TubeTrailMesh.TubeTrailMesh with private;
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

end Godot.TubeTrailMesh;
