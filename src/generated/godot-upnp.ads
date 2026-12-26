--  GENERATED from extension_api.json by tools/generate.py. DO NOT EDIT.
--  Regenerate with: make generate

with Godot.RefCounted;
limited with Godot.UPNPDevice;

package Godot.UPNP is

   type UPNP is new Godot.RefCounted.RefCounted with null record;

   type UPNPResult is
     (UPNP_RESULT_SUCCESS,
      UPNP_RESULT_NOT_AUTHORIZED,
      UPNP_RESULT_PORT_MAPPING_NOT_FOUND,
      UPNP_RESULT_INCONSISTENT_PARAMETERS,
      UPNP_RESULT_NO_SUCH_ENTRY_IN_ARRAY,
      UPNP_RESULT_ACTION_FAILED,
      UPNP_RESULT_SRC_IP_WILDCARD_NOT_PERMITTED,
      UPNP_RESULT_EXT_PORT_WILDCARD_NOT_PERMITTED,
      UPNP_RESULT_INT_PORT_WILDCARD_NOT_PERMITTED,
      UPNP_RESULT_REMOTE_HOST_MUST_BE_WILDCARD,
      UPNP_RESULT_EXT_PORT_MUST_BE_WILDCARD,
      UPNP_RESULT_NO_PORT_MAPS_AVAILABLE,
      UPNP_RESULT_CONFLICT_WITH_OTHER_MECHANISM,
      UPNP_RESULT_CONFLICT_WITH_OTHER_MAPPING,
      UPNP_RESULT_SAME_PORT_VALUES_REQUIRED,
      UPNP_RESULT_ONLY_PERMANENT_LEASE_SUPPORTED,
      UPNP_RESULT_INVALID_GATEWAY,
      UPNP_RESULT_INVALID_PORT,
      UPNP_RESULT_INVALID_PROTOCOL,
      UPNP_RESULT_INVALID_DURATION,
      UPNP_RESULT_INVALID_ARGS,
      UPNP_RESULT_INVALID_RESPONSE,
      UPNP_RESULT_INVALID_PARAM,
      UPNP_RESULT_HTTP_ERROR,
      UPNP_RESULT_SOCKET_ERROR,
      UPNP_RESULT_MEM_ALLOC_ERROR,
      UPNP_RESULT_NO_GATEWAY,
      UPNP_RESULT_NO_DEVICES,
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

   function Get_Device_Count (Self : Godot.UPNP.UPNP) return Integer;

   function Get_Device (Self : Godot.UPNP.UPNP; Index : Integer) return Godot.UPNPDevice.UPNPDevice'Class;

   procedure Add_Device (Self : Godot.UPNP.UPNP; Device : Godot.UPNPDevice.UPNPDevice'Class);

   procedure Set_Device
     (Self   : Godot.UPNP.UPNP;
      Index  : Integer;
      Device : Godot.UPNPDevice.UPNPDevice'Class);

   procedure Remove_Device (Self : Godot.UPNP.UPNP; Index : Integer);

   procedure Clear_Devices (Self : Godot.UPNP.UPNP);

   function Get_Gateway (Self : Godot.UPNP.UPNP) return Godot.UPNPDevice.UPNPDevice'Class;

   function Discover
     (Self          : Godot.UPNP.UPNP;
      Timeout       : Integer := 2000;
      Ttl           : Integer := 2;
      Device_Filter : Godot.GString := +"InternetGatewayDevice") return Integer;

   function Query_External_Address (Self : Godot.UPNP.UPNP) return Godot.GString;

   function Add_Port_Mapping
     (Self          : Godot.UPNP.UPNP;
      Port          : Integer;
      Port_Internal : Integer := 0;
      Desc          : Godot.GString := +"";
      Proto         : Godot.GString := +"UDP";
      Duration      : Integer := 0) return Integer;

   function Delete_Port_Mapping
     (Self  : Godot.UPNP.UPNP;
      Port  : Integer;
      Proto : Godot.GString := +"UDP") return Integer;

   procedure Set_Discover_Multicast_If (Self : Godot.UPNP.UPNP; M_If : Godot.GString);

   function Get_Discover_Multicast_If (Self : Godot.UPNP.UPNP) return Godot.GString;

   procedure Set_Discover_Local_Port (Self : Godot.UPNP.UPNP; Port : Integer);

   function Get_Discover_Local_Port (Self : Godot.UPNP.UPNP) return Integer;

   procedure Set_Discover_Ipv_6 (Self : Godot.UPNP.UPNP; Ipv_6 : Boolean);

   function Is_Discover_Ipv_6 (Self : Godot.UPNP.UPNP) return Boolean;

   --  Make Extended, an Ada type derived from UPNP, a new Godot class named Name. Give the procedures that
   --  override Godot's virtual methods (Ready => My_Ready'Access...); leave out the others. Instantiate at
   --  library level, and call Register when your library initializes at the Scene level.
   --  Runs_In_Editor: run the class's code in the editor too, as GDScript's @tool does.
   generic
      type Extended is new Godot.UPNP.UPNP with private;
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

end Godot.UPNP;
