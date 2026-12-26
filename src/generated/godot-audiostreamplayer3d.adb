--  GENERATED from extension_api.json by tools/generate.py. DO NOT EDIT.
--  Regenerate with: make generate

with Godot.AudioServer;
with Godot.AudioStream;
with Godot.AudioStreamPlayback;
with Godot.InputEvent;
with Godot.Runtime;
with Godot.Virtuals;
with System;
with Ada.Unchecked_Deallocation;
with System.Address_To_Access_Conversions;
with Godot.Registry;
with Godot.Virtuals.Node;

package body Godot.AudioStreamPlayer3D is

   pragma Warnings (Off, "use clause for type*");
   use type Interfaces.Integer_64;
   use type Interfaces.Unsigned_8;
   pragma Warnings (On, "use clause for type*");

   function Make (Handle : System.Address; Counted : Boolean) return Godot.Wrapper'Class is
   begin
      return Result : Godot.AudioStreamPlayer3D.AudioStreamPlayer3D do
         Godot.Wrapper (Result).Handle := Handle;
         Godot.Wrapper (Result).Counted := Counted;
      end return;
   end Make;

   function Create return AudioStreamPlayer3D'Class is
   begin
      return AudioStreamPlayer3D'Class (Runtime.Construct_Object ("AudioStreamPlayer3D", AudioStreamPlayer3D'Tag));
   end Create;

   Set_Stream_Bind : Runtime.Method_Cache;

   procedure Set_Stream
     (Self   : Godot.AudioStreamPlayer3D.AudioStreamPlayer3D;
      Stream : Godot.AudioStream.AudioStream'Class) is
      Stream_Argument : aliased constant System.Address := Godot.Handle (Stream);
   begin
      Runtime.Call (Set_Stream_Bind, "AudioStreamPlayer3D", "set_stream", 2210767741,
         Runtime.Not_Null (Godot.Handle (Self)), [Stream_Argument'Address], System.Null_Address);
   end Set_Stream;

   Get_Stream_Bind : Runtime.Method_Cache;

   function Get_Stream
     (Self : Godot.AudioStreamPlayer3D.AudioStreamPlayer3D) return Godot.AudioStream.AudioStream'Class is
      Result : aliased System.Address := System.Null_Address;
   begin
      Runtime.Call (Get_Stream_Bind, "AudioStreamPlayer3D", "get_stream", 160907539,
         Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, Result'Address);
      return Godot.AudioStream.AudioStream'Class (Runtime.Wrap (Result, Godot.AudioStream.AudioStream'Tag,
         Owned => True));
   end Get_Stream;

   Set_Volume_Db_Bind : Runtime.Method_Cache;

   procedure Set_Volume_Db (Self : Godot.AudioStreamPlayer3D.AudioStreamPlayer3D; Volume_Db : Float) is
      Volume_Db_Argument : aliased constant Long_Float := Long_Float (Volume_Db);
   begin
      Runtime.Call (Set_Volume_Db_Bind, "AudioStreamPlayer3D", "set_volume_db", 373806689,
         Runtime.Not_Null (Godot.Handle (Self)), [Volume_Db_Argument'Address], System.Null_Address);
   end Set_Volume_Db;

   Get_Volume_Db_Bind : Runtime.Method_Cache;

   function Get_Volume_Db (Self : Godot.AudioStreamPlayer3D.AudioStreamPlayer3D) return Float is
      Result : aliased Long_Float := 0.0;
   begin
      Runtime.Call (Get_Volume_Db_Bind, "AudioStreamPlayer3D", "get_volume_db", 1740695150,
         Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, Result'Address);
      return Float (Result);
   end Get_Volume_Db;

   Set_Volume_Linear_Bind : Runtime.Method_Cache;

   procedure Set_Volume_Linear (Self : Godot.AudioStreamPlayer3D.AudioStreamPlayer3D; Volume_Linear : Float) is
      Volume_Linear_Argument : aliased constant Long_Float := Long_Float (Volume_Linear);
   begin
      Runtime.Call (Set_Volume_Linear_Bind, "AudioStreamPlayer3D", "set_volume_linear", 373806689,
         Runtime.Not_Null (Godot.Handle (Self)), [Volume_Linear_Argument'Address], System.Null_Address);
   end Set_Volume_Linear;

   Get_Volume_Linear_Bind : Runtime.Method_Cache;

   function Get_Volume_Linear (Self : Godot.AudioStreamPlayer3D.AudioStreamPlayer3D) return Float is
      Result : aliased Long_Float := 0.0;
   begin
      Runtime.Call (Get_Volume_Linear_Bind, "AudioStreamPlayer3D", "get_volume_linear", 1740695150,
         Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, Result'Address);
      return Float (Result);
   end Get_Volume_Linear;

   Set_Unit_Size_Bind : Runtime.Method_Cache;

   procedure Set_Unit_Size (Self : Godot.AudioStreamPlayer3D.AudioStreamPlayer3D; Unit_Size : Float) is
      Unit_Size_Argument : aliased constant Long_Float := Long_Float (Unit_Size);
   begin
      Runtime.Call (Set_Unit_Size_Bind, "AudioStreamPlayer3D", "set_unit_size", 373806689,
         Runtime.Not_Null (Godot.Handle (Self)), [Unit_Size_Argument'Address], System.Null_Address);
   end Set_Unit_Size;

   Get_Unit_Size_Bind : Runtime.Method_Cache;

   function Get_Unit_Size (Self : Godot.AudioStreamPlayer3D.AudioStreamPlayer3D) return Float is
      Result : aliased Long_Float := 0.0;
   begin
      Runtime.Call (Get_Unit_Size_Bind, "AudioStreamPlayer3D", "get_unit_size", 1740695150,
         Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, Result'Address);
      return Float (Result);
   end Get_Unit_Size;

   Set_Max_Db_Bind : Runtime.Method_Cache;

   procedure Set_Max_Db (Self : Godot.AudioStreamPlayer3D.AudioStreamPlayer3D; Max_Db : Float) is
      Max_Db_Argument : aliased constant Long_Float := Long_Float (Max_Db);
   begin
      Runtime.Call (Set_Max_Db_Bind, "AudioStreamPlayer3D", "set_max_db", 373806689,
         Runtime.Not_Null (Godot.Handle (Self)), [Max_Db_Argument'Address], System.Null_Address);
   end Set_Max_Db;

   Get_Max_Db_Bind : Runtime.Method_Cache;

   function Get_Max_Db (Self : Godot.AudioStreamPlayer3D.AudioStreamPlayer3D) return Float is
      Result : aliased Long_Float := 0.0;
   begin
      Runtime.Call (Get_Max_Db_Bind, "AudioStreamPlayer3D", "get_max_db", 1740695150,
         Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, Result'Address);
      return Float (Result);
   end Get_Max_Db;

   Set_Pitch_Scale_Bind : Runtime.Method_Cache;

   procedure Set_Pitch_Scale (Self : Godot.AudioStreamPlayer3D.AudioStreamPlayer3D; Pitch_Scale : Float) is
      Pitch_Scale_Argument : aliased constant Long_Float := Long_Float (Pitch_Scale);
   begin
      Runtime.Call (Set_Pitch_Scale_Bind, "AudioStreamPlayer3D", "set_pitch_scale", 373806689,
         Runtime.Not_Null (Godot.Handle (Self)), [Pitch_Scale_Argument'Address], System.Null_Address);
   end Set_Pitch_Scale;

   Get_Pitch_Scale_Bind : Runtime.Method_Cache;

   function Get_Pitch_Scale (Self : Godot.AudioStreamPlayer3D.AudioStreamPlayer3D) return Float is
      Result : aliased Long_Float := 0.0;
   begin
      Runtime.Call (Get_Pitch_Scale_Bind, "AudioStreamPlayer3D", "get_pitch_scale", 1740695150,
         Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, Result'Address);
      return Float (Result);
   end Get_Pitch_Scale;

   Play_Bind : Runtime.Method_Cache;

   procedure Play (Self : Godot.AudioStreamPlayer3D.AudioStreamPlayer3D; From_Position : Float := 0.0) is
      From_Position_Argument : aliased constant Long_Float := Long_Float (From_Position);
   begin
      Runtime.Call (Play_Bind, "AudioStreamPlayer3D", "play", 1958160172, Runtime.Not_Null (Godot.Handle (Self)),
         [From_Position_Argument'Address], System.Null_Address);
   end Play;

   Seek_Bind : Runtime.Method_Cache;

   procedure Seek (Self : Godot.AudioStreamPlayer3D.AudioStreamPlayer3D; To_Position : Float) is
      To_Position_Argument : aliased constant Long_Float := Long_Float (To_Position);
   begin
      Runtime.Call (Seek_Bind, "AudioStreamPlayer3D", "seek", 373806689, Runtime.Not_Null (Godot.Handle (Self)),
         [To_Position_Argument'Address], System.Null_Address);
   end Seek;

   Stop_Bind : Runtime.Method_Cache;

   procedure Stop (Self : Godot.AudioStreamPlayer3D.AudioStreamPlayer3D) is
   begin
      Runtime.Call (Stop_Bind, "AudioStreamPlayer3D", "stop", 3218959716, Runtime.Not_Null (Godot.Handle (Self)),
         Runtime.NO_ARGUMENTS, System.Null_Address);
   end Stop;

   Is_Playing_Bind : Runtime.Method_Cache;

   function Is_Playing (Self : Godot.AudioStreamPlayer3D.AudioStreamPlayer3D) return Boolean is
      Result : aliased Interfaces.Unsigned_8 := 0;
   begin
      Runtime.Call (Is_Playing_Bind, "AudioStreamPlayer3D", "is_playing", 36873697,
         Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, Result'Address);
      return Result /= 0;
   end Is_Playing;

   Get_Playback_Position_Bind : Runtime.Method_Cache;

   function Get_Playback_Position (Self : Godot.AudioStreamPlayer3D.AudioStreamPlayer3D) return Float is
      Result : aliased Long_Float := 0.0;
   begin
      Runtime.Call (Get_Playback_Position_Bind, "AudioStreamPlayer3D", "get_playback_position", 191475506,
         Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, Result'Address);
      return Float (Result);
   end Get_Playback_Position;

   Set_Bus_Bind : Runtime.Method_Cache;

   procedure Set_Bus (Self : Godot.AudioStreamPlayer3D.AudioStreamPlayer3D; Bus : Godot.StringName) is
   begin
      Runtime.Call (Set_Bus_Bind, "AudioStreamPlayer3D", "set_bus", 3304788590,
         Runtime.Not_Null (Godot.Handle (Self)), [Bus.Value.Native'Address], System.Null_Address);
   end Set_Bus;

   Get_Bus_Bind : Runtime.Method_Cache;

   function Get_Bus (Self : Godot.AudioStreamPlayer3D.AudioStreamPlayer3D) return Godot.StringName is
      Result : aliased Godot.StringName;
   begin
      Runtime.Call (Get_Bus_Bind, "AudioStreamPlayer3D", "get_bus", 2002593661,
         Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, Result.Value.Native'Address);
      return Result;
   end Get_Bus;

   Set_Autoplay_Bind : Runtime.Method_Cache;

   procedure Set_Autoplay (Self : Godot.AudioStreamPlayer3D.AudioStreamPlayer3D; Enable : Boolean) is
      Enable_Argument : aliased constant Interfaces.Unsigned_8 := Boolean'Pos (Enable);
   begin
      Runtime.Call (Set_Autoplay_Bind, "AudioStreamPlayer3D", "set_autoplay", 2586408642,
         Runtime.Not_Null (Godot.Handle (Self)), [Enable_Argument'Address], System.Null_Address);
   end Set_Autoplay;

   Is_Autoplay_Enabled_Bind : Runtime.Method_Cache;

   function Is_Autoplay_Enabled (Self : Godot.AudioStreamPlayer3D.AudioStreamPlayer3D) return Boolean is
      Result : aliased Interfaces.Unsigned_8 := 0;
   begin
      Runtime.Call (Is_Autoplay_Enabled_Bind, "AudioStreamPlayer3D", "is_autoplay_enabled", 36873697,
         Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, Result'Address);
      return Result /= 0;
   end Is_Autoplay_Enabled;

   Set_Playing_Bind : Runtime.Method_Cache;

   procedure Set_Playing (Self : Godot.AudioStreamPlayer3D.AudioStreamPlayer3D; Enable : Boolean) is
      Enable_Argument : aliased constant Interfaces.Unsigned_8 := Boolean'Pos (Enable);
   begin
      Runtime.Call (Set_Playing_Bind, "AudioStreamPlayer3D", "set_playing", 2586408642,
         Runtime.Not_Null (Godot.Handle (Self)), [Enable_Argument'Address], System.Null_Address);
   end Set_Playing;

   Set_Max_Distance_Bind : Runtime.Method_Cache;

   procedure Set_Max_Distance (Self : Godot.AudioStreamPlayer3D.AudioStreamPlayer3D; Meters : Float) is
      Meters_Argument : aliased constant Long_Float := Long_Float (Meters);
   begin
      Runtime.Call (Set_Max_Distance_Bind, "AudioStreamPlayer3D", "set_max_distance", 373806689,
         Runtime.Not_Null (Godot.Handle (Self)), [Meters_Argument'Address], System.Null_Address);
   end Set_Max_Distance;

   Get_Max_Distance_Bind : Runtime.Method_Cache;

   function Get_Max_Distance (Self : Godot.AudioStreamPlayer3D.AudioStreamPlayer3D) return Float is
      Result : aliased Long_Float := 0.0;
   begin
      Runtime.Call (Get_Max_Distance_Bind, "AudioStreamPlayer3D", "get_max_distance", 1740695150,
         Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, Result'Address);
      return Float (Result);
   end Get_Max_Distance;

   Set_Area_Mask_Bind : Runtime.Method_Cache;

   procedure Set_Area_Mask (Self : Godot.AudioStreamPlayer3D.AudioStreamPlayer3D; Mask : Interfaces.Unsigned_32) is
      Mask_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Mask);
   begin
      Runtime.Call (Set_Area_Mask_Bind, "AudioStreamPlayer3D", "set_area_mask", 1286410249,
         Runtime.Not_Null (Godot.Handle (Self)), [Mask_Argument'Address], System.Null_Address);
   end Set_Area_Mask;

   Get_Area_Mask_Bind : Runtime.Method_Cache;

   function Get_Area_Mask (Self : Godot.AudioStreamPlayer3D.AudioStreamPlayer3D) return Interfaces.Unsigned_32 is
      Result : aliased Interfaces.Integer_64 := 0;
   begin
      Runtime.Call (Get_Area_Mask_Bind, "AudioStreamPlayer3D", "get_area_mask", 3905245786,
         Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, Result'Address);
      return Interfaces.Unsigned_32 (Result);
   end Get_Area_Mask;

   Set_Emission_Angle_Bind : Runtime.Method_Cache;

   procedure Set_Emission_Angle (Self : Godot.AudioStreamPlayer3D.AudioStreamPlayer3D; Degrees : Float) is
      Degrees_Argument : aliased constant Long_Float := Long_Float (Degrees);
   begin
      Runtime.Call (Set_Emission_Angle_Bind, "AudioStreamPlayer3D", "set_emission_angle", 373806689,
         Runtime.Not_Null (Godot.Handle (Self)), [Degrees_Argument'Address], System.Null_Address);
   end Set_Emission_Angle;

   Get_Emission_Angle_Bind : Runtime.Method_Cache;

   function Get_Emission_Angle (Self : Godot.AudioStreamPlayer3D.AudioStreamPlayer3D) return Float is
      Result : aliased Long_Float := 0.0;
   begin
      Runtime.Call (Get_Emission_Angle_Bind, "AudioStreamPlayer3D", "get_emission_angle", 1740695150,
         Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, Result'Address);
      return Float (Result);
   end Get_Emission_Angle;

   Set_Emission_Angle_Enabled_Bind : Runtime.Method_Cache;

   procedure Set_Emission_Angle_Enabled (Self : Godot.AudioStreamPlayer3D.AudioStreamPlayer3D; Enabled : Boolean) is
      Enabled_Argument : aliased constant Interfaces.Unsigned_8 := Boolean'Pos (Enabled);
   begin
      Runtime.Call (Set_Emission_Angle_Enabled_Bind, "AudioStreamPlayer3D", "set_emission_angle_enabled", 2586408642,
         Runtime.Not_Null (Godot.Handle (Self)), [Enabled_Argument'Address], System.Null_Address);
   end Set_Emission_Angle_Enabled;

   Is_Emission_Angle_Enabled_Bind : Runtime.Method_Cache;

   function Is_Emission_Angle_Enabled (Self : Godot.AudioStreamPlayer3D.AudioStreamPlayer3D) return Boolean is
      Result : aliased Interfaces.Unsigned_8 := 0;
   begin
      Runtime.Call (Is_Emission_Angle_Enabled_Bind, "AudioStreamPlayer3D", "is_emission_angle_enabled", 36873697,
         Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, Result'Address);
      return Result /= 0;
   end Is_Emission_Angle_Enabled;

   Set_Emission_Angle_Filter_Attenuation_Db_Bind : Runtime.Method_Cache;

   procedure Set_Emission_Angle_Filter_Attenuation_Db
     (Self : Godot.AudioStreamPlayer3D.AudioStreamPlayer3D;
      Db   : Float) is
      Db_Argument : aliased constant Long_Float := Long_Float (Db);
   begin
      Runtime.Call (Set_Emission_Angle_Filter_Attenuation_Db_Bind, "AudioStreamPlayer3D",
         "set_emission_angle_filter_attenuation_db", 373806689, Runtime.Not_Null (Godot.Handle (Self)),
         [Db_Argument'Address], System.Null_Address);
   end Set_Emission_Angle_Filter_Attenuation_Db;

   Get_Emission_Angle_Filter_Attenuation_Db_Bind : Runtime.Method_Cache;

   function Get_Emission_Angle_Filter_Attenuation_Db
     (Self : Godot.AudioStreamPlayer3D.AudioStreamPlayer3D) return Float is
      Result : aliased Long_Float := 0.0;
   begin
      Runtime.Call (Get_Emission_Angle_Filter_Attenuation_Db_Bind, "AudioStreamPlayer3D",
         "get_emission_angle_filter_attenuation_db", 1740695150, Runtime.Not_Null (Godot.Handle (Self)),
         Runtime.NO_ARGUMENTS, Result'Address);
      return Float (Result);
   end Get_Emission_Angle_Filter_Attenuation_Db;

   Set_Attenuation_Filter_Cutoff_Hz_Bind : Runtime.Method_Cache;

   procedure Set_Attenuation_Filter_Cutoff_Hz (Self : Godot.AudioStreamPlayer3D.AudioStreamPlayer3D; Degrees : Float) is
      Degrees_Argument : aliased constant Long_Float := Long_Float (Degrees);
   begin
      Runtime.Call (Set_Attenuation_Filter_Cutoff_Hz_Bind, "AudioStreamPlayer3D", "set_attenuation_filter_cutoff_hz",
         373806689, Runtime.Not_Null (Godot.Handle (Self)), [Degrees_Argument'Address], System.Null_Address);
   end Set_Attenuation_Filter_Cutoff_Hz;

   Get_Attenuation_Filter_Cutoff_Hz_Bind : Runtime.Method_Cache;

   function Get_Attenuation_Filter_Cutoff_Hz (Self : Godot.AudioStreamPlayer3D.AudioStreamPlayer3D) return Float is
      Result : aliased Long_Float := 0.0;
   begin
      Runtime.Call (Get_Attenuation_Filter_Cutoff_Hz_Bind, "AudioStreamPlayer3D", "get_attenuation_filter_cutoff_hz",
         1740695150, Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, Result'Address);
      return Float (Result);
   end Get_Attenuation_Filter_Cutoff_Hz;

   Set_Attenuation_Filter_Db_Bind : Runtime.Method_Cache;

   procedure Set_Attenuation_Filter_Db (Self : Godot.AudioStreamPlayer3D.AudioStreamPlayer3D; Db : Float) is
      Db_Argument : aliased constant Long_Float := Long_Float (Db);
   begin
      Runtime.Call (Set_Attenuation_Filter_Db_Bind, "AudioStreamPlayer3D", "set_attenuation_filter_db", 373806689,
         Runtime.Not_Null (Godot.Handle (Self)), [Db_Argument'Address], System.Null_Address);
   end Set_Attenuation_Filter_Db;

   Get_Attenuation_Filter_Db_Bind : Runtime.Method_Cache;

   function Get_Attenuation_Filter_Db (Self : Godot.AudioStreamPlayer3D.AudioStreamPlayer3D) return Float is
      Result : aliased Long_Float := 0.0;
   begin
      Runtime.Call (Get_Attenuation_Filter_Db_Bind, "AudioStreamPlayer3D", "get_attenuation_filter_db", 1740695150,
         Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, Result'Address);
      return Float (Result);
   end Get_Attenuation_Filter_Db;

   Set_Attenuation_Model_Bind : Runtime.Method_Cache;

   procedure Set_Attenuation_Model
     (Self  : Godot.AudioStreamPlayer3D.AudioStreamPlayer3D;
      Model : Godot.AudioStreamPlayer3D.AttenuationModel) is
      Model_Argument : aliased constant Interfaces.Integer_64 :=
        Godot.AudioStreamPlayer3D.AttenuationModel'Enum_Rep (Model);
   begin
      Runtime.Call (Set_Attenuation_Model_Bind, "AudioStreamPlayer3D", "set_attenuation_model", 2988086229,
         Runtime.Not_Null (Godot.Handle (Self)), [Model_Argument'Address], System.Null_Address);
   end Set_Attenuation_Model;

   Get_Attenuation_Model_Bind : Runtime.Method_Cache;

   function Get_Attenuation_Model
     (Self : Godot.AudioStreamPlayer3D.AudioStreamPlayer3D) return Godot.AudioStreamPlayer3D.AttenuationModel is
      Result : aliased Interfaces.Integer_64 := 0;
   begin
      Runtime.Call (Get_Attenuation_Model_Bind, "AudioStreamPlayer3D", "get_attenuation_model", 3035106060,
         Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, Result'Address);
      return Godot.AudioStreamPlayer3D.AttenuationModel'Enum_Val (Result);
   end Get_Attenuation_Model;

   Set_Doppler_Tracking_Bind : Runtime.Method_Cache;

   procedure Set_Doppler_Tracking
     (Self : Godot.AudioStreamPlayer3D.AudioStreamPlayer3D;
      Mode : Godot.AudioStreamPlayer3D.DopplerTracking) is
      Mode_Argument : aliased constant Interfaces.Integer_64 :=
        Godot.AudioStreamPlayer3D.DopplerTracking'Enum_Rep (Mode);
   begin
      Runtime.Call (Set_Doppler_Tracking_Bind, "AudioStreamPlayer3D", "set_doppler_tracking", 3968161450,
         Runtime.Not_Null (Godot.Handle (Self)), [Mode_Argument'Address], System.Null_Address);
   end Set_Doppler_Tracking;

   Get_Doppler_Tracking_Bind : Runtime.Method_Cache;

   function Get_Doppler_Tracking
     (Self : Godot.AudioStreamPlayer3D.AudioStreamPlayer3D) return Godot.AudioStreamPlayer3D.DopplerTracking is
      Result : aliased Interfaces.Integer_64 := 0;
   begin
      Runtime.Call (Get_Doppler_Tracking_Bind, "AudioStreamPlayer3D", "get_doppler_tracking", 1702418664,
         Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, Result'Address);
      return Godot.AudioStreamPlayer3D.DopplerTracking'Enum_Val (Result);
   end Get_Doppler_Tracking;

   Set_Stream_Paused_Bind : Runtime.Method_Cache;

   procedure Set_Stream_Paused (Self : Godot.AudioStreamPlayer3D.AudioStreamPlayer3D; Pause : Boolean) is
      Pause_Argument : aliased constant Interfaces.Unsigned_8 := Boolean'Pos (Pause);
   begin
      Runtime.Call (Set_Stream_Paused_Bind, "AudioStreamPlayer3D", "set_stream_paused", 2586408642,
         Runtime.Not_Null (Godot.Handle (Self)), [Pause_Argument'Address], System.Null_Address);
   end Set_Stream_Paused;

   Get_Stream_Paused_Bind : Runtime.Method_Cache;

   function Get_Stream_Paused (Self : Godot.AudioStreamPlayer3D.AudioStreamPlayer3D) return Boolean is
      Result : aliased Interfaces.Unsigned_8 := 0;
   begin
      Runtime.Call (Get_Stream_Paused_Bind, "AudioStreamPlayer3D", "get_stream_paused", 36873697,
         Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, Result'Address);
      return Result /= 0;
   end Get_Stream_Paused;

   Set_Max_Polyphony_Bind : Runtime.Method_Cache;

   procedure Set_Max_Polyphony (Self : Godot.AudioStreamPlayer3D.AudioStreamPlayer3D; Max_Polyphony : Integer) is
      Max_Polyphony_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Max_Polyphony);
   begin
      Runtime.Call (Set_Max_Polyphony_Bind, "AudioStreamPlayer3D", "set_max_polyphony", 1286410249,
         Runtime.Not_Null (Godot.Handle (Self)), [Max_Polyphony_Argument'Address], System.Null_Address);
   end Set_Max_Polyphony;

   Get_Max_Polyphony_Bind : Runtime.Method_Cache;

   function Get_Max_Polyphony (Self : Godot.AudioStreamPlayer3D.AudioStreamPlayer3D) return Integer is
      Result : aliased Interfaces.Integer_64 := 0;
   begin
      Runtime.Call (Get_Max_Polyphony_Bind, "AudioStreamPlayer3D", "get_max_polyphony", 3905245786,
         Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, Result'Address);
      return Integer (Result);
   end Get_Max_Polyphony;

   Set_Panning_Strength_Bind : Runtime.Method_Cache;

   procedure Set_Panning_Strength (Self : Godot.AudioStreamPlayer3D.AudioStreamPlayer3D; Panning_Strength : Float) is
      Panning_Strength_Argument : aliased constant Long_Float := Long_Float (Panning_Strength);
   begin
      Runtime.Call (Set_Panning_Strength_Bind, "AudioStreamPlayer3D", "set_panning_strength", 373806689,
         Runtime.Not_Null (Godot.Handle (Self)), [Panning_Strength_Argument'Address], System.Null_Address);
   end Set_Panning_Strength;

   Get_Panning_Strength_Bind : Runtime.Method_Cache;

   function Get_Panning_Strength (Self : Godot.AudioStreamPlayer3D.AudioStreamPlayer3D) return Float is
      Result : aliased Long_Float := 0.0;
   begin
      Runtime.Call (Get_Panning_Strength_Bind, "AudioStreamPlayer3D", "get_panning_strength", 1740695150,
         Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, Result'Address);
      return Float (Result);
   end Get_Panning_Strength;

   Has_Stream_Playback_Bind : Runtime.Method_Cache;

   function Has_Stream_Playback (Self : Godot.AudioStreamPlayer3D.AudioStreamPlayer3D) return Boolean is
      Result : aliased Interfaces.Unsigned_8 := 0;
   begin
      Runtime.Call (Has_Stream_Playback_Bind, "AudioStreamPlayer3D", "has_stream_playback", 2240911060,
         Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, Result'Address);
      return Result /= 0;
   end Has_Stream_Playback;

   Get_Stream_Playback_Bind : Runtime.Method_Cache;

   function Get_Stream_Playback
     (Self : Godot.AudioStreamPlayer3D.AudioStreamPlayer3D)
     return Godot.AudioStreamPlayback.AudioStreamPlayback'Class is
      Result : aliased System.Address := System.Null_Address;
   begin
      Runtime.Call (Get_Stream_Playback_Bind, "AudioStreamPlayer3D", "get_stream_playback", 210135309,
         Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, Result'Address);
      return Godot.AudioStreamPlayback.AudioStreamPlayback'Class (Runtime.Wrap (Result,
         Godot.AudioStreamPlayback.AudioStreamPlayback'Tag, Owned => True));
   end Get_Stream_Playback;

   Set_Playback_Type_Bind : Runtime.Method_Cache;

   procedure Set_Playback_Type
     (Self          : Godot.AudioStreamPlayer3D.AudioStreamPlayer3D;
      Playback_Type : Godot.AudioServer.PlaybackType) is
      Playback_Type_Argument : aliased constant Interfaces.Integer_64 :=
        Godot.AudioServer.PlaybackType'Enum_Rep (Playback_Type);
   begin
      Runtime.Call (Set_Playback_Type_Bind, "AudioStreamPlayer3D", "set_playback_type", 725473817,
         Runtime.Not_Null (Godot.Handle (Self)), [Playback_Type_Argument'Address], System.Null_Address);
   end Set_Playback_Type;

   Get_Playback_Type_Bind : Runtime.Method_Cache;

   function Get_Playback_Type
     (Self : Godot.AudioStreamPlayer3D.AudioStreamPlayer3D) return Godot.AudioServer.PlaybackType is
      Result : aliased Interfaces.Integer_64 := 0;
   begin
      Runtime.Call (Get_Playback_Type_Bind, "AudioStreamPlayer3D", "get_playback_type", 4011264623,
         Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, Result'Address);
      return Godot.AudioServer.PlaybackType'Enum_Val (Result);
   end Get_Playback_Type;

   package body Extension is

      package Conversions is new System.Address_To_Access_Conversions (Extended);
      procedure Deallocate is new Ada.Unchecked_Deallocation (Extended, Conversions.Object_Pointer);

      Class : Registry.Class_Access;

      --  The typed generics' registrations, run by Register; or at once, for one instantiated after it.
      type Registration is access procedure;
      type Queued;
      type Queued_Access is access Queued;
      type Queued is record
         Run  : Registration;
         Next : Queued_Access;
      end record;
      First_Queued, Last_Queued : Queued_Access;

      procedure Enqueue (Run : Registration) is
         Item : constant Queued_Access := new Queued'(Run => Run, Next => null);
      begin
         if Last_Queued = null then
            First_Queued := Item;
         else
            Last_Queued.Next := Item;
         end if;
         Last_Queued := Item;
         if Registry."/=" (Class, null) then
            Run.all;
         end if;
      end Enqueue;

      procedure Run_Queued is
         Item : Queued_Access := First_Queued;
      begin
         while Item /= null loop
            Item.Run.all;
            Item := Item.Next;
         end loop;
      end Run_Queued;

      function New_Instance (Object : System.Address) return System.Address is
         Instance : constant Conversions.Object_Pointer := new Extended;
      begin
         Godot.Wrapper (Instance.all).Handle := Object;
         return Conversions.To_Address (Instance);
      end New_Instance;

      pragma Warnings (Off, "*is not modified, could be declared constant");
      Notification_Callback : access procedure (Self : in out Extended; What : Integer) := Notification;
      pragma Warnings (On, "*is not modified, could be declared constant");

      procedure Notify (Instance : System.Address; What : Integer) is
      begin
         Notification_Callback (Conversions.To_Pointer (Instance).all, What);
      end Notify;

      procedure Free_Instance (Instance : System.Address) is
         Pointer : Conversions.Object_Pointer := Conversions.To_Pointer (Instance);
      begin
         Godot.Wrapper (Pointer.all).Handle := System.Null_Address;
         Deallocate (Pointer);
      end Free_Instance;

      pragma Warnings (Off, "*is not modified, could be declared constant");
      Process_Callback :
        access procedure
          (Self        : in out Extended;
           Delta_Value : Long_Float) := Process;
      procedure Process_Thunk
        is new Godot.Virtuals.Node.Process
          (Extended, Process_Callback);
      Physics_Process_Callback :
        access procedure
          (Self        : in out Extended;
           Delta_Value : Long_Float) := Physics_Process;
      procedure Physics_Process_Thunk
        is new Godot.Virtuals.Node.Physics_Process
          (Extended, Physics_Process_Callback);
      Enter_Tree_Callback :
        access procedure
          (Self : in out Extended) := Enter_Tree;
      procedure Enter_Tree_Thunk
        is new Godot.Virtuals.Node.Enter_Tree
          (Extended, Enter_Tree_Callback);
      Exit_Tree_Callback :
        access procedure
          (Self : in out Extended) := Exit_Tree;
      procedure Exit_Tree_Thunk
        is new Godot.Virtuals.Node.Exit_Tree
          (Extended, Exit_Tree_Callback);
      Ready_Callback :
        access procedure
          (Self : in out Extended) := Ready;
      procedure Ready_Thunk
        is new Godot.Virtuals.Node.Ready
          (Extended, Ready_Callback);
      Get_Configuration_Warnings_Callback :
        access function
          (Self : in out Extended)
          return Godot.PackedStringArray := Get_Configuration_Warnings;
      procedure Get_Configuration_Warnings_Thunk
        is new Godot.Virtuals.Node.Get_Configuration_Warnings
          (Extended, Get_Configuration_Warnings_Callback);
      Get_Accessibility_Configuration_Warnings_Callback :
        access function
          (Self : in out Extended)
          return Godot.PackedStringArray := Get_Accessibility_Configuration_Warnings;
      procedure Get_Accessibility_Configuration_Warnings_Thunk
        is new Godot.Virtuals.Node.Get_Accessibility_Configuration_Warnings
          (Extended, Get_Accessibility_Configuration_Warnings_Callback);
      Input_Callback :
        access procedure
          (Self  : in out Extended;
           Event : Godot.InputEvent.InputEvent'Class) := Input;
      procedure Input_Thunk
        is new Godot.Virtuals.Node.Input
          (Extended, Input_Callback);
      Shortcut_Input_Callback :
        access procedure
          (Self  : in out Extended;
           Event : Godot.InputEvent.InputEvent'Class) := Shortcut_Input;
      procedure Shortcut_Input_Thunk
        is new Godot.Virtuals.Node.Shortcut_Input
          (Extended, Shortcut_Input_Callback);
      Unhandled_Input_Callback :
        access procedure
          (Self  : in out Extended;
           Event : Godot.InputEvent.InputEvent'Class) := Unhandled_Input;
      procedure Unhandled_Input_Thunk
        is new Godot.Virtuals.Node.Unhandled_Input
          (Extended, Unhandled_Input_Callback);
      Unhandled_Key_Input_Callback :
        access procedure
          (Self  : in out Extended;
           Event : Godot.InputEvent.InputEvent'Class) := Unhandled_Key_Input;
      procedure Unhandled_Key_Input_Thunk
        is new Godot.Virtuals.Node.Unhandled_Key_Input
          (Extended, Unhandled_Key_Input_Callback);
      Get_Focused_Accessibility_Element_Callback :
        access function
          (Self : in out Extended)
          return Godot.RID := Get_Focused_Accessibility_Element;
      procedure Get_Focused_Accessibility_Element_Thunk
        is new Godot.Virtuals.Node.Get_Focused_Accessibility_Element
          (Extended, Get_Focused_Accessibility_Element_Callback);
      pragma Warnings (On, "*is not modified, could be declared constant");

      procedure Register is
      begin
         Class := Registry.New_Class (Name, "AudioStreamPlayer3D", New_Instance'Unrestricted_Access,
           Free_Instance'Unrestricted_Access, Runs_In_Editor);
         if Process /= null then
            Registry.Add_Virtual (Class, "_process", Process_Thunk'Unrestricted_Access);
         end if;
         if Physics_Process /= null then
            Registry.Add_Virtual (Class, "_physics_process", Physics_Process_Thunk'Unrestricted_Access);
         end if;
         if Enter_Tree /= null then
            Registry.Add_Virtual (Class, "_enter_tree", Enter_Tree_Thunk'Unrestricted_Access);
         end if;
         if Exit_Tree /= null then
            Registry.Add_Virtual (Class, "_exit_tree", Exit_Tree_Thunk'Unrestricted_Access);
         end if;
         if Ready /= null then
            Registry.Add_Virtual (Class, "_ready", Ready_Thunk'Unrestricted_Access);
         end if;
         if Get_Configuration_Warnings /= null then
            Registry.Add_Virtual (Class, "_get_configuration_warnings",
              Get_Configuration_Warnings_Thunk'Unrestricted_Access);
         end if;
         if Get_Accessibility_Configuration_Warnings /= null then
            Registry.Add_Virtual (Class, "_get_accessibility_configuration_warnings",
              Get_Accessibility_Configuration_Warnings_Thunk'Unrestricted_Access);
         end if;
         if Input /= null then
            Registry.Add_Virtual (Class, "_input", Input_Thunk'Unrestricted_Access);
         end if;
         if Shortcut_Input /= null then
            Registry.Add_Virtual (Class, "_shortcut_input", Shortcut_Input_Thunk'Unrestricted_Access);
         end if;
         if Unhandled_Input /= null then
            Registry.Add_Virtual (Class, "_unhandled_input", Unhandled_Input_Thunk'Unrestricted_Access);
         end if;
         if Unhandled_Key_Input /= null then
            Registry.Add_Virtual (Class, "_unhandled_key_input", Unhandled_Key_Input_Thunk'Unrestricted_Access);
         end if;
         if Get_Focused_Accessibility_Element /= null then
            Registry.Add_Virtual (Class, "_get_focused_accessibility_element",
              Get_Focused_Accessibility_Element_Thunk'Unrestricted_Access);
         end if;
         if Notification /= null then
            Registry.Set_Notification (Class, Notify'Unrestricted_Access);
         end if;
         Registry.Register (Class);
         Run_Queued;
      end Register;

      procedure Add_Signal
        (Signal    : Standard.String;
         Arguments : Godot.Signals.Argument_List := Godot.Signals.NO_ARGUMENTS) is
      begin
         Registry.Add_Signal (Class, Signal, Arguments);
      end Add_Signal;

      type Method_Handler is new Godot.Callables.Handler with record
         Object : System.Address;
         Run    : Method;
      end record;

      overriding procedure Call
        (Self : in out Method_Handler; Arguments : Godot.Variant_Array; Result : in out Godot.Variant);

      overriding procedure Call
        (Self : in out Method_Handler; Arguments : Godot.Variant_Array; Result : in out Godot.Variant)
      is
         pragma Unreferenced (Result);
         Instance : constant System.Address := Registry.Instance_Of (Self.Object, Class);
      begin
         if System."=" (Instance, System.Null_Address) then
            raise Godot.Godot_Error with Name & ": the object of this Callable is gone";
         end if;
         Self.Run (Conversions.To_Pointer (Instance).all, Arguments);
      end Call;

      type Procedure_Binding is new Registry.Method_Binding with record
         Call : Method;
      end record;

      overriding procedure Invoke
        (Self      : Procedure_Binding;
         Instance  : System.Address;
         Arguments : Godot.Variant_Array;
         Result    : in out Godot.Variant);

      overriding procedure Invoke
        (Self      : Procedure_Binding;
         Instance  : System.Address;
         Arguments : Godot.Variant_Array;
         Result    : in out Godot.Variant)
      is
         pragma Unreferenced (Result);
      begin
         Self.Call (Conversions.To_Pointer (Instance).all, Arguments);
      end Invoke;

      type Function_Binding is new Registry.Method_Binding with record
         Call : Function_Method;
      end record;

      overriding procedure Invoke
        (Self      : Function_Binding;
         Instance  : System.Address;
         Arguments : Godot.Variant_Array;
         Result    : in out Godot.Variant);

      overriding procedure Invoke
        (Self      : Function_Binding;
         Instance  : System.Address;
         Arguments : Godot.Variant_Array;
         Result    : in out Godot.Variant) is
      begin
         Self.Call (Conversions.To_Pointer (Instance).all, Arguments, Result);
      end Invoke;

      type Getter_Binding is new Registry.Method_Binding with record
         Get : Getter;
      end record;

      overriding procedure Invoke
        (Self      : Getter_Binding;
         Instance  : System.Address;
         Arguments : Godot.Variant_Array;
         Result    : in out Godot.Variant);

      overriding procedure Invoke
        (Self      : Getter_Binding;
         Instance  : System.Address;
         Arguments : Godot.Variant_Array;
         Result    : in out Godot.Variant)
      is
         pragma Unreferenced (Arguments);
      begin
         Result := Self.Get (Conversions.To_Pointer (Instance).all);
      end Invoke;

      type Setter_Binding is new Registry.Method_Binding with record
         Set : Setter;
      end record;

      overriding procedure Invoke
        (Self      : Setter_Binding;
         Instance  : System.Address;
         Arguments : Godot.Variant_Array;
         Result    : in out Godot.Variant);

      overriding procedure Invoke
        (Self      : Setter_Binding;
         Instance  : System.Address;
         Arguments : Godot.Variant_Array;
         Result    : in out Godot.Variant)
      is
         pragma Unreferenced (Result);
      begin
         Self.Set (Conversions.To_Pointer (Instance).all, Arguments (Arguments'First));
      end Invoke;

      procedure Add_Method
        (Method_Name : Standard.String;
         Call        : not null Method;
         Arguments   : Godot.Signals.Argument_List := Godot.Signals.NO_ARGUMENTS;
         Defaults    : Godot.Variant_Array := Godot.NO_VARIANTS) is
      begin
         Registry.Add_Method
           (Class, Method_Name, new Procedure_Binding'(Call => Call), Arguments, Returns => False,
            Result => Godot.TYPE_NIL, Defaults => Defaults);
      end Add_Method;

      procedure Add_Method
        (Method_Name : Standard.String;
         Call        : not null Function_Method;
         Arguments   : Godot.Signals.Argument_List := Godot.Signals.NO_ARGUMENTS;
         Result      : Godot.Variant_Type := Godot.TYPE_NIL;
         Defaults    : Godot.Variant_Array := Godot.NO_VARIANTS) is
      begin
         Registry.Add_Method
           (Class, Method_Name, new Function_Binding'(Call => Call), Arguments, Returns => True,
            Result => Result, Defaults => Defaults);
      end Add_Method;

      procedure Add_Static_Method
        (Method_Name : Standard.String;
         Call        : not null Godot.Callables.Procedure_Access;
         Arguments   : Godot.Signals.Argument_List := Godot.Signals.NO_ARGUMENTS;
         Defaults    : Godot.Variant_Array := Godot.NO_VARIANTS) is
      begin
         Registry.Add_Static_Method (Class, Method_Name, Call, Arguments, Defaults);
      end Add_Static_Method;

      procedure Add_Static_Method
        (Method_Name : Standard.String;
         Call        : not null Godot.Callables.Function_Access;
         Arguments   : Godot.Signals.Argument_List := Godot.Signals.NO_ARGUMENTS;
         Result      : Godot.Variant_Type := Godot.TYPE_NIL;
         Defaults    : Godot.Variant_Array := Godot.NO_VARIANTS) is
      begin
         Registry.Add_Static_Method (Class, Method_Name, Call, Arguments, Result, Defaults);
      end Add_Static_Method;

      procedure Add_Property
        (Property    : Standard.String;
         Kind        : Godot.Variant_Type;
         Get         : not null Getter;
         Set         : Setter := null;
         Hint        : Godot.Global_Scope.PropertyHint := Godot.Global_Scope.PROPERTY_HINT_NONE;
         Hint_String : Standard.String := "";
         Usage       : Godot.Global_Scope.PropertyUsageFlags := Godot.Global_Scope.PROPERTY_USAGE_DEFAULT) is
      begin
         Registry.Add_Method
           (Class, "get_" & Property, new Getter_Binding'(Get => Get), Godot.Signals.NO_ARGUMENTS,
            Returns => True, Result => Kind);
         if Set /= null then
            Registry.Add_Method
              (Class, "set_" & Property, new Setter_Binding'(Set => Set), [("value", Kind)],
               Returns => False, Result => Godot.TYPE_NIL);
         end if;
         Registry.Add_Property
           (Class, Property, Kind, Interfaces.Unsigned_32 (Godot.Global_Scope.PropertyHint'Enum_Rep (Hint)),
            Hint_String, Interfaces.Unsigned_32 (Usage), (if Set = null then "" else "set_" & Property),
            "get_" & Property);
      end Add_Property;

      function To_Callable (Self : Extended; Call : not null Method) return Godot.Callable is
        (Godot.Callables.To_Callable
           (Method_Handler'(Object => Godot.Handle (Self), Run => Call), Target => Self));

      function Get (Item : Godot.Wrapper'Class) return access Extended is
        (Conversions.To_Pointer (Registry.Instance_Of (Godot.Handle (Item), Class)));

      package body Property is

         type Pointer_1 is access all Value;

         function Get_Thunk (Self : Extended) return Godot.Variant is (To_Variant (Get (Self)));

         procedure Set_Thunk (Self : in out Extended; Item : Godot.Variant) is
         begin
            Set (Self, From_Variant (Item));
         end Set_Thunk;

         procedure Add_To_Class is
         begin
            Add_Property
              (Property_Name, Kind_Of (Pointer_1'(null)), Get_Thunk'Unrestricted_Access,
               Set_Thunk'Unrestricted_Access, Hint, Hint_String, Usage);
         end Add_To_Class;

      begin
         Enqueue (Add_To_Class'Unrestricted_Access);
      end Property;

      package body Read_Only_Property is

         type Pointer_1 is access all Value;

         function Get_Thunk (Self : Extended) return Godot.Variant is (To_Variant (Get (Self)));

         procedure Add_To_Class is
         begin
            Add_Property
              (Property_Name, Kind_Of (Pointer_1'(null)), Get_Thunk'Unrestricted_Access,
               null, Hint, Hint_String, Usage);
         end Add_To_Class;

      begin
         Enqueue (Add_To_Class'Unrestricted_Access);
      end Read_Only_Property;

      package body Function_0 is

         type Pointer_0 is access all Result_Type;

         procedure Thunk
           (Self : in out Extended; Arguments : Godot.Variant_Array; Value : in out Godot.Variant) is
            pragma Unreferenced (Arguments);
         begin
            Value := To_Variant (Result_Type'(Call (Self)));
         end Thunk;

         procedure Add_To_Class is
         begin
            Add_Method (Method_Name, Thunk'Unrestricted_Access, Godot.Signals.NO_ARGUMENTS,
              Result => Kind_Of (Pointer_0'(null)));
         end Add_To_Class;

      begin
         Enqueue (Add_To_Class'Unrestricted_Access);
      end Function_0;

      package body Function_1 is

         type Pointer_1 is access all Argument_1;
         type Pointer_0 is access all Result_Type;

         procedure Thunk
           (Self : in out Extended; Arguments : Godot.Variant_Array; Value : in out Godot.Variant) is
         begin
            Value := To_Variant (Result_Type'(Call (Self, From_Variant (Arguments (Arguments'First + 0)))));
         end Thunk;

         procedure Add_To_Class is
         begin
            Add_Method (Method_Name, Thunk'Unrestricted_Access, [(+Name_1, Kind_Of (Pointer_1'(null)))],
              Result => Kind_Of (Pointer_0'(null)));
         end Add_To_Class;

      begin
         Enqueue (Add_To_Class'Unrestricted_Access);
      end Function_1;

      package body Function_2 is

         type Pointer_1 is access all Argument_1;
         type Pointer_2 is access all Argument_2;
         type Pointer_0 is access all Result_Type;

         procedure Thunk
           (Self : in out Extended; Arguments : Godot.Variant_Array; Value : in out Godot.Variant) is
         begin
            Value := To_Variant (Result_Type'(Call (Self, From_Variant (Arguments (Arguments'First + 0)),
              From_Variant (Arguments (Arguments'First + 1)))));
         end Thunk;

         procedure Add_To_Class is
         begin
            Add_Method (Method_Name, Thunk'Unrestricted_Access, [(+Name_1, Kind_Of (Pointer_1'(null))), (+Name_2,
              Kind_Of (Pointer_2'(null)))], Result => Kind_Of (Pointer_0'(null)));
         end Add_To_Class;

      begin
         Enqueue (Add_To_Class'Unrestricted_Access);
      end Function_2;

      package body Function_3 is

         type Pointer_1 is access all Argument_1;
         type Pointer_2 is access all Argument_2;
         type Pointer_3 is access all Argument_3;
         type Pointer_0 is access all Result_Type;

         procedure Thunk
           (Self : in out Extended; Arguments : Godot.Variant_Array; Value : in out Godot.Variant) is
         begin
            Value := To_Variant (Result_Type'(Call (Self, From_Variant (Arguments (Arguments'First + 0)),
              From_Variant (Arguments (Arguments'First + 1)), From_Variant (Arguments (Arguments'First + 2)))));
         end Thunk;

         procedure Add_To_Class is
         begin
            Add_Method (Method_Name, Thunk'Unrestricted_Access, [(+Name_1, Kind_Of (Pointer_1'(null))), (+Name_2,
              Kind_Of (Pointer_2'(null))), (+Name_3, Kind_Of (Pointer_3'(null)))],
              Result => Kind_Of (Pointer_0'(null)));
         end Add_To_Class;

      begin
         Enqueue (Add_To_Class'Unrestricted_Access);
      end Function_3;

      package body Function_4 is

         type Pointer_1 is access all Argument_1;
         type Pointer_2 is access all Argument_2;
         type Pointer_3 is access all Argument_3;
         type Pointer_4 is access all Argument_4;
         type Pointer_0 is access all Result_Type;

         procedure Thunk
           (Self : in out Extended; Arguments : Godot.Variant_Array; Value : in out Godot.Variant) is
         begin
            Value := To_Variant (Result_Type'(Call (Self, From_Variant (Arguments (Arguments'First + 0)),
              From_Variant (Arguments (Arguments'First + 1)), From_Variant (Arguments (Arguments'First + 2)),
              From_Variant (Arguments (Arguments'First + 3)))));
         end Thunk;

         procedure Add_To_Class is
         begin
            Add_Method (Method_Name, Thunk'Unrestricted_Access, [(+Name_1, Kind_Of (Pointer_1'(null))), (+Name_2,
              Kind_Of (Pointer_2'(null))), (+Name_3, Kind_Of (Pointer_3'(null))), (+Name_4,
              Kind_Of (Pointer_4'(null)))], Result => Kind_Of (Pointer_0'(null)));
         end Add_To_Class;

      begin
         Enqueue (Add_To_Class'Unrestricted_Access);
      end Function_4;

      package body Procedure_0 is

         procedure Thunk (Self : in out Extended; Arguments : Godot.Variant_Array) is
            pragma Unreferenced (Arguments);
         begin
            Call (Self);
         end Thunk;

         procedure Add_To_Class is
         begin
            Add_Method (Method_Name, Thunk'Unrestricted_Access, Godot.Signals.NO_ARGUMENTS);
         end Add_To_Class;

      begin
         Enqueue (Add_To_Class'Unrestricted_Access);
      end Procedure_0;

      package body Procedure_1 is

         type Pointer_1 is access all Argument_1;

         procedure Thunk (Self : in out Extended; Arguments : Godot.Variant_Array) is
         begin
            Call (Self, From_Variant (Arguments (Arguments'First + 0)));
         end Thunk;

         procedure Add_To_Class is
         begin
            Add_Method (Method_Name, Thunk'Unrestricted_Access, [(+Name_1, Kind_Of (Pointer_1'(null)))]);
         end Add_To_Class;

      begin
         Enqueue (Add_To_Class'Unrestricted_Access);
      end Procedure_1;

      package body Procedure_2 is

         type Pointer_1 is access all Argument_1;
         type Pointer_2 is access all Argument_2;

         procedure Thunk (Self : in out Extended; Arguments : Godot.Variant_Array) is
         begin
            Call (Self, From_Variant (Arguments (Arguments'First + 0)), From_Variant (Arguments (Arguments'First + 1)));
         end Thunk;

         procedure Add_To_Class is
         begin
            Add_Method (Method_Name, Thunk'Unrestricted_Access, [(+Name_1, Kind_Of (Pointer_1'(null))), (+Name_2,
              Kind_Of (Pointer_2'(null)))]);
         end Add_To_Class;

      begin
         Enqueue (Add_To_Class'Unrestricted_Access);
      end Procedure_2;

      package body Procedure_3 is

         type Pointer_1 is access all Argument_1;
         type Pointer_2 is access all Argument_2;
         type Pointer_3 is access all Argument_3;

         procedure Thunk (Self : in out Extended; Arguments : Godot.Variant_Array) is
         begin
            Call (Self, From_Variant (Arguments (Arguments'First + 0)), From_Variant (Arguments (Arguments'First + 1)),
              From_Variant (Arguments (Arguments'First + 2)));
         end Thunk;

         procedure Add_To_Class is
         begin
            Add_Method (Method_Name, Thunk'Unrestricted_Access, [(+Name_1, Kind_Of (Pointer_1'(null))), (+Name_2,
              Kind_Of (Pointer_2'(null))), (+Name_3, Kind_Of (Pointer_3'(null)))]);
         end Add_To_Class;

      begin
         Enqueue (Add_To_Class'Unrestricted_Access);
      end Procedure_3;

      package body Procedure_4 is

         type Pointer_1 is access all Argument_1;
         type Pointer_2 is access all Argument_2;
         type Pointer_3 is access all Argument_3;
         type Pointer_4 is access all Argument_4;

         procedure Thunk (Self : in out Extended; Arguments : Godot.Variant_Array) is
         begin
            Call (Self, From_Variant (Arguments (Arguments'First + 0)), From_Variant (Arguments (Arguments'First + 1)),
              From_Variant (Arguments (Arguments'First + 2)), From_Variant (Arguments (Arguments'First + 3)));
         end Thunk;

         procedure Add_To_Class is
         begin
            Add_Method (Method_Name, Thunk'Unrestricted_Access, [(+Name_1, Kind_Of (Pointer_1'(null))), (+Name_2,
              Kind_Of (Pointer_2'(null))), (+Name_3, Kind_Of (Pointer_3'(null))), (+Name_4,
              Kind_Of (Pointer_4'(null)))]);
         end Add_To_Class;

      begin
         Enqueue (Add_To_Class'Unrestricted_Access);
      end Procedure_4;

      package body Signal_0 is

         procedure Emit (Self : Extended) is
         begin
            Self.Emit_Signal (Godot.StringName'(Godot."+" (Signal_Name)));
         end Emit;

         procedure Add_To_Class is
         begin
            Add_Signal (Signal_Name, Godot.Signals.NO_ARGUMENTS);
         end Add_To_Class;

      begin
         Enqueue (Add_To_Class'Unrestricted_Access);
      end Signal_0;

      package body Signal_1 is

         type Pointer_1 is access all Argument_1;

         procedure Emit (Self : Extended; Item_1 : Argument_1) is
         begin
            Self.Emit_Signal (Godot.StringName'(Godot."+" (Signal_Name)), [To_Variant (Item_1)]);
         end Emit;

         procedure Add_To_Class is
         begin
            Add_Signal (Signal_Name, [(+Name_1, Kind_Of (Pointer_1'(null)))]);
         end Add_To_Class;

      begin
         Enqueue (Add_To_Class'Unrestricted_Access);
      end Signal_1;

      package body Signal_2 is

         type Pointer_1 is access all Argument_1;
         type Pointer_2 is access all Argument_2;

         procedure Emit (Self : Extended; Item_1 : Argument_1; Item_2 : Argument_2) is
         begin
            Self.Emit_Signal (Godot.StringName'(Godot."+" (Signal_Name)), [To_Variant (Item_1), To_Variant (Item_2)]);
         end Emit;

         procedure Add_To_Class is
         begin
            Add_Signal (Signal_Name, [(+Name_1, Kind_Of (Pointer_1'(null))), (+Name_2, Kind_Of (Pointer_2'(null)))]);
         end Add_To_Class;

      begin
         Enqueue (Add_To_Class'Unrestricted_Access);
      end Signal_2;

      package body Signal_3 is

         type Pointer_1 is access all Argument_1;
         type Pointer_2 is access all Argument_2;
         type Pointer_3 is access all Argument_3;

         procedure Emit (Self : Extended; Item_1 : Argument_1; Item_2 : Argument_2; Item_3 : Argument_3) is
         begin
            Self.Emit_Signal (Godot.StringName'(Godot."+" (Signal_Name)), [To_Variant (Item_1), To_Variant (Item_2),
              To_Variant (Item_3)]);
         end Emit;

         procedure Add_To_Class is
         begin
            Add_Signal (Signal_Name, [(+Name_1, Kind_Of (Pointer_1'(null))), (+Name_2, Kind_Of (Pointer_2'(null))),
              (+Name_3, Kind_Of (Pointer_3'(null)))]);
         end Add_To_Class;

      begin
         Enqueue (Add_To_Class'Unrestricted_Access);
      end Signal_3;

      package body Signal_4 is

         type Pointer_1 is access all Argument_1;
         type Pointer_2 is access all Argument_2;
         type Pointer_3 is access all Argument_3;
         type Pointer_4 is access all Argument_4;

         procedure Emit
           (Self : Extended; Item_1 : Argument_1; Item_2 : Argument_2; Item_3 : Argument_3; Item_4 : Argument_4) is
         begin
            Self.Emit_Signal (Godot.StringName'(Godot."+" (Signal_Name)), [To_Variant (Item_1), To_Variant (Item_2),
              To_Variant (Item_3), To_Variant (Item_4)]);
         end Emit;

         procedure Add_To_Class is
         begin
            Add_Signal (Signal_Name, [(+Name_1, Kind_Of (Pointer_1'(null))), (+Name_2, Kind_Of (Pointer_2'(null))),
              (+Name_3, Kind_Of (Pointer_3'(null))), (+Name_4, Kind_Of (Pointer_4'(null)))]);
         end Add_To_Class;

      begin
         Enqueue (Add_To_Class'Unrestricted_Access);
      end Signal_4;

   end Extension;

   procedure Register is
   begin
      Runtime.Register_Class ("AudioStreamPlayer3D", Godot.AudioStreamPlayer3D.AudioStreamPlayer3D'Tag, Make'Access,
        Counted => False);
   end Register;

begin
   Register;
end Godot.AudioStreamPlayer3D;
