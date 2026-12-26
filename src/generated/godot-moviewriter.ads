--  GENERATED from extension_api.json by tools/generate.py. DO NOT EDIT.
--  Regenerate with: make generate

with Godot.Global_Scope;
with Godot.Object;
with Interfaces;
with System;
limited with Godot.AudioServer;
limited with Godot.Image;

package Godot.MovieWriter is

   type MovieWriter is new Godot.Object.Object with null record;

   --  A new MovieWriter, like MovieWriter.new () in GDScript.
   function Create return MovieWriter'Class;

   procedure Add_Writer (Writer : Godot.MovieWriter.MovieWriter'Class);

   --  Make Extended, an Ada type derived from MovieWriter, a new Godot class named Name. Give the procedures
   --  that override Godot's virtual methods (Ready => My_Ready'Access...); leave out the others. Instantiate at
   --  library level, and call Register when your library initializes at the Scene level.
   --  Runs_In_Editor: run the class's code in the editor too, as GDScript's @tool does.
   generic
      type Extended is new Godot.MovieWriter.MovieWriter with private;
      Name : Standard.String;
      Runs_In_Editor : Boolean := False;
      Get_Audio_Mix_Rate :
        access function
          (Self : in out Extended)
          return Interfaces.Unsigned_32 := null;
      Get_Audio_Speaker_Mode :
        access function
          (Self : in out Extended)
          return Godot.AudioServer.SpeakerMode := null;
      Handles_File :
        access function
          (Self : in out Extended;
           Path : Godot.GString)
          return Boolean := null;
      Get_Supported_Extensions :
        access function
          (Self : in out Extended)
          return Godot.PackedStringArray := null;
      Write_Begin :
        access function
          (Self       : in out Extended;
           Movie_Size : Godot.Vector2i;
           Fps        : Interfaces.Unsigned_32;
           Base_Path  : Godot.GString)
          return Godot.Global_Scope.Error := null;
      Write_Frame :
        access function
          (Self              : in out Extended;
           Frame_Image       : Godot.Image.Image'Class;
           Audio_Frame_Block : System.Address)
          return Godot.Global_Scope.Error := null;
      Write_End :
        access procedure
          (Self : in out Extended) := null;
   package Extension is

      procedure Register;

      --  The Ada object of Item, or null if Item is not an instance of this class.
      function Get (Item : Godot.Wrapper'Class) return access Extended;

   end Extension;

private

   --  Tell the runtime about this class, as the package elaborates.
   procedure Register;

end Godot.MovieWriter;
