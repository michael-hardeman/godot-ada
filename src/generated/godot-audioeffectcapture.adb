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

package body Godot.AudioEffectCapture is

   pragma Warnings (Off, "use clause for type*");
   use type Interfaces.Integer_64;
   use type Interfaces.Unsigned_8;
   pragma Warnings (On, "use clause for type*");

   function Make (Handle : System.Address; Counted : Boolean) return Godot.Wrapper'Class is
   begin
      return Result : Godot.AudioEffectCapture.AudioEffectCapture do
         Godot.Wrapper (Result).Handle := Handle;
         Godot.Wrapper (Result).Counted := Counted;
      end return;
   end Make;

   function Create return AudioEffectCapture'Class is
   begin
      return AudioEffectCapture'Class (Runtime.Construct_Object ("AudioEffectCapture", AudioEffectCapture'Tag,
        Counted => True));
   end Create;

   Can_Get_Buffer_Bind : Runtime.Method_Cache;

   function Can_Get_Buffer (Self : Godot.AudioEffectCapture.AudioEffectCapture; Frames : Integer) return Boolean is
      Frames_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Frames);
      Result : aliased Interfaces.Unsigned_8 := 0;
   begin
      Runtime.Call (Can_Get_Buffer_Bind, "AudioEffectCapture", "can_get_buffer", 1116898809, Godot.Handle (Self),
         [Frames_Argument'Address], Result'Address);
      return Result /= 0;
   end Can_Get_Buffer;

   Get_Buffer_Bind : Runtime.Method_Cache;

   function Get_Buffer
     (Self   : Godot.AudioEffectCapture.AudioEffectCapture;
      Frames : Integer) return Godot.PackedVector2Array is
      Frames_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Frames);
      Result : aliased Godot.PackedVector2Array;
   begin
      Runtime.Call (Get_Buffer_Bind, "AudioEffectCapture", "get_buffer", 2649534757, Godot.Handle (Self),
         [Frames_Argument'Address], Result.Value.Native'Address);
      return Result;
   end Get_Buffer;

   Clear_Buffer_Bind : Runtime.Method_Cache;

   procedure Clear_Buffer (Self : Godot.AudioEffectCapture.AudioEffectCapture) is
   begin
      Runtime.Call (Clear_Buffer_Bind, "AudioEffectCapture", "clear_buffer", 3218959716, Godot.Handle (Self),
         Runtime.NO_ARGUMENTS, System.Null_Address);
   end Clear_Buffer;

   Set_Buffer_Length_Bind : Runtime.Method_Cache;

   procedure Set_Buffer_Length (Self : Godot.AudioEffectCapture.AudioEffectCapture; Buffer_Length_Seconds : Float) is
      Buffer_Length_Seconds_Argument : aliased constant Long_Float := Long_Float (Buffer_Length_Seconds);
   begin
      Runtime.Call (Set_Buffer_Length_Bind, "AudioEffectCapture", "set_buffer_length", 373806689, Godot.Handle (Self),
         [Buffer_Length_Seconds_Argument'Address], System.Null_Address);
   end Set_Buffer_Length;

   Get_Buffer_Length_Bind : Runtime.Method_Cache;

   function Get_Buffer_Length (Self : Godot.AudioEffectCapture.AudioEffectCapture) return Float is
      Result : aliased Long_Float := 0.0;
   begin
      Runtime.Call (Get_Buffer_Length_Bind, "AudioEffectCapture", "get_buffer_length", 191475506, Godot.Handle (Self),
         Runtime.NO_ARGUMENTS, Result'Address);
      return Float (Result);
   end Get_Buffer_Length;

   Get_Frames_Available_Bind : Runtime.Method_Cache;

   function Get_Frames_Available (Self : Godot.AudioEffectCapture.AudioEffectCapture) return Integer is
      Result : aliased Interfaces.Integer_64 := 0;
   begin
      Runtime.Call (Get_Frames_Available_Bind, "AudioEffectCapture", "get_frames_available", 3905245786,
         Godot.Handle (Self), Runtime.NO_ARGUMENTS, Result'Address);
      return Integer (Result);
   end Get_Frames_Available;

   Get_Discarded_Frames_Bind : Runtime.Method_Cache;

   function Get_Discarded_Frames (Self : Godot.AudioEffectCapture.AudioEffectCapture) return Long_Long_Integer is
      Result : aliased Interfaces.Integer_64 := 0;
   begin
      Runtime.Call (Get_Discarded_Frames_Bind, "AudioEffectCapture", "get_discarded_frames", 3905245786,
         Godot.Handle (Self), Runtime.NO_ARGUMENTS, Result'Address);
      return Long_Long_Integer (Result);
   end Get_Discarded_Frames;

   Get_Buffer_Length_Frames_Bind : Runtime.Method_Cache;

   function Get_Buffer_Length_Frames (Self : Godot.AudioEffectCapture.AudioEffectCapture) return Integer is
      Result : aliased Interfaces.Integer_64 := 0;
   begin
      Runtime.Call (Get_Buffer_Length_Frames_Bind, "AudioEffectCapture", "get_buffer_length_frames", 3905245786,
         Godot.Handle (Self), Runtime.NO_ARGUMENTS, Result'Address);
      return Integer (Result);
   end Get_Buffer_Length_Frames;

   Get_Pushed_Frames_Bind : Runtime.Method_Cache;

   function Get_Pushed_Frames (Self : Godot.AudioEffectCapture.AudioEffectCapture) return Long_Long_Integer is
      Result : aliased Interfaces.Integer_64 := 0;
   begin
      Runtime.Call (Get_Pushed_Frames_Bind, "AudioEffectCapture", "get_pushed_frames", 3905245786,
         Godot.Handle (Self), Runtime.NO_ARGUMENTS, Result'Address);
      return Long_Long_Integer (Result);
   end Get_Pushed_Frames;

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
         Class := Registry.New_Class (Name, "AudioEffectCapture", New_Instance'Unrestricted_Access,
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
      Runtime.Register_Class ("AudioEffectCapture", Godot.AudioEffectCapture.AudioEffectCapture'Tag, Make'Access);
   end Register;

begin
   Register;
end Godot.AudioEffectCapture;
