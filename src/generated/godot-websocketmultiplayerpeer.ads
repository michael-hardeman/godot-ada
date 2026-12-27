--  GENERATED from extension_api.json by tools/generate.py. DO NOT EDIT.
--  Regenerate with: make generate

with Godot.Callables;
with Godot.Classes;
with Godot.Global_Scope;
with Godot.MultiplayerPeer;
with Godot.Properties;
with Godot.Signals;
limited with Godot.TLSOptions;
limited with Godot.WebSocketPeer;

package Godot.WebSocketMultiplayerPeer is

   --  Base class for WebSocket server and client.
   --
   --  Base class for WebSocket server and client, allowing them to be used as multiplayer peer for the
   --  MultiplayerAPI.
   --  Note: When exporting to Android, make sure to enable the INTERNET permission in the Android export preset
   --  before exporting the project or using remote deploy. Otherwise, network communication of any kind will be
   --  blocked by Android.
   type WebSocketMultiplayerPeer is new Godot.MultiplayerPeer.MultiplayerPeer with null record;

   --  A new WebSocketMultiplayerPeer, like WebSocketMultiplayerPeer.new () in GDScript.
   function Create return WebSocketMultiplayerPeer'Class;

   --  Starts a new multiplayer client connecting to the given Url. TLS certificates will be verified against the
   --  hostname when connecting using the wss:// protocol. You can pass the optional Tls_Client_Options parameter
   --  to customize the trusted certification authorities, or disable the common name verification. See
   --  TLSOptions.Client and TLSOptions.Client_Unsafe.
   --  Note: It is recommended to specify the scheme part of the URL, i.e. the Url should start with either ws://
   --  or wss://.
   function Create_Client
     (Self               : Godot.WebSocketMultiplayerPeer.WebSocketMultiplayerPeer;
      Url                : Godot.GString;
      Tls_Client_Options : Godot.TLSOptions.TLSOptions'Class) return Godot.Global_Scope.Error;

   --  Create_Client, raising Godot_Error unless the result is OK.
   procedure Create_Client
     (Self               : Godot.WebSocketMultiplayerPeer.WebSocketMultiplayerPeer;
      Url                : Godot.GString;
      Tls_Client_Options : Godot.TLSOptions.TLSOptions'Class);

   --  Create_Client with Tls_Client_Options at its default.
   function Create_Client
     (Self : Godot.WebSocketMultiplayerPeer.WebSocketMultiplayerPeer;
      Url  : Godot.GString) return Godot.Global_Scope.Error;

   --  Create_Client, raising Godot_Error unless the result is OK.
   procedure Create_Client (Self : Godot.WebSocketMultiplayerPeer.WebSocketMultiplayerPeer; Url : Godot.GString);

   --  Starts a new multiplayer server listening on the given Port. You can optionally specify a Bind_Address,
   --  and provide valid Tls_Server_Options to use TLS. See TLSOptions.Server.
   function Create_Server
     (Self               : Godot.WebSocketMultiplayerPeer.WebSocketMultiplayerPeer;
      Port               : Integer;
      Bind_Address       : Godot.GString := "*";
      Tls_Server_Options : Godot.TLSOptions.TLSOptions'Class) return Godot.Global_Scope.Error;

   --  Create_Server, raising Godot_Error unless the result is OK.
   procedure Create_Server
     (Self               : Godot.WebSocketMultiplayerPeer.WebSocketMultiplayerPeer;
      Port               : Integer;
      Bind_Address       : Godot.GString := "*";
      Tls_Server_Options : Godot.TLSOptions.TLSOptions'Class);

   --  Create_Server with Tls_Server_Options at its default.
   function Create_Server
     (Self         : Godot.WebSocketMultiplayerPeer.WebSocketMultiplayerPeer;
      Port         : Integer;
      Bind_Address : Godot.GString := "*") return Godot.Global_Scope.Error;

   --  Create_Server, raising Godot_Error unless the result is OK.
   procedure Create_Server
     (Self         : Godot.WebSocketMultiplayerPeer.WebSocketMultiplayerPeer;
      Port         : Integer;
      Bind_Address : Godot.GString := "*");

   --  Returns the WebSocketPeer associated to the given Peer_Id.
   function Get_Peer
     (Self    : Godot.WebSocketMultiplayerPeer.WebSocketMultiplayerPeer;
      Peer_Id : Integer) return Godot.WebSocketPeer.WebSocketPeer'Class;

   --  Returns the IP address of the given peer.
   function Get_Peer_Address
     (Self : Godot.WebSocketMultiplayerPeer.WebSocketMultiplayerPeer;
      Id   : Integer) return Godot.GString;

   --  Returns the remote port of the given peer.
   function Get_Peer_Port
     (Self : Godot.WebSocketMultiplayerPeer.WebSocketMultiplayerPeer;
      Id   : Integer) return Integer;

   --  The supported WebSocket sub-protocols. See WebSocketPeer.supported_protocols for more details.
   function Get_Supported_Protocols
     (Self : Godot.WebSocketMultiplayerPeer.WebSocketMultiplayerPeer) return Godot.PackedStringArray;

   --  The supported WebSocket sub-protocols. See WebSocketPeer.supported_protocols for more details.
   procedure Set_Supported_Protocols
     (Self      : Godot.WebSocketMultiplayerPeer.WebSocketMultiplayerPeer;
      Protocols : Godot.PackedStringArray);

   --  The extra headers to use during handshake. See WebSocketPeer.handshake_headers for more details.
   function Get_Handshake_Headers
     (Self : Godot.WebSocketMultiplayerPeer.WebSocketMultiplayerPeer) return Godot.PackedStringArray;

   --  The extra headers to use during handshake. See WebSocketPeer.handshake_headers for more details.
   procedure Set_Handshake_Headers
     (Self      : Godot.WebSocketMultiplayerPeer.WebSocketMultiplayerPeer;
      Protocols : Godot.PackedStringArray);

   --  The inbound buffer size for connected peers. See WebSocketPeer.inbound_buffer_size for more details.
   function Get_Inbound_Buffer_Size (Self : Godot.WebSocketMultiplayerPeer.WebSocketMultiplayerPeer) return Integer;

   --  The inbound buffer size for connected peers. See WebSocketPeer.inbound_buffer_size for more details.
   procedure Set_Inbound_Buffer_Size
     (Self        : Godot.WebSocketMultiplayerPeer.WebSocketMultiplayerPeer;
      Buffer_Size : Integer);

   --  The outbound buffer size for connected peers. See WebSocketPeer.outbound_buffer_size for more details.
   function Get_Outbound_Buffer_Size (Self : Godot.WebSocketMultiplayerPeer.WebSocketMultiplayerPeer) return Integer;

   --  The outbound buffer size for connected peers. See WebSocketPeer.outbound_buffer_size for more details.
   procedure Set_Outbound_Buffer_Size
     (Self        : Godot.WebSocketMultiplayerPeer.WebSocketMultiplayerPeer;
      Buffer_Size : Integer);

   --  The maximum time each peer can stay in a connecting state before being dropped.
   function Get_Handshake_Timeout (Self : Godot.WebSocketMultiplayerPeer.WebSocketMultiplayerPeer) return Float;

   --  The maximum time each peer can stay in a connecting state before being dropped.
   procedure Set_Handshake_Timeout (Self : Godot.WebSocketMultiplayerPeer.WebSocketMultiplayerPeer; Timeout : Float);

   --  The maximum number of queued packets for connected peers. See WebSocketPeer.max_queued_packets for more
   --  details.
   procedure Set_Max_Queued_Packets
     (Self               : Godot.WebSocketMultiplayerPeer.WebSocketMultiplayerPeer;
      Max_Queued_Packets : Integer);

   --  The maximum number of queued packets for connected peers. See WebSocketPeer.max_queued_packets for more
   --  details.
   function Get_Max_Queued_Packets (Self : Godot.WebSocketMultiplayerPeer.WebSocketMultiplayerPeer) return Integer;

   --  Make Extended, an Ada type derived from WebSocketMultiplayerPeer, a new Godot class named Name. Give the
   --  procedures that override Godot's virtual methods (Ready => My_Ready'Access...); leave out the others.
   --  Instantiate at library level, and call Register when your library initializes at the Scene level (on the
   --  main thread).
   --  Runs_In_Editor: run the class's code in the editor too, as GDScript's @tool does.
   generic
      type Extended is new Godot.WebSocketMultiplayerPeer.WebSocketMultiplayerPeer with private;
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
        (Extended, Name, "WebSocketMultiplayerPeer", Runs_In_Editor, Notification, Is_Abstract, Is_Virtual, Icon, Image,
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

end Godot.WebSocketMultiplayerPeer;
