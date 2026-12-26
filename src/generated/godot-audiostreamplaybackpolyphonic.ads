--  GENERATED from extension_api.json by tools/generate.py. DO NOT EDIT.
--  Regenerate with: make generate

with Godot.AudioStreamPlayback;
with System;
limited with Godot.AudioServer;
limited with Godot.AudioStream;

package Godot.AudioStreamPlaybackPolyphonic is

   type AudioStreamPlaybackPolyphonic is new Godot.AudioStreamPlayback.AudioStreamPlayback with null record;

   INVALID_ID : constant := -1;

   function Play_Stream
     (Self          : Godot.AudioStreamPlaybackPolyphonic.AudioStreamPlaybackPolyphonic;
      Stream        : Godot.AudioStream.AudioStream'Class;
      From_Offset   : Float := 0.0;
      Volume_Db     : Float := 0.0;
      Pitch_Scale   : Float := 1.0;
      Playback_Type : Godot.AudioServer.PlaybackType;
      Bus           : Godot.StringName := +"Master") return Long_Long_Integer;

   procedure Set_Stream_Volume
     (Self      : Godot.AudioStreamPlaybackPolyphonic.AudioStreamPlaybackPolyphonic;
      Stream    : Long_Long_Integer;
      Volume_Db : Float);

   procedure Set_Stream_Pitch_Scale
     (Self        : Godot.AudioStreamPlaybackPolyphonic.AudioStreamPlaybackPolyphonic;
      Stream      : Long_Long_Integer;
      Pitch_Scale : Float);

   function Is_Stream_Playing
     (Self   : Godot.AudioStreamPlaybackPolyphonic.AudioStreamPlaybackPolyphonic;
      Stream : Long_Long_Integer) return Boolean;

   procedure Stop_Stream
     (Self   : Godot.AudioStreamPlaybackPolyphonic.AudioStreamPlaybackPolyphonic;
      Stream : Long_Long_Integer);

   --  Make Extended, an Ada type derived from AudioStreamPlaybackPolyphonic, a new Godot class named Name. Give
   --  the procedures that override Godot's virtual methods (Ready => My_Ready'Access...); leave out the others.
   --  Instantiate at library level, and call Register when your library initializes at the Scene level.
   --  Runs_In_Editor: run the class's code in the editor too, as GDScript's @tool does.
   generic
      type Extended is new Godot.AudioStreamPlaybackPolyphonic.AudioStreamPlaybackPolyphonic with private;
      Name : Standard.String;
      Runs_In_Editor : Boolean := False;
      Start :
        access procedure
          (Self     : in out Extended;
           From_Pos : Long_Float) := null;
      Stop :
        access procedure
          (Self : in out Extended) := null;
      Is_Playing :
        access function
          (Self : in out Extended)
          return Boolean := null;
      Get_Loop_Count :
        access function
          (Self : in out Extended)
          return Integer := null;
      Get_Playback_Position :
        access function
          (Self : in out Extended)
          return Long_Float := null;
      Seek :
        access procedure
          (Self     : in out Extended;
           Position : Long_Float) := null;
      Mix :
        access function
          (Self       : in out Extended;
           Buffer     : System.Address;
           Rate_Scale : Float;
           Frames     : Integer)
          return Integer := null;
      Tag_Used_Streams :
        access procedure
          (Self : in out Extended) := null;
      Set_Parameter :
        access procedure
          (Self  : in out Extended;
           Name  : Godot.StringName;
           Value : Godot.Variant) := null;
      Get_Parameter :
        access function
          (Self : in out Extended;
           Name : Godot.StringName)
          return Godot.Variant := null;
   package Extension is

      procedure Register;

      --  The Ada object of Item, or null if Item is not an instance of this class.
      function Get (Item : Godot.Wrapper'Class) return access Extended;

   end Extension;

private

   --  Tell the runtime about this class, as the package elaborates.
   procedure Register;

end Godot.AudioStreamPlaybackPolyphonic;
