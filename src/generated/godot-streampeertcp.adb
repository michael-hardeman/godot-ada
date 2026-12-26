--  GENERATED from extension_api.json by tools/generate.py. DO NOT EDIT.
--  Regenerate with: make generate

with Godot.Runtime;
with Interfaces;
with System;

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
      return StreamPeerTCP'Class (Runtime.Construct_Object ("StreamPeerTCP", StreamPeerTCP'Tag));
   end Create;

   Bind_Bind : Runtime.Method_Cache;

   function Bind
     (Self : Godot.StreamPeerTCP.StreamPeerTCP;
      Port : Integer;
      Host : Godot.GString := "*") return Godot.Global_Scope.Error is
      Port_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Port);
      Result : aliased Interfaces.Integer_64 := 0;
   begin
      Runtime.Call (Bind_Bind, "StreamPeerTCP", "bind", 3167955072, Runtime.Not_Null (Godot.Handle (Self)),
         [Port_Argument'Address, Host.Value.Native'Address], Result'Address);
      return Godot.Global_Scope.Error'Enum_Val (Result);
   end Bind;

   procedure Bind
     (Self : Godot.StreamPeerTCP.StreamPeerTCP;
      Port : Integer;
      Host : Godot.GString := "*") is
      Status_Of_Call : constant Godot.Global_Scope.Error := Bind (Self => Self, Port => Port, Host => Host);
   begin
      if Godot.Global_Scope."/=" (Status_Of_Call, Godot.Global_Scope.OK) then
         raise Godot_Error with "StreamPeerTCP.bind: " & Status_Of_Call'Image;
      end if;
   end Bind;

   Connect_To_Host_Bind : Runtime.Method_Cache;

   function Connect_To_Host
     (Self : Godot.StreamPeerTCP.StreamPeerTCP;
      Host : Godot.GString;
      Port : Integer) return Godot.Global_Scope.Error is
      Port_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Port);
      Result : aliased Interfaces.Integer_64 := 0;
   begin
      Runtime.Call (Connect_To_Host_Bind, "StreamPeerTCP", "connect_to_host", 993915709,
         Runtime.Not_Null (Godot.Handle (Self)), [Host.Value.Native'Address, Port_Argument'Address], Result'Address);
      return Godot.Global_Scope.Error'Enum_Val (Result);
   end Connect_To_Host;

   procedure Connect_To_Host
     (Self : Godot.StreamPeerTCP.StreamPeerTCP;
      Host : Godot.GString;
      Port : Integer) is
      Status_Of_Call : constant Godot.Global_Scope.Error := Connect_To_Host (Self => Self, Host => Host, Port => Port);
   begin
      if Godot.Global_Scope."/=" (Status_Of_Call, Godot.Global_Scope.OK) then
         raise Godot_Error with "StreamPeerTCP.connect_to_host: " & Status_Of_Call'Image;
      end if;
   end Connect_To_Host;

   Get_Connected_Host_Bind : Runtime.Method_Cache;

   function Get_Connected_Host (Self : Godot.StreamPeerTCP.StreamPeerTCP) return Godot.GString is
      Result : aliased Godot.GString;
   begin
      Runtime.Call (Get_Connected_Host_Bind, "StreamPeerTCP", "get_connected_host", 201670096,
         Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, Result.Value.Native'Address);
      return Result;
   end Get_Connected_Host;

   Get_Connected_Port_Bind : Runtime.Method_Cache;

   function Get_Connected_Port (Self : Godot.StreamPeerTCP.StreamPeerTCP) return Integer is
      Result : aliased Interfaces.Integer_64 := 0;
   begin
      Runtime.Call (Get_Connected_Port_Bind, "StreamPeerTCP", "get_connected_port", 3905245786,
         Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, Result'Address);
      return Integer (Result);
   end Get_Connected_Port;

   Get_Local_Port_Bind : Runtime.Method_Cache;

   function Get_Local_Port (Self : Godot.StreamPeerTCP.StreamPeerTCP) return Integer is
      Result : aliased Interfaces.Integer_64 := 0;
   begin
      Runtime.Call (Get_Local_Port_Bind, "StreamPeerTCP", "get_local_port", 3905245786,
         Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, Result'Address);
      return Integer (Result);
   end Get_Local_Port;

   Set_No_Delay_Bind : Runtime.Method_Cache;

   procedure Set_No_Delay (Self : Godot.StreamPeerTCP.StreamPeerTCP; Enabled : Boolean) is
      Enabled_Argument : aliased constant Interfaces.Unsigned_8 := Boolean'Pos (Enabled);
   begin
      Runtime.Call (Set_No_Delay_Bind, "StreamPeerTCP", "set_no_delay", 2586408642,
         Runtime.Not_Null (Godot.Handle (Self)), [Enabled_Argument'Address], System.Null_Address);
   end Set_No_Delay;

   package body Extension is


      procedure Register is
      begin
         Shared.Start_Class;
         Shared.Finish_Class;
      end Register;

   end Extension;

   procedure Register is
   begin
      Runtime.Register_Class ("StreamPeerTCP", Godot.StreamPeerTCP.StreamPeerTCP'Tag, Make'Access, Counted => True);
   end Register;

begin
   Register;
end Godot.StreamPeerTCP;
