--  GENERATED from extension_api.json by tools/generate.py. DO NOT EDIT.
--  Regenerate with: make generate

with Godot.Runtime;
with System;
with Ada.Unchecked_Deallocation;
with System.Address_To_Access_Conversions;
with Godot.Registry;

package body Godot.OpenXRInterface is

   pragma Warnings (Off, "use clause for type*");
   use type Interfaces.Integer_64;
   use type Interfaces.Unsigned_8;
   pragma Warnings (On, "use clause for type*");

   function Make (Handle : System.Address; Counted : Boolean) return Godot.Wrapper'Class is
   begin
      return Result : Godot.OpenXRInterface.OpenXRInterface do
         Godot.Wrapper (Result).Handle := Handle;
         Godot.Wrapper (Result).Counted := Counted;
      end return;
   end Make;

   function Create return OpenXRInterface'Class is
   begin
      return OpenXRInterface'Class (Runtime.Construct_Object ("OpenXRInterface", OpenXRInterface'Tag));
   end Create;

   Get_Session_State_Bind : Runtime.Method_Cache;

   function Get_Session_State
     (Self : Godot.OpenXRInterface.OpenXRInterface) return Godot.OpenXRInterface.SessionState is
      Result : aliased Interfaces.Integer_64 := 0;
   begin
      Runtime.Call (Get_Session_State_Bind, "OpenXRInterface", "get_session_state", 896364779,
         Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, Result'Address);
      return Godot.OpenXRInterface.SessionState'Enum_Val (Result);
   end Get_Session_State;

   Is_User_Presence_Supported_Bind : Runtime.Method_Cache;

   function Is_User_Presence_Supported (Self : Godot.OpenXRInterface.OpenXRInterface) return Boolean is
      Result : aliased Interfaces.Unsigned_8 := 0;
   begin
      Runtime.Call (Is_User_Presence_Supported_Bind, "OpenXRInterface", "is_user_presence_supported", 36873697,
         Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, Result'Address);
      return Result /= 0;
   end Is_User_Presence_Supported;

   Is_User_Present_Bind : Runtime.Method_Cache;

   function Is_User_Present (Self : Godot.OpenXRInterface.OpenXRInterface) return Boolean is
      Result : aliased Interfaces.Unsigned_8 := 0;
   begin
      Runtime.Call (Is_User_Present_Bind, "OpenXRInterface", "is_user_present", 36873697,
         Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, Result'Address);
      return Result /= 0;
   end Is_User_Present;

   Get_Active_View_Configuration_Bind : Runtime.Method_Cache;

   function Get_Active_View_Configuration
     (Self : Godot.OpenXRInterface.OpenXRInterface) return Godot.OpenXRInterface.ViewConfiguration is
      Result : aliased Interfaces.Integer_64 := 0;
   begin
      Runtime.Call (Get_Active_View_Configuration_Bind, "OpenXRInterface", "get_active_view_configuration",
         3905272016, Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, Result'Address);
      return Godot.OpenXRInterface.ViewConfiguration'Enum_Val (Result);
   end Get_Active_View_Configuration;

   Get_Display_Refresh_Rate_Bind : Runtime.Method_Cache;

   function Get_Display_Refresh_Rate (Self : Godot.OpenXRInterface.OpenXRInterface) return Float is
      Result : aliased Long_Float := 0.0;
   begin
      Runtime.Call (Get_Display_Refresh_Rate_Bind, "OpenXRInterface", "get_display_refresh_rate", 1740695150,
         Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, Result'Address);
      return Float (Result);
   end Get_Display_Refresh_Rate;

   Set_Display_Refresh_Rate_Bind : Runtime.Method_Cache;

   procedure Set_Display_Refresh_Rate (Self : Godot.OpenXRInterface.OpenXRInterface; Refresh_Rate : Float) is
      Refresh_Rate_Argument : aliased constant Long_Float := Long_Float (Refresh_Rate);
   begin
      Runtime.Call (Set_Display_Refresh_Rate_Bind, "OpenXRInterface", "set_display_refresh_rate", 373806689,
         Runtime.Not_Null (Godot.Handle (Self)), [Refresh_Rate_Argument'Address], System.Null_Address);
   end Set_Display_Refresh_Rate;

   Get_Recommended_Target_Size_Bind : Runtime.Method_Cache;

   function Get_Recommended_Target_Size (Self : Godot.OpenXRInterface.OpenXRInterface) return Godot.Vector2 is
      Result : aliased Godot.Vector2;
   begin
      Runtime.Call (Get_Recommended_Target_Size_Bind, "OpenXRInterface", "get_recommended_target_size", 3341600327,
         Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, Result'Address);
      return Result;
   end Get_Recommended_Target_Size;

   Get_Render_Target_Size_Multiplier_Bind : Runtime.Method_Cache;

   function Get_Render_Target_Size_Multiplier (Self : Godot.OpenXRInterface.OpenXRInterface) return Long_Float is
      Result : aliased Long_Float := 0.0;
   begin
      Runtime.Call (Get_Render_Target_Size_Multiplier_Bind, "OpenXRInterface", "get_render_target_size_multiplier",
         1740695150, Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, Result'Address);
      return Result;
   end Get_Render_Target_Size_Multiplier;

   Set_Render_Target_Size_Multiplier_Bind : Runtime.Method_Cache;

   procedure Set_Render_Target_Size_Multiplier
     (Self       : Godot.OpenXRInterface.OpenXRInterface;
      Multiplier : Long_Float) is
      Multiplier_Argument : aliased constant Long_Float := Multiplier;
   begin
      Runtime.Call (Set_Render_Target_Size_Multiplier_Bind, "OpenXRInterface", "set_render_target_size_multiplier",
         373806689, Runtime.Not_Null (Godot.Handle (Self)), [Multiplier_Argument'Address], System.Null_Address);
   end Set_Render_Target_Size_Multiplier;

   Is_Foveation_Supported_Bind : Runtime.Method_Cache;

   function Is_Foveation_Supported (Self : Godot.OpenXRInterface.OpenXRInterface) return Boolean is
      Result : aliased Interfaces.Unsigned_8 := 0;
   begin
      Runtime.Call (Is_Foveation_Supported_Bind, "OpenXRInterface", "is_foveation_supported", 36873697,
         Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, Result'Address);
      return Result /= 0;
   end Is_Foveation_Supported;

   Get_Foveation_Level_Bind : Runtime.Method_Cache;

   function Get_Foveation_Level (Self : Godot.OpenXRInterface.OpenXRInterface) return Integer is
      Result : aliased Interfaces.Integer_64 := 0;
   begin
      Runtime.Call (Get_Foveation_Level_Bind, "OpenXRInterface", "get_foveation_level", 3905245786,
         Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, Result'Address);
      return Integer (Result);
   end Get_Foveation_Level;

   Set_Foveation_Level_Bind : Runtime.Method_Cache;

   procedure Set_Foveation_Level (Self : Godot.OpenXRInterface.OpenXRInterface; Foveation_Level : Integer) is
      Foveation_Level_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Foveation_Level);
   begin
      Runtime.Call (Set_Foveation_Level_Bind, "OpenXRInterface", "set_foveation_level", 1286410249,
         Runtime.Not_Null (Godot.Handle (Self)), [Foveation_Level_Argument'Address], System.Null_Address);
   end Set_Foveation_Level;

   Get_Foveation_Dynamic_Bind : Runtime.Method_Cache;

   function Get_Foveation_Dynamic (Self : Godot.OpenXRInterface.OpenXRInterface) return Boolean is
      Result : aliased Interfaces.Unsigned_8 := 0;
   begin
      Runtime.Call (Get_Foveation_Dynamic_Bind, "OpenXRInterface", "get_foveation_dynamic", 36873697,
         Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, Result'Address);
      return Result /= 0;
   end Get_Foveation_Dynamic;

   Set_Foveation_Dynamic_Bind : Runtime.Method_Cache;

   procedure Set_Foveation_Dynamic (Self : Godot.OpenXRInterface.OpenXRInterface; Foveation_Dynamic : Boolean) is
      Foveation_Dynamic_Argument : aliased constant Interfaces.Unsigned_8 := Boolean'Pos (Foveation_Dynamic);
   begin
      Runtime.Call (Set_Foveation_Dynamic_Bind, "OpenXRInterface", "set_foveation_dynamic", 2586408642,
         Runtime.Not_Null (Godot.Handle (Self)), [Foveation_Dynamic_Argument'Address], System.Null_Address);
   end Set_Foveation_Dynamic;

   Get_Foveation_With_Subsampled_Images_Bind : Runtime.Method_Cache;

   function Get_Foveation_With_Subsampled_Images (Self : Godot.OpenXRInterface.OpenXRInterface) return Boolean is
      Result : aliased Interfaces.Unsigned_8 := 0;
   begin
      Runtime.Call (Get_Foveation_With_Subsampled_Images_Bind, "OpenXRInterface",
         "get_foveation_with_subsampled_images", 36873697, Runtime.Not_Null (Godot.Handle (Self)),
         Runtime.NO_ARGUMENTS, Result'Address);
      return Result /= 0;
   end Get_Foveation_With_Subsampled_Images;

   Set_Foveation_With_Subsampled_Images_Bind : Runtime.Method_Cache;

   procedure Set_Foveation_With_Subsampled_Images (Self : Godot.OpenXRInterface.OpenXRInterface; Enabled : Boolean) is
      Enabled_Argument : aliased constant Interfaces.Unsigned_8 := Boolean'Pos (Enabled);
   begin
      Runtime.Call (Set_Foveation_With_Subsampled_Images_Bind, "OpenXRInterface",
         "set_foveation_with_subsampled_images", 2586408642, Runtime.Not_Null (Godot.Handle (Self)),
         [Enabled_Argument'Address], System.Null_Address);
   end Set_Foveation_With_Subsampled_Images;

   Is_Action_Set_Active_Bind : Runtime.Method_Cache;

   function Is_Action_Set_Active (Self : Godot.OpenXRInterface.OpenXRInterface; Name : Godot.GString) return Boolean is
      Result : aliased Interfaces.Unsigned_8 := 0;
   begin
      Runtime.Call (Is_Action_Set_Active_Bind, "OpenXRInterface", "is_action_set_active", 3927539163,
         Runtime.Not_Null (Godot.Handle (Self)), [Name.Value.Native'Address], Result'Address);
      return Result /= 0;
   end Is_Action_Set_Active;

   Set_Action_Set_Active_Bind : Runtime.Method_Cache;

   procedure Set_Action_Set_Active
     (Self   : Godot.OpenXRInterface.OpenXRInterface;
      Name   : Godot.GString;
      Active : Boolean) is
      Active_Argument : aliased constant Interfaces.Unsigned_8 := Boolean'Pos (Active);
   begin
      Runtime.Call (Set_Action_Set_Active_Bind, "OpenXRInterface", "set_action_set_active", 2678287736,
         Runtime.Not_Null (Godot.Handle (Self)), [Name.Value.Native'Address, Active_Argument'Address],
         System.Null_Address);
   end Set_Action_Set_Active;

   Get_Action_Sets_Bind : Runtime.Method_Cache;

   function Get_Action_Sets (Self : Godot.OpenXRInterface.OpenXRInterface) return Godot.GArray is
      Result : aliased Godot.GArray;
   begin
      Runtime.Call (Get_Action_Sets_Bind, "OpenXRInterface", "get_action_sets", 3995934104,
         Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, Result.Value.Native'Address);
      return Result;
   end Get_Action_Sets;

   Get_Available_Display_Refresh_Rates_Bind : Runtime.Method_Cache;

   function Get_Available_Display_Refresh_Rates (Self : Godot.OpenXRInterface.OpenXRInterface) return Godot.GArray is
      Result : aliased Godot.GArray;
   begin
      Runtime.Call (Get_Available_Display_Refresh_Rates_Bind, "OpenXRInterface",
         "get_available_display_refresh_rates", 3995934104, Runtime.Not_Null (Godot.Handle (Self)),
         Runtime.NO_ARGUMENTS, Result.Value.Native'Address);
      return Result;
   end Get_Available_Display_Refresh_Rates;

   Set_Motion_Range_Bind : Runtime.Method_Cache;

   procedure Set_Motion_Range
     (Self         : Godot.OpenXRInterface.OpenXRInterface;
      Hand_Value   : Godot.OpenXRInterface.Hand;
      Motion_Range : Godot.OpenXRInterface.HandMotionRange) is
      Hand_Value_Argument : aliased constant Interfaces.Integer_64 := Godot.OpenXRInterface.Hand'Enum_Rep (Hand_Value);
      Motion_Range_Argument : aliased constant Interfaces.Integer_64 :=
        Godot.OpenXRInterface.HandMotionRange'Enum_Rep (Motion_Range);
   begin
      Runtime.Call (Set_Motion_Range_Bind, "OpenXRInterface", "set_motion_range", 855158159,
         Runtime.Not_Null (Godot.Handle (Self)), [Hand_Value_Argument'Address, Motion_Range_Argument'Address],
         System.Null_Address);
   end Set_Motion_Range;

   Get_Motion_Range_Bind : Runtime.Method_Cache;

   function Get_Motion_Range
     (Self       : Godot.OpenXRInterface.OpenXRInterface;
      Hand_Value : Godot.OpenXRInterface.Hand) return Godot.OpenXRInterface.HandMotionRange is
      Hand_Value_Argument : aliased constant Interfaces.Integer_64 := Godot.OpenXRInterface.Hand'Enum_Rep (Hand_Value);
      Result : aliased Interfaces.Integer_64 := 0;
   begin
      Runtime.Call (Get_Motion_Range_Bind, "OpenXRInterface", "get_motion_range", 3955838114,
         Runtime.Not_Null (Godot.Handle (Self)), [Hand_Value_Argument'Address], Result'Address);
      return Godot.OpenXRInterface.HandMotionRange'Enum_Val (Result);
   end Get_Motion_Range;

   Get_Hand_Tracking_Source_Bind : Runtime.Method_Cache;

   function Get_Hand_Tracking_Source
     (Self       : Godot.OpenXRInterface.OpenXRInterface;
      Hand_Value : Godot.OpenXRInterface.Hand) return Godot.OpenXRInterface.HandTrackedSource is
      Hand_Value_Argument : aliased constant Interfaces.Integer_64 := Godot.OpenXRInterface.Hand'Enum_Rep (Hand_Value);
      Result : aliased Interfaces.Integer_64 := 0;
   begin
      Runtime.Call (Get_Hand_Tracking_Source_Bind, "OpenXRInterface", "get_hand_tracking_source", 4092421202,
         Runtime.Not_Null (Godot.Handle (Self)), [Hand_Value_Argument'Address], Result'Address);
      return Godot.OpenXRInterface.HandTrackedSource'Enum_Val (Result);
   end Get_Hand_Tracking_Source;

   Get_Hand_Joint_Flags_Bind : Runtime.Method_Cache;

   function Get_Hand_Joint_Flags
     (Self       : Godot.OpenXRInterface.OpenXRInterface;
      Hand_Value : Godot.OpenXRInterface.Hand;
      Joint      : Godot.OpenXRInterface.HandJoints) return Godot.OpenXRInterface.HandJointFlags is
      Hand_Value_Argument : aliased constant Interfaces.Integer_64 := Godot.OpenXRInterface.Hand'Enum_Rep (Hand_Value);
      Joint_Argument : aliased constant Interfaces.Integer_64 := Godot.OpenXRInterface.HandJoints'Enum_Rep (Joint);
      Result : aliased Interfaces.Integer_64 := 0;
   begin
      Runtime.Call (Get_Hand_Joint_Flags_Bind, "OpenXRInterface", "get_hand_joint_flags", 720567706,
         Runtime.Not_Null (Godot.Handle (Self)), [Hand_Value_Argument'Address, Joint_Argument'Address], Result'Address);
      return Godot.OpenXRInterface.HandJointFlags (Runtime.To_Unsigned_64 (Result));
   end Get_Hand_Joint_Flags;

   Get_Hand_Joint_Rotation_Bind : Runtime.Method_Cache;

   function Get_Hand_Joint_Rotation
     (Self       : Godot.OpenXRInterface.OpenXRInterface;
      Hand_Value : Godot.OpenXRInterface.Hand;
      Joint      : Godot.OpenXRInterface.HandJoints) return Godot.Quaternion is
      Hand_Value_Argument : aliased constant Interfaces.Integer_64 := Godot.OpenXRInterface.Hand'Enum_Rep (Hand_Value);
      Joint_Argument : aliased constant Interfaces.Integer_64 := Godot.OpenXRInterface.HandJoints'Enum_Rep (Joint);
      Result : aliased Godot.Quaternion;
   begin
      Runtime.Call (Get_Hand_Joint_Rotation_Bind, "OpenXRInterface", "get_hand_joint_rotation", 1974618321,
         Runtime.Not_Null (Godot.Handle (Self)), [Hand_Value_Argument'Address, Joint_Argument'Address], Result'Address);
      return Result;
   end Get_Hand_Joint_Rotation;

   Get_Hand_Joint_Position_Bind : Runtime.Method_Cache;

   function Get_Hand_Joint_Position
     (Self       : Godot.OpenXRInterface.OpenXRInterface;
      Hand_Value : Godot.OpenXRInterface.Hand;
      Joint      : Godot.OpenXRInterface.HandJoints) return Godot.Vector3 is
      Hand_Value_Argument : aliased constant Interfaces.Integer_64 := Godot.OpenXRInterface.Hand'Enum_Rep (Hand_Value);
      Joint_Argument : aliased constant Interfaces.Integer_64 := Godot.OpenXRInterface.HandJoints'Enum_Rep (Joint);
      Result : aliased Godot.Vector3;
   begin
      Runtime.Call (Get_Hand_Joint_Position_Bind, "OpenXRInterface", "get_hand_joint_position", 3529194242,
         Runtime.Not_Null (Godot.Handle (Self)), [Hand_Value_Argument'Address, Joint_Argument'Address], Result'Address);
      return Result;
   end Get_Hand_Joint_Position;

   Get_Hand_Joint_Radius_Bind : Runtime.Method_Cache;

   function Get_Hand_Joint_Radius
     (Self       : Godot.OpenXRInterface.OpenXRInterface;
      Hand_Value : Godot.OpenXRInterface.Hand;
      Joint      : Godot.OpenXRInterface.HandJoints) return Float is
      Hand_Value_Argument : aliased constant Interfaces.Integer_64 := Godot.OpenXRInterface.Hand'Enum_Rep (Hand_Value);
      Joint_Argument : aliased constant Interfaces.Integer_64 := Godot.OpenXRInterface.HandJoints'Enum_Rep (Joint);
      Result : aliased Long_Float := 0.0;
   begin
      Runtime.Call (Get_Hand_Joint_Radius_Bind, "OpenXRInterface", "get_hand_joint_radius", 901522724,
         Runtime.Not_Null (Godot.Handle (Self)), [Hand_Value_Argument'Address, Joint_Argument'Address], Result'Address);
      return Float (Result);
   end Get_Hand_Joint_Radius;

   Get_Hand_Joint_Linear_Velocity_Bind : Runtime.Method_Cache;

   function Get_Hand_Joint_Linear_Velocity
     (Self       : Godot.OpenXRInterface.OpenXRInterface;
      Hand_Value : Godot.OpenXRInterface.Hand;
      Joint      : Godot.OpenXRInterface.HandJoints) return Godot.Vector3 is
      Hand_Value_Argument : aliased constant Interfaces.Integer_64 := Godot.OpenXRInterface.Hand'Enum_Rep (Hand_Value);
      Joint_Argument : aliased constant Interfaces.Integer_64 := Godot.OpenXRInterface.HandJoints'Enum_Rep (Joint);
      Result : aliased Godot.Vector3;
   begin
      Runtime.Call (Get_Hand_Joint_Linear_Velocity_Bind, "OpenXRInterface", "get_hand_joint_linear_velocity",
         3529194242, Runtime.Not_Null (Godot.Handle (Self)), [Hand_Value_Argument'Address, Joint_Argument'Address],
         Result'Address);
      return Result;
   end Get_Hand_Joint_Linear_Velocity;

   Get_Hand_Joint_Angular_Velocity_Bind : Runtime.Method_Cache;

   function Get_Hand_Joint_Angular_Velocity
     (Self       : Godot.OpenXRInterface.OpenXRInterface;
      Hand_Value : Godot.OpenXRInterface.Hand;
      Joint      : Godot.OpenXRInterface.HandJoints) return Godot.Vector3 is
      Hand_Value_Argument : aliased constant Interfaces.Integer_64 := Godot.OpenXRInterface.Hand'Enum_Rep (Hand_Value);
      Joint_Argument : aliased constant Interfaces.Integer_64 := Godot.OpenXRInterface.HandJoints'Enum_Rep (Joint);
      Result : aliased Godot.Vector3;
   begin
      Runtime.Call (Get_Hand_Joint_Angular_Velocity_Bind, "OpenXRInterface", "get_hand_joint_angular_velocity",
         3529194242, Runtime.Not_Null (Godot.Handle (Self)), [Hand_Value_Argument'Address, Joint_Argument'Address],
         Result'Address);
      return Result;
   end Get_Hand_Joint_Angular_Velocity;

   Is_Hand_Tracking_Supported_Bind : Runtime.Method_Cache;

   function Is_Hand_Tracking_Supported (Self : Godot.OpenXRInterface.OpenXRInterface) return Boolean is
      Result : aliased Interfaces.Unsigned_8 := 0;
   begin
      Runtime.Call (Is_Hand_Tracking_Supported_Bind, "OpenXRInterface", "is_hand_tracking_supported", 2240911060,
         Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, Result'Address);
      return Result /= 0;
   end Is_Hand_Tracking_Supported;

   Is_Hand_Interaction_Supported_Bind : Runtime.Method_Cache;

   function Is_Hand_Interaction_Supported (Self : Godot.OpenXRInterface.OpenXRInterface) return Boolean is
      Result : aliased Interfaces.Unsigned_8 := 0;
   begin
      Runtime.Call (Is_Hand_Interaction_Supported_Bind, "OpenXRInterface", "is_hand_interaction_supported", 36873697,
         Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, Result'Address);
      return Result /= 0;
   end Is_Hand_Interaction_Supported;

   Is_Eye_Gaze_Interaction_Supported_Bind : Runtime.Method_Cache;

   function Is_Eye_Gaze_Interaction_Supported (Self : Godot.OpenXRInterface.OpenXRInterface) return Boolean is
      Result : aliased Interfaces.Unsigned_8 := 0;
   begin
      Runtime.Call (Is_Eye_Gaze_Interaction_Supported_Bind, "OpenXRInterface", "is_eye_gaze_interaction_supported",
         2240911060, Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, Result'Address);
      return Result /= 0;
   end Is_Eye_Gaze_Interaction_Supported;

   Get_Vrs_Min_Radius_Bind : Runtime.Method_Cache;

   function Get_Vrs_Min_Radius (Self : Godot.OpenXRInterface.OpenXRInterface) return Float is
      Result : aliased Long_Float := 0.0;
   begin
      Runtime.Call (Get_Vrs_Min_Radius_Bind, "OpenXRInterface", "get_vrs_min_radius", 1740695150,
         Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, Result'Address);
      return Float (Result);
   end Get_Vrs_Min_Radius;

   Set_Vrs_Min_Radius_Bind : Runtime.Method_Cache;

   procedure Set_Vrs_Min_Radius (Self : Godot.OpenXRInterface.OpenXRInterface; Radius : Float) is
      Radius_Argument : aliased constant Long_Float := Long_Float (Radius);
   begin
      Runtime.Call (Set_Vrs_Min_Radius_Bind, "OpenXRInterface", "set_vrs_min_radius", 373806689,
         Runtime.Not_Null (Godot.Handle (Self)), [Radius_Argument'Address], System.Null_Address);
   end Set_Vrs_Min_Radius;

   Get_Vrs_Strength_Bind : Runtime.Method_Cache;

   function Get_Vrs_Strength (Self : Godot.OpenXRInterface.OpenXRInterface) return Float is
      Result : aliased Long_Float := 0.0;
   begin
      Runtime.Call (Get_Vrs_Strength_Bind, "OpenXRInterface", "get_vrs_strength", 1740695150,
         Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, Result'Address);
      return Float (Result);
   end Get_Vrs_Strength;

   Set_Vrs_Strength_Bind : Runtime.Method_Cache;

   procedure Set_Vrs_Strength (Self : Godot.OpenXRInterface.OpenXRInterface; Strength : Float) is
      Strength_Argument : aliased constant Long_Float := Long_Float (Strength);
   begin
      Runtime.Call (Set_Vrs_Strength_Bind, "OpenXRInterface", "set_vrs_strength", 373806689,
         Runtime.Not_Null (Godot.Handle (Self)), [Strength_Argument'Address], System.Null_Address);
   end Set_Vrs_Strength;

   Set_Cpu_Level_Bind : Runtime.Method_Cache;

   procedure Set_Cpu_Level
     (Self  : Godot.OpenXRInterface.OpenXRInterface;
      Level : Godot.OpenXRInterface.PerfSettingsLevel) is
      Level_Argument : aliased constant Interfaces.Integer_64 :=
        Godot.OpenXRInterface.PerfSettingsLevel'Enum_Rep (Level);
   begin
      Runtime.Call (Set_Cpu_Level_Bind, "OpenXRInterface", "set_cpu_level", 2940842095,
         Runtime.Not_Null (Godot.Handle (Self)), [Level_Argument'Address], System.Null_Address);
   end Set_Cpu_Level;

   Set_Gpu_Level_Bind : Runtime.Method_Cache;

   procedure Set_Gpu_Level
     (Self  : Godot.OpenXRInterface.OpenXRInterface;
      Level : Godot.OpenXRInterface.PerfSettingsLevel) is
      Level_Argument : aliased constant Interfaces.Integer_64 :=
        Godot.OpenXRInterface.PerfSettingsLevel'Enum_Rep (Level);
   begin
      Runtime.Call (Set_Gpu_Level_Bind, "OpenXRInterface", "set_gpu_level", 2940842095,
         Runtime.Not_Null (Godot.Handle (Self)), [Level_Argument'Address], System.Null_Address);
   end Set_Gpu_Level;

   package body Extension is

      package Conversions is new System.Address_To_Access_Conversions (Extended);
      procedure Deallocate is new Ada.Unchecked_Deallocation (Extended, Conversions.Object_Pointer);

      Class : Registry.Class_Access;

      --  The typed generics' registrations, run by Register; or at once, for one instantiated after it.
      type Registration is access procedure;
      type Queued;
      type Queued_Access is access Queued;
      type Queued is record
         Run  : Registration;
         Next : Queued_Access;
      end record;
      First_Queued, Last_Queued : Queued_Access;

      procedure Enqueue (Run : Registration) is
         Item : constant Queued_Access := new Queued'(Run => Run, Next => null);
      begin
         if Last_Queued = null then
            First_Queued := Item;
         else
            Last_Queued.Next := Item;
         end if;
         Last_Queued := Item;
         if Registry."/=" (Class, null) then
            Run.all;
         end if;
      end Enqueue;

      procedure Run_Queued is
         Item : Queued_Access := First_Queued;
      begin
         while Item /= null loop
            Item.Run.all;
            Item := Item.Next;
         end loop;
      end Run_Queued;

      function New_Instance (Object : System.Address) return System.Address is
         Instance : constant Conversions.Object_Pointer := new Extended;
      begin
         Godot.Wrapper (Instance.all).Handle := Object;
         return Conversions.To_Address (Instance);
      end New_Instance;

      pragma Warnings (Off, "*is not modified, could be declared constant");
      Notification_Callback : access procedure (Self : in out Extended; What : Integer) := Notification;
      pragma Warnings (On, "*is not modified, could be declared constant");

      procedure Notify (Instance : System.Address; What : Integer) is
      begin
         Notification_Callback (Conversions.To_Pointer (Instance).all, What);
      end Notify;

      procedure Free_Instance (Instance : System.Address) is
         Pointer : Conversions.Object_Pointer := Conversions.To_Pointer (Instance);
      begin
         Godot.Wrapper (Pointer.all).Handle := System.Null_Address;
         Deallocate (Pointer);
      end Free_Instance;


      procedure Register is
      begin
         Class := Registry.New_Class (Name, "OpenXRInterface", New_Instance'Unrestricted_Access,
           Free_Instance'Unrestricted_Access, Runs_In_Editor);
         if Notification /= null then
            Registry.Set_Notification (Class, Notify'Unrestricted_Access);
         end if;
         Registry.Register (Class);
         Run_Queued;
      end Register;

      procedure Add_Signal
        (Signal    : Standard.String;
         Arguments : Godot.Signals.Argument_List := Godot.Signals.NO_ARGUMENTS) is
      begin
         Registry.Add_Signal (Class, Signal, Arguments);
      end Add_Signal;

      type Method_Handler is new Godot.Callables.Handler with record
         Object : System.Address;
         Run    : Method;
      end record;

      overriding procedure Call
        (Self : in out Method_Handler; Arguments : Godot.Variant_Array; Result : in out Godot.Variant);

      overriding procedure Call
        (Self : in out Method_Handler; Arguments : Godot.Variant_Array; Result : in out Godot.Variant)
      is
         pragma Unreferenced (Result);
         Instance : constant System.Address := Registry.Instance_Of (Self.Object, Class);
      begin
         if System."=" (Instance, System.Null_Address) then
            raise Godot.Godot_Error with Name & ": the object of this Callable is gone";
         end if;
         Self.Run (Conversions.To_Pointer (Instance).all, Arguments);
      end Call;

      type Procedure_Binding is new Registry.Method_Binding with record
         Call : Method;
      end record;

      overriding procedure Invoke
        (Self      : Procedure_Binding;
         Instance  : System.Address;
         Arguments : Godot.Variant_Array;
         Result    : in out Godot.Variant);

      overriding procedure Invoke
        (Self      : Procedure_Binding;
         Instance  : System.Address;
         Arguments : Godot.Variant_Array;
         Result    : in out Godot.Variant)
      is
         pragma Unreferenced (Result);
      begin
         Self.Call (Conversions.To_Pointer (Instance).all, Arguments);
      end Invoke;

      type Function_Binding is new Registry.Method_Binding with record
         Call : Function_Method;
      end record;

      overriding procedure Invoke
        (Self      : Function_Binding;
         Instance  : System.Address;
         Arguments : Godot.Variant_Array;
         Result    : in out Godot.Variant);

      overriding procedure Invoke
        (Self      : Function_Binding;
         Instance  : System.Address;
         Arguments : Godot.Variant_Array;
         Result    : in out Godot.Variant) is
      begin
         Self.Call (Conversions.To_Pointer (Instance).all, Arguments, Result);
      end Invoke;

      type Getter_Binding is new Registry.Method_Binding with record
         Get : Getter;
      end record;

      overriding procedure Invoke
        (Self      : Getter_Binding;
         Instance  : System.Address;
         Arguments : Godot.Variant_Array;
         Result    : in out Godot.Variant);

      overriding procedure Invoke
        (Self      : Getter_Binding;
         Instance  : System.Address;
         Arguments : Godot.Variant_Array;
         Result    : in out Godot.Variant)
      is
         pragma Unreferenced (Arguments);
      begin
         Result := Self.Get (Conversions.To_Pointer (Instance).all);
      end Invoke;

      type Setter_Binding is new Registry.Method_Binding with record
         Set : Setter;
      end record;

      overriding procedure Invoke
        (Self      : Setter_Binding;
         Instance  : System.Address;
         Arguments : Godot.Variant_Array;
         Result    : in out Godot.Variant);

      overriding procedure Invoke
        (Self      : Setter_Binding;
         Instance  : System.Address;
         Arguments : Godot.Variant_Array;
         Result    : in out Godot.Variant)
      is
         pragma Unreferenced (Result);
      begin
         Self.Set (Conversions.To_Pointer (Instance).all, Arguments (Arguments'First));
      end Invoke;

      procedure Add_Method
        (Method_Name : Standard.String;
         Call        : not null Method;
         Arguments   : Godot.Signals.Argument_List := Godot.Signals.NO_ARGUMENTS;
         Defaults    : Godot.Variant_Array := Godot.NO_VARIANTS) is
      begin
         Registry.Add_Method
           (Class, Method_Name, new Procedure_Binding'(Call => Call), Arguments, Returns => False,
            Result => Godot.TYPE_NIL, Defaults => Defaults);
      end Add_Method;

      procedure Add_Method
        (Method_Name : Standard.String;
         Call        : not null Function_Method;
         Arguments   : Godot.Signals.Argument_List := Godot.Signals.NO_ARGUMENTS;
         Result      : Godot.Variant_Type := Godot.TYPE_NIL;
         Defaults    : Godot.Variant_Array := Godot.NO_VARIANTS) is
      begin
         Registry.Add_Method
           (Class, Method_Name, new Function_Binding'(Call => Call), Arguments, Returns => True,
            Result => Result, Defaults => Defaults);
      end Add_Method;

      procedure Add_Static_Method
        (Method_Name : Standard.String;
         Call        : not null Godot.Callables.Procedure_Access;
         Arguments   : Godot.Signals.Argument_List := Godot.Signals.NO_ARGUMENTS;
         Defaults    : Godot.Variant_Array := Godot.NO_VARIANTS) is
      begin
         Registry.Add_Static_Method (Class, Method_Name, Call, Arguments, Defaults);
      end Add_Static_Method;

      procedure Add_Static_Method
        (Method_Name : Standard.String;
         Call        : not null Godot.Callables.Function_Access;
         Arguments   : Godot.Signals.Argument_List := Godot.Signals.NO_ARGUMENTS;
         Result      : Godot.Variant_Type := Godot.TYPE_NIL;
         Defaults    : Godot.Variant_Array := Godot.NO_VARIANTS) is
      begin
         Registry.Add_Static_Method (Class, Method_Name, Call, Arguments, Result, Defaults);
      end Add_Static_Method;

      procedure Add_Property
        (Property    : Standard.String;
         Kind        : Godot.Variant_Type;
         Get         : not null Getter;
         Set         : Setter := null;
         Hint        : Godot.Global_Scope.PropertyHint := Godot.Global_Scope.PROPERTY_HINT_NONE;
         Hint_String : Standard.String := "";
         Usage       : Godot.Global_Scope.PropertyUsageFlags := Godot.Global_Scope.PROPERTY_USAGE_DEFAULT) is
      begin
         Registry.Add_Method
           (Class, "get_" & Property, new Getter_Binding'(Get => Get), Godot.Signals.NO_ARGUMENTS,
            Returns => True, Result => Kind);
         if Set /= null then
            Registry.Add_Method
              (Class, "set_" & Property, new Setter_Binding'(Set => Set), [("value", Kind)],
               Returns => False, Result => Godot.TYPE_NIL);
         end if;
         Registry.Add_Property
           (Class, Property, Kind, Interfaces.Unsigned_32 (Godot.Global_Scope.PropertyHint'Enum_Rep (Hint)),
            Hint_String, Interfaces.Unsigned_32 (Usage), (if Set = null then "" else "set_" & Property),
            "get_" & Property);
      end Add_Property;

      function To_Callable (Self : Extended; Call : not null Method) return Godot.Callable is
        (Godot.Callables.To_Callable
           (Method_Handler'(Object => Godot.Handle (Self), Run => Call), Target => Self));

      function Get (Item : Godot.Wrapper'Class) return access Extended is
        (Conversions.To_Pointer (Registry.Instance_Of (Godot.Handle (Item), Class)));

      package body Property is

         type Pointer_1 is access all Value;

         function Get_Thunk (Self : Extended) return Godot.Variant is (To_Variant (Get (Self)));

         procedure Set_Thunk (Self : in out Extended; Item : Godot.Variant) is
         begin
            Set (Self, From_Variant (Item));
         end Set_Thunk;

         procedure Add_To_Class is
         begin
            Add_Property
              (Property_Name, Kind_Of (Pointer_1'(null)), Get_Thunk'Unrestricted_Access,
               Set_Thunk'Unrestricted_Access, Hint, Hint_String, Usage);
         end Add_To_Class;

      begin
         Enqueue (Add_To_Class'Unrestricted_Access);
      end Property;

      package body Read_Only_Property is

         type Pointer_1 is access all Value;

         function Get_Thunk (Self : Extended) return Godot.Variant is (To_Variant (Get (Self)));

         procedure Add_To_Class is
         begin
            Add_Property
              (Property_Name, Kind_Of (Pointer_1'(null)), Get_Thunk'Unrestricted_Access,
               null, Hint, Hint_String, Usage);
         end Add_To_Class;

      begin
         Enqueue (Add_To_Class'Unrestricted_Access);
      end Read_Only_Property;

      package body Function_0 is

         type Pointer_0 is access all Result_Type;

         procedure Thunk
           (Self : in out Extended; Arguments : Godot.Variant_Array; Value : in out Godot.Variant) is
            pragma Unreferenced (Arguments);
         begin
            Value := To_Variant (Result_Type'(Call (Self)));
         end Thunk;

         procedure Add_To_Class is
         begin
            Add_Method (Method_Name, Thunk'Unrestricted_Access, Godot.Signals.NO_ARGUMENTS,
              Result => Kind_Of (Pointer_0'(null)));
         end Add_To_Class;

      begin
         Enqueue (Add_To_Class'Unrestricted_Access);
      end Function_0;

      package body Function_1 is

         type Pointer_1 is access all Argument_1;
         type Pointer_0 is access all Result_Type;

         procedure Thunk
           (Self : in out Extended; Arguments : Godot.Variant_Array; Value : in out Godot.Variant) is
         begin
            Value := To_Variant (Result_Type'(Call (Self, From_Variant (Arguments (Arguments'First + 0)))));
         end Thunk;

         procedure Add_To_Class is
         begin
            Add_Method (Method_Name, Thunk'Unrestricted_Access, [(+Name_1, Kind_Of (Pointer_1'(null)))],
              Result => Kind_Of (Pointer_0'(null)));
         end Add_To_Class;

      begin
         Enqueue (Add_To_Class'Unrestricted_Access);
      end Function_1;

      package body Function_2 is

         type Pointer_1 is access all Argument_1;
         type Pointer_2 is access all Argument_2;
         type Pointer_0 is access all Result_Type;

         procedure Thunk
           (Self : in out Extended; Arguments : Godot.Variant_Array; Value : in out Godot.Variant) is
         begin
            Value := To_Variant (Result_Type'(Call (Self, From_Variant (Arguments (Arguments'First + 0)),
              From_Variant (Arguments (Arguments'First + 1)))));
         end Thunk;

         procedure Add_To_Class is
         begin
            Add_Method (Method_Name, Thunk'Unrestricted_Access, [(+Name_1, Kind_Of (Pointer_1'(null))), (+Name_2,
              Kind_Of (Pointer_2'(null)))], Result => Kind_Of (Pointer_0'(null)));
         end Add_To_Class;

      begin
         Enqueue (Add_To_Class'Unrestricted_Access);
      end Function_2;

      package body Function_3 is

         type Pointer_1 is access all Argument_1;
         type Pointer_2 is access all Argument_2;
         type Pointer_3 is access all Argument_3;
         type Pointer_0 is access all Result_Type;

         procedure Thunk
           (Self : in out Extended; Arguments : Godot.Variant_Array; Value : in out Godot.Variant) is
         begin
            Value := To_Variant (Result_Type'(Call (Self, From_Variant (Arguments (Arguments'First + 0)),
              From_Variant (Arguments (Arguments'First + 1)), From_Variant (Arguments (Arguments'First + 2)))));
         end Thunk;

         procedure Add_To_Class is
         begin
            Add_Method (Method_Name, Thunk'Unrestricted_Access, [(+Name_1, Kind_Of (Pointer_1'(null))), (+Name_2,
              Kind_Of (Pointer_2'(null))), (+Name_3, Kind_Of (Pointer_3'(null)))],
              Result => Kind_Of (Pointer_0'(null)));
         end Add_To_Class;

      begin
         Enqueue (Add_To_Class'Unrestricted_Access);
      end Function_3;

      package body Function_4 is

         type Pointer_1 is access all Argument_1;
         type Pointer_2 is access all Argument_2;
         type Pointer_3 is access all Argument_3;
         type Pointer_4 is access all Argument_4;
         type Pointer_0 is access all Result_Type;

         procedure Thunk
           (Self : in out Extended; Arguments : Godot.Variant_Array; Value : in out Godot.Variant) is
         begin
            Value := To_Variant (Result_Type'(Call (Self, From_Variant (Arguments (Arguments'First + 0)),
              From_Variant (Arguments (Arguments'First + 1)), From_Variant (Arguments (Arguments'First + 2)),
              From_Variant (Arguments (Arguments'First + 3)))));
         end Thunk;

         procedure Add_To_Class is
         begin
            Add_Method (Method_Name, Thunk'Unrestricted_Access, [(+Name_1, Kind_Of (Pointer_1'(null))), (+Name_2,
              Kind_Of (Pointer_2'(null))), (+Name_3, Kind_Of (Pointer_3'(null))), (+Name_4,
              Kind_Of (Pointer_4'(null)))], Result => Kind_Of (Pointer_0'(null)));
         end Add_To_Class;

      begin
         Enqueue (Add_To_Class'Unrestricted_Access);
      end Function_4;

      package body Procedure_0 is

         procedure Thunk (Self : in out Extended; Arguments : Godot.Variant_Array) is
            pragma Unreferenced (Arguments);
         begin
            Call (Self);
         end Thunk;

         procedure Add_To_Class is
         begin
            Add_Method (Method_Name, Thunk'Unrestricted_Access, Godot.Signals.NO_ARGUMENTS);
         end Add_To_Class;

      begin
         Enqueue (Add_To_Class'Unrestricted_Access);
      end Procedure_0;

      package body Procedure_1 is

         type Pointer_1 is access all Argument_1;

         procedure Thunk (Self : in out Extended; Arguments : Godot.Variant_Array) is
         begin
            Call (Self, From_Variant (Arguments (Arguments'First + 0)));
         end Thunk;

         procedure Add_To_Class is
         begin
            Add_Method (Method_Name, Thunk'Unrestricted_Access, [(+Name_1, Kind_Of (Pointer_1'(null)))]);
         end Add_To_Class;

      begin
         Enqueue (Add_To_Class'Unrestricted_Access);
      end Procedure_1;

      package body Procedure_2 is

         type Pointer_1 is access all Argument_1;
         type Pointer_2 is access all Argument_2;

         procedure Thunk (Self : in out Extended; Arguments : Godot.Variant_Array) is
         begin
            Call (Self, From_Variant (Arguments (Arguments'First + 0)), From_Variant (Arguments (Arguments'First + 1)));
         end Thunk;

         procedure Add_To_Class is
         begin
            Add_Method (Method_Name, Thunk'Unrestricted_Access, [(+Name_1, Kind_Of (Pointer_1'(null))), (+Name_2,
              Kind_Of (Pointer_2'(null)))]);
         end Add_To_Class;

      begin
         Enqueue (Add_To_Class'Unrestricted_Access);
      end Procedure_2;

      package body Procedure_3 is

         type Pointer_1 is access all Argument_1;
         type Pointer_2 is access all Argument_2;
         type Pointer_3 is access all Argument_3;

         procedure Thunk (Self : in out Extended; Arguments : Godot.Variant_Array) is
         begin
            Call (Self, From_Variant (Arguments (Arguments'First + 0)), From_Variant (Arguments (Arguments'First + 1)),
              From_Variant (Arguments (Arguments'First + 2)));
         end Thunk;

         procedure Add_To_Class is
         begin
            Add_Method (Method_Name, Thunk'Unrestricted_Access, [(+Name_1, Kind_Of (Pointer_1'(null))), (+Name_2,
              Kind_Of (Pointer_2'(null))), (+Name_3, Kind_Of (Pointer_3'(null)))]);
         end Add_To_Class;

      begin
         Enqueue (Add_To_Class'Unrestricted_Access);
      end Procedure_3;

      package body Procedure_4 is

         type Pointer_1 is access all Argument_1;
         type Pointer_2 is access all Argument_2;
         type Pointer_3 is access all Argument_3;
         type Pointer_4 is access all Argument_4;

         procedure Thunk (Self : in out Extended; Arguments : Godot.Variant_Array) is
         begin
            Call (Self, From_Variant (Arguments (Arguments'First + 0)), From_Variant (Arguments (Arguments'First + 1)),
              From_Variant (Arguments (Arguments'First + 2)), From_Variant (Arguments (Arguments'First + 3)));
         end Thunk;

         procedure Add_To_Class is
         begin
            Add_Method (Method_Name, Thunk'Unrestricted_Access, [(+Name_1, Kind_Of (Pointer_1'(null))), (+Name_2,
              Kind_Of (Pointer_2'(null))), (+Name_3, Kind_Of (Pointer_3'(null))), (+Name_4,
              Kind_Of (Pointer_4'(null)))]);
         end Add_To_Class;

      begin
         Enqueue (Add_To_Class'Unrestricted_Access);
      end Procedure_4;

      package body Signal_0 is

         procedure Emit (Self : Extended) is
         begin
            Self.Emit_Signal (Godot.StringName'(Godot."+" (Signal_Name)));
         end Emit;

         procedure Add_To_Class is
         begin
            Add_Signal (Signal_Name, Godot.Signals.NO_ARGUMENTS);
         end Add_To_Class;

      begin
         Enqueue (Add_To_Class'Unrestricted_Access);
      end Signal_0;

      package body Signal_1 is

         type Pointer_1 is access all Argument_1;

         procedure Emit (Self : Extended; Item_1 : Argument_1) is
         begin
            Self.Emit_Signal (Godot.StringName'(Godot."+" (Signal_Name)), [To_Variant (Item_1)]);
         end Emit;

         procedure Add_To_Class is
         begin
            Add_Signal (Signal_Name, [(+Name_1, Kind_Of (Pointer_1'(null)))]);
         end Add_To_Class;

      begin
         Enqueue (Add_To_Class'Unrestricted_Access);
      end Signal_1;

      package body Signal_2 is

         type Pointer_1 is access all Argument_1;
         type Pointer_2 is access all Argument_2;

         procedure Emit (Self : Extended; Item_1 : Argument_1; Item_2 : Argument_2) is
         begin
            Self.Emit_Signal (Godot.StringName'(Godot."+" (Signal_Name)), [To_Variant (Item_1), To_Variant (Item_2)]);
         end Emit;

         procedure Add_To_Class is
         begin
            Add_Signal (Signal_Name, [(+Name_1, Kind_Of (Pointer_1'(null))), (+Name_2, Kind_Of (Pointer_2'(null)))]);
         end Add_To_Class;

      begin
         Enqueue (Add_To_Class'Unrestricted_Access);
      end Signal_2;

      package body Signal_3 is

         type Pointer_1 is access all Argument_1;
         type Pointer_2 is access all Argument_2;
         type Pointer_3 is access all Argument_3;

         procedure Emit (Self : Extended; Item_1 : Argument_1; Item_2 : Argument_2; Item_3 : Argument_3) is
         begin
            Self.Emit_Signal (Godot.StringName'(Godot."+" (Signal_Name)), [To_Variant (Item_1), To_Variant (Item_2),
              To_Variant (Item_3)]);
         end Emit;

         procedure Add_To_Class is
         begin
            Add_Signal (Signal_Name, [(+Name_1, Kind_Of (Pointer_1'(null))), (+Name_2, Kind_Of (Pointer_2'(null))),
              (+Name_3, Kind_Of (Pointer_3'(null)))]);
         end Add_To_Class;

      begin
         Enqueue (Add_To_Class'Unrestricted_Access);
      end Signal_3;

      package body Signal_4 is

         type Pointer_1 is access all Argument_1;
         type Pointer_2 is access all Argument_2;
         type Pointer_3 is access all Argument_3;
         type Pointer_4 is access all Argument_4;

         procedure Emit
           (Self : Extended; Item_1 : Argument_1; Item_2 : Argument_2; Item_3 : Argument_3; Item_4 : Argument_4) is
         begin
            Self.Emit_Signal (Godot.StringName'(Godot."+" (Signal_Name)), [To_Variant (Item_1), To_Variant (Item_2),
              To_Variant (Item_3), To_Variant (Item_4)]);
         end Emit;

         procedure Add_To_Class is
         begin
            Add_Signal (Signal_Name, [(+Name_1, Kind_Of (Pointer_1'(null))), (+Name_2, Kind_Of (Pointer_2'(null))),
              (+Name_3, Kind_Of (Pointer_3'(null))), (+Name_4, Kind_Of (Pointer_4'(null)))]);
         end Add_To_Class;

      begin
         Enqueue (Add_To_Class'Unrestricted_Access);
      end Signal_4;

   end Extension;

   procedure Register is
   begin
      Runtime.Register_Class ("OpenXRInterface", Godot.OpenXRInterface.OpenXRInterface'Tag, Make'Access,
        Counted => True);
   end Register;

begin
   Register;
end Godot.OpenXRInterface;
