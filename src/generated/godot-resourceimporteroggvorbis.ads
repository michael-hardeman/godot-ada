--  GENERATED from extension_api.json by tools/generate.py. DO NOT EDIT.
--  Regenerate with: make generate

with Godot.ResourceImporter;
limited with Godot.AudioStreamOggVorbis;

package Godot.ResourceImporterOggVorbis is

   type ResourceImporterOggVorbis is new Godot.ResourceImporter.ResourceImporter with null record;

   --  A new ResourceImporterOggVorbis, like ResourceImporterOggVorbis.new () in GDScript.
   function Create return ResourceImporterOggVorbis'Class;

   function Load_From_Buffer
     (Stream_Data : Godot.PackedByteArray) return Godot.AudioStreamOggVorbis.AudioStreamOggVorbis'Class;

   function Load_From_File (Path : Godot.GString) return Godot.AudioStreamOggVorbis.AudioStreamOggVorbis'Class;

   --  Make Extended, an Ada type derived from ResourceImporterOggVorbis, a new Godot class named Name. Give the
   --  procedures that override Godot's virtual methods (Ready => My_Ready'Access...); leave out the others.
   --  Instantiate at library level, and call Register when your library initializes at the Scene level.
   --  Runs_In_Editor: run the class's code in the editor too, as GDScript's @tool does.
   generic
      type Extended is new Godot.ResourceImporterOggVorbis.ResourceImporterOggVorbis with private;
      Name : Standard.String;
      Runs_In_Editor : Boolean := False;
      Get_Build_Dependencies :
        access function
          (Self : in out Extended;
           Path : Godot.GString)
          return Godot.PackedStringArray := null;
   package Extension is

      procedure Register;

      --  The Ada object of Item, or null if Item is not an instance of this class.
      function Get (Item : Godot.Wrapper'Class) return access Extended;

   end Extension;

private

   --  Tell the runtime about this class, as the package elaborates.
   procedure Register;

end Godot.ResourceImporterOggVorbis;
