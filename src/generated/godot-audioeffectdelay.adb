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

package body Godot.AudioEffectDelay is

   pragma Warnings (Off, "use clause for type*");
   use type Interfaces.Integer_64;
   use type Interfaces.Unsigned_8;
   pragma Warnings (On, "use clause for type*");

   function Make (Handle : System.Address; Counted : Boolean) return Godot.Wrapper'Class is
   begin
      return Result : Godot.AudioEffectDelay.AudioEffectDelay do
         Godot.Wrapper (Result).Handle := Handle;
         Godot.Wrapper (Result).Counted := Counted;
      end return;
   end Make;

   function Create return AudioEffectDelay'Class is
   begin
      return AudioEffectDelay'Class (Runtime.Construct_Object ("AudioEffectDelay", AudioEffectDelay'Tag,
        Counted => True));
   end Create;

   Set_Dry_Bind : Runtime.Method_Cache;

   procedure Set_Dry (Self : Godot.AudioEffectDelay.AudioEffectDelay; Amount : Float) is
      Amount_Argument : aliased constant Long_Float := Long_Float (Amount);
   begin
      Runtime.Call (Set_Dry_Bind, "AudioEffectDelay", "set_dry", 373806689, Godot.Handle (Self),
         [Amount_Argument'Address], System.Null_Address);
   end Set_Dry;

   Get_Dry_Bind : Runtime.Method_Cache;

   function Get_Dry (Self : Godot.AudioEffectDelay.AudioEffectDelay) return Float is
      Result : aliased Long_Float := 0.0;
   begin
      Runtime.Call (Get_Dry_Bind, "AudioEffectDelay", "get_dry", 191475506, Godot.Handle (Self), Runtime.NO_ARGUMENTS,
         Result'Address);
      return Float (Result);
   end Get_Dry;

   Set_Tap_1_Active_Bind : Runtime.Method_Cache;

   procedure Set_Tap_1_Active (Self : Godot.AudioEffectDelay.AudioEffectDelay; Amount : Boolean) is
      Amount_Argument : aliased constant Interfaces.Unsigned_8 := Boolean'Pos (Amount);
   begin
      Runtime.Call (Set_Tap_1_Active_Bind, "AudioEffectDelay", "set_tap1_active", 2586408642, Godot.Handle (Self),
         [Amount_Argument'Address], System.Null_Address);
   end Set_Tap_1_Active;

   Is_Tap_1_Active_Bind : Runtime.Method_Cache;

   function Is_Tap_1_Active (Self : Godot.AudioEffectDelay.AudioEffectDelay) return Boolean is
      Result : aliased Interfaces.Unsigned_8 := 0;
   begin
      Runtime.Call (Is_Tap_1_Active_Bind, "AudioEffectDelay", "is_tap1_active", 36873697, Godot.Handle (Self),
         Runtime.NO_ARGUMENTS, Result'Address);
      return Result /= 0;
   end Is_Tap_1_Active;

   Set_Tap_1_Delay_Ms_Bind : Runtime.Method_Cache;

   procedure Set_Tap_1_Delay_Ms (Self : Godot.AudioEffectDelay.AudioEffectDelay; Amount : Float) is
      Amount_Argument : aliased constant Long_Float := Long_Float (Amount);
   begin
      Runtime.Call (Set_Tap_1_Delay_Ms_Bind, "AudioEffectDelay", "set_tap1_delay_ms", 373806689, Godot.Handle (Self),
         [Amount_Argument'Address], System.Null_Address);
   end Set_Tap_1_Delay_Ms;

   Get_Tap_1_Delay_Ms_Bind : Runtime.Method_Cache;

   function Get_Tap_1_Delay_Ms (Self : Godot.AudioEffectDelay.AudioEffectDelay) return Float is
      Result : aliased Long_Float := 0.0;
   begin
      Runtime.Call (Get_Tap_1_Delay_Ms_Bind, "AudioEffectDelay", "get_tap1_delay_ms", 1740695150, Godot.Handle (Self),
         Runtime.NO_ARGUMENTS, Result'Address);
      return Float (Result);
   end Get_Tap_1_Delay_Ms;

   Set_Tap_1_Level_Db_Bind : Runtime.Method_Cache;

   procedure Set_Tap_1_Level_Db (Self : Godot.AudioEffectDelay.AudioEffectDelay; Amount : Float) is
      Amount_Argument : aliased constant Long_Float := Long_Float (Amount);
   begin
      Runtime.Call (Set_Tap_1_Level_Db_Bind, "AudioEffectDelay", "set_tap1_level_db", 373806689, Godot.Handle (Self),
         [Amount_Argument'Address], System.Null_Address);
   end Set_Tap_1_Level_Db;

   Get_Tap_1_Level_Db_Bind : Runtime.Method_Cache;

   function Get_Tap_1_Level_Db (Self : Godot.AudioEffectDelay.AudioEffectDelay) return Float is
      Result : aliased Long_Float := 0.0;
   begin
      Runtime.Call (Get_Tap_1_Level_Db_Bind, "AudioEffectDelay", "get_tap1_level_db", 1740695150, Godot.Handle (Self),
         Runtime.NO_ARGUMENTS, Result'Address);
      return Float (Result);
   end Get_Tap_1_Level_Db;

   Set_Tap_1_Pan_Bind : Runtime.Method_Cache;

   procedure Set_Tap_1_Pan (Self : Godot.AudioEffectDelay.AudioEffectDelay; Amount : Float) is
      Amount_Argument : aliased constant Long_Float := Long_Float (Amount);
   begin
      Runtime.Call (Set_Tap_1_Pan_Bind, "AudioEffectDelay", "set_tap1_pan", 373806689, Godot.Handle (Self),
         [Amount_Argument'Address], System.Null_Address);
   end Set_Tap_1_Pan;

   Get_Tap_1_Pan_Bind : Runtime.Method_Cache;

   function Get_Tap_1_Pan (Self : Godot.AudioEffectDelay.AudioEffectDelay) return Float is
      Result : aliased Long_Float := 0.0;
   begin
      Runtime.Call (Get_Tap_1_Pan_Bind, "AudioEffectDelay", "get_tap1_pan", 1740695150, Godot.Handle (Self),
         Runtime.NO_ARGUMENTS, Result'Address);
      return Float (Result);
   end Get_Tap_1_Pan;

   Set_Tap_2_Active_Bind : Runtime.Method_Cache;

   procedure Set_Tap_2_Active (Self : Godot.AudioEffectDelay.AudioEffectDelay; Amount : Boolean) is
      Amount_Argument : aliased constant Interfaces.Unsigned_8 := Boolean'Pos (Amount);
   begin
      Runtime.Call (Set_Tap_2_Active_Bind, "AudioEffectDelay", "set_tap2_active", 2586408642, Godot.Handle (Self),
         [Amount_Argument'Address], System.Null_Address);
   end Set_Tap_2_Active;

   Is_Tap_2_Active_Bind : Runtime.Method_Cache;

   function Is_Tap_2_Active (Self : Godot.AudioEffectDelay.AudioEffectDelay) return Boolean is
      Result : aliased Interfaces.Unsigned_8 := 0;
   begin
      Runtime.Call (Is_Tap_2_Active_Bind, "AudioEffectDelay", "is_tap2_active", 36873697, Godot.Handle (Self),
         Runtime.NO_ARGUMENTS, Result'Address);
      return Result /= 0;
   end Is_Tap_2_Active;

   Set_Tap_2_Delay_Ms_Bind : Runtime.Method_Cache;

   procedure Set_Tap_2_Delay_Ms (Self : Godot.AudioEffectDelay.AudioEffectDelay; Amount : Float) is
      Amount_Argument : aliased constant Long_Float := Long_Float (Amount);
   begin
      Runtime.Call (Set_Tap_2_Delay_Ms_Bind, "AudioEffectDelay", "set_tap2_delay_ms", 373806689, Godot.Handle (Self),
         [Amount_Argument'Address], System.Null_Address);
   end Set_Tap_2_Delay_Ms;

   Get_Tap_2_Delay_Ms_Bind : Runtime.Method_Cache;

   function Get_Tap_2_Delay_Ms (Self : Godot.AudioEffectDelay.AudioEffectDelay) return Float is
      Result : aliased Long_Float := 0.0;
   begin
      Runtime.Call (Get_Tap_2_Delay_Ms_Bind, "AudioEffectDelay", "get_tap2_delay_ms", 1740695150, Godot.Handle (Self),
         Runtime.NO_ARGUMENTS, Result'Address);
      return Float (Result);
   end Get_Tap_2_Delay_Ms;

   Set_Tap_2_Level_Db_Bind : Runtime.Method_Cache;

   procedure Set_Tap_2_Level_Db (Self : Godot.AudioEffectDelay.AudioEffectDelay; Amount : Float) is
      Amount_Argument : aliased constant Long_Float := Long_Float (Amount);
   begin
      Runtime.Call (Set_Tap_2_Level_Db_Bind, "AudioEffectDelay", "set_tap2_level_db", 373806689, Godot.Handle (Self),
         [Amount_Argument'Address], System.Null_Address);
   end Set_Tap_2_Level_Db;

   Get_Tap_2_Level_Db_Bind : Runtime.Method_Cache;

   function Get_Tap_2_Level_Db (Self : Godot.AudioEffectDelay.AudioEffectDelay) return Float is
      Result : aliased Long_Float := 0.0;
   begin
      Runtime.Call (Get_Tap_2_Level_Db_Bind, "AudioEffectDelay", "get_tap2_level_db", 1740695150, Godot.Handle (Self),
         Runtime.NO_ARGUMENTS, Result'Address);
      return Float (Result);
   end Get_Tap_2_Level_Db;

   Set_Tap_2_Pan_Bind : Runtime.Method_Cache;

   procedure Set_Tap_2_Pan (Self : Godot.AudioEffectDelay.AudioEffectDelay; Amount : Float) is
      Amount_Argument : aliased constant Long_Float := Long_Float (Amount);
   begin
      Runtime.Call (Set_Tap_2_Pan_Bind, "AudioEffectDelay", "set_tap2_pan", 373806689, Godot.Handle (Self),
         [Amount_Argument'Address], System.Null_Address);
   end Set_Tap_2_Pan;

   Get_Tap_2_Pan_Bind : Runtime.Method_Cache;

   function Get_Tap_2_Pan (Self : Godot.AudioEffectDelay.AudioEffectDelay) return Float is
      Result : aliased Long_Float := 0.0;
   begin
      Runtime.Call (Get_Tap_2_Pan_Bind, "AudioEffectDelay", "get_tap2_pan", 1740695150, Godot.Handle (Self),
         Runtime.NO_ARGUMENTS, Result'Address);
      return Float (Result);
   end Get_Tap_2_Pan;

   Set_Feedback_Active_Bind : Runtime.Method_Cache;

   procedure Set_Feedback_Active (Self : Godot.AudioEffectDelay.AudioEffectDelay; Amount : Boolean) is
      Amount_Argument : aliased constant Interfaces.Unsigned_8 := Boolean'Pos (Amount);
   begin
      Runtime.Call (Set_Feedback_Active_Bind, "AudioEffectDelay", "set_feedback_active", 2586408642,
         Godot.Handle (Self), [Amount_Argument'Address], System.Null_Address);
   end Set_Feedback_Active;

   Is_Feedback_Active_Bind : Runtime.Method_Cache;

   function Is_Feedback_Active (Self : Godot.AudioEffectDelay.AudioEffectDelay) return Boolean is
      Result : aliased Interfaces.Unsigned_8 := 0;
   begin
      Runtime.Call (Is_Feedback_Active_Bind, "AudioEffectDelay", "is_feedback_active", 36873697, Godot.Handle (Self),
         Runtime.NO_ARGUMENTS, Result'Address);
      return Result /= 0;
   end Is_Feedback_Active;

   Set_Feedback_Delay_Ms_Bind : Runtime.Method_Cache;

   procedure Set_Feedback_Delay_Ms (Self : Godot.AudioEffectDelay.AudioEffectDelay; Amount : Float) is
      Amount_Argument : aliased constant Long_Float := Long_Float (Amount);
   begin
      Runtime.Call (Set_Feedback_Delay_Ms_Bind, "AudioEffectDelay", "set_feedback_delay_ms", 373806689,
         Godot.Handle (Self), [Amount_Argument'Address], System.Null_Address);
   end Set_Feedback_Delay_Ms;

   Get_Feedback_Delay_Ms_Bind : Runtime.Method_Cache;

   function Get_Feedback_Delay_Ms (Self : Godot.AudioEffectDelay.AudioEffectDelay) return Float is
      Result : aliased Long_Float := 0.0;
   begin
      Runtime.Call (Get_Feedback_Delay_Ms_Bind, "AudioEffectDelay", "get_feedback_delay_ms", 1740695150,
         Godot.Handle (Self), Runtime.NO_ARGUMENTS, Result'Address);
      return Float (Result);
   end Get_Feedback_Delay_Ms;

   Set_Feedback_Level_Db_Bind : Runtime.Method_Cache;

   procedure Set_Feedback_Level_Db (Self : Godot.AudioEffectDelay.AudioEffectDelay; Amount : Float) is
      Amount_Argument : aliased constant Long_Float := Long_Float (Amount);
   begin
      Runtime.Call (Set_Feedback_Level_Db_Bind, "AudioEffectDelay", "set_feedback_level_db", 373806689,
         Godot.Handle (Self), [Amount_Argument'Address], System.Null_Address);
   end Set_Feedback_Level_Db;

   Get_Feedback_Level_Db_Bind : Runtime.Method_Cache;

   function Get_Feedback_Level_Db (Self : Godot.AudioEffectDelay.AudioEffectDelay) return Float is
      Result : aliased Long_Float := 0.0;
   begin
      Runtime.Call (Get_Feedback_Level_Db_Bind, "AudioEffectDelay", "get_feedback_level_db", 1740695150,
         Godot.Handle (Self), Runtime.NO_ARGUMENTS, Result'Address);
      return Float (Result);
   end Get_Feedback_Level_Db;

   Set_Feedback_Lowpass_Bind : Runtime.Method_Cache;

   procedure Set_Feedback_Lowpass (Self : Godot.AudioEffectDelay.AudioEffectDelay; Amount : Float) is
      Amount_Argument : aliased constant Long_Float := Long_Float (Amount);
   begin
      Runtime.Call (Set_Feedback_Lowpass_Bind, "AudioEffectDelay", "set_feedback_lowpass", 373806689,
         Godot.Handle (Self), [Amount_Argument'Address], System.Null_Address);
   end Set_Feedback_Lowpass;

   Get_Feedback_Lowpass_Bind : Runtime.Method_Cache;

   function Get_Feedback_Lowpass (Self : Godot.AudioEffectDelay.AudioEffectDelay) return Float is
      Result : aliased Long_Float := 0.0;
   begin
      Runtime.Call (Get_Feedback_Lowpass_Bind, "AudioEffectDelay", "get_feedback_lowpass", 1740695150,
         Godot.Handle (Self), Runtime.NO_ARGUMENTS, Result'Address);
      return Float (Result);
   end Get_Feedback_Lowpass;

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
         Class := Registry.New_Class (Name, "AudioEffectDelay", New_Instance'Unrestricted_Access,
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
      Runtime.Register_Class ("AudioEffectDelay", Godot.AudioEffectDelay.AudioEffectDelay'Tag, Make'Access);
   end Register;

begin
   Register;
end Godot.AudioEffectDelay;
