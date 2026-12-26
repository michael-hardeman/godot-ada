--  GENERATED from extension_api.json by tools/generate.py. DO NOT EDIT.
--  Regenerate with: make generate

with Godot.Mesh;
with Interfaces;
limited with Godot.Material;

package Godot.PrimitiveMesh is

   type PrimitiveMesh is new Godot.Mesh.Mesh with null record;

   --  A new PrimitiveMesh, like PrimitiveMesh.new () in GDScript.
   function Create return PrimitiveMesh'Class;

   procedure Set_Material (Self : Godot.PrimitiveMesh.PrimitiveMesh; Material_Value : Godot.Material.Material'Class);

   function Get_Material (Self : Godot.PrimitiveMesh.PrimitiveMesh) return Godot.Material.Material'Class;

   function Get_Mesh_Arrays (Self : Godot.PrimitiveMesh.PrimitiveMesh) return Godot.GArray;

   procedure Set_Custom_Aabb (Self : Godot.PrimitiveMesh.PrimitiveMesh; Aabb_Value : Godot.AABB);

   function Get_Custom_Aabb (Self : Godot.PrimitiveMesh.PrimitiveMesh) return Godot.AABB;

   procedure Set_Flip_Faces (Self : Godot.PrimitiveMesh.PrimitiveMesh; Flip_Faces : Boolean);

   function Get_Flip_Faces (Self : Godot.PrimitiveMesh.PrimitiveMesh) return Boolean;

   procedure Set_Add_Uv_2 (Self : Godot.PrimitiveMesh.PrimitiveMesh; Add_Uv_2 : Boolean);

   function Get_Add_Uv_2 (Self : Godot.PrimitiveMesh.PrimitiveMesh) return Boolean;

   procedure Set_Uv_2_Padding (Self : Godot.PrimitiveMesh.PrimitiveMesh; Uv_2_Padding : Float);

   function Get_Uv_2_Padding (Self : Godot.PrimitiveMesh.PrimitiveMesh) return Float;

   procedure Request_Update (Self : Godot.PrimitiveMesh.PrimitiveMesh);

   --  Make Extended, an Ada type derived from PrimitiveMesh, a new Godot class named Name. Give the procedures
   --  that override Godot's virtual methods (Ready => My_Ready'Access...); leave out the others. Instantiate at
   --  library level, and call Register when your library initializes at the Scene level.
   --  Runs_In_Editor: run the class's code in the editor too, as GDScript's @tool does.
   generic
      type Extended is new Godot.PrimitiveMesh.PrimitiveMesh with private;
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

end Godot.PrimitiveMesh;
