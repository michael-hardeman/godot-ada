--  GENERATED from extension_api.json by tools/generate.py. DO NOT EDIT.
--  Regenerate with: make generate

with Godot.PacketPeerDTLS;
with Godot.PacketPeerUDP;
with Godot.Runtime;
with Godot.TLSOptions;
with Interfaces;
with System;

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
      return DTLSServer'Class (Runtime.Construct_Object ("DTLSServer", DTLSServer'Tag));
   end Create;

   Setup_Bind : Runtime.Method_Cache;

   function Setup
     (Self           : Godot.DTLSServer.DTLSServer;
      Server_Options : Godot.TLSOptions.TLSOptions'Class) return Godot.Global_Scope.Error is
      Server_Options_Argument : aliased constant System.Address := Godot.Handle (Server_Options);
      Result : aliased Interfaces.Integer_64 := 0;
   begin
      Runtime.Call (Setup_Bind, "DTLSServer", "setup", 1262296096, Runtime.Not_Null (Godot.Handle (Self)),
         [Server_Options_Argument'Address], Result'Address);
      return Godot.Global_Scope.Error'Enum_Val (Result);
   end Setup;

   procedure Setup (Self : Godot.DTLSServer.DTLSServer; Server_Options : Godot.TLSOptions.TLSOptions'Class) is
      Status_Of_Call : constant Godot.Global_Scope.Error := Setup (Self => Self, Server_Options => Server_Options);
   begin
      if Godot.Global_Scope."/=" (Status_Of_Call, Godot.Global_Scope.OK) then
         raise Godot_Error with "DTLSServer.setup: " & Status_Of_Call'Image;
      end if;
   end Setup;

   Take_Connection_Bind : Runtime.Method_Cache;

   function Take_Connection
     (Self     : Godot.DTLSServer.DTLSServer;
      Udp_Peer : Godot.PacketPeerUDP.PacketPeerUDP'Class) return Godot.PacketPeerDTLS.PacketPeerDTLS'Class is
      Udp_Peer_Argument : aliased constant System.Address := Godot.Handle (Udp_Peer);
      Result : aliased System.Address := System.Null_Address;
   begin
      Runtime.Call (Take_Connection_Bind, "DTLSServer", "take_connection", 3946580474,
         Runtime.Not_Null (Godot.Handle (Self)), [Udp_Peer_Argument'Address], Result'Address);
      return Godot.PacketPeerDTLS.PacketPeerDTLS'Class (Runtime.Wrap (Result, Godot.PacketPeerDTLS.PacketPeerDTLS'Tag,
         Owned => True));
   end Take_Connection;

   package body Extension is


      procedure Register is
      begin
         Shared.Start_Class;
         Shared.Finish_Class;
      end Register;

   end Extension;

   procedure Register is
   begin
      Runtime.Register_Class ("DTLSServer", Godot.DTLSServer.DTLSServer'Tag, Make'Access, Counted => True);
   end Register;

begin
   Register;
end Godot.DTLSServer;
