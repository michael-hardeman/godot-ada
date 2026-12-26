--  GENERATED from extension_api.json by tools/generate.py. DO NOT EDIT.
--  Regenerate with: make generate

with Godot.Runtime;
with Godot.TLSOptions;
with Interfaces;
with System;
with Ada.Unchecked_Deallocation;
with System.Address_To_Access_Conversions;
with Godot.Registry;

package body Godot.StreamPeerTLS is

   pragma Warnings (Off, "use clause for type*");
   use type Interfaces.Integer_64;
   use type Interfaces.Unsigned_8;
   pragma Warnings (On, "use clause for type*");

   function Make (Handle : System.Address; Counted : Boolean) return Godot.Wrapper'Class is
   begin
      return Result : Godot.StreamPeerTLS.StreamPeerTLS do
         Godot.Wrapper (Result).Handle := Handle;
         Godot.Wrapper (Result).Counted := Counted;
      end return;
   end Make;

   function Create return StreamPeerTLS'Class is
   begin
      return StreamPeerTLS'Class (Runtime.Construct_Object ("StreamPeerTLS", StreamPeerTLS'Tag, Counted => True));
   end Create;

   Poll_Bind : Runtime.Method_Cache;

   procedure Poll (Self : Godot.StreamPeerTLS.StreamPeerTLS) is
   begin
      Runtime.Call (Poll_Bind, "StreamPeerTLS", "poll", 3218959716, Godot.Handle (Self), Runtime.NO_ARGUMENTS,
         System.Null_Address);
   end Poll;

   Accept_Stream_Bind : Runtime.Method_Cache;

   function Accept_Stream
     (Self           : Godot.StreamPeerTLS.StreamPeerTLS;
      Stream         : Godot.StreamPeer.StreamPeer'Class;
      Server_Options : Godot.TLSOptions.TLSOptions'Class) return Godot.Global_Scope.Error is
      Stream_Argument : aliased constant System.Address := Godot.Handle (Stream);
      Server_Options_Argument : aliased constant System.Address := Godot.Handle (Server_Options);
      Result : aliased Interfaces.Integer_64 := 0;
   begin
      Runtime.Call (Accept_Stream_Bind, "StreamPeerTLS", "accept_stream", 4292689651, Godot.Handle (Self),
         [Stream_Argument'Address, Server_Options_Argument'Address], Result'Address);
      return Godot.Global_Scope.Error'Enum_Val (Result);
   end Accept_Stream;

   Connect_To_Stream_Bind : Runtime.Method_Cache;

   function Connect_To_Stream
     (Self           : Godot.StreamPeerTLS.StreamPeerTLS;
      Stream         : Godot.StreamPeer.StreamPeer'Class;
      Common_Name    : Godot.GString;
      Client_Options : Godot.TLSOptions.TLSOptions'Class) return Godot.Global_Scope.Error is
      Stream_Argument : aliased constant System.Address := Godot.Handle (Stream);
      Client_Options_Argument : aliased constant System.Address := Godot.Handle (Client_Options);
      Result : aliased Interfaces.Integer_64 := 0;
   begin
      Runtime.Call (Connect_To_Stream_Bind, "StreamPeerTLS", "connect_to_stream", 57169517, Godot.Handle (Self),
         [Stream_Argument'Address, Common_Name.Value.Native'Address, Client_Options_Argument'Address], Result'Address);
      return Godot.Global_Scope.Error'Enum_Val (Result);
   end Connect_To_Stream;

   Get_Status_Bind : Runtime.Method_Cache;

   function Get_Status (Self : Godot.StreamPeerTLS.StreamPeerTLS) return Godot.StreamPeerTLS.Status is
      Result : aliased Interfaces.Integer_64 := 0;
   begin
      Runtime.Call (Get_Status_Bind, "StreamPeerTLS", "get_status", 1128380576, Godot.Handle (Self),
         Runtime.NO_ARGUMENTS, Result'Address);
      return Godot.StreamPeerTLS.Status'Enum_Val (Result);
   end Get_Status;

   Get_Stream_Bind : Runtime.Method_Cache;

   function Get_Stream (Self : Godot.StreamPeerTLS.StreamPeerTLS) return Godot.StreamPeer.StreamPeer'Class is
      Result : aliased System.Address := System.Null_Address;
   begin
      Runtime.Call (Get_Stream_Bind, "StreamPeerTLS", "get_stream", 2741655269, Godot.Handle (Self),
         Runtime.NO_ARGUMENTS, Result'Address);
      return Godot.StreamPeer.StreamPeer'Class (Runtime.Wrap (Result, Godot.StreamPeer.StreamPeer'Tag,
         Counted => True, Owned => True));
   end Get_Stream;

   Disconnect_From_Stream_Bind : Runtime.Method_Cache;

   procedure Disconnect_From_Stream (Self : Godot.StreamPeerTLS.StreamPeerTLS) is
   begin
      Runtime.Call (Disconnect_From_Stream_Bind, "StreamPeerTLS", "disconnect_from_stream", 3218959716,
         Godot.Handle (Self), Runtime.NO_ARGUMENTS, System.Null_Address);
   end Disconnect_From_Stream;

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
         Class := Registry.New_Class (Name, "StreamPeerTLS", New_Instance'Unrestricted_Access,
           Free_Instance'Unrestricted_Access, Runs_In_Editor);
         Registry.Register (Class);
      end Register;

      function Get (Item : Godot.Wrapper'Class) return access Extended is
        (Conversions.To_Pointer (Registry.Instance_Of (Godot.Handle (Item), Class)));

   end Extension;

   procedure Register is
   begin
      Runtime.Register_Class ("StreamPeerTLS", Godot.StreamPeerTLS.StreamPeerTLS'Tag, Make'Access);
   end Register;

begin
   Register;
end Godot.StreamPeerTLS;
