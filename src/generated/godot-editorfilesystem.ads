--  GENERATED from extension_api.json by tools/generate.py. DO NOT EDIT.
--  Regenerate with: make generate

with Godot.Node;
limited with Godot.EditorFileSystemDirectory;
limited with Godot.InputEvent;

package Godot.EditorFileSystem is

   type EditorFileSystem is new Godot.Node.Node with null record;

   function Get_Filesystem
     (Self : Godot.EditorFileSystem.EditorFileSystem)
     return Godot.EditorFileSystemDirectory.EditorFileSystemDirectory'Class;

   function Is_Scanning (Self : Godot.EditorFileSystem.EditorFileSystem) return Boolean;

   function Is_Importing (Self : Godot.EditorFileSystem.EditorFileSystem) return Boolean;

   function Get_Scanning_Progress (Self : Godot.EditorFileSystem.EditorFileSystem) return Float;

   procedure Scan (Self : Godot.EditorFileSystem.EditorFileSystem);

   procedure Scan_Sources (Self : Godot.EditorFileSystem.EditorFileSystem);

   procedure Update_File (Self : Godot.EditorFileSystem.EditorFileSystem; Path : Godot.GString);

   function Get_Filesystem_Path
     (Self : Godot.EditorFileSystem.EditorFileSystem;
      Path : Godot.GString) return Godot.EditorFileSystemDirectory.EditorFileSystemDirectory'Class;

   function Get_File_Type (Self : Godot.EditorFileSystem.EditorFileSystem; Path : Godot.GString) return Godot.GString;

   procedure Reimport_Files (Self : Godot.EditorFileSystem.EditorFileSystem; Files : Godot.PackedStringArray);

   --  Make Extended, an Ada type derived from EditorFileSystem, a new Godot class named Name. Give the
   --  procedures that override Godot's virtual methods (Ready => My_Ready'Access...); leave out the others.
   --  Instantiate at library level, and call Register when your library initializes at the Scene level.
   --  Runs_In_Editor: run the class's code in the editor too, as GDScript's @tool does.
   generic
      type Extended is new Godot.EditorFileSystem.EditorFileSystem with private;
      Name : Standard.String;
      Runs_In_Editor : Boolean := False;
      Process :
        access procedure
          (Self        : in out Extended;
           Delta_Value : Long_Float) := null;
      Physics_Process :
        access procedure
          (Self        : in out Extended;
           Delta_Value : Long_Float) := null;
      Enter_Tree :
        access procedure
          (Self : in out Extended) := null;
      Exit_Tree :
        access procedure
          (Self : in out Extended) := null;
      Ready :
        access procedure
          (Self : in out Extended) := null;
      Get_Configuration_Warnings :
        access function
          (Self : in out Extended)
          return Godot.PackedStringArray := null;
      Get_Accessibility_Configuration_Warnings :
        access function
          (Self : in out Extended)
          return Godot.PackedStringArray := null;
      Input :
        access procedure
          (Self  : in out Extended;
           Event : Godot.InputEvent.InputEvent'Class) := null;
      Shortcut_Input :
        access procedure
          (Self  : in out Extended;
           Event : Godot.InputEvent.InputEvent'Class) := null;
      Unhandled_Input :
        access procedure
          (Self  : in out Extended;
           Event : Godot.InputEvent.InputEvent'Class) := null;
      Unhandled_Key_Input :
        access procedure
          (Self  : in out Extended;
           Event : Godot.InputEvent.InputEvent'Class) := null;
      Get_Focused_Accessibility_Element :
        access function
          (Self : in out Extended)
          return Godot.RID := null;
   package Extension is

      procedure Register;

      --  The Ada object of Item, or null if Item is not an instance of this class.
      function Get (Item : Godot.Wrapper'Class) return access Extended;

   end Extension;

private

   --  Tell the runtime about this class, as the package elaborates.
   procedure Register;

end Godot.EditorFileSystem;
