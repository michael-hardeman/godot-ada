--  GENERATED from extension_api.json by tools/generate.py. DO NOT EDIT.
--  Regenerate with: make generate

with Godot.Runtime;
with Interfaces;
with System;
with Ada.Unchecked_Deallocation;
with System.Address_To_Access_Conversions;
with Godot.Registry;

package body Godot.StreamPeerTCP is

   pragma Warnings (Off, "use clause for type*");
   use type Interfaces.Integer_64;
   use type Interfaces.Unsigned_8;
   pragma Warnings (On, "use clause for type*");

   function Make (Handle : System.Address; Counted : Boolean) return Godot.Wrapper'Class is
   begin
      return Result : Godot.StreamPeerTCP.StreamPeerTCP do
         Godot.Wrapper (Result).Handle := Handle;
         Godot.Wrapper (Result).Counted := Counted;
      end return;
   end Make;

   function Create return StreamPeerTCP'Class is
   begin
      return StreamPeerTCP'Class (Runtime.Construct_Object ("StreamPeerTCP", StreamPeerTCP'Tag, Counted => True));
   end Create;

   Bind_Bind : Runtime.Method_Cache;

   function Bind
     (Self : Godot.StreamPeerTCP.StreamPeerTCP;
      Port : Integer;
      Host : Godot.GString := +"*") return Godot.Global_Scope.Error is
      Port_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Port);
      Result : aliased Interfaces.Integer_64 := 0;
   begin
      Runtime.Call (Bind_Bind, "StreamPeerTCP", "bind", 3167955072, Godot.Handle (Self), [Port_Argument'Address,
         Host.Value.Native'Address], Result'Address);
      return Godot.Global_Scope.Error'Enum_Val (Result);
   end Bind;

   Connect_To_Host_Bind : Runtime.Method_Cache;

   function Connect_To_Host
     (Self : Godot.StreamPeerTCP.StreamPeerTCP;
      Host : Godot.GString;
      Port : Integer) return Godot.Global_Scope.Error is
      Port_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Port);
      Result : aliased Interfaces.Integer_64 := 0;
   begin
      Runtime.Call (Connect_To_Host_Bind, "StreamPeerTCP", "connect_to_host", 993915709, Godot.Handle (Self),
         [Host.Value.Native'Address, Port_Argument'Address], Result'Address);
      return Godot.Global_Scope.Error'Enum_Val (Result);
   end Connect_To_Host;

   Get_Connected_Host_Bind : Runtime.Method_Cache;

   function Get_Connected_Host (Self : Godot.StreamPeerTCP.StreamPeerTCP) return Godot.GString is
      Result : aliased Godot.GString;
   begin
      Runtime.Call (Get_Connected_Host_Bind, "StreamPeerTCP", "get_connected_host", 201670096, Godot.Handle (Self),
         Runtime.NO_ARGUMENTS, Result.Value.Native'Address);
      return Result;
   end Get_Connected_Host;

   Get_Connected_Port_Bind : Runtime.Method_Cache;

   function Get_Connected_Port (Self : Godot.StreamPeerTCP.StreamPeerTCP) return Integer is
      Result : aliased Interfaces.Integer_64 := 0;
   begin
      Runtime.Call (Get_Connected_Port_Bind, "StreamPeerTCP", "get_connected_port", 3905245786, Godot.Handle (Self),
         Runtime.NO_ARGUMENTS, Result'Address);
      return Integer (Result);
   end Get_Connected_Port;

   Get_Local_Port_Bind : Runtime.Method_Cache;

   function Get_Local_Port (Self : Godot.StreamPeerTCP.StreamPeerTCP) return Integer is
      Result : aliased Interfaces.Integer_64 := 0;
   begin
      Runtime.Call (Get_Local_Port_Bind, "StreamPeerTCP", "get_local_port", 3905245786, Godot.Handle (Self),
         Runtime.NO_ARGUMENTS, Result'Address);
      return Integer (Result);
   end Get_Local_Port;

   Set_No_Delay_Bind : Runtime.Method_Cache;

   procedure Set_No_Delay (Self : Godot.StreamPeerTCP.StreamPeerTCP; Enabled : Boolean) is
      Enabled_Argument : aliased constant Interfaces.Unsigned_8 := Boolean'Pos (Enabled);
   begin
      Runtime.Call (Set_No_Delay_Bind, "StreamPeerTCP", "set_no_delay", 2586408642, Godot.Handle (Self),
         [Enabled_Argument'Address], System.Null_Address);
   end Set_No_Delay;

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
         Class := Registry.New_Class (Name, "StreamPeerTCP", New_Instance'Unrestricted_Access,
           Free_Instance'Unrestricted_Access, Runs_In_Editor);
         Registry.Register (Class);
      end Register;

      function Get (Item : Godot.Wrapper'Class) return access Extended is
        (Conversions.To_Pointer (Registry.Instance_Of (Godot.Handle (Item), Class)));

   end Extension;

   procedure Register is
   begin
      Runtime.Register_Class ("StreamPeerTCP", Godot.StreamPeerTCP.StreamPeerTCP'Tag, Make'Access);
   end Register;

begin
   Register;
end Godot.StreamPeerTCP;
