--  GENERATED from extension_api.json by tools/generate.py. DO NOT EDIT.
--  Regenerate with: make generate

with Godot.Object;
limited with Godot.Node;

package Godot.EditorSelection is

   type EditorSelection is new Godot.Object.Object with null record;

   --  A new EditorSelection, like EditorSelection.new () in GDScript.
   function Create return EditorSelection'Class;

   procedure Clear (Self : Godot.EditorSelection.EditorSelection);

   procedure Add_Node (Self : Godot.EditorSelection.EditorSelection; Node_Value : Godot.Node.Node'Class);

   procedure Remove_Node (Self : Godot.EditorSelection.EditorSelection; Node_Value : Godot.Node.Node'Class);

   function Get_Selected_Nodes (Self : Godot.EditorSelection.EditorSelection) return Godot.GArray;

   function Get_Top_Selected_Nodes (Self : Godot.EditorSelection.EditorSelection) return Godot.GArray;

   function Get_Transformable_Selected_Nodes (Self : Godot.EditorSelection.EditorSelection) return Godot.GArray;

   --  Make Extended, an Ada type derived from EditorSelection, a new Godot class named Name. Give the procedures
   --  that override Godot's virtual methods (Ready => My_Ready'Access...); leave out the others. Instantiate at
   --  library level, and call Register when your library initializes at the Scene level.
   --  Runs_In_Editor: run the class's code in the editor too, as GDScript's @tool does.
   generic
      type Extended is new Godot.EditorSelection.EditorSelection with private;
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

end Godot.EditorSelection;
