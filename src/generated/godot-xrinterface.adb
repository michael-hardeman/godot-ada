--  GENERATED from extension_api.json by tools/generate.py. DO NOT EDIT.
--  Regenerate with: make generate

with Godot.Runtime;
with System;
with Ada.Unchecked_Deallocation;
with System.Address_To_Access_Conversions;
with Godot.Registry;

package body Godot.XRInterface is

   pragma Warnings (Off, "use clause for type*");
   use type Interfaces.Integer_64;
   use type Interfaces.Unsigned_8;
   pragma Warnings (On, "use clause for type*");

   function Make (Handle : System.Address; Counted : Boolean) return Godot.Wrapper'Class is
   begin
      return Result : Godot.XRInterface.XRInterface do
         Godot.Wrapper (Result).Handle := Handle;
         Godot.Wrapper (Result).Counted := Counted;
      end return;
   end Make;

   Get_Name_Bind : Runtime.Method_Cache;

   function Get_Name (Self : Godot.XRInterface.XRInterface) return Godot.StringName is
      Result : aliased Godot.StringName;
   begin
      Runtime.Call (Get_Name_Bind, "XRInterface", "get_name", 2002593661, Godot.Handle (Self), Runtime.NO_ARGUMENTS,
         Result.Value.Native'Address);
      return Result;
   end Get_Name;

   Get_Capabilities_Bind : Runtime.Method_Cache;

   function Get_Capabilities (Self : Godot.XRInterface.XRInterface) return Interfaces.Unsigned_32 is
      Result : aliased Interfaces.Integer_64 := 0;
   begin
      Runtime.Call (Get_Capabilities_Bind, "XRInterface", "get_capabilities", 3905245786, Godot.Handle (Self),
         Runtime.NO_ARGUMENTS, Result'Address);
      return Interfaces.Unsigned_32 (Result);
   end Get_Capabilities;

   Is_Primary_Bind : Runtime.Method_Cache;

   function Is_Primary (Self : Godot.XRInterface.XRInterface) return Boolean is
      Result : aliased Interfaces.Unsigned_8 := 0;
   begin
      Runtime.Call (Is_Primary_Bind, "XRInterface", "is_primary", 2240911060, Godot.Handle (Self),
         Runtime.NO_ARGUMENTS, Result'Address);
      return Result /= 0;
   end Is_Primary;

   Set_Primary_Bind : Runtime.Method_Cache;

   procedure Set_Primary (Self : Godot.XRInterface.XRInterface; Primary : Boolean) is
      Primary_Argument : aliased constant Interfaces.Unsigned_8 := Boolean'Pos (Primary);
   begin
      Runtime.Call (Set_Primary_Bind, "XRInterface", "set_primary", 2586408642, Godot.Handle (Self),
         [Primary_Argument'Address], System.Null_Address);
   end Set_Primary;

   Is_Initialized_Bind : Runtime.Method_Cache;

   function Is_Initialized (Self : Godot.XRInterface.XRInterface) return Boolean is
      Result : aliased Interfaces.Unsigned_8 := 0;
   begin
      Runtime.Call (Is_Initialized_Bind, "XRInterface", "is_initialized", 36873697, Godot.Handle (Self),
         Runtime.NO_ARGUMENTS, Result'Address);
      return Result /= 0;
   end Is_Initialized;

   Initialize_Bind : Runtime.Method_Cache;

   function Initialize (Self : Godot.XRInterface.XRInterface) return Boolean is
      Result : aliased Interfaces.Unsigned_8 := 0;
   begin
      Runtime.Call (Initialize_Bind, "XRInterface", "initialize", 2240911060, Godot.Handle (Self),
         Runtime.NO_ARGUMENTS, Result'Address);
      return Result /= 0;
   end Initialize;

   Uninitialize_Bind : Runtime.Method_Cache;

   procedure Uninitialize (Self : Godot.XRInterface.XRInterface) is
   begin
      Runtime.Call (Uninitialize_Bind, "XRInterface", "uninitialize", 3218959716, Godot.Handle (Self),
         Runtime.NO_ARGUMENTS, System.Null_Address);
   end Uninitialize;

   Get_System_Info_Bind : Runtime.Method_Cache;

   function Get_System_Info (Self : Godot.XRInterface.XRInterface) return Godot.Dictionary is
      Result : aliased Godot.Dictionary;
   begin
      Runtime.Call (Get_System_Info_Bind, "XRInterface", "get_system_info", 2382534195, Godot.Handle (Self),
         Runtime.NO_ARGUMENTS, Result.Value.Native'Address);
      return Result;
   end Get_System_Info;

   Get_Tracking_Status_Bind : Runtime.Method_Cache;

   function Get_Tracking_Status (Self : Godot.XRInterface.XRInterface) return Godot.XRInterface.TrackingStatus is
      Result : aliased Interfaces.Integer_64 := 0;
   begin
      Runtime.Call (Get_Tracking_Status_Bind, "XRInterface", "get_tracking_status", 167423259, Godot.Handle (Self),
         Runtime.NO_ARGUMENTS, Result'Address);
      return Godot.XRInterface.TrackingStatus'Enum_Val (Result);
   end Get_Tracking_Status;

   Get_Render_Target_Size_Bind : Runtime.Method_Cache;

   function Get_Render_Target_Size (Self : Godot.XRInterface.XRInterface) return Godot.Vector2 is
      Result : aliased Godot.Vector2;
   begin
      Runtime.Call (Get_Render_Target_Size_Bind, "XRInterface", "get_render_target_size", 1497962370,
         Godot.Handle (Self), Runtime.NO_ARGUMENTS, Result'Address);
      return Result;
   end Get_Render_Target_Size;

   Get_View_Count_Bind : Runtime.Method_Cache;

   function Get_View_Count (Self : Godot.XRInterface.XRInterface) return Interfaces.Unsigned_32 is
      Result : aliased Interfaces.Integer_64 := 0;
   begin
      Runtime.Call (Get_View_Count_Bind, "XRInterface", "get_view_count", 2455072627, Godot.Handle (Self),
         Runtime.NO_ARGUMENTS, Result'Address);
      return Interfaces.Unsigned_32 (Result);
   end Get_View_Count;

   Trigger_Haptic_Pulse_Bind : Runtime.Method_Cache;

   procedure Trigger_Haptic_Pulse
     (Self         : Godot.XRInterface.XRInterface;
      Action_Name  : Godot.GString;
      Tracker_Name : Godot.StringName;
      Frequency    : Long_Float;
      Amplitude    : Long_Float;
      Duration_Sec : Long_Float;
      Delay_Sec    : Long_Float) is
      Frequency_Argument : aliased constant Long_Float := Frequency;
      Amplitude_Argument : aliased constant Long_Float := Amplitude;
      Duration_Sec_Argument : aliased constant Long_Float := Duration_Sec;
      Delay_Sec_Argument : aliased constant Long_Float := Delay_Sec;
   begin
      Runtime.Call (Trigger_Haptic_Pulse_Bind, "XRInterface", "trigger_haptic_pulse", 3752640163, Godot.Handle (Self),
         [Action_Name.Value.Native'Address, Tracker_Name.Value.Native'Address, Frequency_Argument'Address,
         Amplitude_Argument'Address, Duration_Sec_Argument'Address, Delay_Sec_Argument'Address], System.Null_Address);
   end Trigger_Haptic_Pulse;

   Supports_Play_Area_Mode_Bind : Runtime.Method_Cache;

   function Supports_Play_Area_Mode
     (Self : Godot.XRInterface.XRInterface;
      Mode : Godot.XRInterface.PlayAreaMode) return Boolean is
      Mode_Argument : aliased constant Interfaces.Integer_64 := Godot.XRInterface.PlayAreaMode'Enum_Rep (Mode);
      Result : aliased Interfaces.Unsigned_8 := 0;
   begin
      Runtime.Call (Supports_Play_Area_Mode_Bind, "XRInterface", "supports_play_area_mode", 3429955281,
         Godot.Handle (Self), [Mode_Argument'Address], Result'Address);
      return Result /= 0;
   end Supports_Play_Area_Mode;

   Get_Play_Area_Mode_Bind : Runtime.Method_Cache;

   function Get_Play_Area_Mode (Self : Godot.XRInterface.XRInterface) return Godot.XRInterface.PlayAreaMode is
      Result : aliased Interfaces.Integer_64 := 0;
   begin
      Runtime.Call (Get_Play_Area_Mode_Bind, "XRInterface", "get_play_area_mode", 1615132885, Godot.Handle (Self),
         Runtime.NO_ARGUMENTS, Result'Address);
      return Godot.XRInterface.PlayAreaMode'Enum_Val (Result);
   end Get_Play_Area_Mode;

   Set_Play_Area_Mode_Bind : Runtime.Method_Cache;

   function Set_Play_Area_Mode
     (Self : Godot.XRInterface.XRInterface;
      Mode : Godot.XRInterface.PlayAreaMode) return Boolean is
      Mode_Argument : aliased constant Interfaces.Integer_64 := Godot.XRInterface.PlayAreaMode'Enum_Rep (Mode);
      Result : aliased Interfaces.Unsigned_8 := 0;
   begin
      Runtime.Call (Set_Play_Area_Mode_Bind, "XRInterface", "set_play_area_mode", 3429955281, Godot.Handle (Self),
         [Mode_Argument'Address], Result'Address);
      return Result /= 0;
   end Set_Play_Area_Mode;

   Get_Play_Area_Bind : Runtime.Method_Cache;

   function Get_Play_Area (Self : Godot.XRInterface.XRInterface) return Godot.PackedVector3Array is
      Result : aliased Godot.PackedVector3Array;
   begin
      Runtime.Call (Get_Play_Area_Bind, "XRInterface", "get_play_area", 497664490, Godot.Handle (Self),
         Runtime.NO_ARGUMENTS, Result.Value.Native'Address);
      return Result;
   end Get_Play_Area;

   Get_Anchor_Detection_Is_Enabled_Bind : Runtime.Method_Cache;

   function Get_Anchor_Detection_Is_Enabled (Self : Godot.XRInterface.XRInterface) return Boolean is
      Result : aliased Interfaces.Unsigned_8 := 0;
   begin
      Runtime.Call (Get_Anchor_Detection_Is_Enabled_Bind, "XRInterface", "get_anchor_detection_is_enabled", 36873697,
         Godot.Handle (Self), Runtime.NO_ARGUMENTS, Result'Address);
      return Result /= 0;
   end Get_Anchor_Detection_Is_Enabled;

   Set_Anchor_Detection_Is_Enabled_Bind : Runtime.Method_Cache;

   procedure Set_Anchor_Detection_Is_Enabled (Self : Godot.XRInterface.XRInterface; Enable : Boolean) is
      Enable_Argument : aliased constant Interfaces.Unsigned_8 := Boolean'Pos (Enable);
   begin
      Runtime.Call (Set_Anchor_Detection_Is_Enabled_Bind, "XRInterface", "set_anchor_detection_is_enabled",
         2586408642, Godot.Handle (Self), [Enable_Argument'Address], System.Null_Address);
   end Set_Anchor_Detection_Is_Enabled;

   Get_Camera_Feed_Id_Bind : Runtime.Method_Cache;

   function Get_Camera_Feed_Id (Self : Godot.XRInterface.XRInterface) return Integer is
      Result : aliased Interfaces.Integer_64 := 0;
   begin
      Runtime.Call (Get_Camera_Feed_Id_Bind, "XRInterface", "get_camera_feed_id", 2455072627, Godot.Handle (Self),
         Runtime.NO_ARGUMENTS, Result'Address);
      return Integer (Result);
   end Get_Camera_Feed_Id;

   Is_Passthrough_Supported_Bind : Runtime.Method_Cache;

   function Is_Passthrough_Supported (Self : Godot.XRInterface.XRInterface) return Boolean is
      Result : aliased Interfaces.Unsigned_8 := 0;
   begin
      Runtime.Call (Is_Passthrough_Supported_Bind, "XRInterface", "is_passthrough_supported", 2240911060,
         Godot.Handle (Self), Runtime.NO_ARGUMENTS, Result'Address);
      return Result /= 0;
   end Is_Passthrough_Supported;

   Is_Passthrough_Enabled_Bind : Runtime.Method_Cache;

   function Is_Passthrough_Enabled (Self : Godot.XRInterface.XRInterface) return Boolean is
      Result : aliased Interfaces.Unsigned_8 := 0;
   begin
      Runtime.Call (Is_Passthrough_Enabled_Bind, "XRInterface", "is_passthrough_enabled", 2240911060,
         Godot.Handle (Self), Runtime.NO_ARGUMENTS, Result'Address);
      return Result /= 0;
   end Is_Passthrough_Enabled;

   Start_Passthrough_Bind : Runtime.Method_Cache;

   function Start_Passthrough (Self : Godot.XRInterface.XRInterface) return Boolean is
      Result : aliased Interfaces.Unsigned_8 := 0;
   begin
      Runtime.Call (Start_Passthrough_Bind, "XRInterface", "start_passthrough", 2240911060, Godot.Handle (Self),
         Runtime.NO_ARGUMENTS, Result'Address);
      return Result /= 0;
   end Start_Passthrough;

   Stop_Passthrough_Bind : Runtime.Method_Cache;

   procedure Stop_Passthrough (Self : Godot.XRInterface.XRInterface) is
   begin
      Runtime.Call (Stop_Passthrough_Bind, "XRInterface", "stop_passthrough", 3218959716, Godot.Handle (Self),
         Runtime.NO_ARGUMENTS, System.Null_Address);
   end Stop_Passthrough;

   Get_Camera_Projections_Bind : Runtime.Method_Cache;

   function Get_Camera_Projections
     (Self         : Godot.XRInterface.XRInterface;
      Tracker_Name : Godot.StringName;
      Aspect       : Long_Float;
      Near         : Long_Float;
      Far          : Long_Float) return Godot.GArray is
      Aspect_Argument : aliased constant Long_Float := Aspect;
      Near_Argument : aliased constant Long_Float := Near;
      Far_Argument : aliased constant Long_Float := Far;
      Result : aliased Godot.GArray;
   begin
      Runtime.Call (Get_Camera_Projections_Bind, "XRInterface", "get_camera_projections", 2969235509,
         Godot.Handle (Self), [Tracker_Name.Value.Native'Address, Aspect_Argument'Address, Near_Argument'Address,
         Far_Argument'Address], Result.Value.Native'Address);
      return Result;
   end Get_Camera_Projections;

   Get_Camera_Offsets_Bind : Runtime.Method_Cache;

   function Get_Camera_Offsets
     (Self         : Godot.XRInterface.XRInterface;
      Tracker_Name : Godot.StringName) return Godot.GArray is
      Result : aliased Godot.GArray;
   begin
      Runtime.Call (Get_Camera_Offsets_Bind, "XRInterface", "get_camera_offsets", 689397652, Godot.Handle (Self),
         [Tracker_Name.Value.Native'Address], Result.Value.Native'Address);
      return Result;
   end Get_Camera_Offsets;

   Get_Transform_For_View_Bind : Runtime.Method_Cache;

   function Get_Transform_For_View
     (Self          : Godot.XRInterface.XRInterface;
      View          : Interfaces.Unsigned_32;
      Cam_Transform : Godot.Transform3D) return Godot.Transform3D is
      View_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (View);
      Cam_Transform_Argument : aliased constant Godot.Transform3D := Cam_Transform;
      Result : aliased Godot.Transform3D;
   begin
      Runtime.Call (Get_Transform_For_View_Bind, "XRInterface", "get_transform_for_view", 518934792,
         Godot.Handle (Self), [View_Argument'Address, Cam_Transform_Argument'Address], Result'Address);
      return Result;
   end Get_Transform_For_View;

   Get_Projection_For_View_Bind : Runtime.Method_Cache;

   function Get_Projection_For_View
     (Self   : Godot.XRInterface.XRInterface;
      View   : Interfaces.Unsigned_32;
      Aspect : Long_Float;
      Near   : Long_Float;
      Far    : Long_Float) return Godot.Projection is
      View_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (View);
      Aspect_Argument : aliased constant Long_Float := Aspect;
      Near_Argument : aliased constant Long_Float := Near;
      Far_Argument : aliased constant Long_Float := Far;
      Result : aliased Godot.Projection;
   begin
      Runtime.Call (Get_Projection_For_View_Bind, "XRInterface", "get_projection_for_view", 3766090294,
         Godot.Handle (Self), [View_Argument'Address, Aspect_Argument'Address, Near_Argument'Address,
         Far_Argument'Address], Result'Address);
      return Result;
   end Get_Projection_For_View;

   Get_Supported_Environment_Blend_Modes_Bind : Runtime.Method_Cache;

   function Get_Supported_Environment_Blend_Modes (Self : Godot.XRInterface.XRInterface) return Godot.GArray is
      Result : aliased Godot.GArray;
   begin
      Runtime.Call (Get_Supported_Environment_Blend_Modes_Bind, "XRInterface",
         "get_supported_environment_blend_modes", 2915620761, Godot.Handle (Self), Runtime.NO_ARGUMENTS,
         Result.Value.Native'Address);
      return Result;
   end Get_Supported_Environment_Blend_Modes;

   Set_Environment_Blend_Mode_Bind : Runtime.Method_Cache;

   function Set_Environment_Blend_Mode
     (Self : Godot.XRInterface.XRInterface;
      Mode : Godot.XRInterface.EnvironmentBlendMode) return Boolean is
      Mode_Argument : aliased constant Interfaces.Integer_64 := Godot.XRInterface.EnvironmentBlendMode'Enum_Rep (Mode);
      Result : aliased Interfaces.Unsigned_8 := 0;
   begin
      Runtime.Call (Set_Environment_Blend_Mode_Bind, "XRInterface", "set_environment_blend_mode", 551152418,
         Godot.Handle (Self), [Mode_Argument'Address], Result'Address);
      return Result /= 0;
   end Set_Environment_Blend_Mode;

   Get_Environment_Blend_Mode_Bind : Runtime.Method_Cache;

   function Get_Environment_Blend_Mode
     (Self : Godot.XRInterface.XRInterface) return Godot.XRInterface.EnvironmentBlendMode is
      Result : aliased Interfaces.Integer_64 := 0;
   begin
      Runtime.Call (Get_Environment_Blend_Mode_Bind, "XRInterface", "get_environment_blend_mode", 1984334071,
         Godot.Handle (Self), Runtime.NO_ARGUMENTS, Result'Address);
      return Godot.XRInterface.EnvironmentBlendMode'Enum_Val (Result);
   end Get_Environment_Blend_Mode;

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
         Class := Registry.New_Class (Name, "XRInterface", New_Instance'Unrestricted_Access,
           Free_Instance'Unrestricted_Access, Runs_In_Editor);
         Registry.Register (Class);
      end Register;

      function Get (Item : Godot.Wrapper'Class) return access Extended is
        (Conversions.To_Pointer (Registry.Instance_Of (Godot.Handle (Item), Class)));

   end Extension;

   procedure Register is
   begin
      Runtime.Register_Class ("XRInterface", Godot.XRInterface.XRInterface'Tag, Make'Access);
   end Register;

begin
   Register;
end Godot.XRInterface;
