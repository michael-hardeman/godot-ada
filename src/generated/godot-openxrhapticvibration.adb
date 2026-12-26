--  GENERATED from extension_api.json by tools/generate.py. DO NOT EDIT.
--  Regenerate with: make generate

with Godot.Runtime;
with Godot.Virtuals;
with Interfaces;
with System;
with Godot.Virtuals.Resource;

package body Godot.OpenXRHapticVibration is

   pragma Warnings (Off, "use clause for type*");
   use type Interfaces.Integer_64;
   use type Interfaces.Unsigned_8;
   pragma Warnings (On, "use clause for type*");

   function Make (Handle : System.Address; Counted : Boolean) return Godot.Wrapper'Class is
   begin
      return Result : Godot.OpenXRHapticVibration.OpenXRHapticVibration do
         Godot.Wrapper (Result).Handle := Handle;
         Godot.Wrapper (Result).Counted := Counted;
      end return;
   end Make;

   function Create return OpenXRHapticVibration'Class is
   begin
      return OpenXRHapticVibration'Class (Runtime.Construct_Object ("OpenXRHapticVibration",
        OpenXRHapticVibration'Tag));
   end Create;

   Set_Duration_Bind : Runtime.Method_Cache;

   procedure Set_Duration (Self : Godot.OpenXRHapticVibration.OpenXRHapticVibration; Duration : Long_Long_Integer) is
      Duration_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Duration);
   begin
      Runtime.Call (Set_Duration_Bind, "OpenXRHapticVibration", "set_duration", 1286410249,
         Runtime.Not_Null (Godot.Handle (Self)), [Duration_Argument'Address], System.Null_Address);
   end Set_Duration;

   Get_Duration_Bind : Runtime.Method_Cache;

   function Get_Duration (Self : Godot.OpenXRHapticVibration.OpenXRHapticVibration) return Long_Long_Integer is
      Result : aliased Interfaces.Integer_64 := 0;
   begin
      Runtime.Call (Get_Duration_Bind, "OpenXRHapticVibration", "get_duration", 3905245786,
         Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, Result'Address);
      return Long_Long_Integer (Result);
   end Get_Duration;

   Set_Frequency_Bind : Runtime.Method_Cache;

   procedure Set_Frequency (Self : Godot.OpenXRHapticVibration.OpenXRHapticVibration; Frequency : Float) is
      Frequency_Argument : aliased constant Long_Float := Long_Float (Frequency);
   begin
      Runtime.Call (Set_Frequency_Bind, "OpenXRHapticVibration", "set_frequency", 373806689,
         Runtime.Not_Null (Godot.Handle (Self)), [Frequency_Argument'Address], System.Null_Address);
   end Set_Frequency;

   Get_Frequency_Bind : Runtime.Method_Cache;

   function Get_Frequency (Self : Godot.OpenXRHapticVibration.OpenXRHapticVibration) return Float is
      Result : aliased Long_Float := 0.0;
   begin
      Runtime.Call (Get_Frequency_Bind, "OpenXRHapticVibration", "get_frequency", 1740695150,
         Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, Result'Address);
      return Float (Result);
   end Get_Frequency;

   Set_Amplitude_Bind : Runtime.Method_Cache;

   procedure Set_Amplitude (Self : Godot.OpenXRHapticVibration.OpenXRHapticVibration; Amplitude : Float) is
      Amplitude_Argument : aliased constant Long_Float := Long_Float (Amplitude);
   begin
      Runtime.Call (Set_Amplitude_Bind, "OpenXRHapticVibration", "set_amplitude", 373806689,
         Runtime.Not_Null (Godot.Handle (Self)), [Amplitude_Argument'Address], System.Null_Address);
   end Set_Amplitude;

   Get_Amplitude_Bind : Runtime.Method_Cache;

   function Get_Amplitude (Self : Godot.OpenXRHapticVibration.OpenXRHapticVibration) return Float is
      Result : aliased Long_Float := 0.0;
   begin
      Runtime.Call (Get_Amplitude_Bind, "OpenXRHapticVibration", "get_amplitude", 1740695150,
         Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, Result'Address);
      return Float (Result);
   end Get_Amplitude;

   package body Extension is

      pragma Warnings (Off, "*is not modified, could be declared constant");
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
      Runtime.Register_Class ("OpenXRHapticVibration", Godot.OpenXRHapticVibration.OpenXRHapticVibration'Tag,
        Make'Access, Counted => True);
   end Register;

begin
   Register;
end Godot.OpenXRHapticVibration;
