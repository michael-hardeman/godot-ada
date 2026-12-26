--  GENERATED from extension_api.json by tools/generate.py. DO NOT EDIT.
--  Regenerate with: make generate

with Godot.AudioEffectInstance;
with Godot.Runtime;
with Godot.Virtuals;
with Interfaces;
with System;
with Ada.Unchecked_Deallocation;
with System.Address_To_Access_Conversions;
with Godot.Registry;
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
      return AudioEffectEQ'Class (Runtime.Construct_Object ("AudioEffectEQ", AudioEffectEQ'Tag, Counted => True));
   end Create;

   Set_Band_Gain_Db_Bind : Runtime.Method_Cache;

   procedure Set_Band_Gain_Db
     (Self      : Godot.AudioEffectEQ.AudioEffectEQ;
      Band_Idx  : Integer;
      Volume_Db : Float) is
      Band_Idx_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Band_Idx);
      Volume_Db_Argument : aliased constant Long_Float := Long_Float (Volume_Db);
   begin
      Runtime.Call (Set_Band_Gain_Db_Bind, "AudioEffectEQ", "set_band_gain_db", 1602489585, Godot.Handle (Self),
         [Band_Idx_Argument'Address, Volume_Db_Argument'Address], System.Null_Address);
   end Set_Band_Gain_Db;

   Get_Band_Gain_Db_Bind : Runtime.Method_Cache;

   function Get_Band_Gain_Db (Self : Godot.AudioEffectEQ.AudioEffectEQ; Band_Idx : Integer) return Float is
      Band_Idx_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Band_Idx);
      Result : aliased Long_Float := 0.0;
   begin
      Runtime.Call (Get_Band_Gain_Db_Bind, "AudioEffectEQ", "get_band_gain_db", 2339986948, Godot.Handle (Self),
         [Band_Idx_Argument'Address], Result'Address);
      return Float (Result);
   end Get_Band_Gain_Db;

   Get_Band_Count_Bind : Runtime.Method_Cache;

   function Get_Band_Count (Self : Godot.AudioEffectEQ.AudioEffectEQ) return Integer is
      Result : aliased Interfaces.Integer_64 := 0;
   begin
      Runtime.Call (Get_Band_Count_Bind, "AudioEffectEQ", "get_band_count", 3905245786, Godot.Handle (Self),
         Runtime.NO_ARGUMENTS, Result'Address);
      return Integer (Result);
   end Get_Band_Count;

   package body Extension is

      package Conversions is new System.Address_To_Access_Conversions (Extended);
      procedure Deallocate is new Ada.Unchecked_Deallocation (Extended, Conversions.Object_Pointer);

      Class : Registry.Class_Access;

      function New_Instance (Object : System.Address) return System.Address is
         Instance : constant Conversions.Object_Pointer := new Extended;
      begin
         Godot.Wrapper (Instance.all).Handle := Object;
         return Conversions.To_Address (Instance);
      end New_Instance;

      procedure Free_Instance (Instance : System.Address) is
         Pointer : Conversions.Object_Pointer := Conversions.To_Pointer (Instance);
      begin
         Godot.Wrapper (Pointer.all).Handle := System.Null_Address;
         Deallocate (Pointer);
      end Free_Instance;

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
         Class := Registry.New_Class (Name, "AudioEffectEQ", New_Instance'Unrestricted_Access,
           Free_Instance'Unrestricted_Access, Runs_In_Editor);
         if Instantiate /= null then
            Registry.Add_Virtual (Class, "_instantiate", Instantiate_Thunk'Unrestricted_Access);
         end if;
         if Setup_Local_To_Scene /= null then
            Registry.Add_Virtual (Class, "_setup_local_to_scene", Setup_Local_To_Scene_Thunk'Unrestricted_Access);
         end if;
         if Get_Rid /= null then
            Registry.Add_Virtual (Class, "_get_rid", Get_Rid_Thunk'Unrestricted_Access);
         end if;
         if Reset_State /= null then
            Registry.Add_Virtual (Class, "_reset_state", Reset_State_Thunk'Unrestricted_Access);
         end if;
         if Set_Path_Cache /= null then
            Registry.Add_Virtual (Class, "_set_path_cache", Set_Path_Cache_Thunk'Unrestricted_Access);
         end if;
         Registry.Register (Class);
      end Register;

      function Get (Item : Godot.Wrapper'Class) return access Extended is
        (Conversions.To_Pointer (Registry.Instance_Of (Godot.Handle (Item), Class)));

   end Extension;

   procedure Register is
   begin
      Runtime.Register_Class ("AudioEffectEQ", Godot.AudioEffectEQ.AudioEffectEQ'Tag, Make'Access);
   end Register;

begin
   Register;
end Godot.AudioEffectEQ;
