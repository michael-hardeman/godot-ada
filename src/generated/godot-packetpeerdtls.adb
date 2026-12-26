--  GENERATED from extension_api.json by tools/generate.py. DO NOT EDIT.
--  Regenerate with: make generate

with Godot.PacketPeerUDP;
with Godot.Runtime;
with Godot.TLSOptions;
with Interfaces;
with System;
with Ada.Unchecked_Deallocation;
with System.Address_To_Access_Conversions;
with Godot.Registry;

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
      return PacketPeerDTLS'Class (Runtime.Construct_Object ("PacketPeerDTLS", PacketPeerDTLS'Tag, Counted => True));
   end Create;

   Poll_Bind : Runtime.Method_Cache;

   procedure Poll (Self : Godot.PacketPeerDTLS.PacketPeerDTLS) is
   begin
      Runtime.Call (Poll_Bind, "PacketPeerDTLS", "poll", 3218959716, Godot.Handle (Self), Runtime.NO_ARGUMENTS,
         System.Null_Address);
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
      Runtime.Call (Connect_To_Peer_Bind, "PacketPeerDTLS", "connect_to_peer", 2880188099, Godot.Handle (Self),
         [Packet_Peer_Argument'Address, Hostname.Value.Native'Address, Client_Options_Argument'Address],
         Result'Address);
      return Godot.Global_Scope.Error'Enum_Val (Result);
   end Connect_To_Peer;

   Get_Status_Bind : Runtime.Method_Cache;

   function Get_Status (Self : Godot.PacketPeerDTLS.PacketPeerDTLS) return Godot.PacketPeerDTLS.Status is
      Result : aliased Interfaces.Integer_64 := 0;
   begin
      Runtime.Call (Get_Status_Bind, "PacketPeerDTLS", "get_status", 3248654679, Godot.Handle (Self),
         Runtime.NO_ARGUMENTS, Result'Address);
      return Godot.PacketPeerDTLS.Status'Enum_Val (Result);
   end Get_Status;

   Disconnect_From_Peer_Bind : Runtime.Method_Cache;

   procedure Disconnect_From_Peer (Self : Godot.PacketPeerDTLS.PacketPeerDTLS) is
   begin
      Runtime.Call (Disconnect_From_Peer_Bind, "PacketPeerDTLS", "disconnect_from_peer", 3218959716,
         Godot.Handle (Self), Runtime.NO_ARGUMENTS, System.Null_Address);
   end Disconnect_From_Peer;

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
         Class := Registry.New_Class (Name, "PacketPeerDTLS", New_Instance'Unrestricted_Access,
           Free_Instance'Unrestricted_Access, Runs_In_Editor);
         Registry.Register (Class);
      end Register;

      function Get (Item : Godot.Wrapper'Class) return access Extended is
        (Conversions.To_Pointer (Registry.Instance_Of (Godot.Handle (Item), Class)));

   end Extension;

   procedure Register is
   begin
      Runtime.Register_Class ("PacketPeerDTLS", Godot.PacketPeerDTLS.PacketPeerDTLS'Tag, Make'Access);
   end Register;

begin
   Register;
end Godot.PacketPeerDTLS;
