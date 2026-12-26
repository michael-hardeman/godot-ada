--  GENERATED from extension_api.json by tools/generate.py. DO NOT EDIT.
--  Regenerate with: make generate

with Godot.Runtime;
with Godot.UPNPDevice;
with Interfaces;
with System;

package body Godot.UPNP is

   pragma Warnings (Off, "use clause for type*");
   use type Interfaces.Integer_64;
   use type Interfaces.Unsigned_8;
   pragma Warnings (On, "use clause for type*");

   function Make (Handle : System.Address; Counted : Boolean) return Godot.Wrapper'Class is
   begin
      return Result : Godot.UPNP.UPNP do
         Godot.Wrapper (Result).Handle := Handle;
         Godot.Wrapper (Result).Counted := Counted;
      end return;
   end Make;

   function Create return UPNP'Class is
   begin
      return UPNP'Class (Runtime.Construct_Object ("UPNP", UPNP'Tag));
   end Create;

   Get_Device_Count_Bind : Runtime.Method_Cache;

   function Get_Device_Count (Self : Godot.UPNP.UPNP) return Integer is
      Result : aliased Interfaces.Integer_64 := 0;
   begin
      Runtime.Call (Get_Device_Count_Bind, "UPNP", "get_device_count", 3905245786,
         Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, Result'Address);
      return Integer (Result);
   end Get_Device_Count;

   Get_Device_Bind : Runtime.Method_Cache;

   function Get_Device (Self : Godot.UPNP.UPNP; Index : Integer) return Godot.UPNPDevice.UPNPDevice'Class is
      Index_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Index);
      Result : aliased System.Address := System.Null_Address;
   begin
      Runtime.Call (Get_Device_Bind, "UPNP", "get_device", 2193290270, Runtime.Not_Null (Godot.Handle (Self)),
         [Index_Argument'Address], Result'Address);
      return Godot.UPNPDevice.UPNPDevice'Class (Runtime.Wrap (Result, Godot.UPNPDevice.UPNPDevice'Tag, Owned => True));
   end Get_Device;

   Add_Device_Bind : Runtime.Method_Cache;

   procedure Add_Device (Self : Godot.UPNP.UPNP; Device : Godot.UPNPDevice.UPNPDevice'Class) is
      Device_Argument : aliased constant System.Address := Godot.Handle (Device);
   begin
      Runtime.Call (Add_Device_Bind, "UPNP", "add_device", 986715920, Runtime.Not_Null (Godot.Handle (Self)),
         [Device_Argument'Address], System.Null_Address);
   end Add_Device;

   Set_Device_Bind : Runtime.Method_Cache;

   procedure Set_Device
     (Self   : Godot.UPNP.UPNP;
      Index  : Integer;
      Device : Godot.UPNPDevice.UPNPDevice'Class) is
      Index_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Index);
      Device_Argument : aliased constant System.Address := Godot.Handle (Device);
   begin
      Runtime.Call (Set_Device_Bind, "UPNP", "set_device", 3015133723, Runtime.Not_Null (Godot.Handle (Self)),
         [Index_Argument'Address, Device_Argument'Address], System.Null_Address);
   end Set_Device;

   Remove_Device_Bind : Runtime.Method_Cache;

   procedure Remove_Device (Self : Godot.UPNP.UPNP; Index : Integer) is
      Index_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Index);
   begin
      Runtime.Call (Remove_Device_Bind, "UPNP", "remove_device", 1286410249, Runtime.Not_Null (Godot.Handle (Self)),
         [Index_Argument'Address], System.Null_Address);
   end Remove_Device;

   Clear_Devices_Bind : Runtime.Method_Cache;

   procedure Clear_Devices (Self : Godot.UPNP.UPNP) is
   begin
      Runtime.Call (Clear_Devices_Bind, "UPNP", "clear_devices", 3218959716, Runtime.Not_Null (Godot.Handle (Self)),
         Runtime.NO_ARGUMENTS, System.Null_Address);
   end Clear_Devices;

   Get_Gateway_Bind : Runtime.Method_Cache;

   function Get_Gateway (Self : Godot.UPNP.UPNP) return Godot.UPNPDevice.UPNPDevice'Class is
      Result : aliased System.Address := System.Null_Address;
   begin
      Runtime.Call (Get_Gateway_Bind, "UPNP", "get_gateway", 2276800779, Runtime.Not_Null (Godot.Handle (Self)),
         Runtime.NO_ARGUMENTS, Result'Address);
      return Godot.UPNPDevice.UPNPDevice'Class (Runtime.Wrap (Result, Godot.UPNPDevice.UPNPDevice'Tag, Owned => True));
   end Get_Gateway;

   Discover_Bind : Runtime.Method_Cache;

   function Discover
     (Self          : Godot.UPNP.UPNP;
      Timeout       : Integer := 2000;
      Ttl           : Integer := 2;
      Device_Filter : Godot.GString := "InternetGatewayDevice") return Integer is
      Timeout_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Timeout);
      Ttl_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Ttl);
      Result : aliased Interfaces.Integer_64 := 0;
   begin
      Runtime.Call (Discover_Bind, "UPNP", "discover", 1575334765, Runtime.Not_Null (Godot.Handle (Self)),
         [Timeout_Argument'Address, Ttl_Argument'Address, Device_Filter.Value.Native'Address], Result'Address);
      return Integer (Result);
   end Discover;

   Query_External_Address_Bind : Runtime.Method_Cache;

   function Query_External_Address (Self : Godot.UPNP.UPNP) return Godot.GString is
      Result : aliased Godot.GString;
   begin
      Runtime.Call (Query_External_Address_Bind, "UPNP", "query_external_address", 201670096,
         Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, Result.Value.Native'Address);
      return Result;
   end Query_External_Address;

   Add_Port_Mapping_Bind : Runtime.Method_Cache;

   function Add_Port_Mapping
     (Self          : Godot.UPNP.UPNP;
      Port          : Integer;
      Port_Internal : Integer := 0;
      Desc          : Godot.GString := "";
      Proto         : Godot.GString := "UDP";
      Duration      : Integer := 0) return Integer is
      Port_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Port);
      Port_Internal_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Port_Internal);
      Duration_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Duration);
      Result : aliased Interfaces.Integer_64 := 0;
   begin
      Runtime.Call (Add_Port_Mapping_Bind, "UPNP", "add_port_mapping", 818314583,
         Runtime.Not_Null (Godot.Handle (Self)), [Port_Argument'Address, Port_Internal_Argument'Address,
         Desc.Value.Native'Address, Proto.Value.Native'Address, Duration_Argument'Address], Result'Address);
      return Integer (Result);
   end Add_Port_Mapping;

   Delete_Port_Mapping_Bind : Runtime.Method_Cache;

   function Delete_Port_Mapping
     (Self  : Godot.UPNP.UPNP;
      Port  : Integer;
      Proto : Godot.GString := "UDP") return Integer is
      Port_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Port);
      Result : aliased Interfaces.Integer_64 := 0;
   begin
      Runtime.Call (Delete_Port_Mapping_Bind, "UPNP", "delete_port_mapping", 3444187325,
         Runtime.Not_Null (Godot.Handle (Self)), [Port_Argument'Address, Proto.Value.Native'Address], Result'Address);
      return Integer (Result);
   end Delete_Port_Mapping;

   Set_Discover_Multicast_If_Bind : Runtime.Method_Cache;

   procedure Set_Discover_Multicast_If (Self : Godot.UPNP.UPNP; M_If : Godot.GString) is
   begin
      Runtime.Call (Set_Discover_Multicast_If_Bind, "UPNP", "set_discover_multicast_if", 83702148,
         Runtime.Not_Null (Godot.Handle (Self)), [M_If.Value.Native'Address], System.Null_Address);
   end Set_Discover_Multicast_If;

   Get_Discover_Multicast_If_Bind : Runtime.Method_Cache;

   function Get_Discover_Multicast_If (Self : Godot.UPNP.UPNP) return Godot.GString is
      Result : aliased Godot.GString;
   begin
      Runtime.Call (Get_Discover_Multicast_If_Bind, "UPNP", "get_discover_multicast_if", 201670096,
         Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, Result.Value.Native'Address);
      return Result;
   end Get_Discover_Multicast_If;

   Set_Discover_Local_Port_Bind : Runtime.Method_Cache;

   procedure Set_Discover_Local_Port (Self : Godot.UPNP.UPNP; Port : Integer) is
      Port_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Port);
   begin
      Runtime.Call (Set_Discover_Local_Port_Bind, "UPNP", "set_discover_local_port", 1286410249,
         Runtime.Not_Null (Godot.Handle (Self)), [Port_Argument'Address], System.Null_Address);
   end Set_Discover_Local_Port;

   Get_Discover_Local_Port_Bind : Runtime.Method_Cache;

   function Get_Discover_Local_Port (Self : Godot.UPNP.UPNP) return Integer is
      Result : aliased Interfaces.Integer_64 := 0;
   begin
      Runtime.Call (Get_Discover_Local_Port_Bind, "UPNP", "get_discover_local_port", 3905245786,
         Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, Result'Address);
      return Integer (Result);
   end Get_Discover_Local_Port;

   Set_Discover_Ipv_6_Bind : Runtime.Method_Cache;

   procedure Set_Discover_Ipv_6 (Self : Godot.UPNP.UPNP; Ipv_6 : Boolean) is
      Ipv_6_Argument : aliased constant Interfaces.Unsigned_8 := Boolean'Pos (Ipv_6);
   begin
      Runtime.Call (Set_Discover_Ipv_6_Bind, "UPNP", "set_discover_ipv6", 2586408642,
         Runtime.Not_Null (Godot.Handle (Self)), [Ipv_6_Argument'Address], System.Null_Address);
   end Set_Discover_Ipv_6;

   Is_Discover_Ipv_6_Bind : Runtime.Method_Cache;

   function Is_Discover_Ipv_6 (Self : Godot.UPNP.UPNP) return Boolean is
      Result : aliased Interfaces.Unsigned_8 := 0;
   begin
      Runtime.Call (Is_Discover_Ipv_6_Bind, "UPNP", "is_discover_ipv6", 36873697,
         Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, Result'Address);
      return Result /= 0;
   end Is_Discover_Ipv_6;

   package body Extension is


      procedure Register is
      begin
         Shared.Start_Class;
         Shared.Finish_Class;
      end Register;

   end Extension;

   procedure Register is
   begin
      Runtime.Register_Class ("UPNP", Godot.UPNP.UPNP'Tag, Make'Access, Counted => True);
   end Register;

begin
   Register;
end Godot.UPNP;
