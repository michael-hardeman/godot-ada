--  GENERATED from extension_api.json by tools/generate.py. DO NOT EDIT.
--  Regenerate with: make generate

with Godot.Runtime;
with Godot.StreamPeerSocket;
with Interfaces;
with System;
with Ada.Unchecked_Deallocation;
with System.Address_To_Access_Conversions;
with Godot.Registry;

package body Godot.SocketServer is

   pragma Warnings (Off, "use clause for type*");
   use type Interfaces.Integer_64;
   use type Interfaces.Unsigned_8;
   pragma Warnings (On, "use clause for type*");

   function Make (Handle : System.Address; Counted : Boolean) return Godot.Wrapper'Class is
   begin
      return Result : Godot.SocketServer.SocketServer do
         Godot.Wrapper (Result).Handle := Handle;
         Godot.Wrapper (Result).Counted := Counted;
      end return;
   end Make;

   Is_Connection_Available_Bind : Runtime.Method_Cache;

   function Is_Connection_Available (Self : Godot.SocketServer.SocketServer) return Boolean is
      Result : aliased Interfaces.Unsigned_8 := 0;
   begin
      Runtime.Call (Is_Connection_Available_Bind, "SocketServer", "is_connection_available", 36873697,
         Godot.Handle (Self), Runtime.NO_ARGUMENTS, Result'Address);
      return Result /= 0;
   end Is_Connection_Available;

   Is_Listening_Bind : Runtime.Method_Cache;

   function Is_Listening (Self : Godot.SocketServer.SocketServer) return Boolean is
      Result : aliased Interfaces.Unsigned_8 := 0;
   begin
      Runtime.Call (Is_Listening_Bind, "SocketServer", "is_listening", 36873697, Godot.Handle (Self),
         Runtime.NO_ARGUMENTS, Result'Address);
      return Result /= 0;
   end Is_Listening;

   Stop_Bind : Runtime.Method_Cache;

   procedure Stop (Self : Godot.SocketServer.SocketServer) is
   begin
      Runtime.Call (Stop_Bind, "SocketServer", "stop", 3218959716, Godot.Handle (Self), Runtime.NO_ARGUMENTS,
         System.Null_Address);
   end Stop;

   Take_Socket_Connection_Bind : Runtime.Method_Cache;

   function Take_Socket_Connection
     (Self : Godot.SocketServer.SocketServer) return Godot.StreamPeerSocket.StreamPeerSocket'Class is
      Result : aliased System.Address := System.Null_Address;
   begin
      Runtime.Call (Take_Socket_Connection_Bind, "SocketServer", "take_socket_connection", 1883962599,
         Godot.Handle (Self), Runtime.NO_ARGUMENTS, Result'Address);
      return Godot.StreamPeerSocket.StreamPeerSocket'Class (Runtime.Wrap (Result,
         Godot.StreamPeerSocket.StreamPeerSocket'Tag, Counted => True, Owned => True));
   end Take_Socket_Connection;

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
         Class := Registry.New_Class (Name, "SocketServer", New_Instance'Unrestricted_Access,
           Free_Instance'Unrestricted_Access, Runs_In_Editor);
         Registry.Register (Class);
      end Register;

      function Get (Item : Godot.Wrapper'Class) return access Extended is
        (Conversions.To_Pointer (Registry.Instance_Of (Godot.Handle (Item), Class)));

   end Extension;

   procedure Register is
   begin
      Runtime.Register_Class ("SocketServer", Godot.SocketServer.SocketServer'Tag, Make'Access);
   end Register;

begin
   Register;
end Godot.SocketServer;
