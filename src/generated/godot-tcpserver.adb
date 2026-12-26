--  GENERATED from extension_api.json by tools/generate.py. DO NOT EDIT.
--  Regenerate with: make generate

with Godot.Runtime;
with Godot.StreamPeerTCP;
with System;
with Ada.Unchecked_Deallocation;
with System.Address_To_Access_Conversions;
with Godot.Registry;

package body Godot.TCPServer is

   pragma Warnings (Off, "use clause for type*");
   use type Interfaces.Integer_64;
   use type Interfaces.Unsigned_8;
   pragma Warnings (On, "use clause for type*");

   function Make (Handle : System.Address; Counted : Boolean) return Godot.Wrapper'Class is
   begin
      return Result : Godot.TCPServer.TCPServer do
         Godot.Wrapper (Result).Handle := Handle;
         Godot.Wrapper (Result).Counted := Counted;
      end return;
   end Make;

   function Create return TCPServer'Class is
   begin
      return TCPServer'Class (Runtime.Construct_Object ("TCPServer", TCPServer'Tag, Counted => True));
   end Create;

   Listen_Bind : Runtime.Method_Cache;

   function Listen
     (Self         : Godot.TCPServer.TCPServer;
      Port         : Interfaces.Unsigned_16;
      Bind_Address : Godot.GString := +"*") return Godot.Global_Scope.Error is
      Port_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Port);
      Result : aliased Interfaces.Integer_64 := 0;
   begin
      Runtime.Call (Listen_Bind, "TCPServer", "listen", 3167955072, Godot.Handle (Self), [Port_Argument'Address,
         Bind_Address.Value.Native'Address], Result'Address);
      return Godot.Global_Scope.Error'Enum_Val (Result);
   end Listen;

   Get_Local_Port_Bind : Runtime.Method_Cache;

   function Get_Local_Port (Self : Godot.TCPServer.TCPServer) return Integer is
      Result : aliased Interfaces.Integer_64 := 0;
   begin
      Runtime.Call (Get_Local_Port_Bind, "TCPServer", "get_local_port", 3905245786, Godot.Handle (Self),
         Runtime.NO_ARGUMENTS, Result'Address);
      return Integer (Result);
   end Get_Local_Port;

   Take_Connection_Bind : Runtime.Method_Cache;

   function Take_Connection (Self : Godot.TCPServer.TCPServer) return Godot.StreamPeerTCP.StreamPeerTCP'Class is
      Result : aliased System.Address := System.Null_Address;
   begin
      Runtime.Call (Take_Connection_Bind, "TCPServer", "take_connection", 30545006, Godot.Handle (Self),
         Runtime.NO_ARGUMENTS, Result'Address);
      return Godot.StreamPeerTCP.StreamPeerTCP'Class (Runtime.Wrap (Result, Godot.StreamPeerTCP.StreamPeerTCP'Tag,
         Counted => True, Owned => True));
   end Take_Connection;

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
         Class := Registry.New_Class (Name, "TCPServer", New_Instance'Unrestricted_Access,
           Free_Instance'Unrestricted_Access, Runs_In_Editor);
         Registry.Register (Class);
      end Register;

      function Get (Item : Godot.Wrapper'Class) return access Extended is
        (Conversions.To_Pointer (Registry.Instance_Of (Godot.Handle (Item), Class)));

   end Extension;

   procedure Register is
   begin
      Runtime.Register_Class ("TCPServer", Godot.TCPServer.TCPServer'Tag, Make'Access);
   end Register;

begin
   Register;
end Godot.TCPServer;
