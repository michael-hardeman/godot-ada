--  GENERATED from extension_api.json by tools/generate.py. DO NOT EDIT.
--  Regenerate with: make generate

with Godot.Object;

package Godot.ShaderIncludeDB is

   type ShaderIncludeDB is new Godot.Object.Object with null record;

   --  A new ShaderIncludeDB, like ShaderIncludeDB.new () in GDScript.
   function Create return ShaderIncludeDB'Class;

   function List_Built_In_Include_Files return Godot.PackedStringArray;

   function Has_Built_In_Include_File (Filename : Godot.GString) return Boolean;

   function Get_Built_In_Include_File (Filename : Godot.GString) return Godot.GString;

   --  Make Extended, an Ada type derived from ShaderIncludeDB, a new Godot class named Name. Give the procedures
   --  that override Godot's virtual methods (Ready => My_Ready'Access...); leave out the others. Instantiate at
   --  library level, and call Register when your library initializes at the Scene level.
   --  Runs_In_Editor: run the class's code in the editor too, as GDScript's @tool does.
   generic
      type Extended is new Godot.ShaderIncludeDB.ShaderIncludeDB with private;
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

end Godot.ShaderIncludeDB;
