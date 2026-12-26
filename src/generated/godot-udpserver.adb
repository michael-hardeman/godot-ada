--  GENERATED from extension_api.json by tools/generate.py. DO NOT EDIT.
--  Regenerate with: make generate

with Godot.PacketPeerUDP;
with Godot.Runtime;
with System;
with Ada.Unchecked_Deallocation;
with System.Address_To_Access_Conversions;
with Godot.Registry;

package body Godot.UDPServer is

   pragma Warnings (Off, "use clause for type*");
   use type Interfaces.Integer_64;
   use type Interfaces.Unsigned_8;
   pragma Warnings (On, "use clause for type*");

   function Make (Handle : System.Address; Counted : Boolean) return Godot.Wrapper'Class is
   begin
      return Result : Godot.UDPServer.UDPServer do
         Godot.Wrapper (Result).Handle := Handle;
         Godot.Wrapper (Result).Counted := Counted;
      end return;
   end Make;

   function Create return UDPServer'Class is
   begin
      return UDPServer'Class (Runtime.Construct_Object ("UDPServer", UDPServer'Tag, Counted => True));
   end Create;

   Listen_Bind : Runtime.Method_Cache;

   function Listen
     (Self         : Godot.UDPServer.UDPServer;
      Port         : Interfaces.Unsigned_16;
      Bind_Address : Godot.GString := +"*") return Godot.Global_Scope.Error is
      Port_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Port);
      Result : aliased Interfaces.Integer_64 := 0;
   begin
      Runtime.Call (Listen_Bind, "UDPServer", "listen", 3167955072, Godot.Handle (Self), [Port_Argument'Address,
         Bind_Address.Value.Native'Address], Result'Address);
      return Godot.Global_Scope.Error'Enum_Val (Result);
   end Listen;

   Poll_Bind : Runtime.Method_Cache;

   function Poll (Self : Godot.UDPServer.UDPServer) return Godot.Global_Scope.Error is
      Result : aliased Interfaces.Integer_64 := 0;
   begin
      Runtime.Call (Poll_Bind, "UDPServer", "poll", 166280745, Godot.Handle (Self), Runtime.NO_ARGUMENTS,
         Result'Address);
      return Godot.Global_Scope.Error'Enum_Val (Result);
   end Poll;

   Is_Connection_Available_Bind : Runtime.Method_Cache;

   function Is_Connection_Available (Self : Godot.UDPServer.UDPServer) return Boolean is
      Result : aliased Interfaces.Unsigned_8 := 0;
   begin
      Runtime.Call (Is_Connection_Available_Bind, "UDPServer", "is_connection_available", 36873697,
         Godot.Handle (Self), Runtime.NO_ARGUMENTS, Result'Address);
      return Result /= 0;
   end Is_Connection_Available;

   Get_Local_Port_Bind : Runtime.Method_Cache;

   function Get_Local_Port (Self : Godot.UDPServer.UDPServer) return Integer is
      Result : aliased Interfaces.Integer_64 := 0;
   begin
      Runtime.Call (Get_Local_Port_Bind, "UDPServer", "get_local_port", 3905245786, Godot.Handle (Self),
         Runtime.NO_ARGUMENTS, Result'Address);
      return Integer (Result);
   end Get_Local_Port;

   Is_Listening_Bind : Runtime.Method_Cache;

   function Is_Listening (Self : Godot.UDPServer.UDPServer) return Boolean is
      Result : aliased Interfaces.Unsigned_8 := 0;
   begin
      Runtime.Call (Is_Listening_Bind, "UDPServer", "is_listening", 36873697, Godot.Handle (Self),
         Runtime.NO_ARGUMENTS, Result'Address);
      return Result /= 0;
   end Is_Listening;

   Take_Connection_Bind : Runtime.Method_Cache;

   function Take_Connection (Self : Godot.UDPServer.UDPServer) return Godot.PacketPeerUDP.PacketPeerUDP'Class is
      Result : aliased System.Address := System.Null_Address;
   begin
      Runtime.Call (Take_Connection_Bind, "UDPServer", "take_connection", 808734560, Godot.Handle (Self),
         Runtime.NO_ARGUMENTS, Result'Address);
      return Godot.PacketPeerUDP.PacketPeerUDP'Class (Runtime.Wrap (Result, Godot.PacketPeerUDP.PacketPeerUDP'Tag,
         Counted => True, Owned => True));
   end Take_Connection;

   Stop_Bind : Runtime.Method_Cache;

   procedure Stop (Self : Godot.UDPServer.UDPServer) is
   begin
      Runtime.Call (Stop_Bind, "UDPServer", "stop", 3218959716, Godot.Handle (Self), Runtime.NO_ARGUMENTS,
         System.Null_Address);
   end Stop;

   Set_Max_Pending_Connections_Bind : Runtime.Method_Cache;

   procedure Set_Max_Pending_Connections (Self : Godot.UDPServer.UDPServer; Max_Pending_Connections : Integer) is
      Max_Pending_Connections_Argument : aliased constant Interfaces.Integer_64 :=
        Interfaces.Integer_64 (Max_Pending_Connections);
   begin
      Runtime.Call (Set_Max_Pending_Connections_Bind, "UDPServer", "set_max_pending_connections", 1286410249,
         Godot.Handle (Self), [Max_Pending_Connections_Argument'Address], System.Null_Address);
   end Set_Max_Pending_Connections;

   Get_Max_Pending_Connections_Bind : Runtime.Method_Cache;

   function Get_Max_Pending_Connections (Self : Godot.UDPServer.UDPServer) return Integer is
      Result : aliased Interfaces.Integer_64 := 0;
   begin
      Runtime.Call (Get_Max_Pending_Connections_Bind, "UDPServer", "get_max_pending_connections", 3905245786,
         Godot.Handle (Self), Runtime.NO_ARGUMENTS, Result'Address);
      return Integer (Result);
   end Get_Max_Pending_Connections;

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
         Class := Registry.New_Class (Name, "UDPServer", New_Instance'Unrestricted_Access,
           Free_Instance'Unrestricted_Access, Runs_In_Editor);
         Registry.Register (Class);
      end Register;

      function Get (Item : Godot.Wrapper'Class) return access Extended is
        (Conversions.To_Pointer (Registry.Instance_Of (Godot.Handle (Item), Class)));

   end Extension;

   procedure Register is
   begin
      Runtime.Register_Class ("UDPServer", Godot.UDPServer.UDPServer'Tag, Make'Access);
   end Register;

begin
   Register;
end Godot.UDPServer;
