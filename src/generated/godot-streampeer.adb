--  GENERATED from extension_api.json by tools/generate.py. DO NOT EDIT.
--  Regenerate with: make generate

with Godot.Runtime;
with System;
with Ada.Unchecked_Deallocation;
with System.Address_To_Access_Conversions;
with Godot.Registry;

package body Godot.StreamPeer is

   pragma Warnings (Off, "use clause for type*");
   use type Interfaces.Integer_64;
   use type Interfaces.Unsigned_8;
   pragma Warnings (On, "use clause for type*");

   function Make (Handle : System.Address; Counted : Boolean) return Godot.Wrapper'Class is
   begin
      return Result : Godot.StreamPeer.StreamPeer do
         Godot.Wrapper (Result).Handle := Handle;
         Godot.Wrapper (Result).Counted := Counted;
      end return;
   end Make;

   Put_Data_Bind : Runtime.Method_Cache;

   function Put_Data
     (Self : Godot.StreamPeer.StreamPeer;
      Data : Godot.PackedByteArray) return Godot.Global_Scope.Error is
      Result : aliased Interfaces.Integer_64 := 0;
   begin
      Runtime.Call (Put_Data_Bind, "StreamPeer", "put_data", 680677267, Godot.Handle (Self),
         [Data.Value.Native'Address], Result'Address);
      return Godot.Global_Scope.Error'Enum_Val (Result);
   end Put_Data;

   Put_Partial_Data_Bind : Runtime.Method_Cache;

   function Put_Partial_Data (Self : Godot.StreamPeer.StreamPeer; Data : Godot.PackedByteArray) return Godot.GArray is
      Result : aliased Godot.GArray;
   begin
      Runtime.Call (Put_Partial_Data_Bind, "StreamPeer", "put_partial_data", 2934048347, Godot.Handle (Self),
         [Data.Value.Native'Address], Result.Value.Native'Address);
      return Result;
   end Put_Partial_Data;

   Get_Data_Bind : Runtime.Method_Cache;

   function Get_Data (Self : Godot.StreamPeer.StreamPeer; Bytes : Integer) return Godot.GArray is
      Bytes_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Bytes);
      Result : aliased Godot.GArray;
   begin
      Runtime.Call (Get_Data_Bind, "StreamPeer", "get_data", 1171824711, Godot.Handle (Self),
         [Bytes_Argument'Address], Result.Value.Native'Address);
      return Result;
   end Get_Data;

   Get_Partial_Data_Bind : Runtime.Method_Cache;

   function Get_Partial_Data (Self : Godot.StreamPeer.StreamPeer; Bytes : Integer) return Godot.GArray is
      Bytes_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Bytes);
      Result : aliased Godot.GArray;
   begin
      Runtime.Call (Get_Partial_Data_Bind, "StreamPeer", "get_partial_data", 1171824711, Godot.Handle (Self),
         [Bytes_Argument'Address], Result.Value.Native'Address);
      return Result;
   end Get_Partial_Data;

   Get_Available_Bytes_Bind : Runtime.Method_Cache;

   function Get_Available_Bytes (Self : Godot.StreamPeer.StreamPeer) return Integer is
      Result : aliased Interfaces.Integer_64 := 0;
   begin
      Runtime.Call (Get_Available_Bytes_Bind, "StreamPeer", "get_available_bytes", 3905245786, Godot.Handle (Self),
         Runtime.NO_ARGUMENTS, Result'Address);
      return Integer (Result);
   end Get_Available_Bytes;

   Set_Big_Endian_Bind : Runtime.Method_Cache;

   procedure Set_Big_Endian (Self : Godot.StreamPeer.StreamPeer; Enable : Boolean) is
      Enable_Argument : aliased constant Interfaces.Unsigned_8 := Boolean'Pos (Enable);
   begin
      Runtime.Call (Set_Big_Endian_Bind, "StreamPeer", "set_big_endian", 2586408642, Godot.Handle (Self),
         [Enable_Argument'Address], System.Null_Address);
   end Set_Big_Endian;

   Is_Big_Endian_Enabled_Bind : Runtime.Method_Cache;

   function Is_Big_Endian_Enabled (Self : Godot.StreamPeer.StreamPeer) return Boolean is
      Result : aliased Interfaces.Unsigned_8 := 0;
   begin
      Runtime.Call (Is_Big_Endian_Enabled_Bind, "StreamPeer", "is_big_endian_enabled", 36873697, Godot.Handle (Self),
         Runtime.NO_ARGUMENTS, Result'Address);
      return Result /= 0;
   end Is_Big_Endian_Enabled;

   Put_8_Bind : Runtime.Method_Cache;

   procedure Put_8 (Self : Godot.StreamPeer.StreamPeer; Value : Interfaces.Integer_8) is
      Value_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Value);
   begin
      Runtime.Call (Put_8_Bind, "StreamPeer", "put_8", 1286410249, Godot.Handle (Self), [Value_Argument'Address],
         System.Null_Address);
   end Put_8;

   Put_U_8_Bind : Runtime.Method_Cache;

   procedure Put_U_8 (Self : Godot.StreamPeer.StreamPeer; Value : Interfaces.Unsigned_8) is
      Value_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Value);
   begin
      Runtime.Call (Put_U_8_Bind, "StreamPeer", "put_u8", 1286410249, Godot.Handle (Self), [Value_Argument'Address],
         System.Null_Address);
   end Put_U_8;

   Put_16_Bind : Runtime.Method_Cache;

   procedure Put_16 (Self : Godot.StreamPeer.StreamPeer; Value : Interfaces.Integer_16) is
      Value_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Value);
   begin
      Runtime.Call (Put_16_Bind, "StreamPeer", "put_16", 1286410249, Godot.Handle (Self), [Value_Argument'Address],
         System.Null_Address);
   end Put_16;

   Put_U_16_Bind : Runtime.Method_Cache;

   procedure Put_U_16 (Self : Godot.StreamPeer.StreamPeer; Value : Interfaces.Unsigned_16) is
      Value_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Value);
   begin
      Runtime.Call (Put_U_16_Bind, "StreamPeer", "put_u16", 1286410249, Godot.Handle (Self), [Value_Argument'Address],
         System.Null_Address);
   end Put_U_16;

   Put_32_Bind : Runtime.Method_Cache;

   procedure Put_32 (Self : Godot.StreamPeer.StreamPeer; Value : Integer) is
      Value_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Value);
   begin
      Runtime.Call (Put_32_Bind, "StreamPeer", "put_32", 1286410249, Godot.Handle (Self), [Value_Argument'Address],
         System.Null_Address);
   end Put_32;

   Put_U_32_Bind : Runtime.Method_Cache;

   procedure Put_U_32 (Self : Godot.StreamPeer.StreamPeer; Value : Interfaces.Unsigned_32) is
      Value_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Value);
   begin
      Runtime.Call (Put_U_32_Bind, "StreamPeer", "put_u32", 1286410249, Godot.Handle (Self), [Value_Argument'Address],
         System.Null_Address);
   end Put_U_32;

   Put_64_Bind : Runtime.Method_Cache;

   procedure Put_64 (Self : Godot.StreamPeer.StreamPeer; Value : Long_Long_Integer) is
      Value_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Value);
   begin
      Runtime.Call (Put_64_Bind, "StreamPeer", "put_64", 1286410249, Godot.Handle (Self), [Value_Argument'Address],
         System.Null_Address);
   end Put_64;

   Put_U_64_Bind : Runtime.Method_Cache;

   procedure Put_U_64 (Self : Godot.StreamPeer.StreamPeer; Value : Interfaces.Unsigned_64) is
      Value_Argument : aliased constant Interfaces.Integer_64 := Runtime.To_Integer_64 (Value);
   begin
      Runtime.Call (Put_U_64_Bind, "StreamPeer", "put_u64", 1286410249, Godot.Handle (Self), [Value_Argument'Address],
         System.Null_Address);
   end Put_U_64;

   Put_Half_Bind : Runtime.Method_Cache;

   procedure Put_Half (Self : Godot.StreamPeer.StreamPeer; Value : Float) is
      Value_Argument : aliased constant Long_Float := Long_Float (Value);
   begin
      Runtime.Call (Put_Half_Bind, "StreamPeer", "put_half", 373806689, Godot.Handle (Self), [Value_Argument'Address],
         System.Null_Address);
   end Put_Half;

   Put_Float_Bind : Runtime.Method_Cache;

   procedure Put_Float (Self : Godot.StreamPeer.StreamPeer; Value : Float) is
      Value_Argument : aliased constant Long_Float := Long_Float (Value);
   begin
      Runtime.Call (Put_Float_Bind, "StreamPeer", "put_float", 373806689, Godot.Handle (Self),
         [Value_Argument'Address], System.Null_Address);
   end Put_Float;

   Put_Double_Bind : Runtime.Method_Cache;

   procedure Put_Double (Self : Godot.StreamPeer.StreamPeer; Value : Long_Float) is
      Value_Argument : aliased constant Long_Float := Value;
   begin
      Runtime.Call (Put_Double_Bind, "StreamPeer", "put_double", 373806689, Godot.Handle (Self),
         [Value_Argument'Address], System.Null_Address);
   end Put_Double;

   Put_String_Bind : Runtime.Method_Cache;

   procedure Put_String (Self : Godot.StreamPeer.StreamPeer; Value : Godot.GString) is
   begin
      Runtime.Call (Put_String_Bind, "StreamPeer", "put_string", 83702148, Godot.Handle (Self),
         [Value.Value.Native'Address], System.Null_Address);
   end Put_String;

   Put_Utf_8_String_Bind : Runtime.Method_Cache;

   procedure Put_Utf_8_String (Self : Godot.StreamPeer.StreamPeer; Value : Godot.GString) is
   begin
      Runtime.Call (Put_Utf_8_String_Bind, "StreamPeer", "put_utf8_string", 83702148, Godot.Handle (Self),
         [Value.Value.Native'Address], System.Null_Address);
   end Put_Utf_8_String;

   Put_Var_Bind : Runtime.Method_Cache;

   procedure Put_Var
     (Self         : Godot.StreamPeer.StreamPeer;
      Value        : Godot.Variant;
      Full_Objects : Boolean := False) is
      Full_Objects_Argument : aliased constant Interfaces.Unsigned_8 := Boolean'Pos (Full_Objects);
   begin
      Runtime.Call (Put_Var_Bind, "StreamPeer", "put_var", 738511890, Godot.Handle (Self),
         [Value.Value.Native'Address, Full_Objects_Argument'Address], System.Null_Address);
   end Put_Var;

   Get_8_Bind : Runtime.Method_Cache;

   function Get_8 (Self : Godot.StreamPeer.StreamPeer) return Interfaces.Integer_8 is
      Result : aliased Interfaces.Integer_64 := 0;
   begin
      Runtime.Call (Get_8_Bind, "StreamPeer", "get_8", 2455072627, Godot.Handle (Self), Runtime.NO_ARGUMENTS,
         Result'Address);
      return Interfaces.Integer_8 (Result);
   end Get_8;

   Get_U_8_Bind : Runtime.Method_Cache;

   function Get_U_8 (Self : Godot.StreamPeer.StreamPeer) return Interfaces.Unsigned_8 is
      Result : aliased Interfaces.Integer_64 := 0;
   begin
      Runtime.Call (Get_U_8_Bind, "StreamPeer", "get_u8", 2455072627, Godot.Handle (Self), Runtime.NO_ARGUMENTS,
         Result'Address);
      return Interfaces.Unsigned_8 (Result);
   end Get_U_8;

   Get_16_Bind : Runtime.Method_Cache;

   function Get_16 (Self : Godot.StreamPeer.StreamPeer) return Interfaces.Integer_16 is
      Result : aliased Interfaces.Integer_64 := 0;
   begin
      Runtime.Call (Get_16_Bind, "StreamPeer", "get_16", 2455072627, Godot.Handle (Self), Runtime.NO_ARGUMENTS,
         Result'Address);
      return Interfaces.Integer_16 (Result);
   end Get_16;

   Get_U_16_Bind : Runtime.Method_Cache;

   function Get_U_16 (Self : Godot.StreamPeer.StreamPeer) return Interfaces.Unsigned_16 is
      Result : aliased Interfaces.Integer_64 := 0;
   begin
      Runtime.Call (Get_U_16_Bind, "StreamPeer", "get_u16", 2455072627, Godot.Handle (Self), Runtime.NO_ARGUMENTS,
         Result'Address);
      return Interfaces.Unsigned_16 (Result);
   end Get_U_16;

   Get_32_Bind : Runtime.Method_Cache;

   function Get_32 (Self : Godot.StreamPeer.StreamPeer) return Integer is
      Result : aliased Interfaces.Integer_64 := 0;
   begin
      Runtime.Call (Get_32_Bind, "StreamPeer", "get_32", 2455072627, Godot.Handle (Self), Runtime.NO_ARGUMENTS,
         Result'Address);
      return Integer (Result);
   end Get_32;

   Get_U_32_Bind : Runtime.Method_Cache;

   function Get_U_32 (Self : Godot.StreamPeer.StreamPeer) return Interfaces.Unsigned_32 is
      Result : aliased Interfaces.Integer_64 := 0;
   begin
      Runtime.Call (Get_U_32_Bind, "StreamPeer", "get_u32", 2455072627, Godot.Handle (Self), Runtime.NO_ARGUMENTS,
         Result'Address);
      return Interfaces.Unsigned_32 (Result);
   end Get_U_32;

   Get_64_Bind : Runtime.Method_Cache;

   function Get_64 (Self : Godot.StreamPeer.StreamPeer) return Long_Long_Integer is
      Result : aliased Interfaces.Integer_64 := 0;
   begin
      Runtime.Call (Get_64_Bind, "StreamPeer", "get_64", 2455072627, Godot.Handle (Self), Runtime.NO_ARGUMENTS,
         Result'Address);
      return Long_Long_Integer (Result);
   end Get_64;

   Get_U_64_Bind : Runtime.Method_Cache;

   function Get_U_64 (Self : Godot.StreamPeer.StreamPeer) return Interfaces.Unsigned_64 is
      Result : aliased Interfaces.Integer_64 := 0;
   begin
      Runtime.Call (Get_U_64_Bind, "StreamPeer", "get_u64", 2455072627, Godot.Handle (Self), Runtime.NO_ARGUMENTS,
         Result'Address);
      return Runtime.To_Unsigned_64 (Result);
   end Get_U_64;

   Get_Half_Bind : Runtime.Method_Cache;

   function Get_Half (Self : Godot.StreamPeer.StreamPeer) return Float is
      Result : aliased Long_Float := 0.0;
   begin
      Runtime.Call (Get_Half_Bind, "StreamPeer", "get_half", 191475506, Godot.Handle (Self), Runtime.NO_ARGUMENTS,
         Result'Address);
      return Float (Result);
   end Get_Half;

   Get_Float_Bind : Runtime.Method_Cache;

   function Get_Float (Self : Godot.StreamPeer.StreamPeer) return Float is
      Result : aliased Long_Float := 0.0;
   begin
      Runtime.Call (Get_Float_Bind, "StreamPeer", "get_float", 191475506, Godot.Handle (Self), Runtime.NO_ARGUMENTS,
         Result'Address);
      return Float (Result);
   end Get_Float;

   Get_Double_Bind : Runtime.Method_Cache;

   function Get_Double (Self : Godot.StreamPeer.StreamPeer) return Long_Float is
      Result : aliased Long_Float := 0.0;
   begin
      Runtime.Call (Get_Double_Bind, "StreamPeer", "get_double", 191475506, Godot.Handle (Self), Runtime.NO_ARGUMENTS,
         Result'Address);
      return Result;
   end Get_Double;

   Get_String_Bind : Runtime.Method_Cache;

   function Get_String (Self : Godot.StreamPeer.StreamPeer; Bytes : Integer := -1) return Godot.GString is
      Bytes_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Bytes);
      Result : aliased Godot.GString;
   begin
      Runtime.Call (Get_String_Bind, "StreamPeer", "get_string", 2309358862, Godot.Handle (Self),
         [Bytes_Argument'Address], Result.Value.Native'Address);
      return Result;
   end Get_String;

   Get_Utf_8_String_Bind : Runtime.Method_Cache;

   function Get_Utf_8_String (Self : Godot.StreamPeer.StreamPeer; Bytes : Integer := -1) return Godot.GString is
      Bytes_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Bytes);
      Result : aliased Godot.GString;
   begin
      Runtime.Call (Get_Utf_8_String_Bind, "StreamPeer", "get_utf8_string", 2309358862, Godot.Handle (Self),
         [Bytes_Argument'Address], Result.Value.Native'Address);
      return Result;
   end Get_Utf_8_String;

   Get_Var_Bind : Runtime.Method_Cache;

   function Get_Var (Self : Godot.StreamPeer.StreamPeer; Allow_Objects : Boolean := False) return Godot.Variant is
      Allow_Objects_Argument : aliased constant Interfaces.Unsigned_8 := Boolean'Pos (Allow_Objects);
      Result : aliased Godot.Variant;
   begin
      Runtime.Call (Get_Var_Bind, "StreamPeer", "get_var", 3442865206, Godot.Handle (Self),
         [Allow_Objects_Argument'Address], Result.Value.Native'Address);
      return Result;
   end Get_Var;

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
         Class := Registry.New_Class (Name, "StreamPeer", New_Instance'Unrestricted_Access,
           Free_Instance'Unrestricted_Access, Runs_In_Editor);
         Registry.Register (Class);
      end Register;

      function Get (Item : Godot.Wrapper'Class) return access Extended is
        (Conversions.To_Pointer (Registry.Instance_Of (Godot.Handle (Item), Class)));

   end Extension;

   procedure Register is
   begin
      Runtime.Register_Class ("StreamPeer", Godot.StreamPeer.StreamPeer'Tag, Make'Access);
   end Register;

begin
   Register;
end Godot.StreamPeer;
