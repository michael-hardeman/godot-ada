--  GENERATED from extension_api.json by tools/generate.py. DO NOT EDIT.
--  Regenerate with: make generate

with Godot.Callables;
with Godot.Classes;
with Godot.Global_Scope;
with Godot.Object;
with Godot.Signals;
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

   --  Set_Input_Device_Active, raising Godot_Error unless the result is OK.
   procedure Set_Input_Device_Active (Self : Godot.AudioServer.AudioServer; Active : Boolean);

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

   --  The methods above, called on the Singleton.
   procedure Set_Bus_Count (Amount : Integer);
   function Get_Bus_Count return Integer;
   procedure Remove_Bus (Index : Integer);
   procedure Add_Bus (At_Position : Integer := -1);
   procedure Move_Bus (Index : Integer; To_Index : Integer);
   procedure Set_Bus_Name (Bus_Idx : Integer; Name : Godot.GString);
   function Get_Bus_Name (Bus_Idx : Integer) return Godot.GString;
   function Get_Bus_Index (Bus_Name : Godot.StringName) return Integer;
   function Get_Bus_Channels (Bus_Idx : Integer) return Integer;
   procedure Set_Bus_Volume_Db (Bus_Idx : Integer; Volume_Db : Float);
   function Get_Bus_Volume_Db (Bus_Idx : Integer) return Float;
   procedure Set_Bus_Volume_Linear (Bus_Idx : Integer; Volume_Linear : Float);
   function Get_Bus_Volume_Linear (Bus_Idx : Integer) return Float;
   procedure Set_Bus_Send (Bus_Idx : Integer; Send : Godot.StringName);
   function Get_Bus_Send (Bus_Idx : Integer) return Godot.StringName;
   procedure Set_Bus_Solo (Bus_Idx : Integer; Enable : Boolean);
   function Is_Bus_Solo (Bus_Idx : Integer) return Boolean;
   procedure Set_Bus_Mute (Bus_Idx : Integer; Enable : Boolean);
   function Is_Bus_Mute (Bus_Idx : Integer) return Boolean;
   procedure Set_Bus_Bypass_Effects (Bus_Idx : Integer; Enable : Boolean);
   function Is_Bus_Bypassing_Effects (Bus_Idx : Integer) return Boolean;
   procedure Add_Bus_Effect
     (Bus_Idx     : Integer;
      Effect      : Godot.AudioEffect.AudioEffect'Class;
      At_Position : Integer := -1);
   procedure Remove_Bus_Effect (Bus_Idx : Integer; Effect_Idx : Integer);
   function Get_Bus_Effect_Count (Bus_Idx : Integer) return Integer;
   function Get_Bus_Effect (Bus_Idx : Integer; Effect_Idx : Integer) return Godot.AudioEffect.AudioEffect'Class;
   function Get_Bus_Effect_Instance
     (Bus_Idx    : Integer;
      Effect_Idx : Integer;
      Channel    : Integer := 0) return Godot.AudioEffectInstance.AudioEffectInstance'Class;
   procedure Swap_Bus_Effects
     (Bus_Idx       : Integer;
      Effect_Idx    : Integer;
      By_Effect_Idx : Integer);
   procedure Set_Bus_Effect_Enabled
     (Bus_Idx    : Integer;
      Effect_Idx : Integer;
      Enabled    : Boolean);
   function Is_Bus_Effect_Enabled (Bus_Idx : Integer; Effect_Idx : Integer) return Boolean;
   function Get_Bus_Peak_Volume_Left_Db (Bus_Idx : Integer; Channel : Integer) return Float;
   function Get_Bus_Peak_Volume_Right_Db (Bus_Idx : Integer; Channel : Integer) return Float;
   procedure Set_Playback_Speed_Scale (Scale : Float);
   function Get_Playback_Speed_Scale return Float;
   procedure Lock;
   procedure Unlock;
   function Get_Speaker_Mode return Godot.AudioServer.SpeakerMode;
   function Get_Mix_Rate return Float;
   function Get_Input_Mix_Rate return Float;
   function Get_Driver_Name return Godot.GString;
   function Get_Output_Device_List return Godot.PackedStringArray;
   function Get_Output_Device return Godot.GString;
   procedure Set_Output_Device (Name : Godot.GString);
   function Get_Time_To_Next_Mix return Long_Float;
   function Get_Time_Since_Last_Mix return Long_Float;
   function Get_Output_Latency return Long_Float;
   function Get_Input_Device_List return Godot.PackedStringArray;
   function Get_Input_Device return Godot.GString;
   procedure Set_Input_Device (Name : Godot.GString);
   function Set_Input_Device_Active (Active : Boolean) return Godot.Global_Scope.Error;
   procedure Set_Input_Device_Active (Active : Boolean);
   function Get_Input_Frames_Available return Integer;
   function Get_Input_Buffer_Length_Frames return Integer;
   function Get_Input_Frames (Frames : Integer) return Godot.PackedVector2Array;
   procedure Set_Bus_Layout (Bus_Layout : Godot.AudioBusLayout.AudioBusLayout'Class);
   function Generate_Bus_Layout return Godot.AudioBusLayout.AudioBusLayout'Class;
   procedure Set_Enable_Tagging_Used_Audio_Streams (Enable : Boolean);
   function Is_Stream_Registered_As_Sample (Stream : Godot.AudioStream.AudioStream'Class) return Boolean;
   procedure Register_Stream_As_Sample (Stream : Godot.AudioStream.AudioStream'Class);

   --  Make Extended, an Ada type derived from AudioServer, a new Godot class named Name. Give the procedures
   --  that override Godot's virtual methods (Ready => My_Ready'Access...); leave out the others. Instantiate at
   --  library level, and call Register when your library initializes at the Scene level (on the main thread).
   --  Runs_In_Editor: run the class's code in the editor too, as GDScript's @tool does.
   generic
      type Extended is new Godot.AudioServer.AudioServer with private;
      Name : Standard.String;
      Runs_In_Editor : Boolean := False;
      --  Every notification the object receives, as _notification in GDScript: What is one of the
      --  NOTIFICATION_ constants of this class and its ancestors, such as NOTIFICATION_READY.
      Notification : access procedure (Self : in out Extended; What : Integer) := null;
   package Extension is

      package Shared is new Godot.Classes (Extended, Name, "AudioServer", Runs_In_Editor, Notification);

      --  Make the class known to Godot, with the overrides given and every method, property and signal
      --  instantiated so far.
      procedure Register;

      --  Methods, properties and signals: see Godot.Classes, which documents them.
      procedure Add_Signal
        (Signal    : Standard.String;
         Arguments : Godot.Signals.Argument_List := Godot.Signals.NO_ARGUMENTS) renames Shared.Add_Signal;
      subtype Method is Shared.Method;
      function To_Callable (Self : Extended; Call : not null Method) return Godot.Callable
        renames Shared.To_Callable;
      procedure Add_Method
        (Method_Name : Standard.String;
         Call        : not null Method;
         Arguments   : Godot.Signals.Argument_List := Godot.Signals.NO_ARGUMENTS;
         Defaults    : Godot.Variant_Array := Godot.NO_VARIANTS) renames Shared.Add_Method;
      subtype Function_Method is Shared.Function_Method;
      procedure Add_Method
        (Method_Name : Standard.String;
         Call        : not null Function_Method;
         Arguments   : Godot.Signals.Argument_List := Godot.Signals.NO_ARGUMENTS;
         Result      : Godot.Variant_Type := Godot.TYPE_NIL;
         Defaults    : Godot.Variant_Array := Godot.NO_VARIANTS) renames Shared.Add_Method;
      procedure Add_Static_Method
        (Method_Name : Standard.String;
         Call        : not null Godot.Callables.Procedure_Access;
         Arguments   : Godot.Signals.Argument_List := Godot.Signals.NO_ARGUMENTS;
         Defaults    : Godot.Variant_Array := Godot.NO_VARIANTS) renames Shared.Add_Static_Method;
      procedure Add_Static_Method
        (Method_Name : Standard.String;
         Call        : not null Godot.Callables.Function_Access;
         Arguments   : Godot.Signals.Argument_List := Godot.Signals.NO_ARGUMENTS;
         Result      : Godot.Variant_Type := Godot.TYPE_NIL;
         Defaults    : Godot.Variant_Array := Godot.NO_VARIANTS) renames Shared.Add_Static_Method;
      subtype Getter is Shared.Getter;
      subtype Setter is Shared.Setter;
      procedure Add_Property
        (Property    : Standard.String;
         Kind        : Godot.Variant_Type;
         Get         : not null Getter;
         Set         : Setter := null;
         Hint        : Godot.Global_Scope.PropertyHint := Godot.Global_Scope.PROPERTY_HINT_NONE;
         Hint_String : Standard.String := "";
         Usage       : Godot.Global_Scope.PropertyUsageFlags := Godot.Global_Scope.PROPERTY_USAGE_DEFAULT)
        renames Shared.Add_Property;
      function Get (Item : Godot.Wrapper'Class) return access Extended renames Shared.Get;
      generic package Property renames Shared.Property;
      generic package Read_Only_Property renames Shared.Read_Only_Property;
      generic package Function_0 renames Shared.Function_0;
      generic package Function_1 renames Shared.Function_1;
      generic package Function_2 renames Shared.Function_2;
      generic package Function_3 renames Shared.Function_3;
      generic package Function_4 renames Shared.Function_4;
      generic package Procedure_0 renames Shared.Procedure_0;
      generic package Procedure_1 renames Shared.Procedure_1;
      generic package Procedure_2 renames Shared.Procedure_2;
      generic package Procedure_3 renames Shared.Procedure_3;
      generic package Procedure_4 renames Shared.Procedure_4;
      generic package Signal_0 renames Shared.Signal_0;
      generic package Signal_1 renames Shared.Signal_1;
      generic package Signal_2 renames Shared.Signal_2;
      generic package Signal_3 renames Shared.Signal_3;
      generic package Signal_4 renames Shared.Signal_4;

   end Extension;

private

   --  Tell the runtime about this class, as the package elaborates.
   procedure Register;

end Godot.AudioServer;
