--  GENERATED from extension_api.json by tools/generate.py. DO NOT EDIT.
--  Regenerate with: make generate

with Godot.RefCounted;
limited with Godot.EditorInterface;
limited with Godot.Node;

package Godot.EditorScript is

   type EditorScript is new Godot.RefCounted.RefCounted with null record;

   --  A new EditorScript, like EditorScript.new () in GDScript.
   function Create return EditorScript'Class;

   procedure Add_Root_Node (Self : Godot.EditorScript.EditorScript; Node_Value : Godot.Node.Node'Class);

   function Get_Scene (Self : Godot.EditorScript.EditorScript) return Godot.Node.Node'Class;

   function Get_Editor_Interface
     (Self : Godot.EditorScript.EditorScript) return Godot.EditorInterface.EditorInterface'Class;

   --  Make Extended, an Ada type derived from EditorScript, a new Godot class named Name. Give the procedures
   --  that override Godot's virtual methods (Ready => My_Ready'Access...); leave out the others. Instantiate at
   --  library level, and call Register when your library initializes at the Scene level.
   --  Runs_In_Editor: run the class's code in the editor too, as GDScript's @tool does.
   generic
      type Extended is new Godot.EditorScript.EditorScript with private;
      Name : Standard.String;
      Runs_In_Editor : Boolean := False;
      Run :
        access procedure
          (Self : in out Extended) := null;
   package Extension is

      procedure Register;

      --  The Ada object of Item, or null if Item is not an instance of this class.
      function Get (Item : Godot.Wrapper'Class) return access Extended;

   end Extension;

private

   --  Tell the runtime about this class, as the package elaborates.
   procedure Register;

end Godot.EditorScript;
