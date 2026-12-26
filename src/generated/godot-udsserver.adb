--  GENERATED from extension_api.json by tools/generate.py. DO NOT EDIT.
--  Regenerate with: make generate

with Godot.Runtime;
with Godot.StreamPeerUDS;
with Interfaces;
with System;

package body Godot.UDSServer is

   pragma Warnings (Off, "use clause for type*");
   use type Interfaces.Integer_64;
   use type Interfaces.Unsigned_8;
   pragma Warnings (On, "use clause for type*");

   function Make (Handle : System.Address; Counted : Boolean) return Godot.Wrapper'Class is
   begin
      return Result : Godot.UDSServer.UDSServer do
         Godot.Wrapper (Result).Handle := Handle;
         Godot.Wrapper (Result).Counted := Counted;
      end return;
   end Make;

   function Create return UDSServer'Class is
   begin
      return UDSServer'Class (Runtime.Construct_Object ("UDSServer", UDSServer'Tag));
   end Create;

   Listen_Bind : Runtime.Method_Cache;

   function Listen (Self : Godot.UDSServer.UDSServer; Path : Godot.GString) return Godot.Global_Scope.Error is
      Result : aliased Interfaces.Integer_64 := 0;
   begin
      Runtime.Call (Listen_Bind, "UDSServer", "listen", 166001499, Runtime.Not_Null (Godot.Handle (Self)),
         [Path.Value.Native'Address], Result'Address);
      return Godot.Global_Scope.Error'Enum_Val (Result);
   end Listen;

   procedure Listen (Self : Godot.UDSServer.UDSServer; Path : Godot.GString) is
      Status_Of_Call : constant Godot.Global_Scope.Error := Listen (Self => Self, Path => Path);
   begin
      if Godot.Global_Scope."/=" (Status_Of_Call, Godot.Global_Scope.OK) then
         raise Godot_Error with "UDSServer.listen: " & Status_Of_Call'Image;
      end if;
   end Listen;

   Take_Connection_Bind : Runtime.Method_Cache;

   function Take_Connection (Self : Godot.UDSServer.UDSServer) return Godot.StreamPeerUDS.StreamPeerUDS'Class is
      Result : aliased System.Address := System.Null_Address;
   begin
      Runtime.Call (Take_Connection_Bind, "UDSServer", "take_connection", 1623851112,
         Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, Result'Address);
      return Godot.StreamPeerUDS.StreamPeerUDS'Class (Runtime.Wrap (Result, Godot.StreamPeerUDS.StreamPeerUDS'Tag,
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
      Runtime.Register_Class ("UDSServer", Godot.UDSServer.UDSServer'Tag, Make'Access, Counted => True);
   end Register;

begin
   Register;
end Godot.UDSServer;
