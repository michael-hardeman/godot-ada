--  GENERATED from extension_api.json by tools/generate.py. DO NOT EDIT.
--  Regenerate with: make generate

with Godot.Runtime;
with Interfaces;
with System;
with Ada.Unchecked_Deallocation;
with System.Address_To_Access_Conversions;
with Godot.Registry;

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
      return StreamPeerUDS'Class (Runtime.Construct_Object ("StreamPeerUDS", StreamPeerUDS'Tag, Counted => True));
   end Create;

   Bind_Bind : Runtime.Method_Cache;

   function Bind (Self : Godot.StreamPeerUDS.StreamPeerUDS; Path : Godot.GString) return Godot.Global_Scope.Error is
      Result : aliased Interfaces.Integer_64 := 0;
   begin
      Runtime.Call (Bind_Bind, "StreamPeerUDS", "bind", 166001499, Godot.Handle (Self), [Path.Value.Native'Address],
         Result'Address);
      return Godot.Global_Scope.Error'Enum_Val (Result);
   end Bind;

   Connect_To_Host_Bind : Runtime.Method_Cache;

   function Connect_To_Host
     (Self : Godot.StreamPeerUDS.StreamPeerUDS;
      Path : Godot.GString) return Godot.Global_Scope.Error is
      Result : aliased Interfaces.Integer_64 := 0;
   begin
      Runtime.Call (Connect_To_Host_Bind, "StreamPeerUDS", "connect_to_host", 166001499, Godot.Handle (Self),
         [Path.Value.Native'Address], Result'Address);
      return Godot.Global_Scope.Error'Enum_Val (Result);
   end Connect_To_Host;

   Get_Connected_Path_Bind : Runtime.Method_Cache;

   function Get_Connected_Path (Self : Godot.StreamPeerUDS.StreamPeerUDS) return Godot.GString is
      Result : aliased Godot.GString;
   begin
      Runtime.Call (Get_Connected_Path_Bind, "StreamPeerUDS", "get_connected_path", 201670096, Godot.Handle (Self),
         Runtime.NO_ARGUMENTS, Result.Value.Native'Address);
      return Result;
   end Get_Connected_Path;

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
         Class := Registry.New_Class (Name, "StreamPeerUDS", New_Instance'Unrestricted_Access,
           Free_Instance'Unrestricted_Access, Runs_In_Editor);
         Registry.Register (Class);
      end Register;

      function Get (Item : Godot.Wrapper'Class) return access Extended is
        (Conversions.To_Pointer (Registry.Instance_Of (Godot.Handle (Item), Class)));

   end Extension;

   procedure Register is
   begin
      Runtime.Register_Class ("StreamPeerUDS", Godot.StreamPeerUDS.StreamPeerUDS'Tag, Make'Access);
   end Register;

begin
   Register;
end Godot.StreamPeerUDS;
