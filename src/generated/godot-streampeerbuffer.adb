--  GENERATED from extension_api.json by tools/generate.py. DO NOT EDIT.
--  Regenerate with: make generate

with Godot.Runtime;
with Interfaces;
with System;
with Ada.Unchecked_Deallocation;
with System.Address_To_Access_Conversions;
with Godot.Registry;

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
      return StreamPeerBuffer'Class (Runtime.Construct_Object ("StreamPeerBuffer", StreamPeerBuffer'Tag,
        Counted => True));
   end Create;

   Seek_Bind : Runtime.Method_Cache;

   procedure Seek (Self : Godot.StreamPeerBuffer.StreamPeerBuffer; Position : Integer) is
      Position_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Position);
   begin
      Runtime.Call (Seek_Bind, "StreamPeerBuffer", "seek", 1286410249, Godot.Handle (Self),
         [Position_Argument'Address], System.Null_Address);
   end Seek;

   Get_Size_Bind : Runtime.Method_Cache;

   function Get_Size (Self : Godot.StreamPeerBuffer.StreamPeerBuffer) return Integer is
      Result : aliased Interfaces.Integer_64 := 0;
   begin
      Runtime.Call (Get_Size_Bind, "StreamPeerBuffer", "get_size", 3905245786, Godot.Handle (Self),
         Runtime.NO_ARGUMENTS, Result'Address);
      return Integer (Result);
   end Get_Size;

   Get_Position_Bind : Runtime.Method_Cache;

   function Get_Position (Self : Godot.StreamPeerBuffer.StreamPeerBuffer) return Integer is
      Result : aliased Interfaces.Integer_64 := 0;
   begin
      Runtime.Call (Get_Position_Bind, "StreamPeerBuffer", "get_position", 3905245786, Godot.Handle (Self),
         Runtime.NO_ARGUMENTS, Result'Address);
      return Integer (Result);
   end Get_Position;

   Resize_Bind : Runtime.Method_Cache;

   procedure Resize (Self : Godot.StreamPeerBuffer.StreamPeerBuffer; Size : Integer) is
      Size_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Size);
   begin
      Runtime.Call (Resize_Bind, "StreamPeerBuffer", "resize", 1286410249, Godot.Handle (Self),
         [Size_Argument'Address], System.Null_Address);
   end Resize;

   Set_Data_Array_Bind : Runtime.Method_Cache;

   procedure Set_Data_Array (Self : Godot.StreamPeerBuffer.StreamPeerBuffer; Data : Godot.PackedByteArray) is
   begin
      Runtime.Call (Set_Data_Array_Bind, "StreamPeerBuffer", "set_data_array", 2971499966, Godot.Handle (Self),
         [Data.Value.Native'Address], System.Null_Address);
   end Set_Data_Array;

   Get_Data_Array_Bind : Runtime.Method_Cache;

   function Get_Data_Array (Self : Godot.StreamPeerBuffer.StreamPeerBuffer) return Godot.PackedByteArray is
      Result : aliased Godot.PackedByteArray;
   begin
      Runtime.Call (Get_Data_Array_Bind, "StreamPeerBuffer", "get_data_array", 2362200018, Godot.Handle (Self),
         Runtime.NO_ARGUMENTS, Result.Value.Native'Address);
      return Result;
   end Get_Data_Array;

   Clear_Bind : Runtime.Method_Cache;

   procedure Clear (Self : Godot.StreamPeerBuffer.StreamPeerBuffer) is
   begin
      Runtime.Call (Clear_Bind, "StreamPeerBuffer", "clear", 3218959716, Godot.Handle (Self), Runtime.NO_ARGUMENTS,
         System.Null_Address);
   end Clear;

   Duplicate_Bind : Runtime.Method_Cache;

   function Duplicate
     (Self : Godot.StreamPeerBuffer.StreamPeerBuffer) return Godot.StreamPeerBuffer.StreamPeerBuffer'Class is
      Result : aliased System.Address := System.Null_Address;
   begin
      Runtime.Call (Duplicate_Bind, "StreamPeerBuffer", "duplicate", 2474064677, Godot.Handle (Self),
         Runtime.NO_ARGUMENTS, Result'Address);
      return Godot.StreamPeerBuffer.StreamPeerBuffer'Class (Runtime.Wrap (Result,
         Godot.StreamPeerBuffer.StreamPeerBuffer'Tag, Counted => True, Owned => True));
   end Duplicate;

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
         Class := Registry.New_Class (Name, "StreamPeerBuffer", New_Instance'Unrestricted_Access,
           Free_Instance'Unrestricted_Access, Runs_In_Editor);
         Registry.Register (Class);
      end Register;

      function Get (Item : Godot.Wrapper'Class) return access Extended is
        (Conversions.To_Pointer (Registry.Instance_Of (Godot.Handle (Item), Class)));

   end Extension;

   procedure Register is
   begin
      Runtime.Register_Class ("StreamPeerBuffer", Godot.StreamPeerBuffer.StreamPeerBuffer'Tag, Make'Access);
   end Register;

begin
   Register;
end Godot.StreamPeerBuffer;
