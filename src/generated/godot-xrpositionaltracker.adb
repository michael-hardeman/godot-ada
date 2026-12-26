--  GENERATED from extension_api.json by tools/generate.py. DO NOT EDIT.
--  Regenerate with: make generate

with Godot.Runtime;
with Godot.XRPose;
with Interfaces;
with System;
with Ada.Unchecked_Deallocation;
with System.Address_To_Access_Conversions;
with Godot.Registry;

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
      return XRPositionalTracker'Class (Runtime.Construct_Object ("XRPositionalTracker", XRPositionalTracker'Tag,
        Counted => True));
   end Create;

   Get_Tracker_Profile_Bind : Runtime.Method_Cache;

   function Get_Tracker_Profile (Self : Godot.XRPositionalTracker.XRPositionalTracker) return Godot.GString is
      Result : aliased Godot.GString;
   begin
      Runtime.Call (Get_Tracker_Profile_Bind, "XRPositionalTracker", "get_tracker_profile", 201670096,
         Godot.Handle (Self), Runtime.NO_ARGUMENTS, Result.Value.Native'Address);
      return Result;
   end Get_Tracker_Profile;

   Set_Tracker_Profile_Bind : Runtime.Method_Cache;

   procedure Set_Tracker_Profile (Self : Godot.XRPositionalTracker.XRPositionalTracker; Profile : Godot.GString) is
   begin
      Runtime.Call (Set_Tracker_Profile_Bind, "XRPositionalTracker", "set_tracker_profile", 83702148,
         Godot.Handle (Self), [Profile.Value.Native'Address], System.Null_Address);
   end Set_Tracker_Profile;

   Get_Tracker_Hand_Bind : Runtime.Method_Cache;

   function Get_Tracker_Hand
     (Self : Godot.XRPositionalTracker.XRPositionalTracker) return Godot.XRPositionalTracker.TrackerHand is
      Result : aliased Interfaces.Integer_64 := 0;
   begin
      Runtime.Call (Get_Tracker_Hand_Bind, "XRPositionalTracker", "get_tracker_hand", 4181770860, Godot.Handle (Self),
         Runtime.NO_ARGUMENTS, Result'Address);
      return Godot.XRPositionalTracker.TrackerHand'Enum_Val (Result);
   end Get_Tracker_Hand;

   Set_Tracker_Hand_Bind : Runtime.Method_Cache;

   procedure Set_Tracker_Hand
     (Self : Godot.XRPositionalTracker.XRPositionalTracker;
      Hand : Godot.XRPositionalTracker.TrackerHand) is
      Hand_Argument : aliased constant Interfaces.Integer_64 := Godot.XRPositionalTracker.TrackerHand'Enum_Rep (Hand);
   begin
      Runtime.Call (Set_Tracker_Hand_Bind, "XRPositionalTracker", "set_tracker_hand", 3904108980, Godot.Handle (Self),
         [Hand_Argument'Address], System.Null_Address);
   end Set_Tracker_Hand;

   Has_Pose_Bind : Runtime.Method_Cache;

   function Has_Pose (Self : Godot.XRPositionalTracker.XRPositionalTracker; Name : Godot.StringName) return Boolean is
      Result : aliased Interfaces.Unsigned_8 := 0;
   begin
      Runtime.Call (Has_Pose_Bind, "XRPositionalTracker", "has_pose", 2619796661, Godot.Handle (Self),
         [Name.Value.Native'Address], Result'Address);
      return Result /= 0;
   end Has_Pose;

   Get_Pose_Bind : Runtime.Method_Cache;

   function Get_Pose
     (Self : Godot.XRPositionalTracker.XRPositionalTracker;
      Name : Godot.StringName) return Godot.XRPose.XRPose'Class is
      Result : aliased System.Address := System.Null_Address;
   begin
      Runtime.Call (Get_Pose_Bind, "XRPositionalTracker", "get_pose", 4099720006, Godot.Handle (Self),
         [Name.Value.Native'Address], Result'Address);
      return Godot.XRPose.XRPose'Class (Runtime.Wrap (Result, Godot.XRPose.XRPose'Tag, Counted => True, Owned => True));
   end Get_Pose;

   Invalidate_Pose_Bind : Runtime.Method_Cache;

   procedure Invalidate_Pose (Self : Godot.XRPositionalTracker.XRPositionalTracker; Name : Godot.StringName) is
   begin
      Runtime.Call (Invalidate_Pose_Bind, "XRPositionalTracker", "invalidate_pose", 3304788590, Godot.Handle (Self),
         [Name.Value.Native'Address], System.Null_Address);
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
      Runtime.Call (Set_Pose_Bind, "XRPositionalTracker", "set_pose", 3451230163, Godot.Handle (Self),
         [Name.Value.Native'Address, Transform_Argument'Address, Linear_Velocity_Argument'Address,
         Angular_Velocity_Argument'Address, Tracking_Confidence_Argument'Address], System.Null_Address);
   end Set_Pose;

   Get_Input_Bind : Runtime.Method_Cache;

   function Get_Input
     (Self : Godot.XRPositionalTracker.XRPositionalTracker;
      Name : Godot.StringName) return Godot.Variant is
      Result : aliased Godot.Variant;
   begin
      Runtime.Call (Get_Input_Bind, "XRPositionalTracker", "get_input", 2760726917, Godot.Handle (Self),
         [Name.Value.Native'Address], Result.Value.Native'Address);
      return Result;
   end Get_Input;

   Set_Input_Bind : Runtime.Method_Cache;

   procedure Set_Input
     (Self  : Godot.XRPositionalTracker.XRPositionalTracker;
      Name  : Godot.StringName;
      Value : Godot.Variant) is
   begin
      Runtime.Call (Set_Input_Bind, "XRPositionalTracker", "set_input", 3776071444, Godot.Handle (Self),
         [Name.Value.Native'Address, Value.Value.Native'Address], System.Null_Address);
   end Set_Input;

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
         Class := Registry.New_Class (Name, "XRPositionalTracker", New_Instance'Unrestricted_Access,
           Free_Instance'Unrestricted_Access, Runs_In_Editor);
         Registry.Register (Class);
      end Register;

      function Get (Item : Godot.Wrapper'Class) return access Extended is
        (Conversions.To_Pointer (Registry.Instance_Of (Godot.Handle (Item), Class)));

   end Extension;

   procedure Register is
   begin
      Runtime.Register_Class ("XRPositionalTracker", Godot.XRPositionalTracker.XRPositionalTracker'Tag, Make'Access);
   end Register;

begin
   Register;
end Godot.XRPositionalTracker;
