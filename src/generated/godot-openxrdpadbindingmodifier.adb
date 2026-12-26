--  GENERATED from extension_api.json by tools/generate.py. DO NOT EDIT.
--  Regenerate with: make generate

with Godot.OpenXRActionSet;
with Godot.OpenXRHapticBase;
with Godot.Runtime;
with Godot.Virtuals;
with Interfaces;
with System;
with Godot.Virtuals.OpenXRBindingModifier;
with Godot.Virtuals.Resource;

package body Godot.OpenXRDpadBindingModifier is

   pragma Warnings (Off, "use clause for type*");
   use type Interfaces.Integer_64;
   use type Interfaces.Unsigned_8;
   pragma Warnings (On, "use clause for type*");

   function Make (Handle : System.Address; Counted : Boolean) return Godot.Wrapper'Class is
   begin
      return Result : Godot.OpenXRDpadBindingModifier.OpenXRDpadBindingModifier do
         Godot.Wrapper (Result).Handle := Handle;
         Godot.Wrapper (Result).Counted := Counted;
      end return;
   end Make;

   function Create return OpenXRDpadBindingModifier'Class is
   begin
      return OpenXRDpadBindingModifier'Class (Runtime.Construct_Object ("OpenXRDpadBindingModifier",
        OpenXRDpadBindingModifier'Tag));
   end Create;

   Set_Action_Set_Bind : Runtime.Method_Cache;

   procedure Set_Action_Set
     (Self       : Godot.OpenXRDpadBindingModifier.OpenXRDpadBindingModifier;
      Action_Set : Godot.OpenXRActionSet.OpenXRActionSet'Class) is
      Action_Set_Argument : aliased constant System.Address := Godot.Handle (Action_Set);
   begin
      Runtime.Call (Set_Action_Set_Bind, "OpenXRDpadBindingModifier", "set_action_set", 2093310581,
         Runtime.Not_Null (Godot.Handle (Self)), [Action_Set_Argument'Address], System.Null_Address);
   end Set_Action_Set;

   Get_Action_Set_Bind : Runtime.Method_Cache;

   function Get_Action_Set
     (Self : Godot.OpenXRDpadBindingModifier.OpenXRDpadBindingModifier)
     return Godot.OpenXRActionSet.OpenXRActionSet'Class is
      Result : aliased System.Address := System.Null_Address;
   begin
      Runtime.Call (Get_Action_Set_Bind, "OpenXRDpadBindingModifier", "get_action_set", 619941079,
         Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, Result'Address);
      return Godot.OpenXRActionSet.OpenXRActionSet'Class (Runtime.Wrap (Result,
         Godot.OpenXRActionSet.OpenXRActionSet'Tag, Owned => True));
   end Get_Action_Set;

   Set_Input_Path_Bind : Runtime.Method_Cache;

   procedure Set_Input_Path
     (Self       : Godot.OpenXRDpadBindingModifier.OpenXRDpadBindingModifier;
      Input_Path : Godot.GString) is
   begin
      Runtime.Call (Set_Input_Path_Bind, "OpenXRDpadBindingModifier", "set_input_path", 83702148,
         Runtime.Not_Null (Godot.Handle (Self)), [Input_Path.Value.Native'Address], System.Null_Address);
   end Set_Input_Path;

   Get_Input_Path_Bind : Runtime.Method_Cache;

   function Get_Input_Path (Self : Godot.OpenXRDpadBindingModifier.OpenXRDpadBindingModifier) return Godot.GString is
      Result : aliased Godot.GString;
   begin
      Runtime.Call (Get_Input_Path_Bind, "OpenXRDpadBindingModifier", "get_input_path", 201670096,
         Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, Result.Value.Native'Address);
      return Result;
   end Get_Input_Path;

   Set_Threshold_Bind : Runtime.Method_Cache;

   procedure Set_Threshold (Self : Godot.OpenXRDpadBindingModifier.OpenXRDpadBindingModifier; Threshold : Float) is
      Threshold_Argument : aliased constant Long_Float := Long_Float (Threshold);
   begin
      Runtime.Call (Set_Threshold_Bind, "OpenXRDpadBindingModifier", "set_threshold", 373806689,
         Runtime.Not_Null (Godot.Handle (Self)), [Threshold_Argument'Address], System.Null_Address);
   end Set_Threshold;

   Get_Threshold_Bind : Runtime.Method_Cache;

   function Get_Threshold (Self : Godot.OpenXRDpadBindingModifier.OpenXRDpadBindingModifier) return Float is
      Result : aliased Long_Float := 0.0;
   begin
      Runtime.Call (Get_Threshold_Bind, "OpenXRDpadBindingModifier", "get_threshold", 1740695150,
         Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, Result'Address);
      return Float (Result);
   end Get_Threshold;

   Set_Threshold_Released_Bind : Runtime.Method_Cache;

   procedure Set_Threshold_Released
     (Self               : Godot.OpenXRDpadBindingModifier.OpenXRDpadBindingModifier;
      Threshold_Released : Float) is
      Threshold_Released_Argument : aliased constant Long_Float := Long_Float (Threshold_Released);
   begin
      Runtime.Call (Set_Threshold_Released_Bind, "OpenXRDpadBindingModifier", "set_threshold_released", 373806689,
         Runtime.Not_Null (Godot.Handle (Self)), [Threshold_Released_Argument'Address], System.Null_Address);
   end Set_Threshold_Released;

   Get_Threshold_Released_Bind : Runtime.Method_Cache;

   function Get_Threshold_Released (Self : Godot.OpenXRDpadBindingModifier.OpenXRDpadBindingModifier) return Float is
      Result : aliased Long_Float := 0.0;
   begin
      Runtime.Call (Get_Threshold_Released_Bind, "OpenXRDpadBindingModifier", "get_threshold_released", 1740695150,
         Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, Result'Address);
      return Float (Result);
   end Get_Threshold_Released;

   Set_Center_Region_Bind : Runtime.Method_Cache;

   procedure Set_Center_Region
     (Self          : Godot.OpenXRDpadBindingModifier.OpenXRDpadBindingModifier;
      Center_Region : Float) is
      Center_Region_Argument : aliased constant Long_Float := Long_Float (Center_Region);
   begin
      Runtime.Call (Set_Center_Region_Bind, "OpenXRDpadBindingModifier", "set_center_region", 373806689,
         Runtime.Not_Null (Godot.Handle (Self)), [Center_Region_Argument'Address], System.Null_Address);
   end Set_Center_Region;

   Get_Center_Region_Bind : Runtime.Method_Cache;

   function Get_Center_Region (Self : Godot.OpenXRDpadBindingModifier.OpenXRDpadBindingModifier) return Float is
      Result : aliased Long_Float := 0.0;
   begin
      Runtime.Call (Get_Center_Region_Bind, "OpenXRDpadBindingModifier", "get_center_region", 1740695150,
         Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, Result'Address);
      return Float (Result);
   end Get_Center_Region;

   Set_Wedge_Angle_Bind : Runtime.Method_Cache;

   procedure Set_Wedge_Angle (Self : Godot.OpenXRDpadBindingModifier.OpenXRDpadBindingModifier; Wedge_Angle : Float) is
      Wedge_Angle_Argument : aliased constant Long_Float := Long_Float (Wedge_Angle);
   begin
      Runtime.Call (Set_Wedge_Angle_Bind, "OpenXRDpadBindingModifier", "set_wedge_angle", 373806689,
         Runtime.Not_Null (Godot.Handle (Self)), [Wedge_Angle_Argument'Address], System.Null_Address);
   end Set_Wedge_Angle;

   Get_Wedge_Angle_Bind : Runtime.Method_Cache;

   function Get_Wedge_Angle (Self : Godot.OpenXRDpadBindingModifier.OpenXRDpadBindingModifier) return Float is
      Result : aliased Long_Float := 0.0;
   begin
      Runtime.Call (Get_Wedge_Angle_Bind, "OpenXRDpadBindingModifier", "get_wedge_angle", 1740695150,
         Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, Result'Address);
      return Float (Result);
   end Get_Wedge_Angle;

   Set_Is_Sticky_Bind : Runtime.Method_Cache;

   procedure Set_Is_Sticky (Self : Godot.OpenXRDpadBindingModifier.OpenXRDpadBindingModifier; Is_Sticky : Boolean) is
      Is_Sticky_Argument : aliased constant Interfaces.Unsigned_8 := Boolean'Pos (Is_Sticky);
   begin
      Runtime.Call (Set_Is_Sticky_Bind, "OpenXRDpadBindingModifier", "set_is_sticky", 2586408642,
         Runtime.Not_Null (Godot.Handle (Self)), [Is_Sticky_Argument'Address], System.Null_Address);
   end Set_Is_Sticky;

   Get_Is_Sticky_Bind : Runtime.Method_Cache;

   function Get_Is_Sticky (Self : Godot.OpenXRDpadBindingModifier.OpenXRDpadBindingModifier) return Boolean is
      Result : aliased Interfaces.Unsigned_8 := 0;
   begin
      Runtime.Call (Get_Is_Sticky_Bind, "OpenXRDpadBindingModifier", "get_is_sticky", 36873697,
         Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, Result'Address);
      return Result /= 0;
   end Get_Is_Sticky;

   Set_On_Haptic_Bind : Runtime.Method_Cache;

   procedure Set_On_Haptic
     (Self   : Godot.OpenXRDpadBindingModifier.OpenXRDpadBindingModifier;
      Haptic : Godot.OpenXRHapticBase.OpenXRHapticBase'Class) is
      Haptic_Argument : aliased constant System.Address := Godot.Handle (Haptic);
   begin
      Runtime.Call (Set_On_Haptic_Bind, "OpenXRDpadBindingModifier", "set_on_haptic", 2998020150,
         Runtime.Not_Null (Godot.Handle (Self)), [Haptic_Argument'Address], System.Null_Address);
   end Set_On_Haptic;

   Get_On_Haptic_Bind : Runtime.Method_Cache;

   function Get_On_Haptic
     (Self : Godot.OpenXRDpadBindingModifier.OpenXRDpadBindingModifier)
     return Godot.OpenXRHapticBase.OpenXRHapticBase'Class is
      Result : aliased System.Address := System.Null_Address;
   begin
      Runtime.Call (Get_On_Haptic_Bind, "OpenXRDpadBindingModifier", "get_on_haptic", 922310751,
         Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, Result'Address);
      return Godot.OpenXRHapticBase.OpenXRHapticBase'Class (Runtime.Wrap (Result,
         Godot.OpenXRHapticBase.OpenXRHapticBase'Tag, Owned => True));
   end Get_On_Haptic;

   Set_Off_Haptic_Bind : Runtime.Method_Cache;

   procedure Set_Off_Haptic
     (Self   : Godot.OpenXRDpadBindingModifier.OpenXRDpadBindingModifier;
      Haptic : Godot.OpenXRHapticBase.OpenXRHapticBase'Class) is
      Haptic_Argument : aliased constant System.Address := Godot.Handle (Haptic);
   begin
      Runtime.Call (Set_Off_Haptic_Bind, "OpenXRDpadBindingModifier", "set_off_haptic", 2998020150,
         Runtime.Not_Null (Godot.Handle (Self)), [Haptic_Argument'Address], System.Null_Address);
   end Set_Off_Haptic;

   Get_Off_Haptic_Bind : Runtime.Method_Cache;

   function Get_Off_Haptic
     (Self : Godot.OpenXRDpadBindingModifier.OpenXRDpadBindingModifier)
     return Godot.OpenXRHapticBase.OpenXRHapticBase'Class is
      Result : aliased System.Address := System.Null_Address;
   begin
      Runtime.Call (Get_Off_Haptic_Bind, "OpenXRDpadBindingModifier", "get_off_haptic", 922310751,
         Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, Result'Address);
      return Godot.OpenXRHapticBase.OpenXRHapticBase'Class (Runtime.Wrap (Result,
         Godot.OpenXRHapticBase.OpenXRHapticBase'Tag, Owned => True));
   end Get_Off_Haptic;

   package body Extension is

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
         Shared.Start_Class;
         if Get_Description /= null then
            Shared.Add_Virtual ("_get_description", Get_Description_Thunk'Unrestricted_Access);
         end if;
         if Get_Ip_Modification /= null then
            Shared.Add_Virtual ("_get_ip_modification", Get_Ip_Modification_Thunk'Unrestricted_Access);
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
      Runtime.Register_Class ("OpenXRDpadBindingModifier",
        Godot.OpenXRDpadBindingModifier.OpenXRDpadBindingModifier'Tag, Make'Access, Counted => True);
   end Register;

begin
   Register;
end Godot.OpenXRDpadBindingModifier;
