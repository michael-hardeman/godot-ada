--  GENERATED from extension_api.json by tools/generate.py. DO NOT EDIT.
--  Regenerate with: make generate

with Godot.RefCounted;

package Godot.TriangleMesh is

   type TriangleMesh is new Godot.RefCounted.RefCounted with null record;

   --  A new TriangleMesh, like TriangleMesh.new () in GDScript.
   function Create return TriangleMesh'Class;

   function Create_From_Faces
     (Self  : Godot.TriangleMesh.TriangleMesh;
      Faces : Godot.PackedVector3Array) return Boolean;

   function Get_Faces (Self : Godot.TriangleMesh.TriangleMesh) return Godot.PackedVector3Array;

   function Intersect_Segment
     (Self        : Godot.TriangleMesh.TriangleMesh;
      Begin_Value : Godot.Vector3;
      End_Value   : Godot.Vector3) return Godot.Dictionary;

   function Intersect_Ray
     (Self        : Godot.TriangleMesh.TriangleMesh;
      Begin_Value : Godot.Vector3;
      Dir         : Godot.Vector3) return Godot.Dictionary;

   --  Make Extended, an Ada type derived from TriangleMesh, a new Godot class named Name. Give the procedures
   --  that override Godot's virtual methods (Ready => My_Ready'Access...); leave out the others. Instantiate at
   --  library level, and call Register when your library initializes at the Scene level.
   --  Runs_In_Editor: run the class's code in the editor too, as GDScript's @tool does.
   generic
      type Extended is new Godot.TriangleMesh.TriangleMesh with private;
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

end Godot.TriangleMesh;
