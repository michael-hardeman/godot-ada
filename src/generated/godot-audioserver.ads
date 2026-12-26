--  GENERATED from extension_api.json by tools/generate.py. DO NOT EDIT.
--  Regenerate with: make generate

with Godot.Global_Scope;
with Godot.Object;
limited with Godot.AudioBusLayout;
limited with Godot.AudioEffect;
limited with Godot.AudioEffectInstance;
limited with Godot.AudioStream;

package Godot.AudioServer is

   type AudioServer is new Godot.Object.Object with null record;

   type SpeakerMode is
     (SPEAKER_MODE_STEREO,
      SPEAKER_SURROUND_31,
      SPEAKER_SURROUND_51,
      SPEAKER_SURROUND_71);
   for SpeakerMode use
     (SPEAKER_MODE_STEREO => 0,
      SPEAKER_SURROUND_31 => 1,
      SPEAKER_SURROUND_51 => 2,
      SPEAKER_SURROUND_71 => 3);
   for SpeakerMode'Size use 64;

   type PlaybackType is
     (PLAYBACK_TYPE_DEFAULT,
      PLAYBACK_TYPE_STREAM,
      PLAYBACK_TYPE_SAMPLE,
      PLAYBACK_TYPE_MAX);
   for PlaybackType use
     (PLAYBACK_TYPE_DEFAULT => 0,
      PLAYBACK_TYPE_STREAM => 1,
      PLAYBACK_TYPE_SAMPLE => 2,
      PLAYBACK_TYPE_MAX => 3);
   for PlaybackType'Size use 64;

   --  The engine's one instance of this class.
   function Singleton return AudioServer;

   --  A new AudioServer, like AudioServer.new () in GDScript.
   function Create return AudioServer'Class;

   procedure Set_Bus_Count (Self : Godot.AudioServer.AudioServer; Amount : Integer);

   function Get_Bus_Count (Self : Godot.AudioServer.AudioServer) return Integer;

   procedure Remove_Bus (Self : Godot.AudioServer.AudioServer; Index : Integer);

   procedure Add_Bus (Self : Godot.AudioServer.AudioServer; At_Position : Integer := -1);

   procedure Move_Bus
     (Self     : Godot.AudioServer.AudioServer;
      Index    : Integer;
      To_Index : Integer);

   procedure Set_Bus_Name
     (Self    : Godot.AudioServer.AudioServer;
      Bus_Idx : Integer;
      Name    : Godot.GString);

   function Get_Bus_Name (Self : Godot.AudioServer.AudioServer; Bus_Idx : Integer) return Godot.GString;

   function Get_Bus_Index (Self : Godot.AudioServer.AudioServer; Bus_Name : Godot.StringName) return Integer;

   function Get_Bus_Channels (Self : Godot.AudioServer.AudioServer; Bus_Idx : Integer) return Integer;

   procedure Set_Bus_Volume_Db
     (Self      : Godot.AudioServer.AudioServer;
      Bus_Idx   : Integer;
      Volume_Db : Float);

   function Get_Bus_Volume_Db (Self : Godot.AudioServer.AudioServer; Bus_Idx : Integer) return Float;

   procedure Set_Bus_Volume_Linear
     (Self          : Godot.AudioServer.AudioServer;
      Bus_Idx       : Integer;
      Volume_Linear : Float);

   function Get_Bus_Volume_Linear (Self : Godot.AudioServer.AudioServer; Bus_Idx : Integer) return Float;

   procedure Set_Bus_Send
     (Self    : Godot.AudioServer.AudioServer;
      Bus_Idx : Integer;
      Send    : Godot.StringName);

   function Get_Bus_Send (Self : Godot.AudioServer.AudioServer; Bus_Idx : Integer) return Godot.StringName;

   procedure Set_Bus_Solo
     (Self    : Godot.AudioServer.AudioServer;
      Bus_Idx : Integer;
      Enable  : Boolean);

   function Is_Bus_Solo (Self : Godot.AudioServer.AudioServer; Bus_Idx : Integer) return Boolean;

   procedure Set_Bus_Mute
     (Self    : Godot.AudioServer.AudioServer;
      Bus_Idx : Integer;
      Enable  : Boolean);

   function Is_Bus_Mute (Self : Godot.AudioServer.AudioServer; Bus_Idx : Integer) return Boolean;

   procedure Set_Bus_Bypass_Effects
     (Self    : Godot.AudioServer.AudioServer;
      Bus_Idx : Integer;
      Enable  : Boolean);

   function Is_Bus_Bypassing_Effects (Self : Godot.AudioServer.AudioServer; Bus_Idx : Integer) return Boolean;

   procedure Add_Bus_Effect
     (Self        : Godot.AudioServer.AudioServer;
      Bus_Idx     : Integer;
      Effect      : Godot.AudioEffect.AudioEffect'Class;
      At_Position : Integer := -1);

   procedure Remove_Bus_Effect
     (Self       : Godot.AudioServer.AudioServer;
      Bus_Idx    : Integer;
      Effect_Idx : Integer);

   function Get_Bus_Effect_Count (Self : Godot.AudioServer.AudioServer; Bus_Idx : Integer) return Integer;

   function Get_Bus_Effect
     (Self       : Godot.AudioServer.AudioServer;
      Bus_Idx    : Integer;
      Effect_Idx : Integer) return Godot.AudioEffect.AudioEffect'Class;

   function Get_Bus_Effect_Instance
     (Self       : Godot.AudioServer.AudioServer;
      Bus_Idx    : Integer;
      Effect_Idx : Integer;
      Channel    : Integer := 0) return Godot.AudioEffectInstance.AudioEffectInstance'Class;

   procedure Swap_Bus_Effects
     (Self          : Godot.AudioServer.AudioServer;
      Bus_Idx       : Integer;
      Effect_Idx    : Integer;
      By_Effect_Idx : Integer);

   procedure Set_Bus_Effect_Enabled
     (Self       : Godot.AudioServer.AudioServer;
      Bus_Idx    : Integer;
      Effect_Idx : Integer;
      Enabled    : Boolean);

   function Is_Bus_Effect_Enabled
     (Self       : Godot.AudioServer.AudioServer;
      Bus_Idx    : Integer;
      Effect_Idx : Integer) return Boolean;

   function Get_Bus_Peak_Volume_Left_Db
     (Self    : Godot.AudioServer.AudioServer;
      Bus_Idx : Integer;
      Channel : Integer) return Float;

   function Get_Bus_Peak_Volume_Right_Db
     (Self    : Godot.AudioServer.AudioServer;
      Bus_Idx : Integer;
      Channel : Integer) return Float;

   procedure Set_Playback_Speed_Scale (Self : Godot.AudioServer.AudioServer; Scale : Float);

   function Get_Playback_Speed_Scale (Self : Godot.AudioServer.AudioServer) return Float;

   procedure Lock (Self : Godot.AudioServer.AudioServer);

   procedure Unlock (Self : Godot.AudioServer.AudioServer);

   function Get_Speaker_Mode (Self : Godot.AudioServer.AudioServer) return Godot.AudioServer.SpeakerMode;

   function Get_Mix_Rate (Self : Godot.AudioServer.AudioServer) return Float;

   function Get_Input_Mix_Rate (Self : Godot.AudioServer.AudioServer) return Float;

   function Get_Driver_Name (Self : Godot.AudioServer.AudioServer) return Godot.GString;

   function Get_Output_Device_List (Self : Godot.AudioServer.AudioServer) return Godot.PackedStringArray;

   function Get_Output_Device (Self : Godot.AudioServer.AudioServer) return Godot.GString;

   procedure Set_Output_Device (Self : Godot.AudioServer.AudioServer; Name : Godot.GString);

   function Get_Time_To_Next_Mix (Self : Godot.AudioServer.AudioServer) return Long_Float;

   function Get_Time_Since_Last_Mix (Self : Godot.AudioServer.AudioServer) return Long_Float;

   function Get_Output_Latency (Self : Godot.AudioServer.AudioServer) return Long_Float;

   function Get_Input_Device_List (Self : Godot.AudioServer.AudioServer) return Godot.PackedStringArray;

   function Get_Input_Device (Self : Godot.AudioServer.AudioServer) return Godot.GString;

   procedure Set_Input_Device (Self : Godot.AudioServer.AudioServer; Name : Godot.GString);

   function Set_Input_Device_Active
     (Self   : Godot.AudioServer.AudioServer;
      Active : Boolean) return Godot.Global_Scope.Error;

   function Get_Input_Frames_Available (Self : Godot.AudioServer.AudioServer) return Integer;

   function Get_Input_Buffer_Length_Frames (Self : Godot.AudioServer.AudioServer) return Integer;

   function Get_Input_Frames (Self : Godot.AudioServer.AudioServer; Frames : Integer) return Godot.PackedVector2Array;

   procedure Set_Bus_Layout
     (Self       : Godot.AudioServer.AudioServer;
      Bus_Layout : Godot.AudioBusLayout.AudioBusLayout'Class);

   function Generate_Bus_Layout
     (Self : Godot.AudioServer.AudioServer) return Godot.AudioBusLayout.AudioBusLayout'Class;

   procedure Set_Enable_Tagging_Used_Audio_Streams (Self : Godot.AudioServer.AudioServer; Enable : Boolean);

   function Is_Stream_Registered_As_Sample
     (Self   : Godot.AudioServer.AudioServer;
      Stream : Godot.AudioStream.AudioStream'Class) return Boolean;

   procedure Register_Stream_As_Sample
     (Self   : Godot.AudioServer.AudioServer;
      Stream : Godot.AudioStream.AudioStream'Class);

   --  Make Extended, an Ada type derived from AudioServer, a new Godot class named Name. Give the procedures
   --  that override Godot's virtual methods (Ready => My_Ready'Access...); leave out the others. Instantiate at
   --  library level, and call Register when your library initializes at the Scene level.
   --  Runs_In_Editor: run the class's code in the editor too, as GDScript's @tool does.
   generic
      type Extended is new Godot.AudioServer.AudioServer with private;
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

end Godot.AudioServer;
