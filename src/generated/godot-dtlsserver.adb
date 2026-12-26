--  GENERATED from extension_api.json by tools/generate.py. DO NOT EDIT.
--  Regenerate with: make generate

with Godot.PacketPeerDTLS;
with Godot.PacketPeerUDP;
with Godot.Runtime;
with Godot.TLSOptions;
with Interfaces;
with System;
with Ada.Unchecked_Deallocation;
with System.Address_To_Access_Conversions;
with Godot.Registry;

package body Godot.DTLSServer is

   pragma Warnings (Off, "use clause for type*");
   use type Interfaces.Integer_64;
   use type Interfaces.Unsigned_8;
   pragma Warnings (On, "use clause for type*");

   function Make (Handle : System.Address; Counted : Boolean) return Godot.Wrapper'Class is
   begin
      return Result : Godot.DTLSServer.DTLSServer do
         Godot.Wrapper (Result).Handle := Handle;
         Godot.Wrapper (Result).Counted := Counted;
      end return;
   end Make;

   function Create return DTLSServer'Class is
   begin
      return DTLSServer'Class (Runtime.Construct_Object ("DTLSServer", DTLSServer'Tag, Counted => True));
   end Create;

   Setup_Bind : Runtime.Method_Cache;

   function Setup
     (Self           : Godot.DTLSServer.DTLSServer;
      Server_Options : Godot.TLSOptions.TLSOptions'Class) return Godot.Global_Scope.Error is
      Server_Options_Argument : aliased constant System.Address := Godot.Handle (Server_Options);
      Result : aliased Interfaces.Integer_64 := 0;
   begin
      Runtime.Call (Setup_Bind, "DTLSServer", "setup", 1262296096, Godot.Handle (Self),
         [Server_Options_Argument'Address], Result'Address);
      return Godot.Global_Scope.Error'Enum_Val (Result);
   end Setup;

   Take_Connection_Bind : Runtime.Method_Cache;

   function Take_Connection
     (Self     : Godot.DTLSServer.DTLSServer;
      Udp_Peer : Godot.PacketPeerUDP.PacketPeerUDP'Class) return Godot.PacketPeerDTLS.PacketPeerDTLS'Class is
      Udp_Peer_Argument : aliased constant System.Address := Godot.Handle (Udp_Peer);
      Result : aliased System.Address := System.Null_Address;
   begin
      Runtime.Call (Take_Connection_Bind, "DTLSServer", "take_connection", 3946580474, Godot.Handle (Self),
         [Udp_Peer_Argument'Address], Result'Address);
      return Godot.PacketPeerDTLS.PacketPeerDTLS'Class (Runtime.Wrap (Result, Godot.PacketPeerDTLS.PacketPeerDTLS'Tag,
         Counted => True, Owned => True));
   end Take_Connection;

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
         Class := Registry.New_Class (Name, "DTLSServer", New_Instance'Unrestricted_Access,
           Free_Instance'Unrestricted_Access, Runs_In_Editor);
         Registry.Register (Class);
      end Register;

      function Get (Item : Godot.Wrapper'Class) return access Extended is
        (Conversions.To_Pointer (Registry.Instance_Of (Godot.Handle (Item), Class)));

   end Extension;

   procedure Register is
   begin
      Runtime.Register_Class ("DTLSServer", Godot.DTLSServer.DTLSServer'Tag, Make'Access);
   end Register;

begin
   Register;
end Godot.DTLSServer;
