--  GENERATED from extension_api.json by tools/generate.py. DO NOT EDIT.
--  Regenerate with: make generate

with Godot.AudioEffectInstance;
with Godot.Runtime;
with Godot.Virtuals;
with Interfaces;
with System;
with Godot.Virtuals.AudioEffect;
with Godot.Virtuals.Resource;

package body Godot.AudioEffectPhaser is

   pragma Warnings (Off, "use clause for type*");
   use type Interfaces.Integer_64;
   use type Interfaces.Unsigned_8;
   pragma Warnings (On, "use clause for type*");

   function Make (Handle : System.Address; Counted : Boolean) return Godot.Wrapper'Class is
   begin
      return Result : Godot.AudioEffectPhaser.AudioEffectPhaser do
         Godot.Wrapper (Result).Handle := Handle;
         Godot.Wrapper (Result).Counted := Counted;
      end return;
   end Make;

   function Create return AudioEffectPhaser'Class is
   begin
      return AudioEffectPhaser'Class (Runtime.Construct_Object ("AudioEffectPhaser", AudioEffectPhaser'Tag));
   end Create;

   Set_Range_Min_Hz_Bind : Runtime.Method_Cache;

   procedure Set_Range_Min_Hz (Self : Godot.AudioEffectPhaser.AudioEffectPhaser; Hz : Float) is
      Hz_Argument : aliased constant Long_Float := Long_Float (Hz);
   begin
      Runtime.Call (Set_Range_Min_Hz_Bind, "AudioEffectPhaser", "set_range_min_hz", 373806689,
         Runtime.Not_Null (Godot.Handle (Self)), [Hz_Argument'Address], System.Null_Address);
   end Set_Range_Min_Hz;

   Get_Range_Min_Hz_Bind : Runtime.Method_Cache;

   function Get_Range_Min_Hz (Self : Godot.AudioEffectPhaser.AudioEffectPhaser) return Float is
      Result : aliased Long_Float := 0.0;
   begin
      Runtime.Call (Get_Range_Min_Hz_Bind, "AudioEffectPhaser", "get_range_min_hz", 1740695150,
         Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, Result'Address);
      return Float (Result);
   end Get_Range_Min_Hz;

   Set_Range_Max_Hz_Bind : Runtime.Method_Cache;

   procedure Set_Range_Max_Hz (Self : Godot.AudioEffectPhaser.AudioEffectPhaser; Hz : Float) is
      Hz_Argument : aliased constant Long_Float := Long_Float (Hz);
   begin
      Runtime.Call (Set_Range_Max_Hz_Bind, "AudioEffectPhaser", "set_range_max_hz", 373806689,
         Runtime.Not_Null (Godot.Handle (Self)), [Hz_Argument'Address], System.Null_Address);
   end Set_Range_Max_Hz;

   Get_Range_Max_Hz_Bind : Runtime.Method_Cache;

   function Get_Range_Max_Hz (Self : Godot.AudioEffectPhaser.AudioEffectPhaser) return Float is
      Result : aliased Long_Float := 0.0;
   begin
      Runtime.Call (Get_Range_Max_Hz_Bind, "AudioEffectPhaser", "get_range_max_hz", 1740695150,
         Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, Result'Address);
      return Float (Result);
   end Get_Range_Max_Hz;

   Set_Rate_Hz_Bind : Runtime.Method_Cache;

   procedure Set_Rate_Hz (Self : Godot.AudioEffectPhaser.AudioEffectPhaser; Hz : Float) is
      Hz_Argument : aliased constant Long_Float := Long_Float (Hz);
   begin
      Runtime.Call (Set_Rate_Hz_Bind, "AudioEffectPhaser", "set_rate_hz", 373806689,
         Runtime.Not_Null (Godot.Handle (Self)), [Hz_Argument'Address], System.Null_Address);
   end Set_Rate_Hz;

   Get_Rate_Hz_Bind : Runtime.Method_Cache;

   function Get_Rate_Hz (Self : Godot.AudioEffectPhaser.AudioEffectPhaser) return Float is
      Result : aliased Long_Float := 0.0;
   begin
      Runtime.Call (Get_Rate_Hz_Bind, "AudioEffectPhaser", "get_rate_hz", 1740695150,
         Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, Result'Address);
      return Float (Result);
   end Get_Rate_Hz;

   Set_Feedback_Bind : Runtime.Method_Cache;

   procedure Set_Feedback (Self : Godot.AudioEffectPhaser.AudioEffectPhaser; Fbk : Float) is
      Fbk_Argument : aliased constant Long_Float := Long_Float (Fbk);
   begin
      Runtime.Call (Set_Feedback_Bind, "AudioEffectPhaser", "set_feedback", 373806689,
         Runtime.Not_Null (Godot.Handle (Self)), [Fbk_Argument'Address], System.Null_Address);
   end Set_Feedback;

   Get_Feedback_Bind : Runtime.Method_Cache;

   function Get_Feedback (Self : Godot.AudioEffectPhaser.AudioEffectPhaser) return Float is
      Result : aliased Long_Float := 0.0;
   begin
      Runtime.Call (Get_Feedback_Bind, "AudioEffectPhaser", "get_feedback", 1740695150,
         Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, Result'Address);
      return Float (Result);
   end Get_Feedback;

   Set_Depth_Bind : Runtime.Method_Cache;

   procedure Set_Depth (Self : Godot.AudioEffectPhaser.AudioEffectPhaser; Depth : Float) is
      Depth_Argument : aliased constant Long_Float := Long_Float (Depth);
   begin
      Runtime.Call (Set_Depth_Bind, "AudioEffectPhaser", "set_depth", 373806689,
         Runtime.Not_Null (Godot.Handle (Self)), [Depth_Argument'Address], System.Null_Address);
   end Set_Depth;

   Get_Depth_Bind : Runtime.Method_Cache;

   function Get_Depth (Self : Godot.AudioEffectPhaser.AudioEffectPhaser) return Float is
      Result : aliased Long_Float := 0.0;
   begin
      Runtime.Call (Get_Depth_Bind, "AudioEffectPhaser", "get_depth", 1740695150,
         Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, Result'Address);
      return Float (Result);
   end Get_Depth;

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
      Runtime.Register_Class ("AudioEffectPhaser", Godot.AudioEffectPhaser.AudioEffectPhaser'Tag, Make'Access,
        Counted => True);
   end Register;

begin
   Register;
end Godot.AudioEffectPhaser;
