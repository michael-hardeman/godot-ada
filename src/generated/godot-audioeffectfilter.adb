--  GENERATED from extension_api.json by tools/generate.py. DO NOT EDIT.
--  Regenerate with: make generate

with Godot.AudioEffectInstance;
with Godot.Runtime;
with Godot.Virtuals;
with Interfaces;
with System;
with Godot.Virtuals.AudioEffect;
with Godot.Virtuals.Resource;

package body Godot.AudioEffectFilter is

   pragma Warnings (Off, "use clause for type*");
   use type Interfaces.Integer_64;
   use type Interfaces.Unsigned_8;
   pragma Warnings (On, "use clause for type*");

   function Make (Handle : System.Address; Counted : Boolean) return Godot.Wrapper'Class is
   begin
      return Result : Godot.AudioEffectFilter.AudioEffectFilter do
         Godot.Wrapper (Result).Handle := Handle;
         Godot.Wrapper (Result).Counted := Counted;
      end return;
   end Make;

   function Create return AudioEffectFilter'Class is
   begin
      return AudioEffectFilter'Class (Runtime.Construct_Object ("AudioEffectFilter", AudioEffectFilter'Tag));
   end Create;

   Set_Cutoff_Bind : Runtime.Method_Cache;

   procedure Set_Cutoff (Self : Godot.AudioEffectFilter.AudioEffectFilter; Freq : Float) is
      Freq_Argument : aliased constant Long_Float := Long_Float (Freq);
   begin
      Runtime.Call (Set_Cutoff_Bind, "AudioEffectFilter", "set_cutoff", 373806689,
         Runtime.Not_Null (Godot.Handle (Self)), [Freq_Argument'Address], System.Null_Address);
   end Set_Cutoff;

   Get_Cutoff_Bind : Runtime.Method_Cache;

   function Get_Cutoff (Self : Godot.AudioEffectFilter.AudioEffectFilter) return Float is
      Result : aliased Long_Float := 0.0;
   begin
      Runtime.Call (Get_Cutoff_Bind, "AudioEffectFilter", "get_cutoff", 1740695150,
         Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, Result'Address);
      return Float (Result);
   end Get_Cutoff;

   Set_Resonance_Bind : Runtime.Method_Cache;

   procedure Set_Resonance (Self : Godot.AudioEffectFilter.AudioEffectFilter; Amount : Float) is
      Amount_Argument : aliased constant Long_Float := Long_Float (Amount);
   begin
      Runtime.Call (Set_Resonance_Bind, "AudioEffectFilter", "set_resonance", 373806689,
         Runtime.Not_Null (Godot.Handle (Self)), [Amount_Argument'Address], System.Null_Address);
   end Set_Resonance;

   Get_Resonance_Bind : Runtime.Method_Cache;

   function Get_Resonance (Self : Godot.AudioEffectFilter.AudioEffectFilter) return Float is
      Result : aliased Long_Float := 0.0;
   begin
      Runtime.Call (Get_Resonance_Bind, "AudioEffectFilter", "get_resonance", 1740695150,
         Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, Result'Address);
      return Float (Result);
   end Get_Resonance;

   Set_Gain_Bind : Runtime.Method_Cache;

   procedure Set_Gain (Self : Godot.AudioEffectFilter.AudioEffectFilter; Amount : Float) is
      Amount_Argument : aliased constant Long_Float := Long_Float (Amount);
   begin
      Runtime.Call (Set_Gain_Bind, "AudioEffectFilter", "set_gain", 373806689, Runtime.Not_Null (Godot.Handle (Self)),
         [Amount_Argument'Address], System.Null_Address);
   end Set_Gain;

   Get_Gain_Bind : Runtime.Method_Cache;

   function Get_Gain (Self : Godot.AudioEffectFilter.AudioEffectFilter) return Float is
      Result : aliased Long_Float := 0.0;
   begin
      Runtime.Call (Get_Gain_Bind, "AudioEffectFilter", "get_gain", 1740695150,
         Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, Result'Address);
      return Float (Result);
   end Get_Gain;

   Set_Db_Bind : Runtime.Method_Cache;

   procedure Set_Db (Self : Godot.AudioEffectFilter.AudioEffectFilter; Amount : Godot.AudioEffectFilter.FilterDB) is
      Amount_Argument : aliased constant Interfaces.Integer_64 := Godot.AudioEffectFilter.FilterDB'Enum_Rep (Amount);
   begin
      Runtime.Call (Set_Db_Bind, "AudioEffectFilter", "set_db", 771740901, Runtime.Not_Null (Godot.Handle (Self)),
         [Amount_Argument'Address], System.Null_Address);
   end Set_Db;

   Get_Db_Bind : Runtime.Method_Cache;

   function Get_Db (Self : Godot.AudioEffectFilter.AudioEffectFilter) return Godot.AudioEffectFilter.FilterDB is
      Result : aliased Interfaces.Integer_64 := 0;
   begin
      Runtime.Call (Get_Db_Bind, "AudioEffectFilter", "get_db", 3981721890, Runtime.Not_Null (Godot.Handle (Self)),
         Runtime.NO_ARGUMENTS, Result'Address);
      return Godot.AudioEffectFilter.FilterDB'Enum_Val (Result);
   end Get_Db;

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
      Runtime.Register_Class ("AudioEffectFilter", Godot.AudioEffectFilter.AudioEffectFilter'Tag, Make'Access,
        Counted => True);
   end Register;

begin
   Register;
end Godot.AudioEffectFilter;
