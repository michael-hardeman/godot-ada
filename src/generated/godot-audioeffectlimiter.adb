--  GENERATED from extension_api.json by tools/generate.py. DO NOT EDIT.
--  Regenerate with: make generate

with Godot.AudioEffectInstance;
with Godot.Runtime;
with Godot.Virtuals;
with Interfaces;
with System;
with Godot.Virtuals.AudioEffect;
with Godot.Virtuals.Resource;

package body Godot.AudioEffectLimiter is

   pragma Warnings (Off, "use clause for type*");
   use type Interfaces.Integer_64;
   use type Interfaces.Unsigned_8;
   pragma Warnings (On, "use clause for type*");

   function Make (Handle : System.Address; Counted : Boolean) return Godot.Wrapper'Class is
   begin
      return Result : Godot.AudioEffectLimiter.AudioEffectLimiter do
         Godot.Wrapper (Result).Handle := Handle;
         Godot.Wrapper (Result).Counted := Counted;
      end return;
   end Make;

   function Create return AudioEffectLimiter'Class is
   begin
      return AudioEffectLimiter'Class (Runtime.Construct_Object ("AudioEffectLimiter", AudioEffectLimiter'Tag));
   end Create;

   Set_Ceiling_Db_Bind : Runtime.Method_Cache;

   procedure Set_Ceiling_Db (Self : Godot.AudioEffectLimiter.AudioEffectLimiter; Ceiling : Float) is
      Ceiling_Argument : aliased constant Long_Float := Long_Float (Ceiling);
   begin
      Runtime.Call (Set_Ceiling_Db_Bind, "AudioEffectLimiter", "set_ceiling_db", 373806689,
         Runtime.Not_Null (Godot.Handle (Self)), [Ceiling_Argument'Address], System.Null_Address);
   end Set_Ceiling_Db;

   Get_Ceiling_Db_Bind : Runtime.Method_Cache;

   function Get_Ceiling_Db (Self : Godot.AudioEffectLimiter.AudioEffectLimiter) return Float is
      Result : aliased Long_Float := 0.0;
   begin
      Runtime.Call (Get_Ceiling_Db_Bind, "AudioEffectLimiter", "get_ceiling_db", 1740695150,
         Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, Result'Address);
      return Float (Result);
   end Get_Ceiling_Db;

   Set_Threshold_Db_Bind : Runtime.Method_Cache;

   procedure Set_Threshold_Db (Self : Godot.AudioEffectLimiter.AudioEffectLimiter; Threshold : Float) is
      Threshold_Argument : aliased constant Long_Float := Long_Float (Threshold);
   begin
      Runtime.Call (Set_Threshold_Db_Bind, "AudioEffectLimiter", "set_threshold_db", 373806689,
         Runtime.Not_Null (Godot.Handle (Self)), [Threshold_Argument'Address], System.Null_Address);
   end Set_Threshold_Db;

   Get_Threshold_Db_Bind : Runtime.Method_Cache;

   function Get_Threshold_Db (Self : Godot.AudioEffectLimiter.AudioEffectLimiter) return Float is
      Result : aliased Long_Float := 0.0;
   begin
      Runtime.Call (Get_Threshold_Db_Bind, "AudioEffectLimiter", "get_threshold_db", 1740695150,
         Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, Result'Address);
      return Float (Result);
   end Get_Threshold_Db;

   Set_Soft_Clip_Db_Bind : Runtime.Method_Cache;

   procedure Set_Soft_Clip_Db (Self : Godot.AudioEffectLimiter.AudioEffectLimiter; Soft_Clip : Float) is
      Soft_Clip_Argument : aliased constant Long_Float := Long_Float (Soft_Clip);
   begin
      Runtime.Call (Set_Soft_Clip_Db_Bind, "AudioEffectLimiter", "set_soft_clip_db", 373806689,
         Runtime.Not_Null (Godot.Handle (Self)), [Soft_Clip_Argument'Address], System.Null_Address);
   end Set_Soft_Clip_Db;

   Get_Soft_Clip_Db_Bind : Runtime.Method_Cache;

   function Get_Soft_Clip_Db (Self : Godot.AudioEffectLimiter.AudioEffectLimiter) return Float is
      Result : aliased Long_Float := 0.0;
   begin
      Runtime.Call (Get_Soft_Clip_Db_Bind, "AudioEffectLimiter", "get_soft_clip_db", 1740695150,
         Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, Result'Address);
      return Float (Result);
   end Get_Soft_Clip_Db;

   Set_Soft_Clip_Ratio_Bind : Runtime.Method_Cache;

   procedure Set_Soft_Clip_Ratio (Self : Godot.AudioEffectLimiter.AudioEffectLimiter; Soft_Clip : Float) is
      Soft_Clip_Argument : aliased constant Long_Float := Long_Float (Soft_Clip);
   begin
      Runtime.Call (Set_Soft_Clip_Ratio_Bind, "AudioEffectLimiter", "set_soft_clip_ratio", 373806689,
         Runtime.Not_Null (Godot.Handle (Self)), [Soft_Clip_Argument'Address], System.Null_Address);
   end Set_Soft_Clip_Ratio;

   Get_Soft_Clip_Ratio_Bind : Runtime.Method_Cache;

   function Get_Soft_Clip_Ratio (Self : Godot.AudioEffectLimiter.AudioEffectLimiter) return Float is
      Result : aliased Long_Float := 0.0;
   begin
      Runtime.Call (Get_Soft_Clip_Ratio_Bind, "AudioEffectLimiter", "get_soft_clip_ratio", 1740695150,
         Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, Result'Address);
      return Float (Result);
   end Get_Soft_Clip_Ratio;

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
      Runtime.Register_Class ("AudioEffectLimiter", Godot.AudioEffectLimiter.AudioEffectLimiter'Tag, Make'Access,
        Counted => True);
   end Register;

begin
   Register;
end Godot.AudioEffectLimiter;
