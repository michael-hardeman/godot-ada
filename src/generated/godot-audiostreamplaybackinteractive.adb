--  GENERATED from extension_api.json by tools/generate.py. DO NOT EDIT.
--  Regenerate with: make generate

with Godot.Runtime;
with Godot.Virtuals;
with Interfaces;
with Godot.Virtuals.AudioStreamPlayback;

package body Godot.AudioStreamPlaybackInteractive is

   pragma Warnings (Off, "use clause for type*");
   use type Interfaces.Integer_64;
   use type Interfaces.Unsigned_8;
   pragma Warnings (On, "use clause for type*");

   function Make (Handle : System.Address; Counted : Boolean) return Godot.Wrapper'Class is
   begin
      return Result : Godot.AudioStreamPlaybackInteractive.AudioStreamPlaybackInteractive do
         Godot.Wrapper (Result).Handle := Handle;
         Godot.Wrapper (Result).Counted := Counted;
      end return;
   end Make;

   Switch_To_Clip_By_Name_Bind : Runtime.Method_Cache;

   procedure Switch_To_Clip_By_Name
     (Self      : Godot.AudioStreamPlaybackInteractive.AudioStreamPlaybackInteractive;
      Clip_Name : Godot.StringName) is
   begin
      Runtime.Call (Switch_To_Clip_By_Name_Bind, "AudioStreamPlaybackInteractive", "switch_to_clip_by_name",
         3304788590, Runtime.Not_Null (Godot.Handle (Self)), [Clip_Name.Value.Native'Address], System.Null_Address);
   end Switch_To_Clip_By_Name;

   Switch_To_Clip_Bind : Runtime.Method_Cache;

   procedure Switch_To_Clip
     (Self       : Godot.AudioStreamPlaybackInteractive.AudioStreamPlaybackInteractive;
      Clip_Index : Integer) is
      Clip_Index_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Clip_Index);
   begin
      Runtime.Call (Switch_To_Clip_Bind, "AudioStreamPlaybackInteractive", "switch_to_clip", 1286410249,
         Runtime.Not_Null (Godot.Handle (Self)), [Clip_Index_Argument'Address], System.Null_Address);
   end Switch_To_Clip;

   Get_Current_Clip_Index_Bind : Runtime.Method_Cache;

   function Get_Current_Clip_Index
     (Self : Godot.AudioStreamPlaybackInteractive.AudioStreamPlaybackInteractive) return Integer is
      Result : aliased Interfaces.Integer_64 := 0;
   begin
      Runtime.Call (Get_Current_Clip_Index_Bind, "AudioStreamPlaybackInteractive", "get_current_clip_index",
         3905245786, Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, Result'Address);
      return Integer (Result);
   end Get_Current_Clip_Index;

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
      Runtime.Register_Class ("AudioStreamPlaybackInteractive",
        Godot.AudioStreamPlaybackInteractive.AudioStreamPlaybackInteractive'Tag, Make'Access, Counted => True);
   end Register;

begin
   Register;
end Godot.AudioStreamPlaybackInteractive;
