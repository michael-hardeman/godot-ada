--  GENERATED from extension_api.json by tools/generate.py. DO NOT EDIT.
--  Regenerate with: make generate

with Godot.Runtime;
with Interfaces;
with System;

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
      return ZIPReader'Class (Runtime.Construct_Object ("ZIPReader", ZIPReader'Tag));
   end Create;

   Open_Bind : Runtime.Method_Cache;

   function Open (Self : Godot.ZIPReader.ZIPReader; Path : Godot.GString) return Godot.Global_Scope.Error is
      Result : aliased Interfaces.Integer_64 := 0;
   begin
      Runtime.Call (Open_Bind, "ZIPReader", "open", 166001499, Runtime.Not_Null (Godot.Handle (Self)),
         [Path.Value.Native'Address], Result'Address);
      return Godot.Global_Scope.Error'Enum_Val (Result);
   end Open;

   procedure Open (Self : Godot.ZIPReader.ZIPReader; Path : Godot.GString) is
      Status_Of_Call : constant Godot.Global_Scope.Error := Open (Self => Self, Path => Path);
   begin
      if Godot.Global_Scope."/=" (Status_Of_Call, Godot.Global_Scope.OK) then
         raise Godot_Error with "ZIPReader.open: " & Status_Of_Call'Image;
      end if;
   end Open;

   Close_Bind : Runtime.Method_Cache;

   function Close (Self : Godot.ZIPReader.ZIPReader) return Godot.Global_Scope.Error is
      Result : aliased Interfaces.Integer_64 := 0;
   begin
      Runtime.Call (Close_Bind, "ZIPReader", "close", 166280745, Runtime.Not_Null (Godot.Handle (Self)),
         Runtime.NO_ARGUMENTS, Result'Address);
      return Godot.Global_Scope.Error'Enum_Val (Result);
   end Close;

   procedure Close (Self : Godot.ZIPReader.ZIPReader) is
      Status_Of_Call : constant Godot.Global_Scope.Error := Close (Self => Self);
   begin
      if Godot.Global_Scope."/=" (Status_Of_Call, Godot.Global_Scope.OK) then
         raise Godot_Error with "ZIPReader.close: " & Status_Of_Call'Image;
      end if;
   end Close;

   Get_Files_Bind : Runtime.Method_Cache;

   function Get_Files (Self : Godot.ZIPReader.ZIPReader) return Godot.PackedStringArray is
      Result : aliased Godot.PackedStringArray;
   begin
      Runtime.Call (Get_Files_Bind, "ZIPReader", "get_files", 2981934095, Runtime.Not_Null (Godot.Handle (Self)),
         Runtime.NO_ARGUMENTS, Result.Value.Native'Address);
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
      Runtime.Call (Read_File_Bind, "ZIPReader", "read_file", 740857591, Runtime.Not_Null (Godot.Handle (Self)),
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
      Runtime.Call (File_Exists_Bind, "ZIPReader", "file_exists", 35364943, Runtime.Not_Null (Godot.Handle (Self)),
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
      Runtime.Call (Get_Compression_Level_Bind, "ZIPReader", "get_compression_level", 3694577386,
         Runtime.Not_Null (Godot.Handle (Self)), [Path.Value.Native'Address, Case_Sensitive_Argument'Address],
         Result'Address);
      return Integer (Result);
   end Get_Compression_Level;

   package body Extension is


      procedure Register is
      begin
         Shared.Start_Class;
         Shared.Finish_Class;
      end Register;

   end Extension;

   procedure Register is
   begin
      Runtime.Register_Class ("ZIPReader", Godot.ZIPReader.ZIPReader'Tag, Make'Access, Counted => True);
   end Register;

begin
   Register;
end Godot.ZIPReader;
