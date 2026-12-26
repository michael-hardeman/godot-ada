--  GENERATED from extension_api.json by tools/generate.py. DO NOT EDIT.
--  Regenerate with: make generate

with Godot.Object;
limited with Godot.NavigationMesh;
limited with Godot.NavigationMeshSourceGeometryData3D;
limited with Godot.Node;

package Godot.NavigationMeshGenerator is

   type NavigationMeshGenerator is new Godot.Object.Object with null record;

   --  The engine's one instance of this class.
   function Singleton return NavigationMeshGenerator;

   --  A new NavigationMeshGenerator, like NavigationMeshGenerator.new () in GDScript.
   function Create return NavigationMeshGenerator'Class;

   procedure Bake
     (Self            : Godot.NavigationMeshGenerator.NavigationMeshGenerator;
      Navigation_Mesh : Godot.NavigationMesh.NavigationMesh'Class;
      Root_Node       : Godot.Node.Node'Class);

   procedure Clear
     (Self            : Godot.NavigationMeshGenerator.NavigationMeshGenerator;
      Navigation_Mesh : Godot.NavigationMesh.NavigationMesh'Class);

   procedure Parse_Source_Geometry_Data
     (Self                 : Godot.NavigationMeshGenerator.NavigationMeshGenerator;
      Navigation_Mesh      : Godot.NavigationMesh.NavigationMesh'Class;
      Source_Geometry_Data : Godot.NavigationMeshSourceGeometryData3D.NavigationMeshSourceGeometryData3D'Class;
      Root_Node            : Godot.Node.Node'Class;
      Callback             : Godot.Callable := Godot.Empty);

   procedure Bake_From_Source_Geometry_Data
     (Self                 : Godot.NavigationMeshGenerator.NavigationMeshGenerator;
      Navigation_Mesh      : Godot.NavigationMesh.NavigationMesh'Class;
      Source_Geometry_Data : Godot.NavigationMeshSourceGeometryData3D.NavigationMeshSourceGeometryData3D'Class;
      Callback             : Godot.Callable := Godot.Empty);

   --  Make Extended, an Ada type derived from NavigationMeshGenerator, a new Godot class named Name. Give the
   --  procedures that override Godot's virtual methods (Ready => My_Ready'Access...); leave out the others.
   --  Instantiate at library level, and call Register when your library initializes at the Scene level.
   --  Runs_In_Editor: run the class's code in the editor too, as GDScript's @tool does.
   generic
      type Extended is new Godot.NavigationMeshGenerator.NavigationMeshGenerator with private;
      Name : Standard.String;
      Runs_In_Editor : Boolean := False;
   package Extension is

      procedure Register;

      --  The Ada object of Item, or null if Item is not an instance of this class.
      function Get (Item : Godot.Wrapper'Class) return access Extended;

   end Extension;

private

   --  Tell the runtime about this class, as the package elaborates.
   procedure Register;

end Godot.NavigationMeshGenerator;
