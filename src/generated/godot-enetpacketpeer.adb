--  GENERATED from extension_api.json by tools/generate.py. DO NOT EDIT.
--  Regenerate with: make generate

with Godot.Runtime;
with Interfaces;
with System;
with Ada.Unchecked_Deallocation;
with System.Address_To_Access_Conversions;
with Godot.Registry;

package body Godot.ENetPacketPeer is

   pragma Warnings (Off, "use clause for type*");
   use type Interfaces.Integer_64;
   use type Interfaces.Unsigned_8;
   pragma Warnings (On, "use clause for type*");

   function Make (Handle : System.Address; Counted : Boolean) return Godot.Wrapper'Class is
   begin
      return Result : Godot.ENetPacketPeer.ENetPacketPeer do
         Godot.Wrapper (Result).Handle := Handle;
         Godot.Wrapper (Result).Counted := Counted;
      end return;
   end Make;

   Peer_Disconnect_Bind : Runtime.Method_Cache;

   procedure Peer_Disconnect (Self : Godot.ENetPacketPeer.ENetPacketPeer; Data : Integer := 0) is
      Data_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Data);
   begin
      Runtime.Call (Peer_Disconnect_Bind, "ENetPacketPeer", "peer_disconnect", 1995695955, Godot.Handle (Self),
         [Data_Argument'Address], System.Null_Address);
   end Peer_Disconnect;

   Peer_Disconnect_Later_Bind : Runtime.Method_Cache;

   procedure Peer_Disconnect_Later (Self : Godot.ENetPacketPeer.ENetPacketPeer; Data : Integer := 0) is
      Data_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Data);
   begin
      Runtime.Call (Peer_Disconnect_Later_Bind, "ENetPacketPeer", "peer_disconnect_later", 1995695955,
         Godot.Handle (Self), [Data_Argument'Address], System.Null_Address);
   end Peer_Disconnect_Later;

   Peer_Disconnect_Now_Bind : Runtime.Method_Cache;

   procedure Peer_Disconnect_Now (Self : Godot.ENetPacketPeer.ENetPacketPeer; Data : Integer := 0) is
      Data_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Data);
   begin
      Runtime.Call (Peer_Disconnect_Now_Bind, "ENetPacketPeer", "peer_disconnect_now", 1995695955,
         Godot.Handle (Self), [Data_Argument'Address], System.Null_Address);
   end Peer_Disconnect_Now;

   Ping_Bind : Runtime.Method_Cache;

   procedure Ping (Self : Godot.ENetPacketPeer.ENetPacketPeer) is
   begin
      Runtime.Call (Ping_Bind, "ENetPacketPeer", "ping", 3218959716, Godot.Handle (Self), Runtime.NO_ARGUMENTS,
         System.Null_Address);
   end Ping;

   Ping_Interval_Bind : Runtime.Method_Cache;

   procedure Ping_Interval (Self : Godot.ENetPacketPeer.ENetPacketPeer; Ping_Interval_Value : Integer) is
      Ping_Interval_Value_Argument : aliased constant Interfaces.Integer_64 :=
        Interfaces.Integer_64 (Ping_Interval_Value);
   begin
      Runtime.Call (Ping_Interval_Bind, "ENetPacketPeer", "ping_interval", 1286410249, Godot.Handle (Self),
         [Ping_Interval_Value_Argument'Address], System.Null_Address);
   end Ping_Interval;

   Reset_Bind : Runtime.Method_Cache;

   procedure Reset (Self : Godot.ENetPacketPeer.ENetPacketPeer) is
   begin
      Runtime.Call (Reset_Bind, "ENetPacketPeer", "reset", 3218959716, Godot.Handle (Self), Runtime.NO_ARGUMENTS,
         System.Null_Address);
   end Reset;

   Send_Bind : Runtime.Method_Cache;

   function Send
     (Self    : Godot.ENetPacketPeer.ENetPacketPeer;
      Channel : Integer;
      Packet  : Godot.PackedByteArray;
      Flags   : Integer) return Godot.Global_Scope.Error is
      Channel_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Channel);
      Flags_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Flags);
      Result : aliased Interfaces.Integer_64 := 0;
   begin
      Runtime.Call (Send_Bind, "ENetPacketPeer", "send", 120522849, Godot.Handle (Self), [Channel_Argument'Address,
         Packet.Value.Native'Address, Flags_Argument'Address], Result'Address);
      return Godot.Global_Scope.Error'Enum_Val (Result);
   end Send;

   Throttle_Configure_Bind : Runtime.Method_Cache;

   procedure Throttle_Configure
     (Self         : Godot.ENetPacketPeer.ENetPacketPeer;
      Interval     : Integer;
      Acceleration : Integer;
      Deceleration : Integer) is
      Interval_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Interval);
      Acceleration_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Acceleration);
      Deceleration_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Deceleration);
   begin
      Runtime.Call (Throttle_Configure_Bind, "ENetPacketPeer", "throttle_configure", 1649997291, Godot.Handle (Self),
         [Interval_Argument'Address, Acceleration_Argument'Address, Deceleration_Argument'Address],
         System.Null_Address);
   end Throttle_Configure;

   Set_Timeout_Bind : Runtime.Method_Cache;

   procedure Set_Timeout
     (Self        : Godot.ENetPacketPeer.ENetPacketPeer;
      Timeout     : Integer;
      Timeout_Min : Integer;
      Timeout_Max : Integer) is
      Timeout_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Timeout);
      Timeout_Min_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Timeout_Min);
      Timeout_Max_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Timeout_Max);
   begin
      Runtime.Call (Set_Timeout_Bind, "ENetPacketPeer", "set_timeout", 1649997291, Godot.Handle (Self),
         [Timeout_Argument'Address, Timeout_Min_Argument'Address, Timeout_Max_Argument'Address], System.Null_Address);
   end Set_Timeout;

   Get_Packet_Flags_Bind : Runtime.Method_Cache;

   function Get_Packet_Flags (Self : Godot.ENetPacketPeer.ENetPacketPeer) return Integer is
      Result : aliased Interfaces.Integer_64 := 0;
   begin
      Runtime.Call (Get_Packet_Flags_Bind, "ENetPacketPeer", "get_packet_flags", 3905245786, Godot.Handle (Self),
         Runtime.NO_ARGUMENTS, Result'Address);
      return Integer (Result);
   end Get_Packet_Flags;

   Get_Remote_Address_Bind : Runtime.Method_Cache;

   function Get_Remote_Address (Self : Godot.ENetPacketPeer.ENetPacketPeer) return Godot.GString is
      Result : aliased Godot.GString;
   begin
      Runtime.Call (Get_Remote_Address_Bind, "ENetPacketPeer", "get_remote_address", 201670096, Godot.Handle (Self),
         Runtime.NO_ARGUMENTS, Result.Value.Native'Address);
      return Result;
   end Get_Remote_Address;

   Get_Remote_Port_Bind : Runtime.Method_Cache;

   function Get_Remote_Port (Self : Godot.ENetPacketPeer.ENetPacketPeer) return Integer is
      Result : aliased Interfaces.Integer_64 := 0;
   begin
      Runtime.Call (Get_Remote_Port_Bind, "ENetPacketPeer", "get_remote_port", 3905245786, Godot.Handle (Self),
         Runtime.NO_ARGUMENTS, Result'Address);
      return Integer (Result);
   end Get_Remote_Port;

   Get_Statistic_Bind : Runtime.Method_Cache;

   function Get_Statistic
     (Self      : Godot.ENetPacketPeer.ENetPacketPeer;
      Statistic : Godot.ENetPacketPeer.PeerStatistic) return Long_Float is
      Statistic_Argument : aliased constant Interfaces.Integer_64 :=
        Godot.ENetPacketPeer.PeerStatistic'Enum_Rep (Statistic);
      Result : aliased Long_Float := 0.0;
   begin
      Runtime.Call (Get_Statistic_Bind, "ENetPacketPeer", "get_statistic", 1642578323, Godot.Handle (Self),
         [Statistic_Argument'Address], Result'Address);
      return Result;
   end Get_Statistic;

   Get_State_Bind : Runtime.Method_Cache;

   function Get_State (Self : Godot.ENetPacketPeer.ENetPacketPeer) return Godot.ENetPacketPeer.PeerState is
      Result : aliased Interfaces.Integer_64 := 0;
   begin
      Runtime.Call (Get_State_Bind, "ENetPacketPeer", "get_state", 711068532, Godot.Handle (Self),
         Runtime.NO_ARGUMENTS, Result'Address);
      return Godot.ENetPacketPeer.PeerState'Enum_Val (Result);
   end Get_State;

   Get_Channels_Bind : Runtime.Method_Cache;

   function Get_Channels (Self : Godot.ENetPacketPeer.ENetPacketPeer) return Integer is
      Result : aliased Interfaces.Integer_64 := 0;
   begin
      Runtime.Call (Get_Channels_Bind, "ENetPacketPeer", "get_channels", 3905245786, Godot.Handle (Self),
         Runtime.NO_ARGUMENTS, Result'Address);
      return Integer (Result);
   end Get_Channels;

   Is_Active_Bind : Runtime.Method_Cache;

   function Is_Active (Self : Godot.ENetPacketPeer.ENetPacketPeer) return Boolean is
      Result : aliased Interfaces.Unsigned_8 := 0;
   begin
      Runtime.Call (Is_Active_Bind, "ENetPacketPeer", "is_active", 36873697, Godot.Handle (Self),
         Runtime.NO_ARGUMENTS, Result'Address);
      return Result /= 0;
   end Is_Active;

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
         Class := Registry.New_Class (Name, "ENetPacketPeer", New_Instance'Unrestricted_Access,
           Free_Instance'Unrestricted_Access, Runs_In_Editor);
         Registry.Register (Class);
      end Register;

      function Get (Item : Godot.Wrapper'Class) return access Extended is
        (Conversions.To_Pointer (Registry.Instance_Of (Godot.Handle (Item), Class)));

   end Extension;

   procedure Register is
   begin
      Runtime.Register_Class ("ENetPacketPeer", Godot.ENetPacketPeer.ENetPacketPeer'Tag, Make'Access);
   end Register;

begin
   Register;
end Godot.ENetPacketPeer;
