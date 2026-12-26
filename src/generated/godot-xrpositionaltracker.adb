--  GENERATED from extension_api.json by tools/generate.py. DO NOT EDIT.
--  Regenerate with: make generate

with Godot.Runtime;
with Godot.XRPose;
with Interfaces;
with System;

package body Godot.XRPositionalTracker is

   pragma Warnings (Off, "use clause for type*");
   use type Interfaces.Integer_64;
   use type Interfaces.Unsigned_8;
   pragma Warnings (On, "use clause for type*");

   function Make (Handle : System.Address; Counted : Boolean) return Godot.Wrapper'Class is
   begin
      return Result : Godot.XRPositionalTracker.XRPositionalTracker do
         Godot.Wrapper (Result).Handle := Handle;
         Godot.Wrapper (Result).Counted := Counted;
      end return;
   end Make;

   function Create return XRPositionalTracker'Class is
   begin
      return XRPositionalTracker'Class (Runtime.Construct_Object ("XRPositionalTracker", XRPositionalTracker'Tag));
   end Create;

   Get_Tracker_Profile_Bind : Runtime.Method_Cache;

   function Get_Tracker_Profile (Self : Godot.XRPositionalTracker.XRPositionalTracker) return Godot.GString is
      Result : aliased Godot.GString;
   begin
      Runtime.Call (Get_Tracker_Profile_Bind, "XRPositionalTracker", "get_tracker_profile", 201670096,
         Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, Result.Value.Native'Address);
      return Result;
   end Get_Tracker_Profile;

   Set_Tracker_Profile_Bind : Runtime.Method_Cache;

   procedure Set_Tracker_Profile (Self : Godot.XRPositionalTracker.XRPositionalTracker; Profile : Godot.GString) is
   begin
      Runtime.Call (Set_Tracker_Profile_Bind, "XRPositionalTracker", "set_tracker_profile", 83702148,
         Runtime.Not_Null (Godot.Handle (Self)), [Profile.Value.Native'Address], System.Null_Address);
   end Set_Tracker_Profile;

   Get_Tracker_Hand_Bind : Runtime.Method_Cache;

   function Get_Tracker_Hand
     (Self : Godot.XRPositionalTracker.XRPositionalTracker) return Godot.XRPositionalTracker.TrackerHand is
      Result : aliased Interfaces.Integer_64 := 0;
   begin
      Runtime.Call (Get_Tracker_Hand_Bind, "XRPositionalTracker", "get_tracker_hand", 4181770860,
         Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, Result'Address);
      return Godot.XRPositionalTracker.TrackerHand'Enum_Val (Result);
   end Get_Tracker_Hand;

   Set_Tracker_Hand_Bind : Runtime.Method_Cache;

   procedure Set_Tracker_Hand
     (Self : Godot.XRPositionalTracker.XRPositionalTracker;
      Hand : Godot.XRPositionalTracker.TrackerHand) is
      Hand_Argument : aliased constant Interfaces.Integer_64 := Godot.XRPositionalTracker.TrackerHand'Enum_Rep (Hand);
   begin
      Runtime.Call (Set_Tracker_Hand_Bind, "XRPositionalTracker", "set_tracker_hand", 3904108980,
         Runtime.Not_Null (Godot.Handle (Self)), [Hand_Argument'Address], System.Null_Address);
   end Set_Tracker_Hand;

   Has_Pose_Bind : Runtime.Method_Cache;

   function Has_Pose (Self : Godot.XRPositionalTracker.XRPositionalTracker; Name : Godot.StringName) return Boolean is
      Result : aliased Interfaces.Unsigned_8 := 0;
   begin
      Runtime.Call (Has_Pose_Bind, "XRPositionalTracker", "has_pose", 2619796661,
         Runtime.Not_Null (Godot.Handle (Self)), [Name.Value.Native'Address], Result'Address);
      return Result /= 0;
   end Has_Pose;

   Get_Pose_Bind : Runtime.Method_Cache;

   function Get_Pose
     (Self : Godot.XRPositionalTracker.XRPositionalTracker;
      Name : Godot.StringName) return Godot.XRPose.XRPose'Class is
      Result : aliased System.Address := System.Null_Address;
   begin
      Runtime.Call (Get_Pose_Bind, "XRPositionalTracker", "get_pose", 4099720006,
         Runtime.Not_Null (Godot.Handle (Self)), [Name.Value.Native'Address], Result'Address);
      return Godot.XRPose.XRPose'Class (Runtime.Wrap (Result, Godot.XRPose.XRPose'Tag, Owned => True));
   end Get_Pose;

   Invalidate_Pose_Bind : Runtime.Method_Cache;

   procedure Invalidate_Pose (Self : Godot.XRPositionalTracker.XRPositionalTracker; Name : Godot.StringName) is
   begin
      Runtime.Call (Invalidate_Pose_Bind, "XRPositionalTracker", "invalidate_pose", 3304788590,
         Runtime.Not_Null (Godot.Handle (Self)), [Name.Value.Native'Address], System.Null_Address);
   end Invalidate_Pose;

   Set_Pose_Bind : Runtime.Method_Cache;

   procedure Set_Pose
     (Self                : Godot.XRPositionalTracker.XRPositionalTracker;
      Name                : Godot.StringName;
      Transform           : Godot.Transform3D;
      Linear_Velocity     : Godot.Vector3;
      Angular_Velocity    : Godot.Vector3;
      Tracking_Confidence : Godot.XRPose.TrackingConfidence) is
      Transform_Argument : aliased constant Godot.Transform3D := Transform;
      Linear_Velocity_Argument : aliased constant Godot.Vector3 := Linear_Velocity;
      Angular_Velocity_Argument : aliased constant Godot.Vector3 := Angular_Velocity;
      Tracking_Confidence_Argument : aliased constant Interfaces.Integer_64 :=
        Godot.XRPose.TrackingConfidence'Enum_Rep (Tracking_Confidence);
   begin
      Runtime.Call (Set_Pose_Bind, "XRPositionalTracker", "set_pose", 3451230163,
         Runtime.Not_Null (Godot.Handle (Self)), [Name.Value.Native'Address, Transform_Argument'Address,
         Linear_Velocity_Argument'Address, Angular_Velocity_Argument'Address, Tracking_Confidence_Argument'Address],
         System.Null_Address);
   end Set_Pose;

   Get_Input_Bind : Runtime.Method_Cache;

   function Get_Input
     (Self : Godot.XRPositionalTracker.XRPositionalTracker;
      Name : Godot.StringName) return Godot.Variant is
      Result : aliased Godot.Variant;
   begin
      Runtime.Call (Get_Input_Bind, "XRPositionalTracker", "get_input", 2760726917,
         Runtime.Not_Null (Godot.Handle (Self)), [Name.Value.Native'Address], Result.Value.Native'Address);
      return Result;
   end Get_Input;

   Set_Input_Bind : Runtime.Method_Cache;

   procedure Set_Input
     (Self  : Godot.XRPositionalTracker.XRPositionalTracker;
      Name  : Godot.StringName;
      Value : Godot.Variant) is
   begin
      Runtime.Call (Set_Input_Bind, "XRPositionalTracker", "set_input", 3776071444,
         Runtime.Not_Null (Godot.Handle (Self)), [Name.Value.Native'Address, Value.Value.Native'Address],
         System.Null_Address);
   end Set_Input;

   package body Extension is


      procedure Register is
      begin
         Shared.Start_Class;
         Shared.Finish_Class;
      end Register;

   end Extension;

   procedure Register is
   begin
      Runtime.Register_Class ("XRPositionalTracker", Godot.XRPositionalTracker.XRPositionalTracker'Tag, Make'Access,
        Counted => True);
   end Register;

begin
   Register;
end Godot.XRPositionalTracker;
