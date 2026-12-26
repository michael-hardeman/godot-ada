--  GENERATED from extension_api.json by tools/generate.py. DO NOT EDIT.
--  Regenerate with: make generate

with Godot.AudioServer;
with Godot.AudioStream;
with Godot.Runtime;
with Godot.Virtuals;
with Interfaces;
with Godot.Virtuals.AudioStreamPlayback;

package body Godot.AudioStreamPlaybackPolyphonic is

   pragma Warnings (Off, "use clause for type*");
   use type Interfaces.Integer_64;
   use type Interfaces.Unsigned_8;
   pragma Warnings (On, "use clause for type*");

   function Make (Handle : System.Address; Counted : Boolean) return Godot.Wrapper'Class is
   begin
      return Result : Godot.AudioStreamPlaybackPolyphonic.AudioStreamPlaybackPolyphonic do
         Godot.Wrapper (Result).Handle := Handle;
         Godot.Wrapper (Result).Counted := Counted;
      end return;
   end Make;

   Play_Stream_Bind : Runtime.Method_Cache;

   function Play_Stream
     (Self          : Godot.AudioStreamPlaybackPolyphonic.AudioStreamPlaybackPolyphonic;
      Stream        : Godot.AudioStream.AudioStream'Class;
      From_Offset   : Float := 0.0;
      Volume_Db     : Float := 0.0;
      Pitch_Scale   : Float := 1.0;
      Playback_Type : Godot.AudioServer.PlaybackType;
      Bus           : Godot.StringName := "Master") return Long_Long_Integer is
      Stream_Argument : aliased constant System.Address := Godot.Handle (Stream);
      From_Offset_Argument : aliased constant Long_Float := Long_Float (From_Offset);
      Volume_Db_Argument : aliased constant Long_Float := Long_Float (Volume_Db);
      Pitch_Scale_Argument : aliased constant Long_Float := Long_Float (Pitch_Scale);
      Playback_Type_Argument : aliased constant Interfaces.Integer_64 :=
        Godot.AudioServer.PlaybackType'Enum_Rep (Playback_Type);
      Result : aliased Interfaces.Integer_64 := 0;
   begin
      Runtime.Call (Play_Stream_Bind, "AudioStreamPlaybackPolyphonic", "play_stream", 1846744803,
         Runtime.Not_Null (Godot.Handle (Self)), [Stream_Argument'Address, From_Offset_Argument'Address,
         Volume_Db_Argument'Address, Pitch_Scale_Argument'Address, Playback_Type_Argument'Address,
         Bus.Value.Native'Address], Result'Address);
      return Long_Long_Integer (Result);
   end Play_Stream;

   function Play_Stream
     (Self        : Godot.AudioStreamPlaybackPolyphonic.AudioStreamPlaybackPolyphonic;
      Stream      : Godot.AudioStream.AudioStream'Class;
      From_Offset : Float := 0.0;
      Volume_Db   : Float := 0.0;
      Pitch_Scale : Float := 1.0;
      Bus         : Godot.StringName := "Master") return Long_Long_Integer is
      Stream_Argument : aliased constant System.Address := Godot.Handle (Stream);
      From_Offset_Argument : aliased constant Long_Float := Long_Float (From_Offset);
      Volume_Db_Argument : aliased constant Long_Float := Long_Float (Volume_Db);
      Pitch_Scale_Argument : aliased constant Long_Float := Long_Float (Pitch_Scale);
      Playback_Type_Argument : aliased constant Interfaces.Integer_64 := 0;
      Result : aliased Interfaces.Integer_64 := 0;
   begin
      Runtime.Call (Play_Stream_Bind, "AudioStreamPlaybackPolyphonic", "play_stream", 1846744803,
         Runtime.Not_Null (Godot.Handle (Self)), [Stream_Argument'Address, From_Offset_Argument'Address,
         Volume_Db_Argument'Address, Pitch_Scale_Argument'Address, Playback_Type_Argument'Address,
         Bus.Value.Native'Address], Result'Address);
      return Long_Long_Integer (Result);
   end Play_Stream;

   Set_Stream_Volume_Bind : Runtime.Method_Cache;

   procedure Set_Stream_Volume
     (Self      : Godot.AudioStreamPlaybackPolyphonic.AudioStreamPlaybackPolyphonic;
      Stream    : Long_Long_Integer;
      Volume_Db : Float) is
      Stream_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Stream);
      Volume_Db_Argument : aliased constant Long_Float := Long_Float (Volume_Db);
   begin
      Runtime.Call (Set_Stream_Volume_Bind, "AudioStreamPlaybackPolyphonic", "set_stream_volume", 1602489585,
         Runtime.Not_Null (Godot.Handle (Self)), [Stream_Argument'Address, Volume_Db_Argument'Address],
         System.Null_Address);
   end Set_Stream_Volume;

   Set_Stream_Pitch_Scale_Bind : Runtime.Method_Cache;

   procedure Set_Stream_Pitch_Scale
     (Self        : Godot.AudioStreamPlaybackPolyphonic.AudioStreamPlaybackPolyphonic;
      Stream      : Long_Long_Integer;
      Pitch_Scale : Float) is
      Stream_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Stream);
      Pitch_Scale_Argument : aliased constant Long_Float := Long_Float (Pitch_Scale);
   begin
      Runtime.Call (Set_Stream_Pitch_Scale_Bind, "AudioStreamPlaybackPolyphonic", "set_stream_pitch_scale",
         1602489585, Runtime.Not_Null (Godot.Handle (Self)), [Stream_Argument'Address, Pitch_Scale_Argument'Address],
         System.Null_Address);
   end Set_Stream_Pitch_Scale;

   Is_Stream_Playing_Bind : Runtime.Method_Cache;

   function Is_Stream_Playing
     (Self   : Godot.AudioStreamPlaybackPolyphonic.AudioStreamPlaybackPolyphonic;
      Stream : Long_Long_Integer) return Boolean is
      Stream_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Stream);
      Result : aliased Interfaces.Unsigned_8 := 0;
   begin
      Runtime.Call (Is_Stream_Playing_Bind, "AudioStreamPlaybackPolyphonic", "is_stream_playing", 1116898809,
         Runtime.Not_Null (Godot.Handle (Self)), [Stream_Argument'Address], Result'Address);
      return Result /= 0;
   end Is_Stream_Playing;

   Stop_Stream_Bind : Runtime.Method_Cache;

   procedure Stop_Stream
     (Self   : Godot.AudioStreamPlaybackPolyphonic.AudioStreamPlaybackPolyphonic;
      Stream : Long_Long_Integer) is
      Stream_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Stream);
   begin
      Runtime.Call (Stop_Stream_Bind, "AudioStreamPlaybackPolyphonic", "stop_stream", 1286410249,
         Runtime.Not_Null (Godot.Handle (Self)), [Stream_Argument'Address], System.Null_Address);
   end Stop_Stream;

   package body Extension is

      pragma Warnings (Off, "*is not modified, could be declared constant");
      Start_Callback :
        access procedure
          (Self     : in out Extended;
           From_Pos : Long_Float) := Start;
      procedure Start_Thunk
        is new Godot.Virtuals.AudioStreamPlayback.Start
          (Extended, Start_Callback);
      Stop_Callback :
        access procedure
          (Self : in out Extended) := Stop;
      procedure Stop_Thunk
        is new Godot.Virtuals.AudioStreamPlayback.Stop
          (Extended, Stop_Callback);
      Is_Playing_Callback :
        access function
          (Self : in out Extended)
          return Boolean := Is_Playing;
      procedure Is_Playing_Thunk
        is new Godot.Virtuals.AudioStreamPlayback.Is_Playing
          (Extended, Is_Playing_Callback);
      Get_Loop_Count_Callback :
        access function
          (Self : in out Extended)
          return Integer := Get_Loop_Count;
      procedure Get_Loop_Count_Thunk
        is new Godot.Virtuals.AudioStreamPlayback.Get_Loop_Count
          (Extended, Get_Loop_Count_Callback);
      Get_Playback_Position_Callback :
        access function
          (Self : in out Extended)
          return Long_Float := Get_Playback_Position;
      procedure Get_Playback_Position_Thunk
        is new Godot.Virtuals.AudioStreamPlayback.Get_Playback_Position
          (Extended, Get_Playback_Position_Callback);
      Seek_Callback :
        access procedure
          (Self     : in out Extended;
           Position : Long_Float) := Seek;
      procedure Seek_Thunk
        is new Godot.Virtuals.AudioStreamPlayback.Seek
          (Extended, Seek_Callback);
      Mix_Callback :
        access function
          (Self       : in out Extended;
           Buffer     : System.Address;
           Rate_Scale : Float;
           Frames     : Integer)
          return Integer := Mix;
      procedure Mix_Thunk
        is new Godot.Virtuals.AudioStreamPlayback.Mix
          (Extended, Mix_Callback);
      Tag_Used_Streams_Callback :
        access procedure
          (Self : in out Extended) := Tag_Used_Streams;
      procedure Tag_Used_Streams_Thunk
        is new Godot.Virtuals.AudioStreamPlayback.Tag_Used_Streams
          (Extended, Tag_Used_Streams_Callback);
      Set_Parameter_Callback :
        access procedure
          (Self  : in out Extended;
           Name  : Godot.StringName;
           Value : Godot.Variant) := Set_Parameter;
      procedure Set_Parameter_Thunk
        is new Godot.Virtuals.AudioStreamPlayback.Set_Parameter
          (Extended, Set_Parameter_Callback);
      Get_Parameter_Callback :
        access function
          (Self : in out Extended;
           Name : Godot.StringName)
          return Godot.Variant := Get_Parameter;
      procedure Get_Parameter_Thunk
        is new Godot.Virtuals.AudioStreamPlayback.Get_Parameter
          (Extended, Get_Parameter_Callback);
      pragma Warnings (On, "*is not modified, could be declared constant");

      procedure Register is
      begin
         Shared.Start_Class;
         if Start /= null then
            Shared.Add_Virtual ("_start", Start_Thunk'Unrestricted_Access);
         end if;
         if Stop /= null then
            Shared.Add_Virtual ("_stop", Stop_Thunk'Unrestricted_Access);
         end if;
         if Is_Playing /= null then
            Shared.Add_Virtual ("_is_playing", Is_Playing_Thunk'Unrestricted_Access);
         end if;
         if Get_Loop_Count /= null then
            Shared.Add_Virtual ("_get_loop_count", Get_Loop_Count_Thunk'Unrestricted_Access);
         end if;
         if Get_Playback_Position /= null then
            Shared.Add_Virtual ("_get_playback_position", Get_Playback_Position_Thunk'Unrestricted_Access);
         end if;
         if Seek /= null then
            Shared.Add_Virtual ("_seek", Seek_Thunk'Unrestricted_Access);
         end if;
         if Mix /= null then
            Shared.Add_Virtual ("_mix", Mix_Thunk'Unrestricted_Access);
         end if;
         if Tag_Used_Streams /= null then
            Shared.Add_Virtual ("_tag_used_streams", Tag_Used_Streams_Thunk'Unrestricted_Access);
         end if;
         if Set_Parameter /= null then
            Shared.Add_Virtual ("_set_parameter", Set_Parameter_Thunk'Unrestricted_Access);
         end if;
         if Get_Parameter /= null then
            Shared.Add_Virtual ("_get_parameter", Get_Parameter_Thunk'Unrestricted_Access);
         end if;
         Shared.Finish_Class;
      end Register;

   end Extension;

   procedure Register is
   begin
      Runtime.Register_Class ("AudioStreamPlaybackPolyphonic",
        Godot.AudioStreamPlaybackPolyphonic.AudioStreamPlaybackPolyphonic'Tag, Make'Access, Counted => True);
   end Register;

begin
   Register;
end Godot.AudioStreamPlaybackPolyphonic;
