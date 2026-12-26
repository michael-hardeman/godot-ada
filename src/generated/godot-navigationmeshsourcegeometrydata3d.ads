--  GENERATED from extension_api.json by tools/generate.py. DO NOT EDIT.
--  Regenerate with: make generate

with Godot.Resource;
limited with Godot.Mesh;

package Godot.NavigationMeshSourceGeometryData3D is

   type NavigationMeshSourceGeometryData3D is new Godot.Resource.Resource with null record;

   --  A new NavigationMeshSourceGeometryData3D, like NavigationMeshSourceGeometryData3D.new () in GDScript.
   function Create return NavigationMeshSourceGeometryData3D'Class;

   procedure Set_Vertices
     (Self     : Godot.NavigationMeshSourceGeometryData3D.NavigationMeshSourceGeometryData3D;
      Vertices : Godot.PackedFloat32Array);

   function Get_Vertices
     (Self : Godot.NavigationMeshSourceGeometryData3D.NavigationMeshSourceGeometryData3D)
     return Godot.PackedFloat32Array;

   procedure Set_Indices
     (Self    : Godot.NavigationMeshSourceGeometryData3D.NavigationMeshSourceGeometryData3D;
      Indices : Godot.PackedInt32Array);

   function Get_Indices
     (Self : Godot.NavigationMeshSourceGeometryData3D.NavigationMeshSourceGeometryData3D)
     return Godot.PackedInt32Array;

   procedure Append_Arrays
     (Self     : Godot.NavigationMeshSourceGeometryData3D.NavigationMeshSourceGeometryData3D;
      Vertices : Godot.PackedFloat32Array;
      Indices  : Godot.PackedInt32Array);

   procedure Clear (Self : Godot.NavigationMeshSourceGeometryData3D.NavigationMeshSourceGeometryData3D);

   function Has_Data
     (Self : Godot.NavigationMeshSourceGeometryData3D.NavigationMeshSourceGeometryData3D) return Boolean;

   procedure Add_Mesh
     (Self       : Godot.NavigationMeshSourceGeometryData3D.NavigationMeshSourceGeometryData3D;
      Mesh_Value : Godot.Mesh.Mesh'Class;
      Xform      : Godot.Transform3D);

   procedure Add_Mesh_Array
     (Self       : Godot.NavigationMeshSourceGeometryData3D.NavigationMeshSourceGeometryData3D;
      Mesh_Array : Godot.GArray;
      Xform      : Godot.Transform3D);

   procedure Add_Faces
     (Self  : Godot.NavigationMeshSourceGeometryData3D.NavigationMeshSourceGeometryData3D;
      Faces : Godot.PackedVector3Array;
      Xform : Godot.Transform3D);

   procedure Merge
     (Self           : Godot.NavigationMeshSourceGeometryData3D.NavigationMeshSourceGeometryData3D;
      Other_Geometry : Godot.NavigationMeshSourceGeometryData3D.NavigationMeshSourceGeometryData3D'Class);

   procedure Add_Projected_Obstruction
     (Self      : Godot.NavigationMeshSourceGeometryData3D.NavigationMeshSourceGeometryData3D;
      Vertices  : Godot.PackedVector3Array;
      Elevation : Float;
      Height    : Float;
      Carve     : Boolean);

   procedure Clear_Projected_Obstructions
     (Self : Godot.NavigationMeshSourceGeometryData3D.NavigationMeshSourceGeometryData3D);

   procedure Set_Projected_Obstructions
     (Self                   : Godot.NavigationMeshSourceGeometryData3D.NavigationMeshSourceGeometryData3D;
      Projected_Obstructions : Godot.GArray);

   function Get_Projected_Obstructions
     (Self : Godot.NavigationMeshSourceGeometryData3D.NavigationMeshSourceGeometryData3D) return Godot.GArray;

   function Get_Bounds
     (Self : Godot.NavigationMeshSourceGeometryData3D.NavigationMeshSourceGeometryData3D) return Godot.AABB;

   --  Make Extended, an Ada type derived from NavigationMeshSourceGeometryData3D, a new Godot class named Name.
   --  Give the procedures that override Godot's virtual methods (Ready => My_Ready'Access...); leave out the
   --  others. Instantiate at library level, and call Register when your library initializes at the Scene level.
   --  Runs_In_Editor: run the class's code in the editor too, as GDScript's @tool does.
   generic
      type Extended is new Godot.NavigationMeshSourceGeometryData3D.NavigationMeshSourceGeometryData3D with private;
      Name : Standard.String;
      Runs_In_Editor : Boolean := False;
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

end Godot.NavigationMeshSourceGeometryData3D;
