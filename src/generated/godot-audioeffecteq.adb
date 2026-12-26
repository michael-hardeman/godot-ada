--  GENERATED from extension_api.json by tools/generate.py. DO NOT EDIT.
--  Regenerate with: make generate

with Godot.AudioEffectInstance;
with Godot.Runtime;
with Godot.Virtuals;
with Interfaces;
with System;
with Godot.Virtuals.AudioEffect;
with Godot.Virtuals.Resource;

package body Godot.AudioEffectEQ is

   pragma Warnings (Off, "use clause for type*");
   use type Interfaces.Integer_64;
   use type Interfaces.Unsigned_8;
   pragma Warnings (On, "use clause for type*");

   function Make (Handle : System.Address; Counted : Boolean) return Godot.Wrapper'Class is
   begin
      return Result : Godot.AudioEffectEQ.AudioEffectEQ do
         Godot.Wrapper (Result).Handle := Handle;
         Godot.Wrapper (Result).Counted := Counted;
      end return;
   end Make;

   function Create return AudioEffectEQ'Class is
   begin
      return AudioEffectEQ'Class (Runtime.Construct_Object ("AudioEffectEQ", AudioEffectEQ'Tag));
   end Create;

   Set_Band_Gain_Db_Bind : Runtime.Method_Cache;

   procedure Set_Band_Gain_Db
     (Self      : Godot.AudioEffectEQ.AudioEffectEQ;
      Band_Idx  : Integer;
      Volume_Db : Float) is
      Band_Idx_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Band_Idx);
      Volume_Db_Argument : aliased constant Long_Float := Long_Float (Volume_Db);
   begin
      Runtime.Call (Set_Band_Gain_Db_Bind, "AudioEffectEQ", "set_band_gain_db", 1602489585,
         Runtime.Not_Null (Godot.Handle (Self)), [Band_Idx_Argument'Address, Volume_Db_Argument'Address],
         System.Null_Address);
   end Set_Band_Gain_Db;

   Get_Band_Gain_Db_Bind : Runtime.Method_Cache;

   function Get_Band_Gain_Db (Self : Godot.AudioEffectEQ.AudioEffectEQ; Band_Idx : Integer) return Float is
      Band_Idx_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Band_Idx);
      Result : aliased Long_Float := 0.0;
   begin
      Runtime.Call (Get_Band_Gain_Db_Bind, "AudioEffectEQ", "get_band_gain_db", 2339986948,
         Runtime.Not_Null (Godot.Handle (Self)), [Band_Idx_Argument'Address], Result'Address);
      return Float (Result);
   end Get_Band_Gain_Db;

   Get_Band_Count_Bind : Runtime.Method_Cache;

   function Get_Band_Count (Self : Godot.AudioEffectEQ.AudioEffectEQ) return Integer is
      Result : aliased Interfaces.Integer_64 := 0;
   begin
      Runtime.Call (Get_Band_Count_Bind, "AudioEffectEQ", "get_band_count", 3905245786,
         Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, Result'Address);
      return Integer (Result);
   end Get_Band_Count;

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
      Runtime.Register_Class ("AudioEffectEQ", Godot.AudioEffectEQ.AudioEffectEQ'Tag, Make'Access, Counted => True);
   end Register;

begin
   Register;
end Godot.AudioEffectEQ;
