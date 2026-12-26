--  GENERATED from extension_api.json by tools/generate.py. DO NOT EDIT.
--  Regenerate with: make generate

with Godot.Runtime;
with Interfaces;
with System;

package body Godot.StreamPeerBuffer is

   pragma Warnings (Off, "use clause for type*");
   use type Interfaces.Integer_64;
   use type Interfaces.Unsigned_8;
   pragma Warnings (On, "use clause for type*");

   function Make (Handle : System.Address; Counted : Boolean) return Godot.Wrapper'Class is
   begin
      return Result : Godot.StreamPeerBuffer.StreamPeerBuffer do
         Godot.Wrapper (Result).Handle := Handle;
         Godot.Wrapper (Result).Counted := Counted;
      end return;
   end Make;

   function Create return StreamPeerBuffer'Class is
   begin
      return StreamPeerBuffer'Class (Runtime.Construct_Object ("StreamPeerBuffer", StreamPeerBuffer'Tag));
   end Create;

   Seek_Bind : Runtime.Method_Cache;

   procedure Seek (Self : Godot.StreamPeerBuffer.StreamPeerBuffer; Position : Integer) is
      Position_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Position);
   begin
      Runtime.Call (Seek_Bind, "StreamPeerBuffer", "seek", 1286410249, Runtime.Not_Null (Godot.Handle (Self)),
         [Position_Argument'Address], System.Null_Address);
   end Seek;

   Get_Size_Bind : Runtime.Method_Cache;

   function Get_Size (Self : Godot.StreamPeerBuffer.StreamPeerBuffer) return Integer is
      Result : aliased Interfaces.Integer_64 := 0;
   begin
      Runtime.Call (Get_Size_Bind, "StreamPeerBuffer", "get_size", 3905245786, Runtime.Not_Null (Godot.Handle (Self)),
         Runtime.NO_ARGUMENTS, Result'Address);
      return Integer (Result);
   end Get_Size;

   Get_Position_Bind : Runtime.Method_Cache;

   function Get_Position (Self : Godot.StreamPeerBuffer.StreamPeerBuffer) return Integer is
      Result : aliased Interfaces.Integer_64 := 0;
   begin
      Runtime.Call (Get_Position_Bind, "StreamPeerBuffer", "get_position", 3905245786,
         Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, Result'Address);
      return Integer (Result);
   end Get_Position;

   Resize_Bind : Runtime.Method_Cache;

   procedure Resize (Self : Godot.StreamPeerBuffer.StreamPeerBuffer; Size : Integer) is
      Size_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Size);
   begin
      Runtime.Call (Resize_Bind, "StreamPeerBuffer", "resize", 1286410249, Runtime.Not_Null (Godot.Handle (Self)),
         [Size_Argument'Address], System.Null_Address);
   end Resize;

   Set_Data_Array_Bind : Runtime.Method_Cache;

   procedure Set_Data_Array (Self : Godot.StreamPeerBuffer.StreamPeerBuffer; Data : Godot.PackedByteArray) is
   begin
      Runtime.Call (Set_Data_Array_Bind, "StreamPeerBuffer", "set_data_array", 2971499966,
         Runtime.Not_Null (Godot.Handle (Self)), [Data.Value.Native'Address], System.Null_Address);
   end Set_Data_Array;

   Get_Data_Array_Bind : Runtime.Method_Cache;

   function Get_Data_Array (Self : Godot.StreamPeerBuffer.StreamPeerBuffer) return Godot.PackedByteArray is
      Result : aliased Godot.PackedByteArray;
   begin
      Runtime.Call (Get_Data_Array_Bind, "StreamPeerBuffer", "get_data_array", 2362200018,
         Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, Result.Value.Native'Address);
      return Result;
   end Get_Data_Array;

   Clear_Bind : Runtime.Method_Cache;

   procedure Clear (Self : Godot.StreamPeerBuffer.StreamPeerBuffer) is
   begin
      Runtime.Call (Clear_Bind, "StreamPeerBuffer", "clear", 3218959716, Runtime.Not_Null (Godot.Handle (Self)),
         Runtime.NO_ARGUMENTS, System.Null_Address);
   end Clear;

   Duplicate_Bind : Runtime.Method_Cache;

   function Duplicate
     (Self : Godot.StreamPeerBuffer.StreamPeerBuffer) return Godot.StreamPeerBuffer.StreamPeerBuffer'Class is
      Result : aliased System.Address := System.Null_Address;
   begin
      Runtime.Call (Duplicate_Bind, "StreamPeerBuffer", "duplicate", 2474064677,
         Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, Result'Address);
      return Godot.StreamPeerBuffer.StreamPeerBuffer'Class (Runtime.Wrap (Result,
         Godot.StreamPeerBuffer.StreamPeerBuffer'Tag, Owned => True));
   end Duplicate;

   package body Extension is


      procedure Register is
      begin
         Shared.Start_Class;
         Shared.Finish_Class;
      end Register;

   end Extension;

   procedure Register is
   begin
      Runtime.Register_Class ("StreamPeerBuffer", Godot.StreamPeerBuffer.StreamPeerBuffer'Tag, Make'Access,
        Counted => True);
   end Register;

begin
   Register;
end Godot.StreamPeerBuffer;
