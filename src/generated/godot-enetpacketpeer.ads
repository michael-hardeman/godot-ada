--  GENERATED from extension_api.json by tools/generate.py. DO NOT EDIT.
--  Regenerate with: make generate

with Godot.Global_Scope;
with Godot.PacketPeer;
with Godot.Signals;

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

   --  Send, raising Godot_Error unless the result is OK.
   procedure Send
     (Self    : Godot.ENetPacketPeer.ENetPacketPeer;
      Channel : Integer;
      Packet  : Godot.PackedByteArray;
      Flags   : Integer);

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
   --  library level, and call Register when your library initializes at the Scene level (on the main thread).
   --  Runs_In_Editor: run the class's code in the editor too, as GDScript's @tool does.
   generic
      type Extended is new Godot.ENetPacketPeer.ENetPacketPeer with private;
      Name : Standard.String;
      Runs_In_Editor : Boolean := False;
      --  Every notification the object receives, as _notification in GDScript: What is one of the
      --  NOTIFICATION_ constants of this class and its ancestors, such as NOTIFICATION_READY.
      Notification : access procedure (Self : in out Extended; What : Integer) := null;
   package Extension is

      procedure Register;

      --  Add a signal to the class, as the signal keyword in GDScript. Call after Register.
      procedure Add_Signal
        (Signal    : Standard.String;
         Arguments : Godot.Signals.Argument_List := Godot.Signals.NO_ARGUMENTS);

      type Method is access procedure (Self : in out Extended; Arguments : Godot.Variant_Array);

      --  A Callable running Call on Self, for Connect and anything else taking a Callable. It is tied to
      --  Self: when Self's engine object is freed, Godot disconnects it from every signal.
      function To_Callable (Self : Extended; Call : not null Method) return Godot.Callable;

      --  Add Call as the method Method_Name of the class, for GDScript, Object.Call, signals connected in the
      --  editor and AnimationPlayer method tracks. Arguments name and type its arguments (TYPE_NIL: any
      --  Variant); Godot refuses a call with another number of arguments, or with one it cannot convert to
      --  the declared type. Call after Register.
      procedure Add_Method
        (Method_Name : Standard.String;
         Call        : not null Method;
         Arguments   : Godot.Signals.Argument_List := Godot.Signals.NO_ARGUMENTS);

      type Function_Method is access procedure
        (Self : in out Extended; Arguments : Godot.Variant_Array; Result : in out Godot.Variant);

      --  The same for a method giving a value of type Result (TYPE_NIL: any Variant), which Call sets.
      procedure Add_Method
        (Method_Name : Standard.String;
         Call        : not null Function_Method;
         Arguments   : Godot.Signals.Argument_List := Godot.Signals.NO_ARGUMENTS;
         Result      : Godot.Variant_Type := Godot.TYPE_NIL);

      type Getter is access function (Self : Extended) return Godot.Variant;
      type Setter is access procedure (Self : in out Extended; Value : Godot.Variant);

      --  Add the property Property of type Kind, read by Get and written by Set (null: read-only), as
      --  @export does in GDScript. It is registered with the methods get_<Property> and set_<Property>. The
      --  inspector shows it and scenes save it, as Usage says; Hint and Hint_String refine how the editor
      --  edits it (PROPERTY_HINT_RANGE with "0,100,1" for @export_range (0, 100, 1)). Call after Register.
      procedure Add_Property
        (Property    : Standard.String;
         Kind        : Godot.Variant_Type;
         Get         : not null Getter;
         Set         : Setter := null;
         Hint        : Godot.Global_Scope.PropertyHint := Godot.Global_Scope.PROPERTY_HINT_NONE;
         Hint_String : Standard.String := "";
         Usage       : Godot.Global_Scope.PropertyUsageFlags := Godot.Global_Scope.PROPERTY_USAGE_DEFAULT);

      --  The Ada object of Item, or null if Item is not an instance of this class. It lives as long as the
      --  engine object: use it only while a wrapper such as Item keeps that alive, and not once another
      --  thread may have freed the object.
      function Get (Item : Godot.Wrapper'Class) return access Extended;

   end Extension;

private

   --  Tell the runtime about this class, as the package elaborates.
   procedure Register;

end Godot.ENetPacketPeer;
