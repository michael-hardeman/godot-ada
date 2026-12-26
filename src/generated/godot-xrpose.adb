--  GENERATED from extension_api.json by tools/generate.py. DO NOT EDIT.
--  Regenerate with: make generate

with Godot.Runtime;
with Interfaces;
with System;
with Ada.Unchecked_Deallocation;
with System.Address_To_Access_Conversions;
with Godot.Registry;

package body Godot.XRPose is

   pragma Warnings (Off, "use clause for type*");
   use type Interfaces.Integer_64;
   use type Interfaces.Unsigned_8;
   pragma Warnings (On, "use clause for type*");

   function Make (Handle : System.Address; Counted : Boolean) return Godot.Wrapper'Class is
   begin
      return Result : Godot.XRPose.XRPose do
         Godot.Wrapper (Result).Handle := Handle;
         Godot.Wrapper (Result).Counted := Counted;
      end return;
   end Make;

   function Create return XRPose'Class is
   begin
      return XRPose'Class (Runtime.Construct_Object ("XRPose", XRPose'Tag, Counted => True));
   end Create;

   Set_Has_Tracking_Data_Bind : Runtime.Method_Cache;

   procedure Set_Has_Tracking_Data (Self : Godot.XRPose.XRPose; Has_Tracking_Data : Boolean) is
      Has_Tracking_Data_Argument : aliased constant Interfaces.Unsigned_8 := Boolean'Pos (Has_Tracking_Data);
   begin
      Runtime.Call (Set_Has_Tracking_Data_Bind, "XRPose", "set_has_tracking_data", 2586408642, Godot.Handle (Self),
         [Has_Tracking_Data_Argument'Address], System.Null_Address);
   end Set_Has_Tracking_Data;

   Get_Has_Tracking_Data_Bind : Runtime.Method_Cache;

   function Get_Has_Tracking_Data (Self : Godot.XRPose.XRPose) return Boolean is
      Result : aliased Interfaces.Unsigned_8 := 0;
   begin
      Runtime.Call (Get_Has_Tracking_Data_Bind, "XRPose", "get_has_tracking_data", 36873697, Godot.Handle (Self),
         Runtime.NO_ARGUMENTS, Result'Address);
      return Result /= 0;
   end Get_Has_Tracking_Data;

   Set_Name_Bind : Runtime.Method_Cache;

   procedure Set_Name (Self : Godot.XRPose.XRPose; Name : Godot.StringName) is
   begin
      Runtime.Call (Set_Name_Bind, "XRPose", "set_name", 3304788590, Godot.Handle (Self), [Name.Value.Native'Address],
         System.Null_Address);
   end Set_Name;

   Get_Name_Bind : Runtime.Method_Cache;

   function Get_Name (Self : Godot.XRPose.XRPose) return Godot.StringName is
      Result : aliased Godot.StringName;
   begin
      Runtime.Call (Get_Name_Bind, "XRPose", "get_name", 2002593661, Godot.Handle (Self), Runtime.NO_ARGUMENTS,
         Result.Value.Native'Address);
      return Result;
   end Get_Name;

   Set_Transform_Bind : Runtime.Method_Cache;

   procedure Set_Transform (Self : Godot.XRPose.XRPose; Transform : Godot.Transform3D) is
      Transform_Argument : aliased constant Godot.Transform3D := Transform;
   begin
      Runtime.Call (Set_Transform_Bind, "XRPose", "set_transform", 2952846383, Godot.Handle (Self),
         [Transform_Argument'Address], System.Null_Address);
   end Set_Transform;

   Get_Transform_Bind : Runtime.Method_Cache;

   function Get_Transform (Self : Godot.XRPose.XRPose) return Godot.Transform3D is
      Result : aliased Godot.Transform3D;
   begin
      Runtime.Call (Get_Transform_Bind, "XRPose", "get_transform", 3229777777, Godot.Handle (Self),
         Runtime.NO_ARGUMENTS, Result'Address);
      return Result;
   end Get_Transform;

   Get_Adjusted_Transform_Bind : Runtime.Method_Cache;

   function Get_Adjusted_Transform (Self : Godot.XRPose.XRPose) return Godot.Transform3D is
      Result : aliased Godot.Transform3D;
   begin
      Runtime.Call (Get_Adjusted_Transform_Bind, "XRPose", "get_adjusted_transform", 3229777777, Godot.Handle (Self),
         Runtime.NO_ARGUMENTS, Result'Address);
      return Result;
   end Get_Adjusted_Transform;

   Set_Linear_Velocity_Bind : Runtime.Method_Cache;

   procedure Set_Linear_Velocity (Self : Godot.XRPose.XRPose; Velocity : Godot.Vector3) is
      Velocity_Argument : aliased constant Godot.Vector3 := Velocity;
   begin
      Runtime.Call (Set_Linear_Velocity_Bind, "XRPose", "set_linear_velocity", 3460891852, Godot.Handle (Self),
         [Velocity_Argument'Address], System.Null_Address);
   end Set_Linear_Velocity;

   Get_Linear_Velocity_Bind : Runtime.Method_Cache;

   function Get_Linear_Velocity (Self : Godot.XRPose.XRPose) return Godot.Vector3 is
      Result : aliased Godot.Vector3;
   begin
      Runtime.Call (Get_Linear_Velocity_Bind, "XRPose", "get_linear_velocity", 3360562783, Godot.Handle (Self),
         Runtime.NO_ARGUMENTS, Result'Address);
      return Result;
   end Get_Linear_Velocity;

   Set_Angular_Velocity_Bind : Runtime.Method_Cache;

   procedure Set_Angular_Velocity (Self : Godot.XRPose.XRPose; Velocity : Godot.Vector3) is
      Velocity_Argument : aliased constant Godot.Vector3 := Velocity;
   begin
      Runtime.Call (Set_Angular_Velocity_Bind, "XRPose", "set_angular_velocity", 3460891852, Godot.Handle (Self),
         [Velocity_Argument'Address], System.Null_Address);
   end Set_Angular_Velocity;

   Get_Angular_Velocity_Bind : Runtime.Method_Cache;

   function Get_Angular_Velocity (Self : Godot.XRPose.XRPose) return Godot.Vector3 is
      Result : aliased Godot.Vector3;
   begin
      Runtime.Call (Get_Angular_Velocity_Bind, "XRPose", "get_angular_velocity", 3360562783, Godot.Handle (Self),
         Runtime.NO_ARGUMENTS, Result'Address);
      return Result;
   end Get_Angular_Velocity;

   Set_Tracking_Confidence_Bind : Runtime.Method_Cache;

   procedure Set_Tracking_Confidence
     (Self                : Godot.XRPose.XRPose;
      Tracking_Confidence : Godot.XRPose.TrackingConfidence) is
      Tracking_Confidence_Argument : aliased constant Interfaces.Integer_64 :=
        Godot.XRPose.TrackingConfidence'Enum_Rep (Tracking_Confidence);
   begin
      Runtime.Call (Set_Tracking_Confidence_Bind, "XRPose", "set_tracking_confidence", 4171656666,
         Godot.Handle (Self), [Tracking_Confidence_Argument'Address], System.Null_Address);
   end Set_Tracking_Confidence;

   Get_Tracking_Confidence_Bind : Runtime.Method_Cache;

   function Get_Tracking_Confidence (Self : Godot.XRPose.XRPose) return Godot.XRPose.TrackingConfidence is
      Result : aliased Interfaces.Integer_64 := 0;
   begin
      Runtime.Call (Get_Tracking_Confidence_Bind, "XRPose", "get_tracking_confidence", 2064923680,
         Godot.Handle (Self), Runtime.NO_ARGUMENTS, Result'Address);
      return Godot.XRPose.TrackingConfidence'Enum_Val (Result);
   end Get_Tracking_Confidence;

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
         Class := Registry.New_Class (Name, "XRPose", New_Instance'Unrestricted_Access,
           Free_Instance'Unrestricted_Access, Runs_In_Editor);
         Registry.Register (Class);
      end Register;

      function Get (Item : Godot.Wrapper'Class) return access Extended is
        (Conversions.To_Pointer (Registry.Instance_Of (Godot.Handle (Item), Class)));

   end Extension;

   procedure Register is
   begin
      Runtime.Register_Class ("XRPose", Godot.XRPose.XRPose'Tag, Make'Access);
   end Register;

begin
   Register;
end Godot.XRPose;
