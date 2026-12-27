--  GENERATED from extension_api.json by tools/generate.py. DO NOT EDIT.
--  Regenerate with: make generate

with Godot.Callables;
with Godot.Classes;
with Godot.Global_Scope;
with Godot.Properties;
with Godot.RefCounted;
with Godot.Signals;
limited with Godot.ENetPacketPeer;
limited with Godot.TLSOptions;

package Godot.ENetConnection is

   --  A wrapper class for an ENetHost (http://enet.bespin.org/group__host.html).
   --
   --  ENet's purpose is to provide a relatively thin, simple and robust network communication layer on top of
   --  UDP (User Datagram Protocol).
   type ENetConnection is new Godot.RefCounted.RefCounted with null record;

   type CompressionMode is
      --  No compression. This uses the most bandwidth, but has the upside of requiring the fewest CPU
      --  resources. This option may also be used to make network debugging using tools like Wireshark easier.
     (COMPRESS_NONE,
      --  ENet's built-in range encoding. Works well on small packets, but is not the most efficient algorithm
      --  on packets larger than 4 KB.
      COMPRESS_RANGE_CODER,
      --  FastLZ (https://fastlz.org/) compression. This option uses less CPU resources compared to
      --  COMPRESS_ZLIB, at the expense of using more bandwidth.
      COMPRESS_FASTLZ,
      --  Zlib (https://www.zlib.net/) compression. This option uses less bandwidth compared to
      --  COMPRESS_FASTLZ, at the expense of using more CPU resources.
      COMPRESS_ZLIB,
      --  Zstandard (https://facebook.github.io/zstd/) compression. Note that this algorithm is not very
      --  efficient on packets smaller than 4 KB. Therefore, it's recommended to use other compression
      --  algorithms in most cases.
      COMPRESS_ZSTD);
   for CompressionMode use
     (COMPRESS_NONE => 0,
      COMPRESS_RANGE_CODER => 1,
      COMPRESS_FASTLZ => 2,
      COMPRESS_ZLIB => 3,
      COMPRESS_ZSTD => 4);
   for CompressionMode'Size use 64;

   type EventType is
      --  An error occurred during Service. You will likely need to Destroy the host and recreate it.
     (EVENT_ERROR,
      --  No event occurred within the specified time limit.
      EVENT_NONE,
      --  A connection request initiated by enet_host_connect has completed. The array will contain the peer
      --  which successfully connected.
      EVENT_CONNECT,
      --  A peer has disconnected. This event is generated on a successful completion of a disconnect
      --  initiated by ENetPacketPeer.Peer_Disconnect, if a peer has timed out, or if a connection request
      --  initialized by Connect_To_Host has timed out. The array will contain the peer which disconnected.
      --  The data field contains user supplied data describing the disconnection, or 0, if none is available.
      EVENT_DISCONNECT,
      --  A packet has been received from a peer. The array will contain the peer which sent the packet and
      --  the channel number upon which the packet was received. The received packet will be queued to the
      --  associated ENetPacketPeer.
      EVENT_RECEIVE);
   for EventType use
     (EVENT_ERROR => -1,
      EVENT_NONE => 0,
      EVENT_CONNECT => 1,
      EVENT_DISCONNECT => 2,
      EVENT_RECEIVE => 3);
   for EventType'Size use 64;

   type HostStatistic is
      --  Total data sent.
     (HOST_TOTAL_SENT_DATA,
      --  Total UDP packets sent.
      HOST_TOTAL_SENT_PACKETS,
      --  Total data received.
      HOST_TOTAL_RECEIVED_DATA,
      --  Total UDP packets received.
      HOST_TOTAL_RECEIVED_PACKETS);
   for HostStatistic use
     (HOST_TOTAL_SENT_DATA => 0,
      HOST_TOTAL_SENT_PACKETS => 1,
      HOST_TOTAL_RECEIVED_DATA => 2,
      HOST_TOTAL_RECEIVED_PACKETS => 3);
   for HostStatistic'Size use 64;

   --  A new ENetConnection, like ENetConnection.new () in GDScript.
   function Create return ENetConnection'Class;

   --  Creates an ENetHost bound to the given Bind_Address and Bind_Port that allows up to Max_Peers connected
   --  peers, each allocating up to Max_Channels channels, optionally limiting bandwidth to In_Bandwidth and
   --  Out_Bandwidth (if greater than zero).
   --  Note: It is necessary to create a host in both client and server in order to establish a connection.
   function Create_Host_Bound
     (Self          : Godot.ENetConnection.ENetConnection;
      Bind_Address  : Godot.GString;
      Bind_Port     : Integer;
      Max_Peers     : Integer := 32;
      Max_Channels  : Integer := 0;
      In_Bandwidth  : Integer := 0;
      Out_Bandwidth : Integer := 0) return Godot.Global_Scope.Error;

   --  Create_Host_Bound, raising Godot_Error unless the result is OK.
   procedure Create_Host_Bound
     (Self          : Godot.ENetConnection.ENetConnection;
      Bind_Address  : Godot.GString;
      Bind_Port     : Integer;
      Max_Peers     : Integer := 32;
      Max_Channels  : Integer := 0;
      In_Bandwidth  : Integer := 0;
      Out_Bandwidth : Integer := 0);

   --  Creates an ENetHost that allows up to Max_Peers connected peers, each allocating up to Max_Channels
   --  channels, optionally limiting bandwidth to In_Bandwidth and Out_Bandwidth (if greater than zero).
   --  This method binds a random available dynamic UDP port on the host machine at the unspecified address. Use
   --  Create_Host_Bound to specify the address and port.
   --  Note: It is necessary to create a host in both client and server in order to establish a connection.
   function Create_Host
     (Self          : Godot.ENetConnection.ENetConnection;
      Max_Peers     : Integer := 32;
      Max_Channels  : Integer := 0;
      In_Bandwidth  : Integer := 0;
      Out_Bandwidth : Integer := 0) return Godot.Global_Scope.Error;

   --  Create_Host, raising Godot_Error unless the result is OK.
   procedure Create_Host
     (Self          : Godot.ENetConnection.ENetConnection;
      Max_Peers     : Integer := 32;
      Max_Channels  : Integer := 0;
      In_Bandwidth  : Integer := 0;
      Out_Bandwidth : Integer := 0);

   --  Destroys the host and all resources associated with it.
   procedure Destroy (Self : Godot.ENetConnection.ENetConnection);

   --  Initiates a connection to a foreign Address using the specified Port and allocating the requested
   --  Channels. Optional Data can be passed during connection in the form of a 32 bit integer.
   --  Note: You must call either Create_Host or Create_Host_Bound on both ends before calling this method.
   function Connect_To_Host
     (Self     : Godot.ENetConnection.ENetConnection;
      Address  : Godot.GString;
      Port     : Integer;
      Channels : Integer := 0;
      Data     : Integer := 0) return Godot.ENetPacketPeer.ENetPacketPeer'Class;

   --  Waits for events on this connection and shuttles packets between the host and its peers, with the given
   --  Timeout (in milliseconds). The returned Array will have 4 elements. An EventType, the ENetPacketPeer which
   --  generated the event, the event associated data (if any), the event associated channel (if any). If the
   --  generated event is EVENT_RECEIVE, the received packet will be queued to the associated ENetPacketPeer.
   --  Call this function regularly to handle connections, disconnections, and to receive new packets.
   --  Note: This method must be called on both ends involved in the event (sending and receiving hosts).
   function Service (Self : Godot.ENetConnection.ENetConnection; Timeout : Integer := 0) return Godot.GArray;

   --  Sends any queued packets on the host specified to its designated peers.
   procedure Flush (Self : Godot.ENetConnection.ENetConnection);

   --  Adjusts the bandwidth limits of a host.
   procedure Bandwidth_Limit
     (Self          : Godot.ENetConnection.ENetConnection;
      In_Bandwidth  : Integer := 0;
      Out_Bandwidth : Integer := 0);

   --  Limits the maximum allowed channels of future incoming connections.
   procedure Channel_Limit (Self : Godot.ENetConnection.ENetConnection; Limit : Integer);

   --  Queues a Packet to be sent to all peers associated with the host over the specified Channel. See
   --  ENetPacketPeer FLAG_* constants for available packet flags.
   procedure Broadcast
     (Self    : Godot.ENetConnection.ENetConnection;
      Channel : Integer;
      Packet  : Godot.PackedByteArray;
      Flags   : Integer);

   --  Sets the compression method used for network packets. These have different tradeoffs of compression speed
   --  versus bandwidth, you may need to test which one works best for your use case if you use compression at
   --  all.
   --  Note: Most games' network design involve sending many small packets frequently (smaller than 4 KB each).
   --  If in doubt, it is recommended to keep the default compression algorithm as it works best on these small
   --  packets.
   --  Note: The compression mode must be set to the same value on both the server and all its clients. Clients
   --  will fail to connect if the compression mode set on the client differs from the one set on the server.
   procedure Compress (Self : Godot.ENetConnection.ENetConnection; Mode : Godot.ENetConnection.CompressionMode);

   --  Configure this ENetHost to use the custom Godot extension allowing DTLS encryption for ENet servers. Call
   --  this right after Create_Host_Bound to have ENet expect peers to connect using DTLS. See TLSOptions.Server.
   function Dtls_Server_Setup
     (Self           : Godot.ENetConnection.ENetConnection;
      Server_Options : Godot.TLSOptions.TLSOptions'Class) return Godot.Global_Scope.Error;

   --  Dtls_Server_Setup, raising Godot_Error unless the result is OK.
   procedure Dtls_Server_Setup
     (Self           : Godot.ENetConnection.ENetConnection;
      Server_Options : Godot.TLSOptions.TLSOptions'Class);

   --  Configure this ENetHost to use the custom Godot extension allowing DTLS encryption for ENet clients. Call
   --  this before Connect_To_Host to have ENet connect using DTLS validating the server certificate against
   --  Hostname. You can pass the optional Client_Options parameter to customize the trusted certification
   --  authorities, or disable the common name verification. See TLSOptions.Client and TLSOptions.Client_Unsafe.
   function Dtls_Client_Setup
     (Self           : Godot.ENetConnection.ENetConnection;
      Hostname       : Godot.GString;
      Client_Options : Godot.TLSOptions.TLSOptions'Class) return Godot.Global_Scope.Error;

   --  Dtls_Client_Setup, raising Godot_Error unless the result is OK.
   procedure Dtls_Client_Setup
     (Self           : Godot.ENetConnection.ENetConnection;
      Hostname       : Godot.GString;
      Client_Options : Godot.TLSOptions.TLSOptions'Class);

   --  Dtls_Client_Setup with Client_Options at its default.
   function Dtls_Client_Setup
     (Self     : Godot.ENetConnection.ENetConnection;
      Hostname : Godot.GString) return Godot.Global_Scope.Error;

   --  Dtls_Client_Setup, raising Godot_Error unless the result is OK.
   procedure Dtls_Client_Setup (Self : Godot.ENetConnection.ENetConnection; Hostname : Godot.GString);

   --  Configures the DTLS server to automatically drop new connections.
   --  Note: This method is only relevant after calling Dtls_Server_Setup.
   procedure Refuse_New_Connections (Self : Godot.ENetConnection.ENetConnection; Refuse : Boolean);

   --  Returns and resets host statistics.
   function Pop_Statistic
     (Self      : Godot.ENetConnection.ENetConnection;
      Statistic : Godot.ENetConnection.HostStatistic) return Long_Float;

   --  Returns the maximum number of channels allowed for connected peers.
   function Get_Max_Channels (Self : Godot.ENetConnection.ENetConnection) return Integer;

   --  Returns the local port to which this peer is bound.
   function Get_Local_Port (Self : Godot.ENetConnection.ENetConnection) return Integer;

   --  Returns the list of peers associated with this host.
   --  Note: This list might include some peers that are not fully connected or are still being disconnected.
   --  Godot types: the result is Array[ENetPacketPeer].
   function Get_Peers (Self : Godot.ENetConnection.ENetConnection) return Godot.GArray;

   --  Sends a Packet toward a destination from the address and port currently bound by this ENetConnection
   --  instance.
   --  This is useful as it serves to establish entries in NAT routing tables on all devices between this bound
   --  instance and the public facing internet, allowing a prospective client's connection packets to be routed
   --  backward through the NAT device(s) between the public internet and this host.
   --  This requires forward knowledge of a prospective client's address and communication port as seen by the
   --  public internet - after any NAT devices have handled their connection request. This information can be
   --  obtained by a STUN (https://en.wikipedia.org/wiki/STUN) service, and must be handed off to your host by an
   --  entity that is not the prospective client. This will never work for a client behind a Symmetric NAT due to
   --  the nature of the Symmetric NAT routing algorithm, as their IP and Port cannot be known beforehand.
   procedure Socket_Send
     (Self                : Godot.ENetConnection.ENetConnection;
      Destination_Address : Godot.GString;
      Destination_Port    : Integer;
      Packet              : Godot.PackedByteArray);

   --  Make Extended, an Ada type derived from ENetConnection, a new Godot class named Name. Give the procedures
   --  that override Godot's virtual methods (Ready => My_Ready'Access...); leave out the others. Instantiate at
   --  library level, and call Register when your library initializes at the Scene level (on the main thread).
   --  Runs_In_Editor: run the class's code in the editor too, as GDScript's @tool does.
   generic
      type Extended is new Godot.ENetConnection.ENetConnection with private;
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
        (Extended, Name, "ENetConnection", Runs_In_Editor, Notification, Is_Abstract, Is_Virtual, Icon, Image,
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

end Godot.ENetConnection;
