--  GENERATED from extension_api.json by tools/generate.py. DO NOT EDIT.
--  Regenerate with: make generate

with Godot.OpenXRSpatialComponentData;
with Interfaces;
limited with Godot.Mesh;

package Godot.OpenXRSpatialComponentMesh3DList is

   type OpenXRSpatialComponentMesh3DList is new Godot.OpenXRSpatialComponentData.OpenXRSpatialComponentData
     with null record;

   --  A new OpenXRSpatialComponentMesh3DList, like OpenXRSpatialComponentMesh3DList.new () in GDScript.
   function Create return OpenXRSpatialComponentMesh3DList'Class;

   function Get_Transform
     (Self  : Godot.OpenXRSpatialComponentMesh3DList.OpenXRSpatialComponentMesh3DList;
      Index : Long_Long_Integer) return Godot.Transform3D;

   function Get_Mesh
     (Self  : Godot.OpenXRSpatialComponentMesh3DList.OpenXRSpatialComponentMesh3DList;
      Index : Long_Long_Integer) return Godot.Mesh.Mesh'Class;

   --  Make Extended, an Ada type derived from OpenXRSpatialComponentMesh3DList, a new Godot class named Name.
   --  Give the procedures that override Godot's virtual methods (Ready => My_Ready'Access...); leave out the
   --  others. Instantiate at library level, and call Register when your library initializes at the Scene level.
   --  Runs_In_Editor: run the class's code in the editor too, as GDScript's @tool does.
   generic
      type Extended is new Godot.OpenXRSpatialComponentMesh3DList.OpenXRSpatialComponentMesh3DList with private;
      Name : Standard.String;
      Runs_In_Editor : Boolean := False;
      Set_Capacity :
        access procedure
          (Self     : in out Extended;
           Capacity : Interfaces.Unsigned_32) := null;
      Get_Component_Type :
        access function
          (Self : in out Extended)
          return Interfaces.Unsigned_64 := null;
      Get_Structure_Data :
        access function
          (Self : in out Extended;
           Next : Interfaces.Unsigned_64)
          return Interfaces.Unsigned_64 := null;
   package Extension is

      procedure Register;

      --  The Ada object of Item, or null if Item is not an instance of this class.
      function Get (Item : Godot.Wrapper'Class) return access Extended;

   end Extension;

private

   --  Tell the runtime about this class, as the package elaborates.
   procedure Register;

end Godot.OpenXRSpatialComponentMesh3DList;
