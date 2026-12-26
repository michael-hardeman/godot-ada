--  GENERATED from extension_api.json by tools/generate.py. DO NOT EDIT.
--  Regenerate with: make generate

with Godot.AudioStreamPlaybackResampled;
with System;

package Godot.AudioStreamGeneratorPlayback is

   type AudioStreamGeneratorPlayback is new Godot.AudioStreamPlaybackResampled.AudioStreamPlaybackResampled
     with null record;

   function Push_Frame
     (Self  : Godot.AudioStreamGeneratorPlayback.AudioStreamGeneratorPlayback;
      Frame : Godot.Vector2) return Boolean;

   function Can_Push_Buffer
     (Self   : Godot.AudioStreamGeneratorPlayback.AudioStreamGeneratorPlayback;
      Amount : Integer) return Boolean;

   function Push_Buffer
     (Self   : Godot.AudioStreamGeneratorPlayback.AudioStreamGeneratorPlayback;
      Frames : Godot.PackedVector2Array) return Boolean;

   function Get_Frames_Available
     (Self : Godot.AudioStreamGeneratorPlayback.AudioStreamGeneratorPlayback) return Integer;

   function Get_Skips (Self : Godot.AudioStreamGeneratorPlayback.AudioStreamGeneratorPlayback) return Integer;

   procedure Clear_Buffer (Self : Godot.AudioStreamGeneratorPlayback.AudioStreamGeneratorPlayback);

   --  Make Extended, an Ada type derived from AudioStreamGeneratorPlayback, a new Godot class named Name. Give
   --  the procedures that override Godot's virtual methods (Ready => My_Ready'Access...); leave out the others.
   --  Instantiate at library level, and call Register when your library initializes at the Scene level.
   --  Runs_In_Editor: run the class's code in the editor too, as GDScript's @tool does.
   generic
      type Extended is new Godot.AudioStreamGeneratorPlayback.AudioStreamGeneratorPlayback with private;
      Name : Standard.String;
      Runs_In_Editor : Boolean := False;
      Mix_Resampled :
        access function
          (Self        : in out Extended;
           Dst_Buffer  : System.Address;
           Frame_Count : Integer)
          return Integer := null;
      Get_Stream_Sampling_Rate :
        access function
          (Self : in out Extended)
          return Float := null;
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

end Godot.AudioStreamGeneratorPlayback;
