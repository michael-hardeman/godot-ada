--  GENERATED from extension_api.json by tools/generate.py. DO NOT EDIT.
--  Regenerate with: make generate

with Godot.ENetPacketPeer;
with Godot.Runtime;
with Godot.TLSOptions;
with Interfaces;
with System;
with Ada.Unchecked_Deallocation;
with System.Address_To_Access_Conversions;
with Godot.Registry;

package body Godot.ENetConnection is

   pragma Warnings (Off, "use clause for type*");
   use type Interfaces.Integer_64;
   use type Interfaces.Unsigned_8;
   pragma Warnings (On, "use clause for type*");

   function Make (Handle : System.Address; Counted : Boolean) return Godot.Wrapper'Class is
   begin
      return Result : Godot.ENetConnection.ENetConnection do
         Godot.Wrapper (Result).Handle := Handle;
         Godot.Wrapper (Result).Counted := Counted;
      end return;
   end Make;

   function Create return ENetConnection'Class is
   begin
      return ENetConnection'Class (Runtime.Construct_Object ("ENetConnection", ENetConnection'Tag, Counted => True));
   end Create;

   Create_Host_Bound_Bind : Runtime.Method_Cache;

   function Create_Host_Bound
     (Self          : Godot.ENetConnection.ENetConnection;
      Bind_Address  : Godot.GString;
      Bind_Port     : Integer;
      Max_Peers     : Integer := 32;
      Max_Channels  : Integer := 0;
      In_Bandwidth  : Integer := 0;
      Out_Bandwidth : Integer := 0) return Godot.Global_Scope.Error is
      Bind_Port_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Bind_Port);
      Max_Peers_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Max_Peers);
      Max_Channels_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Max_Channels);
      In_Bandwidth_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (In_Bandwidth);
      Out_Bandwidth_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Out_Bandwidth);
      Result : aliased Interfaces.Integer_64 := 0;
   begin
      Runtime.Call (Create_Host_Bound_Bind, "ENetConnection", "create_host_bound", 1515002313, Godot.Handle (Self),
         [Bind_Address.Value.Native'Address, Bind_Port_Argument'Address, Max_Peers_Argument'Address,
         Max_Channels_Argument'Address, In_Bandwidth_Argument'Address, Out_Bandwidth_Argument'Address], Result'Address);
      return Godot.Global_Scope.Error'Enum_Val (Result);
   end Create_Host_Bound;

   Create_Host_Bind : Runtime.Method_Cache;

   function Create_Host
     (Self          : Godot.ENetConnection.ENetConnection;
      Max_Peers     : Integer := 32;
      Max_Channels  : Integer := 0;
      In_Bandwidth  : Integer := 0;
      Out_Bandwidth : Integer := 0) return Godot.Global_Scope.Error is
      Max_Peers_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Max_Peers);
      Max_Channels_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Max_Channels);
      In_Bandwidth_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (In_Bandwidth);
      Out_Bandwidth_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Out_Bandwidth);
      Result : aliased Interfaces.Integer_64 := 0;
   begin
      Runtime.Call (Create_Host_Bind, "ENetConnection", "create_host", 117198950, Godot.Handle (Self),
         [Max_Peers_Argument'Address, Max_Channels_Argument'Address, In_Bandwidth_Argument'Address,
         Out_Bandwidth_Argument'Address], Result'Address);
      return Godot.Global_Scope.Error'Enum_Val (Result);
   end Create_Host;

   Destroy_Bind : Runtime.Method_Cache;

   procedure Destroy (Self : Godot.ENetConnection.ENetConnection) is
   begin
      Runtime.Call (Destroy_Bind, "ENetConnection", "destroy", 3218959716, Godot.Handle (Self), Runtime.NO_ARGUMENTS,
         System.Null_Address);
   end Destroy;

   Connect_To_Host_Bind : Runtime.Method_Cache;

   function Connect_To_Host
     (Self     : Godot.ENetConnection.ENetConnection;
      Address  : Godot.GString;
      Port     : Integer;
      Channels : Integer := 0;
      Data     : Integer := 0) return Godot.ENetPacketPeer.ENetPacketPeer'Class is
      Port_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Port);
      Channels_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Channels);
      Data_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Data);
      Result : aliased System.Address := System.Null_Address;
   begin
      Runtime.Call (Connect_To_Host_Bind, "ENetConnection", "connect_to_host", 2171300490, Godot.Handle (Self),
         [Address.Value.Native'Address, Port_Argument'Address, Channels_Argument'Address, Data_Argument'Address],
         Result'Address);
      return Godot.ENetPacketPeer.ENetPacketPeer'Class (Runtime.Wrap (Result, Godot.ENetPacketPeer.ENetPacketPeer'Tag,
         Counted => True, Owned => True));
   end Connect_To_Host;

   Service_Bind : Runtime.Method_Cache;

   function Service (Self : Godot.ENetConnection.ENetConnection; Timeout : Integer := 0) return Godot.GArray is
      Timeout_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Timeout);
      Result : aliased Godot.GArray;
   begin
      Runtime.Call (Service_Bind, "ENetConnection", "service", 2402345344, Godot.Handle (Self),
         [Timeout_Argument'Address], Result.Value.Native'Address);
      return Result;
   end Service;

   Flush_Bind : Runtime.Method_Cache;

   procedure Flush (Self : Godot.ENetConnection.ENetConnection) is
   begin
      Runtime.Call (Flush_Bind, "ENetConnection", "flush", 3218959716, Godot.Handle (Self), Runtime.NO_ARGUMENTS,
         System.Null_Address);
   end Flush;

   Bandwidth_Limit_Bind : Runtime.Method_Cache;

   procedure Bandwidth_Limit
     (Self          : Godot.ENetConnection.ENetConnection;
      In_Bandwidth  : Integer := 0;
      Out_Bandwidth : Integer := 0) is
      In_Bandwidth_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (In_Bandwidth);
      Out_Bandwidth_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Out_Bandwidth);
   begin
      Runtime.Call (Bandwidth_Limit_Bind, "ENetConnection", "bandwidth_limit", 2302169788, Godot.Handle (Self),
         [In_Bandwidth_Argument'Address, Out_Bandwidth_Argument'Address], System.Null_Address);
   end Bandwidth_Limit;

   Channel_Limit_Bind : Runtime.Method_Cache;

   procedure Channel_Limit (Self : Godot.ENetConnection.ENetConnection; Limit : Integer) is
      Limit_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Limit);
   begin
      Runtime.Call (Channel_Limit_Bind, "ENetConnection", "channel_limit", 1286410249, Godot.Handle (Self),
         [Limit_Argument'Address], System.Null_Address);
   end Channel_Limit;

   Broadcast_Bind : Runtime.Method_Cache;

   procedure Broadcast
     (Self    : Godot.ENetConnection.ENetConnection;
      Channel : Integer;
      Packet  : Godot.PackedByteArray;
      Flags   : Integer) is
      Channel_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Channel);
      Flags_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Flags);
   begin
      Runtime.Call (Broadcast_Bind, "ENetConnection", "broadcast", 2772371345, Godot.Handle (Self),
         [Channel_Argument'Address, Packet.Value.Native'Address, Flags_Argument'Address], System.Null_Address);
   end Broadcast;

   Compress_Bind : Runtime.Method_Cache;

   procedure Compress (Self : Godot.ENetConnection.ENetConnection; Mode : Godot.ENetConnection.CompressionMode) is
      Mode_Argument : aliased constant Interfaces.Integer_64 := Godot.ENetConnection.CompressionMode'Enum_Rep (Mode);
   begin
      Runtime.Call (Compress_Bind, "ENetConnection", "compress", 2660215187, Godot.Handle (Self),
         [Mode_Argument'Address], System.Null_Address);
   end Compress;

   Dtls_Server_Setup_Bind : Runtime.Method_Cache;

   function Dtls_Server_Setup
     (Self           : Godot.ENetConnection.ENetConnection;
      Server_Options : Godot.TLSOptions.TLSOptions'Class) return Godot.Global_Scope.Error is
      Server_Options_Argument : aliased constant System.Address := Godot.Handle (Server_Options);
      Result : aliased Interfaces.Integer_64 := 0;
   begin
      Runtime.Call (Dtls_Server_Setup_Bind, "ENetConnection", "dtls_server_setup", 1262296096, Godot.Handle (Self),
         [Server_Options_Argument'Address], Result'Address);
      return Godot.Global_Scope.Error'Enum_Val (Result);
   end Dtls_Server_Setup;

   Dtls_Client_Setup_Bind : Runtime.Method_Cache;

   function Dtls_Client_Setup
     (Self           : Godot.ENetConnection.ENetConnection;
      Hostname       : Godot.GString;
      Client_Options : Godot.TLSOptions.TLSOptions'Class) return Godot.Global_Scope.Error is
      Client_Options_Argument : aliased constant System.Address := Godot.Handle (Client_Options);
      Result : aliased Interfaces.Integer_64 := 0;
   begin
      Runtime.Call (Dtls_Client_Setup_Bind, "ENetConnection", "dtls_client_setup", 1966198364, Godot.Handle (Self),
         [Hostname.Value.Native'Address, Client_Options_Argument'Address], Result'Address);
      return Godot.Global_Scope.Error'Enum_Val (Result);
   end Dtls_Client_Setup;

   Refuse_New_Connections_Bind : Runtime.Method_Cache;

   procedure Refuse_New_Connections (Self : Godot.ENetConnection.ENetConnection; Refuse : Boolean) is
      Refuse_Argument : aliased constant Interfaces.Unsigned_8 := Boolean'Pos (Refuse);
   begin
      Runtime.Call (Refuse_New_Connections_Bind, "ENetConnection", "refuse_new_connections", 2586408642,
         Godot.Handle (Self), [Refuse_Argument'Address], System.Null_Address);
   end Refuse_New_Connections;

   Pop_Statistic_Bind : Runtime.Method_Cache;

   function Pop_Statistic
     (Self      : Godot.ENetConnection.ENetConnection;
      Statistic : Godot.ENetConnection.HostStatistic) return Long_Float is
      Statistic_Argument : aliased constant Interfaces.Integer_64 :=
        Godot.ENetConnection.HostStatistic'Enum_Rep (Statistic);
      Result : aliased Long_Float := 0.0;
   begin
      Runtime.Call (Pop_Statistic_Bind, "ENetConnection", "pop_statistic", 2166904170, Godot.Handle (Self),
         [Statistic_Argument'Address], Result'Address);
      return Result;
   end Pop_Statistic;

   Get_Max_Channels_Bind : Runtime.Method_Cache;

   function Get_Max_Channels (Self : Godot.ENetConnection.ENetConnection) return Integer is
      Result : aliased Interfaces.Integer_64 := 0;
   begin
      Runtime.Call (Get_Max_Channels_Bind, "ENetConnection", "get_max_channels", 3905245786, Godot.Handle (Self),
         Runtime.NO_ARGUMENTS, Result'Address);
      return Integer (Result);
   end Get_Max_Channels;

   Get_Local_Port_Bind : Runtime.Method_Cache;

   function Get_Local_Port (Self : Godot.ENetConnection.ENetConnection) return Integer is
      Result : aliased Interfaces.Integer_64 := 0;
   begin
      Runtime.Call (Get_Local_Port_Bind, "ENetConnection", "get_local_port", 3905245786, Godot.Handle (Self),
         Runtime.NO_ARGUMENTS, Result'Address);
      return Integer (Result);
   end Get_Local_Port;

   Get_Peers_Bind : Runtime.Method_Cache;

   function Get_Peers (Self : Godot.ENetConnection.ENetConnection) return Godot.GArray is
      Result : aliased Godot.GArray;
   begin
      Runtime.Call (Get_Peers_Bind, "ENetConnection", "get_peers", 2915620761, Godot.Handle (Self),
         Runtime.NO_ARGUMENTS, Result.Value.Native'Address);
      return Result;
   end Get_Peers;

   Socket_Send_Bind : Runtime.Method_Cache;

   procedure Socket_Send
     (Self                : Godot.ENetConnection.ENetConnection;
      Destination_Address : Godot.GString;
      Destination_Port    : Integer;
      Packet              : Godot.PackedByteArray) is
      Destination_Port_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Destination_Port);
   begin
      Runtime.Call (Socket_Send_Bind, "ENetConnection", "socket_send", 1100646812, Godot.Handle (Self),
         [Destination_Address.Value.Native'Address, Destination_Port_Argument'Address, Packet.Value.Native'Address],
         System.Null_Address);
   end Socket_Send;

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
         Class := Registry.New_Class (Name, "ENetConnection", New_Instance'Unrestricted_Access,
           Free_Instance'Unrestricted_Access, Runs_In_Editor);
         Registry.Register (Class);
      end Register;

      function Get (Item : Godot.Wrapper'Class) return access Extended is
        (Conversions.To_Pointer (Registry.Instance_Of (Godot.Handle (Item), Class)));

   end Extension;

   procedure Register is
   begin
      Runtime.Register_Class ("ENetConnection", Godot.ENetConnection.ENetConnection'Tag, Make'Access);
   end Register;

begin
   Register;
end Godot.ENetConnection;
