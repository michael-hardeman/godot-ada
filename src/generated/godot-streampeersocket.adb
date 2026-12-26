--  GENERATED from extension_api.json by tools/generate.py. DO NOT EDIT.
--  Regenerate with: make generate

with Godot.Runtime;
with Interfaces;
with System;

package body Godot.StreamPeerSocket is

   pragma Warnings (Off, "use clause for type*");
   use type Interfaces.Integer_64;
   use type Interfaces.Unsigned_8;
   pragma Warnings (On, "use clause for type*");

   function Make (Handle : System.Address; Counted : Boolean) return Godot.Wrapper'Class is
   begin
      return Result : Godot.StreamPeerSocket.StreamPeerSocket do
         Godot.Wrapper (Result).Handle := Handle;
         Godot.Wrapper (Result).Counted := Counted;
      end return;
   end Make;

   Poll_Bind : Runtime.Method_Cache;

   function Poll (Self : Godot.StreamPeerSocket.StreamPeerSocket) return Godot.Global_Scope.Error is
      Result : aliased Interfaces.Integer_64 := 0;
   begin
      Runtime.Call (Poll_Bind, "StreamPeerSocket", "poll", 166280745, Runtime.Not_Null (Godot.Handle (Self)),
         Runtime.NO_ARGUMENTS, Result'Address);
      return Godot.Global_Scope.Error'Enum_Val (Result);
   end Poll;

   procedure Poll (Self : Godot.StreamPeerSocket.StreamPeerSocket) is
      Status_Of_Call : constant Godot.Global_Scope.Error := Poll (Self => Self);
   begin
      if Godot.Global_Scope."/=" (Status_Of_Call, Godot.Global_Scope.OK) then
         raise Godot_Error with "StreamPeerSocket.poll: " & Status_Of_Call'Image;
      end if;
   end Poll;

   Get_Status_Bind : Runtime.Method_Cache;

   function Get_Status (Self : Godot.StreamPeerSocket.StreamPeerSocket) return Godot.StreamPeerSocket.Status is
      Result : aliased Interfaces.Integer_64 := 0;
   begin
      Runtime.Call (Get_Status_Bind, "StreamPeerSocket", "get_status", 1156122502,
         Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, Result'Address);
      return Godot.StreamPeerSocket.Status'Enum_Val (Result);
   end Get_Status;

   Disconnect_From_Host_Bind : Runtime.Method_Cache;

   procedure Disconnect_From_Host (Self : Godot.StreamPeerSocket.StreamPeerSocket) is
   begin
      Runtime.Call (Disconnect_From_Host_Bind, "StreamPeerSocket", "disconnect_from_host", 3218959716,
         Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, System.Null_Address);
   end Disconnect_From_Host;

   package body Extension is


      procedure Register is
      begin
         Shared.Start_Class;
         Shared.Finish_Class;
      end Register;

   end Extension;

   procedure Register is
   begin
      Runtime.Register_Class ("StreamPeerSocket", Godot.StreamPeerSocket.StreamPeerSocket'Tag, Make'Access,
        Counted => True);
   end Register;

begin
   Register;
end Godot.StreamPeerSocket;
