--  GENERATED from extension_api.json by tools/generate.py. DO NOT EDIT.
--  Regenerate with: make generate

with Godot.Runtime;
with Interfaces;
with System;
with Ada.Unchecked_Deallocation;
with System.Address_To_Access_Conversions;
with Godot.Registry;

package body Godot.IP is

   pragma Warnings (Off, "use clause for type*");
   use type Interfaces.Integer_64;
   use type Interfaces.Unsigned_8;
   pragma Warnings (On, "use clause for type*");

   function Make (Handle : System.Address; Counted : Boolean) return Godot.Wrapper'Class is
   begin
      return Result : Godot.IP.IP do
         Godot.Wrapper (Result).Handle := Handle;
         Godot.Wrapper (Result).Counted := Counted;
      end return;
   end Make;

   Singleton_Object : Runtime.Singleton_Cache;

   function Singleton return IP is
   begin
      return IP (Runtime.Wrap (Runtime.Singleton (Singleton_Object, "IP"), IP'Tag, Counted => False, Owned => False));
   end Singleton;

   Resolve_Hostname_Bind : Runtime.Method_Cache;

   function Resolve_Hostname
     (Self    : Godot.IP.IP;
      Host    : Godot.GString;
      Ip_Type : Godot.IP.Type_Kind := Godot.IP.TYPE_ANY) return Godot.GString is
      Ip_Type_Argument : aliased constant Interfaces.Integer_64 := Godot.IP.Type_Kind'Enum_Rep (Ip_Type);
      Result : aliased Godot.GString;
   begin
      Runtime.Call (Resolve_Hostname_Bind, "IP", "resolve_hostname", 4283295457, Godot.Handle (Self),
         [Host.Value.Native'Address, Ip_Type_Argument'Address], Result.Value.Native'Address);
      return Result;
   end Resolve_Hostname;

   Resolve_Hostname_Addresses_Bind : Runtime.Method_Cache;

   function Resolve_Hostname_Addresses
     (Self    : Godot.IP.IP;
      Host    : Godot.GString;
      Ip_Type : Godot.IP.Type_Kind := Godot.IP.TYPE_ANY) return Godot.PackedStringArray is
      Ip_Type_Argument : aliased constant Interfaces.Integer_64 := Godot.IP.Type_Kind'Enum_Rep (Ip_Type);
      Result : aliased Godot.PackedStringArray;
   begin
      Runtime.Call (Resolve_Hostname_Addresses_Bind, "IP", "resolve_hostname_addresses", 773767525,
         Godot.Handle (Self), [Host.Value.Native'Address, Ip_Type_Argument'Address], Result.Value.Native'Address);
      return Result;
   end Resolve_Hostname_Addresses;

   Resolve_Hostname_Queue_Item_Bind : Runtime.Method_Cache;

   function Resolve_Hostname_Queue_Item
     (Self    : Godot.IP.IP;
      Host    : Godot.GString;
      Ip_Type : Godot.IP.Type_Kind := Godot.IP.TYPE_ANY) return Integer is
      Ip_Type_Argument : aliased constant Interfaces.Integer_64 := Godot.IP.Type_Kind'Enum_Rep (Ip_Type);
      Result : aliased Interfaces.Integer_64 := 0;
   begin
      Runtime.Call (Resolve_Hostname_Queue_Item_Bind, "IP", "resolve_hostname_queue_item", 1749894742,
         Godot.Handle (Self), [Host.Value.Native'Address, Ip_Type_Argument'Address], Result'Address);
      return Integer (Result);
   end Resolve_Hostname_Queue_Item;

   Get_Resolve_Item_Status_Bind : Runtime.Method_Cache;

   function Get_Resolve_Item_Status (Self : Godot.IP.IP; Id : Integer) return Godot.IP.ResolverStatus is
      Id_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Id);
      Result : aliased Interfaces.Integer_64 := 0;
   begin
      Runtime.Call (Get_Resolve_Item_Status_Bind, "IP", "get_resolve_item_status", 3812250196, Godot.Handle (Self),
         [Id_Argument'Address], Result'Address);
      return Godot.IP.ResolverStatus'Enum_Val (Result);
   end Get_Resolve_Item_Status;

   Get_Resolve_Item_Address_Bind : Runtime.Method_Cache;

   function Get_Resolve_Item_Address (Self : Godot.IP.IP; Id : Integer) return Godot.GString is
      Id_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Id);
      Result : aliased Godot.GString;
   begin
      Runtime.Call (Get_Resolve_Item_Address_Bind, "IP", "get_resolve_item_address", 844755477, Godot.Handle (Self),
         [Id_Argument'Address], Result.Value.Native'Address);
      return Result;
   end Get_Resolve_Item_Address;

   Get_Resolve_Item_Addresses_Bind : Runtime.Method_Cache;

   function Get_Resolve_Item_Addresses (Self : Godot.IP.IP; Id : Integer) return Godot.GArray is
      Id_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Id);
      Result : aliased Godot.GArray;
   begin
      Runtime.Call (Get_Resolve_Item_Addresses_Bind, "IP", "get_resolve_item_addresses", 663333327,
         Godot.Handle (Self), [Id_Argument'Address], Result.Value.Native'Address);
      return Result;
   end Get_Resolve_Item_Addresses;

   Erase_Resolve_Item_Bind : Runtime.Method_Cache;

   procedure Erase_Resolve_Item (Self : Godot.IP.IP; Id : Integer) is
      Id_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Id);
   begin
      Runtime.Call (Erase_Resolve_Item_Bind, "IP", "erase_resolve_item", 1286410249, Godot.Handle (Self),
         [Id_Argument'Address], System.Null_Address);
   end Erase_Resolve_Item;

   Get_Local_Addresses_Bind : Runtime.Method_Cache;

   function Get_Local_Addresses (Self : Godot.IP.IP) return Godot.PackedStringArray is
      Result : aliased Godot.PackedStringArray;
   begin
      Runtime.Call (Get_Local_Addresses_Bind, "IP", "get_local_addresses", 1139954409, Godot.Handle (Self),
         Runtime.NO_ARGUMENTS, Result.Value.Native'Address);
      return Result;
   end Get_Local_Addresses;

   Get_Local_Interfaces_Bind : Runtime.Method_Cache;

   function Get_Local_Interfaces (Self : Godot.IP.IP) return Godot.GArray is
      Result : aliased Godot.GArray;
   begin
      Runtime.Call (Get_Local_Interfaces_Bind, "IP", "get_local_interfaces", 3995934104, Godot.Handle (Self),
         Runtime.NO_ARGUMENTS, Result.Value.Native'Address);
      return Result;
   end Get_Local_Interfaces;

   Clear_Cache_Bind : Runtime.Method_Cache;

   procedure Clear_Cache (Self : Godot.IP.IP; Hostname : Godot.GString := +"") is
   begin
      Runtime.Call (Clear_Cache_Bind, "IP", "clear_cache", 3005725572, Godot.Handle (Self),
         [Hostname.Value.Native'Address], System.Null_Address);
   end Clear_Cache;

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
         Class := Registry.New_Class (Name, "IP", New_Instance'Unrestricted_Access, Free_Instance'Unrestricted_Access,
           Runs_In_Editor);
         Registry.Register (Class);
      end Register;

      function Get (Item : Godot.Wrapper'Class) return access Extended is
        (Conversions.To_Pointer (Registry.Instance_Of (Godot.Handle (Item), Class)));

   end Extension;

   procedure Register is
   begin
      Runtime.Register_Class ("IP", Godot.IP.IP'Tag, Make'Access);
   end Register;

begin
   Register;
end Godot.IP;
