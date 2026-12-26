--  GENERATED from extension_api.json by tools/generate.py. DO NOT EDIT.
--  Regenerate with: make generate

with Godot.Runtime;
with Godot.XRInterface;
with Godot.XRTracker;
with Interfaces;
with System;
with Ada.Unchecked_Deallocation;
with System.Address_To_Access_Conversions;
with Godot.Registry;

package body Godot.XRServer is

   pragma Warnings (Off, "use clause for type*");
   use type Interfaces.Integer_64;
   use type Interfaces.Unsigned_8;
   pragma Warnings (On, "use clause for type*");

   function Make (Handle : System.Address; Counted : Boolean) return Godot.Wrapper'Class is
   begin
      return Result : Godot.XRServer.XRServer do
         Godot.Wrapper (Result).Handle := Handle;
         Godot.Wrapper (Result).Counted := Counted;
      end return;
   end Make;

   Singleton_Object : Runtime.Singleton_Cache;

   function Singleton return XRServer is
   begin
      return XRServer (Runtime.Wrap (Runtime.Singleton (Singleton_Object, "XRServer"), XRServer'Tag, Counted => False,
        Owned => False));
   end Singleton;

   function Create return XRServer'Class is
   begin
      return XRServer'Class (Runtime.Construct_Object ("XRServer", XRServer'Tag, Counted => False));
   end Create;

   Get_World_Scale_Bind : Runtime.Method_Cache;

   function Get_World_Scale (Self : Godot.XRServer.XRServer) return Long_Float is
      Result : aliased Long_Float := 0.0;
   begin
      Runtime.Call (Get_World_Scale_Bind, "XRServer", "get_world_scale", 1740695150, Godot.Handle (Self),
         Runtime.NO_ARGUMENTS, Result'Address);
      return Result;
   end Get_World_Scale;

   Set_World_Scale_Bind : Runtime.Method_Cache;

   procedure Set_World_Scale (Self : Godot.XRServer.XRServer; Scale : Long_Float) is
      Scale_Argument : aliased constant Long_Float := Scale;
   begin
      Runtime.Call (Set_World_Scale_Bind, "XRServer", "set_world_scale", 373806689, Godot.Handle (Self),
         [Scale_Argument'Address], System.Null_Address);
   end Set_World_Scale;

   Get_World_Origin_Bind : Runtime.Method_Cache;

   function Get_World_Origin (Self : Godot.XRServer.XRServer) return Godot.Transform3D is
      Result : aliased Godot.Transform3D;
   begin
      Runtime.Call (Get_World_Origin_Bind, "XRServer", "get_world_origin", 3229777777, Godot.Handle (Self),
         Runtime.NO_ARGUMENTS, Result'Address);
      return Result;
   end Get_World_Origin;

   Set_World_Origin_Bind : Runtime.Method_Cache;

   procedure Set_World_Origin (Self : Godot.XRServer.XRServer; World_Origin : Godot.Transform3D) is
      World_Origin_Argument : aliased constant Godot.Transform3D := World_Origin;
   begin
      Runtime.Call (Set_World_Origin_Bind, "XRServer", "set_world_origin", 2952846383, Godot.Handle (Self),
         [World_Origin_Argument'Address], System.Null_Address);
   end Set_World_Origin;

   Get_Reference_Frame_Bind : Runtime.Method_Cache;

   function Get_Reference_Frame (Self : Godot.XRServer.XRServer) return Godot.Transform3D is
      Result : aliased Godot.Transform3D;
   begin
      Runtime.Call (Get_Reference_Frame_Bind, "XRServer", "get_reference_frame", 3229777777, Godot.Handle (Self),
         Runtime.NO_ARGUMENTS, Result'Address);
      return Result;
   end Get_Reference_Frame;

   Clear_Reference_Frame_Bind : Runtime.Method_Cache;

   procedure Clear_Reference_Frame (Self : Godot.XRServer.XRServer) is
   begin
      Runtime.Call (Clear_Reference_Frame_Bind, "XRServer", "clear_reference_frame", 3218959716, Godot.Handle (Self),
         Runtime.NO_ARGUMENTS, System.Null_Address);
   end Clear_Reference_Frame;

   Center_On_Hmd_Bind : Runtime.Method_Cache;

   procedure Center_On_Hmd
     (Self          : Godot.XRServer.XRServer;
      Rotation_Mode : Godot.XRServer.RotationMode;
      Keep_Height   : Boolean) is
      Rotation_Mode_Argument : aliased constant Interfaces.Integer_64 :=
        Godot.XRServer.RotationMode'Enum_Rep (Rotation_Mode);
      Keep_Height_Argument : aliased constant Interfaces.Unsigned_8 := Boolean'Pos (Keep_Height);
   begin
      Runtime.Call (Center_On_Hmd_Bind, "XRServer", "center_on_hmd", 1450904707, Godot.Handle (Self),
         [Rotation_Mode_Argument'Address, Keep_Height_Argument'Address], System.Null_Address);
   end Center_On_Hmd;

   Get_Hmd_Transform_Bind : Runtime.Method_Cache;

   function Get_Hmd_Transform (Self : Godot.XRServer.XRServer) return Godot.Transform3D is
      Result : aliased Godot.Transform3D;
   begin
      Runtime.Call (Get_Hmd_Transform_Bind, "XRServer", "get_hmd_transform", 4183770049, Godot.Handle (Self),
         Runtime.NO_ARGUMENTS, Result'Address);
      return Result;
   end Get_Hmd_Transform;

   Set_Camera_Locked_To_Origin_Bind : Runtime.Method_Cache;

   procedure Set_Camera_Locked_To_Origin (Self : Godot.XRServer.XRServer; Enabled : Boolean) is
      Enabled_Argument : aliased constant Interfaces.Unsigned_8 := Boolean'Pos (Enabled);
   begin
      Runtime.Call (Set_Camera_Locked_To_Origin_Bind, "XRServer", "set_camera_locked_to_origin", 2586408642,
         Godot.Handle (Self), [Enabled_Argument'Address], System.Null_Address);
   end Set_Camera_Locked_To_Origin;

   Is_Camera_Locked_To_Origin_Bind : Runtime.Method_Cache;

   function Is_Camera_Locked_To_Origin (Self : Godot.XRServer.XRServer) return Boolean is
      Result : aliased Interfaces.Unsigned_8 := 0;
   begin
      Runtime.Call (Is_Camera_Locked_To_Origin_Bind, "XRServer", "is_camera_locked_to_origin", 36873697,
         Godot.Handle (Self), Runtime.NO_ARGUMENTS, Result'Address);
      return Result /= 0;
   end Is_Camera_Locked_To_Origin;

   Add_Interface_Bind : Runtime.Method_Cache;

   procedure Add_Interface (Self : Godot.XRServer.XRServer; Interface_Value : Godot.XRInterface.XRInterface'Class) is
      Interface_Value_Argument : aliased constant System.Address := Godot.Handle (Interface_Value);
   begin
      Runtime.Call (Add_Interface_Bind, "XRServer", "add_interface", 1898711491, Godot.Handle (Self),
         [Interface_Value_Argument'Address], System.Null_Address);
   end Add_Interface;

   Get_Interface_Count_Bind : Runtime.Method_Cache;

   function Get_Interface_Count (Self : Godot.XRServer.XRServer) return Integer is
      Result : aliased Interfaces.Integer_64 := 0;
   begin
      Runtime.Call (Get_Interface_Count_Bind, "XRServer", "get_interface_count", 3905245786, Godot.Handle (Self),
         Runtime.NO_ARGUMENTS, Result'Address);
      return Integer (Result);
   end Get_Interface_Count;

   Remove_Interface_Bind : Runtime.Method_Cache;

   procedure Remove_Interface (Self : Godot.XRServer.XRServer; Interface_Value : Godot.XRInterface.XRInterface'Class) is
      Interface_Value_Argument : aliased constant System.Address := Godot.Handle (Interface_Value);
   begin
      Runtime.Call (Remove_Interface_Bind, "XRServer", "remove_interface", 1898711491, Godot.Handle (Self),
         [Interface_Value_Argument'Address], System.Null_Address);
   end Remove_Interface;

   Get_Interface_Bind : Runtime.Method_Cache;

   function Get_Interface (Self : Godot.XRServer.XRServer; Idx : Integer) return Godot.XRInterface.XRInterface'Class is
      Idx_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Idx);
      Result : aliased System.Address := System.Null_Address;
   begin
      Runtime.Call (Get_Interface_Bind, "XRServer", "get_interface", 4237347919, Godot.Handle (Self),
         [Idx_Argument'Address], Result'Address);
      return Godot.XRInterface.XRInterface'Class (Runtime.Wrap (Result, Godot.XRInterface.XRInterface'Tag,
         Counted => True, Owned => True));
   end Get_Interface;

   Get_Interfaces_Bind : Runtime.Method_Cache;

   function Get_Interfaces (Self : Godot.XRServer.XRServer) return Godot.GArray is
      Result : aliased Godot.GArray;
   begin
      Runtime.Call (Get_Interfaces_Bind, "XRServer", "get_interfaces", 3995934104, Godot.Handle (Self),
         Runtime.NO_ARGUMENTS, Result.Value.Native'Address);
      return Result;
   end Get_Interfaces;

   Find_Interface_Bind : Runtime.Method_Cache;

   function Find_Interface
     (Self : Godot.XRServer.XRServer;
      Name : Godot.GString) return Godot.XRInterface.XRInterface'Class is
      Result : aliased System.Address := System.Null_Address;
   begin
      Runtime.Call (Find_Interface_Bind, "XRServer", "find_interface", 1395192955, Godot.Handle (Self),
         [Name.Value.Native'Address], Result'Address);
      return Godot.XRInterface.XRInterface'Class (Runtime.Wrap (Result, Godot.XRInterface.XRInterface'Tag,
         Counted => True, Owned => True));
   end Find_Interface;

   Add_Tracker_Bind : Runtime.Method_Cache;

   procedure Add_Tracker (Self : Godot.XRServer.XRServer; Tracker : Godot.XRTracker.XRTracker'Class) is
      Tracker_Argument : aliased constant System.Address := Godot.Handle (Tracker);
   begin
      Runtime.Call (Add_Tracker_Bind, "XRServer", "add_tracker", 684804553, Godot.Handle (Self),
         [Tracker_Argument'Address], System.Null_Address);
   end Add_Tracker;

   Remove_Tracker_Bind : Runtime.Method_Cache;

   procedure Remove_Tracker (Self : Godot.XRServer.XRServer; Tracker : Godot.XRTracker.XRTracker'Class) is
      Tracker_Argument : aliased constant System.Address := Godot.Handle (Tracker);
   begin
      Runtime.Call (Remove_Tracker_Bind, "XRServer", "remove_tracker", 684804553, Godot.Handle (Self),
         [Tracker_Argument'Address], System.Null_Address);
   end Remove_Tracker;

   Get_Trackers_Bind : Runtime.Method_Cache;

   function Get_Trackers (Self : Godot.XRServer.XRServer; Tracker_Types : Integer) return Godot.Dictionary is
      Tracker_Types_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Tracker_Types);
      Result : aliased Godot.Dictionary;
   begin
      Runtime.Call (Get_Trackers_Bind, "XRServer", "get_trackers", 3554694381, Godot.Handle (Self),
         [Tracker_Types_Argument'Address], Result.Value.Native'Address);
      return Result;
   end Get_Trackers;

   Get_Tracker_Bind : Runtime.Method_Cache;

   function Get_Tracker
     (Self         : Godot.XRServer.XRServer;
      Tracker_Name : Godot.StringName) return Godot.XRTracker.XRTracker'Class is
      Result : aliased System.Address := System.Null_Address;
   begin
      Runtime.Call (Get_Tracker_Bind, "XRServer", "get_tracker", 147382240, Godot.Handle (Self),
         [Tracker_Name.Value.Native'Address], Result'Address);
      return Godot.XRTracker.XRTracker'Class (Runtime.Wrap (Result, Godot.XRTracker.XRTracker'Tag, Counted => True,
         Owned => True));
   end Get_Tracker;

   Get_Camera_Projections_Bind : Runtime.Method_Cache;

   function Get_Camera_Projections
     (Self         : Godot.XRServer.XRServer;
      Tracker_Name : Godot.StringName;
      Aspect       : Long_Float;
      Near         : Long_Float;
      Far          : Long_Float) return Godot.GArray is
      Aspect_Argument : aliased constant Long_Float := Aspect;
      Near_Argument : aliased constant Long_Float := Near;
      Far_Argument : aliased constant Long_Float := Far;
      Result : aliased Godot.GArray;
   begin
      Runtime.Call (Get_Camera_Projections_Bind, "XRServer", "get_camera_projections", 2969235509,
         Godot.Handle (Self), [Tracker_Name.Value.Native'Address, Aspect_Argument'Address, Near_Argument'Address,
         Far_Argument'Address], Result.Value.Native'Address);
      return Result;
   end Get_Camera_Projections;

   Get_Camera_Offsets_Bind : Runtime.Method_Cache;

   function Get_Camera_Offsets (Self : Godot.XRServer.XRServer; Tracker_Name : Godot.StringName) return Godot.GArray is
      Result : aliased Godot.GArray;
   begin
      Runtime.Call (Get_Camera_Offsets_Bind, "XRServer", "get_camera_offsets", 689397652, Godot.Handle (Self),
         [Tracker_Name.Value.Native'Address], Result.Value.Native'Address);
      return Result;
   end Get_Camera_Offsets;

   Get_Primary_Interface_Bind : Runtime.Method_Cache;

   function Get_Primary_Interface (Self : Godot.XRServer.XRServer) return Godot.XRInterface.XRInterface'Class is
      Result : aliased System.Address := System.Null_Address;
   begin
      Runtime.Call (Get_Primary_Interface_Bind, "XRServer", "get_primary_interface", 2143545064, Godot.Handle (Self),
         Runtime.NO_ARGUMENTS, Result'Address);
      return Godot.XRInterface.XRInterface'Class (Runtime.Wrap (Result, Godot.XRInterface.XRInterface'Tag,
         Counted => True, Owned => True));
   end Get_Primary_Interface;

   Set_Primary_Interface_Bind : Runtime.Method_Cache;

   procedure Set_Primary_Interface
     (Self            : Godot.XRServer.XRServer;
      Interface_Value : Godot.XRInterface.XRInterface'Class) is
      Interface_Value_Argument : aliased constant System.Address := Godot.Handle (Interface_Value);
   begin
      Runtime.Call (Set_Primary_Interface_Bind, "XRServer", "set_primary_interface", 1898711491, Godot.Handle (Self),
         [Interface_Value_Argument'Address], System.Null_Address);
   end Set_Primary_Interface;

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
         Class := Registry.New_Class (Name, "XRServer", New_Instance'Unrestricted_Access,
           Free_Instance'Unrestricted_Access, Runs_In_Editor);
         Registry.Register (Class);
      end Register;

      function Get (Item : Godot.Wrapper'Class) return access Extended is
        (Conversions.To_Pointer (Registry.Instance_Of (Godot.Handle (Item), Class)));

   end Extension;

   procedure Register is
   begin
      Runtime.Register_Class ("XRServer", Godot.XRServer.XRServer'Tag, Make'Access);
   end Register;

begin
   Register;
end Godot.XRServer;
