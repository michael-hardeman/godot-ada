--  GENERATED from extension_api.json by tools/generate.py. DO NOT EDIT.
--  Regenerate with: make generate

with Godot.Runtime;
with Godot.XRControllerTracker;
with Interfaces;
with System;
with Ada.Unchecked_Deallocation;
with System.Address_To_Access_Conversions;
with Godot.Registry;

package body Godot.WebXRInterface is

   pragma Warnings (Off, "use clause for type*");
   use type Interfaces.Integer_64;
   use type Interfaces.Unsigned_8;
   pragma Warnings (On, "use clause for type*");

   function Make (Handle : System.Address; Counted : Boolean) return Godot.Wrapper'Class is
   begin
      return Result : Godot.WebXRInterface.WebXRInterface do
         Godot.Wrapper (Result).Handle := Handle;
         Godot.Wrapper (Result).Counted := Counted;
      end return;
   end Make;

   Is_Session_Supported_Bind : Runtime.Method_Cache;

   procedure Is_Session_Supported (Self : Godot.WebXRInterface.WebXRInterface; Session_Mode : Godot.GString) is
   begin
      Runtime.Call (Is_Session_Supported_Bind, "WebXRInterface", "is_session_supported", 83702148,
         Godot.Handle (Self), [Session_Mode.Value.Native'Address], System.Null_Address);
   end Is_Session_Supported;

   Set_Session_Mode_Bind : Runtime.Method_Cache;

   procedure Set_Session_Mode (Self : Godot.WebXRInterface.WebXRInterface; Session_Mode : Godot.GString) is
   begin
      Runtime.Call (Set_Session_Mode_Bind, "WebXRInterface", "set_session_mode", 83702148, Godot.Handle (Self),
         [Session_Mode.Value.Native'Address], System.Null_Address);
   end Set_Session_Mode;

   Get_Session_Mode_Bind : Runtime.Method_Cache;

   function Get_Session_Mode (Self : Godot.WebXRInterface.WebXRInterface) return Godot.GString is
      Result : aliased Godot.GString;
   begin
      Runtime.Call (Get_Session_Mode_Bind, "WebXRInterface", "get_session_mode", 201670096, Godot.Handle (Self),
         Runtime.NO_ARGUMENTS, Result.Value.Native'Address);
      return Result;
   end Get_Session_Mode;

   Set_Required_Features_Bind : Runtime.Method_Cache;

   procedure Set_Required_Features (Self : Godot.WebXRInterface.WebXRInterface; Required_Features : Godot.GString) is
   begin
      Runtime.Call (Set_Required_Features_Bind, "WebXRInterface", "set_required_features", 83702148,
         Godot.Handle (Self), [Required_Features.Value.Native'Address], System.Null_Address);
   end Set_Required_Features;

   Get_Required_Features_Bind : Runtime.Method_Cache;

   function Get_Required_Features (Self : Godot.WebXRInterface.WebXRInterface) return Godot.GString is
      Result : aliased Godot.GString;
   begin
      Runtime.Call (Get_Required_Features_Bind, "WebXRInterface", "get_required_features", 201670096,
         Godot.Handle (Self), Runtime.NO_ARGUMENTS, Result.Value.Native'Address);
      return Result;
   end Get_Required_Features;

   Set_Optional_Features_Bind : Runtime.Method_Cache;

   procedure Set_Optional_Features (Self : Godot.WebXRInterface.WebXRInterface; Optional_Features : Godot.GString) is
   begin
      Runtime.Call (Set_Optional_Features_Bind, "WebXRInterface", "set_optional_features", 83702148,
         Godot.Handle (Self), [Optional_Features.Value.Native'Address], System.Null_Address);
   end Set_Optional_Features;

   Get_Optional_Features_Bind : Runtime.Method_Cache;

   function Get_Optional_Features (Self : Godot.WebXRInterface.WebXRInterface) return Godot.GString is
      Result : aliased Godot.GString;
   begin
      Runtime.Call (Get_Optional_Features_Bind, "WebXRInterface", "get_optional_features", 201670096,
         Godot.Handle (Self), Runtime.NO_ARGUMENTS, Result.Value.Native'Address);
      return Result;
   end Get_Optional_Features;

   Get_Reference_Space_Type_Bind : Runtime.Method_Cache;

   function Get_Reference_Space_Type (Self : Godot.WebXRInterface.WebXRInterface) return Godot.GString is
      Result : aliased Godot.GString;
   begin
      Runtime.Call (Get_Reference_Space_Type_Bind, "WebXRInterface", "get_reference_space_type", 201670096,
         Godot.Handle (Self), Runtime.NO_ARGUMENTS, Result.Value.Native'Address);
      return Result;
   end Get_Reference_Space_Type;

   Get_Enabled_Features_Bind : Runtime.Method_Cache;

   function Get_Enabled_Features (Self : Godot.WebXRInterface.WebXRInterface) return Godot.GString is
      Result : aliased Godot.GString;
   begin
      Runtime.Call (Get_Enabled_Features_Bind, "WebXRInterface", "get_enabled_features", 201670096,
         Godot.Handle (Self), Runtime.NO_ARGUMENTS, Result.Value.Native'Address);
      return Result;
   end Get_Enabled_Features;

   Set_Requested_Reference_Space_Types_Bind : Runtime.Method_Cache;

   procedure Set_Requested_Reference_Space_Types
     (Self                            : Godot.WebXRInterface.WebXRInterface;
      Requested_Reference_Space_Types : Godot.GString) is
   begin
      Runtime.Call (Set_Requested_Reference_Space_Types_Bind, "WebXRInterface", "set_requested_reference_space_types",
         83702148, Godot.Handle (Self), [Requested_Reference_Space_Types.Value.Native'Address], System.Null_Address);
   end Set_Requested_Reference_Space_Types;

   Get_Requested_Reference_Space_Types_Bind : Runtime.Method_Cache;

   function Get_Requested_Reference_Space_Types (Self : Godot.WebXRInterface.WebXRInterface) return Godot.GString is
      Result : aliased Godot.GString;
   begin
      Runtime.Call (Get_Requested_Reference_Space_Types_Bind, "WebXRInterface", "get_requested_reference_space_types",
         201670096, Godot.Handle (Self), Runtime.NO_ARGUMENTS, Result.Value.Native'Address);
      return Result;
   end Get_Requested_Reference_Space_Types;

   Set_Disable_Webxr_Layers_Bind : Runtime.Method_Cache;

   procedure Set_Disable_Webxr_Layers (Self : Godot.WebXRInterface.WebXRInterface; Disable : Boolean) is
      Disable_Argument : aliased constant Interfaces.Unsigned_8 := Boolean'Pos (Disable);
   begin
      Runtime.Call (Set_Disable_Webxr_Layers_Bind, "WebXRInterface", "set_disable_webxr_layers", 2586408642,
         Godot.Handle (Self), [Disable_Argument'Address], System.Null_Address);
   end Set_Disable_Webxr_Layers;

   Get_Disable_Webxr_Layers_Bind : Runtime.Method_Cache;

   function Get_Disable_Webxr_Layers (Self : Godot.WebXRInterface.WebXRInterface) return Boolean is
      Result : aliased Interfaces.Unsigned_8 := 0;
   begin
      Runtime.Call (Get_Disable_Webxr_Layers_Bind, "WebXRInterface", "get_disable_webxr_layers", 36873697,
         Godot.Handle (Self), Runtime.NO_ARGUMENTS, Result'Address);
      return Result /= 0;
   end Get_Disable_Webxr_Layers;

   Is_Input_Source_Active_Bind : Runtime.Method_Cache;

   function Is_Input_Source_Active
     (Self            : Godot.WebXRInterface.WebXRInterface;
      Input_Source_Id : Integer) return Boolean is
      Input_Source_Id_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Input_Source_Id);
      Result : aliased Interfaces.Unsigned_8 := 0;
   begin
      Runtime.Call (Is_Input_Source_Active_Bind, "WebXRInterface", "is_input_source_active", 1116898809,
         Godot.Handle (Self), [Input_Source_Id_Argument'Address], Result'Address);
      return Result /= 0;
   end Is_Input_Source_Active;

   Get_Input_Source_Tracker_Bind : Runtime.Method_Cache;

   function Get_Input_Source_Tracker
     (Self            : Godot.WebXRInterface.WebXRInterface;
      Input_Source_Id : Integer) return Godot.XRControllerTracker.XRControllerTracker'Class is
      Input_Source_Id_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Input_Source_Id);
      Result : aliased System.Address := System.Null_Address;
   begin
      Runtime.Call (Get_Input_Source_Tracker_Bind, "WebXRInterface", "get_input_source_tracker", 399776966,
         Godot.Handle (Self), [Input_Source_Id_Argument'Address], Result'Address);
      return Godot.XRControllerTracker.XRControllerTracker'Class (Runtime.Wrap (Result,
         Godot.XRControllerTracker.XRControllerTracker'Tag, Counted => True, Owned => True));
   end Get_Input_Source_Tracker;

   Get_Input_Source_Target_Ray_Mode_Bind : Runtime.Method_Cache;

   function Get_Input_Source_Target_Ray_Mode
     (Self            : Godot.WebXRInterface.WebXRInterface;
      Input_Source_Id : Integer) return Godot.WebXRInterface.TargetRayMode is
      Input_Source_Id_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Input_Source_Id);
      Result : aliased Interfaces.Integer_64 := 0;
   begin
      Runtime.Call (Get_Input_Source_Target_Ray_Mode_Bind, "WebXRInterface", "get_input_source_target_ray_mode",
         2852387453, Godot.Handle (Self), [Input_Source_Id_Argument'Address], Result'Address);
      return Godot.WebXRInterface.TargetRayMode'Enum_Val (Result);
   end Get_Input_Source_Target_Ray_Mode;

   Get_Visibility_State_Bind : Runtime.Method_Cache;

   function Get_Visibility_State (Self : Godot.WebXRInterface.WebXRInterface) return Godot.GString is
      Result : aliased Godot.GString;
   begin
      Runtime.Call (Get_Visibility_State_Bind, "WebXRInterface", "get_visibility_state", 201670096,
         Godot.Handle (Self), Runtime.NO_ARGUMENTS, Result.Value.Native'Address);
      return Result;
   end Get_Visibility_State;

   Get_Display_Refresh_Rate_Bind : Runtime.Method_Cache;

   function Get_Display_Refresh_Rate (Self : Godot.WebXRInterface.WebXRInterface) return Float is
      Result : aliased Long_Float := 0.0;
   begin
      Runtime.Call (Get_Display_Refresh_Rate_Bind, "WebXRInterface", "get_display_refresh_rate", 1740695150,
         Godot.Handle (Self), Runtime.NO_ARGUMENTS, Result'Address);
      return Float (Result);
   end Get_Display_Refresh_Rate;

   Set_Display_Refresh_Rate_Bind : Runtime.Method_Cache;

   procedure Set_Display_Refresh_Rate (Self : Godot.WebXRInterface.WebXRInterface; Refresh_Rate : Float) is
      Refresh_Rate_Argument : aliased constant Long_Float := Long_Float (Refresh_Rate);
   begin
      Runtime.Call (Set_Display_Refresh_Rate_Bind, "WebXRInterface", "set_display_refresh_rate", 373806689,
         Godot.Handle (Self), [Refresh_Rate_Argument'Address], System.Null_Address);
   end Set_Display_Refresh_Rate;

   Get_Available_Display_Refresh_Rates_Bind : Runtime.Method_Cache;

   function Get_Available_Display_Refresh_Rates (Self : Godot.WebXRInterface.WebXRInterface) return Godot.GArray is
      Result : aliased Godot.GArray;
   begin
      Runtime.Call (Get_Available_Display_Refresh_Rates_Bind, "WebXRInterface", "get_available_display_refresh_rates",
         3995934104, Godot.Handle (Self), Runtime.NO_ARGUMENTS, Result.Value.Native'Address);
      return Result;
   end Get_Available_Display_Refresh_Rates;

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


      procedure Register is
      begin
         Class := Registry.New_Class (Name, "WebXRInterface", New_Instance'Unrestricted_Access,
           Free_Instance'Unrestricted_Access, Runs_In_Editor);
         Registry.Register (Class);
      end Register;

      function Get (Item : Godot.Wrapper'Class) return access Extended is
        (Conversions.To_Pointer (Registry.Instance_Of (Godot.Handle (Item), Class)));

   end Extension;

   procedure Register is
   begin
      Runtime.Register_Class ("WebXRInterface", Godot.WebXRInterface.WebXRInterface'Tag, Make'Access);
   end Register;

begin
   Register;
end Godot.WebXRInterface;
