--  GENERATED from extension_api.json by tools/generate.py. DO NOT EDIT.
--  Regenerate with: make generate

with Godot.Object;

package Godot.ScriptLanguage is

   type ScriptLanguage is new Godot.Object.Object with null record;

   type ScriptNameCasing is
     (SCRIPT_NAME_CASING_AUTO,
      SCRIPT_NAME_CASING_PASCAL_CASE,
      SCRIPT_NAME_CASING_SNAKE_CASE,
      SCRIPT_NAME_CASING_KEBAB_CASE,
      SCRIPT_NAME_CASING_CAMEL_CASE);
   for ScriptNameCasing use
     (SCRIPT_NAME_CASING_AUTO => 0,
      SCRIPT_NAME_CASING_PASCAL_CASE => 1,
      SCRIPT_NAME_CASING_SNAKE_CASE => 2,
      SCRIPT_NAME_CASING_KEBAB_CASE => 3,
      SCRIPT_NAME_CASING_CAMEL_CASE => 4);
   for ScriptNameCasing'Size use 64;

   --  Make Extended, an Ada type derived from ScriptLanguage, a new Godot class named Name. Give the procedures
   --  that override Godot's virtual methods (Ready => My_Ready'Access...); leave out the others. Instantiate at
   --  library level, and call Register when your library initializes at the Scene level.
   --  Runs_In_Editor: run the class's code in the editor too, as GDScript's @tool does.
   generic
      type Extended is new Godot.ScriptLanguage.ScriptLanguage with private;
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

end Godot.ScriptLanguage;
