--  GENERATED from extension_api.json by tools/generate.py. DO NOT EDIT.
--  Regenerate with: make generate

with Godot.AudioEffectInstance;
with Godot.Runtime;
with Godot.Virtuals;
with Interfaces;
with System;
with Godot.Virtuals.AudioEffect;
with Godot.Virtuals.Resource;

package body Godot.AudioEffectPitchShift is

   pragma Warnings (Off, "use clause for type*");
   use type Interfaces.Integer_64;
   use type Interfaces.Unsigned_8;
   pragma Warnings (On, "use clause for type*");

   function Make (Handle : System.Address; Counted : Boolean) return Godot.Wrapper'Class is
   begin
      return Result : Godot.AudioEffectPitchShift.AudioEffectPitchShift do
         Godot.Wrapper (Result).Handle := Handle;
         Godot.Wrapper (Result).Counted := Counted;
      end return;
   end Make;

   function Create return AudioEffectPitchShift'Class is
   begin
      return AudioEffectPitchShift'Class (Runtime.Construct_Object ("AudioEffectPitchShift",
        AudioEffectPitchShift'Tag));
   end Create;

   Set_Pitch_Scale_Bind : Runtime.Method_Cache;

   procedure Set_Pitch_Scale (Self : Godot.AudioEffectPitchShift.AudioEffectPitchShift; Rate : Float) is
      Rate_Argument : aliased constant Long_Float := Long_Float (Rate);
   begin
      Runtime.Call (Set_Pitch_Scale_Bind, "AudioEffectPitchShift", "set_pitch_scale", 373806689,
         Runtime.Not_Null (Godot.Handle (Self)), [Rate_Argument'Address], System.Null_Address);
   end Set_Pitch_Scale;

   Get_Pitch_Scale_Bind : Runtime.Method_Cache;

   function Get_Pitch_Scale (Self : Godot.AudioEffectPitchShift.AudioEffectPitchShift) return Float is
      Result : aliased Long_Float := 0.0;
   begin
      Runtime.Call (Get_Pitch_Scale_Bind, "AudioEffectPitchShift", "get_pitch_scale", 1740695150,
         Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, Result'Address);
      return Float (Result);
   end Get_Pitch_Scale;

   Set_Oversampling_Bind : Runtime.Method_Cache;

   procedure Set_Oversampling (Self : Godot.AudioEffectPitchShift.AudioEffectPitchShift; Amount : Integer) is
      Amount_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Amount);
   begin
      Runtime.Call (Set_Oversampling_Bind, "AudioEffectPitchShift", "set_oversampling", 1286410249,
         Runtime.Not_Null (Godot.Handle (Self)), [Amount_Argument'Address], System.Null_Address);
   end Set_Oversampling;

   Get_Oversampling_Bind : Runtime.Method_Cache;

   function Get_Oversampling (Self : Godot.AudioEffectPitchShift.AudioEffectPitchShift) return Integer is
      Result : aliased Interfaces.Integer_64 := 0;
   begin
      Runtime.Call (Get_Oversampling_Bind, "AudioEffectPitchShift", "get_oversampling", 3905245786,
         Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, Result'Address);
      return Integer (Result);
   end Get_Oversampling;

   Set_Fft_Size_Bind : Runtime.Method_Cache;

   procedure Set_Fft_Size
     (Self : Godot.AudioEffectPitchShift.AudioEffectPitchShift;
      Size : Godot.AudioEffectPitchShift.FFTSize) is
      Size_Argument : aliased constant Interfaces.Integer_64 := Godot.AudioEffectPitchShift.FFTSize'Enum_Rep (Size);
   begin
      Runtime.Call (Set_Fft_Size_Bind, "AudioEffectPitchShift", "set_fft_size", 2323518741,
         Runtime.Not_Null (Godot.Handle (Self)), [Size_Argument'Address], System.Null_Address);
   end Set_Fft_Size;

   Get_Fft_Size_Bind : Runtime.Method_Cache;

   function Get_Fft_Size
     (Self : Godot.AudioEffectPitchShift.AudioEffectPitchShift) return Godot.AudioEffectPitchShift.FFTSize is
      Result : aliased Interfaces.Integer_64 := 0;
   begin
      Runtime.Call (Get_Fft_Size_Bind, "AudioEffectPitchShift", "get_fft_size", 2361246789,
         Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, Result'Address);
      return Godot.AudioEffectPitchShift.FFTSize'Enum_Val (Result);
   end Get_Fft_Size;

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
      Runtime.Register_Class ("AudioEffectPitchShift", Godot.AudioEffectPitchShift.AudioEffectPitchShift'Tag,
        Make'Access, Counted => True);
   end Register;

begin
   Register;
end Godot.AudioEffectPitchShift;
