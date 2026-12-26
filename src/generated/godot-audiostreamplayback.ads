--  GENERATED from extension_api.json by tools/generate.py. DO NOT EDIT.
--  Regenerate with: make generate

with Godot.RefCounted;
with System;
limited with Godot.AudioSamplePlayback;

package Godot.AudioStreamPlayback is

   type AudioStreamPlayback is new Godot.RefCounted.RefCounted with null record;

   --  A new AudioStreamPlayback, like AudioStreamPlayback.new () in GDScript.
   function Create return AudioStreamPlayback'Class;

   procedure Set_Sample_Playback
     (Self            : Godot.AudioStreamPlayback.AudioStreamPlayback;
      Playback_Sample : Godot.AudioSamplePlayback.AudioSamplePlayback'Class);

   function Get_Sample_Playback
     (Self : Godot.AudioStreamPlayback.AudioStreamPlayback)
     return Godot.AudioSamplePlayback.AudioSamplePlayback'Class;

   function Mix_Audio
     (Self       : Godot.AudioStreamPlayback.AudioStreamPlayback;
      Rate_Scale : Float;
      Frames     : Integer) return Godot.PackedVector2Array;

   procedure Start (Self : Godot.AudioStreamPlayback.AudioStreamPlayback; From_Pos : Long_Float := 0.0);

   procedure Seek (Self : Godot.AudioStreamPlayback.AudioStreamPlayback; Time : Long_Float := 0.0);

   procedure Stop (Self : Godot.AudioStreamPlayback.AudioStreamPlayback);

   function Get_Loop_Count (Self : Godot.AudioStreamPlayback.AudioStreamPlayback) return Integer;

   function Get_Playback_Position (Self : Godot.AudioStreamPlayback.AudioStreamPlayback) return Long_Float;

   function Is_Playing (Self : Godot.AudioStreamPlayback.AudioStreamPlayback) return Boolean;

   --  Make Extended, an Ada type derived from AudioStreamPlayback, a new Godot class named Name. Give the
   --  procedures that override Godot's virtual methods (Ready => My_Ready'Access...); leave out the others.
   --  Instantiate at library level, and call Register when your library initializes at the Scene level.
   --  Runs_In_Editor: run the class's code in the editor too, as GDScript's @tool does.
   generic
      type Extended is new Godot.AudioStreamPlayback.AudioStreamPlayback with private;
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

end Godot.AudioStreamPlayback;
