--  GENERATED from extension_api.json by tools/generate.py. DO NOT EDIT.
--  Regenerate with: make generate

with Godot.AudioStreamPlayback;
with System;

package Godot.AudioStreamPlaybackResampled is

   type AudioStreamPlaybackResampled is new Godot.AudioStreamPlayback.AudioStreamPlayback with null record;

   --  A new AudioStreamPlaybackResampled, like AudioStreamPlaybackResampled.new () in GDScript.
   function Create return AudioStreamPlaybackResampled'Class;

   procedure Begin_Resample (Self : Godot.AudioStreamPlaybackResampled.AudioStreamPlaybackResampled);

   --  Make Extended, an Ada type derived from AudioStreamPlaybackResampled, a new Godot class named Name. Give
   --  the procedures that override Godot's virtual methods (Ready => My_Ready'Access...); leave out the others.
   --  Instantiate at library level, and call Register when your library initializes at the Scene level.
   --  Runs_In_Editor: run the class's code in the editor too, as GDScript's @tool does.
   generic
      type Extended is new Godot.AudioStreamPlaybackResampled.AudioStreamPlaybackResampled with private;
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

end Godot.AudioStreamPlaybackResampled;
