--  GENERATED from extension_api.json by tools/generate.py. DO NOT EDIT.
--  Regenerate with: make generate

with Godot.Runtime;
with Interfaces;
with System;
with Ada.Unchecked_Deallocation;
with System.Address_To_Access_Conversions;
with Godot.Registry;

package body Godot.PacketPeerUDP is

   pragma Warnings (Off, "use clause for type*");
   use type Interfaces.Integer_64;
   use type Interfaces.Unsigned_8;
   pragma Warnings (On, "use clause for type*");

   function Make (Handle : System.Address; Counted : Boolean) return Godot.Wrapper'Class is
   begin
      return Result : Godot.PacketPeerUDP.PacketPeerUDP do
         Godot.Wrapper (Result).Handle := Handle;
         Godot.Wrapper (Result).Counted := Counted;
      end return;
   end Make;

   function Create return PacketPeerUDP'Class is
   begin
      return PacketPeerUDP'Class (Runtime.Construct_Object ("PacketPeerUDP", PacketPeerUDP'Tag, Counted => True));
   end Create;

   Bind_Bind : Runtime.Method_Cache;

   function Bind
     (Self          : Godot.PacketPeerUDP.PacketPeerUDP;
      Port          : Integer;
      Bind_Address  : Godot.GString := +"*";
      Recv_Buf_Size : Integer := 65536) return Godot.Global_Scope.Error is
      Port_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Port);
      Recv_Buf_Size_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Recv_Buf_Size);
      Result : aliased Interfaces.Integer_64 := 0;
   begin
      Runtime.Call (Bind_Bind, "PacketPeerUDP", "bind", 4051239242, Godot.Handle (Self), [Port_Argument'Address,
         Bind_Address.Value.Native'Address, Recv_Buf_Size_Argument'Address], Result'Address);
      return Godot.Global_Scope.Error'Enum_Val (Result);
   end Bind;

   Close_Bind : Runtime.Method_Cache;

   procedure Close (Self : Godot.PacketPeerUDP.PacketPeerUDP) is
   begin
      Runtime.Call (Close_Bind, "PacketPeerUDP", "close", 3218959716, Godot.Handle (Self), Runtime.NO_ARGUMENTS,
         System.Null_Address);
   end Close;

   Wait_Bind : Runtime.Method_Cache;

   function Wait (Self : Godot.PacketPeerUDP.PacketPeerUDP) return Godot.Global_Scope.Error is
      Result : aliased Interfaces.Integer_64 := 0;
   begin
      Runtime.Call (Wait_Bind, "PacketPeerUDP", "wait", 166280745, Godot.Handle (Self), Runtime.NO_ARGUMENTS,
         Result'Address);
      return Godot.Global_Scope.Error'Enum_Val (Result);
   end Wait;

   Is_Bound_Bind : Runtime.Method_Cache;

   function Is_Bound (Self : Godot.PacketPeerUDP.PacketPeerUDP) return Boolean is
      Result : aliased Interfaces.Unsigned_8 := 0;
   begin
      Runtime.Call (Is_Bound_Bind, "PacketPeerUDP", "is_bound", 36873697, Godot.Handle (Self), Runtime.NO_ARGUMENTS,
         Result'Address);
      return Result /= 0;
   end Is_Bound;

   Connect_To_Host_Bind : Runtime.Method_Cache;

   function Connect_To_Host
     (Self : Godot.PacketPeerUDP.PacketPeerUDP;
      Host : Godot.GString;
      Port : Integer) return Godot.Global_Scope.Error is
      Port_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Port);
      Result : aliased Interfaces.Integer_64 := 0;
   begin
      Runtime.Call (Connect_To_Host_Bind, "PacketPeerUDP", "connect_to_host", 993915709, Godot.Handle (Self),
         [Host.Value.Native'Address, Port_Argument'Address], Result'Address);
      return Godot.Global_Scope.Error'Enum_Val (Result);
   end Connect_To_Host;

   Is_Socket_Connected_Bind : Runtime.Method_Cache;

   function Is_Socket_Connected (Self : Godot.PacketPeerUDP.PacketPeerUDP) return Boolean is
      Result : aliased Interfaces.Unsigned_8 := 0;
   begin
      Runtime.Call (Is_Socket_Connected_Bind, "PacketPeerUDP", "is_socket_connected", 36873697, Godot.Handle (Self),
         Runtime.NO_ARGUMENTS, Result'Address);
      return Result /= 0;
   end Is_Socket_Connected;

   Get_Packet_Ip_Bind : Runtime.Method_Cache;

   function Get_Packet_Ip (Self : Godot.PacketPeerUDP.PacketPeerUDP) return Godot.GString is
      Result : aliased Godot.GString;
   begin
      Runtime.Call (Get_Packet_Ip_Bind, "PacketPeerUDP", "get_packet_ip", 201670096, Godot.Handle (Self),
         Runtime.NO_ARGUMENTS, Result.Value.Native'Address);
      return Result;
   end Get_Packet_Ip;

   Get_Packet_Port_Bind : Runtime.Method_Cache;

   function Get_Packet_Port (Self : Godot.PacketPeerUDP.PacketPeerUDP) return Integer is
      Result : aliased Interfaces.Integer_64 := 0;
   begin
      Runtime.Call (Get_Packet_Port_Bind, "PacketPeerUDP", "get_packet_port", 3905245786, Godot.Handle (Self),
         Runtime.NO_ARGUMENTS, Result'Address);
      return Integer (Result);
   end Get_Packet_Port;

   Get_Local_Port_Bind : Runtime.Method_Cache;

   function Get_Local_Port (Self : Godot.PacketPeerUDP.PacketPeerUDP) return Integer is
      Result : aliased Interfaces.Integer_64 := 0;
   begin
      Runtime.Call (Get_Local_Port_Bind, "PacketPeerUDP", "get_local_port", 3905245786, Godot.Handle (Self),
         Runtime.NO_ARGUMENTS, Result'Address);
      return Integer (Result);
   end Get_Local_Port;

   Set_Dest_Address_Bind : Runtime.Method_Cache;

   function Set_Dest_Address
     (Self : Godot.PacketPeerUDP.PacketPeerUDP;
      Host : Godot.GString;
      Port : Integer) return Godot.Global_Scope.Error is
      Port_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Port);
      Result : aliased Interfaces.Integer_64 := 0;
   begin
      Runtime.Call (Set_Dest_Address_Bind, "PacketPeerUDP", "set_dest_address", 993915709, Godot.Handle (Self),
         [Host.Value.Native'Address, Port_Argument'Address], Result'Address);
      return Godot.Global_Scope.Error'Enum_Val (Result);
   end Set_Dest_Address;

   Set_Broadcast_Enabled_Bind : Runtime.Method_Cache;

   procedure Set_Broadcast_Enabled (Self : Godot.PacketPeerUDP.PacketPeerUDP; Enabled : Boolean) is
      Enabled_Argument : aliased constant Interfaces.Unsigned_8 := Boolean'Pos (Enabled);
   begin
      Runtime.Call (Set_Broadcast_Enabled_Bind, "PacketPeerUDP", "set_broadcast_enabled", 2586408642,
         Godot.Handle (Self), [Enabled_Argument'Address], System.Null_Address);
   end Set_Broadcast_Enabled;

   Join_Multicast_Group_Bind : Runtime.Method_Cache;

   function Join_Multicast_Group
     (Self              : Godot.PacketPeerUDP.PacketPeerUDP;
      Multicast_Address : Godot.GString;
      Interface_Name    : Godot.GString) return Godot.Global_Scope.Error is
      Result : aliased Interfaces.Integer_64 := 0;
   begin
      Runtime.Call (Join_Multicast_Group_Bind, "PacketPeerUDP", "join_multicast_group", 852856452,
         Godot.Handle (Self), [Multicast_Address.Value.Native'Address, Interface_Name.Value.Native'Address],
         Result'Address);
      return Godot.Global_Scope.Error'Enum_Val (Result);
   end Join_Multicast_Group;

   Leave_Multicast_Group_Bind : Runtime.Method_Cache;

   function Leave_Multicast_Group
     (Self              : Godot.PacketPeerUDP.PacketPeerUDP;
      Multicast_Address : Godot.GString;
      Interface_Name    : Godot.GString) return Godot.Global_Scope.Error is
      Result : aliased Interfaces.Integer_64 := 0;
   begin
      Runtime.Call (Leave_Multicast_Group_Bind, "PacketPeerUDP", "leave_multicast_group", 852856452,
         Godot.Handle (Self), [Multicast_Address.Value.Native'Address, Interface_Name.Value.Native'Address],
         Result'Address);
      return Godot.Global_Scope.Error'Enum_Val (Result);
   end Leave_Multicast_Group;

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
         Class := Registry.New_Class (Name, "PacketPeerUDP", New_Instance'Unrestricted_Access,
           Free_Instance'Unrestricted_Access, Runs_In_Editor);
         Registry.Register (Class);
      end Register;

      function Get (Item : Godot.Wrapper'Class) return access Extended is
        (Conversions.To_Pointer (Registry.Instance_Of (Godot.Handle (Item), Class)));

   end Extension;

   procedure Register is
   begin
      Runtime.Register_Class ("PacketPeerUDP", Godot.PacketPeerUDP.PacketPeerUDP'Tag, Make'Access);
   end Register;

begin
   Register;
end Godot.PacketPeerUDP;
