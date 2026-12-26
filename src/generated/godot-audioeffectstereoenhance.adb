--  GENERATED from extension_api.json by tools/generate.py. DO NOT EDIT.
--  Regenerate with: make generate

with Godot.AudioEffectInstance;
with Godot.Runtime;
with Godot.Virtuals;
with Interfaces;
with System;
with Godot.Virtuals.AudioEffect;
with Godot.Virtuals.Resource;

package body Godot.AudioEffectStereoEnhance is

   pragma Warnings (Off, "use clause for type*");
   use type Interfaces.Integer_64;
   use type Interfaces.Unsigned_8;
   pragma Warnings (On, "use clause for type*");

   function Make (Handle : System.Address; Counted : Boolean) return Godot.Wrapper'Class is
   begin
      return Result : Godot.AudioEffectStereoEnhance.AudioEffectStereoEnhance do
         Godot.Wrapper (Result).Handle := Handle;
         Godot.Wrapper (Result).Counted := Counted;
      end return;
   end Make;

   function Create return AudioEffectStereoEnhance'Class is
   begin
      return AudioEffectStereoEnhance'Class (Runtime.Construct_Object ("AudioEffectStereoEnhance",
        AudioEffectStereoEnhance'Tag));
   end Create;

   Set_Pan_Pullout_Bind : Runtime.Method_Cache;

   procedure Set_Pan_Pullout (Self : Godot.AudioEffectStereoEnhance.AudioEffectStereoEnhance; Amount : Float) is
      Amount_Argument : aliased constant Long_Float := Long_Float (Amount);
   begin
      Runtime.Call (Set_Pan_Pullout_Bind, "AudioEffectStereoEnhance", "set_pan_pullout", 373806689,
         Runtime.Not_Null (Godot.Handle (Self)), [Amount_Argument'Address], System.Null_Address);
   end Set_Pan_Pullout;

   Get_Pan_Pullout_Bind : Runtime.Method_Cache;

   function Get_Pan_Pullout (Self : Godot.AudioEffectStereoEnhance.AudioEffectStereoEnhance) return Float is
      Result : aliased Long_Float := 0.0;
   begin
      Runtime.Call (Get_Pan_Pullout_Bind, "AudioEffectStereoEnhance", "get_pan_pullout", 1740695150,
         Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, Result'Address);
      return Float (Result);
   end Get_Pan_Pullout;

   Set_Time_Pullout_Bind : Runtime.Method_Cache;

   procedure Set_Time_Pullout (Self : Godot.AudioEffectStereoEnhance.AudioEffectStereoEnhance; Amount : Float) is
      Amount_Argument : aliased constant Long_Float := Long_Float (Amount);
   begin
      Runtime.Call (Set_Time_Pullout_Bind, "AudioEffectStereoEnhance", "set_time_pullout", 373806689,
         Runtime.Not_Null (Godot.Handle (Self)), [Amount_Argument'Address], System.Null_Address);
   end Set_Time_Pullout;

   Get_Time_Pullout_Bind : Runtime.Method_Cache;

   function Get_Time_Pullout (Self : Godot.AudioEffectStereoEnhance.AudioEffectStereoEnhance) return Float is
      Result : aliased Long_Float := 0.0;
   begin
      Runtime.Call (Get_Time_Pullout_Bind, "AudioEffectStereoEnhance", "get_time_pullout", 1740695150,
         Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, Result'Address);
      return Float (Result);
   end Get_Time_Pullout;

   Set_Surround_Bind : Runtime.Method_Cache;

   procedure Set_Surround (Self : Godot.AudioEffectStereoEnhance.AudioEffectStereoEnhance; Amount : Float) is
      Amount_Argument : aliased constant Long_Float := Long_Float (Amount);
   begin
      Runtime.Call (Set_Surround_Bind, "AudioEffectStereoEnhance", "set_surround", 373806689,
         Runtime.Not_Null (Godot.Handle (Self)), [Amount_Argument'Address], System.Null_Address);
   end Set_Surround;

   Get_Surround_Bind : Runtime.Method_Cache;

   function Get_Surround (Self : Godot.AudioEffectStereoEnhance.AudioEffectStereoEnhance) return Float is
      Result : aliased Long_Float := 0.0;
   begin
      Runtime.Call (Get_Surround_Bind, "AudioEffectStereoEnhance", "get_surround", 1740695150,
         Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, Result'Address);
      return Float (Result);
   end Get_Surround;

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
      Runtime.Register_Class ("AudioEffectStereoEnhance", Godot.AudioEffectStereoEnhance.AudioEffectStereoEnhance'Tag,
        Make'Access, Counted => True);
   end Register;

begin
   Register;
end Godot.AudioEffectStereoEnhance;
