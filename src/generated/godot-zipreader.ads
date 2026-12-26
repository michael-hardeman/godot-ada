--  GENERATED from extension_api.json by tools/generate.py. DO NOT EDIT.
--  Regenerate with: make generate

with Godot.Global_Scope;
with Godot.RefCounted;

package Godot.ZIPReader is

   type ZIPReader is new Godot.RefCounted.RefCounted with null record;

   --  A new ZIPReader, like ZIPReader.new () in GDScript.
   function Create return ZIPReader'Class;

   function Open (Self : Godot.ZIPReader.ZIPReader; Path : Godot.GString) return Godot.Global_Scope.Error;

   function Close (Self : Godot.ZIPReader.ZIPReader) return Godot.Global_Scope.Error;

   function Get_Files (Self : Godot.ZIPReader.ZIPReader) return Godot.PackedStringArray;

   function Read_File
     (Self           : Godot.ZIPReader.ZIPReader;
      Path           : Godot.GString;
      Case_Sensitive : Boolean := True) return Godot.PackedByteArray;

   function File_Exists
     (Self           : Godot.ZIPReader.ZIPReader;
      Path           : Godot.GString;
      Case_Sensitive : Boolean := True) return Boolean;

   function Get_Compression_Level
     (Self           : Godot.ZIPReader.ZIPReader;
      Path           : Godot.GString;
      Case_Sensitive : Boolean := True) return Integer;

   --  Make Extended, an Ada type derived from ZIPReader, a new Godot class named Name. Give the procedures that
   --  override Godot's virtual methods (Ready => My_Ready'Access...); leave out the others. Instantiate at
   --  library level, and call Register when your library initializes at the Scene level.
   --  Runs_In_Editor: run the class's code in the editor too, as GDScript's @tool does.
   generic
      type Extended is new Godot.ZIPReader.ZIPReader with private;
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

end Godot.ZIPReader;
