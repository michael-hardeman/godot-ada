--  GENERATED from extension_api.json by tools/generate.py. DO NOT EDIT.
--  Regenerate with: make generate

with Godot.Global_Scope;
with Godot.PacketPeer;

package Godot.ENetPacketPeer is

   type ENetPacketPeer is new Godot.PacketPeer.PacketPeer with null record;

   PACKET_LOSS_SCALE : constant := 65536;
   PACKET_THROTTLE_SCALE : constant := 32;
   FLAG_RELIABLE : constant := 1;
   FLAG_UNSEQUENCED : constant := 2;
   FLAG_UNRELIABLE_FRAGMENT : constant := 8;

   type PeerState is
     (STATE_DISCONNECTED,
      STATE_CONNECTING,
      STATE_ACKNOWLEDGING_CONNECT,
      STATE_CONNECTION_PENDING,
      STATE_CONNECTION_SUCCEEDED,
      STATE_CONNECTED,
      STATE_DISCONNECT_LATER,
      STATE_DISCONNECTING,
      STATE_ACKNOWLEDGING_DISCONNECT,
      STATE_ZOMBIE);
   for PeerState use
     (STATE_DISCONNECTED => 0,
      STATE_CONNECTING => 1,
      STATE_ACKNOWLEDGING_CONNECT => 2,
      STATE_CONNECTION_PENDING => 3,
      STATE_CONNECTION_SUCCEEDED => 4,
      STATE_CONNECTED => 5,
      STATE_DISCONNECT_LATER => 6,
      STATE_DISCONNECTING => 7,
      STATE_ACKNOWLEDGING_DISCONNECT => 8,
      STATE_ZOMBIE => 9);
   for PeerState'Size use 64;

   type PeerStatistic is
     (PEER_PACKET_LOSS,
      PEER_PACKET_LOSS_VARIANCE,
      PEER_PACKET_LOSS_EPOCH,
      PEER_ROUND_TRIP_TIME,
      PEER_ROUND_TRIP_TIME_VARIANCE,
      PEER_LAST_ROUND_TRIP_TIME,
      PEER_LAST_ROUND_TRIP_TIME_VARIANCE,
      PEER_PACKET_THROTTLE,
      PEER_PACKET_THROTTLE_LIMIT,
      PEER_PACKET_THROTTLE_COUNTER,
      PEER_PACKET_THROTTLE_EPOCH,
      PEER_PACKET_THROTTLE_ACCELERATION,
      PEER_PACKET_THROTTLE_DECELERATION,
      PEER_PACKET_THROTTLE_INTERVAL);
   for PeerStatistic use
     (PEER_PACKET_LOSS => 0,
      PEER_PACKET_LOSS_VARIANCE => 1,
      PEER_PACKET_LOSS_EPOCH => 2,
      PEER_ROUND_TRIP_TIME => 3,
      PEER_ROUND_TRIP_TIME_VARIANCE => 4,
      PEER_LAST_ROUND_TRIP_TIME => 5,
      PEER_LAST_ROUND_TRIP_TIME_VARIANCE => 6,
      PEER_PACKET_THROTTLE => 7,
      PEER_PACKET_THROTTLE_LIMIT => 8,
      PEER_PACKET_THROTTLE_COUNTER => 9,
      PEER_PACKET_THROTTLE_EPOCH => 10,
      PEER_PACKET_THROTTLE_ACCELERATION => 11,
      PEER_PACKET_THROTTLE_DECELERATION => 12,
      PEER_PACKET_THROTTLE_INTERVAL => 13);
   for PeerStatistic'Size use 64;

   procedure Peer_Disconnect (Self : Godot.ENetPacketPeer.ENetPacketPeer; Data : Integer := 0);

   procedure Peer_Disconnect_Later (Self : Godot.ENetPacketPeer.ENetPacketPeer; Data : Integer := 0);

   procedure Peer_Disconnect_Now (Self : Godot.ENetPacketPeer.ENetPacketPeer; Data : Integer := 0);

   procedure Ping (Self : Godot.ENetPacketPeer.ENetPacketPeer);

   procedure Ping_Interval (Self : Godot.ENetPacketPeer.ENetPacketPeer; Ping_Interval_Value : Integer);

   procedure Reset (Self : Godot.ENetPacketPeer.ENetPacketPeer);

   function Send
     (Self    : Godot.ENetPacketPeer.ENetPacketPeer;
      Channel : Integer;
      Packet  : Godot.PackedByteArray;
      Flags   : Integer) return Godot.Global_Scope.Error;

   procedure Throttle_Configure
     (Self         : Godot.ENetPacketPeer.ENetPacketPeer;
      Interval     : Integer;
      Acceleration : Integer;
      Deceleration : Integer);

   procedure Set_Timeout
     (Self        : Godot.ENetPacketPeer.ENetPacketPeer;
      Timeout     : Integer;
      Timeout_Min : Integer;
      Timeout_Max : Integer);

   function Get_Packet_Flags (Self : Godot.ENetPacketPeer.ENetPacketPeer) return Integer;

   function Get_Remote_Address (Self : Godot.ENetPacketPeer.ENetPacketPeer) return Godot.GString;

   function Get_Remote_Port (Self : Godot.ENetPacketPeer.ENetPacketPeer) return Integer;

   function Get_Statistic
     (Self      : Godot.ENetPacketPeer.ENetPacketPeer;
      Statistic : Godot.ENetPacketPeer.PeerStatistic) return Long_Float;

   function Get_State (Self : Godot.ENetPacketPeer.ENetPacketPeer) return Godot.ENetPacketPeer.PeerState;

   function Get_Channels (Self : Godot.ENetPacketPeer.ENetPacketPeer) return Integer;

   function Is_Active (Self : Godot.ENetPacketPeer.ENetPacketPeer) return Boolean;

   --  Make Extended, an Ada type derived from ENetPacketPeer, a new Godot class named Name. Give the procedures
   --  that override Godot's virtual methods (Ready => My_Ready'Access...); leave out the others. Instantiate at
   --  library level, and call Register when your library initializes at the Scene level.
   --  Runs_In_Editor: run the class's code in the editor too, as GDScript's @tool does.
   generic
      type Extended is new Godot.ENetPacketPeer.ENetPacketPeer with private;
      Name : Standard.String;
      Runs_In_Editor : Boolean := False;
   package Extension is

      procedure Register;

      --  The Ada object of Item, or null if Item is not an instance of this class.
      function Get (Item : Godot.Wrapper'Class) return access Extended;

   end Extension;

private

   --  Tell the runtime about this class, as the package elaborates.
   procedure Register;

end Godot.ENetPacketPeer;
