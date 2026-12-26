--  GENERATED from extension_api.json by tools/generate.py. DO NOT EDIT.
--  Regenerate with: make generate

with Godot.AudioBusLayout;
with Godot.AudioEffect;
with Godot.AudioEffectInstance;
with Godot.AudioStream;
with Godot.Runtime;
with Interfaces;
with System;
with Ada.Unchecked_Deallocation;
with System.Address_To_Access_Conversions;
with Godot.Registry;

package body Godot.AudioServer is

   pragma Warnings (Off, "use clause for type*");
   use type Interfaces.Integer_64;
   use type Interfaces.Unsigned_8;
   pragma Warnings (On, "use clause for type*");

   function Make (Handle : System.Address; Counted : Boolean) return Godot.Wrapper'Class is
   begin
      return Result : Godot.AudioServer.AudioServer do
         Godot.Wrapper (Result).Handle := Handle;
         Godot.Wrapper (Result).Counted := Counted;
      end return;
   end Make;

   Singleton_Object : Runtime.Singleton_Cache;

   function Singleton return AudioServer is
   begin
      return AudioServer (Runtime.Wrap (Runtime.Singleton (Singleton_Object, "AudioServer"), AudioServer'Tag,
        Owned => False));
   end Singleton;

   function Create return AudioServer'Class is
   begin
      return AudioServer'Class (Runtime.Construct_Object ("AudioServer", AudioServer'Tag));
   end Create;

   Set_Bus_Count_Bind : Runtime.Method_Cache;

   procedure Set_Bus_Count (Self : Godot.AudioServer.AudioServer; Amount : Integer) is
      Amount_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Amount);
   begin
      Runtime.Call (Set_Bus_Count_Bind, "AudioServer", "set_bus_count", 1286410249,
         Runtime.Not_Null (Godot.Handle (Self)), [Amount_Argument'Address], System.Null_Address);
   end Set_Bus_Count;

   Get_Bus_Count_Bind : Runtime.Method_Cache;

   function Get_Bus_Count (Self : Godot.AudioServer.AudioServer) return Integer is
      Result : aliased Interfaces.Integer_64 := 0;
   begin
      Runtime.Call (Get_Bus_Count_Bind, "AudioServer", "get_bus_count", 3905245786,
         Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, Result'Address);
      return Integer (Result);
   end Get_Bus_Count;

   Remove_Bus_Bind : Runtime.Method_Cache;

   procedure Remove_Bus (Self : Godot.AudioServer.AudioServer; Index : Integer) is
      Index_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Index);
   begin
      Runtime.Call (Remove_Bus_Bind, "AudioServer", "remove_bus", 1286410249, Runtime.Not_Null (Godot.Handle (Self)),
         [Index_Argument'Address], System.Null_Address);
   end Remove_Bus;

   Add_Bus_Bind : Runtime.Method_Cache;

   procedure Add_Bus (Self : Godot.AudioServer.AudioServer; At_Position : Integer := -1) is
      At_Position_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (At_Position);
   begin
      Runtime.Call (Add_Bus_Bind, "AudioServer", "add_bus", 1025054187, Runtime.Not_Null (Godot.Handle (Self)),
         [At_Position_Argument'Address], System.Null_Address);
   end Add_Bus;

   Move_Bus_Bind : Runtime.Method_Cache;

   procedure Move_Bus
     (Self     : Godot.AudioServer.AudioServer;
      Index    : Integer;
      To_Index : Integer) is
      Index_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Index);
      To_Index_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (To_Index);
   begin
      Runtime.Call (Move_Bus_Bind, "AudioServer", "move_bus", 3937882851, Runtime.Not_Null (Godot.Handle (Self)),
         [Index_Argument'Address, To_Index_Argument'Address], System.Null_Address);
   end Move_Bus;

   Set_Bus_Name_Bind : Runtime.Method_Cache;

   procedure Set_Bus_Name
     (Self    : Godot.AudioServer.AudioServer;
      Bus_Idx : Integer;
      Name    : Godot.GString) is
      Bus_Idx_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Bus_Idx);
   begin
      Runtime.Call (Set_Bus_Name_Bind, "AudioServer", "set_bus_name", 501894301,
         Runtime.Not_Null (Godot.Handle (Self)), [Bus_Idx_Argument'Address, Name.Value.Native'Address],
         System.Null_Address);
   end Set_Bus_Name;

   Get_Bus_Name_Bind : Runtime.Method_Cache;

   function Get_Bus_Name (Self : Godot.AudioServer.AudioServer; Bus_Idx : Integer) return Godot.GString is
      Bus_Idx_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Bus_Idx);
      Result : aliased Godot.GString;
   begin
      Runtime.Call (Get_Bus_Name_Bind, "AudioServer", "get_bus_name", 844755477,
         Runtime.Not_Null (Godot.Handle (Self)), [Bus_Idx_Argument'Address], Result.Value.Native'Address);
      return Result;
   end Get_Bus_Name;

   Get_Bus_Index_Bind : Runtime.Method_Cache;

   function Get_Bus_Index (Self : Godot.AudioServer.AudioServer; Bus_Name : Godot.StringName) return Integer is
      Result : aliased Interfaces.Integer_64 := 0;
   begin
      Runtime.Call (Get_Bus_Index_Bind, "AudioServer", "get_bus_index", 2458036349,
         Runtime.Not_Null (Godot.Handle (Self)), [Bus_Name.Value.Native'Address], Result'Address);
      return Integer (Result);
   end Get_Bus_Index;

   Get_Bus_Channels_Bind : Runtime.Method_Cache;

   function Get_Bus_Channels (Self : Godot.AudioServer.AudioServer; Bus_Idx : Integer) return Integer is
      Bus_Idx_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Bus_Idx);
      Result : aliased Interfaces.Integer_64 := 0;
   begin
      Runtime.Call (Get_Bus_Channels_Bind, "AudioServer", "get_bus_channels", 923996154,
         Runtime.Not_Null (Godot.Handle (Self)), [Bus_Idx_Argument'Address], Result'Address);
      return Integer (Result);
   end Get_Bus_Channels;

   Set_Bus_Volume_Db_Bind : Runtime.Method_Cache;

   procedure Set_Bus_Volume_Db
     (Self      : Godot.AudioServer.AudioServer;
      Bus_Idx   : Integer;
      Volume_Db : Float) is
      Bus_Idx_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Bus_Idx);
      Volume_Db_Argument : aliased constant Long_Float := Long_Float (Volume_Db);
   begin
      Runtime.Call (Set_Bus_Volume_Db_Bind, "AudioServer", "set_bus_volume_db", 1602489585,
         Runtime.Not_Null (Godot.Handle (Self)), [Bus_Idx_Argument'Address, Volume_Db_Argument'Address],
         System.Null_Address);
   end Set_Bus_Volume_Db;

   Get_Bus_Volume_Db_Bind : Runtime.Method_Cache;

   function Get_Bus_Volume_Db (Self : Godot.AudioServer.AudioServer; Bus_Idx : Integer) return Float is
      Bus_Idx_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Bus_Idx);
      Result : aliased Long_Float := 0.0;
   begin
      Runtime.Call (Get_Bus_Volume_Db_Bind, "AudioServer", "get_bus_volume_db", 2339986948,
         Runtime.Not_Null (Godot.Handle (Self)), [Bus_Idx_Argument'Address], Result'Address);
      return Float (Result);
   end Get_Bus_Volume_Db;

   Set_Bus_Volume_Linear_Bind : Runtime.Method_Cache;

   procedure Set_Bus_Volume_Linear
     (Self          : Godot.AudioServer.AudioServer;
      Bus_Idx       : Integer;
      Volume_Linear : Float) is
      Bus_Idx_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Bus_Idx);
      Volume_Linear_Argument : aliased constant Long_Float := Long_Float (Volume_Linear);
   begin
      Runtime.Call (Set_Bus_Volume_Linear_Bind, "AudioServer", "set_bus_volume_linear", 1602489585,
         Runtime.Not_Null (Godot.Handle (Self)), [Bus_Idx_Argument'Address, Volume_Linear_Argument'Address],
         System.Null_Address);
   end Set_Bus_Volume_Linear;

   Get_Bus_Volume_Linear_Bind : Runtime.Method_Cache;

   function Get_Bus_Volume_Linear (Self : Godot.AudioServer.AudioServer; Bus_Idx : Integer) return Float is
      Bus_Idx_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Bus_Idx);
      Result : aliased Long_Float := 0.0;
   begin
      Runtime.Call (Get_Bus_Volume_Linear_Bind, "AudioServer", "get_bus_volume_linear", 2339986948,
         Runtime.Not_Null (Godot.Handle (Self)), [Bus_Idx_Argument'Address], Result'Address);
      return Float (Result);
   end Get_Bus_Volume_Linear;

   Set_Bus_Send_Bind : Runtime.Method_Cache;

   procedure Set_Bus_Send
     (Self    : Godot.AudioServer.AudioServer;
      Bus_Idx : Integer;
      Send    : Godot.StringName) is
      Bus_Idx_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Bus_Idx);
   begin
      Runtime.Call (Set_Bus_Send_Bind, "AudioServer", "set_bus_send", 3780747571,
         Runtime.Not_Null (Godot.Handle (Self)), [Bus_Idx_Argument'Address, Send.Value.Native'Address],
         System.Null_Address);
   end Set_Bus_Send;

   Get_Bus_Send_Bind : Runtime.Method_Cache;

   function Get_Bus_Send (Self : Godot.AudioServer.AudioServer; Bus_Idx : Integer) return Godot.StringName is
      Bus_Idx_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Bus_Idx);
      Result : aliased Godot.StringName;
   begin
      Runtime.Call (Get_Bus_Send_Bind, "AudioServer", "get_bus_send", 659327637,
         Runtime.Not_Null (Godot.Handle (Self)), [Bus_Idx_Argument'Address], Result.Value.Native'Address);
      return Result;
   end Get_Bus_Send;

   Set_Bus_Solo_Bind : Runtime.Method_Cache;

   procedure Set_Bus_Solo
     (Self    : Godot.AudioServer.AudioServer;
      Bus_Idx : Integer;
      Enable  : Boolean) is
      Bus_Idx_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Bus_Idx);
      Enable_Argument : aliased constant Interfaces.Unsigned_8 := Boolean'Pos (Enable);
   begin
      Runtime.Call (Set_Bus_Solo_Bind, "AudioServer", "set_bus_solo", 300928843,
         Runtime.Not_Null (Godot.Handle (Self)), [Bus_Idx_Argument'Address, Enable_Argument'Address],
         System.Null_Address);
   end Set_Bus_Solo;

   Is_Bus_Solo_Bind : Runtime.Method_Cache;

   function Is_Bus_Solo (Self : Godot.AudioServer.AudioServer; Bus_Idx : Integer) return Boolean is
      Bus_Idx_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Bus_Idx);
      Result : aliased Interfaces.Unsigned_8 := 0;
   begin
      Runtime.Call (Is_Bus_Solo_Bind, "AudioServer", "is_bus_solo", 1116898809,
         Runtime.Not_Null (Godot.Handle (Self)), [Bus_Idx_Argument'Address], Result'Address);
      return Result /= 0;
   end Is_Bus_Solo;

   Set_Bus_Mute_Bind : Runtime.Method_Cache;

   procedure Set_Bus_Mute
     (Self    : Godot.AudioServer.AudioServer;
      Bus_Idx : Integer;
      Enable  : Boolean) is
      Bus_Idx_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Bus_Idx);
      Enable_Argument : aliased constant Interfaces.Unsigned_8 := Boolean'Pos (Enable);
   begin
      Runtime.Call (Set_Bus_Mute_Bind, "AudioServer", "set_bus_mute", 300928843,
         Runtime.Not_Null (Godot.Handle (Self)), [Bus_Idx_Argument'Address, Enable_Argument'Address],
         System.Null_Address);
   end Set_Bus_Mute;

   Is_Bus_Mute_Bind : Runtime.Method_Cache;

   function Is_Bus_Mute (Self : Godot.AudioServer.AudioServer; Bus_Idx : Integer) return Boolean is
      Bus_Idx_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Bus_Idx);
      Result : aliased Interfaces.Unsigned_8 := 0;
   begin
      Runtime.Call (Is_Bus_Mute_Bind, "AudioServer", "is_bus_mute", 1116898809,
         Runtime.Not_Null (Godot.Handle (Self)), [Bus_Idx_Argument'Address], Result'Address);
      return Result /= 0;
   end Is_Bus_Mute;

   Set_Bus_Bypass_Effects_Bind : Runtime.Method_Cache;

   procedure Set_Bus_Bypass_Effects
     (Self    : Godot.AudioServer.AudioServer;
      Bus_Idx : Integer;
      Enable  : Boolean) is
      Bus_Idx_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Bus_Idx);
      Enable_Argument : aliased constant Interfaces.Unsigned_8 := Boolean'Pos (Enable);
   begin
      Runtime.Call (Set_Bus_Bypass_Effects_Bind, "AudioServer", "set_bus_bypass_effects", 300928843,
         Runtime.Not_Null (Godot.Handle (Self)), [Bus_Idx_Argument'Address, Enable_Argument'Address],
         System.Null_Address);
   end Set_Bus_Bypass_Effects;

   Is_Bus_Bypassing_Effects_Bind : Runtime.Method_Cache;

   function Is_Bus_Bypassing_Effects (Self : Godot.AudioServer.AudioServer; Bus_Idx : Integer) return Boolean is
      Bus_Idx_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Bus_Idx);
      Result : aliased Interfaces.Unsigned_8 := 0;
   begin
      Runtime.Call (Is_Bus_Bypassing_Effects_Bind, "AudioServer", "is_bus_bypassing_effects", 1116898809,
         Runtime.Not_Null (Godot.Handle (Self)), [Bus_Idx_Argument'Address], Result'Address);
      return Result /= 0;
   end Is_Bus_Bypassing_Effects;

   Add_Bus_Effect_Bind : Runtime.Method_Cache;

   procedure Add_Bus_Effect
     (Self        : Godot.AudioServer.AudioServer;
      Bus_Idx     : Integer;
      Effect      : Godot.AudioEffect.AudioEffect'Class;
      At_Position : Integer := -1) is
      Bus_Idx_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Bus_Idx);
      Effect_Argument : aliased constant System.Address := Godot.Handle (Effect);
      At_Position_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (At_Position);
   begin
      Runtime.Call (Add_Bus_Effect_Bind, "AudioServer", "add_bus_effect", 4068819785,
         Runtime.Not_Null (Godot.Handle (Self)), [Bus_Idx_Argument'Address, Effect_Argument'Address,
         At_Position_Argument'Address], System.Null_Address);
   end Add_Bus_Effect;

   Remove_Bus_Effect_Bind : Runtime.Method_Cache;

   procedure Remove_Bus_Effect
     (Self       : Godot.AudioServer.AudioServer;
      Bus_Idx    : Integer;
      Effect_Idx : Integer) is
      Bus_Idx_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Bus_Idx);
      Effect_Idx_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Effect_Idx);
   begin
      Runtime.Call (Remove_Bus_Effect_Bind, "AudioServer", "remove_bus_effect", 3937882851,
         Runtime.Not_Null (Godot.Handle (Self)), [Bus_Idx_Argument'Address, Effect_Idx_Argument'Address],
         System.Null_Address);
   end Remove_Bus_Effect;

   Get_Bus_Effect_Count_Bind : Runtime.Method_Cache;

   function Get_Bus_Effect_Count (Self : Godot.AudioServer.AudioServer; Bus_Idx : Integer) return Integer is
      Bus_Idx_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Bus_Idx);
      Result : aliased Interfaces.Integer_64 := 0;
   begin
      Runtime.Call (Get_Bus_Effect_Count_Bind, "AudioServer", "get_bus_effect_count", 3744713108,
         Runtime.Not_Null (Godot.Handle (Self)), [Bus_Idx_Argument'Address], Result'Address);
      return Integer (Result);
   end Get_Bus_Effect_Count;

   Get_Bus_Effect_Bind : Runtime.Method_Cache;

   function Get_Bus_Effect
     (Self       : Godot.AudioServer.AudioServer;
      Bus_Idx    : Integer;
      Effect_Idx : Integer) return Godot.AudioEffect.AudioEffect'Class is
      Bus_Idx_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Bus_Idx);
      Effect_Idx_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Effect_Idx);
      Result : aliased System.Address := System.Null_Address;
   begin
      Runtime.Call (Get_Bus_Effect_Bind, "AudioServer", "get_bus_effect", 726064442,
         Runtime.Not_Null (Godot.Handle (Self)), [Bus_Idx_Argument'Address, Effect_Idx_Argument'Address],
         Result'Address);
      return Godot.AudioEffect.AudioEffect'Class (Runtime.Wrap (Result, Godot.AudioEffect.AudioEffect'Tag,
         Owned => True));
   end Get_Bus_Effect;

   Get_Bus_Effect_Instance_Bind : Runtime.Method_Cache;

   function Get_Bus_Effect_Instance
     (Self       : Godot.AudioServer.AudioServer;
      Bus_Idx    : Integer;
      Effect_Idx : Integer;
      Channel    : Integer := 0) return Godot.AudioEffectInstance.AudioEffectInstance'Class is
      Bus_Idx_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Bus_Idx);
      Effect_Idx_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Effect_Idx);
      Channel_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Channel);
      Result : aliased System.Address := System.Null_Address;
   begin
      Runtime.Call (Get_Bus_Effect_Instance_Bind, "AudioServer", "get_bus_effect_instance", 1829771234,
         Runtime.Not_Null (Godot.Handle (Self)), [Bus_Idx_Argument'Address, Effect_Idx_Argument'Address,
         Channel_Argument'Address], Result'Address);
      return Godot.AudioEffectInstance.AudioEffectInstance'Class (Runtime.Wrap (Result,
         Godot.AudioEffectInstance.AudioEffectInstance'Tag, Owned => True));
   end Get_Bus_Effect_Instance;

   Swap_Bus_Effects_Bind : Runtime.Method_Cache;

   procedure Swap_Bus_Effects
     (Self          : Godot.AudioServer.AudioServer;
      Bus_Idx       : Integer;
      Effect_Idx    : Integer;
      By_Effect_Idx : Integer) is
      Bus_Idx_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Bus_Idx);
      Effect_Idx_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Effect_Idx);
      By_Effect_Idx_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (By_Effect_Idx);
   begin
      Runtime.Call (Swap_Bus_Effects_Bind, "AudioServer", "swap_bus_effects", 1649997291,
         Runtime.Not_Null (Godot.Handle (Self)), [Bus_Idx_Argument'Address, Effect_Idx_Argument'Address,
         By_Effect_Idx_Argument'Address], System.Null_Address);
   end Swap_Bus_Effects;

   Set_Bus_Effect_Enabled_Bind : Runtime.Method_Cache;

   procedure Set_Bus_Effect_Enabled
     (Self       : Godot.AudioServer.AudioServer;
      Bus_Idx    : Integer;
      Effect_Idx : Integer;
      Enabled    : Boolean) is
      Bus_Idx_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Bus_Idx);
      Effect_Idx_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Effect_Idx);
      Enabled_Argument : aliased constant Interfaces.Unsigned_8 := Boolean'Pos (Enabled);
   begin
      Runtime.Call (Set_Bus_Effect_Enabled_Bind, "AudioServer", "set_bus_effect_enabled", 1383440665,
         Runtime.Not_Null (Godot.Handle (Self)), [Bus_Idx_Argument'Address, Effect_Idx_Argument'Address,
         Enabled_Argument'Address], System.Null_Address);
   end Set_Bus_Effect_Enabled;

   Is_Bus_Effect_Enabled_Bind : Runtime.Method_Cache;

   function Is_Bus_Effect_Enabled
     (Self       : Godot.AudioServer.AudioServer;
      Bus_Idx    : Integer;
      Effect_Idx : Integer) return Boolean is
      Bus_Idx_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Bus_Idx);
      Effect_Idx_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Effect_Idx);
      Result : aliased Interfaces.Unsigned_8 := 0;
   begin
      Runtime.Call (Is_Bus_Effect_Enabled_Bind, "AudioServer", "is_bus_effect_enabled", 2522259332,
         Runtime.Not_Null (Godot.Handle (Self)), [Bus_Idx_Argument'Address, Effect_Idx_Argument'Address],
         Result'Address);
      return Result /= 0;
   end Is_Bus_Effect_Enabled;

   Get_Bus_Peak_Volume_Left_Db_Bind : Runtime.Method_Cache;

   function Get_Bus_Peak_Volume_Left_Db
     (Self    : Godot.AudioServer.AudioServer;
      Bus_Idx : Integer;
      Channel : Integer) return Float is
      Bus_Idx_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Bus_Idx);
      Channel_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Channel);
      Result : aliased Long_Float := 0.0;
   begin
      Runtime.Call (Get_Bus_Peak_Volume_Left_Db_Bind, "AudioServer", "get_bus_peak_volume_left_db", 3085491603,
         Runtime.Not_Null (Godot.Handle (Self)), [Bus_Idx_Argument'Address, Channel_Argument'Address], Result'Address);
      return Float (Result);
   end Get_Bus_Peak_Volume_Left_Db;

   Get_Bus_Peak_Volume_Right_Db_Bind : Runtime.Method_Cache;

   function Get_Bus_Peak_Volume_Right_Db
     (Self    : Godot.AudioServer.AudioServer;
      Bus_Idx : Integer;
      Channel : Integer) return Float is
      Bus_Idx_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Bus_Idx);
      Channel_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Channel);
      Result : aliased Long_Float := 0.0;
   begin
      Runtime.Call (Get_Bus_Peak_Volume_Right_Db_Bind, "AudioServer", "get_bus_peak_volume_right_db", 3085491603,
         Runtime.Not_Null (Godot.Handle (Self)), [Bus_Idx_Argument'Address, Channel_Argument'Address], Result'Address);
      return Float (Result);
   end Get_Bus_Peak_Volume_Right_Db;

   Set_Playback_Speed_Scale_Bind : Runtime.Method_Cache;

   procedure Set_Playback_Speed_Scale (Self : Godot.AudioServer.AudioServer; Scale : Float) is
      Scale_Argument : aliased constant Long_Float := Long_Float (Scale);
   begin
      Runtime.Call (Set_Playback_Speed_Scale_Bind, "AudioServer", "set_playback_speed_scale", 373806689,
         Runtime.Not_Null (Godot.Handle (Self)), [Scale_Argument'Address], System.Null_Address);
   end Set_Playback_Speed_Scale;

   Get_Playback_Speed_Scale_Bind : Runtime.Method_Cache;

   function Get_Playback_Speed_Scale (Self : Godot.AudioServer.AudioServer) return Float is
      Result : aliased Long_Float := 0.0;
   begin
      Runtime.Call (Get_Playback_Speed_Scale_Bind, "AudioServer", "get_playback_speed_scale", 1740695150,
         Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, Result'Address);
      return Float (Result);
   end Get_Playback_Speed_Scale;

   Lock_Bind : Runtime.Method_Cache;

   procedure Lock (Self : Godot.AudioServer.AudioServer) is
   begin
      Runtime.Call (Lock_Bind, "AudioServer", "lock", 3218959716, Runtime.Not_Null (Godot.Handle (Self)),
         Runtime.NO_ARGUMENTS, System.Null_Address);
   end Lock;

   Unlock_Bind : Runtime.Method_Cache;

   procedure Unlock (Self : Godot.AudioServer.AudioServer) is
   begin
      Runtime.Call (Unlock_Bind, "AudioServer", "unlock", 3218959716, Runtime.Not_Null (Godot.Handle (Self)),
         Runtime.NO_ARGUMENTS, System.Null_Address);
   end Unlock;

   Get_Speaker_Mode_Bind : Runtime.Method_Cache;

   function Get_Speaker_Mode (Self : Godot.AudioServer.AudioServer) return Godot.AudioServer.SpeakerMode is
      Result : aliased Interfaces.Integer_64 := 0;
   begin
      Runtime.Call (Get_Speaker_Mode_Bind, "AudioServer", "get_speaker_mode", 2549190337,
         Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, Result'Address);
      return Godot.AudioServer.SpeakerMode'Enum_Val (Result);
   end Get_Speaker_Mode;

   Get_Mix_Rate_Bind : Runtime.Method_Cache;

   function Get_Mix_Rate (Self : Godot.AudioServer.AudioServer) return Float is
      Result : aliased Long_Float := 0.0;
   begin
      Runtime.Call (Get_Mix_Rate_Bind, "AudioServer", "get_mix_rate", 1740695150,
         Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, Result'Address);
      return Float (Result);
   end Get_Mix_Rate;

   Get_Input_Mix_Rate_Bind : Runtime.Method_Cache;

   function Get_Input_Mix_Rate (Self : Godot.AudioServer.AudioServer) return Float is
      Result : aliased Long_Float := 0.0;
   begin
      Runtime.Call (Get_Input_Mix_Rate_Bind, "AudioServer", "get_input_mix_rate", 1740695150,
         Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, Result'Address);
      return Float (Result);
   end Get_Input_Mix_Rate;

   Get_Driver_Name_Bind : Runtime.Method_Cache;

   function Get_Driver_Name (Self : Godot.AudioServer.AudioServer) return Godot.GString is
      Result : aliased Godot.GString;
   begin
      Runtime.Call (Get_Driver_Name_Bind, "AudioServer", "get_driver_name", 201670096,
         Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, Result.Value.Native'Address);
      return Result;
   end Get_Driver_Name;

   Get_Output_Device_List_Bind : Runtime.Method_Cache;

   function Get_Output_Device_List (Self : Godot.AudioServer.AudioServer) return Godot.PackedStringArray is
      Result : aliased Godot.PackedStringArray;
   begin
      Runtime.Call (Get_Output_Device_List_Bind, "AudioServer", "get_output_device_list", 2981934095,
         Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, Result.Value.Native'Address);
      return Result;
   end Get_Output_Device_List;

   Get_Output_Device_Bind : Runtime.Method_Cache;

   function Get_Output_Device (Self : Godot.AudioServer.AudioServer) return Godot.GString is
      Result : aliased Godot.GString;
   begin
      Runtime.Call (Get_Output_Device_Bind, "AudioServer", "get_output_device", 2841200299,
         Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, Result.Value.Native'Address);
      return Result;
   end Get_Output_Device;

   Set_Output_Device_Bind : Runtime.Method_Cache;

   procedure Set_Output_Device (Self : Godot.AudioServer.AudioServer; Name : Godot.GString) is
   begin
      Runtime.Call (Set_Output_Device_Bind, "AudioServer", "set_output_device", 83702148,
         Runtime.Not_Null (Godot.Handle (Self)), [Name.Value.Native'Address], System.Null_Address);
   end Set_Output_Device;

   Get_Time_To_Next_Mix_Bind : Runtime.Method_Cache;

   function Get_Time_To_Next_Mix (Self : Godot.AudioServer.AudioServer) return Long_Float is
      Result : aliased Long_Float := 0.0;
   begin
      Runtime.Call (Get_Time_To_Next_Mix_Bind, "AudioServer", "get_time_to_next_mix", 1740695150,
         Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, Result'Address);
      return Result;
   end Get_Time_To_Next_Mix;

   Get_Time_Since_Last_Mix_Bind : Runtime.Method_Cache;

   function Get_Time_Since_Last_Mix (Self : Godot.AudioServer.AudioServer) return Long_Float is
      Result : aliased Long_Float := 0.0;
   begin
      Runtime.Call (Get_Time_Since_Last_Mix_Bind, "AudioServer", "get_time_since_last_mix", 1740695150,
         Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, Result'Address);
      return Result;
   end Get_Time_Since_Last_Mix;

   Get_Output_Latency_Bind : Runtime.Method_Cache;

   function Get_Output_Latency (Self : Godot.AudioServer.AudioServer) return Long_Float is
      Result : aliased Long_Float := 0.0;
   begin
      Runtime.Call (Get_Output_Latency_Bind, "AudioServer", "get_output_latency", 1740695150,
         Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, Result'Address);
      return Result;
   end Get_Output_Latency;

   Get_Input_Device_List_Bind : Runtime.Method_Cache;

   function Get_Input_Device_List (Self : Godot.AudioServer.AudioServer) return Godot.PackedStringArray is
      Result : aliased Godot.PackedStringArray;
   begin
      Runtime.Call (Get_Input_Device_List_Bind, "AudioServer", "get_input_device_list", 2981934095,
         Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, Result.Value.Native'Address);
      return Result;
   end Get_Input_Device_List;

   Get_Input_Device_Bind : Runtime.Method_Cache;

   function Get_Input_Device (Self : Godot.AudioServer.AudioServer) return Godot.GString is
      Result : aliased Godot.GString;
   begin
      Runtime.Call (Get_Input_Device_Bind, "AudioServer", "get_input_device", 2841200299,
         Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, Result.Value.Native'Address);
      return Result;
   end Get_Input_Device;

   Set_Input_Device_Bind : Runtime.Method_Cache;

   procedure Set_Input_Device (Self : Godot.AudioServer.AudioServer; Name : Godot.GString) is
   begin
      Runtime.Call (Set_Input_Device_Bind, "AudioServer", "set_input_device", 83702148,
         Runtime.Not_Null (Godot.Handle (Self)), [Name.Value.Native'Address], System.Null_Address);
   end Set_Input_Device;

   Set_Input_Device_Active_Bind : Runtime.Method_Cache;

   function Set_Input_Device_Active
     (Self   : Godot.AudioServer.AudioServer;
      Active : Boolean) return Godot.Global_Scope.Error is
      Active_Argument : aliased constant Interfaces.Unsigned_8 := Boolean'Pos (Active);
      Result : aliased Interfaces.Integer_64 := 0;
   begin
      Runtime.Call (Set_Input_Device_Active_Bind, "AudioServer", "set_input_device_active", 1413768114,
         Runtime.Not_Null (Godot.Handle (Self)), [Active_Argument'Address], Result'Address);
      return Godot.Global_Scope.Error'Enum_Val (Result);
   end Set_Input_Device_Active;

   procedure Set_Input_Device_Active (Self : Godot.AudioServer.AudioServer; Active : Boolean) is
      Status_Of_Call : constant Godot.Global_Scope.Error := Set_Input_Device_Active (Self => Self, Active => Active);
   begin
      if Godot.Global_Scope."/=" (Status_Of_Call, Godot.Global_Scope.OK) then
         raise Godot_Error with "AudioServer.set_input_device_active: " & Status_Of_Call'Image;
      end if;
   end Set_Input_Device_Active;

   Get_Input_Frames_Available_Bind : Runtime.Method_Cache;

   function Get_Input_Frames_Available (Self : Godot.AudioServer.AudioServer) return Integer is
      Result : aliased Interfaces.Integer_64 := 0;
   begin
      Runtime.Call (Get_Input_Frames_Available_Bind, "AudioServer", "get_input_frames_available", 2455072627,
         Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, Result'Address);
      return Integer (Result);
   end Get_Input_Frames_Available;

   Get_Input_Buffer_Length_Frames_Bind : Runtime.Method_Cache;

   function Get_Input_Buffer_Length_Frames (Self : Godot.AudioServer.AudioServer) return Integer is
      Result : aliased Interfaces.Integer_64 := 0;
   begin
      Runtime.Call (Get_Input_Buffer_Length_Frames_Bind, "AudioServer", "get_input_buffer_length_frames", 2455072627,
         Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, Result'Address);
      return Integer (Result);
   end Get_Input_Buffer_Length_Frames;

   Get_Input_Frames_Bind : Runtime.Method_Cache;

   function Get_Input_Frames (Self : Godot.AudioServer.AudioServer; Frames : Integer) return Godot.PackedVector2Array is
      Frames_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Frames);
      Result : aliased Godot.PackedVector2Array;
   begin
      Runtime.Call (Get_Input_Frames_Bind, "AudioServer", "get_input_frames", 2649534757,
         Runtime.Not_Null (Godot.Handle (Self)), [Frames_Argument'Address], Result.Value.Native'Address);
      return Result;
   end Get_Input_Frames;

   Set_Bus_Layout_Bind : Runtime.Method_Cache;

   procedure Set_Bus_Layout
     (Self       : Godot.AudioServer.AudioServer;
      Bus_Layout : Godot.AudioBusLayout.AudioBusLayout'Class) is
      Bus_Layout_Argument : aliased constant System.Address := Godot.Handle (Bus_Layout);
   begin
      Runtime.Call (Set_Bus_Layout_Bind, "AudioServer", "set_bus_layout", 3319058824,
         Runtime.Not_Null (Godot.Handle (Self)), [Bus_Layout_Argument'Address], System.Null_Address);
   end Set_Bus_Layout;

   Generate_Bus_Layout_Bind : Runtime.Method_Cache;

   function Generate_Bus_Layout
     (Self : Godot.AudioServer.AudioServer) return Godot.AudioBusLayout.AudioBusLayout'Class is
      Result : aliased System.Address := System.Null_Address;
   begin
      Runtime.Call (Generate_Bus_Layout_Bind, "AudioServer", "generate_bus_layout", 3769973890,
         Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, Result'Address);
      return Godot.AudioBusLayout.AudioBusLayout'Class (Runtime.Wrap (Result, Godot.AudioBusLayout.AudioBusLayout'Tag,
         Owned => True));
   end Generate_Bus_Layout;

   Set_Enable_Tagging_Used_Audio_Streams_Bind : Runtime.Method_Cache;

   procedure Set_Enable_Tagging_Used_Audio_Streams (Self : Godot.AudioServer.AudioServer; Enable : Boolean) is
      Enable_Argument : aliased constant Interfaces.Unsigned_8 := Boolean'Pos (Enable);
   begin
      Runtime.Call (Set_Enable_Tagging_Used_Audio_Streams_Bind, "AudioServer",
         "set_enable_tagging_used_audio_streams", 2586408642, Runtime.Not_Null (Godot.Handle (Self)),
         [Enable_Argument'Address], System.Null_Address);
   end Set_Enable_Tagging_Used_Audio_Streams;

   Is_Stream_Registered_As_Sample_Bind : Runtime.Method_Cache;

   function Is_Stream_Registered_As_Sample
     (Self   : Godot.AudioServer.AudioServer;
      Stream : Godot.AudioStream.AudioStream'Class) return Boolean is
      Stream_Argument : aliased constant System.Address := Godot.Handle (Stream);
      Result : aliased Interfaces.Unsigned_8 := 0;
   begin
      Runtime.Call (Is_Stream_Registered_As_Sample_Bind, "AudioServer", "is_stream_registered_as_sample", 500225754,
         Runtime.Not_Null (Godot.Handle (Self)), [Stream_Argument'Address], Result'Address);
      return Result /= 0;
   end Is_Stream_Registered_As_Sample;

   Register_Stream_As_Sample_Bind : Runtime.Method_Cache;

   procedure Register_Stream_As_Sample
     (Self   : Godot.AudioServer.AudioServer;
      Stream : Godot.AudioStream.AudioStream'Class) is
      Stream_Argument : aliased constant System.Address := Godot.Handle (Stream);
   begin
      Runtime.Call (Register_Stream_As_Sample_Bind, "AudioServer", "register_stream_as_sample", 2210767741,
         Runtime.Not_Null (Godot.Handle (Self)), [Stream_Argument'Address], System.Null_Address);
   end Register_Stream_As_Sample;

   procedure Set_Bus_Count (Amount : Integer) is
   begin
      Set_Bus_Count (Singleton, Amount => Amount);
   end Set_Bus_Count;

   function Get_Bus_Count return Integer is
   begin
      return Get_Bus_Count (Singleton);
   end Get_Bus_Count;

   procedure Remove_Bus (Index : Integer) is
   begin
      Remove_Bus (Singleton, Index => Index);
   end Remove_Bus;

   procedure Add_Bus (At_Position : Integer := -1) is
   begin
      Add_Bus (Singleton, At_Position => At_Position);
   end Add_Bus;

   procedure Move_Bus (Index : Integer; To_Index : Integer) is
   begin
      Move_Bus (Singleton, Index => Index, To_Index => To_Index);
   end Move_Bus;

   procedure Set_Bus_Name (Bus_Idx : Integer; Name : Godot.GString) is
   begin
      Set_Bus_Name (Singleton, Bus_Idx => Bus_Idx, Name => Name);
   end Set_Bus_Name;

   function Get_Bus_Name (Bus_Idx : Integer) return Godot.GString is
   begin
      return Get_Bus_Name (Singleton, Bus_Idx => Bus_Idx);
   end Get_Bus_Name;

   function Get_Bus_Index (Bus_Name : Godot.StringName) return Integer is
   begin
      return Get_Bus_Index (Singleton, Bus_Name => Bus_Name);
   end Get_Bus_Index;

   function Get_Bus_Channels (Bus_Idx : Integer) return Integer is
   begin
      return Get_Bus_Channels (Singleton, Bus_Idx => Bus_Idx);
   end Get_Bus_Channels;

   procedure Set_Bus_Volume_Db (Bus_Idx : Integer; Volume_Db : Float) is
   begin
      Set_Bus_Volume_Db (Singleton, Bus_Idx => Bus_Idx, Volume_Db => Volume_Db);
   end Set_Bus_Volume_Db;

   function Get_Bus_Volume_Db (Bus_Idx : Integer) return Float is
   begin
      return Get_Bus_Volume_Db (Singleton, Bus_Idx => Bus_Idx);
   end Get_Bus_Volume_Db;

   procedure Set_Bus_Volume_Linear (Bus_Idx : Integer; Volume_Linear : Float) is
   begin
      Set_Bus_Volume_Linear (Singleton, Bus_Idx => Bus_Idx, Volume_Linear => Volume_Linear);
   end Set_Bus_Volume_Linear;

   function Get_Bus_Volume_Linear (Bus_Idx : Integer) return Float is
   begin
      return Get_Bus_Volume_Linear (Singleton, Bus_Idx => Bus_Idx);
   end Get_Bus_Volume_Linear;

   procedure Set_Bus_Send (Bus_Idx : Integer; Send : Godot.StringName) is
   begin
      Set_Bus_Send (Singleton, Bus_Idx => Bus_Idx, Send => Send);
   end Set_Bus_Send;

   function Get_Bus_Send (Bus_Idx : Integer) return Godot.StringName is
   begin
      return Get_Bus_Send (Singleton, Bus_Idx => Bus_Idx);
   end Get_Bus_Send;

   procedure Set_Bus_Solo (Bus_Idx : Integer; Enable : Boolean) is
   begin
      Set_Bus_Solo (Singleton, Bus_Idx => Bus_Idx, Enable => Enable);
   end Set_Bus_Solo;

   function Is_Bus_Solo (Bus_Idx : Integer) return Boolean is
   begin
      return Is_Bus_Solo (Singleton, Bus_Idx => Bus_Idx);
   end Is_Bus_Solo;

   procedure Set_Bus_Mute (Bus_Idx : Integer; Enable : Boolean) is
   begin
      Set_Bus_Mute (Singleton, Bus_Idx => Bus_Idx, Enable => Enable);
   end Set_Bus_Mute;

   function Is_Bus_Mute (Bus_Idx : Integer) return Boolean is
   begin
      return Is_Bus_Mute (Singleton, Bus_Idx => Bus_Idx);
   end Is_Bus_Mute;

   procedure Set_Bus_Bypass_Effects (Bus_Idx : Integer; Enable : Boolean) is
   begin
      Set_Bus_Bypass_Effects (Singleton, Bus_Idx => Bus_Idx, Enable => Enable);
   end Set_Bus_Bypass_Effects;

   function Is_Bus_Bypassing_Effects (Bus_Idx : Integer) return Boolean is
   begin
      return Is_Bus_Bypassing_Effects (Singleton, Bus_Idx => Bus_Idx);
   end Is_Bus_Bypassing_Effects;

   procedure Add_Bus_Effect
     (Bus_Idx     : Integer;
      Effect      : Godot.AudioEffect.AudioEffect'Class;
      At_Position : Integer := -1) is
   begin
      Add_Bus_Effect (Singleton, Bus_Idx => Bus_Idx, Effect => Effect, At_Position => At_Position);
   end Add_Bus_Effect;

   procedure Remove_Bus_Effect (Bus_Idx : Integer; Effect_Idx : Integer) is
   begin
      Remove_Bus_Effect (Singleton, Bus_Idx => Bus_Idx, Effect_Idx => Effect_Idx);
   end Remove_Bus_Effect;

   function Get_Bus_Effect_Count (Bus_Idx : Integer) return Integer is
   begin
      return Get_Bus_Effect_Count (Singleton, Bus_Idx => Bus_Idx);
   end Get_Bus_Effect_Count;

   function Get_Bus_Effect (Bus_Idx : Integer; Effect_Idx : Integer) return Godot.AudioEffect.AudioEffect'Class is
   begin
      return Get_Bus_Effect (Singleton, Bus_Idx => Bus_Idx, Effect_Idx => Effect_Idx);
   end Get_Bus_Effect;

   function Get_Bus_Effect_Instance
     (Bus_Idx    : Integer;
      Effect_Idx : Integer;
      Channel    : Integer := 0) return Godot.AudioEffectInstance.AudioEffectInstance'Class is
   begin
      return Get_Bus_Effect_Instance (Singleton, Bus_Idx => Bus_Idx, Effect_Idx => Effect_Idx, Channel => Channel);
   end Get_Bus_Effect_Instance;

   procedure Swap_Bus_Effects
     (Bus_Idx       : Integer;
      Effect_Idx    : Integer;
      By_Effect_Idx : Integer) is
   begin
      Swap_Bus_Effects (Singleton, Bus_Idx => Bus_Idx, Effect_Idx => Effect_Idx, By_Effect_Idx => By_Effect_Idx);
   end Swap_Bus_Effects;

   procedure Set_Bus_Effect_Enabled
     (Bus_Idx    : Integer;
      Effect_Idx : Integer;
      Enabled    : Boolean) is
   begin
      Set_Bus_Effect_Enabled (Singleton, Bus_Idx => Bus_Idx, Effect_Idx => Effect_Idx, Enabled => Enabled);
   end Set_Bus_Effect_Enabled;

   function Is_Bus_Effect_Enabled (Bus_Idx : Integer; Effect_Idx : Integer) return Boolean is
   begin
      return Is_Bus_Effect_Enabled (Singleton, Bus_Idx => Bus_Idx, Effect_Idx => Effect_Idx);
   end Is_Bus_Effect_Enabled;

   function Get_Bus_Peak_Volume_Left_Db (Bus_Idx : Integer; Channel : Integer) return Float is
   begin
      return Get_Bus_Peak_Volume_Left_Db (Singleton, Bus_Idx => Bus_Idx, Channel => Channel);
   end Get_Bus_Peak_Volume_Left_Db;

   function Get_Bus_Peak_Volume_Right_Db (Bus_Idx : Integer; Channel : Integer) return Float is
   begin
      return Get_Bus_Peak_Volume_Right_Db (Singleton, Bus_Idx => Bus_Idx, Channel => Channel);
   end Get_Bus_Peak_Volume_Right_Db;

   procedure Set_Playback_Speed_Scale (Scale : Float) is
   begin
      Set_Playback_Speed_Scale (Singleton, Scale => Scale);
   end Set_Playback_Speed_Scale;

   function Get_Playback_Speed_Scale return Float is
   begin
      return Get_Playback_Speed_Scale (Singleton);
   end Get_Playback_Speed_Scale;

   procedure Lock is
   begin
      Lock (Singleton);
   end Lock;

   procedure Unlock is
   begin
      Unlock (Singleton);
   end Unlock;

   function Get_Speaker_Mode return Godot.AudioServer.SpeakerMode is
   begin
      return Get_Speaker_Mode (Singleton);
   end Get_Speaker_Mode;

   function Get_Mix_Rate return Float is
   begin
      return Get_Mix_Rate (Singleton);
   end Get_Mix_Rate;

   function Get_Input_Mix_Rate return Float is
   begin
      return Get_Input_Mix_Rate (Singleton);
   end Get_Input_Mix_Rate;

   function Get_Driver_Name return Godot.GString is
   begin
      return Get_Driver_Name (Singleton);
   end Get_Driver_Name;

   function Get_Output_Device_List return Godot.PackedStringArray is
   begin
      return Get_Output_Device_List (Singleton);
   end Get_Output_Device_List;

   function Get_Output_Device return Godot.GString is
   begin
      return Get_Output_Device (Singleton);
   end Get_Output_Device;

   procedure Set_Output_Device (Name : Godot.GString) is
   begin
      Set_Output_Device (Singleton, Name => Name);
   end Set_Output_Device;

   function Get_Time_To_Next_Mix return Long_Float is
   begin
      return Get_Time_To_Next_Mix (Singleton);
   end Get_Time_To_Next_Mix;

   function Get_Time_Since_Last_Mix return Long_Float is
   begin
      return Get_Time_Since_Last_Mix (Singleton);
   end Get_Time_Since_Last_Mix;

   function Get_Output_Latency return Long_Float is
   begin
      return Get_Output_Latency (Singleton);
   end Get_Output_Latency;

   function Get_Input_Device_List return Godot.PackedStringArray is
   begin
      return Get_Input_Device_List (Singleton);
   end Get_Input_Device_List;

   function Get_Input_Device return Godot.GString is
   begin
      return Get_Input_Device (Singleton);
   end Get_Input_Device;

   procedure Set_Input_Device (Name : Godot.GString) is
   begin
      Set_Input_Device (Singleton, Name => Name);
   end Set_Input_Device;

   function Set_Input_Device_Active (Active : Boolean) return Godot.Global_Scope.Error is
   begin
      return Set_Input_Device_Active (Singleton, Active => Active);
   end Set_Input_Device_Active;

   procedure Set_Input_Device_Active (Active : Boolean) is
   begin
      Set_Input_Device_Active (Singleton, Active => Active);
   end Set_Input_Device_Active;

   function Get_Input_Frames_Available return Integer is
   begin
      return Get_Input_Frames_Available (Singleton);
   end Get_Input_Frames_Available;

   function Get_Input_Buffer_Length_Frames return Integer is
   begin
      return Get_Input_Buffer_Length_Frames (Singleton);
   end Get_Input_Buffer_Length_Frames;

   function Get_Input_Frames (Frames : Integer) return Godot.PackedVector2Array is
   begin
      return Get_Input_Frames (Singleton, Frames => Frames);
   end Get_Input_Frames;

   procedure Set_Bus_Layout (Bus_Layout : Godot.AudioBusLayout.AudioBusLayout'Class) is
   begin
      Set_Bus_Layout (Singleton, Bus_Layout => Bus_Layout);
   end Set_Bus_Layout;

   function Generate_Bus_Layout return Godot.AudioBusLayout.AudioBusLayout'Class is
   begin
      return Generate_Bus_Layout (Singleton);
   end Generate_Bus_Layout;

   procedure Set_Enable_Tagging_Used_Audio_Streams (Enable : Boolean) is
   begin
      Set_Enable_Tagging_Used_Audio_Streams (Singleton, Enable => Enable);
   end Set_Enable_Tagging_Used_Audio_Streams;

   function Is_Stream_Registered_As_Sample (Stream : Godot.AudioStream.AudioStream'Class) return Boolean is
   begin
      return Is_Stream_Registered_As_Sample (Singleton, Stream => Stream);
   end Is_Stream_Registered_As_Sample;

   procedure Register_Stream_As_Sample (Stream : Godot.AudioStream.AudioStream'Class) is
   begin
      Register_Stream_As_Sample (Singleton, Stream => Stream);
   end Register_Stream_As_Sample;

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


      procedure Register is
      begin
         Class := Registry.New_Class (Name, "AudioServer", New_Instance'Unrestricted_Access,
           Free_Instance'Unrestricted_Access, Runs_In_Editor);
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
      Runtime.Register_Class ("AudioServer", Godot.AudioServer.AudioServer'Tag, Make'Access, Counted => False);
   end Register;

begin
   Register;
end Godot.AudioServer;
