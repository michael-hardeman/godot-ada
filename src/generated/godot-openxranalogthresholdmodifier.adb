--  GENERATED from extension_api.json by tools/generate.py. DO NOT EDIT.
--  Regenerate with: make generate

with Godot.OpenXRHapticBase;
with Godot.Runtime;
with Godot.Virtuals;
with Interfaces;
with System;
with Ada.Unchecked_Deallocation;
with System.Address_To_Access_Conversions;
with Godot.Registry;
with Godot.Virtuals.OpenXRBindingModifier;
with Godot.Virtuals.Resource;

package body Godot.OpenXRAnalogThresholdModifier is

   pragma Warnings (Off, "use clause for type*");
   use type Interfaces.Integer_64;
   use type Interfaces.Unsigned_8;
   pragma Warnings (On, "use clause for type*");

   function Make (Handle : System.Address; Counted : Boolean) return Godot.Wrapper'Class is
   begin
      return Result : Godot.OpenXRAnalogThresholdModifier.OpenXRAnalogThresholdModifier do
         Godot.Wrapper (Result).Handle := Handle;
         Godot.Wrapper (Result).Counted := Counted;
      end return;
   end Make;

   function Create return OpenXRAnalogThresholdModifier'Class is
   begin
      return OpenXRAnalogThresholdModifier'Class (Runtime.Construct_Object ("OpenXRAnalogThresholdModifier",
        OpenXRAnalogThresholdModifier'Tag, Counted => True));
   end Create;

   Set_On_Threshold_Bind : Runtime.Method_Cache;

   procedure Set_On_Threshold
     (Self         : Godot.OpenXRAnalogThresholdModifier.OpenXRAnalogThresholdModifier;
      On_Threshold : Float) is
      On_Threshold_Argument : aliased constant Long_Float := Long_Float (On_Threshold);
   begin
      Runtime.Call (Set_On_Threshold_Bind, "OpenXRAnalogThresholdModifier", "set_on_threshold", 373806689,
         Godot.Handle (Self), [On_Threshold_Argument'Address], System.Null_Address);
   end Set_On_Threshold;

   Get_On_Threshold_Bind : Runtime.Method_Cache;

   function Get_On_Threshold (Self : Godot.OpenXRAnalogThresholdModifier.OpenXRAnalogThresholdModifier) return Float is
      Result : aliased Long_Float := 0.0;
   begin
      Runtime.Call (Get_On_Threshold_Bind, "OpenXRAnalogThresholdModifier", "get_on_threshold", 1740695150,
         Godot.Handle (Self), Runtime.NO_ARGUMENTS, Result'Address);
      return Float (Result);
   end Get_On_Threshold;

   Set_Off_Threshold_Bind : Runtime.Method_Cache;

   procedure Set_Off_Threshold
     (Self          : Godot.OpenXRAnalogThresholdModifier.OpenXRAnalogThresholdModifier;
      Off_Threshold : Float) is
      Off_Threshold_Argument : aliased constant Long_Float := Long_Float (Off_Threshold);
   begin
      Runtime.Call (Set_Off_Threshold_Bind, "OpenXRAnalogThresholdModifier", "set_off_threshold", 373806689,
         Godot.Handle (Self), [Off_Threshold_Argument'Address], System.Null_Address);
   end Set_Off_Threshold;

   Get_Off_Threshold_Bind : Runtime.Method_Cache;

   function Get_Off_Threshold (Self : Godot.OpenXRAnalogThresholdModifier.OpenXRAnalogThresholdModifier) return Float is
      Result : aliased Long_Float := 0.0;
   begin
      Runtime.Call (Get_Off_Threshold_Bind, "OpenXRAnalogThresholdModifier", "get_off_threshold", 1740695150,
         Godot.Handle (Self), Runtime.NO_ARGUMENTS, Result'Address);
      return Float (Result);
   end Get_Off_Threshold;

   Set_On_Haptic_Bind : Runtime.Method_Cache;

   procedure Set_On_Haptic
     (Self   : Godot.OpenXRAnalogThresholdModifier.OpenXRAnalogThresholdModifier;
      Haptic : Godot.OpenXRHapticBase.OpenXRHapticBase'Class) is
      Haptic_Argument : aliased constant System.Address := Godot.Handle (Haptic);
   begin
      Runtime.Call (Set_On_Haptic_Bind, "OpenXRAnalogThresholdModifier", "set_on_haptic", 2998020150,
         Godot.Handle (Self), [Haptic_Argument'Address], System.Null_Address);
   end Set_On_Haptic;

   Get_On_Haptic_Bind : Runtime.Method_Cache;

   function Get_On_Haptic
     (Self : Godot.OpenXRAnalogThresholdModifier.OpenXRAnalogThresholdModifier)
     return Godot.OpenXRHapticBase.OpenXRHapticBase'Class is
      Result : aliased System.Address := System.Null_Address;
   begin
      Runtime.Call (Get_On_Haptic_Bind, "OpenXRAnalogThresholdModifier", "get_on_haptic", 922310751,
         Godot.Handle (Self), Runtime.NO_ARGUMENTS, Result'Address);
      return Godot.OpenXRHapticBase.OpenXRHapticBase'Class (Runtime.Wrap (Result,
         Godot.OpenXRHapticBase.OpenXRHapticBase'Tag, Counted => True, Owned => True));
   end Get_On_Haptic;

   Set_Off_Haptic_Bind : Runtime.Method_Cache;

   procedure Set_Off_Haptic
     (Self   : Godot.OpenXRAnalogThresholdModifier.OpenXRAnalogThresholdModifier;
      Haptic : Godot.OpenXRHapticBase.OpenXRHapticBase'Class) is
      Haptic_Argument : aliased constant System.Address := Godot.Handle (Haptic);
   begin
      Runtime.Call (Set_Off_Haptic_Bind, "OpenXRAnalogThresholdModifier", "set_off_haptic", 2998020150,
         Godot.Handle (Self), [Haptic_Argument'Address], System.Null_Address);
   end Set_Off_Haptic;

   Get_Off_Haptic_Bind : Runtime.Method_Cache;

   function Get_Off_Haptic
     (Self : Godot.OpenXRAnalogThresholdModifier.OpenXRAnalogThresholdModifier)
     return Godot.OpenXRHapticBase.OpenXRHapticBase'Class is
      Result : aliased System.Address := System.Null_Address;
   begin
      Runtime.Call (Get_Off_Haptic_Bind, "OpenXRAnalogThresholdModifier", "get_off_haptic", 922310751,
         Godot.Handle (Self), Runtime.NO_ARGUMENTS, Result'Address);
      return Godot.OpenXRHapticBase.OpenXRHapticBase'Class (Runtime.Wrap (Result,
         Godot.OpenXRHapticBase.OpenXRHapticBase'Tag, Counted => True, Owned => True));
   end Get_Off_Haptic;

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
      Get_Description_Callback :
        access function
          (Self : in out Extended)
          return Godot.GString := Get_Description;
      procedure Get_Description_Thunk
        is new Godot.Virtuals.OpenXRBindingModifier.Get_Description
          (Extended, Get_Description_Callback);
      Get_Ip_Modification_Callback :
        access function
          (Self : in out Extended)
          return Godot.PackedByteArray := Get_Ip_Modification;
      procedure Get_Ip_Modification_Thunk
        is new Godot.Virtuals.OpenXRBindingModifier.Get_Ip_Modification
          (Extended, Get_Ip_Modification_Callback);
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
         Class := Registry.New_Class (Name, "OpenXRAnalogThresholdModifier", New_Instance'Unrestricted_Access,
           Free_Instance'Unrestricted_Access, Runs_In_Editor);
         if Get_Description /= null then
            Registry.Add_Virtual (Class, "_get_description", Get_Description_Thunk'Unrestricted_Access);
         end if;
         if Get_Ip_Modification /= null then
            Registry.Add_Virtual (Class, "_get_ip_modification", Get_Ip_Modification_Thunk'Unrestricted_Access);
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
      Runtime.Register_Class ("OpenXRAnalogThresholdModifier",
        Godot.OpenXRAnalogThresholdModifier.OpenXRAnalogThresholdModifier'Tag, Make'Access);
   end Register;

begin
   Register;
end Godot.OpenXRAnalogThresholdModifier;
