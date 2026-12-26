--  GENERATED from extension_api.json by tools/generate.py. DO NOT EDIT.
--  Regenerate with: make generate

with Godot.Runtime;
with Interfaces;
with System;
with Ada.Unchecked_Deallocation;
with System.Address_To_Access_Conversions;
with Godot.Registry;

package body Godot.ZIPReader is

   pragma Warnings (Off, "use clause for type*");
   use type Interfaces.Integer_64;
   use type Interfaces.Unsigned_8;
   pragma Warnings (On, "use clause for type*");

   function Make (Handle : System.Address; Counted : Boolean) return Godot.Wrapper'Class is
   begin
      return Result : Godot.ZIPReader.ZIPReader do
         Godot.Wrapper (Result).Handle := Handle;
         Godot.Wrapper (Result).Counted := Counted;
      end return;
   end Make;

   function Create return ZIPReader'Class is
   begin
      return ZIPReader'Class (Runtime.Construct_Object ("ZIPReader", ZIPReader'Tag, Counted => True));
   end Create;

   Open_Bind : Runtime.Method_Cache;

   function Open (Self : Godot.ZIPReader.ZIPReader; Path : Godot.GString) return Godot.Global_Scope.Error is
      Result : aliased Interfaces.Integer_64 := 0;
   begin
      Runtime.Call (Open_Bind, "ZIPReader", "open", 166001499, Godot.Handle (Self), [Path.Value.Native'Address],
         Result'Address);
      return Godot.Global_Scope.Error'Enum_Val (Result);
   end Open;

   Close_Bind : Runtime.Method_Cache;

   function Close (Self : Godot.ZIPReader.ZIPReader) return Godot.Global_Scope.Error is
      Result : aliased Interfaces.Integer_64 := 0;
   begin
      Runtime.Call (Close_Bind, "ZIPReader", "close", 166280745, Godot.Handle (Self), Runtime.NO_ARGUMENTS,
         Result'Address);
      return Godot.Global_Scope.Error'Enum_Val (Result);
   end Close;

   Get_Files_Bind : Runtime.Method_Cache;

   function Get_Files (Self : Godot.ZIPReader.ZIPReader) return Godot.PackedStringArray is
      Result : aliased Godot.PackedStringArray;
   begin
      Runtime.Call (Get_Files_Bind, "ZIPReader", "get_files", 2981934095, Godot.Handle (Self), Runtime.NO_ARGUMENTS,
         Result.Value.Native'Address);
      return Result;
   end Get_Files;

   Read_File_Bind : Runtime.Method_Cache;

   function Read_File
     (Self           : Godot.ZIPReader.ZIPReader;
      Path           : Godot.GString;
      Case_Sensitive : Boolean := True) return Godot.PackedByteArray is
      Case_Sensitive_Argument : aliased constant Interfaces.Unsigned_8 := Boolean'Pos (Case_Sensitive);
      Result : aliased Godot.PackedByteArray;
   begin
      Runtime.Call (Read_File_Bind, "ZIPReader", "read_file", 740857591, Godot.Handle (Self),
         [Path.Value.Native'Address, Case_Sensitive_Argument'Address], Result.Value.Native'Address);
      return Result;
   end Read_File;

   File_Exists_Bind : Runtime.Method_Cache;

   function File_Exists
     (Self           : Godot.ZIPReader.ZIPReader;
      Path           : Godot.GString;
      Case_Sensitive : Boolean := True) return Boolean is
      Case_Sensitive_Argument : aliased constant Interfaces.Unsigned_8 := Boolean'Pos (Case_Sensitive);
      Result : aliased Interfaces.Unsigned_8 := 0;
   begin
      Runtime.Call (File_Exists_Bind, "ZIPReader", "file_exists", 35364943, Godot.Handle (Self),
         [Path.Value.Native'Address, Case_Sensitive_Argument'Address], Result'Address);
      return Result /= 0;
   end File_Exists;

   Get_Compression_Level_Bind : Runtime.Method_Cache;

   function Get_Compression_Level
     (Self           : Godot.ZIPReader.ZIPReader;
      Path           : Godot.GString;
      Case_Sensitive : Boolean := True) return Integer is
      Case_Sensitive_Argument : aliased constant Interfaces.Unsigned_8 := Boolean'Pos (Case_Sensitive);
      Result : aliased Interfaces.Integer_64 := 0;
   begin
      Runtime.Call (Get_Compression_Level_Bind, "ZIPReader", "get_compression_level", 3694577386, Godot.Handle (Self),
         [Path.Value.Native'Address, Case_Sensitive_Argument'Address], Result'Address);
      return Integer (Result);
   end Get_Compression_Level;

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
         Class := Registry.New_Class (Name, "ZIPReader", New_Instance'Unrestricted_Access,
           Free_Instance'Unrestricted_Access, Runs_In_Editor);
         Registry.Register (Class);
      end Register;

      function Get (Item : Godot.Wrapper'Class) return access Extended is
        (Conversions.To_Pointer (Registry.Instance_Of (Godot.Handle (Item), Class)));

   end Extension;

   procedure Register is
   begin
      Runtime.Register_Class ("ZIPReader", Godot.ZIPReader.ZIPReader'Tag, Make'Access);
   end Register;

begin
   Register;
end Godot.ZIPReader;
