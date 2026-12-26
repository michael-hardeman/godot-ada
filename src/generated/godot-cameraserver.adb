--  GENERATED from extension_api.json by tools/generate.py. DO NOT EDIT.
--  Regenerate with: make generate

with Godot.CameraFeed;
with Godot.Runtime;
with Interfaces;
with System;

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
        Owned => False));
   end Singleton;

   function Create return CameraServer'Class is
   begin
      return CameraServer'Class (Runtime.Construct_Object ("CameraServer", CameraServer'Tag));
   end Create;

   Set_Monitoring_Feeds_Bind : Runtime.Method_Cache;

   procedure Set_Monitoring_Feeds (Self : Godot.CameraServer.CameraServer; Is_Monitoring_Feeds : Boolean) is
      Is_Monitoring_Feeds_Argument : aliased constant Interfaces.Unsigned_8 := Boolean'Pos (Is_Monitoring_Feeds);
   begin
      Runtime.Call (Set_Monitoring_Feeds_Bind, "CameraServer", "set_monitoring_feeds", 2586408642,
         Runtime.Not_Null (Godot.Handle (Self)), [Is_Monitoring_Feeds_Argument'Address], System.Null_Address);
   end Set_Monitoring_Feeds;

   Is_Monitoring_Feeds_Bind : Runtime.Method_Cache;

   function Is_Monitoring_Feeds (Self : Godot.CameraServer.CameraServer) return Boolean is
      Result : aliased Interfaces.Unsigned_8 := 0;
   begin
      Runtime.Call (Is_Monitoring_Feeds_Bind, "CameraServer", "is_monitoring_feeds", 36873697,
         Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, Result'Address);
      return Result /= 0;
   end Is_Monitoring_Feeds;

   Get_Feed_Bind : Runtime.Method_Cache;

   function Get_Feed
     (Self  : Godot.CameraServer.CameraServer;
      Index : Integer) return Godot.CameraFeed.CameraFeed'Class is
      Index_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Index);
      Result : aliased System.Address := System.Null_Address;
   begin
      Runtime.Call (Get_Feed_Bind, "CameraServer", "get_feed", 361927068, Runtime.Not_Null (Godot.Handle (Self)),
         [Index_Argument'Address], Result'Address);
      return Godot.CameraFeed.CameraFeed'Class (Runtime.Wrap (Result, Godot.CameraFeed.CameraFeed'Tag, Owned => True));
   end Get_Feed;

   Get_Feed_Count_Bind : Runtime.Method_Cache;

   function Get_Feed_Count (Self : Godot.CameraServer.CameraServer) return Integer is
      Result : aliased Interfaces.Integer_64 := 0;
   begin
      Runtime.Call (Get_Feed_Count_Bind, "CameraServer", "get_feed_count", 2455072627,
         Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, Result'Address);
      return Integer (Result);
   end Get_Feed_Count;

   Feeds_Bind : Runtime.Method_Cache;

   function Feeds (Self : Godot.CameraServer.CameraServer) return Godot.GArray is
      Result : aliased Godot.GArray;
   begin
      Runtime.Call (Feeds_Bind, "CameraServer", "feeds", 2915620761, Runtime.Not_Null (Godot.Handle (Self)),
         Runtime.NO_ARGUMENTS, Result.Value.Native'Address);
      return Result;
   end Feeds;

   Add_Feed_Bind : Runtime.Method_Cache;

   procedure Add_Feed (Self : Godot.CameraServer.CameraServer; Feed : Godot.CameraFeed.CameraFeed'Class) is
      Feed_Argument : aliased constant System.Address := Godot.Handle (Feed);
   begin
      Runtime.Call (Add_Feed_Bind, "CameraServer", "add_feed", 3204782488, Runtime.Not_Null (Godot.Handle (Self)),
         [Feed_Argument'Address], System.Null_Address);
   end Add_Feed;

   Remove_Feed_Bind : Runtime.Method_Cache;

   procedure Remove_Feed (Self : Godot.CameraServer.CameraServer; Feed : Godot.CameraFeed.CameraFeed'Class) is
      Feed_Argument : aliased constant System.Address := Godot.Handle (Feed);
   begin
      Runtime.Call (Remove_Feed_Bind, "CameraServer", "remove_feed", 3204782488,
         Runtime.Not_Null (Godot.Handle (Self)), [Feed_Argument'Address], System.Null_Address);
   end Remove_Feed;

   procedure Set_Monitoring_Feeds (Is_Monitoring_Feeds : Boolean) is
   begin
      Set_Monitoring_Feeds (Singleton, Is_Monitoring_Feeds => Is_Monitoring_Feeds);
   end Set_Monitoring_Feeds;

   function Is_Monitoring_Feeds return Boolean is
   begin
      return Is_Monitoring_Feeds (Singleton);
   end Is_Monitoring_Feeds;

   function Get_Feed (Index : Integer) return Godot.CameraFeed.CameraFeed'Class is
   begin
      return Get_Feed (Singleton, Index => Index);
   end Get_Feed;

   function Get_Feed_Count return Integer is
   begin
      return Get_Feed_Count (Singleton);
   end Get_Feed_Count;

   function Feeds return Godot.GArray is
   begin
      return Feeds (Singleton);
   end Feeds;

   procedure Add_Feed (Feed : Godot.CameraFeed.CameraFeed'Class) is
   begin
      Add_Feed (Singleton, Feed => Feed);
   end Add_Feed;

   procedure Remove_Feed (Feed : Godot.CameraFeed.CameraFeed'Class) is
   begin
      Remove_Feed (Singleton, Feed => Feed);
   end Remove_Feed;

   package body Extension is


      procedure Register is
      begin
         Shared.Start_Class;
         Shared.Finish_Class;
      end Register;

   end Extension;

   procedure Register is
   begin
      Runtime.Register_Class ("CameraServer", Godot.CameraServer.CameraServer'Tag, Make'Access, Counted => False);
   end Register;

begin
   Register;
end Godot.CameraServer;
