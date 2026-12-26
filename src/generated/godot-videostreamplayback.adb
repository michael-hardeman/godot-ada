--  GENERATED from extension_api.json by tools/generate.py. DO NOT EDIT.
--  Regenerate with: make generate

with Godot.Runtime;
with Godot.Texture2D;
with Godot.Virtuals;
with Interfaces;
with System;
with Godot.Virtuals.Resource;
with Godot.Virtuals.VideoStreamPlayback;

package body Godot.VideoStreamPlayback is

   pragma Warnings (Off, "use clause for type*");
   use type Interfaces.Integer_64;
   use type Interfaces.Unsigned_8;
   pragma Warnings (On, "use clause for type*");

   function Make (Handle : System.Address; Counted : Boolean) return Godot.Wrapper'Class is
   begin
      return Result : Godot.VideoStreamPlayback.VideoStreamPlayback do
         Godot.Wrapper (Result).Handle := Handle;
         Godot.Wrapper (Result).Counted := Counted;
      end return;
   end Make;

   function Create return VideoStreamPlayback'Class is
   begin
      return VideoStreamPlayback'Class (Runtime.Construct_Object ("VideoStreamPlayback", VideoStreamPlayback'Tag));
   end Create;

   Mix_Audio_Bind : Runtime.Method_Cache;

   function Mix_Audio
     (Self       : Godot.VideoStreamPlayback.VideoStreamPlayback;
      Num_Frames : Integer;
      Buffer     : Godot.PackedFloat32Array := Godot.Empty;
      Offset     : Integer := 0) return Integer is
      Num_Frames_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Num_Frames);
      Offset_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Offset);
      Result : aliased Interfaces.Integer_64 := 0;
   begin
      Runtime.Call (Mix_Audio_Bind, "VideoStreamPlayback", "mix_audio", 93876830,
         Runtime.Not_Null (Godot.Handle (Self)), [Num_Frames_Argument'Address, Buffer.Value.Native'Address,
         Offset_Argument'Address], Result'Address);
      return Integer (Result);
   end Mix_Audio;

   package body Extension is

      pragma Warnings (Off, "*is not modified, could be declared constant");
      Stop_Callback :
        access procedure
          (Self : in out Extended) := Stop;
      procedure Stop_Thunk
        is new Godot.Virtuals.VideoStreamPlayback.Stop
          (Extended, Stop_Callback);
      Play_Callback :
        access procedure
          (Self : in out Extended) := Play;
      procedure Play_Thunk
        is new Godot.Virtuals.VideoStreamPlayback.Play
          (Extended, Play_Callback);
      Is_Playing_Callback :
        access function
          (Self : in out Extended)
          return Boolean := Is_Playing;
      procedure Is_Playing_Thunk
        is new Godot.Virtuals.VideoStreamPlayback.Is_Playing
          (Extended, Is_Playing_Callback);
      Set_Paused_Callback :
        access procedure
          (Self   : in out Extended;
           Paused : Boolean) := Set_Paused;
      procedure Set_Paused_Thunk
        is new Godot.Virtuals.VideoStreamPlayback.Set_Paused
          (Extended, Set_Paused_Callback);
      Is_Paused_Callback :
        access function
          (Self : in out Extended)
          return Boolean := Is_Paused;
      procedure Is_Paused_Thunk
        is new Godot.Virtuals.VideoStreamPlayback.Is_Paused
          (Extended, Is_Paused_Callback);
      Get_Length_Callback :
        access function
          (Self : in out Extended)
          return Long_Float := Get_Length;
      procedure Get_Length_Thunk
        is new Godot.Virtuals.VideoStreamPlayback.Get_Length
          (Extended, Get_Length_Callback);
      Get_Playback_Position_Callback :
        access function
          (Self : in out Extended)
          return Long_Float := Get_Playback_Position;
      procedure Get_Playback_Position_Thunk
        is new Godot.Virtuals.VideoStreamPlayback.Get_Playback_Position
          (Extended, Get_Playback_Position_Callback);
      Seek_Callback :
        access procedure
          (Self : in out Extended;
           Time : Long_Float) := Seek;
      procedure Seek_Thunk
        is new Godot.Virtuals.VideoStreamPlayback.Seek
          (Extended, Seek_Callback);
      Set_Audio_Track_Callback :
        access procedure
          (Self : in out Extended;
           Idx  : Integer) := Set_Audio_Track;
      procedure Set_Audio_Track_Thunk
        is new Godot.Virtuals.VideoStreamPlayback.Set_Audio_Track
          (Extended, Set_Audio_Track_Callback);
      Get_Texture_Callback :
        access function
          (Self : in out Extended)
          return Godot.Texture2D.Texture2D'Class := Get_Texture;
      procedure Get_Texture_Thunk
        is new Godot.Virtuals.VideoStreamPlayback.Get_Texture
          (Extended, Get_Texture_Callback);
      Update_Callback :
        access procedure
          (Self        : in out Extended;
           Delta_Value : Long_Float) := Update;
      procedure Update_Thunk
        is new Godot.Virtuals.VideoStreamPlayback.Update
          (Extended, Update_Callback);
      Get_Channels_Callback :
        access function
          (Self : in out Extended)
          return Integer := Get_Channels;
      procedure Get_Channels_Thunk
        is new Godot.Virtuals.VideoStreamPlayback.Get_Channels
          (Extended, Get_Channels_Callback);
      Get_Mix_Rate_Callback :
        access function
          (Self : in out Extended)
          return Integer := Get_Mix_Rate;
      procedure Get_Mix_Rate_Thunk
        is new Godot.Virtuals.VideoStreamPlayback.Get_Mix_Rate
          (Extended, Get_Mix_Rate_Callback);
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
         Shared.Start_Class;
         if Stop /= null then
            Shared.Add_Virtual ("_stop", Stop_Thunk'Unrestricted_Access);
         end if;
         if Play /= null then
            Shared.Add_Virtual ("_play", Play_Thunk'Unrestricted_Access);
         end if;
         if Is_Playing /= null then
            Shared.Add_Virtual ("_is_playing", Is_Playing_Thunk'Unrestricted_Access);
         end if;
         if Set_Paused /= null then
            Shared.Add_Virtual ("_set_paused", Set_Paused_Thunk'Unrestricted_Access);
         end if;
         if Is_Paused /= null then
            Shared.Add_Virtual ("_is_paused", Is_Paused_Thunk'Unrestricted_Access);
         end if;
         if Get_Length /= null then
            Shared.Add_Virtual ("_get_length", Get_Length_Thunk'Unrestricted_Access);
         end if;
         if Get_Playback_Position /= null then
            Shared.Add_Virtual ("_get_playback_position", Get_Playback_Position_Thunk'Unrestricted_Access);
         end if;
         if Seek /= null then
            Shared.Add_Virtual ("_seek", Seek_Thunk'Unrestricted_Access);
         end if;
         if Set_Audio_Track /= null then
            Shared.Add_Virtual ("_set_audio_track", Set_Audio_Track_Thunk'Unrestricted_Access);
         end if;
         if Get_Texture /= null then
            Shared.Add_Virtual ("_get_texture", Get_Texture_Thunk'Unrestricted_Access);
         end if;
         if Update /= null then
            Shared.Add_Virtual ("_update", Update_Thunk'Unrestricted_Access);
         end if;
         if Get_Channels /= null then
            Shared.Add_Virtual ("_get_channels", Get_Channels_Thunk'Unrestricted_Access);
         end if;
         if Get_Mix_Rate /= null then
            Shared.Add_Virtual ("_get_mix_rate", Get_Mix_Rate_Thunk'Unrestricted_Access);
         end if;
         if Setup_Local_To_Scene /= null then
            Shared.Add_Virtual ("_setup_local_to_scene", Setup_Local_To_Scene_Thunk'Unrestricted_Access);
         end if;
         if Get_Rid /= null then
            Shared.Add_Virtual ("_get_rid", Get_Rid_Thunk'Unrestricted_Access);
         end if;
         if Reset_State /= null then
            Shared.Add_Virtual ("_reset_state", Reset_State_Thunk'Unrestricted_Access);
         end if;
         if Set_Path_Cache /= null then
            Shared.Add_Virtual ("_set_path_cache", Set_Path_Cache_Thunk'Unrestricted_Access);
         end if;
         Shared.Finish_Class;
      end Register;

   end Extension;

   procedure Register is
   begin
      Runtime.Register_Class ("VideoStreamPlayback", Godot.VideoStreamPlayback.VideoStreamPlayback'Tag, Make'Access,
        Counted => True);
   end Register;

begin
   Register;
end Godot.VideoStreamPlayback;
