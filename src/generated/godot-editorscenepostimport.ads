--  GENERATED from extension_api.json by tools/generate.py. DO NOT EDIT.
--  Regenerate with: make generate

with Godot.Object;
with Godot.RefCounted;
limited with Godot.Node;

package Godot.EditorScenePostImport is

   type EditorScenePostImport is new Godot.RefCounted.RefCounted with null record;

   --  A new EditorScenePostImport, like EditorScenePostImport.new () in GDScript.
   function Create return EditorScenePostImport'Class;

   function Get_Source_File (Self : Godot.EditorScenePostImport.EditorScenePostImport) return Godot.GString;

   --  Make Extended, an Ada type derived from EditorScenePostImport, a new Godot class named Name. Give the
   --  procedures that override Godot's virtual methods (Ready => My_Ready'Access...); leave out the others.
   --  Instantiate at library level, and call Register when your library initializes at the Scene level.
   --  Runs_In_Editor: run the class's code in the editor too, as GDScript's @tool does.
   generic
      type Extended is new Godot.EditorScenePostImport.EditorScenePostImport with private;
      Name : Standard.String;
      Runs_In_Editor : Boolean := False;
      Post_Import :
        access function
          (Self  : in out Extended;
           Scene : Godot.Node.Node'Class)
          return Godot.Object.Object'Class := null;
   package Extension is

      procedure Register;

      --  The Ada object of Item, or null if Item is not an instance of this class.
      function Get (Item : Godot.Wrapper'Class) return access Extended;

   end Extension;

private

   --  Tell the runtime about this class, as the package elaborates.
   procedure Register;

end Godot.EditorScenePostImport;
