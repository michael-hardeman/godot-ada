--  GENERATED from extension_api.json by tools/generate.py. DO NOT EDIT.
--  Regenerate with: make generate

with Godot.Runtime;
with Interfaces;
with System;
with Ada.Unchecked_Deallocation;
with System.Address_To_Access_Conversions;
with Godot.Registry;

package body Godot.StreamPeerGZIP is

   pragma Warnings (Off, "use clause for type*");
   use type Interfaces.Integer_64;
   use type Interfaces.Unsigned_8;
   pragma Warnings (On, "use clause for type*");

   function Make (Handle : System.Address; Counted : Boolean) return Godot.Wrapper'Class is
   begin
      return Result : Godot.StreamPeerGZIP.StreamPeerGZIP do
         Godot.Wrapper (Result).Handle := Handle;
         Godot.Wrapper (Result).Counted := Counted;
      end return;
   end Make;

   function Create return StreamPeerGZIP'Class is
   begin
      return StreamPeerGZIP'Class (Runtime.Construct_Object ("StreamPeerGZIP", StreamPeerGZIP'Tag, Counted => True));
   end Create;

   Start_Compression_Bind : Runtime.Method_Cache;

   function Start_Compression
     (Self        : Godot.StreamPeerGZIP.StreamPeerGZIP;
      Use_Deflate : Boolean := False;
      Buffer_Size : Integer := 65535) return Godot.Global_Scope.Error is
      Use_Deflate_Argument : aliased constant Interfaces.Unsigned_8 := Boolean'Pos (Use_Deflate);
      Buffer_Size_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Buffer_Size);
      Result : aliased Interfaces.Integer_64 := 0;
   begin
      Runtime.Call (Start_Compression_Bind, "StreamPeerGZIP", "start_compression", 781582770, Godot.Handle (Self),
         [Use_Deflate_Argument'Address, Buffer_Size_Argument'Address], Result'Address);
      return Godot.Global_Scope.Error'Enum_Val (Result);
   end Start_Compression;

   Start_Decompression_Bind : Runtime.Method_Cache;

   function Start_Decompression
     (Self        : Godot.StreamPeerGZIP.StreamPeerGZIP;
      Use_Deflate : Boolean := False;
      Buffer_Size : Integer := 65535) return Godot.Global_Scope.Error is
      Use_Deflate_Argument : aliased constant Interfaces.Unsigned_8 := Boolean'Pos (Use_Deflate);
      Buffer_Size_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Buffer_Size);
      Result : aliased Interfaces.Integer_64 := 0;
   begin
      Runtime.Call (Start_Decompression_Bind, "StreamPeerGZIP", "start_decompression", 781582770, Godot.Handle (Self),
         [Use_Deflate_Argument'Address, Buffer_Size_Argument'Address], Result'Address);
      return Godot.Global_Scope.Error'Enum_Val (Result);
   end Start_Decompression;

   Finish_Bind : Runtime.Method_Cache;

   function Finish (Self : Godot.StreamPeerGZIP.StreamPeerGZIP) return Godot.Global_Scope.Error is
      Result : aliased Interfaces.Integer_64 := 0;
   begin
      Runtime.Call (Finish_Bind, "StreamPeerGZIP", "finish", 166280745, Godot.Handle (Self), Runtime.NO_ARGUMENTS,
         Result'Address);
      return Godot.Global_Scope.Error'Enum_Val (Result);
   end Finish;

   Clear_Bind : Runtime.Method_Cache;

   procedure Clear (Self : Godot.StreamPeerGZIP.StreamPeerGZIP) is
   begin
      Runtime.Call (Clear_Bind, "StreamPeerGZIP", "clear", 3218959716, Godot.Handle (Self), Runtime.NO_ARGUMENTS,
         System.Null_Address);
   end Clear;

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
         Class := Registry.New_Class (Name, "StreamPeerGZIP", New_Instance'Unrestricted_Access,
           Free_Instance'Unrestricted_Access, Runs_In_Editor);
         Registry.Register (Class);
      end Register;

      function Get (Item : Godot.Wrapper'Class) return access Extended is
        (Conversions.To_Pointer (Registry.Instance_Of (Godot.Handle (Item), Class)));

   end Extension;

   procedure Register is
   begin
      Runtime.Register_Class ("StreamPeerGZIP", Godot.StreamPeerGZIP.StreamPeerGZIP'Tag, Make'Access);
   end Register;

begin
   Register;
end Godot.StreamPeerGZIP;
