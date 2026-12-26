--  GENERATED from extension_api.json by tools/generate.py. DO NOT EDIT.
--  Regenerate with: make generate

with Godot.Runtime;
with Godot.StreamPeerTCP;
with System;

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
      return TCPServer'Class (Runtime.Construct_Object ("TCPServer", TCPServer'Tag));
   end Create;

   Listen_Bind : Runtime.Method_Cache;

   function Listen
     (Self         : Godot.TCPServer.TCPServer;
      Port         : Interfaces.Unsigned_16;
      Bind_Address : Godot.GString := "*") return Godot.Global_Scope.Error is
      Port_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Port);
      Result : aliased Interfaces.Integer_64 := 0;
   begin
      Runtime.Call (Listen_Bind, "TCPServer", "listen", 3167955072, Runtime.Not_Null (Godot.Handle (Self)),
         [Port_Argument'Address, Bind_Address.Value.Native'Address], Result'Address);
      return Godot.Global_Scope.Error'Enum_Val (Result);
   end Listen;

   procedure Listen
     (Self         : Godot.TCPServer.TCPServer;
      Port         : Interfaces.Unsigned_16;
      Bind_Address : Godot.GString := "*") is
      Status_Of_Call : constant Godot.Global_Scope.Error := Listen (Self => Self, Port => Port,
        Bind_Address => Bind_Address);
   begin
      if Godot.Global_Scope."/=" (Status_Of_Call, Godot.Global_Scope.OK) then
         raise Godot_Error with "TCPServer.listen: " & Status_Of_Call'Image;
      end if;
   end Listen;

   Get_Local_Port_Bind : Runtime.Method_Cache;

   function Get_Local_Port (Self : Godot.TCPServer.TCPServer) return Integer is
      Result : aliased Interfaces.Integer_64 := 0;
   begin
      Runtime.Call (Get_Local_Port_Bind, "TCPServer", "get_local_port", 3905245786,
         Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, Result'Address);
      return Integer (Result);
   end Get_Local_Port;

   Take_Connection_Bind : Runtime.Method_Cache;

   function Take_Connection (Self : Godot.TCPServer.TCPServer) return Godot.StreamPeerTCP.StreamPeerTCP'Class is
      Result : aliased System.Address := System.Null_Address;
   begin
      Runtime.Call (Take_Connection_Bind, "TCPServer", "take_connection", 30545006,
         Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, Result'Address);
      return Godot.StreamPeerTCP.StreamPeerTCP'Class (Runtime.Wrap (Result, Godot.StreamPeerTCP.StreamPeerTCP'Tag,
         Owned => True));
   end Take_Connection;

   package body Extension is


      procedure Register is
      begin
         Shared.Start_Class;
         Shared.Finish_Class;
      end Register;

   end Extension;

   procedure Register is
   begin
      Runtime.Register_Class ("TCPServer", Godot.TCPServer.TCPServer'Tag, Make'Access, Counted => True);
   end Register;

begin
   Register;
end Godot.TCPServer;
