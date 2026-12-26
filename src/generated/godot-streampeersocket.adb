--  GENERATED from extension_api.json by tools/generate.py. DO NOT EDIT.
--  Regenerate with: make generate

with Godot.Runtime;
with Interfaces;
with System;
with Ada.Unchecked_Deallocation;
with System.Address_To_Access_Conversions;
with Godot.Registry;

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
      Runtime.Call (Poll_Bind, "StreamPeerSocket", "poll", 166280745, Godot.Handle (Self), Runtime.NO_ARGUMENTS,
         Result'Address);
      return Godot.Global_Scope.Error'Enum_Val (Result);
   end Poll;

   Get_Status_Bind : Runtime.Method_Cache;

   function Get_Status (Self : Godot.StreamPeerSocket.StreamPeerSocket) return Godot.StreamPeerSocket.Status is
      Result : aliased Interfaces.Integer_64 := 0;
   begin
      Runtime.Call (Get_Status_Bind, "StreamPeerSocket", "get_status", 1156122502, Godot.Handle (Self),
         Runtime.NO_ARGUMENTS, Result'Address);
      return Godot.StreamPeerSocket.Status'Enum_Val (Result);
   end Get_Status;

   Disconnect_From_Host_Bind : Runtime.Method_Cache;

   procedure Disconnect_From_Host (Self : Godot.StreamPeerSocket.StreamPeerSocket) is
   begin
      Runtime.Call (Disconnect_From_Host_Bind, "StreamPeerSocket", "disconnect_from_host", 3218959716,
         Godot.Handle (Self), Runtime.NO_ARGUMENTS, System.Null_Address);
   end Disconnect_From_Host;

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
         Class := Registry.New_Class (Name, "StreamPeerSocket", New_Instance'Unrestricted_Access,
           Free_Instance'Unrestricted_Access, Runs_In_Editor);
         Registry.Register (Class);
      end Register;

      function Get (Item : Godot.Wrapper'Class) return access Extended is
        (Conversions.To_Pointer (Registry.Instance_Of (Godot.Handle (Item), Class)));

   end Extension;

   procedure Register is
   begin
      Runtime.Register_Class ("StreamPeerSocket", Godot.StreamPeerSocket.StreamPeerSocket'Tag, Make'Access);
   end Register;

begin
   Register;
end Godot.StreamPeerSocket;
