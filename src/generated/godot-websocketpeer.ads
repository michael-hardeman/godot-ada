--  GENERATED from extension_api.json by tools/generate.py. DO NOT EDIT.
--  Regenerate with: make generate

with Godot.Callables;
with Godot.Classes;
with Godot.Global_Scope;
with Godot.PacketPeer;
with Godot.Properties;
with Godot.Signals;
with Interfaces;
limited with Godot.StreamPeer;
limited with Godot.TLSOptions;

package Godot.WebSocketPeer is

   --  A WebSocket connection.
   --
   --  This class represents WebSocket connection, and can be used as a WebSocket client (RFC 6455
   --  (https://datatracker.ietf.org/doc/html/rfc6455)-compliant) or as a remote peer of a WebSocket server.
   --  You can send WebSocket binary frames using PacketPeer.Put_Packet, and WebSocket text frames using Send
   --  (prefer text frames when interacting with text-based API). You can check the frame type of the last packet
   --  via Was_String_Packet.
   --  To start a WebSocket client, first call Connect_To_Url, then regularly call Poll (e.g. during Node
   --  process). You can query the socket state via Get_Ready_State, get the number of pending packets using
   --  PacketPeer.Get_Available_Packet_Count, and retrieve them via PacketPeer.Get_Packet.
   --
   --    extends Node
   --
   --    var socket = WebSocketPeer.new()
   --
   --    func _ready():
   --        socket.connect_to_url("wss://example.com")
   --
   --    func _process(delta):
   --        socket.poll()
   --        var state = socket.get_ready_state()
   --        if state == WebSocketPeer.STATE_OPEN:
   --            while socket.get_available_packet_count():
   --                print("Packet: ", socket.get_packet())
   --        elif state == WebSocketPeer.STATE_CLOSING:
   --            # Keep polling to achieve proper close.
   --            pass
   --        elif state == WebSocketPeer.STATE_CLOSED:
   --            var code = socket.get_close_code()
   --            var reason = socket.get_close_reason()
   --            print("WebSocket closed with code: %d, reason %s. Clean: %s" % [code, reason, code != -1])
   --            set_process(false) # Stop processing.
   --
   --  To use the peer as part of a WebSocket server refer to Accept_Stream and the online tutorial.
   type WebSocketPeer is new Godot.PacketPeer.PacketPeer with null record;

   type WriteMode is
      --  Specifies that WebSockets messages should be transferred as text payload (only valid UTF-8 is
      --  allowed).
     (WRITE_MODE_TEXT,
      --  Specifies that WebSockets messages should be transferred as binary payload (any byte combination is
      --  allowed).
      WRITE_MODE_BINARY);
   for WriteMode use
     (WRITE_MODE_TEXT => 0,
      WRITE_MODE_BINARY => 1);
   for WriteMode'Size use 64;

   type State is
      --  Socket has been created. The connection is not yet open.
     (STATE_CONNECTING,
      --  The connection is open and ready to communicate.
      STATE_OPEN,
      --  The connection is in the process of closing. This means a close request has been sent to the remote
      --  peer but confirmation has not been received.
      STATE_CLOSING,
      --  The connection is closed or couldn't be opened.
      STATE_CLOSED);
   for State use
     (STATE_CONNECTING => 0,
      STATE_OPEN => 1,
      STATE_CLOSING => 2,
      STATE_CLOSED => 3);
   for State'Size use 64;

   --  A new WebSocketPeer, like WebSocketPeer.new () in GDScript.
   function Create return WebSocketPeer'Class;

   --  Connects to the given URL. TLS certificates will be verified against the hostname when connecting using
   --  the wss:// protocol. You can pass the optional Tls_Client_Options parameter to customize the trusted
   --  certification authorities, or disable the common name verification. See TLSOptions.Client and
   --  TLSOptions.Client_Unsafe.
   --  Note: This method is non-blocking, and will return OK before the connection is established as long as the
   --  provided parameters are valid and the peer is not in an invalid state (e.g. already connected). Regularly
   --  call Poll (e.g. during Node process) and check the result of Get_Ready_State to know whether the
   --  connection succeeds or fails.
   --  Note: To avoid mixed content warnings or errors in Web, you may have to use a Url that starts with wss://
   --  (secure) instead of ws://. When doing so, make sure to use the fully qualified domain name that matches
   --  the one defined in the server's TLS certificate. Do not connect directly via the IP address for wss://
   --  connections, as it won't match with the TLS certificate.
   function Connect_To_Url
     (Self               : Godot.WebSocketPeer.WebSocketPeer;
      Url                : Godot.GString;
      Tls_Client_Options : Godot.TLSOptions.TLSOptions'Class) return Godot.Global_Scope.Error;

   --  Connect_To_Url, raising Godot_Error unless the result is OK.
   procedure Connect_To_Url
     (Self               : Godot.WebSocketPeer.WebSocketPeer;
      Url                : Godot.GString;
      Tls_Client_Options : Godot.TLSOptions.TLSOptions'Class);

   --  Connect_To_Url with Tls_Client_Options at its default.
   function Connect_To_Url
     (Self : Godot.WebSocketPeer.WebSocketPeer;
      Url  : Godot.GString) return Godot.Global_Scope.Error;

   --  Connect_To_Url, raising Godot_Error unless the result is OK.
   procedure Connect_To_Url (Self : Godot.WebSocketPeer.WebSocketPeer; Url : Godot.GString);

   --  Accepts a peer connection performing the HTTP handshake as a WebSocket server. The Stream must be a valid
   --  TCP stream retrieved via TCPServer.Take_Connection, or a TLS stream accepted via
   --  StreamPeerTLS.Accept_Stream.
   --  Note: Not supported in Web exports due to browser restrictions.
   function Accept_Stream
     (Self   : Godot.WebSocketPeer.WebSocketPeer;
      Stream : Godot.StreamPeer.StreamPeer'Class) return Godot.Global_Scope.Error;

   --  Accept_Stream, raising Godot_Error unless the result is OK.
   procedure Accept_Stream (Self : Godot.WebSocketPeer.WebSocketPeer; Stream : Godot.StreamPeer.StreamPeer'Class);

   --  Sends the given Message using the desired Write_Mode. When sending a String, prefer using Send_Text.
   function Send
     (Self       : Godot.WebSocketPeer.WebSocketPeer;
      Message    : Godot.PackedByteArray;
      Write_Mode : Godot.WebSocketPeer.WriteMode := Godot.WebSocketPeer.WRITE_MODE_BINARY)
     return Godot.Global_Scope.Error;

   --  Send, raising Godot_Error unless the result is OK.
   procedure Send
     (Self       : Godot.WebSocketPeer.WebSocketPeer;
      Message    : Godot.PackedByteArray;
      Write_Mode : Godot.WebSocketPeer.WriteMode := Godot.WebSocketPeer.WRITE_MODE_BINARY);

   --  Sends the given Message using WebSocket text mode. Prefer this method over PacketPeer.Put_Packet when
   --  interacting with third-party text-based API (e.g. when using JSON formatted messages).
   function Send_Text
     (Self    : Godot.WebSocketPeer.WebSocketPeer;
      Message : Godot.GString) return Godot.Global_Scope.Error;

   --  Send_Text, raising Godot_Error unless the result is OK.
   procedure Send_Text (Self : Godot.WebSocketPeer.WebSocketPeer; Message : Godot.GString);

   --  Returns true if the last received packet was sent as a text payload. See WriteMode.
   function Was_String_Packet (Self : Godot.WebSocketPeer.WebSocketPeer) return Boolean;

   --  Updates the connection state and receive incoming packets. Call this function regularly to keep it in a
   --  clean state.
   procedure Poll (Self : Godot.WebSocketPeer.WebSocketPeer);

   --  Closes this WebSocket connection.
   --  Code is the status code for the closure (see RFC 6455 section 7.4
   --  (https://datatracker.ietf.org/doc/html/rfc6455#section-7.4.1) for a list of valid status codes). If Code
   --  is negative, the connection will be closed immediately without notifying the remote peer.
   --  Reason is the human-readable reason for closing the connection. It can be any UTF-8 string that's smaller
   --  than 123 bytes.
   --  Note: To achieve a clean closure, you will need to keep polling until STATE_CLOSED is reached.
   --  Note: The Web export might not support all status codes. Please refer to browser-specific documentation
   --  for more details.
   procedure Close
     (Self   : Godot.WebSocketPeer.WebSocketPeer;
      Code   : Integer := 1000;
      Reason : Godot.GString := "");

   --  Returns the IP address of the connected peer.
   --  Note: Not available in the Web export.
   function Get_Connected_Host (Self : Godot.WebSocketPeer.WebSocketPeer) return Godot.GString;

   --  Returns the remote port of the connected peer.
   --  Note: Not available in the Web export.
   function Get_Connected_Port (Self : Godot.WebSocketPeer.WebSocketPeer) return Interfaces.Unsigned_16;

   --  Returns the selected WebSocket sub-protocol for this connection or an empty string if the sub-protocol has
   --  not been selected yet.
   function Get_Selected_Protocol (Self : Godot.WebSocketPeer.WebSocketPeer) return Godot.GString;

   --  Returns the URL requested by this peer. The URL is derived from the url passed to Connect_To_Url or from
   --  the HTTP headers when acting as server (i.e. when using Accept_Stream).
   function Get_Requested_Url (Self : Godot.WebSocketPeer.WebSocketPeer) return Godot.GString;

   --  Disable Nagle's algorithm on the underlying TCP socket (default). See StreamPeerTCP.Set_No_Delay for more
   --  information.
   --  Note: Not available in the Web export.
   procedure Set_No_Delay (Self : Godot.WebSocketPeer.WebSocketPeer; Enabled : Boolean);

   --  Returns the current amount of data in the outbound websocket buffer. Note: Web exports use
   --  WebSocket.bufferedAmount, while other platforms use an internal buffer.
   function Get_Current_Outbound_Buffered_Amount (Self : Godot.WebSocketPeer.WebSocketPeer) return Integer;

   --  Returns the ready state of the connection.
   function Get_Ready_State (Self : Godot.WebSocketPeer.WebSocketPeer) return Godot.WebSocketPeer.State;

   --  Returns the received WebSocket close frame status code, or -1 when the connection was not cleanly closed.
   --  Only call this method when Get_Ready_State returns STATE_CLOSED.
   function Get_Close_Code (Self : Godot.WebSocketPeer.WebSocketPeer) return Integer;

   --  Returns the received WebSocket close frame status reason string. Only call this method when
   --  Get_Ready_State returns STATE_CLOSED.
   function Get_Close_Reason (Self : Godot.WebSocketPeer.WebSocketPeer) return Godot.GString;

   --  The WebSocket sub-protocols allowed during the WebSocket handshake.
   function Get_Supported_Protocols (Self : Godot.WebSocketPeer.WebSocketPeer) return Godot.PackedStringArray;

   --  The WebSocket sub-protocols allowed during the WebSocket handshake.
   procedure Set_Supported_Protocols (Self : Godot.WebSocketPeer.WebSocketPeer; Protocols : Godot.PackedStringArray);

   --  The extra HTTP headers to be sent during the WebSocket handshake.
   --  Note: Not supported in Web exports due to browser restrictions.
   function Get_Handshake_Headers (Self : Godot.WebSocketPeer.WebSocketPeer) return Godot.PackedStringArray;

   --  The extra HTTP headers to be sent during the WebSocket handshake.
   --  Note: Not supported in Web exports due to browser restrictions.
   procedure Set_Handshake_Headers (Self : Godot.WebSocketPeer.WebSocketPeer; Protocols : Godot.PackedStringArray);

   --  The size of the input buffer in bytes (roughly the maximum amount of memory that will be allocated for the
   --  inbound packets).
   function Get_Inbound_Buffer_Size (Self : Godot.WebSocketPeer.WebSocketPeer) return Integer;

   --  The size of the input buffer in bytes (roughly the maximum amount of memory that will be allocated for the
   --  inbound packets).
   procedure Set_Inbound_Buffer_Size (Self : Godot.WebSocketPeer.WebSocketPeer; Buffer_Size : Integer);

   --  The size of the input buffer in bytes (roughly the maximum amount of memory that will be allocated for the
   --  outbound packets).
   function Get_Outbound_Buffer_Size (Self : Godot.WebSocketPeer.WebSocketPeer) return Integer;

   --  The size of the input buffer in bytes (roughly the maximum amount of memory that will be allocated for the
   --  outbound packets).
   procedure Set_Outbound_Buffer_Size (Self : Godot.WebSocketPeer.WebSocketPeer; Buffer_Size : Integer);

   --  The maximum amount of packets that will be allowed in the queues (both inbound and outbound).
   procedure Set_Max_Queued_Packets (Self : Godot.WebSocketPeer.WebSocketPeer; Buffer_Size : Integer);

   --  The maximum amount of packets that will be allowed in the queues (both inbound and outbound).
   function Get_Max_Queued_Packets (Self : Godot.WebSocketPeer.WebSocketPeer) return Integer;

   --  The interval (in seconds) at which the peer will automatically send WebSocket "ping" control frames. When
   --  set to 0, no "ping" control frames will be sent.
   --  Note: Has no effect in Web exports due to browser restrictions.
   procedure Set_Heartbeat_Interval (Self : Godot.WebSocketPeer.WebSocketPeer; Interval : Long_Float);

   --  The interval (in seconds) at which the peer will automatically send WebSocket "ping" control frames. When
   --  set to 0, no "ping" control frames will be sent.
   --  Note: Has no effect in Web exports due to browser restrictions.
   function Get_Heartbeat_Interval (Self : Godot.WebSocketPeer.WebSocketPeer) return Long_Float;

   --  Make Extended, an Ada type derived from WebSocketPeer, a new Godot class named Name. Give the procedures
   --  that override Godot's virtual methods (Ready => My_Ready'Access...); leave out the others. Instantiate at
   --  library level, and call Register when your library initializes at the Scene level (on the main thread).
   --  Runs_In_Editor: run the class's code in the editor too, as GDScript's @tool does.
   generic
      type Extended is new Godot.WebSocketPeer.WebSocketPeer with private;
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
        (Extended, Name, "WebSocketPeer", Runs_In_Editor, Notification, Is_Abstract, Is_Virtual, Icon, Image,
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

end Godot.WebSocketPeer;
