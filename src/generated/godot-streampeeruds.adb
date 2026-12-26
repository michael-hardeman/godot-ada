--  GENERATED from extension_api.json by tools/generate.py. DO NOT EDIT.
--  Regenerate with: make generate

with Godot.Runtime;
with Interfaces;
with System;

package body Godot.StreamPeerUDS is

   pragma Warnings (Off, "use clause for type*");
   use type Interfaces.Integer_64;
   use type Interfaces.Unsigned_8;
   pragma Warnings (On, "use clause for type*");

   function Make (Handle : System.Address; Counted : Boolean) return Godot.Wrapper'Class is
   begin
      return Result : Godot.StreamPeerUDS.StreamPeerUDS do
         Godot.Wrapper (Result).Handle := Handle;
         Godot.Wrapper (Result).Counted := Counted;
      end return;
   end Make;

   function Create return StreamPeerUDS'Class is
   begin
      return StreamPeerUDS'Class (Runtime.Construct_Object ("StreamPeerUDS", StreamPeerUDS'Tag));
   end Create;

   Bind_Bind : Runtime.Method_Cache;

   function Bind (Self : Godot.StreamPeerUDS.StreamPeerUDS; Path : Godot.GString) return Godot.Global_Scope.Error is
      Result : aliased Interfaces.Integer_64 := 0;
   begin
      Runtime.Call (Bind_Bind, "StreamPeerUDS", "bind", 166001499, Runtime.Not_Null (Godot.Handle (Self)),
         [Path.Value.Native'Address], Result'Address);
      return Godot.Global_Scope.Error'Enum_Val (Result);
   end Bind;

   procedure Bind (Self : Godot.StreamPeerUDS.StreamPeerUDS; Path : Godot.GString) is
      Status_Of_Call : constant Godot.Global_Scope.Error := Bind (Self => Self, Path => Path);
   begin
      if Godot.Global_Scope."/=" (Status_Of_Call, Godot.Global_Scope.OK) then
         raise Godot_Error with "StreamPeerUDS.bind: " & Status_Of_Call'Image;
      end if;
   end Bind;

   Connect_To_Host_Bind : Runtime.Method_Cache;

   function Connect_To_Host
     (Self : Godot.StreamPeerUDS.StreamPeerUDS;
      Path : Godot.GString) return Godot.Global_Scope.Error is
      Result : aliased Interfaces.Integer_64 := 0;
   begin
      Runtime.Call (Connect_To_Host_Bind, "StreamPeerUDS", "connect_to_host", 166001499,
         Runtime.Not_Null (Godot.Handle (Self)), [Path.Value.Native'Address], Result'Address);
      return Godot.Global_Scope.Error'Enum_Val (Result);
   end Connect_To_Host;

   procedure Connect_To_Host (Self : Godot.StreamPeerUDS.StreamPeerUDS; Path : Godot.GString) is
      Status_Of_Call : constant Godot.Global_Scope.Error := Connect_To_Host (Self => Self, Path => Path);
   begin
      if Godot.Global_Scope."/=" (Status_Of_Call, Godot.Global_Scope.OK) then
         raise Godot_Error with "StreamPeerUDS.connect_to_host: " & Status_Of_Call'Image;
      end if;
   end Connect_To_Host;

   Get_Connected_Path_Bind : Runtime.Method_Cache;

   function Get_Connected_Path (Self : Godot.StreamPeerUDS.StreamPeerUDS) return Godot.GString is
      Result : aliased Godot.GString;
   begin
      Runtime.Call (Get_Connected_Path_Bind, "StreamPeerUDS", "get_connected_path", 201670096,
         Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, Result.Value.Native'Address);
      return Result;
   end Get_Connected_Path;

   package body Extension is


      procedure Register is
      begin
         Shared.Start_Class;
         Shared.Finish_Class;
      end Register;

   end Extension;

   procedure Register is
   begin
      Runtime.Register_Class ("StreamPeerUDS", Godot.StreamPeerUDS.StreamPeerUDS'Tag, Make'Access, Counted => True);
   end Register;

begin
   Register;
end Godot.StreamPeerUDS;
