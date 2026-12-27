--  GENERATED from extension_api.json by tools/generate.py. DO NOT EDIT.
--  Regenerate with: make generate

with Godot.Callables;
with Godot.Classes;
with Godot.Global_Scope;
with Godot.PacketPeer;
with Godot.Properties;
with Godot.Signals;

package Godot.PacketPeerUDP is

   --  UDP packet peer.
   --
   --  UDP packet peer. Can be used to send and receive raw UDP packets as well as Variants.
   --  Example: Send a packet:
   --
   --    var peer = PacketPeerUDP.new()
   --
   --    # Optionally, you can select the local port used to send the packet.
   --    peer.bind(4444)
   --
   --    peer.set_dest_address("1.1.1.1", 4433)
   --    peer.put_packet("hello".to_utf8_buffer())
   --
   --  Example: Listen for packets:
   --
   --    var peer
   --
   --    func _ready():
   --        peer = PacketPeerUDP.new()
   --        peer.bind(4433)
   --
   --
   --    func _process(_delta):
   --        if peer.get_available_packet_count() > 0:
   --            var array_bytes = peer.get_packet()
   --            var packet_string = array_bytes.get_string_from_ascii()
   --            print("Received message: ", packet_string)
   --
   --  Note: When exporting to Android, make sure to enable the INTERNET permission in the Android export preset
   --  before exporting the project or using remote deploy. Otherwise, network communication of any kind will be
   --  blocked by Android.
   type PacketPeerUDP is new Godot.PacketPeer.PacketPeer with null record;

   --  A new PacketPeerUDP, like PacketPeerUDP.new () in GDScript.
   function Create return PacketPeerUDP'Class;

   --  Binds this PacketPeerUDP to the specified Port and Bind_Address with a buffer size Recv_Buf_Size, allowing
   --  it to receive incoming packets.
   --  If Bind_Address is set to "*" (default), the peer will be bound on all available addresses (both IPv4 and
   --  IPv6).
   --  If Bind_Address is set to "0.0.0.0" (for IPv4) or "::" (for IPv6), the peer will be bound to all available
   --  addresses matching that IP type.
   --  If Bind_Address is set to any valid address (e.g. "192.168.1.101", "::1", etc.), the peer will only be
   --  bound to the interface with that address (or fail if no interface with the given address exists).
   function Bind
     (Self          : Godot.PacketPeerUDP.PacketPeerUDP;
      Port          : Integer;
      Bind_Address  : Godot.GString := "*";
      Recv_Buf_Size : Integer := 65536) return Godot.Global_Scope.Error;

   --  Bind, raising Godot_Error unless the result is OK.
   procedure Bind
     (Self          : Godot.PacketPeerUDP.PacketPeerUDP;
      Port          : Integer;
      Bind_Address  : Godot.GString := "*";
      Recv_Buf_Size : Integer := 65536);

   --  Closes the PacketPeerUDP's underlying UDP socket.
   procedure Close (Self : Godot.PacketPeerUDP.PacketPeerUDP);

   --  Waits for a packet to arrive on the bound address. See Bind.
   --  Note: Wait can't be interrupted once it has been called. This can be worked around by allowing the other
   --  party to send a specific "death pill" packet like this:
   --
   --    socket = PacketPeerUDP.new()
   --    # Server
   --    socket.set_dest_address("127.0.0.1", 789)
   --    socket.put_packet("Time to stop".to_ascii_buffer())
   --
   --    # Client
   --    while socket.wait() == OK:
   --        var data = socket.get_packet().get_string_from_ascii()
   --        if data == "Time to stop":
   --            return
   function Wait (Self : Godot.PacketPeerUDP.PacketPeerUDP) return Godot.Global_Scope.Error;

   --  Wait, raising Godot_Error unless the result is OK.
   procedure Wait (Self : Godot.PacketPeerUDP.PacketPeerUDP);

   --  Returns whether this PacketPeerUDP is bound to an address and can receive packets.
   function Is_Bound (Self : Godot.PacketPeerUDP.PacketPeerUDP) return Boolean;

   --  Calling this method connects this UDP peer to the given Host/Port pair. UDP is in reality connectionless,
   --  so this option only means that incoming packets from different addresses are automatically discarded, and
   --  that outgoing packets are always sent to the connected address (future calls to Set_Dest_Address are not
   --  allowed). This method does not send any data to the remote peer, to do that, use PacketPeer.Put_Var or
   --  PacketPeer.Put_Packet as usual. See also UDPServer.
   --  Note: Connecting to the remote peer does not help to protect from malicious attacks like IP spoofing, etc.
   --  Think about using an encryption technique like TLS or DTLS if you feel like your application is
   --  transferring sensitive information.
   function Connect_To_Host
     (Self : Godot.PacketPeerUDP.PacketPeerUDP;
      Host : Godot.GString;
      Port : Integer) return Godot.Global_Scope.Error;

   --  Connect_To_Host, raising Godot_Error unless the result is OK.
   procedure Connect_To_Host
     (Self : Godot.PacketPeerUDP.PacketPeerUDP;
      Host : Godot.GString;
      Port : Integer);

   --  Returns true if the UDP socket is open and has been connected to a remote address. See Connect_To_Host.
   function Is_Socket_Connected (Self : Godot.PacketPeerUDP.PacketPeerUDP) return Boolean;

   --  Returns the IP of the remote peer that sent the last packet(that was received with PacketPeer.Get_Packet
   --  or PacketPeer.Get_Var).
   function Get_Packet_Ip (Self : Godot.PacketPeerUDP.PacketPeerUDP) return Godot.GString;

   --  Returns the port of the remote peer that sent the last packet(that was received with PacketPeer.Get_Packet
   --  or PacketPeer.Get_Var).
   function Get_Packet_Port (Self : Godot.PacketPeerUDP.PacketPeerUDP) return Integer;

   --  Returns the local port to which this peer is bound.
   function Get_Local_Port (Self : Godot.PacketPeerUDP.PacketPeerUDP) return Integer;

   --  Sets the destination address and port for sending packets and variables. A hostname will be resolved using
   --  DNS if needed.
   --  Note: Set_Broadcast_Enabled must be enabled before sending packets to a broadcast address (e.g.
   --  255.255.255.255).
   function Set_Dest_Address
     (Self : Godot.PacketPeerUDP.PacketPeerUDP;
      Host : Godot.GString;
      Port : Integer) return Godot.Global_Scope.Error;

   --  Set_Dest_Address, raising Godot_Error unless the result is OK.
   procedure Set_Dest_Address
     (Self : Godot.PacketPeerUDP.PacketPeerUDP;
      Host : Godot.GString;
      Port : Integer);

   --  Enable or disable sending of broadcast packets (e.g. set_dest_address("255.255.255.255", 4343). This
   --  option is disabled by default.
   --  Note: Some Android devices might require the CHANGE_WIFI_MULTICAST_STATE permission and this option to be
   --  enabled to receive broadcast packets too.
   procedure Set_Broadcast_Enabled (Self : Godot.PacketPeerUDP.PacketPeerUDP; Enabled : Boolean);

   --  Joins the multicast group specified by Multicast_Address using the interface identified by Interface_Name.
   --  You can join the same multicast group with multiple interfaces. Use IP.Get_Local_Interfaces to know which
   --  are available.
   --  Note: Some Android devices might require the CHANGE_WIFI_MULTICAST_STATE permission for multicast to work.
   function Join_Multicast_Group
     (Self              : Godot.PacketPeerUDP.PacketPeerUDP;
      Multicast_Address : Godot.GString;
      Interface_Name    : Godot.GString) return Godot.Global_Scope.Error;

   --  Join_Multicast_Group, raising Godot_Error unless the result is OK.
   procedure Join_Multicast_Group
     (Self              : Godot.PacketPeerUDP.PacketPeerUDP;
      Multicast_Address : Godot.GString;
      Interface_Name    : Godot.GString);

   --  Removes the interface identified by Interface_Name from the multicast group specified by
   --  Multicast_Address.
   function Leave_Multicast_Group
     (Self              : Godot.PacketPeerUDP.PacketPeerUDP;
      Multicast_Address : Godot.GString;
      Interface_Name    : Godot.GString) return Godot.Global_Scope.Error;

   --  Leave_Multicast_Group, raising Godot_Error unless the result is OK.
   procedure Leave_Multicast_Group
     (Self              : Godot.PacketPeerUDP.PacketPeerUDP;
      Multicast_Address : Godot.GString;
      Interface_Name    : Godot.GString);

   --  Make Extended, an Ada type derived from PacketPeerUDP, a new Godot class named Name. Give the procedures
   --  that override Godot's virtual methods (Ready => My_Ready'Access...); leave out the others. Instantiate at
   --  library level, and call Register when your library initializes at the Scene level (on the main thread).
   --  Runs_In_Editor: run the class's code in the editor too, as GDScript's @tool does.
   generic
      type Extended is new Godot.PacketPeerUDP.PacketPeerUDP with private;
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
        (Extended, Name, "PacketPeerUDP", Runs_In_Editor, Notification, Is_Abstract, Is_Virtual, Icon, Image,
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

end Godot.PacketPeerUDP;
