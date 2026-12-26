--  GENERATED from extension_api.json by tools/generate.py. DO NOT EDIT.
--  Regenerate with: make generate

with Godot.RefCounted;

package Godot.EditorFileSystemImportFormatSupportQuery is

   type EditorFileSystemImportFormatSupportQuery is new Godot.RefCounted.RefCounted with null record;

   --  A new EditorFileSystemImportFormatSupportQuery, like EditorFileSystemImportFormatSupportQuery.new () in GDScript.
   function Create return EditorFileSystemImportFormatSupportQuery'Class;

   --  Make Extended, an Ada type derived from EditorFileSystemImportFormatSupportQuery, a new Godot class named
   --  Name. Give the procedures that override Godot's virtual methods (Ready => My_Ready'Access...); leave out
   --  the others. Instantiate at library level, and call Register when your library initializes at the Scene
   --  level.
   --  Runs_In_Editor: run the class's code in the editor too, as GDScript's @tool does.
   generic
      type Extended is new Godot.EditorFileSystemImportFormatSupportQuery.EditorFileSystemImportFormatSupportQuery
        with private;
      Name : Standard.String;
      Runs_In_Editor : Boolean := False;
      Is_Active :
        access function
          (Self : in out Extended)
          return Boolean := null;
      Get_File_Extensions :
        access function
          (Self : in out Extended)
          return Godot.PackedStringArray := null;
      Query :
        access function
          (Self : in out Extended)
          return Boolean := null;
   package Extension is

      procedure Register;

      --  The Ada object of Item, or null if Item is not an instance of this class.
      function Get (Item : Godot.Wrapper'Class) return access Extended;

   end Extension;

private

   --  Tell the runtime about this class, as the package elaborates.
   procedure Register;

end Godot.EditorFileSystemImportFormatSupportQuery;
