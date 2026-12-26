--  GENERATED from extension_api.json by tools/generate.py. DO NOT EDIT.
--  Regenerate with: make generate

with Godot.Runtime;
with System;
with Ada.Unchecked_Deallocation;
with System.Address_To_Access_Conversions;
with Godot.Registry;

package body Godot.XRBodyTracker is

   pragma Warnings (Off, "use clause for type*");
   use type Interfaces.Integer_64;
   use type Interfaces.Unsigned_8;
   pragma Warnings (On, "use clause for type*");

   function Make (Handle : System.Address; Counted : Boolean) return Godot.Wrapper'Class is
   begin
      return Result : Godot.XRBodyTracker.XRBodyTracker do
         Godot.Wrapper (Result).Handle := Handle;
         Godot.Wrapper (Result).Counted := Counted;
      end return;
   end Make;

   function Create return XRBodyTracker'Class is
   begin
      return XRBodyTracker'Class (Runtime.Construct_Object ("XRBodyTracker", XRBodyTracker'Tag, Counted => True));
   end Create;

   Set_Has_Tracking_Data_Bind : Runtime.Method_Cache;

   procedure Set_Has_Tracking_Data (Self : Godot.XRBodyTracker.XRBodyTracker; Has_Data : Boolean) is
      Has_Data_Argument : aliased constant Interfaces.Unsigned_8 := Boolean'Pos (Has_Data);
   begin
      Runtime.Call (Set_Has_Tracking_Data_Bind, "XRBodyTracker", "set_has_tracking_data", 2586408642,
         Godot.Handle (Self), [Has_Data_Argument'Address], System.Null_Address);
   end Set_Has_Tracking_Data;

   Get_Has_Tracking_Data_Bind : Runtime.Method_Cache;

   function Get_Has_Tracking_Data (Self : Godot.XRBodyTracker.XRBodyTracker) return Boolean is
      Result : aliased Interfaces.Unsigned_8 := 0;
   begin
      Runtime.Call (Get_Has_Tracking_Data_Bind, "XRBodyTracker", "get_has_tracking_data", 36873697,
         Godot.Handle (Self), Runtime.NO_ARGUMENTS, Result'Address);
      return Result /= 0;
   end Get_Has_Tracking_Data;

   Set_Body_Flags_Bind : Runtime.Method_Cache;

   procedure Set_Body_Flags (Self : Godot.XRBodyTracker.XRBodyTracker; Flags : Godot.XRBodyTracker.BodyFlags) is
      Flags_Argument : aliased constant Interfaces.Integer_64 := Runtime.To_Integer_64 (Interfaces.Unsigned_64 (Flags));
   begin
      Runtime.Call (Set_Body_Flags_Bind, "XRBodyTracker", "set_body_flags", 2103235750, Godot.Handle (Self),
         [Flags_Argument'Address], System.Null_Address);
   end Set_Body_Flags;

   Get_Body_Flags_Bind : Runtime.Method_Cache;

   function Get_Body_Flags (Self : Godot.XRBodyTracker.XRBodyTracker) return Godot.XRBodyTracker.BodyFlags is
      Result : aliased Interfaces.Integer_64 := 0;
   begin
      Runtime.Call (Get_Body_Flags_Bind, "XRBodyTracker", "get_body_flags", 3543166366, Godot.Handle (Self),
         Runtime.NO_ARGUMENTS, Result'Address);
      return Godot.XRBodyTracker.BodyFlags (Runtime.To_Unsigned_64 (Result));
   end Get_Body_Flags;

   Set_Joint_Flags_Bind : Runtime.Method_Cache;

   procedure Set_Joint_Flags
     (Self        : Godot.XRBodyTracker.XRBodyTracker;
      Joint_Value : Godot.XRBodyTracker.Joint;
      Flags       : Godot.XRBodyTracker.JointFlags) is
      Joint_Value_Argument : aliased constant Interfaces.Integer_64 := Godot.XRBodyTracker.Joint'Enum_Rep (Joint_Value);
      Flags_Argument : aliased constant Interfaces.Integer_64 := Runtime.To_Integer_64 (Interfaces.Unsigned_64 (Flags));
   begin
      Runtime.Call (Set_Joint_Flags_Bind, "XRBodyTracker", "set_joint_flags", 592144999, Godot.Handle (Self),
         [Joint_Value_Argument'Address, Flags_Argument'Address], System.Null_Address);
   end Set_Joint_Flags;

   Get_Joint_Flags_Bind : Runtime.Method_Cache;

   function Get_Joint_Flags
     (Self        : Godot.XRBodyTracker.XRBodyTracker;
      Joint_Value : Godot.XRBodyTracker.Joint) return Godot.XRBodyTracker.JointFlags is
      Joint_Value_Argument : aliased constant Interfaces.Integer_64 := Godot.XRBodyTracker.Joint'Enum_Rep (Joint_Value);
      Result : aliased Interfaces.Integer_64 := 0;
   begin
      Runtime.Call (Get_Joint_Flags_Bind, "XRBodyTracker", "get_joint_flags", 1030162609, Godot.Handle (Self),
         [Joint_Value_Argument'Address], Result'Address);
      return Godot.XRBodyTracker.JointFlags (Runtime.To_Unsigned_64 (Result));
   end Get_Joint_Flags;

   Set_Joint_Transform_Bind : Runtime.Method_Cache;

   procedure Set_Joint_Transform
     (Self        : Godot.XRBodyTracker.XRBodyTracker;
      Joint_Value : Godot.XRBodyTracker.Joint;
      Transform   : Godot.Transform3D) is
      Joint_Value_Argument : aliased constant Interfaces.Integer_64 := Godot.XRBodyTracker.Joint'Enum_Rep (Joint_Value);
      Transform_Argument : aliased constant Godot.Transform3D := Transform;
   begin
      Runtime.Call (Set_Joint_Transform_Bind, "XRBodyTracker", "set_joint_transform", 2635424328, Godot.Handle (Self),
         [Joint_Value_Argument'Address, Transform_Argument'Address], System.Null_Address);
   end Set_Joint_Transform;

   Get_Joint_Transform_Bind : Runtime.Method_Cache;

   function Get_Joint_Transform
     (Self        : Godot.XRBodyTracker.XRBodyTracker;
      Joint_Value : Godot.XRBodyTracker.Joint) return Godot.Transform3D is
      Joint_Value_Argument : aliased constant Interfaces.Integer_64 := Godot.XRBodyTracker.Joint'Enum_Rep (Joint_Value);
      Result : aliased Godot.Transform3D;
   begin
      Runtime.Call (Get_Joint_Transform_Bind, "XRBodyTracker", "get_joint_transform", 3474811534, Godot.Handle (Self),
         [Joint_Value_Argument'Address], Result'Address);
      return Result;
   end Get_Joint_Transform;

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
         Class := Registry.New_Class (Name, "XRBodyTracker", New_Instance'Unrestricted_Access,
           Free_Instance'Unrestricted_Access, Runs_In_Editor);
         Registry.Register (Class);
      end Register;

      function Get (Item : Godot.Wrapper'Class) return access Extended is
        (Conversions.To_Pointer (Registry.Instance_Of (Godot.Handle (Item), Class)));

   end Extension;

   procedure Register is
   begin
      Runtime.Register_Class ("XRBodyTracker", Godot.XRBodyTracker.XRBodyTracker'Tag, Make'Access);
   end Register;

begin
   Register;
end Godot.XRBodyTracker;
