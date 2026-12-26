--  GENERATED from extension_api.json by tools/generate.py. DO NOT EDIT.
--  Regenerate with: make generate

with Godot.CryptoKey;
with Godot.Runtime;
with Godot.X509Certificate;
with Interfaces;
with System;
with Ada.Unchecked_Deallocation;
with System.Address_To_Access_Conversions;
with Godot.Registry;

package body Godot.TLSOptions is

   pragma Warnings (Off, "use clause for type*");
   use type Interfaces.Integer_64;
   use type Interfaces.Unsigned_8;
   pragma Warnings (On, "use clause for type*");

   function Make (Handle : System.Address; Counted : Boolean) return Godot.Wrapper'Class is
   begin
      return Result : Godot.TLSOptions.TLSOptions do
         Godot.Wrapper (Result).Handle := Handle;
         Godot.Wrapper (Result).Counted := Counted;
      end return;
   end Make;

   Client_Bind : Runtime.Method_Cache;

   function Client
     (Trusted_Chain        : Godot.X509Certificate.X509Certificate'Class;
      Common_Name_Override : Godot.GString := +"") return Godot.TLSOptions.TLSOptions'Class is
      Trusted_Chain_Argument : aliased constant System.Address := Godot.Handle (Trusted_Chain);
      Result : aliased System.Address := System.Null_Address;
   begin
      Runtime.Call (Client_Bind, "TLSOptions", "client", 3565000357, System.Null_Address,
         [Trusted_Chain_Argument'Address, Common_Name_Override.Value.Native'Address], Result'Address);
      return Godot.TLSOptions.TLSOptions'Class (Runtime.Wrap (Result, Godot.TLSOptions.TLSOptions'Tag,
         Counted => True, Owned => True));
   end Client;

   Client_Unsafe_Bind : Runtime.Method_Cache;

   function Client_Unsafe
     (Trusted_Chain : Godot.X509Certificate.X509Certificate'Class) return Godot.TLSOptions.TLSOptions'Class is
      Trusted_Chain_Argument : aliased constant System.Address := Godot.Handle (Trusted_Chain);
      Result : aliased System.Address := System.Null_Address;
   begin
      Runtime.Call (Client_Unsafe_Bind, "TLSOptions", "client_unsafe", 2090251749, System.Null_Address,
         [Trusted_Chain_Argument'Address], Result'Address);
      return Godot.TLSOptions.TLSOptions'Class (Runtime.Wrap (Result, Godot.TLSOptions.TLSOptions'Tag,
         Counted => True, Owned => True));
   end Client_Unsafe;

   Server_Bind : Runtime.Method_Cache;

   function Server
     (Key         : Godot.CryptoKey.CryptoKey'Class;
      Certificate : Godot.X509Certificate.X509Certificate'Class) return Godot.TLSOptions.TLSOptions'Class is
      Key_Argument : aliased constant System.Address := Godot.Handle (Key);
      Certificate_Argument : aliased constant System.Address := Godot.Handle (Certificate);
      Result : aliased System.Address := System.Null_Address;
   begin
      Runtime.Call (Server_Bind, "TLSOptions", "server", 36969539, System.Null_Address, [Key_Argument'Address,
         Certificate_Argument'Address], Result'Address);
      return Godot.TLSOptions.TLSOptions'Class (Runtime.Wrap (Result, Godot.TLSOptions.TLSOptions'Tag,
         Counted => True, Owned => True));
   end Server;

   Is_Server_Bind : Runtime.Method_Cache;

   function Is_Server (Self : Godot.TLSOptions.TLSOptions) return Boolean is
      Result : aliased Interfaces.Unsigned_8 := 0;
   begin
      Runtime.Call (Is_Server_Bind, "TLSOptions", "is_server", 36873697, Godot.Handle (Self), Runtime.NO_ARGUMENTS,
         Result'Address);
      return Result /= 0;
   end Is_Server;

   Is_Unsafe_Client_Bind : Runtime.Method_Cache;

   function Is_Unsafe_Client (Self : Godot.TLSOptions.TLSOptions) return Boolean is
      Result : aliased Interfaces.Unsigned_8 := 0;
   begin
      Runtime.Call (Is_Unsafe_Client_Bind, "TLSOptions", "is_unsafe_client", 36873697, Godot.Handle (Self),
         Runtime.NO_ARGUMENTS, Result'Address);
      return Result /= 0;
   end Is_Unsafe_Client;

   Get_Common_Name_Override_Bind : Runtime.Method_Cache;

   function Get_Common_Name_Override (Self : Godot.TLSOptions.TLSOptions) return Godot.GString is
      Result : aliased Godot.GString;
   begin
      Runtime.Call (Get_Common_Name_Override_Bind, "TLSOptions", "get_common_name_override", 201670096,
         Godot.Handle (Self), Runtime.NO_ARGUMENTS, Result.Value.Native'Address);
      return Result;
   end Get_Common_Name_Override;

   Get_Trusted_Ca_Chain_Bind : Runtime.Method_Cache;

   function Get_Trusted_Ca_Chain
     (Self : Godot.TLSOptions.TLSOptions) return Godot.X509Certificate.X509Certificate'Class is
      Result : aliased System.Address := System.Null_Address;
   begin
      Runtime.Call (Get_Trusted_Ca_Chain_Bind, "TLSOptions", "get_trusted_ca_chain", 1120709175, Godot.Handle (Self),
         Runtime.NO_ARGUMENTS, Result'Address);
      return Godot.X509Certificate.X509Certificate'Class (Runtime.Wrap (Result,
         Godot.X509Certificate.X509Certificate'Tag, Counted => True, Owned => True));
   end Get_Trusted_Ca_Chain;

   Get_Private_Key_Bind : Runtime.Method_Cache;

   function Get_Private_Key (Self : Godot.TLSOptions.TLSOptions) return Godot.CryptoKey.CryptoKey'Class is
      Result : aliased System.Address := System.Null_Address;
   begin
      Runtime.Call (Get_Private_Key_Bind, "TLSOptions", "get_private_key", 2119971811, Godot.Handle (Self),
         Runtime.NO_ARGUMENTS, Result'Address);
      return Godot.CryptoKey.CryptoKey'Class (Runtime.Wrap (Result, Godot.CryptoKey.CryptoKey'Tag, Counted => True,
         Owned => True));
   end Get_Private_Key;

   Get_Own_Certificate_Bind : Runtime.Method_Cache;

   function Get_Own_Certificate
     (Self : Godot.TLSOptions.TLSOptions) return Godot.X509Certificate.X509Certificate'Class is
      Result : aliased System.Address := System.Null_Address;
   begin
      Runtime.Call (Get_Own_Certificate_Bind, "TLSOptions", "get_own_certificate", 1120709175, Godot.Handle (Self),
         Runtime.NO_ARGUMENTS, Result'Address);
      return Godot.X509Certificate.X509Certificate'Class (Runtime.Wrap (Result,
         Godot.X509Certificate.X509Certificate'Tag, Counted => True, Owned => True));
   end Get_Own_Certificate;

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
         Class := Registry.New_Class (Name, "TLSOptions", New_Instance'Unrestricted_Access,
           Free_Instance'Unrestricted_Access, Runs_In_Editor);
         Registry.Register (Class);
      end Register;

      function Get (Item : Godot.Wrapper'Class) return access Extended is
        (Conversions.To_Pointer (Registry.Instance_Of (Godot.Handle (Item), Class)));

   end Extension;

   procedure Register is
   begin
      Runtime.Register_Class ("TLSOptions", Godot.TLSOptions.TLSOptions'Tag, Make'Access);
   end Register;

begin
   Register;
end Godot.TLSOptions;
