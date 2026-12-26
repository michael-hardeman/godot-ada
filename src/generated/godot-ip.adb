--  GENERATED from extension_api.json by tools/generate.py. DO NOT EDIT.
--  Regenerate with: make generate

with Godot.Runtime;
with Interfaces;
with System;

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
      return IP (Runtime.Wrap (Runtime.Singleton (Singleton_Object, "IP"), IP'Tag, Owned => False));
   end Singleton;

   Resolve_Hostname_Bind : Runtime.Method_Cache;

   function Resolve_Hostname
     (Self    : Godot.IP.IP;
      Host    : Godot.GString;
      Ip_Type : Godot.IP.Type_Kind := Godot.IP.TYPE_ANY) return Godot.GString is
      Ip_Type_Argument : aliased constant Interfaces.Integer_64 := Godot.IP.Type_Kind'Enum_Rep (Ip_Type);
      Result : aliased Godot.GString;
   begin
      Runtime.Call (Resolve_Hostname_Bind, "IP", "resolve_hostname", 4283295457,
         Runtime.Not_Null (Godot.Handle (Self)), [Host.Value.Native'Address, Ip_Type_Argument'Address],
         Result.Value.Native'Address);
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
         Runtime.Not_Null (Godot.Handle (Self)), [Host.Value.Native'Address, Ip_Type_Argument'Address],
         Result.Value.Native'Address);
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
         Runtime.Not_Null (Godot.Handle (Self)), [Host.Value.Native'Address, Ip_Type_Argument'Address], Result'Address);
      return Integer (Result);
   end Resolve_Hostname_Queue_Item;

   Get_Resolve_Item_Status_Bind : Runtime.Method_Cache;

   function Get_Resolve_Item_Status (Self : Godot.IP.IP; Id : Integer) return Godot.IP.ResolverStatus is
      Id_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Id);
      Result : aliased Interfaces.Integer_64 := 0;
   begin
      Runtime.Call (Get_Resolve_Item_Status_Bind, "IP", "get_resolve_item_status", 3812250196,
         Runtime.Not_Null (Godot.Handle (Self)), [Id_Argument'Address], Result'Address);
      return Godot.IP.ResolverStatus'Enum_Val (Result);
   end Get_Resolve_Item_Status;

   Get_Resolve_Item_Address_Bind : Runtime.Method_Cache;

   function Get_Resolve_Item_Address (Self : Godot.IP.IP; Id : Integer) return Godot.GString is
      Id_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Id);
      Result : aliased Godot.GString;
   begin
      Runtime.Call (Get_Resolve_Item_Address_Bind, "IP", "get_resolve_item_address", 844755477,
         Runtime.Not_Null (Godot.Handle (Self)), [Id_Argument'Address], Result.Value.Native'Address);
      return Result;
   end Get_Resolve_Item_Address;

   Get_Resolve_Item_Addresses_Bind : Runtime.Method_Cache;

   function Get_Resolve_Item_Addresses (Self : Godot.IP.IP; Id : Integer) return Godot.GArray is
      Id_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Id);
      Result : aliased Godot.GArray;
   begin
      Runtime.Call (Get_Resolve_Item_Addresses_Bind, "IP", "get_resolve_item_addresses", 663333327,
         Runtime.Not_Null (Godot.Handle (Self)), [Id_Argument'Address], Result.Value.Native'Address);
      return Result;
   end Get_Resolve_Item_Addresses;

   Erase_Resolve_Item_Bind : Runtime.Method_Cache;

   procedure Erase_Resolve_Item (Self : Godot.IP.IP; Id : Integer) is
      Id_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Id);
   begin
      Runtime.Call (Erase_Resolve_Item_Bind, "IP", "erase_resolve_item", 1286410249,
         Runtime.Not_Null (Godot.Handle (Self)), [Id_Argument'Address], System.Null_Address);
   end Erase_Resolve_Item;

   Get_Local_Addresses_Bind : Runtime.Method_Cache;

   function Get_Local_Addresses (Self : Godot.IP.IP) return Godot.PackedStringArray is
      Result : aliased Godot.PackedStringArray;
   begin
      Runtime.Call (Get_Local_Addresses_Bind, "IP", "get_local_addresses", 1139954409,
         Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, Result.Value.Native'Address);
      return Result;
   end Get_Local_Addresses;

   Get_Local_Interfaces_Bind : Runtime.Method_Cache;

   function Get_Local_Interfaces (Self : Godot.IP.IP) return Godot.GArray is
      Result : aliased Godot.GArray;
   begin
      Runtime.Call (Get_Local_Interfaces_Bind, "IP", "get_local_interfaces", 3995934104,
         Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, Result.Value.Native'Address);
      return Result;
   end Get_Local_Interfaces;

   Clear_Cache_Bind : Runtime.Method_Cache;

   procedure Clear_Cache (Self : Godot.IP.IP; Hostname : Godot.GString := "") is
   begin
      Runtime.Call (Clear_Cache_Bind, "IP", "clear_cache", 3005725572, Runtime.Not_Null (Godot.Handle (Self)),
         [Hostname.Value.Native'Address], System.Null_Address);
   end Clear_Cache;

   function Resolve_Hostname
     (Host    : Godot.GString;
      Ip_Type : Godot.IP.Type_Kind := Godot.IP.TYPE_ANY) return Godot.GString is
   begin
      return Resolve_Hostname (Singleton, Host => Host, Ip_Type => Ip_Type);
   end Resolve_Hostname;

   function Resolve_Hostname_Addresses
     (Host    : Godot.GString;
      Ip_Type : Godot.IP.Type_Kind := Godot.IP.TYPE_ANY) return Godot.PackedStringArray is
   begin
      return Resolve_Hostname_Addresses (Singleton, Host => Host, Ip_Type => Ip_Type);
   end Resolve_Hostname_Addresses;

   function Resolve_Hostname_Queue_Item
     (Host    : Godot.GString;
      Ip_Type : Godot.IP.Type_Kind := Godot.IP.TYPE_ANY) return Integer is
   begin
      return Resolve_Hostname_Queue_Item (Singleton, Host => Host, Ip_Type => Ip_Type);
   end Resolve_Hostname_Queue_Item;

   function Get_Resolve_Item_Status (Id : Integer) return Godot.IP.ResolverStatus is
   begin
      return Get_Resolve_Item_Status (Singleton, Id => Id);
   end Get_Resolve_Item_Status;

   function Get_Resolve_Item_Address (Id : Integer) return Godot.GString is
   begin
      return Get_Resolve_Item_Address (Singleton, Id => Id);
   end Get_Resolve_Item_Address;

   function Get_Resolve_Item_Addresses (Id : Integer) return Godot.GArray is
   begin
      return Get_Resolve_Item_Addresses (Singleton, Id => Id);
   end Get_Resolve_Item_Addresses;

   procedure Erase_Resolve_Item (Id : Integer) is
   begin
      Erase_Resolve_Item (Singleton, Id => Id);
   end Erase_Resolve_Item;

   function Get_Local_Addresses return Godot.PackedStringArray is
   begin
      return Get_Local_Addresses (Singleton);
   end Get_Local_Addresses;

   function Get_Local_Interfaces return Godot.GArray is
   begin
      return Get_Local_Interfaces (Singleton);
   end Get_Local_Interfaces;

   procedure Clear_Cache (Hostname : Godot.GString := "") is
   begin
      Clear_Cache (Singleton, Hostname => Hostname);
   end Clear_Cache;

   package body Extension is


      procedure Register is
      begin
         Shared.Start_Class;
         Shared.Finish_Class;
      end Register;

   end Extension;

   procedure Register is
   begin
      Runtime.Register_Class ("IP", Godot.IP.IP'Tag, Make'Access, Counted => False);
   end Register;

begin
   Register;
end Godot.IP;
