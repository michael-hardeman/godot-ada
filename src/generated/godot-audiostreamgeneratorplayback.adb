--  GENERATED from extension_api.json by tools/generate.py. DO NOT EDIT.
--  Regenerate with: make generate

with Godot.Runtime;
with Godot.Virtuals;
with Interfaces;
with Ada.Unchecked_Deallocation;
with System.Address_To_Access_Conversions;
with Godot.Registry;
with Godot.Virtuals.AudioStreamPlayback;
with Godot.Virtuals.AudioStreamPlaybackResampled;

package body Godot.AudioStreamGeneratorPlayback is

   pragma Warnings (Off, "use clause for type*");
   use type Interfaces.Integer_64;
   use type Interfaces.Unsigned_8;
   pragma Warnings (On, "use clause for type*");

   function Make (Handle : System.Address; Counted : Boolean) return Godot.Wrapper'Class is
   begin
      return Result : Godot.AudioStreamGeneratorPlayback.AudioStreamGeneratorPlayback do
         Godot.Wrapper (Result).Handle := Handle;
         Godot.Wrapper (Result).Counted := Counted;
      end return;
   end Make;

   Push_Frame_Bind : Runtime.Method_Cache;

   function Push_Frame
     (Self  : Godot.AudioStreamGeneratorPlayback.AudioStreamGeneratorPlayback;
      Frame : Godot.Vector2) return Boolean is
      Frame_Argument : aliased constant Godot.Vector2 := Frame;
      Result : aliased Interfaces.Unsigned_8 := 0;
   begin
      Runtime.Call (Push_Frame_Bind, "AudioStreamGeneratorPlayback", "push_frame", 3975407249, Godot.Handle (Self),
         [Frame_Argument'Address], Result'Address);
      return Result /= 0;
   end Push_Frame;

   Can_Push_Buffer_Bind : Runtime.Method_Cache;

   function Can_Push_Buffer
     (Self   : Godot.AudioStreamGeneratorPlayback.AudioStreamGeneratorPlayback;
      Amount : Integer) return Boolean is
      Amount_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Amount);
      Result : aliased Interfaces.Unsigned_8 := 0;
   begin
      Runtime.Call (Can_Push_Buffer_Bind, "AudioStreamGeneratorPlayback", "can_push_buffer", 1116898809,
         Godot.Handle (Self), [Amount_Argument'Address], Result'Address);
      return Result /= 0;
   end Can_Push_Buffer;

   Push_Buffer_Bind : Runtime.Method_Cache;

   function Push_Buffer
     (Self   : Godot.AudioStreamGeneratorPlayback.AudioStreamGeneratorPlayback;
      Frames : Godot.PackedVector2Array) return Boolean is
      Result : aliased Interfaces.Unsigned_8 := 0;
   begin
      Runtime.Call (Push_Buffer_Bind, "AudioStreamGeneratorPlayback", "push_buffer", 1361156557, Godot.Handle (Self),
         [Frames.Value.Native'Address], Result'Address);
      return Result /= 0;
   end Push_Buffer;

   Get_Frames_Available_Bind : Runtime.Method_Cache;

   function Get_Frames_Available
     (Self : Godot.AudioStreamGeneratorPlayback.AudioStreamGeneratorPlayback) return Integer is
      Result : aliased Interfaces.Integer_64 := 0;
   begin
      Runtime.Call (Get_Frames_Available_Bind, "AudioStreamGeneratorPlayback", "get_frames_available", 3905245786,
         Godot.Handle (Self), Runtime.NO_ARGUMENTS, Result'Address);
      return Integer (Result);
   end Get_Frames_Available;

   Get_Skips_Bind : Runtime.Method_Cache;

   function Get_Skips (Self : Godot.AudioStreamGeneratorPlayback.AudioStreamGeneratorPlayback) return Integer is
      Result : aliased Interfaces.Integer_64 := 0;
   begin
      Runtime.Call (Get_Skips_Bind, "AudioStreamGeneratorPlayback", "get_skips", 3905245786, Godot.Handle (Self),
         Runtime.NO_ARGUMENTS, Result'Address);
      return Integer (Result);
   end Get_Skips;

   Clear_Buffer_Bind : Runtime.Method_Cache;

   procedure Clear_Buffer (Self : Godot.AudioStreamGeneratorPlayback.AudioStreamGeneratorPlayback) is
   begin
      Runtime.Call (Clear_Buffer_Bind, "AudioStreamGeneratorPlayback", "clear_buffer", 3218959716,
         Godot.Handle (Self), Runtime.NO_ARGUMENTS, System.Null_Address);
   end Clear_Buffer;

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
      Mix_Resampled_Callback :
        access function
          (Self        : in out Extended;
           Dst_Buffer  : System.Address;
           Frame_Count : Integer)
          return Integer := Mix_Resampled;
      procedure Mix_Resampled_Thunk
        is new Godot.Virtuals.AudioStreamPlaybackResampled.Mix_Resampled
          (Extended, Mix_Resampled_Callback);
      Get_Stream_Sampling_Rate_Callback :
        access function
          (Self : in out Extended)
          return Float := Get_Stream_Sampling_Rate;
      procedure Get_Stream_Sampling_Rate_Thunk
        is new Godot.Virtuals.AudioStreamPlaybackResampled.Get_Stream_Sampling_Rate
          (Extended, Get_Stream_Sampling_Rate_Callback);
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
         Class := Registry.New_Class (Name, "AudioStreamGeneratorPlayback", New_Instance'Unrestricted_Access,
           Free_Instance'Unrestricted_Access, Runs_In_Editor);
         if Mix_Resampled /= null then
            Registry.Add_Virtual (Class, "_mix_resampled", Mix_Resampled_Thunk'Unrestricted_Access);
         end if;
         if Get_Stream_Sampling_Rate /= null then
            Registry.Add_Virtual (Class, "_get_stream_sampling_rate",
              Get_Stream_Sampling_Rate_Thunk'Unrestricted_Access);
         end if;
         if Start /= null then
            Registry.Add_Virtual (Class, "_start", Start_Thunk'Unrestricted_Access);
         end if;
         if Stop /= null then
            Registry.Add_Virtual (Class, "_stop", Stop_Thunk'Unrestricted_Access);
         end if;
         if Is_Playing /= null then
            Registry.Add_Virtual (Class, "_is_playing", Is_Playing_Thunk'Unrestricted_Access);
         end if;
         if Get_Loop_Count /= null then
            Registry.Add_Virtual (Class, "_get_loop_count", Get_Loop_Count_Thunk'Unrestricted_Access);
         end if;
         if Get_Playback_Position /= null then
            Registry.Add_Virtual (Class, "_get_playback_position", Get_Playback_Position_Thunk'Unrestricted_Access);
         end if;
         if Seek /= null then
            Registry.Add_Virtual (Class, "_seek", Seek_Thunk'Unrestricted_Access);
         end if;
         if Mix /= null then
            Registry.Add_Virtual (Class, "_mix", Mix_Thunk'Unrestricted_Access);
         end if;
         if Tag_Used_Streams /= null then
            Registry.Add_Virtual (Class, "_tag_used_streams", Tag_Used_Streams_Thunk'Unrestricted_Access);
         end if;
         if Set_Parameter /= null then
            Registry.Add_Virtual (Class, "_set_parameter", Set_Parameter_Thunk'Unrestricted_Access);
         end if;
         if Get_Parameter /= null then
            Registry.Add_Virtual (Class, "_get_parameter", Get_Parameter_Thunk'Unrestricted_Access);
         end if;
         Registry.Register (Class);
      end Register;

      function Get (Item : Godot.Wrapper'Class) return access Extended is
        (Conversions.To_Pointer (Registry.Instance_Of (Godot.Handle (Item), Class)));

   end Extension;

   procedure Register is
   begin
      Runtime.Register_Class ("AudioStreamGeneratorPlayback",
        Godot.AudioStreamGeneratorPlayback.AudioStreamGeneratorPlayback'Tag, Make'Access);
   end Register;

begin
   Register;
end Godot.AudioStreamGeneratorPlayback;
