--  GENERATED from extension_api.json by tools/generate.py. DO NOT EDIT.
--  Regenerate with: make generate

with Godot.PrimitiveMesh;
with Interfaces;
limited with Godot.Material;

package Godot.PlaneMesh is

   type PlaneMesh is new Godot.PrimitiveMesh.PrimitiveMesh with null record;

   type Orientation is
     (FACE_X,
      FACE_Y,
      FACE_Z);
   for Orientation use
     (FACE_X => 0,
      FACE_Y => 1,
      FACE_Z => 2);
   for Orientation'Size use 64;

   --  A new PlaneMesh, like PlaneMesh.new () in GDScript.
   function Create return PlaneMesh'Class;

   procedure Set_Size (Self : Godot.PlaneMesh.PlaneMesh; Size : Godot.Vector2);

   function Get_Size (Self : Godot.PlaneMesh.PlaneMesh) return Godot.Vector2;

   procedure Set_Subdivide_Width (Self : Godot.PlaneMesh.PlaneMesh; Subdivide : Integer);

   function Get_Subdivide_Width (Self : Godot.PlaneMesh.PlaneMesh) return Integer;

   procedure Set_Subdivide_Depth (Self : Godot.PlaneMesh.PlaneMesh; Subdivide : Integer);

   function Get_Subdivide_Depth (Self : Godot.PlaneMesh.PlaneMesh) return Integer;

   procedure Set_Center_Offset (Self : Godot.PlaneMesh.PlaneMesh; Offset : Godot.Vector3);

   function Get_Center_Offset (Self : Godot.PlaneMesh.PlaneMesh) return Godot.Vector3;

   procedure Set_Orientation (Self : Godot.PlaneMesh.PlaneMesh; Orientation_Value : Godot.PlaneMesh.Orientation);

   function Get_Orientation (Self : Godot.PlaneMesh.PlaneMesh) return Godot.PlaneMesh.Orientation;

   --  Make Extended, an Ada type derived from PlaneMesh, a new Godot class named Name. Give the procedures that
   --  override Godot's virtual methods (Ready => My_Ready'Access...); leave out the others. Instantiate at
   --  library level, and call Register when your library initializes at the Scene level.
   --  Runs_In_Editor: run the class's code in the editor too, as GDScript's @tool does.
   generic
      type Extended is new Godot.PlaneMesh.PlaneMesh with private;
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

end Godot.PlaneMesh;
