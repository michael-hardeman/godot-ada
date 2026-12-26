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

package body Godot.AudioEffectDistortion is

   pragma Warnings (Off, "use clause for type*");
   use type Interfaces.Integer_64;
   use type Interfaces.Unsigned_8;
   pragma Warnings (On, "use clause for type*");

   function Make (Handle : System.Address; Counted : Boolean) return Godot.Wrapper'Class is
   begin
      return Result : Godot.AudioEffectDistortion.AudioEffectDistortion do
         Godot.Wrapper (Result).Handle := Handle;
         Godot.Wrapper (Result).Counted := Counted;
      end return;
   end Make;

   function Create return AudioEffectDistortion'Class is
   begin
      return AudioEffectDistortion'Class (Runtime.Construct_Object ("AudioEffectDistortion", AudioEffectDistortion'Tag,
        Counted => True));
   end Create;

   Set_Mode_Bind : Runtime.Method_Cache;

   procedure Set_Mode
     (Self       : Godot.AudioEffectDistortion.AudioEffectDistortion;
      Mode_Value : Godot.AudioEffectDistortion.Mode) is
      Mode_Value_Argument : aliased constant Interfaces.Integer_64 :=
        Godot.AudioEffectDistortion.Mode'Enum_Rep (Mode_Value);
   begin
      Runtime.Call (Set_Mode_Bind, "AudioEffectDistortion", "set_mode", 1314744793, Godot.Handle (Self),
         [Mode_Value_Argument'Address], System.Null_Address);
   end Set_Mode;

   Get_Mode_Bind : Runtime.Method_Cache;

   function Get_Mode
     (Self : Godot.AudioEffectDistortion.AudioEffectDistortion) return Godot.AudioEffectDistortion.Mode is
      Result : aliased Interfaces.Integer_64 := 0;
   begin
      Runtime.Call (Get_Mode_Bind, "AudioEffectDistortion", "get_mode", 809118343, Godot.Handle (Self),
         Runtime.NO_ARGUMENTS, Result'Address);
      return Godot.AudioEffectDistortion.Mode'Enum_Val (Result);
   end Get_Mode;

   Set_Pre_Gain_Bind : Runtime.Method_Cache;

   procedure Set_Pre_Gain (Self : Godot.AudioEffectDistortion.AudioEffectDistortion; Pre_Gain : Float) is
      Pre_Gain_Argument : aliased constant Long_Float := Long_Float (Pre_Gain);
   begin
      Runtime.Call (Set_Pre_Gain_Bind, "AudioEffectDistortion", "set_pre_gain", 373806689, Godot.Handle (Self),
         [Pre_Gain_Argument'Address], System.Null_Address);
   end Set_Pre_Gain;

   Get_Pre_Gain_Bind : Runtime.Method_Cache;

   function Get_Pre_Gain (Self : Godot.AudioEffectDistortion.AudioEffectDistortion) return Float is
      Result : aliased Long_Float := 0.0;
   begin
      Runtime.Call (Get_Pre_Gain_Bind, "AudioEffectDistortion", "get_pre_gain", 1740695150, Godot.Handle (Self),
         Runtime.NO_ARGUMENTS, Result'Address);
      return Float (Result);
   end Get_Pre_Gain;

   Set_Keep_Hf_Hz_Bind : Runtime.Method_Cache;

   procedure Set_Keep_Hf_Hz (Self : Godot.AudioEffectDistortion.AudioEffectDistortion; Keep_Hf_Hz : Float) is
      Keep_Hf_Hz_Argument : aliased constant Long_Float := Long_Float (Keep_Hf_Hz);
   begin
      Runtime.Call (Set_Keep_Hf_Hz_Bind, "AudioEffectDistortion", "set_keep_hf_hz", 373806689, Godot.Handle (Self),
         [Keep_Hf_Hz_Argument'Address], System.Null_Address);
   end Set_Keep_Hf_Hz;

   Get_Keep_Hf_Hz_Bind : Runtime.Method_Cache;

   function Get_Keep_Hf_Hz (Self : Godot.AudioEffectDistortion.AudioEffectDistortion) return Float is
      Result : aliased Long_Float := 0.0;
   begin
      Runtime.Call (Get_Keep_Hf_Hz_Bind, "AudioEffectDistortion", "get_keep_hf_hz", 1740695150, Godot.Handle (Self),
         Runtime.NO_ARGUMENTS, Result'Address);
      return Float (Result);
   end Get_Keep_Hf_Hz;

   Set_Drive_Bind : Runtime.Method_Cache;

   procedure Set_Drive (Self : Godot.AudioEffectDistortion.AudioEffectDistortion; Drive : Float) is
      Drive_Argument : aliased constant Long_Float := Long_Float (Drive);
   begin
      Runtime.Call (Set_Drive_Bind, "AudioEffectDistortion", "set_drive", 373806689, Godot.Handle (Self),
         [Drive_Argument'Address], System.Null_Address);
   end Set_Drive;

   Get_Drive_Bind : Runtime.Method_Cache;

   function Get_Drive (Self : Godot.AudioEffectDistortion.AudioEffectDistortion) return Float is
      Result : aliased Long_Float := 0.0;
   begin
      Runtime.Call (Get_Drive_Bind, "AudioEffectDistortion", "get_drive", 1740695150, Godot.Handle (Self),
         Runtime.NO_ARGUMENTS, Result'Address);
      return Float (Result);
   end Get_Drive;

   Set_Post_Gain_Bind : Runtime.Method_Cache;

   procedure Set_Post_Gain (Self : Godot.AudioEffectDistortion.AudioEffectDistortion; Post_Gain : Float) is
      Post_Gain_Argument : aliased constant Long_Float := Long_Float (Post_Gain);
   begin
      Runtime.Call (Set_Post_Gain_Bind, "AudioEffectDistortion", "set_post_gain", 373806689, Godot.Handle (Self),
         [Post_Gain_Argument'Address], System.Null_Address);
   end Set_Post_Gain;

   Get_Post_Gain_Bind : Runtime.Method_Cache;

   function Get_Post_Gain (Self : Godot.AudioEffectDistortion.AudioEffectDistortion) return Float is
      Result : aliased Long_Float := 0.0;
   begin
      Runtime.Call (Get_Post_Gain_Bind, "AudioEffectDistortion", "get_post_gain", 1740695150, Godot.Handle (Self),
         Runtime.NO_ARGUMENTS, Result'Address);
      return Float (Result);
   end Get_Post_Gain;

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
         Class := Registry.New_Class (Name, "AudioEffectDistortion", New_Instance'Unrestricted_Access,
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
      Runtime.Register_Class ("AudioEffectDistortion", Godot.AudioEffectDistortion.AudioEffectDistortion'Tag,
        Make'Access);
   end Register;

begin
   Register;
end Godot.AudioEffectDistortion;
