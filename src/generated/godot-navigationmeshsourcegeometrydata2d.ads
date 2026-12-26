--  GENERATED from extension_api.json by tools/generate.py. DO NOT EDIT.
--  Regenerate with: make generate

with Godot.Resource;

package Godot.NavigationMeshSourceGeometryData2D is

   type NavigationMeshSourceGeometryData2D is new Godot.Resource.Resource with null record;

   --  A new NavigationMeshSourceGeometryData2D, like NavigationMeshSourceGeometryData2D.new () in GDScript.
   function Create return NavigationMeshSourceGeometryData2D'Class;

   procedure Clear (Self : Godot.NavigationMeshSourceGeometryData2D.NavigationMeshSourceGeometryData2D);

   function Has_Data
     (Self : Godot.NavigationMeshSourceGeometryData2D.NavigationMeshSourceGeometryData2D) return Boolean;

   procedure Set_Traversable_Outlines
     (Self                 : Godot.NavigationMeshSourceGeometryData2D.NavigationMeshSourceGeometryData2D;
      Traversable_Outlines : Godot.GArray);

   function Get_Traversable_Outlines
     (Self : Godot.NavigationMeshSourceGeometryData2D.NavigationMeshSourceGeometryData2D) return Godot.GArray;

   procedure Set_Obstruction_Outlines
     (Self                 : Godot.NavigationMeshSourceGeometryData2D.NavigationMeshSourceGeometryData2D;
      Obstruction_Outlines : Godot.GArray);

   function Get_Obstruction_Outlines
     (Self : Godot.NavigationMeshSourceGeometryData2D.NavigationMeshSourceGeometryData2D) return Godot.GArray;

   procedure Append_Traversable_Outlines
     (Self                 : Godot.NavigationMeshSourceGeometryData2D.NavigationMeshSourceGeometryData2D;
      Traversable_Outlines : Godot.GArray);

   procedure Append_Obstruction_Outlines
     (Self                 : Godot.NavigationMeshSourceGeometryData2D.NavigationMeshSourceGeometryData2D;
      Obstruction_Outlines : Godot.GArray);

   procedure Add_Traversable_Outline
     (Self          : Godot.NavigationMeshSourceGeometryData2D.NavigationMeshSourceGeometryData2D;
      Shape_Outline : Godot.PackedVector2Array);

   procedure Add_Obstruction_Outline
     (Self          : Godot.NavigationMeshSourceGeometryData2D.NavigationMeshSourceGeometryData2D;
      Shape_Outline : Godot.PackedVector2Array);

   procedure Merge
     (Self           : Godot.NavigationMeshSourceGeometryData2D.NavigationMeshSourceGeometryData2D;
      Other_Geometry : Godot.NavigationMeshSourceGeometryData2D.NavigationMeshSourceGeometryData2D'Class);

   procedure Add_Projected_Obstruction
     (Self     : Godot.NavigationMeshSourceGeometryData2D.NavigationMeshSourceGeometryData2D;
      Vertices : Godot.PackedVector2Array;
      Carve    : Boolean);

   procedure Clear_Projected_Obstructions
     (Self : Godot.NavigationMeshSourceGeometryData2D.NavigationMeshSourceGeometryData2D);

   procedure Set_Projected_Obstructions
     (Self                   : Godot.NavigationMeshSourceGeometryData2D.NavigationMeshSourceGeometryData2D;
      Projected_Obstructions : Godot.GArray);

   function Get_Projected_Obstructions
     (Self : Godot.NavigationMeshSourceGeometryData2D.NavigationMeshSourceGeometryData2D) return Godot.GArray;

   function Get_Bounds
     (Self : Godot.NavigationMeshSourceGeometryData2D.NavigationMeshSourceGeometryData2D) return Godot.Rect2;

   --  Make Extended, an Ada type derived from NavigationMeshSourceGeometryData2D, a new Godot class named Name.
   --  Give the procedures that override Godot's virtual methods (Ready => My_Ready'Access...); leave out the
   --  others. Instantiate at library level, and call Register when your library initializes at the Scene level.
   --  Runs_In_Editor: run the class's code in the editor too, as GDScript's @tool does.
   generic
      type Extended is new Godot.NavigationMeshSourceGeometryData2D.NavigationMeshSourceGeometryData2D with private;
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

end Godot.NavigationMeshSourceGeometryData2D;
