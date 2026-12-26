--  GENERATED from extension_api.json by tools/generate.py. DO NOT EDIT.
--  Regenerate with: make generate

with Godot.Mesh;
with Interfaces;
limited with Godot.Material;

package Godot.ImmediateMesh is

   type ImmediateMesh is new Godot.Mesh.Mesh with null record;

   --  A new ImmediateMesh, like ImmediateMesh.new () in GDScript.
   function Create return ImmediateMesh'Class;

   procedure Surface_Begin
     (Self           : Godot.ImmediateMesh.ImmediateMesh;
      Primitive      : Godot.Mesh.PrimitiveType;
      Material_Value : Godot.Material.Material'Class);

   procedure Surface_Set_Color (Self : Godot.ImmediateMesh.ImmediateMesh; Color_Value : Godot.Color);

   procedure Surface_Set_Normal (Self : Godot.ImmediateMesh.ImmediateMesh; Normal : Godot.Vector3);

   procedure Surface_Set_Tangent (Self : Godot.ImmediateMesh.ImmediateMesh; Tangent : Godot.Plane);

   procedure Surface_Set_Uv (Self : Godot.ImmediateMesh.ImmediateMesh; Uv : Godot.Vector2);

   procedure Surface_Set_Uv_2 (Self : Godot.ImmediateMesh.ImmediateMesh; Uv_2 : Godot.Vector2);

   procedure Surface_Add_Vertex (Self : Godot.ImmediateMesh.ImmediateMesh; Vertex : Godot.Vector3);

   procedure Surface_Add_Vertex_2d (Self : Godot.ImmediateMesh.ImmediateMesh; Vertex : Godot.Vector2);

   procedure Surface_End (Self : Godot.ImmediateMesh.ImmediateMesh);

   procedure Clear_Surfaces (Self : Godot.ImmediateMesh.ImmediateMesh);

   --  Make Extended, an Ada type derived from ImmediateMesh, a new Godot class named Name. Give the procedures
   --  that override Godot's virtual methods (Ready => My_Ready'Access...); leave out the others. Instantiate at
   --  library level, and call Register when your library initializes at the Scene level.
   --  Runs_In_Editor: run the class's code in the editor too, as GDScript's @tool does.
   generic
      type Extended is new Godot.ImmediateMesh.ImmediateMesh with private;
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

end Godot.ImmediateMesh;
