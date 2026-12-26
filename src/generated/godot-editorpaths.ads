--  GENERATED from extension_api.json by tools/generate.py. DO NOT EDIT.
--  Regenerate with: make generate

with Godot.Object;

package Godot.EditorPaths is

   type EditorPaths is new Godot.Object.Object with null record;

   --  A new EditorPaths, like EditorPaths.new () in GDScript.
   function Create return EditorPaths'Class;

   function Get_Data_Dir (Self : Godot.EditorPaths.EditorPaths) return Godot.GString;

   function Get_Config_Dir (Self : Godot.EditorPaths.EditorPaths) return Godot.GString;

   function Get_Cache_Dir (Self : Godot.EditorPaths.EditorPaths) return Godot.GString;

   function Is_Self_Contained (Self : Godot.EditorPaths.EditorPaths) return Boolean;

   function Get_Self_Contained_File (Self : Godot.EditorPaths.EditorPaths) return Godot.GString;

   function Get_Project_Settings_Dir (Self : Godot.EditorPaths.EditorPaths) return Godot.GString;

   --  Make Extended, an Ada type derived from EditorPaths, a new Godot class named Name. Give the procedures
   --  that override Godot's virtual methods (Ready => My_Ready'Access...); leave out the others. Instantiate at
   --  library level, and call Register when your library initializes at the Scene level.
   --  Runs_In_Editor: run the class's code in the editor too, as GDScript's @tool does.
   generic
      type Extended is new Godot.EditorPaths.EditorPaths with private;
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

end Godot.EditorPaths;
