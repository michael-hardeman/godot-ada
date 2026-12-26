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
        Counted => False, Owned => False));
   end Singleton;

   function Create return AudioServer'Class is
   begin
      return AudioServer'Class (Runtime.Construct_Object ("AudioServer", AudioServer'Tag, Counted => False));
   end Create;

   Set_Bus_Count_Bind : Runtime.Method_Cache;

   procedure Set_Bus_Count (Self : Godot.AudioServer.AudioServer; Amount : Integer) is
      Amount_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Amount);
   begin
      Runtime.Call (Set_Bus_Count_Bind, "AudioServer", "set_bus_count", 1286410249, Godot.Handle (Self),
         [Amount_Argument'Address], System.Null_Address);
   end Set_Bus_Count;

   Get_Bus_Count_Bind : Runtime.Method_Cache;

   function Get_Bus_Count (Self : Godot.AudioServer.AudioServer) return Integer is
      Result : aliased Interfaces.Integer_64 := 0;
   begin
      Runtime.Call (Get_Bus_Count_Bind, "AudioServer", "get_bus_count", 3905245786, Godot.Handle (Self),
         Runtime.NO_ARGUMENTS, Result'Address);
      return Integer (Result);
   end Get_Bus_Count;

   Remove_Bus_Bind : Runtime.Method_Cache;

   procedure Remove_Bus (Self : Godot.AudioServer.AudioServer; Index : Integer) is
      Index_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Index);
   begin
      Runtime.Call (Remove_Bus_Bind, "AudioServer", "remove_bus", 1286410249, Godot.Handle (Self),
         [Index_Argument'Address], System.Null_Address);
   end Remove_Bus;

   Add_Bus_Bind : Runtime.Method_Cache;

   procedure Add_Bus (Self : Godot.AudioServer.AudioServer; At_Position : Integer := -1) is
      At_Position_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (At_Position);
   begin
      Runtime.Call (Add_Bus_Bind, "AudioServer", "add_bus", 1025054187, Godot.Handle (Self),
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
      Runtime.Call (Move_Bus_Bind, "AudioServer", "move_bus", 3937882851, Godot.Handle (Self),
         [Index_Argument'Address, To_Index_Argument'Address], System.Null_Address);
   end Move_Bus;

   Set_Bus_Name_Bind : Runtime.Method_Cache;

   procedure Set_Bus_Name
     (Self    : Godot.AudioServer.AudioServer;
      Bus_Idx : Integer;
      Name    : Godot.GString) is
      Bus_Idx_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Bus_Idx);
   begin
      Runtime.Call (Set_Bus_Name_Bind, "AudioServer", "set_bus_name", 501894301, Godot.Handle (Self),
         [Bus_Idx_Argument'Address, Name.Value.Native'Address], System.Null_Address);
   end Set_Bus_Name;

   Get_Bus_Name_Bind : Runtime.Method_Cache;

   function Get_Bus_Name (Self : Godot.AudioServer.AudioServer; Bus_Idx : Integer) return Godot.GString is
      Bus_Idx_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Bus_Idx);
      Result : aliased Godot.GString;
   begin
      Runtime.Call (Get_Bus_Name_Bind, "AudioServer", "get_bus_name", 844755477, Godot.Handle (Self),
         [Bus_Idx_Argument'Address], Result.Value.Native'Address);
      return Result;
   end Get_Bus_Name;

   Get_Bus_Index_Bind : Runtime.Method_Cache;

   function Get_Bus_Index (Self : Godot.AudioServer.AudioServer; Bus_Name : Godot.StringName) return Integer is
      Result : aliased Interfaces.Integer_64 := 0;
   begin
      Runtime.Call (Get_Bus_Index_Bind, "AudioServer", "get_bus_index", 2458036349, Godot.Handle (Self),
         [Bus_Name.Value.Native'Address], Result'Address);
      return Integer (Result);
   end Get_Bus_Index;

   Get_Bus_Channels_Bind : Runtime.Method_Cache;

   function Get_Bus_Channels (Self : Godot.AudioServer.AudioServer; Bus_Idx : Integer) return Integer is
      Bus_Idx_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Bus_Idx);
      Result : aliased Interfaces.Integer_64 := 0;
   begin
      Runtime.Call (Get_Bus_Channels_Bind, "AudioServer", "get_bus_channels", 923996154, Godot.Handle (Self),
         [Bus_Idx_Argument'Address], Result'Address);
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
      Runtime.Call (Set_Bus_Volume_Db_Bind, "AudioServer", "set_bus_volume_db", 1602489585, Godot.Handle (Self),
         [Bus_Idx_Argument'Address, Volume_Db_Argument'Address], System.Null_Address);
   end Set_Bus_Volume_Db;

   Get_Bus_Volume_Db_Bind : Runtime.Method_Cache;

   function Get_Bus_Volume_Db (Self : Godot.AudioServer.AudioServer; Bus_Idx : Integer) return Float is
      Bus_Idx_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Bus_Idx);
      Result : aliased Long_Float := 0.0;
   begin
      Runtime.Call (Get_Bus_Volume_Db_Bind, "AudioServer", "get_bus_volume_db", 2339986948, Godot.Handle (Self),
         [Bus_Idx_Argument'Address], Result'Address);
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
         Godot.Handle (Self), [Bus_Idx_Argument'Address, Volume_Linear_Argument'Address], System.Null_Address);
   end Set_Bus_Volume_Linear;

   Get_Bus_Volume_Linear_Bind : Runtime.Method_Cache;

   function Get_Bus_Volume_Linear (Self : Godot.AudioServer.AudioServer; Bus_Idx : Integer) return Float is
      Bus_Idx_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Bus_Idx);
      Result : aliased Long_Float := 0.0;
   begin
      Runtime.Call (Get_Bus_Volume_Linear_Bind, "AudioServer", "get_bus_volume_linear", 2339986948,
         Godot.Handle (Self), [Bus_Idx_Argument'Address], Result'Address);
      return Float (Result);
   end Get_Bus_Volume_Linear;

   Set_Bus_Send_Bind : Runtime.Method_Cache;

   procedure Set_Bus_Send
     (Self    : Godot.AudioServer.AudioServer;
      Bus_Idx : Integer;
      Send    : Godot.StringName) is
      Bus_Idx_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Bus_Idx);
   begin
      Runtime.Call (Set_Bus_Send_Bind, "AudioServer", "set_bus_send", 3780747571, Godot.Handle (Self),
         [Bus_Idx_Argument'Address, Send.Value.Native'Address], System.Null_Address);
   end Set_Bus_Send;

   Get_Bus_Send_Bind : Runtime.Method_Cache;

   function Get_Bus_Send (Self : Godot.AudioServer.AudioServer; Bus_Idx : Integer) return Godot.StringName is
      Bus_Idx_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Bus_Idx);
      Result : aliased Godot.StringName;
   begin
      Runtime.Call (Get_Bus_Send_Bind, "AudioServer", "get_bus_send", 659327637, Godot.Handle (Self),
         [Bus_Idx_Argument'Address], Result.Value.Native'Address);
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
      Runtime.Call (Set_Bus_Solo_Bind, "AudioServer", "set_bus_solo", 300928843, Godot.Handle (Self),
         [Bus_Idx_Argument'Address, Enable_Argument'Address], System.Null_Address);
   end Set_Bus_Solo;

   Is_Bus_Solo_Bind : Runtime.Method_Cache;

   function Is_Bus_Solo (Self : Godot.AudioServer.AudioServer; Bus_Idx : Integer) return Boolean is
      Bus_Idx_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Bus_Idx);
      Result : aliased Interfaces.Unsigned_8 := 0;
   begin
      Runtime.Call (Is_Bus_Solo_Bind, "AudioServer", "is_bus_solo", 1116898809, Godot.Handle (Self),
         [Bus_Idx_Argument'Address], Result'Address);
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
      Runtime.Call (Set_Bus_Mute_Bind, "AudioServer", "set_bus_mute", 300928843, Godot.Handle (Self),
         [Bus_Idx_Argument'Address, Enable_Argument'Address], System.Null_Address);
   end Set_Bus_Mute;

   Is_Bus_Mute_Bind : Runtime.Method_Cache;

   function Is_Bus_Mute (Self : Godot.AudioServer.AudioServer; Bus_Idx : Integer) return Boolean is
      Bus_Idx_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Bus_Idx);
      Result : aliased Interfaces.Unsigned_8 := 0;
   begin
      Runtime.Call (Is_Bus_Mute_Bind, "AudioServer", "is_bus_mute", 1116898809, Godot.Handle (Self),
         [Bus_Idx_Argument'Address], Result'Address);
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
         Godot.Handle (Self), [Bus_Idx_Argument'Address, Enable_Argument'Address], System.Null_Address);
   end Set_Bus_Bypass_Effects;

   Is_Bus_Bypassing_Effects_Bind : Runtime.Method_Cache;

   function Is_Bus_Bypassing_Effects (Self : Godot.AudioServer.AudioServer; Bus_Idx : Integer) return Boolean is
      Bus_Idx_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Bus_Idx);
      Result : aliased Interfaces.Unsigned_8 := 0;
   begin
      Runtime.Call (Is_Bus_Bypassing_Effects_Bind, "AudioServer", "is_bus_bypassing_effects", 1116898809,
         Godot.Handle (Self), [Bus_Idx_Argument'Address], Result'Address);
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
      Runtime.Call (Add_Bus_Effect_Bind, "AudioServer", "add_bus_effect", 4068819785, Godot.Handle (Self),
         [Bus_Idx_Argument'Address, Effect_Argument'Address, At_Position_Argument'Address], System.Null_Address);
   end Add_Bus_Effect;

   Remove_Bus_Effect_Bind : Runtime.Method_Cache;

   procedure Remove_Bus_Effect
     (Self       : Godot.AudioServer.AudioServer;
      Bus_Idx    : Integer;
      Effect_Idx : Integer) is
      Bus_Idx_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Bus_Idx);
      Effect_Idx_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Effect_Idx);
   begin
      Runtime.Call (Remove_Bus_Effect_Bind, "AudioServer", "remove_bus_effect", 3937882851, Godot.Handle (Self),
         [Bus_Idx_Argument'Address, Effect_Idx_Argument'Address], System.Null_Address);
   end Remove_Bus_Effect;

   Get_Bus_Effect_Count_Bind : Runtime.Method_Cache;

   function Get_Bus_Effect_Count (Self : Godot.AudioServer.AudioServer; Bus_Idx : Integer) return Integer is
      Bus_Idx_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Bus_Idx);
      Result : aliased Interfaces.Integer_64 := 0;
   begin
      Runtime.Call (Get_Bus_Effect_Count_Bind, "AudioServer", "get_bus_effect_count", 3744713108, Godot.Handle (Self),
         [Bus_Idx_Argument'Address], Result'Address);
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
      Runtime.Call (Get_Bus_Effect_Bind, "AudioServer", "get_bus_effect", 726064442, Godot.Handle (Self),
         [Bus_Idx_Argument'Address, Effect_Idx_Argument'Address], Result'Address);
      return Godot.AudioEffect.AudioEffect'Class (Runtime.Wrap (Result, Godot.AudioEffect.AudioEffect'Tag,
         Counted => True, Owned => True));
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
         Godot.Handle (Self), [Bus_Idx_Argument'Address, Effect_Idx_Argument'Address, Channel_Argument'Address],
         Result'Address);
      return Godot.AudioEffectInstance.AudioEffectInstance'Class (Runtime.Wrap (Result,
         Godot.AudioEffectInstance.AudioEffectInstance'Tag, Counted => True, Owned => True));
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
      Runtime.Call (Swap_Bus_Effects_Bind, "AudioServer", "swap_bus_effects", 1649997291, Godot.Handle (Self),
         [Bus_Idx_Argument'Address, Effect_Idx_Argument'Address, By_Effect_Idx_Argument'Address], System.Null_Address);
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
         Godot.Handle (Self), [Bus_Idx_Argument'Address, Effect_Idx_Argument'Address, Enabled_Argument'Address],
         System.Null_Address);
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
         Godot.Handle (Self), [Bus_Idx_Argument'Address, Effect_Idx_Argument'Address], Result'Address);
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
         Godot.Handle (Self), [Bus_Idx_Argument'Address, Channel_Argument'Address], Result'Address);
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
         Godot.Handle (Self), [Bus_Idx_Argument'Address, Channel_Argument'Address], Result'Address);
      return Float (Result);
   end Get_Bus_Peak_Volume_Right_Db;

   Set_Playback_Speed_Scale_Bind : Runtime.Method_Cache;

   procedure Set_Playback_Speed_Scale (Self : Godot.AudioServer.AudioServer; Scale : Float) is
      Scale_Argument : aliased constant Long_Float := Long_Float (Scale);
   begin
      Runtime.Call (Set_Playback_Speed_Scale_Bind, "AudioServer", "set_playback_speed_scale", 373806689,
         Godot.Handle (Self), [Scale_Argument'Address], System.Null_Address);
   end Set_Playback_Speed_Scale;

   Get_Playback_Speed_Scale_Bind : Runtime.Method_Cache;

   function Get_Playback_Speed_Scale (Self : Godot.AudioServer.AudioServer) return Float is
      Result : aliased Long_Float := 0.0;
   begin
      Runtime.Call (Get_Playback_Speed_Scale_Bind, "AudioServer", "get_playback_speed_scale", 1740695150,
         Godot.Handle (Self), Runtime.NO_ARGUMENTS, Result'Address);
      return Float (Result);
   end Get_Playback_Speed_Scale;

   Lock_Bind : Runtime.Method_Cache;

   procedure Lock (Self : Godot.AudioServer.AudioServer) is
   begin
      Runtime.Call (Lock_Bind, "AudioServer", "lock", 3218959716, Godot.Handle (Self), Runtime.NO_ARGUMENTS,
         System.Null_Address);
   end Lock;

   Unlock_Bind : Runtime.Method_Cache;

   procedure Unlock (Self : Godot.AudioServer.AudioServer) is
   begin
      Runtime.Call (Unlock_Bind, "AudioServer", "unlock", 3218959716, Godot.Handle (Self), Runtime.NO_ARGUMENTS,
         System.Null_Address);
   end Unlock;

   Get_Speaker_Mode_Bind : Runtime.Method_Cache;

   function Get_Speaker_Mode (Self : Godot.AudioServer.AudioServer) return Godot.AudioServer.SpeakerMode is
      Result : aliased Interfaces.Integer_64 := 0;
   begin
      Runtime.Call (Get_Speaker_Mode_Bind, "AudioServer", "get_speaker_mode", 2549190337, Godot.Handle (Self),
         Runtime.NO_ARGUMENTS, Result'Address);
      return Godot.AudioServer.SpeakerMode'Enum_Val (Result);
   end Get_Speaker_Mode;

   Get_Mix_Rate_Bind : Runtime.Method_Cache;

   function Get_Mix_Rate (Self : Godot.AudioServer.AudioServer) return Float is
      Result : aliased Long_Float := 0.0;
   begin
      Runtime.Call (Get_Mix_Rate_Bind, "AudioServer", "get_mix_rate", 1740695150, Godot.Handle (Self),
         Runtime.NO_ARGUMENTS, Result'Address);
      return Float (Result);
   end Get_Mix_Rate;

   Get_Input_Mix_Rate_Bind : Runtime.Method_Cache;

   function Get_Input_Mix_Rate (Self : Godot.AudioServer.AudioServer) return Float is
      Result : aliased Long_Float := 0.0;
   begin
      Runtime.Call (Get_Input_Mix_Rate_Bind, "AudioServer", "get_input_mix_rate", 1740695150, Godot.Handle (Self),
         Runtime.NO_ARGUMENTS, Result'Address);
      return Float (Result);
   end Get_Input_Mix_Rate;

   Get_Driver_Name_Bind : Runtime.Method_Cache;

   function Get_Driver_Name (Self : Godot.AudioServer.AudioServer) return Godot.GString is
      Result : aliased Godot.GString;
   begin
      Runtime.Call (Get_Driver_Name_Bind, "AudioServer", "get_driver_name", 201670096, Godot.Handle (Self),
         Runtime.NO_ARGUMENTS, Result.Value.Native'Address);
      return Result;
   end Get_Driver_Name;

   Get_Output_Device_List_Bind : Runtime.Method_Cache;

   function Get_Output_Device_List (Self : Godot.AudioServer.AudioServer) return Godot.PackedStringArray is
      Result : aliased Godot.PackedStringArray;
   begin
      Runtime.Call (Get_Output_Device_List_Bind, "AudioServer", "get_output_device_list", 2981934095,
         Godot.Handle (Self), Runtime.NO_ARGUMENTS, Result.Value.Native'Address);
      return Result;
   end Get_Output_Device_List;

   Get_Output_Device_Bind : Runtime.Method_Cache;

   function Get_Output_Device (Self : Godot.AudioServer.AudioServer) return Godot.GString is
      Result : aliased Godot.GString;
   begin
      Runtime.Call (Get_Output_Device_Bind, "AudioServer", "get_output_device", 2841200299, Godot.Handle (Self),
         Runtime.NO_ARGUMENTS, Result.Value.Native'Address);
      return Result;
   end Get_Output_Device;

   Set_Output_Device_Bind : Runtime.Method_Cache;

   procedure Set_Output_Device (Self : Godot.AudioServer.AudioServer; Name : Godot.GString) is
   begin
      Runtime.Call (Set_Output_Device_Bind, "AudioServer", "set_output_device", 83702148, Godot.Handle (Self),
         [Name.Value.Native'Address], System.Null_Address);
   end Set_Output_Device;

   Get_Time_To_Next_Mix_Bind : Runtime.Method_Cache;

   function Get_Time_To_Next_Mix (Self : Godot.AudioServer.AudioServer) return Long_Float is
      Result : aliased Long_Float := 0.0;
   begin
      Runtime.Call (Get_Time_To_Next_Mix_Bind, "AudioServer", "get_time_to_next_mix", 1740695150, Godot.Handle (Self),
         Runtime.NO_ARGUMENTS, Result'Address);
      return Result;
   end Get_Time_To_Next_Mix;

   Get_Time_Since_Last_Mix_Bind : Runtime.Method_Cache;

   function Get_Time_Since_Last_Mix (Self : Godot.AudioServer.AudioServer) return Long_Float is
      Result : aliased Long_Float := 0.0;
   begin
      Runtime.Call (Get_Time_Since_Last_Mix_Bind, "AudioServer", "get_time_since_last_mix", 1740695150,
         Godot.Handle (Self), Runtime.NO_ARGUMENTS, Result'Address);
      return Result;
   end Get_Time_Since_Last_Mix;

   Get_Output_Latency_Bind : Runtime.Method_Cache;

   function Get_Output_Latency (Self : Godot.AudioServer.AudioServer) return Long_Float is
      Result : aliased Long_Float := 0.0;
   begin
      Runtime.Call (Get_Output_Latency_Bind, "AudioServer", "get_output_latency", 1740695150, Godot.Handle (Self),
         Runtime.NO_ARGUMENTS, Result'Address);
      return Result;
   end Get_Output_Latency;

   Get_Input_Device_List_Bind : Runtime.Method_Cache;

   function Get_Input_Device_List (Self : Godot.AudioServer.AudioServer) return Godot.PackedStringArray is
      Result : aliased Godot.PackedStringArray;
   begin
      Runtime.Call (Get_Input_Device_List_Bind, "AudioServer", "get_input_device_list", 2981934095,
         Godot.Handle (Self), Runtime.NO_ARGUMENTS, Result.Value.Native'Address);
      return Result;
   end Get_Input_Device_List;

   Get_Input_Device_Bind : Runtime.Method_Cache;

   function Get_Input_Device (Self : Godot.AudioServer.AudioServer) return Godot.GString is
      Result : aliased Godot.GString;
   begin
      Runtime.Call (Get_Input_Device_Bind, "AudioServer", "get_input_device", 2841200299, Godot.Handle (Self),
         Runtime.NO_ARGUMENTS, Result.Value.Native'Address);
      return Result;
   end Get_Input_Device;

   Set_Input_Device_Bind : Runtime.Method_Cache;

   procedure Set_Input_Device (Self : Godot.AudioServer.AudioServer; Name : Godot.GString) is
   begin
      Runtime.Call (Set_Input_Device_Bind, "AudioServer", "set_input_device", 83702148, Godot.Handle (Self),
         [Name.Value.Native'Address], System.Null_Address);
   end Set_Input_Device;

   Set_Input_Device_Active_Bind : Runtime.Method_Cache;

   function Set_Input_Device_Active
     (Self   : Godot.AudioServer.AudioServer;
      Active : Boolean) return Godot.Global_Scope.Error is
      Active_Argument : aliased constant Interfaces.Unsigned_8 := Boolean'Pos (Active);
      Result : aliased Interfaces.Integer_64 := 0;
   begin
      Runtime.Call (Set_Input_Device_Active_Bind, "AudioServer", "set_input_device_active", 1413768114,
         Godot.Handle (Self), [Active_Argument'Address], Result'Address);
      return Godot.Global_Scope.Error'Enum_Val (Result);
   end Set_Input_Device_Active;

   Get_Input_Frames_Available_Bind : Runtime.Method_Cache;

   function Get_Input_Frames_Available (Self : Godot.AudioServer.AudioServer) return Integer is
      Result : aliased Interfaces.Integer_64 := 0;
   begin
      Runtime.Call (Get_Input_Frames_Available_Bind, "AudioServer", "get_input_frames_available", 2455072627,
         Godot.Handle (Self), Runtime.NO_ARGUMENTS, Result'Address);
      return Integer (Result);
   end Get_Input_Frames_Available;

   Get_Input_Buffer_Length_Frames_Bind : Runtime.Method_Cache;

   function Get_Input_Buffer_Length_Frames (Self : Godot.AudioServer.AudioServer) return Integer is
      Result : aliased Interfaces.Integer_64 := 0;
   begin
      Runtime.Call (Get_Input_Buffer_Length_Frames_Bind, "AudioServer", "get_input_buffer_length_frames", 2455072627,
         Godot.Handle (Self), Runtime.NO_ARGUMENTS, Result'Address);
      return Integer (Result);
   end Get_Input_Buffer_Length_Frames;

   Get_Input_Frames_Bind : Runtime.Method_Cache;

   function Get_Input_Frames (Self : Godot.AudioServer.AudioServer; Frames : Integer) return Godot.PackedVector2Array is
      Frames_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Frames);
      Result : aliased Godot.PackedVector2Array;
   begin
      Runtime.Call (Get_Input_Frames_Bind, "AudioServer", "get_input_frames", 2649534757, Godot.Handle (Self),
         [Frames_Argument'Address], Result.Value.Native'Address);
      return Result;
   end Get_Input_Frames;

   Set_Bus_Layout_Bind : Runtime.Method_Cache;

   procedure Set_Bus_Layout
     (Self       : Godot.AudioServer.AudioServer;
      Bus_Layout : Godot.AudioBusLayout.AudioBusLayout'Class) is
      Bus_Layout_Argument : aliased constant System.Address := Godot.Handle (Bus_Layout);
   begin
      Runtime.Call (Set_Bus_Layout_Bind, "AudioServer", "set_bus_layout", 3319058824, Godot.Handle (Self),
         [Bus_Layout_Argument'Address], System.Null_Address);
   end Set_Bus_Layout;

   Generate_Bus_Layout_Bind : Runtime.Method_Cache;

   function Generate_Bus_Layout
     (Self : Godot.AudioServer.AudioServer) return Godot.AudioBusLayout.AudioBusLayout'Class is
      Result : aliased System.Address := System.Null_Address;
   begin
      Runtime.Call (Generate_Bus_Layout_Bind, "AudioServer", "generate_bus_layout", 3769973890, Godot.Handle (Self),
         Runtime.NO_ARGUMENTS, Result'Address);
      return Godot.AudioBusLayout.AudioBusLayout'Class (Runtime.Wrap (Result, Godot.AudioBusLayout.AudioBusLayout'Tag,
         Counted => True, Owned => True));
   end Generate_Bus_Layout;

   Set_Enable_Tagging_Used_Audio_Streams_Bind : Runtime.Method_Cache;

   procedure Set_Enable_Tagging_Used_Audio_Streams (Self : Godot.AudioServer.AudioServer; Enable : Boolean) is
      Enable_Argument : aliased constant Interfaces.Unsigned_8 := Boolean'Pos (Enable);
   begin
      Runtime.Call (Set_Enable_Tagging_Used_Audio_Streams_Bind, "AudioServer",
         "set_enable_tagging_used_audio_streams", 2586408642, Godot.Handle (Self), [Enable_Argument'Address],
         System.Null_Address);
   end Set_Enable_Tagging_Used_Audio_Streams;

   Is_Stream_Registered_As_Sample_Bind : Runtime.Method_Cache;

   function Is_Stream_Registered_As_Sample
     (Self   : Godot.AudioServer.AudioServer;
      Stream : Godot.AudioStream.AudioStream'Class) return Boolean is
      Stream_Argument : aliased constant System.Address := Godot.Handle (Stream);
      Result : aliased Interfaces.Unsigned_8 := 0;
   begin
      Runtime.Call (Is_Stream_Registered_As_Sample_Bind, "AudioServer", "is_stream_registered_as_sample", 500225754,
         Godot.Handle (Self), [Stream_Argument'Address], Result'Address);
      return Result /= 0;
   end Is_Stream_Registered_As_Sample;

   Register_Stream_As_Sample_Bind : Runtime.Method_Cache;

   procedure Register_Stream_As_Sample
     (Self   : Godot.AudioServer.AudioServer;
      Stream : Godot.AudioStream.AudioStream'Class) is
      Stream_Argument : aliased constant System.Address := Godot.Handle (Stream);
   begin
      Runtime.Call (Register_Stream_As_Sample_Bind, "AudioServer", "register_stream_as_sample", 2210767741,
         Godot.Handle (Self), [Stream_Argument'Address], System.Null_Address);
   end Register_Stream_As_Sample;

   package body Extension is

      package Conversions is new System.Address_To_Access_Conversions (Extended);
      procedure Deallocate is new Ada.Unchecked_Deallocation (Extended, Conversions.Object_Pointer);

      Class : Registry.Class_Access;

      function New_Instance (Object : System.Address) return System.Address is
         Instance : constant Conversions.Object_Pointer := new Extended;
      begin
         Godot.Wrapper (Instance.all).Handle := Object;
         return Conversions.To_Address (Instance);
      end New_Instance;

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
         Registry.Register (Class);
      end Register;

      function Get (Item : Godot.Wrapper'Class) return access Extended is
        (Conversions.To_Pointer (Registry.Instance_Of (Godot.Handle (Item), Class)));

   end Extension;

   procedure Register is
   begin
      Runtime.Register_Class ("AudioServer", Godot.AudioServer.AudioServer'Tag, Make'Access);
   end Register;

begin
   Register;
end Godot.AudioServer;
