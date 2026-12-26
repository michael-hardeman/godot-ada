--  GENERATED from extension_api.json by tools/generate.py. DO NOT EDIT.
--  Regenerate with: make generate

with Godot.AudioEffectInstance;
with Godot.Runtime;
with Godot.Virtuals;
with Interfaces;
with System;
with Godot.Virtuals.AudioEffect;
with Godot.Virtuals.Resource;

package body Godot.AudioEffectReverb is

   pragma Warnings (Off, "use clause for type*");
   use type Interfaces.Integer_64;
   use type Interfaces.Unsigned_8;
   pragma Warnings (On, "use clause for type*");

   function Make (Handle : System.Address; Counted : Boolean) return Godot.Wrapper'Class is
   begin
      return Result : Godot.AudioEffectReverb.AudioEffectReverb do
         Godot.Wrapper (Result).Handle := Handle;
         Godot.Wrapper (Result).Counted := Counted;
      end return;
   end Make;

   function Create return AudioEffectReverb'Class is
   begin
      return AudioEffectReverb'Class (Runtime.Construct_Object ("AudioEffectReverb", AudioEffectReverb'Tag));
   end Create;

   Set_Predelay_Msec_Bind : Runtime.Method_Cache;

   procedure Set_Predelay_Msec (Self : Godot.AudioEffectReverb.AudioEffectReverb; Msec : Float) is
      Msec_Argument : aliased constant Long_Float := Long_Float (Msec);
   begin
      Runtime.Call (Set_Predelay_Msec_Bind, "AudioEffectReverb", "set_predelay_msec", 373806689,
         Runtime.Not_Null (Godot.Handle (Self)), [Msec_Argument'Address], System.Null_Address);
   end Set_Predelay_Msec;

   Get_Predelay_Msec_Bind : Runtime.Method_Cache;

   function Get_Predelay_Msec (Self : Godot.AudioEffectReverb.AudioEffectReverb) return Float is
      Result : aliased Long_Float := 0.0;
   begin
      Runtime.Call (Get_Predelay_Msec_Bind, "AudioEffectReverb", "get_predelay_msec", 1740695150,
         Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, Result'Address);
      return Float (Result);
   end Get_Predelay_Msec;

   Set_Predelay_Feedback_Bind : Runtime.Method_Cache;

   procedure Set_Predelay_Feedback (Self : Godot.AudioEffectReverb.AudioEffectReverb; Feedback : Float) is
      Feedback_Argument : aliased constant Long_Float := Long_Float (Feedback);
   begin
      Runtime.Call (Set_Predelay_Feedback_Bind, "AudioEffectReverb", "set_predelay_feedback", 373806689,
         Runtime.Not_Null (Godot.Handle (Self)), [Feedback_Argument'Address], System.Null_Address);
   end Set_Predelay_Feedback;

   Get_Predelay_Feedback_Bind : Runtime.Method_Cache;

   function Get_Predelay_Feedback (Self : Godot.AudioEffectReverb.AudioEffectReverb) return Float is
      Result : aliased Long_Float := 0.0;
   begin
      Runtime.Call (Get_Predelay_Feedback_Bind, "AudioEffectReverb", "get_predelay_feedback", 1740695150,
         Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, Result'Address);
      return Float (Result);
   end Get_Predelay_Feedback;

   Set_Room_Size_Bind : Runtime.Method_Cache;

   procedure Set_Room_Size (Self : Godot.AudioEffectReverb.AudioEffectReverb; Size : Float) is
      Size_Argument : aliased constant Long_Float := Long_Float (Size);
   begin
      Runtime.Call (Set_Room_Size_Bind, "AudioEffectReverb", "set_room_size", 373806689,
         Runtime.Not_Null (Godot.Handle (Self)), [Size_Argument'Address], System.Null_Address);
   end Set_Room_Size;

   Get_Room_Size_Bind : Runtime.Method_Cache;

   function Get_Room_Size (Self : Godot.AudioEffectReverb.AudioEffectReverb) return Float is
      Result : aliased Long_Float := 0.0;
   begin
      Runtime.Call (Get_Room_Size_Bind, "AudioEffectReverb", "get_room_size", 1740695150,
         Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, Result'Address);
      return Float (Result);
   end Get_Room_Size;

   Set_Damping_Bind : Runtime.Method_Cache;

   procedure Set_Damping (Self : Godot.AudioEffectReverb.AudioEffectReverb; Amount : Float) is
      Amount_Argument : aliased constant Long_Float := Long_Float (Amount);
   begin
      Runtime.Call (Set_Damping_Bind, "AudioEffectReverb", "set_damping", 373806689,
         Runtime.Not_Null (Godot.Handle (Self)), [Amount_Argument'Address], System.Null_Address);
   end Set_Damping;

   Get_Damping_Bind : Runtime.Method_Cache;

   function Get_Damping (Self : Godot.AudioEffectReverb.AudioEffectReverb) return Float is
      Result : aliased Long_Float := 0.0;
   begin
      Runtime.Call (Get_Damping_Bind, "AudioEffectReverb", "get_damping", 1740695150,
         Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, Result'Address);
      return Float (Result);
   end Get_Damping;

   Set_Spread_Bind : Runtime.Method_Cache;

   procedure Set_Spread (Self : Godot.AudioEffectReverb.AudioEffectReverb; Amount : Float) is
      Amount_Argument : aliased constant Long_Float := Long_Float (Amount);
   begin
      Runtime.Call (Set_Spread_Bind, "AudioEffectReverb", "set_spread", 373806689,
         Runtime.Not_Null (Godot.Handle (Self)), [Amount_Argument'Address], System.Null_Address);
   end Set_Spread;

   Get_Spread_Bind : Runtime.Method_Cache;

   function Get_Spread (Self : Godot.AudioEffectReverb.AudioEffectReverb) return Float is
      Result : aliased Long_Float := 0.0;
   begin
      Runtime.Call (Get_Spread_Bind, "AudioEffectReverb", "get_spread", 1740695150,
         Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, Result'Address);
      return Float (Result);
   end Get_Spread;

   Set_Dry_Bind : Runtime.Method_Cache;

   procedure Set_Dry (Self : Godot.AudioEffectReverb.AudioEffectReverb; Amount : Float) is
      Amount_Argument : aliased constant Long_Float := Long_Float (Amount);
   begin
      Runtime.Call (Set_Dry_Bind, "AudioEffectReverb", "set_dry", 373806689, Runtime.Not_Null (Godot.Handle (Self)),
         [Amount_Argument'Address], System.Null_Address);
   end Set_Dry;

   Get_Dry_Bind : Runtime.Method_Cache;

   function Get_Dry (Self : Godot.AudioEffectReverb.AudioEffectReverb) return Float is
      Result : aliased Long_Float := 0.0;
   begin
      Runtime.Call (Get_Dry_Bind, "AudioEffectReverb", "get_dry", 1740695150, Runtime.Not_Null (Godot.Handle (Self)),
         Runtime.NO_ARGUMENTS, Result'Address);
      return Float (Result);
   end Get_Dry;

   Set_Wet_Bind : Runtime.Method_Cache;

   procedure Set_Wet (Self : Godot.AudioEffectReverb.AudioEffectReverb; Amount : Float) is
      Amount_Argument : aliased constant Long_Float := Long_Float (Amount);
   begin
      Runtime.Call (Set_Wet_Bind, "AudioEffectReverb", "set_wet", 373806689, Runtime.Not_Null (Godot.Handle (Self)),
         [Amount_Argument'Address], System.Null_Address);
   end Set_Wet;

   Get_Wet_Bind : Runtime.Method_Cache;

   function Get_Wet (Self : Godot.AudioEffectReverb.AudioEffectReverb) return Float is
      Result : aliased Long_Float := 0.0;
   begin
      Runtime.Call (Get_Wet_Bind, "AudioEffectReverb", "get_wet", 1740695150, Runtime.Not_Null (Godot.Handle (Self)),
         Runtime.NO_ARGUMENTS, Result'Address);
      return Float (Result);
   end Get_Wet;

   Set_Hpf_Bind : Runtime.Method_Cache;

   procedure Set_Hpf (Self : Godot.AudioEffectReverb.AudioEffectReverb; Amount : Float) is
      Amount_Argument : aliased constant Long_Float := Long_Float (Amount);
   begin
      Runtime.Call (Set_Hpf_Bind, "AudioEffectReverb", "set_hpf", 373806689, Runtime.Not_Null (Godot.Handle (Self)),
         [Amount_Argument'Address], System.Null_Address);
   end Set_Hpf;

   Get_Hpf_Bind : Runtime.Method_Cache;

   function Get_Hpf (Self : Godot.AudioEffectReverb.AudioEffectReverb) return Float is
      Result : aliased Long_Float := 0.0;
   begin
      Runtime.Call (Get_Hpf_Bind, "AudioEffectReverb", "get_hpf", 1740695150, Runtime.Not_Null (Godot.Handle (Self)),
         Runtime.NO_ARGUMENTS, Result'Address);
      return Float (Result);
   end Get_Hpf;

   package body Extension is

      pragma Warnings (Off, "*is not modified, could be declared constant");
      Instantiate_Callback :
        access function
          (Self : in out Extended)
          return Godot.AudioEffectInstance.AudioEffectInstance'Class := Instantiate;
      procedure Instantiate_Thunk
        is new Godot.Virtuals.AudioEffect.Instantiate
          (Extended, Instantiate_Callback);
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
         if Instantiate /= null then
            Shared.Add_Virtual ("_instantiate", Instantiate_Thunk'Unrestricted_Access);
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
      Runtime.Register_Class ("AudioEffectReverb", Godot.AudioEffectReverb.AudioEffectReverb'Tag, Make'Access,
        Counted => True);
   end Register;

begin
   Register;
end Godot.AudioEffectReverb;
