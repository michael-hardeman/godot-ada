--  GENERATED from extension_api.json by tools/generate.py. DO NOT EDIT.
--  Regenerate with: make generate

with Godot.AudioStreamPlayback;
with Godot.Runtime;
with Godot.Virtuals;
with Interfaces;
with System;
with Ada.Unchecked_Deallocation;
with System.Address_To_Access_Conversions;
with Godot.Registry;
with Godot.Virtuals.AudioStream;
with Godot.Virtuals.Resource;

package body Godot.AudioStreamRandomizer is

   pragma Warnings (Off, "use clause for type*");
   use type Interfaces.Integer_64;
   use type Interfaces.Unsigned_8;
   pragma Warnings (On, "use clause for type*");

   function Make (Handle : System.Address; Counted : Boolean) return Godot.Wrapper'Class is
   begin
      return Result : Godot.AudioStreamRandomizer.AudioStreamRandomizer do
         Godot.Wrapper (Result).Handle := Handle;
         Godot.Wrapper (Result).Counted := Counted;
      end return;
   end Make;

   function Create return AudioStreamRandomizer'Class is
   begin
      return AudioStreamRandomizer'Class (Runtime.Construct_Object ("AudioStreamRandomizer", AudioStreamRandomizer'Tag,
        Counted => True));
   end Create;

   Add_Stream_Bind : Runtime.Method_Cache;

   procedure Add_Stream
     (Self   : Godot.AudioStreamRandomizer.AudioStreamRandomizer;
      Index  : Integer;
      Stream : Godot.AudioStream.AudioStream'Class;
      Weight : Float := 1.0) is
      Index_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Index);
      Stream_Argument : aliased constant System.Address := Godot.Handle (Stream);
      Weight_Argument : aliased constant Long_Float := Long_Float (Weight);
   begin
      Runtime.Call (Add_Stream_Bind, "AudioStreamRandomizer", "add_stream", 1892018854, Godot.Handle (Self),
         [Index_Argument'Address, Stream_Argument'Address, Weight_Argument'Address], System.Null_Address);
   end Add_Stream;

   Move_Stream_Bind : Runtime.Method_Cache;

   procedure Move_Stream
     (Self       : Godot.AudioStreamRandomizer.AudioStreamRandomizer;
      Index_From : Integer;
      Index_To   : Integer) is
      Index_From_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Index_From);
      Index_To_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Index_To);
   begin
      Runtime.Call (Move_Stream_Bind, "AudioStreamRandomizer", "move_stream", 3937882851, Godot.Handle (Self),
         [Index_From_Argument'Address, Index_To_Argument'Address], System.Null_Address);
   end Move_Stream;

   Remove_Stream_Bind : Runtime.Method_Cache;

   procedure Remove_Stream (Self : Godot.AudioStreamRandomizer.AudioStreamRandomizer; Index : Integer) is
      Index_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Index);
   begin
      Runtime.Call (Remove_Stream_Bind, "AudioStreamRandomizer", "remove_stream", 1286410249, Godot.Handle (Self),
         [Index_Argument'Address], System.Null_Address);
   end Remove_Stream;

   Set_Stream_Bind : Runtime.Method_Cache;

   procedure Set_Stream
     (Self   : Godot.AudioStreamRandomizer.AudioStreamRandomizer;
      Index  : Integer;
      Stream : Godot.AudioStream.AudioStream'Class) is
      Index_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Index);
      Stream_Argument : aliased constant System.Address := Godot.Handle (Stream);
   begin
      Runtime.Call (Set_Stream_Bind, "AudioStreamRandomizer", "set_stream", 111075094, Godot.Handle (Self),
         [Index_Argument'Address, Stream_Argument'Address], System.Null_Address);
   end Set_Stream;

   Get_Stream_Bind : Runtime.Method_Cache;

   function Get_Stream
     (Self  : Godot.AudioStreamRandomizer.AudioStreamRandomizer;
      Index : Integer) return Godot.AudioStream.AudioStream'Class is
      Index_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Index);
      Result : aliased System.Address := System.Null_Address;
   begin
      Runtime.Call (Get_Stream_Bind, "AudioStreamRandomizer", "get_stream", 2739380747, Godot.Handle (Self),
         [Index_Argument'Address], Result'Address);
      return Godot.AudioStream.AudioStream'Class (Runtime.Wrap (Result, Godot.AudioStream.AudioStream'Tag,
         Counted => True, Owned => True));
   end Get_Stream;

   Set_Stream_Probability_Weight_Bind : Runtime.Method_Cache;

   procedure Set_Stream_Probability_Weight
     (Self   : Godot.AudioStreamRandomizer.AudioStreamRandomizer;
      Index  : Integer;
      Weight : Float) is
      Index_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Index);
      Weight_Argument : aliased constant Long_Float := Long_Float (Weight);
   begin
      Runtime.Call (Set_Stream_Probability_Weight_Bind, "AudioStreamRandomizer", "set_stream_probability_weight",
         1602489585, Godot.Handle (Self), [Index_Argument'Address, Weight_Argument'Address], System.Null_Address);
   end Set_Stream_Probability_Weight;

   Get_Stream_Probability_Weight_Bind : Runtime.Method_Cache;

   function Get_Stream_Probability_Weight
     (Self  : Godot.AudioStreamRandomizer.AudioStreamRandomizer;
      Index : Integer) return Float is
      Index_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Index);
      Result : aliased Long_Float := 0.0;
   begin
      Runtime.Call (Get_Stream_Probability_Weight_Bind, "AudioStreamRandomizer", "get_stream_probability_weight",
         2339986948, Godot.Handle (Self), [Index_Argument'Address], Result'Address);
      return Float (Result);
   end Get_Stream_Probability_Weight;

   Set_Streams_Count_Bind : Runtime.Method_Cache;

   procedure Set_Streams_Count (Self : Godot.AudioStreamRandomizer.AudioStreamRandomizer; Count : Integer) is
      Count_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Count);
   begin
      Runtime.Call (Set_Streams_Count_Bind, "AudioStreamRandomizer", "set_streams_count", 1286410249,
         Godot.Handle (Self), [Count_Argument'Address], System.Null_Address);
   end Set_Streams_Count;

   Get_Streams_Count_Bind : Runtime.Method_Cache;

   function Get_Streams_Count (Self : Godot.AudioStreamRandomizer.AudioStreamRandomizer) return Integer is
      Result : aliased Interfaces.Integer_64 := 0;
   begin
      Runtime.Call (Get_Streams_Count_Bind, "AudioStreamRandomizer", "get_streams_count", 3905245786,
         Godot.Handle (Self), Runtime.NO_ARGUMENTS, Result'Address);
      return Integer (Result);
   end Get_Streams_Count;

   Set_Random_Pitch_Bind : Runtime.Method_Cache;

   procedure Set_Random_Pitch (Self : Godot.AudioStreamRandomizer.AudioStreamRandomizer; Scale : Float) is
      Scale_Argument : aliased constant Long_Float := Long_Float (Scale);
   begin
      Runtime.Call (Set_Random_Pitch_Bind, "AudioStreamRandomizer", "set_random_pitch", 373806689,
         Godot.Handle (Self), [Scale_Argument'Address], System.Null_Address);
   end Set_Random_Pitch;

   Get_Random_Pitch_Bind : Runtime.Method_Cache;

   function Get_Random_Pitch (Self : Godot.AudioStreamRandomizer.AudioStreamRandomizer) return Float is
      Result : aliased Long_Float := 0.0;
   begin
      Runtime.Call (Get_Random_Pitch_Bind, "AudioStreamRandomizer", "get_random_pitch", 1740695150,
         Godot.Handle (Self), Runtime.NO_ARGUMENTS, Result'Address);
      return Float (Result);
   end Get_Random_Pitch;

   Set_Random_Pitch_Semitones_Bind : Runtime.Method_Cache;

   procedure Set_Random_Pitch_Semitones (Self : Godot.AudioStreamRandomizer.AudioStreamRandomizer; Semitones : Float) is
      Semitones_Argument : aliased constant Long_Float := Long_Float (Semitones);
   begin
      Runtime.Call (Set_Random_Pitch_Semitones_Bind, "AudioStreamRandomizer", "set_random_pitch_semitones", 373806689,
         Godot.Handle (Self), [Semitones_Argument'Address], System.Null_Address);
   end Set_Random_Pitch_Semitones;

   Get_Random_Pitch_Semitones_Bind : Runtime.Method_Cache;

   function Get_Random_Pitch_Semitones (Self : Godot.AudioStreamRandomizer.AudioStreamRandomizer) return Float is
      Result : aliased Long_Float := 0.0;
   begin
      Runtime.Call (Get_Random_Pitch_Semitones_Bind, "AudioStreamRandomizer", "get_random_pitch_semitones",
         1740695150, Godot.Handle (Self), Runtime.NO_ARGUMENTS, Result'Address);
      return Float (Result);
   end Get_Random_Pitch_Semitones;

   Set_Random_Volume_Offset_Db_Bind : Runtime.Method_Cache;

   procedure Set_Random_Volume_Offset_Db
     (Self      : Godot.AudioStreamRandomizer.AudioStreamRandomizer;
      Db_Offset : Float) is
      Db_Offset_Argument : aliased constant Long_Float := Long_Float (Db_Offset);
   begin
      Runtime.Call (Set_Random_Volume_Offset_Db_Bind, "AudioStreamRandomizer", "set_random_volume_offset_db",
         373806689, Godot.Handle (Self), [Db_Offset_Argument'Address], System.Null_Address);
   end Set_Random_Volume_Offset_Db;

   Get_Random_Volume_Offset_Db_Bind : Runtime.Method_Cache;

   function Get_Random_Volume_Offset_Db (Self : Godot.AudioStreamRandomizer.AudioStreamRandomizer) return Float is
      Result : aliased Long_Float := 0.0;
   begin
      Runtime.Call (Get_Random_Volume_Offset_Db_Bind, "AudioStreamRandomizer", "get_random_volume_offset_db",
         1740695150, Godot.Handle (Self), Runtime.NO_ARGUMENTS, Result'Address);
      return Float (Result);
   end Get_Random_Volume_Offset_Db;

   Set_Playback_Mode_Bind : Runtime.Method_Cache;

   procedure Set_Playback_Mode
     (Self : Godot.AudioStreamRandomizer.AudioStreamRandomizer;
      Mode : Godot.AudioStreamRandomizer.PlaybackMode) is
      Mode_Argument : aliased constant Interfaces.Integer_64 :=
        Godot.AudioStreamRandomizer.PlaybackMode'Enum_Rep (Mode);
   begin
      Runtime.Call (Set_Playback_Mode_Bind, "AudioStreamRandomizer", "set_playback_mode", 3950967023,
         Godot.Handle (Self), [Mode_Argument'Address], System.Null_Address);
   end Set_Playback_Mode;

   Get_Playback_Mode_Bind : Runtime.Method_Cache;

   function Get_Playback_Mode
     (Self : Godot.AudioStreamRandomizer.AudioStreamRandomizer) return Godot.AudioStreamRandomizer.PlaybackMode is
      Result : aliased Interfaces.Integer_64 := 0;
   begin
      Runtime.Call (Get_Playback_Mode_Bind, "AudioStreamRandomizer", "get_playback_mode", 3943055077,
         Godot.Handle (Self), Runtime.NO_ARGUMENTS, Result'Address);
      return Godot.AudioStreamRandomizer.PlaybackMode'Enum_Val (Result);
   end Get_Playback_Mode;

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

      pragma Warnings (Off, "*is not modified, could be declared constant");
      Instantiate_Playback_Callback :
        access function
          (Self : in out Extended)
          return Godot.AudioStreamPlayback.AudioStreamPlayback'Class := Instantiate_Playback;
      procedure Instantiate_Playback_Thunk
        is new Godot.Virtuals.AudioStream.Instantiate_Playback
          (Extended, Instantiate_Playback_Callback);
      Get_Stream_Name_Callback :
        access function
          (Self : in out Extended)
          return Godot.GString := Get_Stream_Name;
      procedure Get_Stream_Name_Thunk
        is new Godot.Virtuals.AudioStream.Get_Stream_Name
          (Extended, Get_Stream_Name_Callback);
      Get_Length_Callback :
        access function
          (Self : in out Extended)
          return Long_Float := Get_Length;
      procedure Get_Length_Thunk
        is new Godot.Virtuals.AudioStream.Get_Length
          (Extended, Get_Length_Callback);
      Is_Monophonic_Callback :
        access function
          (Self : in out Extended)
          return Boolean := Is_Monophonic;
      procedure Is_Monophonic_Thunk
        is new Godot.Virtuals.AudioStream.Is_Monophonic
          (Extended, Is_Monophonic_Callback);
      Get_Bpm_Callback :
        access function
          (Self : in out Extended)
          return Long_Float := Get_Bpm;
      procedure Get_Bpm_Thunk
        is new Godot.Virtuals.AudioStream.Get_Bpm
          (Extended, Get_Bpm_Callback);
      Get_Beat_Count_Callback :
        access function
          (Self : in out Extended)
          return Integer := Get_Beat_Count;
      procedure Get_Beat_Count_Thunk
        is new Godot.Virtuals.AudioStream.Get_Beat_Count
          (Extended, Get_Beat_Count_Callback);
      Get_Tags_Callback :
        access function
          (Self : in out Extended)
          return Godot.Dictionary := Get_Tags;
      procedure Get_Tags_Thunk
        is new Godot.Virtuals.AudioStream.Get_Tags
          (Extended, Get_Tags_Callback);
      Get_Parameter_List_Callback :
        access function
          (Self : in out Extended)
          return Godot.GArray := Get_Parameter_List;
      procedure Get_Parameter_List_Thunk
        is new Godot.Virtuals.AudioStream.Get_Parameter_List
          (Extended, Get_Parameter_List_Callback);
      Has_Loop_Callback :
        access function
          (Self : in out Extended)
          return Boolean := Has_Loop;
      procedure Has_Loop_Thunk
        is new Godot.Virtuals.AudioStream.Has_Loop
          (Extended, Has_Loop_Callback);
      Get_Bar_Beats_Callback :
        access function
          (Self : in out Extended)
          return Integer := Get_Bar_Beats;
      procedure Get_Bar_Beats_Thunk
        is new Godot.Virtuals.AudioStream.Get_Bar_Beats
          (Extended, Get_Bar_Beats_Callback);
      Setup_Local_To_Scene_Callback :
        access procedure
          (Self : in out Extended) := Setup_Local_To_Scene;
      procedure Setup_Local_To_Scene_Thunk
        is new Godot.Virtuals.Resource.Setup_Local_To_Scene
          (Extended, Setup_Local_To_Scene_Callback);
      Get_Rid_Callback :
        access function
          (Self : in out Extended)
          return Godot.RID := Get_Rid;
      procedure Get_Rid_Thunk
        is new Godot.Virtuals.Resource.Get_Rid
          (Extended, Get_Rid_Callback);
      Reset_State_Callback :
        access procedure
          (Self : in out Extended) := Reset_State;
      procedure Reset_State_Thunk
        is new Godot.Virtuals.Resource.Reset_State
          (Extended, Reset_State_Callback);
      Set_Path_Cache_Callback :
        access procedure
          (Self : in out Extended;
           Path : Godot.GString) := Set_Path_Cache;
      procedure Set_Path_Cache_Thunk
        is new Godot.Virtuals.Resource.Set_Path_Cache
          (Extended, Set_Path_Cache_Callback);
      pragma Warnings (On, "*is not modified, could be declared constant");

      procedure Register is
      begin
         Class := Registry.New_Class (Name, "AudioStreamRandomizer", New_Instance'Unrestricted_Access,
           Free_Instance'Unrestricted_Access, Runs_In_Editor);
         if Instantiate_Playback /= null then
            Registry.Add_Virtual (Class, "_instantiate_playback", Instantiate_Playback_Thunk'Unrestricted_Access);
         end if;
         if Get_Stream_Name /= null then
            Registry.Add_Virtual (Class, "_get_stream_name", Get_Stream_Name_Thunk'Unrestricted_Access);
         end if;
         if Get_Length /= null then
            Registry.Add_Virtual (Class, "_get_length", Get_Length_Thunk'Unrestricted_Access);
         end if;
         if Is_Monophonic /= null then
            Registry.Add_Virtual (Class, "_is_monophonic", Is_Monophonic_Thunk'Unrestricted_Access);
         end if;
         if Get_Bpm /= null then
            Registry.Add_Virtual (Class, "_get_bpm", Get_Bpm_Thunk'Unrestricted_Access);
         end if;
         if Get_Beat_Count /= null then
            Registry.Add_Virtual (Class, "_get_beat_count", Get_Beat_Count_Thunk'Unrestricted_Access);
         end if;
         if Get_Tags /= null then
            Registry.Add_Virtual (Class, "_get_tags", Get_Tags_Thunk'Unrestricted_Access);
         end if;
         if Get_Parameter_List /= null then
            Registry.Add_Virtual (Class, "_get_parameter_list", Get_Parameter_List_Thunk'Unrestricted_Access);
         end if;
         if Has_Loop /= null then
            Registry.Add_Virtual (Class, "_has_loop", Has_Loop_Thunk'Unrestricted_Access);
         end if;
         if Get_Bar_Beats /= null then
            Registry.Add_Virtual (Class, "_get_bar_beats", Get_Bar_Beats_Thunk'Unrestricted_Access);
         end if;
         if Setup_Local_To_Scene /= null then
            Registry.Add_Virtual (Class, "_setup_local_to_scene", Setup_Local_To_Scene_Thunk'Unrestricted_Access);
         end if;
         if Get_Rid /= null then
            Registry.Add_Virtual (Class, "_get_rid", Get_Rid_Thunk'Unrestricted_Access);
         end if;
         if Reset_State /= null then
            Registry.Add_Virtual (Class, "_reset_state", Reset_State_Thunk'Unrestricted_Access);
         end if;
         if Set_Path_Cache /= null then
            Registry.Add_Virtual (Class, "_set_path_cache", Set_Path_Cache_Thunk'Unrestricted_Access);
         end if;
         Registry.Register (Class);
      end Register;

      function Get (Item : Godot.Wrapper'Class) return access Extended is
        (Conversions.To_Pointer (Registry.Instance_Of (Godot.Handle (Item), Class)));

   end Extension;

   procedure Register is
   begin
      Runtime.Register_Class ("AudioStreamRandomizer", Godot.AudioStreamRandomizer.AudioStreamRandomizer'Tag,
        Make'Access);
   end Register;

begin
   Register;
end Godot.AudioStreamRandomizer;
