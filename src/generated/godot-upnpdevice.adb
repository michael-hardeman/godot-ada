--  GENERATED from extension_api.json by tools/generate.py. DO NOT EDIT.
--  Regenerate with: make generate

with Godot.Runtime;
with Interfaces;
with System;
with Ada.Unchecked_Deallocation;
with System.Address_To_Access_Conversions;
with Godot.Registry;

package body Godot.UPNPDevice is

   pragma Warnings (Off, "use clause for type*");
   use type Interfaces.Integer_64;
   use type Interfaces.Unsigned_8;
   pragma Warnings (On, "use clause for type*");

   function Make (Handle : System.Address; Counted : Boolean) return Godot.Wrapper'Class is
   begin
      return Result : Godot.UPNPDevice.UPNPDevice do
         Godot.Wrapper (Result).Handle := Handle;
         Godot.Wrapper (Result).Counted := Counted;
      end return;
   end Make;

   function Create return UPNPDevice'Class is
   begin
      return UPNPDevice'Class (Runtime.Construct_Object ("UPNPDevice", UPNPDevice'Tag, Counted => True));
   end Create;

   Is_Valid_Gateway_Bind : Runtime.Method_Cache;

   function Is_Valid_Gateway (Self : Godot.UPNPDevice.UPNPDevice) return Boolean is
      Result : aliased Interfaces.Unsigned_8 := 0;
   begin
      Runtime.Call (Is_Valid_Gateway_Bind, "UPNPDevice", "is_valid_gateway", 36873697, Godot.Handle (Self),
         Runtime.NO_ARGUMENTS, Result'Address);
      return Result /= 0;
   end Is_Valid_Gateway;

   Query_External_Address_Bind : Runtime.Method_Cache;

   function Query_External_Address (Self : Godot.UPNPDevice.UPNPDevice) return Godot.GString is
      Result : aliased Godot.GString;
   begin
      Runtime.Call (Query_External_Address_Bind, "UPNPDevice", "query_external_address", 201670096,
         Godot.Handle (Self), Runtime.NO_ARGUMENTS, Result.Value.Native'Address);
      return Result;
   end Query_External_Address;

   Add_Port_Mapping_Bind : Runtime.Method_Cache;

   function Add_Port_Mapping
     (Self          : Godot.UPNPDevice.UPNPDevice;
      Port          : Integer;
      Port_Internal : Integer := 0;
      Desc          : Godot.GString := +"";
      Proto         : Godot.GString := +"UDP";
      Duration      : Integer := 0) return Integer is
      Port_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Port);
      Port_Internal_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Port_Internal);
      Duration_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Duration);
      Result : aliased Interfaces.Integer_64 := 0;
   begin
      Runtime.Call (Add_Port_Mapping_Bind, "UPNPDevice", "add_port_mapping", 818314583, Godot.Handle (Self),
         [Port_Argument'Address, Port_Internal_Argument'Address, Desc.Value.Native'Address,
         Proto.Value.Native'Address, Duration_Argument'Address], Result'Address);
      return Integer (Result);
   end Add_Port_Mapping;

   Delete_Port_Mapping_Bind : Runtime.Method_Cache;

   function Delete_Port_Mapping
     (Self  : Godot.UPNPDevice.UPNPDevice;
      Port  : Integer;
      Proto : Godot.GString := +"UDP") return Integer is
      Port_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Port);
      Result : aliased Interfaces.Integer_64 := 0;
   begin
      Runtime.Call (Delete_Port_Mapping_Bind, "UPNPDevice", "delete_port_mapping", 3444187325, Godot.Handle (Self),
         [Port_Argument'Address, Proto.Value.Native'Address], Result'Address);
      return Integer (Result);
   end Delete_Port_Mapping;

   Set_Description_Url_Bind : Runtime.Method_Cache;

   procedure Set_Description_Url (Self : Godot.UPNPDevice.UPNPDevice; Url : Godot.GString) is
   begin
      Runtime.Call (Set_Description_Url_Bind, "UPNPDevice", "set_description_url", 83702148, Godot.Handle (Self),
         [Url.Value.Native'Address], System.Null_Address);
   end Set_Description_Url;

   Get_Description_Url_Bind : Runtime.Method_Cache;

   function Get_Description_Url (Self : Godot.UPNPDevice.UPNPDevice) return Godot.GString is
      Result : aliased Godot.GString;
   begin
      Runtime.Call (Get_Description_Url_Bind, "UPNPDevice", "get_description_url", 201670096, Godot.Handle (Self),
         Runtime.NO_ARGUMENTS, Result.Value.Native'Address);
      return Result;
   end Get_Description_Url;

   Set_Service_Type_Bind : Runtime.Method_Cache;

   procedure Set_Service_Type (Self : Godot.UPNPDevice.UPNPDevice; Type_Value : Godot.GString) is
   begin
      Runtime.Call (Set_Service_Type_Bind, "UPNPDevice", "set_service_type", 83702148, Godot.Handle (Self),
         [Type_Value.Value.Native'Address], System.Null_Address);
   end Set_Service_Type;

   Get_Service_Type_Bind : Runtime.Method_Cache;

   function Get_Service_Type (Self : Godot.UPNPDevice.UPNPDevice) return Godot.GString is
      Result : aliased Godot.GString;
   begin
      Runtime.Call (Get_Service_Type_Bind, "UPNPDevice", "get_service_type", 201670096, Godot.Handle (Self),
         Runtime.NO_ARGUMENTS, Result.Value.Native'Address);
      return Result;
   end Get_Service_Type;

   Set_Igd_Control_Url_Bind : Runtime.Method_Cache;

   procedure Set_Igd_Control_Url (Self : Godot.UPNPDevice.UPNPDevice; Url : Godot.GString) is
   begin
      Runtime.Call (Set_Igd_Control_Url_Bind, "UPNPDevice", "set_igd_control_url", 83702148, Godot.Handle (Self),
         [Url.Value.Native'Address], System.Null_Address);
   end Set_Igd_Control_Url;

   Get_Igd_Control_Url_Bind : Runtime.Method_Cache;

   function Get_Igd_Control_Url (Self : Godot.UPNPDevice.UPNPDevice) return Godot.GString is
      Result : aliased Godot.GString;
   begin
      Runtime.Call (Get_Igd_Control_Url_Bind, "UPNPDevice", "get_igd_control_url", 201670096, Godot.Handle (Self),
         Runtime.NO_ARGUMENTS, Result.Value.Native'Address);
      return Result;
   end Get_Igd_Control_Url;

   Set_Igd_Service_Type_Bind : Runtime.Method_Cache;

   procedure Set_Igd_Service_Type (Self : Godot.UPNPDevice.UPNPDevice; Type_Value : Godot.GString) is
   begin
      Runtime.Call (Set_Igd_Service_Type_Bind, "UPNPDevice", "set_igd_service_type", 83702148, Godot.Handle (Self),
         [Type_Value.Value.Native'Address], System.Null_Address);
   end Set_Igd_Service_Type;

   Get_Igd_Service_Type_Bind : Runtime.Method_Cache;

   function Get_Igd_Service_Type (Self : Godot.UPNPDevice.UPNPDevice) return Godot.GString is
      Result : aliased Godot.GString;
   begin
      Runtime.Call (Get_Igd_Service_Type_Bind, "UPNPDevice", "get_igd_service_type", 201670096, Godot.Handle (Self),
         Runtime.NO_ARGUMENTS, Result.Value.Native'Address);
      return Result;
   end Get_Igd_Service_Type;

   Set_Igd_Our_Addr_Bind : Runtime.Method_Cache;

   procedure Set_Igd_Our_Addr (Self : Godot.UPNPDevice.UPNPDevice; Addr : Godot.GString) is
   begin
      Runtime.Call (Set_Igd_Our_Addr_Bind, "UPNPDevice", "set_igd_our_addr", 83702148, Godot.Handle (Self),
         [Addr.Value.Native'Address], System.Null_Address);
   end Set_Igd_Our_Addr;

   Get_Igd_Our_Addr_Bind : Runtime.Method_Cache;

   function Get_Igd_Our_Addr (Self : Godot.UPNPDevice.UPNPDevice) return Godot.GString is
      Result : aliased Godot.GString;
   begin
      Runtime.Call (Get_Igd_Our_Addr_Bind, "UPNPDevice", "get_igd_our_addr", 201670096, Godot.Handle (Self),
         Runtime.NO_ARGUMENTS, Result.Value.Native'Address);
      return Result;
   end Get_Igd_Our_Addr;

   Set_Igd_Status_Bind : Runtime.Method_Cache;

   procedure Set_Igd_Status (Self : Godot.UPNPDevice.UPNPDevice; Status : Godot.UPNPDevice.IGDStatus) is
      Status_Argument : aliased constant Interfaces.Integer_64 := Godot.UPNPDevice.IGDStatus'Enum_Rep (Status);
   begin
      Runtime.Call (Set_Igd_Status_Bind, "UPNPDevice", "set_igd_status", 519504122, Godot.Handle (Self),
         [Status_Argument'Address], System.Null_Address);
   end Set_Igd_Status;

   Get_Igd_Status_Bind : Runtime.Method_Cache;

   function Get_Igd_Status (Self : Godot.UPNPDevice.UPNPDevice) return Godot.UPNPDevice.IGDStatus is
      Result : aliased Interfaces.Integer_64 := 0;
   begin
      Runtime.Call (Get_Igd_Status_Bind, "UPNPDevice", "get_igd_status", 180887011, Godot.Handle (Self),
         Runtime.NO_ARGUMENTS, Result'Address);
      return Godot.UPNPDevice.IGDStatus'Enum_Val (Result);
   end Get_Igd_Status;

   package body Extension is

      package Conversions is new System.Address_To_Access_Conversions (Extended);
      procedure Deallocate is new Ada.Unchecked_Deallocation (Extended, Conversions.Object_Pointer);

      Class : Registry.Class_Access;

      function New_Instance (Object : System.Address) return System.Address is
         Instance : constant Conversions.Object_Pointer := new Extended;
      begin
         Godot.Wrapper (Instance.all).Handle := Object;
         return Conversions.To_Address (Instance);
      end New_Instance;

      procedure Free_Instance (Instance : System.Address) is
         Pointer : Conversions.Object_Pointer := Conversions.To_Pointer (Instance);
      begin
         Godot.Wrapper (Pointer.all).Handle := System.Null_Address;
         Deallocate (Pointer);
      end Free_Instance;


      procedure Register is
      begin
         Class := Registry.New_Class (Name, "UPNPDevice", New_Instance'Unrestricted_Access,
           Free_Instance'Unrestricted_Access, Runs_In_Editor);
         Registry.Register (Class);
      end Register;

      function Get (Item : Godot.Wrapper'Class) return access Extended is
        (Conversions.To_Pointer (Registry.Instance_Of (Godot.Handle (Item), Class)));

   end Extension;

   procedure Register is
   begin
      Runtime.Register_Class ("UPNPDevice", Godot.UPNPDevice.UPNPDevice'Tag, Make'Access);
   end Register;

begin
   Register;
end Godot.UPNPDevice;
