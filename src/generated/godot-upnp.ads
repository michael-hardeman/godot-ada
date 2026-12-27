--  GENERATED from extension_api.json by tools/generate.py. DO NOT EDIT.
--  Regenerate with: make generate

with Godot.Callables;
with Godot.Classes;
with Godot.Global_Scope;
with Godot.Properties;
with Godot.RefCounted;
with Godot.Signals;
limited with Godot.UPNPDevice;

package Godot.UPNP is

   --  Universal Plug and Play (UPnP) functions for network device discovery, querying and port forwarding.
   --
   --  This class can be used to discover compatible UPNPDevices on the local network and execute commands on
   --  them, like managing port mappings (for port forwarding/NAT traversal) and querying the local and remote
   --  network IP address. Note that methods on this class are synchronous and block the calling thread.
   --  To forward a specific port (here 7777, note both Discover and Add_Port_Mapping can return errors that
   --  should be checked):
   --
   --    var upnp = UPNP.new()
   --    upnp.discover()
   --    upnp.add_port_mapping(7777)
   --
   --  To close a specific port (e.g. after you have finished using it):
   --
   --    upnp.delete_port_mapping(port)
   --
   --  Note: UPnP discovery blocks the current thread. To perform discovery without blocking the main thread, use
   --  Threads like this:
   --
   --    # Emitted when UPnP port mapping setup is completed (regardless of success or failure).
   --    signal upnp_completed(error)
   --
   --    # Replace this with your own server port number between 1024 and 65535.
   --    const SERVER_PORT = 3928
   --    var thread = null
   --
   --    func _upnp_setup(server_port):
   --        # UPNP queries take some time.
   --        var upnp = UPNP.new()
   --        var err = upnp.discover()
   --
   --        if err != UPNP.UPNP_RESULT_SUCCESS:
   --            push_error(str(err))
   --            upnp_completed.emit(err)
   --            return
   --
   --        if upnp.get_gateway() and upnp.get_gateway().is_valid_gateway():
   --            upnp.add_port_mapping(server_port, server_port, ProjectSettings.get_setting("application/config/name"),
   --   "UDP")
   --            upnp.add_port_mapping(server_port, server_port, ProjectSettings.get_setting("application/config/name"),
   --   "TCP")
   --            upnp_completed.emit(UPNP.UPNP_RESULT_SUCCESS)
   --
   --    func _ready():
   --        thread = Thread.new()
   --        thread.start(_upnp_setup.bind(SERVER_PORT))
   --
   --    func _exit_tree():
   --        # Wait for thread finish here to handle game exit while the thread is running.
   --        thread.wait_to_finish()
   --
   --  Terminology: In the context of UPnP networking, "gateway" (or "internet gateway device", short IGD) refers
   --  to network devices that allow computers in the local network to access the internet ("wide area network",
   --  WAN). These gateways are often also called "routers".
   --  Pitfalls:
   --  - As explained above, these calls are blocking and shouldn't be run on the main thread, especially as they
   --  can block for multiple seconds at a time. Use threading!
   --  - Networking is physical and messy. Packets get lost in transit or get filtered, addresses, free ports and
   --  assigned mappings change, and devices may leave or join the network at any time. Be mindful of this, be
   --  diligent when checking and handling errors, and handle these gracefully if you can: add clear error UI,
   --  timeouts and re-try handling.
   --  - Port mappings may change (and be removed) at any time, and the remote/external IP address of the gateway
   --  can change likewise. You should consider re-querying the external IP and try to update/refresh the port
   --  mapping periodically (for example, every 5 minutes and on networking failures).
   --  - Not all devices support UPnP, and some users disable UPnP support. You need to handle this (e.g.
   --  documenting and requiring the user to manually forward ports, or adding alternative methods of NAT
   --  traversal, like a relay/mirror server, or NAT hole punching, STUN/TURN, etc.).
   --  - Consider what happens on mapping conflicts. Maybe multiple users on the same network would like to play
   --  your game at the same time, or maybe another application uses the same port. Make the port configurable,
   --  and optimally choose a port automatically (re-trying with a different port on failure).
   --  Further reading: If you want to know more about UPnP (and the Internet Gateway Device (IGD) and Port
   --  Control Protocol (PCP) specifically), Wikipedia (https://en.wikipedia.org/wiki/Universal_Plug_and_Play) is
   --  a good first stop, the specification can be found at the Open Connectivity Foundation
   --  (https://openconnectivity.org/developer/specifications/upnp-resources/upnp/) and Godot's implementation is
   --  based on the MiniUPnP client (https://github.com/miniupnp/miniupnp).
   type UPNP is new Godot.RefCounted.RefCounted with null record;

   type UPNPResult is
      --  UPNP command or discovery was successful.
     (UPNP_RESULT_SUCCESS,
      --  Not authorized to use the command on the UPNPDevice. May be returned when the user disabled UPNP on
      --  their router.
      UPNP_RESULT_NOT_AUTHORIZED,
      --  No port mapping was found for the given port, protocol combination on the given UPNPDevice.
      UPNP_RESULT_PORT_MAPPING_NOT_FOUND,
      --  Inconsistent parameters.
      UPNP_RESULT_INCONSISTENT_PARAMETERS,
      --  No such entry in array. May be returned if a given port, protocol combination is not found on a
      --  UPNPDevice.
      UPNP_RESULT_NO_SUCH_ENTRY_IN_ARRAY,
      --  The action failed.
      UPNP_RESULT_ACTION_FAILED,
      --  The UPNPDevice does not allow wildcard values for the source IP address.
      UPNP_RESULT_SRC_IP_WILDCARD_NOT_PERMITTED,
      --  The UPNPDevice does not allow wildcard values for the external port.
      UPNP_RESULT_EXT_PORT_WILDCARD_NOT_PERMITTED,
      --  The UPNPDevice does not allow wildcard values for the internal port.
      UPNP_RESULT_INT_PORT_WILDCARD_NOT_PERMITTED,
      --  The remote host value must be a wildcard.
      UPNP_RESULT_REMOTE_HOST_MUST_BE_WILDCARD,
      --  The external port value must be a wildcard.
      UPNP_RESULT_EXT_PORT_MUST_BE_WILDCARD,
      --  No port maps are available. May also be returned if port mapping functionality is not available.
      UPNP_RESULT_NO_PORT_MAPS_AVAILABLE,
      --  Conflict with other mechanism. May be returned instead of UPNP_RESULT_CONFLICT_WITH_OTHER_MAPPING if
      --  a port mapping conflicts with an existing one.
      UPNP_RESULT_CONFLICT_WITH_OTHER_MECHANISM,
      --  Conflict with an existing port mapping.
      UPNP_RESULT_CONFLICT_WITH_OTHER_MAPPING,
      --  External and internal port values must be the same.
      UPNP_RESULT_SAME_PORT_VALUES_REQUIRED,
      --  Only permanent leases are supported. Do not use the duration parameter when adding port mappings.
      UPNP_RESULT_ONLY_PERMANENT_LEASE_SUPPORTED,
      --  Invalid gateway.
      UPNP_RESULT_INVALID_GATEWAY,
      --  Invalid port.
      UPNP_RESULT_INVALID_PORT,
      --  Invalid protocol.
      UPNP_RESULT_INVALID_PROTOCOL,
      --  Invalid duration.
      UPNP_RESULT_INVALID_DURATION,
      --  Invalid arguments.
      UPNP_RESULT_INVALID_ARGS,
      --  Invalid response.
      UPNP_RESULT_INVALID_RESPONSE,
      --  Invalid parameter.
      UPNP_RESULT_INVALID_PARAM,
      --  HTTP error.
      UPNP_RESULT_HTTP_ERROR,
      --  Socket error.
      UPNP_RESULT_SOCKET_ERROR,
      --  Error allocating memory.
      UPNP_RESULT_MEM_ALLOC_ERROR,
      --  No gateway available. You may need to call Discover first, or discovery didn't detect any valid IGDs
      --  (InternetGatewayDevices).
      UPNP_RESULT_NO_GATEWAY,
      --  No devices available. You may need to call Discover first, or discovery didn't detect any valid
      --  UPNPDevices.
      UPNP_RESULT_NO_DEVICES,
      --  Unknown error.
      UPNP_RESULT_UNKNOWN_ERROR);
   for UPNPResult use
     (UPNP_RESULT_SUCCESS => 0,
      UPNP_RESULT_NOT_AUTHORIZED => 1,
      UPNP_RESULT_PORT_MAPPING_NOT_FOUND => 2,
      UPNP_RESULT_INCONSISTENT_PARAMETERS => 3,
      UPNP_RESULT_NO_SUCH_ENTRY_IN_ARRAY => 4,
      UPNP_RESULT_ACTION_FAILED => 5,
      UPNP_RESULT_SRC_IP_WILDCARD_NOT_PERMITTED => 6,
      UPNP_RESULT_EXT_PORT_WILDCARD_NOT_PERMITTED => 7,
      UPNP_RESULT_INT_PORT_WILDCARD_NOT_PERMITTED => 8,
      UPNP_RESULT_REMOTE_HOST_MUST_BE_WILDCARD => 9,
      UPNP_RESULT_EXT_PORT_MUST_BE_WILDCARD => 10,
      UPNP_RESULT_NO_PORT_MAPS_AVAILABLE => 11,
      UPNP_RESULT_CONFLICT_WITH_OTHER_MECHANISM => 12,
      UPNP_RESULT_CONFLICT_WITH_OTHER_MAPPING => 13,
      UPNP_RESULT_SAME_PORT_VALUES_REQUIRED => 14,
      UPNP_RESULT_ONLY_PERMANENT_LEASE_SUPPORTED => 15,
      UPNP_RESULT_INVALID_GATEWAY => 16,
      UPNP_RESULT_INVALID_PORT => 17,
      UPNP_RESULT_INVALID_PROTOCOL => 18,
      UPNP_RESULT_INVALID_DURATION => 19,
      UPNP_RESULT_INVALID_ARGS => 20,
      UPNP_RESULT_INVALID_RESPONSE => 21,
      UPNP_RESULT_INVALID_PARAM => 22,
      UPNP_RESULT_HTTP_ERROR => 23,
      UPNP_RESULT_SOCKET_ERROR => 24,
      UPNP_RESULT_MEM_ALLOC_ERROR => 25,
      UPNP_RESULT_NO_GATEWAY => 26,
      UPNP_RESULT_NO_DEVICES => 27,
      UPNP_RESULT_UNKNOWN_ERROR => 28);
   for UPNPResult'Size use 64;

   --  A new UPNP, like UPNP.new () in GDScript.
   function Create return UPNP'Class;

   --  Returns the number of discovered UPNPDevices.
   function Get_Device_Count (Self : Godot.UPNP.UPNP) return Integer;

   --  Returns the UPNPDevice at the given Index.
   function Get_Device (Self : Godot.UPNP.UPNP; Index : Integer) return Godot.UPNPDevice.UPNPDevice'Class;

   --  Adds the given UPNPDevice to the list of discovered devices.
   procedure Add_Device (Self : Godot.UPNP.UPNP; Device : Godot.UPNPDevice.UPNPDevice'Class);

   --  Sets the device at Index from the list of discovered devices to Device.
   procedure Set_Device
     (Self   : Godot.UPNP.UPNP;
      Index  : Integer;
      Device : Godot.UPNPDevice.UPNPDevice'Class);

   --  Removes the device at Index from the list of discovered devices.
   procedure Remove_Device (Self : Godot.UPNP.UPNP; Index : Integer);

   --  Clears the list of discovered devices.
   procedure Clear_Devices (Self : Godot.UPNP.UPNP);

   --  Returns the default gateway. That is the first discovered UPNPDevice that is also a valid IGD
   --  (InternetGatewayDevice).
   function Get_Gateway (Self : Godot.UPNP.UPNP) return Godot.UPNPDevice.UPNPDevice'Class;

   --  Discovers local UPNPDevices. Clears the list of previously discovered devices.
   --  Filters for IGD (InternetGatewayDevice) type devices by default, as those manage port forwarding. Timeout
   --  is the time to wait for responses in milliseconds. Ttl is the time-to-live; only touch this if you know
   --  what you're doing.
   --  See UPNPResult for possible return values.
   function Discover
     (Self          : Godot.UPNP.UPNP;
      Timeout       : Integer := 2000;
      Ttl           : Integer := 2;
      Device_Filter : Godot.GString := "InternetGatewayDevice") return Integer;

   --  Returns the external IP address of the default gateway (see Get_Gateway) as string. Returns an empty
   --  string on error.
   function Query_External_Address (Self : Godot.UPNP.UPNP) return Godot.GString;

   --  Adds a mapping to forward the external Port (between 1 and 65535, although recommended to use port 1024 or
   --  above) on the default gateway (see Get_Gateway) to the Port_Internal on the local machine for the given
   --  protocol Proto (either "TCP" or "UDP", with UDP being the default). If a port mapping for the given port
   --  and protocol combination already exists on that gateway device, this method tries to overwrite it. If that
   --  is not desired, you can retrieve the gateway manually with Get_Gateway and call Add_Port_Mapping on it, if
   --  any. Note that forwarding a well-known port (below 1024) with UPnP may fail depending on the device.
   --  Depending on the gateway device, if a mapping for that port already exists, it will either be updated or
   --  it will refuse this command due to that conflict, especially if the existing mapping for that port wasn't
   --  created via UPnP or points to a different network address (or device) than this one.
   --  If Port_Internal is 0 (the default), the same port number is used for both the external and the internal
   --  port (the Port value).
   --  The description (Desc) is shown in some routers management UIs and can be used to point out which
   --  application added the mapping.
   --  The mapping's lease Duration can be limited by specifying a duration in seconds. The default of 0 means no
   --  duration, i.e. a permanent lease and notably some devices only support these permanent leases. Note that
   --  whether permanent or not, this is only a request and the gateway may still decide at any point to remove
   --  the mapping (which usually happens on a reboot of the gateway, when its external IP address changes, or on
   --  some models when it detects a port mapping has become inactive, i.e. had no traffic for multiple minutes).
   --  If not 0 (permanent), the allowed range according to spec is between 120 (2 minutes) and 86400 seconds (24
   --  hours).
   --  See UPNPResult for possible return values.
   function Add_Port_Mapping
     (Self          : Godot.UPNP.UPNP;
      Port          : Integer;
      Port_Internal : Integer := 0;
      Desc          : Godot.GString := "";
      Proto         : Godot.GString := "UDP";
      Duration      : Integer := 0) return Integer;

   --  Deletes the port mapping for the given port and protocol combination on the default gateway (see
   --  Get_Gateway) if one exists. Port must be a valid port between 1 and 65535, Proto can be either "TCP" or
   --  "UDP". May be refused for mappings pointing to addresses other than this one, for well-known ports (below
   --  1024), or for mappings not added via UPnP. See UPNPResult for possible return values.
   function Delete_Port_Mapping
     (Self  : Godot.UPNP.UPNP;
      Port  : Integer;
      Proto : Godot.GString := "UDP") return Integer;

   --  Multicast interface to use for discovery. Uses the default multicast interface if empty.
   procedure Set_Discover_Multicast_If (Self : Godot.UPNP.UPNP; M_If : Godot.GString);

   --  Multicast interface to use for discovery. Uses the default multicast interface if empty.
   function Get_Discover_Multicast_If (Self : Godot.UPNP.UPNP) return Godot.GString;

   --  If 0, the local port to use for discovery is chosen automatically by the system. If 1, discovery will be
   --  done from the source port 1900 (same as destination port). Otherwise, the value will be used as the port.
   procedure Set_Discover_Local_Port (Self : Godot.UPNP.UPNP; Port : Integer);

   --  If 0, the local port to use for discovery is chosen automatically by the system. If 1, discovery will be
   --  done from the source port 1900 (same as destination port). Otherwise, the value will be used as the port.
   function Get_Discover_Local_Port (Self : Godot.UPNP.UPNP) return Integer;

   --  If true, IPv6 is used for UPNPDevice discovery.
   procedure Set_Discover_Ipv_6 (Self : Godot.UPNP.UPNP; Ipv_6 : Boolean);

   --  If true, IPv6 is used for UPNPDevice discovery.
   function Is_Discover_Ipv_6 (Self : Godot.UPNP.UPNP) return Boolean;

   --  Make Extended, an Ada type derived from UPNP, a new Godot class named Name. Give the procedures that
   --  override Godot's virtual methods (Ready => My_Ready'Access...); leave out the others. Instantiate at
   --  library level, and call Register when your library initializes at the Scene level (on the main thread).
   --  Runs_In_Editor: run the class's code in the editor too, as GDScript's @tool does.
   generic
      type Extended is new Godot.UPNP.UPNP with private;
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
        (Extended, Name, "UPNP", Runs_In_Editor, Notification, Is_Abstract, Is_Virtual, Icon, Image,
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

end Godot.UPNP;
