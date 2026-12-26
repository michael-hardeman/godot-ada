--  GENERATED from extension_api.json by tools/generate.py. DO NOT EDIT.
--  Regenerate with: make generate

with Godot.Object;

package Godot.EditorFileSystemDirectory is

   type EditorFileSystemDirectory is new Godot.Object.Object with null record;

   --  A new EditorFileSystemDirectory, like EditorFileSystemDirectory.new () in GDScript.
   function Create return EditorFileSystemDirectory'Class;

   function Get_Subdir_Count (Self : Godot.EditorFileSystemDirectory.EditorFileSystemDirectory) return Integer;

   function Get_Subdir
     (Self : Godot.EditorFileSystemDirectory.EditorFileSystemDirectory;
      Idx  : Integer) return Godot.EditorFileSystemDirectory.EditorFileSystemDirectory'Class;

   function Get_File_Count (Self : Godot.EditorFileSystemDirectory.EditorFileSystemDirectory) return Integer;

   function Get_File
     (Self : Godot.EditorFileSystemDirectory.EditorFileSystemDirectory;
      Idx  : Integer) return Godot.GString;

   function Get_File_Path
     (Self : Godot.EditorFileSystemDirectory.EditorFileSystemDirectory;
      Idx  : Integer) return Godot.GString;

   function Get_File_Type
     (Self : Godot.EditorFileSystemDirectory.EditorFileSystemDirectory;
      Idx  : Integer) return Godot.StringName;

   function Get_File_Script_Class_Name
     (Self : Godot.EditorFileSystemDirectory.EditorFileSystemDirectory;
      Idx  : Integer) return Godot.GString;

   function Get_File_Script_Class_Extends
     (Self : Godot.EditorFileSystemDirectory.EditorFileSystemDirectory;
      Idx  : Integer) return Godot.GString;

   function Get_File_Import_Is_Valid
     (Self : Godot.EditorFileSystemDirectory.EditorFileSystemDirectory;
      Idx  : Integer) return Boolean;

   function Get_Name (Self : Godot.EditorFileSystemDirectory.EditorFileSystemDirectory) return Godot.GString;

   function Get_Path (Self : Godot.EditorFileSystemDirectory.EditorFileSystemDirectory) return Godot.GString;

   function Get_Parent
     (Self : Godot.EditorFileSystemDirectory.EditorFileSystemDirectory)
     return Godot.EditorFileSystemDirectory.EditorFileSystemDirectory'Class;

   function Find_File_Index
     (Self : Godot.EditorFileSystemDirectory.EditorFileSystemDirectory;
      Name : Godot.GString) return Integer;

   function Find_Dir_Index
     (Self : Godot.EditorFileSystemDirectory.EditorFileSystemDirectory;
      Name : Godot.GString) return Integer;

   --  Make Extended, an Ada type derived from EditorFileSystemDirectory, a new Godot class named Name. Give the
   --  procedures that override Godot's virtual methods (Ready => My_Ready'Access...); leave out the others.
   --  Instantiate at library level, and call Register when your library initializes at the Scene level.
   --  Runs_In_Editor: run the class's code in the editor too, as GDScript's @tool does.
   generic
      type Extended is new Godot.EditorFileSystemDirectory.EditorFileSystemDirectory with private;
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

end Godot.EditorFileSystemDirectory;
