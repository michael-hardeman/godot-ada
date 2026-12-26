--  GENERATED from extension_api.json by tools/generate.py. DO NOT EDIT.
--  Regenerate with: make generate

with Godot.CameraFeed;
with Godot.Runtime;
with Interfaces;
with System;
with Ada.Unchecked_Deallocation;
with System.Address_To_Access_Conversions;
with Godot.Registry;

package body Godot.CameraServer is

   pragma Warnings (Off, "use clause for type*");
   use type Interfaces.Integer_64;
   use type Interfaces.Unsigned_8;
   pragma Warnings (On, "use clause for type*");

   function Make (Handle : System.Address; Counted : Boolean) return Godot.Wrapper'Class is
   begin
      return Result : Godot.CameraServer.CameraServer do
         Godot.Wrapper (Result).Handle := Handle;
         Godot.Wrapper (Result).Counted := Counted;
      end return;
   end Make;

   Singleton_Object : Runtime.Singleton_Cache;

   function Singleton return CameraServer is
   begin
      return CameraServer (Runtime.Wrap (Runtime.Singleton (Singleton_Object, "CameraServer"), CameraServer'Tag,
        Counted => False, Owned => False));
   end Singleton;

   function Create return CameraServer'Class is
   begin
      return CameraServer'Class (Runtime.Construct_Object ("CameraServer", CameraServer'Tag, Counted => False));
   end Create;

   Set_Monitoring_Feeds_Bind : Runtime.Method_Cache;

   procedure Set_Monitoring_Feeds (Self : Godot.CameraServer.CameraServer; Is_Monitoring_Feeds : Boolean) is
      Is_Monitoring_Feeds_Argument : aliased constant Interfaces.Unsigned_8 := Boolean'Pos (Is_Monitoring_Feeds);
   begin
      Runtime.Call (Set_Monitoring_Feeds_Bind, "CameraServer", "set_monitoring_feeds", 2586408642,
         Godot.Handle (Self), [Is_Monitoring_Feeds_Argument'Address], System.Null_Address);
   end Set_Monitoring_Feeds;

   Is_Monitoring_Feeds_Bind : Runtime.Method_Cache;

   function Is_Monitoring_Feeds (Self : Godot.CameraServer.CameraServer) return Boolean is
      Result : aliased Interfaces.Unsigned_8 := 0;
   begin
      Runtime.Call (Is_Monitoring_Feeds_Bind, "CameraServer", "is_monitoring_feeds", 36873697, Godot.Handle (Self),
         Runtime.NO_ARGUMENTS, Result'Address);
      return Result /= 0;
   end Is_Monitoring_Feeds;

   Get_Feed_Bind : Runtime.Method_Cache;

   function Get_Feed
     (Self  : Godot.CameraServer.CameraServer;
      Index : Integer) return Godot.CameraFeed.CameraFeed'Class is
      Index_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Index);
      Result : aliased System.Address := System.Null_Address;
   begin
      Runtime.Call (Get_Feed_Bind, "CameraServer", "get_feed", 361927068, Godot.Handle (Self),
         [Index_Argument'Address], Result'Address);
      return Godot.CameraFeed.CameraFeed'Class (Runtime.Wrap (Result, Godot.CameraFeed.CameraFeed'Tag,
         Counted => True, Owned => True));
   end Get_Feed;

   Get_Feed_Count_Bind : Runtime.Method_Cache;

   function Get_Feed_Count (Self : Godot.CameraServer.CameraServer) return Integer is
      Result : aliased Interfaces.Integer_64 := 0;
   begin
      Runtime.Call (Get_Feed_Count_Bind, "CameraServer", "get_feed_count", 2455072627, Godot.Handle (Self),
         Runtime.NO_ARGUMENTS, Result'Address);
      return Integer (Result);
   end Get_Feed_Count;

   Feeds_Bind : Runtime.Method_Cache;

   function Feeds (Self : Godot.CameraServer.CameraServer) return Godot.GArray is
      Result : aliased Godot.GArray;
   begin
      Runtime.Call (Feeds_Bind, "CameraServer", "feeds", 2915620761, Godot.Handle (Self), Runtime.NO_ARGUMENTS,
         Result.Value.Native'Address);
      return Result;
   end Feeds;

   Add_Feed_Bind : Runtime.Method_Cache;

   procedure Add_Feed (Self : Godot.CameraServer.CameraServer; Feed : Godot.CameraFeed.CameraFeed'Class) is
      Feed_Argument : aliased constant System.Address := Godot.Handle (Feed);
   begin
      Runtime.Call (Add_Feed_Bind, "CameraServer", "add_feed", 3204782488, Godot.Handle (Self),
         [Feed_Argument'Address], System.Null_Address);
   end Add_Feed;

   Remove_Feed_Bind : Runtime.Method_Cache;

   procedure Remove_Feed (Self : Godot.CameraServer.CameraServer; Feed : Godot.CameraFeed.CameraFeed'Class) is
      Feed_Argument : aliased constant System.Address := Godot.Handle (Feed);
   begin
      Runtime.Call (Remove_Feed_Bind, "CameraServer", "remove_feed", 3204782488, Godot.Handle (Self),
         [Feed_Argument'Address], System.Null_Address);
   end Remove_Feed;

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
         Class := Registry.New_Class (Name, "CameraServer", New_Instance'Unrestricted_Access,
           Free_Instance'Unrestricted_Access, Runs_In_Editor);
         Registry.Register (Class);
      end Register;

      function Get (Item : Godot.Wrapper'Class) return access Extended is
        (Conversions.To_Pointer (Registry.Instance_Of (Godot.Handle (Item), Class)));

   end Extension;

   procedure Register is
   begin
      Runtime.Register_Class ("CameraServer", Godot.CameraServer.CameraServer'Tag, Make'Access);
   end Register;

begin
   Register;
end Godot.CameraServer;
