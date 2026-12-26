--  GENERATED from extension_api.json by tools/generate.py. DO NOT EDIT.
--  Regenerate with: make generate

with Godot.AudioSample;
with Godot.AudioStreamPlayback;
with Godot.Runtime;
with Godot.Virtuals;
with Interfaces;
with System;
with Godot.Virtuals.AudioStream;
with Godot.Virtuals.Resource;

package body Godot.AudioStream is

   pragma Warnings (Off, "use clause for type*");
   use type Interfaces.Integer_64;
   use type Interfaces.Unsigned_8;
   pragma Warnings (On, "use clause for type*");

   function Make (Handle : System.Address; Counted : Boolean) return Godot.Wrapper'Class is
   begin
      return Result : Godot.AudioStream.AudioStream do
         Godot.Wrapper (Result).Handle := Handle;
         Godot.Wrapper (Result).Counted := Counted;
      end return;
   end Make;

   function Create return AudioStream'Class is
   begin
      return AudioStream'Class (Runtime.Construct_Object ("AudioStream", AudioStream'Tag));
   end Create;

   Get_Length_Bind : Runtime.Method_Cache;

   function Get_Length (Self : Godot.AudioStream.AudioStream) return Long_Float is
      Result : aliased Long_Float := 0.0;
   begin
      Runtime.Call (Get_Length_Bind, "AudioStream", "get_length", 1740695150, Runtime.Not_Null (Godot.Handle (Self)),
         Runtime.NO_ARGUMENTS, Result'Address);
      return Result;
   end Get_Length;

   Is_Monophonic_Bind : Runtime.Method_Cache;

   function Is_Monophonic (Self : Godot.AudioStream.AudioStream) return Boolean is
      Result : aliased Interfaces.Unsigned_8 := 0;
   begin
      Runtime.Call (Is_Monophonic_Bind, "AudioStream", "is_monophonic", 36873697,
         Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, Result'Address);
      return Result /= 0;
   end Is_Monophonic;

   Instantiate_Playback_Bind : Runtime.Method_Cache;

   function Instantiate_Playback
     (Self : Godot.AudioStream.AudioStream) return Godot.AudioStreamPlayback.AudioStreamPlayback'Class is
      Result : aliased System.Address := System.Null_Address;
   begin
      Runtime.Call (Instantiate_Playback_Bind, "AudioStream", "instantiate_playback", 210135309,
         Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, Result'Address);
      return Godot.AudioStreamPlayback.AudioStreamPlayback'Class (Runtime.Wrap (Result,
         Godot.AudioStreamPlayback.AudioStreamPlayback'Tag, Owned => True));
   end Instantiate_Playback;

   Can_Be_Sampled_Bind : Runtime.Method_Cache;

   function Can_Be_Sampled (Self : Godot.AudioStream.AudioStream) return Boolean is
      Result : aliased Interfaces.Unsigned_8 := 0;
   begin
      Runtime.Call (Can_Be_Sampled_Bind, "AudioStream", "can_be_sampled", 36873697,
         Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, Result'Address);
      return Result /= 0;
   end Can_Be_Sampled;

   Generate_Sample_Bind : Runtime.Method_Cache;

   function Generate_Sample (Self : Godot.AudioStream.AudioStream) return Godot.AudioSample.AudioSample'Class is
      Result : aliased System.Address := System.Null_Address;
   begin
      Runtime.Call (Generate_Sample_Bind, "AudioStream", "generate_sample", 2646048999,
         Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, Result'Address);
      return Godot.AudioSample.AudioSample'Class (Runtime.Wrap (Result, Godot.AudioSample.AudioSample'Tag,
         Owned => True));
   end Generate_Sample;

   Is_Meta_Stream_Bind : Runtime.Method_Cache;

   function Is_Meta_Stream (Self : Godot.AudioStream.AudioStream) return Boolean is
      Result : aliased Interfaces.Unsigned_8 := 0;
   begin
      Runtime.Call (Is_Meta_Stream_Bind, "AudioStream", "is_meta_stream", 36873697,
         Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, Result'Address);
      return Result /= 0;
   end Is_Meta_Stream;

   package body Extension is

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
         Shared.Start_Class;
         if Instantiate_Playback /= null then
            Shared.Add_Virtual ("_instantiate_playback", Instantiate_Playback_Thunk'Unrestricted_Access);
         end if;
         if Get_Stream_Name /= null then
            Shared.Add_Virtual ("_get_stream_name", Get_Stream_Name_Thunk'Unrestricted_Access);
         end if;
         if Get_Length /= null then
            Shared.Add_Virtual ("_get_length", Get_Length_Thunk'Unrestricted_Access);
         end if;
         if Is_Monophonic /= null then
            Shared.Add_Virtual ("_is_monophonic", Is_Monophonic_Thunk'Unrestricted_Access);
         end if;
         if Get_Bpm /= null then
            Shared.Add_Virtual ("_get_bpm", Get_Bpm_Thunk'Unrestricted_Access);
         end if;
         if Get_Beat_Count /= null then
            Shared.Add_Virtual ("_get_beat_count", Get_Beat_Count_Thunk'Unrestricted_Access);
         end if;
         if Get_Tags /= null then
            Shared.Add_Virtual ("_get_tags", Get_Tags_Thunk'Unrestricted_Access);
         end if;
         if Get_Parameter_List /= null then
            Shared.Add_Virtual ("_get_parameter_list", Get_Parameter_List_Thunk'Unrestricted_Access);
         end if;
         if Has_Loop /= null then
            Shared.Add_Virtual ("_has_loop", Has_Loop_Thunk'Unrestricted_Access);
         end if;
         if Get_Bar_Beats /= null then
            Shared.Add_Virtual ("_get_bar_beats", Get_Bar_Beats_Thunk'Unrestricted_Access);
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
      Runtime.Register_Class ("AudioStream", Godot.AudioStream.AudioStream'Tag, Make'Access, Counted => True);
   end Register;

begin
   Register;
end Godot.AudioStream;
