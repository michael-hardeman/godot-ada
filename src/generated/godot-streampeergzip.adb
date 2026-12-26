--  GENERATED from extension_api.json by tools/generate.py. DO NOT EDIT.
--  Regenerate with: make generate

with Godot.Runtime;
with Interfaces;
with System;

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
      return StreamPeerGZIP'Class (Runtime.Construct_Object ("StreamPeerGZIP", StreamPeerGZIP'Tag));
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
      Runtime.Call (Start_Compression_Bind, "StreamPeerGZIP", "start_compression", 781582770,
         Runtime.Not_Null (Godot.Handle (Self)), [Use_Deflate_Argument'Address, Buffer_Size_Argument'Address],
         Result'Address);
      return Godot.Global_Scope.Error'Enum_Val (Result);
   end Start_Compression;

   procedure Start_Compression
     (Self        : Godot.StreamPeerGZIP.StreamPeerGZIP;
      Use_Deflate : Boolean := False;
      Buffer_Size : Integer := 65535) is
      Status_Of_Call : constant Godot.Global_Scope.Error := Start_Compression (Self => Self,
        Use_Deflate => Use_Deflate, Buffer_Size => Buffer_Size);
   begin
      if Godot.Global_Scope."/=" (Status_Of_Call, Godot.Global_Scope.OK) then
         raise Godot_Error with "StreamPeerGZIP.start_compression: " & Status_Of_Call'Image;
      end if;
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
      Runtime.Call (Start_Decompression_Bind, "StreamPeerGZIP", "start_decompression", 781582770,
         Runtime.Not_Null (Godot.Handle (Self)), [Use_Deflate_Argument'Address, Buffer_Size_Argument'Address],
         Result'Address);
      return Godot.Global_Scope.Error'Enum_Val (Result);
   end Start_Decompression;

   procedure Start_Decompression
     (Self        : Godot.StreamPeerGZIP.StreamPeerGZIP;
      Use_Deflate : Boolean := False;
      Buffer_Size : Integer := 65535) is
      Status_Of_Call : constant Godot.Global_Scope.Error := Start_Decompression (Self => Self,
        Use_Deflate => Use_Deflate, Buffer_Size => Buffer_Size);
   begin
      if Godot.Global_Scope."/=" (Status_Of_Call, Godot.Global_Scope.OK) then
         raise Godot_Error with "StreamPeerGZIP.start_decompression: " & Status_Of_Call'Image;
      end if;
   end Start_Decompression;

   Finish_Bind : Runtime.Method_Cache;

   function Finish (Self : Godot.StreamPeerGZIP.StreamPeerGZIP) return Godot.Global_Scope.Error is
      Result : aliased Interfaces.Integer_64 := 0;
   begin
      Runtime.Call (Finish_Bind, "StreamPeerGZIP", "finish", 166280745, Runtime.Not_Null (Godot.Handle (Self)),
         Runtime.NO_ARGUMENTS, Result'Address);
      return Godot.Global_Scope.Error'Enum_Val (Result);
   end Finish;

   procedure Finish (Self : Godot.StreamPeerGZIP.StreamPeerGZIP) is
      Status_Of_Call : constant Godot.Global_Scope.Error := Finish (Self => Self);
   begin
      if Godot.Global_Scope."/=" (Status_Of_Call, Godot.Global_Scope.OK) then
         raise Godot_Error with "StreamPeerGZIP.finish: " & Status_Of_Call'Image;
      end if;
   end Finish;

   Clear_Bind : Runtime.Method_Cache;

   procedure Clear (Self : Godot.StreamPeerGZIP.StreamPeerGZIP) is
   begin
      Runtime.Call (Clear_Bind, "StreamPeerGZIP", "clear", 3218959716, Runtime.Not_Null (Godot.Handle (Self)),
         Runtime.NO_ARGUMENTS, System.Null_Address);
   end Clear;

   package body Extension is


      procedure Register is
      begin
         Shared.Start_Class;
         Shared.Finish_Class;
      end Register;

   end Extension;

   procedure Register is
   begin
      Runtime.Register_Class ("StreamPeerGZIP", Godot.StreamPeerGZIP.StreamPeerGZIP'Tag, Make'Access, Counted => True);
   end Register;

begin
   Register;
end Godot.StreamPeerGZIP;
