--  GENERATED from extension_api.json by tools/generate.py. DO NOT EDIT.
--  Regenerate with: make generate

with Godot.PacketPeerUDP;
with Godot.Runtime;
with Godot.TLSOptions;
with Interfaces;
with System;

package body Godot.PacketPeerDTLS is

   pragma Warnings (Off, "use clause for type*");
   use type Interfaces.Integer_64;
   use type Interfaces.Unsigned_8;
   pragma Warnings (On, "use clause for type*");

   function Make (Handle : System.Address; Counted : Boolean) return Godot.Wrapper'Class is
   begin
      return Result : Godot.PacketPeerDTLS.PacketPeerDTLS do
         Godot.Wrapper (Result).Handle := Handle;
         Godot.Wrapper (Result).Counted := Counted;
      end return;
   end Make;

   function Create return PacketPeerDTLS'Class is
   begin
      return PacketPeerDTLS'Class (Runtime.Construct_Object ("PacketPeerDTLS", PacketPeerDTLS'Tag));
   end Create;

   Poll_Bind : Runtime.Method_Cache;

   procedure Poll (Self : Godot.PacketPeerDTLS.PacketPeerDTLS) is
   begin
      Runtime.Call (Poll_Bind, "PacketPeerDTLS", "poll", 3218959716, Runtime.Not_Null (Godot.Handle (Self)),
         Runtime.NO_ARGUMENTS, System.Null_Address);
   end Poll;

   Connect_To_Peer_Bind : Runtime.Method_Cache;

   function Connect_To_Peer
     (Self           : Godot.PacketPeerDTLS.PacketPeerDTLS;
      Packet_Peer    : Godot.PacketPeerUDP.PacketPeerUDP'Class;
      Hostname       : Godot.GString;
      Client_Options : Godot.TLSOptions.TLSOptions'Class) return Godot.Global_Scope.Error is
      Packet_Peer_Argument : aliased constant System.Address := Godot.Handle (Packet_Peer);
      Client_Options_Argument : aliased constant System.Address := Godot.Handle (Client_Options);
      Result : aliased Interfaces.Integer_64 := 0;
   begin
      Runtime.Call (Connect_To_Peer_Bind, "PacketPeerDTLS", "connect_to_peer", 2880188099,
         Runtime.Not_Null (Godot.Handle (Self)), [Packet_Peer_Argument'Address, Hostname.Value.Native'Address,
         Client_Options_Argument'Address], Result'Address);
      return Godot.Global_Scope.Error'Enum_Val (Result);
   end Connect_To_Peer;

   procedure Connect_To_Peer
     (Self           : Godot.PacketPeerDTLS.PacketPeerDTLS;
      Packet_Peer    : Godot.PacketPeerUDP.PacketPeerUDP'Class;
      Hostname       : Godot.GString;
      Client_Options : Godot.TLSOptions.TLSOptions'Class) is
      Status_Of_Call : constant Godot.Global_Scope.Error := Connect_To_Peer (Self => Self, Packet_Peer => Packet_Peer,
        Hostname => Hostname, Client_Options => Client_Options);
   begin
      if Godot.Global_Scope."/=" (Status_Of_Call, Godot.Global_Scope.OK) then
         raise Godot_Error with "PacketPeerDTLS.connect_to_peer: " & Status_Of_Call'Image;
      end if;
   end Connect_To_Peer;

   function Connect_To_Peer
     (Self        : Godot.PacketPeerDTLS.PacketPeerDTLS;
      Packet_Peer : Godot.PacketPeerUDP.PacketPeerUDP'Class;
      Hostname    : Godot.GString) return Godot.Global_Scope.Error is
      Packet_Peer_Argument : aliased constant System.Address := Godot.Handle (Packet_Peer);
      Client_Options_Argument : aliased constant System.Address := System.Null_Address;
      Result : aliased Interfaces.Integer_64 := 0;
   begin
      Runtime.Call (Connect_To_Peer_Bind, "PacketPeerDTLS", "connect_to_peer", 2880188099,
         Runtime.Not_Null (Godot.Handle (Self)), [Packet_Peer_Argument'Address, Hostname.Value.Native'Address,
         Client_Options_Argument'Address], Result'Address);
      return Godot.Global_Scope.Error'Enum_Val (Result);
   end Connect_To_Peer;

   procedure Connect_To_Peer
     (Self        : Godot.PacketPeerDTLS.PacketPeerDTLS;
      Packet_Peer : Godot.PacketPeerUDP.PacketPeerUDP'Class;
      Hostname    : Godot.GString) is
      Status_Of_Call : constant Godot.Global_Scope.Error := Connect_To_Peer (Self => Self, Packet_Peer => Packet_Peer,
        Hostname => Hostname);
   begin
      if Godot.Global_Scope."/=" (Status_Of_Call, Godot.Global_Scope.OK) then
         raise Godot_Error with "PacketPeerDTLS.connect_to_peer: " & Status_Of_Call'Image;
      end if;
   end Connect_To_Peer;

   Get_Status_Bind : Runtime.Method_Cache;

   function Get_Status (Self : Godot.PacketPeerDTLS.PacketPeerDTLS) return Godot.PacketPeerDTLS.Status is
      Result : aliased Interfaces.Integer_64 := 0;
   begin
      Runtime.Call (Get_Status_Bind, "PacketPeerDTLS", "get_status", 3248654679,
         Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, Result'Address);
      return Godot.PacketPeerDTLS.Status'Enum_Val (Result);
   end Get_Status;

   Disconnect_From_Peer_Bind : Runtime.Method_Cache;

   procedure Disconnect_From_Peer (Self : Godot.PacketPeerDTLS.PacketPeerDTLS) is
   begin
      Runtime.Call (Disconnect_From_Peer_Bind, "PacketPeerDTLS", "disconnect_from_peer", 3218959716,
         Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, System.Null_Address);
   end Disconnect_From_Peer;

   package body Extension is


      procedure Register is
      begin
         Shared.Start_Class;
         Shared.Finish_Class;
      end Register;

   end Extension;

   procedure Register is
   begin
      Runtime.Register_Class ("PacketPeerDTLS", Godot.PacketPeerDTLS.PacketPeerDTLS'Tag, Make'Access, Counted => True);
   end Register;

begin
   Register;
end Godot.PacketPeerDTLS;
