--  GENERATED from extension_api.json by tools/generate.py. DO NOT EDIT.
--  Regenerate with: make generate

with Godot.Callables;
with Godot.Classes;
with Godot.Global_Scope;
with Godot.PacketPeer;
with Godot.Properties;
with Godot.Signals;

package Godot.ENetPacketPeer is

   --  A wrapper class for an ENetPeer (http://enet.bespin.org/group__peer.html).
   --
   --  A PacketPeer implementation representing a peer of an ENetConnection.
   --  This class cannot be instantiated directly but can be retrieved during ENetConnection.Service or via
   --  ENetConnection.Get_Peers.
   --  Note: When exporting to Android, make sure to enable the INTERNET permission in the Android export preset
   --  before exporting the project or using remote deploy. Otherwise, network communication of any kind will be
   --  blocked by Android.
   type ENetPacketPeer is new Godot.PacketPeer.PacketPeer with null record;

   --  The reference scale for packet loss. See Get_Statistic and PEER_PACKET_LOSS.
   PACKET_LOSS_SCALE : constant := 65536;
   --  The reference value for throttle configuration. The default value is 32. See Throttle_Configure.
   PACKET_THROTTLE_SCALE : constant := 32;
   --  Mark the packet to be sent as reliable.
   FLAG_RELIABLE : constant := 1;
   --  Mark the packet to be sent unsequenced (unreliable).
   FLAG_UNSEQUENCED : constant := 2;
   --  Mark the packet to be sent unreliable even if the packet is too big and needs fragmentation (increasing
   --  the chance of it being dropped).
   FLAG_UNRELIABLE_FRAGMENT : constant := 8;

   type PeerState is
      --  The peer is disconnected.
     (STATE_DISCONNECTED,
      --  The peer is currently attempting to connect.
      STATE_CONNECTING,
      --  The peer has acknowledged the connection request.
      STATE_ACKNOWLEDGING_CONNECT,
      --  The peer is currently connecting.
      STATE_CONNECTION_PENDING,
      --  The peer has successfully connected, but is not ready to communicate with yet (STATE_CONNECTED).
      STATE_CONNECTION_SUCCEEDED,
      --  The peer is currently connected and ready to communicate with.
      STATE_CONNECTED,
      --  The peer is expected to disconnect after it has no more outgoing packets to send.
      STATE_DISCONNECT_LATER,
      --  The peer is currently disconnecting.
      STATE_DISCONNECTING,
      --  The peer has acknowledged the disconnection request.
      STATE_ACKNOWLEDGING_DISCONNECT,
      --  The peer has lost connection, but is not considered truly disconnected (as the peer didn't
      --  acknowledge the disconnection request).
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
      --  Mean packet loss of reliable packets as a ratio with respect to the PACKET_LOSS_SCALE.
     (PEER_PACKET_LOSS,
      --  Packet loss variance.
      PEER_PACKET_LOSS_VARIANCE,
      --  The time at which packet loss statistics were last updated (in milliseconds since the connection
      --  started). The interval for packet loss statistics updates is 10 seconds, and at least one packet
      --  must have been sent since the last statistics update.
      PEER_PACKET_LOSS_EPOCH,
      --  Mean packet round trip time for reliable packets.
      PEER_ROUND_TRIP_TIME,
      --  Variance of the mean round trip time.
      PEER_ROUND_TRIP_TIME_VARIANCE,
      --  Last recorded round trip time for a reliable packet.
      PEER_LAST_ROUND_TRIP_TIME,
      --  Variance of the last trip time recorded.
      PEER_LAST_ROUND_TRIP_TIME_VARIANCE,
      --  The peer's current throttle status.
      PEER_PACKET_THROTTLE,
      --  The maximum number of unreliable packets that should not be dropped. This value is always greater
      --  than or equal to 1. The initial value is equal to PACKET_THROTTLE_SCALE.
      PEER_PACKET_THROTTLE_LIMIT,
      --  Internal value used to increment the packet throttle counter. The value is hardcoded to 7 and cannot
      --  be changed. You probably want to look at PEER_PACKET_THROTTLE_ACCELERATION instead.
      PEER_PACKET_THROTTLE_COUNTER,
      --  The time at which throttle statistics were last updated (in milliseconds since the connection
      --  started). The interval for throttle statistics updates is PEER_PACKET_THROTTLE_INTERVAL.
      PEER_PACKET_THROTTLE_EPOCH,
      --  The throttle's acceleration factor. Higher values will make ENet adapt to fluctuating network
      --  conditions faster, causing unrelaible packets to be sent more often. The default value is 2.
      PEER_PACKET_THROTTLE_ACCELERATION,
      --  The throttle's deceleration factor. Higher values will make ENet adapt to fluctuating network
      --  conditions faster, causing unrelaible packets to be sent less often. The default value is 2.
      PEER_PACKET_THROTTLE_DECELERATION,
      --  The interval over which the lowest mean round trip time should be measured for use by the throttle
      --  mechanism (in milliseconds). The default value is 5000.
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

   --  Request a disconnection from a peer. An ENetConnection.EVENT_DISCONNECT will be generated during
   --  ENetConnection.Service once the disconnection is complete.
   procedure Peer_Disconnect (Self : Godot.ENetPacketPeer.ENetPacketPeer; Data : Integer := 0);

   --  Request a disconnection from a peer, but only after all queued outgoing packets are sent. An
   --  ENetConnection.EVENT_DISCONNECT will be generated during ENetConnection.Service once the disconnection is
   --  complete.
   procedure Peer_Disconnect_Later (Self : Godot.ENetPacketPeer.ENetPacketPeer; Data : Integer := 0);

   --  Force an immediate disconnection from a peer. No ENetConnection.EVENT_DISCONNECT will be generated. The
   --  foreign peer is not guaranteed to receive the disconnect notification, and is reset immediately upon
   --  return from this function.
   procedure Peer_Disconnect_Now (Self : Godot.ENetPacketPeer.ENetPacketPeer; Data : Integer := 0);

   --  Sends a ping request to a peer. ENet automatically pings all connected peers at regular intervals,
   --  however, this function may be called to ensure more frequent ping requests.
   procedure Ping (Self : Godot.ENetPacketPeer.ENetPacketPeer);

   --  Sets the Ping_Interval in milliseconds at which pings will be sent to a peer. Pings are used both to
   --  monitor the liveness of the connection and also to dynamically adjust the throttle during periods of low
   --  traffic so that the throttle has reasonable responsiveness during traffic spikes. The default ping
   --  interval is 500 milliseconds.
   procedure Ping_Interval (Self : Godot.ENetPacketPeer.ENetPacketPeer; Ping_Interval_Value : Integer);

   --  Forcefully disconnects a peer. The foreign host represented by the peer is not notified of the
   --  disconnection and will timeout on its connection to the local host.
   procedure Reset (Self : Godot.ENetPacketPeer.ENetPacketPeer);

   --  Queues a Packet to be sent over the specified Channel. See FLAG_* constants for available packet flags.
   function Send
     (Self    : Godot.ENetPacketPeer.ENetPacketPeer;
      Channel : Integer;
      Packet  : Godot.PackedByteArray;
      Flags   : Integer) return Godot.Global_Scope.Error;

   --  Send, raising Godot_Error unless the result is OK.
   procedure Send
     (Self    : Godot.ENetPacketPeer.ENetPacketPeer;
      Channel : Integer;
      Packet  : Godot.PackedByteArray;
      Flags   : Integer);

   --  Configures throttle parameter for a peer.
   --  Unreliable packets are dropped by ENet in response to the varying conditions of the Internet connection to
   --  the peer. The throttle represents a probability that an unreliable packet should not be dropped and thus
   --  sent by ENet to the peer. By measuring fluctuations in round trip times of reliable packets over the
   --  specified Interval, ENet will either increase the probability by the amount specified in the Acceleration
   --  parameter, or decrease it by the amount specified in the Deceleration parameter (both are ratios to
   --  PACKET_THROTTLE_SCALE).
   --  When the throttle has a value of PACKET_THROTTLE_SCALE, no unreliable packets are dropped by ENet, and so
   --  100% of all unreliable packets will be sent.
   --  When the throttle has a value of 0, all unreliable packets are dropped by ENet, and so 0% of all
   --  unreliable packets will be sent.
   --  Intermediate values for the throttle represent intermediate probabilities between 0% and 100% of
   --  unreliable packets being sent. The bandwidth limits of the local and foreign hosts are taken into account
   --  to determine a sensible limit for the throttle probability above which it should not raise even in the
   --  best of conditions.
   procedure Throttle_Configure
     (Self         : Godot.ENetPacketPeer.ENetPacketPeer;
      Interval     : Integer;
      Acceleration : Integer;
      Deceleration : Integer);

   --  Sets the timeout parameters for a peer. The timeout parameters control how and when a peer will timeout
   --  from a failure to acknowledge reliable traffic. Timeout values are expressed in milliseconds.
   --  The Timeout is a factor that, multiplied by a value based on the average round trip time, will determine
   --  the timeout limit for a reliable packet. When that limit is reached, the timeout will be doubled, and the
   --  peer will be disconnected if that limit has reached Timeout_Min. The Timeout_Max parameter, on the other
   --  hand, defines a fixed timeout for which any packet must be acknowledged or the peer will be dropped.
   procedure Set_Timeout
     (Self        : Godot.ENetPacketPeer.ENetPacketPeer;
      Timeout     : Integer;
      Timeout_Min : Integer;
      Timeout_Max : Integer);

   --  Returns the ENet flags of the next packet in the received queue. See FLAG_* constants for available packet
   --  flags. Note that not all flags are replicated from the sending peer to the receiving peer.
   function Get_Packet_Flags (Self : Godot.ENetPacketPeer.ENetPacketPeer) return Integer;

   --  Returns the IP address of this peer.
   function Get_Remote_Address (Self : Godot.ENetPacketPeer.ENetPacketPeer) return Godot.GString;

   --  Returns the remote port of this peer.
   function Get_Remote_Port (Self : Godot.ENetPacketPeer.ENetPacketPeer) return Integer;

   --  Returns the requested Statistic for this peer.
   function Get_Statistic
     (Self      : Godot.ENetPacketPeer.ENetPacketPeer;
      Statistic : Godot.ENetPacketPeer.PeerStatistic) return Long_Float;

   --  Returns the current peer state.
   function Get_State (Self : Godot.ENetPacketPeer.ENetPacketPeer) return Godot.ENetPacketPeer.PeerState;

   --  Returns the number of channels allocated for communication with peer.
   function Get_Channels (Self : Godot.ENetPacketPeer.ENetPacketPeer) return Integer;

   --  Returns true if the peer is currently active (i.e. the associated ENetConnection is still valid).
   function Is_Active (Self : Godot.ENetPacketPeer.ENetPacketPeer) return Boolean;

   --  Make Extended, an Ada type derived from ENetPacketPeer, a new Godot class named Name. Give the procedures
   --  that override Godot's virtual methods (Ready => My_Ready'Access...); leave out the others. Instantiate at
   --  library level, and call Register when your library initializes at the Scene level (on the main thread).
   --  Runs_In_Editor: run the class's code in the editor too, as GDScript's @tool does.
   generic
      type Extended is new Godot.ENetPacketPeer.ENetPacketPeer with private;
      Name : Standard.String;
      Runs_In_Editor : Boolean := False;
      --  Every notification the object receives, as _notification in GDScript: What is one of the
      --  NOTIFICATION_ constants of this class and its ancestors, such as NOTIFICATION_READY.
      Notification : access procedure (Self : in out Extended; What : Integer) := null;
      --  The class options and object callbacks below are documented in Godot.Classes.
      Is_Abstract : Boolean := False;
      Is_Virtual : Boolean := False;
      Icon : Standard.String := "";
      Image : access function (Self : Extended) return Standard.String := null;
      Revert_Property : access function
        (Self : Extended; Property : Standard.String; Value : out Godot.Variant) return Boolean := null;
      Validate_Property : access procedure
        (Self : Extended; Property : Standard.String; Usage : in out Godot.Global_Scope.PropertyUsageFlags)
        := null;
      Get_Property : access function
        (Self : Extended; Property : Standard.String; Value : out Godot.Variant) return Boolean := null;
      Set_Property : access function
        (Self : in out Extended; Property : Standard.String; Value : Godot.Variant) return Boolean := null;
      Property_List : access function (Self : Extended) return Godot.Properties.Property_List := null;
   package Extension is

      package Shared is new Godot.Classes
        (Extended, Name, "ENetPacketPeer", Runs_In_Editor, Notification, Is_Abstract, Is_Virtual, Icon, Image,
         Revert_Property, Validate_Property, Get_Property, Set_Property, Property_List);

      --  Make the class known to Godot, with the overrides given and every method, property and signal
      --  instantiated so far.
      procedure Register;

      --  Methods, properties and signals: see Godot.Classes, which documents them.
      procedure Add_Signal
        (Signal    : Standard.String;
         Arguments : Godot.Signals.Argument_List := Godot.Signals.NO_ARGUMENTS) renames Shared.Add_Signal;
      subtype Method is Shared.Method;
      function To_Callable (Self : Extended; Call : not null Method) return Godot.Callable
        renames Shared.To_Callable;
      procedure Add_Method
        (Method_Name : Standard.String;
         Call        : not null Method;
         Arguments   : Godot.Signals.Argument_List := Godot.Signals.NO_ARGUMENTS;
         Defaults    : Godot.Variant_Array := Godot.NO_VARIANTS) renames Shared.Add_Method;
      subtype Function_Method is Shared.Function_Method;
      procedure Add_Method
        (Method_Name : Standard.String;
         Call        : not null Function_Method;
         Arguments   : Godot.Signals.Argument_List := Godot.Signals.NO_ARGUMENTS;
         Result      : Godot.Variant_Type := Godot.TYPE_NIL;
         Defaults    : Godot.Variant_Array := Godot.NO_VARIANTS) renames Shared.Add_Method;
      procedure Add_Static_Method
        (Method_Name : Standard.String;
         Call        : not null Godot.Callables.Procedure_Access;
         Arguments   : Godot.Signals.Argument_List := Godot.Signals.NO_ARGUMENTS;
         Defaults    : Godot.Variant_Array := Godot.NO_VARIANTS) renames Shared.Add_Static_Method;
      procedure Add_Static_Method
        (Method_Name : Standard.String;
         Call        : not null Godot.Callables.Function_Access;
         Arguments   : Godot.Signals.Argument_List := Godot.Signals.NO_ARGUMENTS;
         Result      : Godot.Variant_Type := Godot.TYPE_NIL;
         Defaults    : Godot.Variant_Array := Godot.NO_VARIANTS) renames Shared.Add_Static_Method;
      subtype Getter is Shared.Getter;
      subtype Setter is Shared.Setter;
      procedure Add_Property
        (Property    : Standard.String;
         Kind        : Godot.Variant_Type;
         Get         : not null Getter;
         Set         : Setter := null;
         Hint        : Godot.Global_Scope.PropertyHint := Godot.Global_Scope.PROPERTY_HINT_NONE;
         Hint_String : Standard.String := "";
         Usage       : Godot.Global_Scope.PropertyUsageFlags := Godot.Global_Scope.PROPERTY_USAGE_DEFAULT)
        renames Shared.Add_Property;
      function Get (Item : Godot.Wrapper'Class) return access Extended renames Shared.Get;
      procedure Add_Constant
        (Constant_Name : Standard.String;
         Value         : Long_Long_Integer;
         Enum_Name     : Standard.String := "";
         Bitfield      : Boolean := False) renames Shared.Add_Constant;
      procedure Add_Group (Group_Name : Standard.String; Prefix : Standard.String := "")
        renames Shared.Add_Group;
      procedure Add_Subgroup (Subgroup_Name : Standard.String; Prefix : Standard.String := "")
        renames Shared.Add_Subgroup;
      procedure Add_Editor_Plugin renames Shared.Add_Editor_Plugin;

      --  Typed properties of common types, added by plain calls after Register (see Godot.Classes.Typed).
      package Booleans is new Shared.Typed (Boolean, Godot.To_Variant, Godot.From_Variant, Godot.Kind_Of);
      package Integers is new Shared.Typed
        (Long_Long_Integer, Godot.To_Variant, Godot.From_Variant, Godot.Kind_Of);
      package Floats is new Shared.Typed (Long_Float, Godot.To_Variant, Godot.From_Variant, Godot.Kind_Of);
      package Strings is new Shared.Typed
        (Standard.String, Godot.To_Variant, Godot.From_Variant, Godot.Kind_Of);
      package Vector2s is new Shared.Typed
        (Godot.Vector2, Godot.To_Variant, Godot.From_Variant, Godot.Kind_Of);
      package Vector3s is new Shared.Typed
        (Godot.Vector3, Godot.To_Variant, Godot.From_Variant, Godot.Kind_Of);

      generic package Property renames Shared.Property;
      generic package Read_Only_Property renames Shared.Read_Only_Property;
      generic package Indexed_Property renames Shared.Indexed_Property;
      generic package Typed renames Shared.Typed;
      generic package Enumeration renames Shared.Enumeration;
      generic package Group renames Shared.Group;
      generic package Subgroup renames Shared.Subgroup;
      generic package Function_0 renames Shared.Function_0;
      generic package Function_1 renames Shared.Function_1;
      generic package Function_2 renames Shared.Function_2;
      generic package Function_3 renames Shared.Function_3;
      generic package Function_4 renames Shared.Function_4;
      generic package Procedure_0 renames Shared.Procedure_0;
      generic package Procedure_1 renames Shared.Procedure_1;
      generic package Procedure_2 renames Shared.Procedure_2;
      generic package Procedure_3 renames Shared.Procedure_3;
      generic package Procedure_4 renames Shared.Procedure_4;
      generic package Signal_0 renames Shared.Signal_0;
      generic package Signal_1 renames Shared.Signal_1;
      generic package Signal_2 renames Shared.Signal_2;
      generic package Signal_3 renames Shared.Signal_3;
      generic package Signal_4 renames Shared.Signal_4;
      generic package Script_Procedure_0 renames Shared.Script_Procedure_0;
      generic package Script_Procedure_1 renames Shared.Script_Procedure_1;
      generic package Script_Procedure_2 renames Shared.Script_Procedure_2;
      generic package Script_Procedure_3 renames Shared.Script_Procedure_3;
      generic package Script_Procedure_4 renames Shared.Script_Procedure_4;
      generic package Script_Function_0 renames Shared.Script_Function_0;
      generic package Script_Function_1 renames Shared.Script_Function_1;
      generic package Script_Function_2 renames Shared.Script_Function_2;
      generic package Script_Function_3 renames Shared.Script_Function_3;
      generic package Script_Function_4 renames Shared.Script_Function_4;

   end Extension;

private

   --  Tell the runtime about this class, as the package elaborates.
   procedure Register;

end Godot.ENetPacketPeer;
