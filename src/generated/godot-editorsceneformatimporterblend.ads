--  GENERATED from extension_api.json by tools/generate.py. DO NOT EDIT.
--  Regenerate with: make generate

with Godot.EditorSceneFormatImporter;
with Godot.Object;
with Interfaces;

package Godot.EditorSceneFormatImporterBlend is

   type EditorSceneFormatImporterBlend is new Godot.EditorSceneFormatImporter.EditorSceneFormatImporter
     with null record;

   --  A new EditorSceneFormatImporterBlend, like EditorSceneFormatImporterBlend.new () in GDScript.
   function Create return EditorSceneFormatImporterBlend'Class;

   --  Make Extended, an Ada type derived from EditorSceneFormatImporterBlend, a new Godot class named Name. Give
   --  the procedures that override Godot's virtual methods (Ready => My_Ready'Access...); leave out the others.
   --  Instantiate at library level, and call Register when your library initializes at the Scene level.
   --  Runs_In_Editor: run the class's code in the editor too, as GDScript's @tool does.
   generic
      type Extended is new Godot.EditorSceneFormatImporterBlend.EditorSceneFormatImporterBlend with private;
      Name : Standard.String;
      Runs_In_Editor : Boolean := False;
      Get_Extensions :
        access function
          (Self : in out Extended)
          return Godot.PackedStringArray := null;
      Import_Scene :
        access function
          (Self    : in out Extended;
           Path    : Godot.GString;
           Flags   : Interfaces.Unsigned_32;
           Options : Godot.Dictionary)
          return Godot.Object.Object'Class := null;
      Get_Import_Options :
        access procedure
          (Self : in out Extended;
           Path : Godot.GString) := null;
      Get_Option_Visibility :
        access function
          (Self          : in out Extended;
           Path          : Godot.GString;
           For_Animation : Boolean;
           Option        : Godot.GString)
          return Godot.Variant := null;
   package Extension is

      procedure Register;

      --  The Ada object of Item, or null if Item is not an instance of this class.
      function Get (Item : Godot.Wrapper'Class) return access Extended;

   end Extension;

private

   --  Tell the runtime about this class, as the package elaborates.
   procedure Register;

end Godot.EditorSceneFormatImporterBlend;
