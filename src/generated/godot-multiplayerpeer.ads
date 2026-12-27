--  GENERATED from extension_api.json by tools/generate.py. DO NOT EDIT.
--  Regenerate with: make generate

with Godot.Callables;
with Godot.Classes;
with Godot.Global_Scope;
with Godot.PacketPeer;
with Godot.Properties;
with Godot.Signals;
with Interfaces;

package Godot.MultiplayerPeer is

   --  Abstract class for specialized PacketPeers used by the MultiplayerAPI.
   --
   --  Manages the connection with one or more remote peers acting as server or client and assigning unique IDs
   --  to each of them. See also MultiplayerAPI.
   --  Note: The MultiplayerAPI protocol is an implementation detail and isn't meant to be used by non-Godot
   --  servers. It may change without notice.
   --  Note: When exporting to Android, make sure to enable the INTERNET permission in the Android export preset
   --  before exporting the project or using remote deploy. Otherwise, network communication of any kind will be
   --  blocked by Android.
   type MultiplayerPeer is new Godot.PacketPeer.PacketPeer with null record;

   --  Packets are sent to all connected peers.
   TARGET_PEER_BROADCAST : constant := 0;
   --  Packets are sent to the remote peer acting as server.
   TARGET_PEER_SERVER : constant := 1;

   type ConnectionStatus is
      --  The MultiplayerPeer is disconnected.
     (CONNECTION_DISCONNECTED,
      --  The MultiplayerPeer is currently connecting to a server.
      CONNECTION_CONNECTING,
      --  This MultiplayerPeer is connected.
      CONNECTION_CONNECTED);
   for ConnectionStatus use
     (CONNECTION_DISCONNECTED => 0,
      CONNECTION_CONNECTING => 1,
      CONNECTION_CONNECTED => 2);
   for ConnectionStatus'Size use 64;

   type TransferMode is
      --  Packets are not acknowledged, no resend attempts are made for lost packets. Packets may arrive in
      --  any order. Potentially faster than TRANSFER_MODE_UNRELIABLE_ORDERED. Use for non-critical data, and
      --  always consider whether the order matters.
     (TRANSFER_MODE_UNRELIABLE,
      --  Packets are not acknowledged, no resend attempts are made for lost packets. Packets are received in
      --  the order they were sent in. Potentially faster than TRANSFER_MODE_RELIABLE. Use for non-critical
      --  data or data that would be outdated if received late due to resend attempt(s) anyway, for example
      --  movement and positional data.
      TRANSFER_MODE_UNRELIABLE_ORDERED,
      --  Packets must be received and resend attempts should be made until the packets are acknowledged.
      --  Packets must be received in the order they were sent in. Most reliable transfer mode, but
      --  potentially the slowest due to the overhead. Use for critical data that must be transmitted and
      --  arrive in order, for example an ability being triggered or a chat message. Consider carefully if the
      --  information really is critical, and use sparingly.
      TRANSFER_MODE_RELIABLE);
   for TransferMode use
     (TRANSFER_MODE_UNRELIABLE => 0,
      TRANSFER_MODE_UNRELIABLE_ORDERED => 1,
      TRANSFER_MODE_RELIABLE => 2);
   for TransferMode'Size use 64;

   --  The channel to use to send packets. Many network APIs such as ENet and WebRTC allow the creation of
   --  multiple independent channels which behaves, in a way, like separate connections. This means that reliable
   --  data will only block delivery of other packets on that channel, and ordering will only be in respect to
   --  the channel the packet is being sent on. Using different channels to send different and independent state
   --  updates is a common way to optimize network usage and decrease latency in fast-paced games.
   --  Note: The default channel (0) actually works as 3 separate channels (one for each TransferMode) so that
   --  TRANSFER_MODE_RELIABLE and TRANSFER_MODE_UNRELIABLE_ORDERED does not interact with each other by default.
   --  Refer to the specific network API documentation (e.g. ENet or WebRTC) to learn how to set up channels
   --  correctly.
   procedure Set_Transfer_Channel (Self : Godot.MultiplayerPeer.MultiplayerPeer; Channel : Integer);

   --  The channel to use to send packets. Many network APIs such as ENet and WebRTC allow the creation of
   --  multiple independent channels which behaves, in a way, like separate connections. This means that reliable
   --  data will only block delivery of other packets on that channel, and ordering will only be in respect to
   --  the channel the packet is being sent on. Using different channels to send different and independent state
   --  updates is a common way to optimize network usage and decrease latency in fast-paced games.
   --  Note: The default channel (0) actually works as 3 separate channels (one for each TransferMode) so that
   --  TRANSFER_MODE_RELIABLE and TRANSFER_MODE_UNRELIABLE_ORDERED does not interact with each other by default.
   --  Refer to the specific network API documentation (e.g. ENet or WebRTC) to learn how to set up channels
   --  correctly.
   function Get_Transfer_Channel (Self : Godot.MultiplayerPeer.MultiplayerPeer) return Integer;

   --  The manner in which to send packets to the target peer. See the Set_Target_Peer method.
   procedure Set_Transfer_Mode
     (Self : Godot.MultiplayerPeer.MultiplayerPeer;
      Mode : Godot.MultiplayerPeer.TransferMode);

   --  The manner in which to send packets to the target peer. See the Set_Target_Peer method.
   function Get_Transfer_Mode
     (Self : Godot.MultiplayerPeer.MultiplayerPeer) return Godot.MultiplayerPeer.TransferMode;

   --  Sets the peer to which packets will be sent.
   --  The Id can be one of: TARGET_PEER_BROADCAST to send to all connected peers, TARGET_PEER_SERVER to send to
   --  the peer acting as server, a valid peer ID to send to that specific peer, a negative peer ID to send to
   --  all peers except that one. By default, the target peer is TARGET_PEER_BROADCAST.
   procedure Set_Target_Peer (Self : Godot.MultiplayerPeer.MultiplayerPeer; Id : Integer);

   --  Returns the ID of the MultiplayerPeer who sent the next available packet. See
   --  PacketPeer.Get_Available_Packet_Count.
   function Get_Packet_Peer (Self : Godot.MultiplayerPeer.MultiplayerPeer) return Integer;

   --  Returns the channel over which the next available packet was received. See
   --  PacketPeer.Get_Available_Packet_Count.
   function Get_Packet_Channel (Self : Godot.MultiplayerPeer.MultiplayerPeer) return Integer;

   --  Returns the transfer mode the remote peer used to send the next available packet. See
   --  PacketPeer.Get_Available_Packet_Count.
   function Get_Packet_Mode (Self : Godot.MultiplayerPeer.MultiplayerPeer) return Godot.MultiplayerPeer.TransferMode;

   --  Waits up to 1 second to receive a new network event.
   procedure Poll (Self : Godot.MultiplayerPeer.MultiplayerPeer);

   --  Immediately close the multiplayer peer returning to the state CONNECTION_DISCONNECTED. Connected peers
   --  will be dropped without emitting peer_disconnected.
   procedure Close (Self : Godot.MultiplayerPeer.MultiplayerPeer);

   --  Disconnects the given Peer from this host. If Force is true the peer_disconnected signal will not be
   --  emitted for this peer.
   procedure Disconnect_Peer
     (Self  : Godot.MultiplayerPeer.MultiplayerPeer;
      Peer  : Integer;
      Force : Boolean := False);

   --  Returns the current state of the connection.
   function Get_Connection_Status
     (Self : Godot.MultiplayerPeer.MultiplayerPeer) return Godot.MultiplayerPeer.ConnectionStatus;

   --  Returns the ID of this MultiplayerPeer.
   function Get_Unique_Id (Self : Godot.MultiplayerPeer.MultiplayerPeer) return Integer;

   --  Returns a randomly generated integer that can be used as a network unique ID.
   function Generate_Unique_Id (Self : Godot.MultiplayerPeer.MultiplayerPeer) return Interfaces.Unsigned_32;

   --  If true, this MultiplayerPeer refuses new connections.
   procedure Set_Refuse_New_Connections (Self : Godot.MultiplayerPeer.MultiplayerPeer; Enable : Boolean);

   --  If true, this MultiplayerPeer refuses new connections.
   function Is_Refusing_New_Connections (Self : Godot.MultiplayerPeer.MultiplayerPeer) return Boolean;

   --  Returns true if the server can act as a relay in the current configuration. That is, if the higher level
   --  MultiplayerAPI should notify connected clients of other peers, and implement a relay protocol to allow
   --  communication between them.
   function Is_Server_Relay_Supported (Self : Godot.MultiplayerPeer.MultiplayerPeer) return Boolean;

   --  Make Extended, an Ada type derived from MultiplayerPeer, a new Godot class named Name. Give the procedures
   --  that override Godot's virtual methods (Ready => My_Ready'Access...); leave out the others. Instantiate at
   --  library level, and call Register when your library initializes at the Scene level (on the main thread).
   --  Runs_In_Editor: run the class's code in the editor too, as GDScript's @tool does.
   generic
      type Extended is new Godot.MultiplayerPeer.MultiplayerPeer with private;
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
        (Extended, Name, "MultiplayerPeer", Runs_In_Editor, Notification, Is_Abstract, Is_Virtual, Icon, Image,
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

end Godot.MultiplayerPeer;
