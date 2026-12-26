--  GENERATED from extension_api.json by tools/generate.py. DO NOT EDIT.
--  Regenerate with: make generate

with Godot.Node2D;
with Interfaces;
limited with Godot.AudioServer;
limited with Godot.AudioStream;
limited with Godot.AudioStreamPlayback;
limited with Godot.InputEvent;

package Godot.AudioStreamPlayer2D is

   type AudioStreamPlayer2D is new Godot.Node2D.Node2D with null record;

   --  A new AudioStreamPlayer2D, like AudioStreamPlayer2D.new () in GDScript.
   function Create return AudioStreamPlayer2D'Class;

   procedure Set_Stream
     (Self   : Godot.AudioStreamPlayer2D.AudioStreamPlayer2D;
      Stream : Godot.AudioStream.AudioStream'Class);

   function Get_Stream
     (Self : Godot.AudioStreamPlayer2D.AudioStreamPlayer2D) return Godot.AudioStream.AudioStream'Class;

   procedure Set_Volume_Db (Self : Godot.AudioStreamPlayer2D.AudioStreamPlayer2D; Volume_Db : Float);

   function Get_Volume_Db (Self : Godot.AudioStreamPlayer2D.AudioStreamPlayer2D) return Float;

   procedure Set_Volume_Linear (Self : Godot.AudioStreamPlayer2D.AudioStreamPlayer2D; Volume_Linear : Float);

   function Get_Volume_Linear (Self : Godot.AudioStreamPlayer2D.AudioStreamPlayer2D) return Float;

   procedure Set_Pitch_Scale (Self : Godot.AudioStreamPlayer2D.AudioStreamPlayer2D; Pitch_Scale : Float);

   function Get_Pitch_Scale (Self : Godot.AudioStreamPlayer2D.AudioStreamPlayer2D) return Float;

   procedure Play (Self : Godot.AudioStreamPlayer2D.AudioStreamPlayer2D; From_Position : Float := 0.0);

   procedure Seek (Self : Godot.AudioStreamPlayer2D.AudioStreamPlayer2D; To_Position : Float);

   procedure Stop (Self : Godot.AudioStreamPlayer2D.AudioStreamPlayer2D);

   function Is_Playing (Self : Godot.AudioStreamPlayer2D.AudioStreamPlayer2D) return Boolean;

   function Get_Playback_Position (Self : Godot.AudioStreamPlayer2D.AudioStreamPlayer2D) return Float;

   procedure Set_Bus (Self : Godot.AudioStreamPlayer2D.AudioStreamPlayer2D; Bus : Godot.StringName);

   function Get_Bus (Self : Godot.AudioStreamPlayer2D.AudioStreamPlayer2D) return Godot.StringName;

   procedure Set_Autoplay (Self : Godot.AudioStreamPlayer2D.AudioStreamPlayer2D; Enable : Boolean);

   function Is_Autoplay_Enabled (Self : Godot.AudioStreamPlayer2D.AudioStreamPlayer2D) return Boolean;

   procedure Set_Playing (Self : Godot.AudioStreamPlayer2D.AudioStreamPlayer2D; Enable : Boolean);

   procedure Set_Max_Distance (Self : Godot.AudioStreamPlayer2D.AudioStreamPlayer2D; Pixels : Float);

   function Get_Max_Distance (Self : Godot.AudioStreamPlayer2D.AudioStreamPlayer2D) return Float;

   procedure Set_Attenuation (Self : Godot.AudioStreamPlayer2D.AudioStreamPlayer2D; Curve : Float);

   function Get_Attenuation (Self : Godot.AudioStreamPlayer2D.AudioStreamPlayer2D) return Float;

   procedure Set_Area_Mask (Self : Godot.AudioStreamPlayer2D.AudioStreamPlayer2D; Mask : Interfaces.Unsigned_32);

   function Get_Area_Mask (Self : Godot.AudioStreamPlayer2D.AudioStreamPlayer2D) return Interfaces.Unsigned_32;

   procedure Set_Stream_Paused (Self : Godot.AudioStreamPlayer2D.AudioStreamPlayer2D; Pause : Boolean);

   function Get_Stream_Paused (Self : Godot.AudioStreamPlayer2D.AudioStreamPlayer2D) return Boolean;

   procedure Set_Max_Polyphony (Self : Godot.AudioStreamPlayer2D.AudioStreamPlayer2D; Max_Polyphony : Integer);

   function Get_Max_Polyphony (Self : Godot.AudioStreamPlayer2D.AudioStreamPlayer2D) return Integer;

   procedure Set_Panning_Strength (Self : Godot.AudioStreamPlayer2D.AudioStreamPlayer2D; Panning_Strength : Float);

   function Get_Panning_Strength (Self : Godot.AudioStreamPlayer2D.AudioStreamPlayer2D) return Float;

   function Has_Stream_Playback (Self : Godot.AudioStreamPlayer2D.AudioStreamPlayer2D) return Boolean;

   function Get_Stream_Playback
     (Self : Godot.AudioStreamPlayer2D.AudioStreamPlayer2D)
     return Godot.AudioStreamPlayback.AudioStreamPlayback'Class;

   procedure Set_Playback_Type
     (Self          : Godot.AudioStreamPlayer2D.AudioStreamPlayer2D;
      Playback_Type : Godot.AudioServer.PlaybackType);

   function Get_Playback_Type
     (Self : Godot.AudioStreamPlayer2D.AudioStreamPlayer2D) return Godot.AudioServer.PlaybackType;

   --  Make Extended, an Ada type derived from AudioStreamPlayer2D, a new Godot class named Name. Give the
   --  procedures that override Godot's virtual methods (Ready => My_Ready'Access...); leave out the others.
   --  Instantiate at library level, and call Register when your library initializes at the Scene level.
   --  Runs_In_Editor: run the class's code in the editor too, as GDScript's @tool does.
   generic
      type Extended is new Godot.AudioStreamPlayer2D.AudioStreamPlayer2D with private;
      Name : Standard.String;
      Runs_In_Editor : Boolean := False;
      Draw :
        access procedure
          (Self : in out Extended) := null;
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

end Godot.AudioStreamPlayer2D;
