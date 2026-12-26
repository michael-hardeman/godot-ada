--  GENERATED from extension_api.json by tools/generate.py. DO NOT EDIT.
--  Regenerate with: make generate

with Godot.Runtime;
with System;
with Ada.Unchecked_Deallocation;
with System.Address_To_Access_Conversions;
with Godot.Registry;

package body Godot.FileAccess is

   pragma Warnings (Off, "use clause for type*");
   use type Interfaces.Integer_64;
   use type Interfaces.Unsigned_8;
   pragma Warnings (On, "use clause for type*");

   function Make (Handle : System.Address; Counted : Boolean) return Godot.Wrapper'Class is
   begin
      return Result : Godot.FileAccess.FileAccess do
         Godot.Wrapper (Result).Handle := Handle;
         Godot.Wrapper (Result).Counted := Counted;
      end return;
   end Make;

   Open_Bind : Runtime.Method_Cache;

   function Open (Path : Godot.GString; Flags : Godot.FileAccess.ModeFlags) return Godot.FileAccess.FileAccess'Class is
      Flags_Argument : aliased constant Interfaces.Integer_64 := Godot.FileAccess.ModeFlags'Enum_Rep (Flags);
      Result : aliased System.Address := System.Null_Address;
   begin
      Runtime.Call (Open_Bind, "FileAccess", "open", 1247358404, System.Null_Address, [Path.Value.Native'Address,
         Flags_Argument'Address], Result'Address);
      return Godot.FileAccess.FileAccess'Class (Runtime.Wrap (Result, Godot.FileAccess.FileAccess'Tag, Owned => True));
   end Open;

   Open_Encrypted_Bind : Runtime.Method_Cache;

   function Open_Encrypted
     (Path       : Godot.GString;
      Mode_Flags : Godot.FileAccess.ModeFlags;
      Key        : Godot.PackedByteArray;
      Iv         : Godot.PackedByteArray := Godot.Empty) return Godot.FileAccess.FileAccess'Class is
      Mode_Flags_Argument : aliased constant Interfaces.Integer_64 := Godot.FileAccess.ModeFlags'Enum_Rep (Mode_Flags);
      Result : aliased System.Address := System.Null_Address;
   begin
      Runtime.Call (Open_Encrypted_Bind, "FileAccess", "open_encrypted", 788003459, System.Null_Address,
         [Path.Value.Native'Address, Mode_Flags_Argument'Address, Key.Value.Native'Address, Iv.Value.Native'Address],
         Result'Address);
      return Godot.FileAccess.FileAccess'Class (Runtime.Wrap (Result, Godot.FileAccess.FileAccess'Tag, Owned => True));
   end Open_Encrypted;

   Open_Encrypted_With_Pass_Bind : Runtime.Method_Cache;

   function Open_Encrypted_With_Pass
     (Path       : Godot.GString;
      Mode_Flags : Godot.FileAccess.ModeFlags;
      Pass       : Godot.GString) return Godot.FileAccess.FileAccess'Class is
      Mode_Flags_Argument : aliased constant Interfaces.Integer_64 := Godot.FileAccess.ModeFlags'Enum_Rep (Mode_Flags);
      Result : aliased System.Address := System.Null_Address;
   begin
      Runtime.Call (Open_Encrypted_With_Pass_Bind, "FileAccess", "open_encrypted_with_pass", 790283377,
         System.Null_Address, [Path.Value.Native'Address, Mode_Flags_Argument'Address, Pass.Value.Native'Address],
         Result'Address);
      return Godot.FileAccess.FileAccess'Class (Runtime.Wrap (Result, Godot.FileAccess.FileAccess'Tag, Owned => True));
   end Open_Encrypted_With_Pass;

   Open_Compressed_Bind : Runtime.Method_Cache;

   function Open_Compressed
     (Path             : Godot.GString;
      Mode_Flags       : Godot.FileAccess.ModeFlags;
      Compression_Mode : Godot.FileAccess.CompressionMode := Godot.FileAccess.COMPRESSION_FASTLZ)
     return Godot.FileAccess.FileAccess'Class is
      Mode_Flags_Argument : aliased constant Interfaces.Integer_64 := Godot.FileAccess.ModeFlags'Enum_Rep (Mode_Flags);
      Compression_Mode_Argument : aliased constant Interfaces.Integer_64 :=
        Godot.FileAccess.CompressionMode'Enum_Rep (Compression_Mode);
      Result : aliased System.Address := System.Null_Address;
   begin
      Runtime.Call (Open_Compressed_Bind, "FileAccess", "open_compressed", 3686439335, System.Null_Address,
         [Path.Value.Native'Address, Mode_Flags_Argument'Address, Compression_Mode_Argument'Address], Result'Address);
      return Godot.FileAccess.FileAccess'Class (Runtime.Wrap (Result, Godot.FileAccess.FileAccess'Tag, Owned => True));
   end Open_Compressed;

   Get_Open_Error_Bind : Runtime.Method_Cache;

   function Get_Open_Error return Godot.Global_Scope.Error is
      Result : aliased Interfaces.Integer_64 := 0;
   begin
      Runtime.Call (Get_Open_Error_Bind, "FileAccess", "get_open_error", 166280745, System.Null_Address,
         Runtime.NO_ARGUMENTS, Result'Address);
      return Godot.Global_Scope.Error'Enum_Val (Result);
   end Get_Open_Error;

   procedure Get_Open_Error is
      Status_Of_Call : constant Godot.Global_Scope.Error := Get_Open_Error;
   begin
      if Godot.Global_Scope."/=" (Status_Of_Call, Godot.Global_Scope.OK) then
         raise Godot_Error with "FileAccess.get_open_error: " & Status_Of_Call'Image;
      end if;
   end Get_Open_Error;

   Create_Temp_Bind : Runtime.Method_Cache;

   function Create_Temp
     (Mode_Flags : Godot.FileAccess.ModeFlags;
      Prefix     : Godot.GString := "";
      Extension  : Godot.GString := "";
      Keep       : Boolean := False) return Godot.FileAccess.FileAccess'Class is
      Mode_Flags_Argument : aliased constant Interfaces.Integer_64 := Godot.FileAccess.ModeFlags'Enum_Rep (Mode_Flags);
      Keep_Argument : aliased constant Interfaces.Unsigned_8 := Boolean'Pos (Keep);
      Result : aliased System.Address := System.Null_Address;
   begin
      Runtime.Call (Create_Temp_Bind, "FileAccess", "create_temp", 171914364, System.Null_Address,
         [Mode_Flags_Argument'Address, Prefix.Value.Native'Address, Extension.Value.Native'Address,
         Keep_Argument'Address], Result'Address);
      return Godot.FileAccess.FileAccess'Class (Runtime.Wrap (Result, Godot.FileAccess.FileAccess'Tag, Owned => True));
   end Create_Temp;

   Get_File_As_Bytes_Bind : Runtime.Method_Cache;

   function Get_File_As_Bytes (Path : Godot.GString) return Godot.PackedByteArray is
      Result : aliased Godot.PackedByteArray;
   begin
      Runtime.Call (Get_File_As_Bytes_Bind, "FileAccess", "get_file_as_bytes", 659035735, System.Null_Address,
         [Path.Value.Native'Address], Result.Value.Native'Address);
      return Result;
   end Get_File_As_Bytes;

   Get_File_As_String_Bind : Runtime.Method_Cache;

   function Get_File_As_String (Path : Godot.GString) return Godot.GString is
      Result : aliased Godot.GString;
   begin
      Runtime.Call (Get_File_As_String_Bind, "FileAccess", "get_file_as_string", 1703090593, System.Null_Address,
         [Path.Value.Native'Address], Result.Value.Native'Address);
      return Result;
   end Get_File_As_String;

   Resize_Bind : Runtime.Method_Cache;

   function Resize (Self : Godot.FileAccess.FileAccess; Length : Long_Long_Integer) return Godot.Global_Scope.Error is
      Length_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Length);
      Result : aliased Interfaces.Integer_64 := 0;
   begin
      Runtime.Call (Resize_Bind, "FileAccess", "resize", 844576869, Runtime.Not_Null (Godot.Handle (Self)),
         [Length_Argument'Address], Result'Address);
      return Godot.Global_Scope.Error'Enum_Val (Result);
   end Resize;

   procedure Resize (Self : Godot.FileAccess.FileAccess; Length : Long_Long_Integer) is
      Status_Of_Call : constant Godot.Global_Scope.Error := Resize (Self => Self, Length => Length);
   begin
      if Godot.Global_Scope."/=" (Status_Of_Call, Godot.Global_Scope.OK) then
         raise Godot_Error with "FileAccess.resize: " & Status_Of_Call'Image;
      end if;
   end Resize;

   Flush_Bind : Runtime.Method_Cache;

   procedure Flush (Self : Godot.FileAccess.FileAccess) is
   begin
      Runtime.Call (Flush_Bind, "FileAccess", "flush", 3218959716, Runtime.Not_Null (Godot.Handle (Self)),
         Runtime.NO_ARGUMENTS, System.Null_Address);
   end Flush;

   Get_Path_Bind : Runtime.Method_Cache;

   function Get_Path (Self : Godot.FileAccess.FileAccess) return Godot.GString is
      Result : aliased Godot.GString;
   begin
      Runtime.Call (Get_Path_Bind, "FileAccess", "get_path", 201670096, Runtime.Not_Null (Godot.Handle (Self)),
         Runtime.NO_ARGUMENTS, Result.Value.Native'Address);
      return Result;
   end Get_Path;

   Get_Path_Absolute_Bind : Runtime.Method_Cache;

   function Get_Path_Absolute (Self : Godot.FileAccess.FileAccess) return Godot.GString is
      Result : aliased Godot.GString;
   begin
      Runtime.Call (Get_Path_Absolute_Bind, "FileAccess", "get_path_absolute", 201670096,
         Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, Result.Value.Native'Address);
      return Result;
   end Get_Path_Absolute;

   Is_Open_Bind : Runtime.Method_Cache;

   function Is_Open (Self : Godot.FileAccess.FileAccess) return Boolean is
      Result : aliased Interfaces.Unsigned_8 := 0;
   begin
      Runtime.Call (Is_Open_Bind, "FileAccess", "is_open", 36873697, Runtime.Not_Null (Godot.Handle (Self)),
         Runtime.NO_ARGUMENTS, Result'Address);
      return Result /= 0;
   end Is_Open;

   Seek_Bind : Runtime.Method_Cache;

   procedure Seek (Self : Godot.FileAccess.FileAccess; Position : Interfaces.Unsigned_64) is
      Position_Argument : aliased constant Interfaces.Integer_64 := Runtime.To_Integer_64 (Position);
   begin
      Runtime.Call (Seek_Bind, "FileAccess", "seek", 1286410249, Runtime.Not_Null (Godot.Handle (Self)),
         [Position_Argument'Address], System.Null_Address);
   end Seek;

   Seek_End_Bind : Runtime.Method_Cache;

   procedure Seek_End (Self : Godot.FileAccess.FileAccess; Position : Long_Long_Integer := 0) is
      Position_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Position);
   begin
      Runtime.Call (Seek_End_Bind, "FileAccess", "seek_end", 1995695955, Runtime.Not_Null (Godot.Handle (Self)),
         [Position_Argument'Address], System.Null_Address);
   end Seek_End;

   Get_Position_Bind : Runtime.Method_Cache;

   function Get_Position (Self : Godot.FileAccess.FileAccess) return Interfaces.Unsigned_64 is
      Result : aliased Interfaces.Integer_64 := 0;
   begin
      Runtime.Call (Get_Position_Bind, "FileAccess", "get_position", 3905245786,
         Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, Result'Address);
      return Runtime.To_Unsigned_64 (Result);
   end Get_Position;

   Get_Length_Bind : Runtime.Method_Cache;

   function Get_Length (Self : Godot.FileAccess.FileAccess) return Interfaces.Unsigned_64 is
      Result : aliased Interfaces.Integer_64 := 0;
   begin
      Runtime.Call (Get_Length_Bind, "FileAccess", "get_length", 3905245786, Runtime.Not_Null (Godot.Handle (Self)),
         Runtime.NO_ARGUMENTS, Result'Address);
      return Runtime.To_Unsigned_64 (Result);
   end Get_Length;

   Eof_Reached_Bind : Runtime.Method_Cache;

   function Eof_Reached (Self : Godot.FileAccess.FileAccess) return Boolean is
      Result : aliased Interfaces.Unsigned_8 := 0;
   begin
      Runtime.Call (Eof_Reached_Bind, "FileAccess", "eof_reached", 36873697, Runtime.Not_Null (Godot.Handle (Self)),
         Runtime.NO_ARGUMENTS, Result'Address);
      return Result /= 0;
   end Eof_Reached;

   Get_8_Bind : Runtime.Method_Cache;

   function Get_8 (Self : Godot.FileAccess.FileAccess) return Interfaces.Unsigned_8 is
      Result : aliased Interfaces.Integer_64 := 0;
   begin
      Runtime.Call (Get_8_Bind, "FileAccess", "get_8", 3905245786, Runtime.Not_Null (Godot.Handle (Self)),
         Runtime.NO_ARGUMENTS, Result'Address);
      return Interfaces.Unsigned_8 (Result);
   end Get_8;

   Get_16_Bind : Runtime.Method_Cache;

   function Get_16 (Self : Godot.FileAccess.FileAccess) return Interfaces.Unsigned_16 is
      Result : aliased Interfaces.Integer_64 := 0;
   begin
      Runtime.Call (Get_16_Bind, "FileAccess", "get_16", 3905245786, Runtime.Not_Null (Godot.Handle (Self)),
         Runtime.NO_ARGUMENTS, Result'Address);
      return Interfaces.Unsigned_16 (Result);
   end Get_16;

   Get_32_Bind : Runtime.Method_Cache;

   function Get_32 (Self : Godot.FileAccess.FileAccess) return Interfaces.Unsigned_32 is
      Result : aliased Interfaces.Integer_64 := 0;
   begin
      Runtime.Call (Get_32_Bind, "FileAccess", "get_32", 3905245786, Runtime.Not_Null (Godot.Handle (Self)),
         Runtime.NO_ARGUMENTS, Result'Address);
      return Interfaces.Unsigned_32 (Result);
   end Get_32;

   Get_64_Bind : Runtime.Method_Cache;

   function Get_64 (Self : Godot.FileAccess.FileAccess) return Interfaces.Unsigned_64 is
      Result : aliased Interfaces.Integer_64 := 0;
   begin
      Runtime.Call (Get_64_Bind, "FileAccess", "get_64", 3905245786, Runtime.Not_Null (Godot.Handle (Self)),
         Runtime.NO_ARGUMENTS, Result'Address);
      return Runtime.To_Unsigned_64 (Result);
   end Get_64;

   Get_Half_Bind : Runtime.Method_Cache;

   function Get_Half (Self : Godot.FileAccess.FileAccess) return Float is
      Result : aliased Long_Float := 0.0;
   begin
      Runtime.Call (Get_Half_Bind, "FileAccess", "get_half", 1740695150, Runtime.Not_Null (Godot.Handle (Self)),
         Runtime.NO_ARGUMENTS, Result'Address);
      return Float (Result);
   end Get_Half;

   Get_Float_Bind : Runtime.Method_Cache;

   function Get_Float (Self : Godot.FileAccess.FileAccess) return Float is
      Result : aliased Long_Float := 0.0;
   begin
      Runtime.Call (Get_Float_Bind, "FileAccess", "get_float", 1740695150, Runtime.Not_Null (Godot.Handle (Self)),
         Runtime.NO_ARGUMENTS, Result'Address);
      return Float (Result);
   end Get_Float;

   Get_Double_Bind : Runtime.Method_Cache;

   function Get_Double (Self : Godot.FileAccess.FileAccess) return Long_Float is
      Result : aliased Long_Float := 0.0;
   begin
      Runtime.Call (Get_Double_Bind, "FileAccess", "get_double", 1740695150, Runtime.Not_Null (Godot.Handle (Self)),
         Runtime.NO_ARGUMENTS, Result'Address);
      return Result;
   end Get_Double;

   Get_Real_Bind : Runtime.Method_Cache;

   function Get_Real (Self : Godot.FileAccess.FileAccess) return Float is
      Result : aliased Long_Float := 0.0;
   begin
      Runtime.Call (Get_Real_Bind, "FileAccess", "get_real", 1740695150, Runtime.Not_Null (Godot.Handle (Self)),
         Runtime.NO_ARGUMENTS, Result'Address);
      return Float (Result);
   end Get_Real;

   Get_Buffer_Bind : Runtime.Method_Cache;

   function Get_Buffer (Self : Godot.FileAccess.FileAccess; Length : Long_Long_Integer) return Godot.PackedByteArray is
      Length_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Length);
      Result : aliased Godot.PackedByteArray;
   begin
      Runtime.Call (Get_Buffer_Bind, "FileAccess", "get_buffer", 4131300905, Runtime.Not_Null (Godot.Handle (Self)),
         [Length_Argument'Address], Result.Value.Native'Address);
      return Result;
   end Get_Buffer;

   Get_Line_Bind : Runtime.Method_Cache;

   function Get_Line (Self : Godot.FileAccess.FileAccess) return Godot.GString is
      Result : aliased Godot.GString;
   begin
      Runtime.Call (Get_Line_Bind, "FileAccess", "get_line", 201670096, Runtime.Not_Null (Godot.Handle (Self)),
         Runtime.NO_ARGUMENTS, Result.Value.Native'Address);
      return Result;
   end Get_Line;

   Get_Csv_Line_Bind : Runtime.Method_Cache;

   function Get_Csv_Line
     (Self  : Godot.FileAccess.FileAccess;
      Delim : Godot.GString := ",") return Godot.PackedStringArray is
      Result : aliased Godot.PackedStringArray;
   begin
      Runtime.Call (Get_Csv_Line_Bind, "FileAccess", "get_csv_line", 2358116058,
         Runtime.Not_Null (Godot.Handle (Self)), [Delim.Value.Native'Address], Result.Value.Native'Address);
      return Result;
   end Get_Csv_Line;

   Get_As_Text_Bind : Runtime.Method_Cache;

   function Get_As_Text (Self : Godot.FileAccess.FileAccess) return Godot.GString is
      Result : aliased Godot.GString;
   begin
      Runtime.Call (Get_As_Text_Bind, "FileAccess", "get_as_text", 201670096, Runtime.Not_Null (Godot.Handle (Self)),
         Runtime.NO_ARGUMENTS, Result.Value.Native'Address);
      return Result;
   end Get_As_Text;

   Get_Md_5_Bind : Runtime.Method_Cache;

   function Get_Md_5 (Path : Godot.GString) return Godot.GString is
      Result : aliased Godot.GString;
   begin
      Runtime.Call (Get_Md_5_Bind, "FileAccess", "get_md5", 1703090593, System.Null_Address,
         [Path.Value.Native'Address], Result.Value.Native'Address);
      return Result;
   end Get_Md_5;

   Get_Sha_256_Bind : Runtime.Method_Cache;

   function Get_Sha_256 (Path : Godot.GString) return Godot.GString is
      Result : aliased Godot.GString;
   begin
      Runtime.Call (Get_Sha_256_Bind, "FileAccess", "get_sha256", 1703090593, System.Null_Address,
         [Path.Value.Native'Address], Result.Value.Native'Address);
      return Result;
   end Get_Sha_256;

   Is_Big_Endian_Bind : Runtime.Method_Cache;

   function Is_Big_Endian (Self : Godot.FileAccess.FileAccess) return Boolean is
      Result : aliased Interfaces.Unsigned_8 := 0;
   begin
      Runtime.Call (Is_Big_Endian_Bind, "FileAccess", "is_big_endian", 36873697,
         Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, Result'Address);
      return Result /= 0;
   end Is_Big_Endian;

   Set_Big_Endian_Bind : Runtime.Method_Cache;

   procedure Set_Big_Endian (Self : Godot.FileAccess.FileAccess; Big_Endian : Boolean) is
      Big_Endian_Argument : aliased constant Interfaces.Unsigned_8 := Boolean'Pos (Big_Endian);
   begin
      Runtime.Call (Set_Big_Endian_Bind, "FileAccess", "set_big_endian", 2586408642,
         Runtime.Not_Null (Godot.Handle (Self)), [Big_Endian_Argument'Address], System.Null_Address);
   end Set_Big_Endian;

   Get_Error_Bind : Runtime.Method_Cache;

   function Get_Error (Self : Godot.FileAccess.FileAccess) return Godot.Global_Scope.Error is
      Result : aliased Interfaces.Integer_64 := 0;
   begin
      Runtime.Call (Get_Error_Bind, "FileAccess", "get_error", 3185525595, Runtime.Not_Null (Godot.Handle (Self)),
         Runtime.NO_ARGUMENTS, Result'Address);
      return Godot.Global_Scope.Error'Enum_Val (Result);
   end Get_Error;

   procedure Get_Error (Self : Godot.FileAccess.FileAccess) is
      Status_Of_Call : constant Godot.Global_Scope.Error := Get_Error (Self => Self);
   begin
      if Godot.Global_Scope."/=" (Status_Of_Call, Godot.Global_Scope.OK) then
         raise Godot_Error with "FileAccess.get_error: " & Status_Of_Call'Image;
      end if;
   end Get_Error;

   Get_Var_Bind : Runtime.Method_Cache;

   function Get_Var (Self : Godot.FileAccess.FileAccess; Allow_Objects : Boolean := False) return Godot.Variant is
      Allow_Objects_Argument : aliased constant Interfaces.Unsigned_8 := Boolean'Pos (Allow_Objects);
      Result : aliased Godot.Variant;
   begin
      Runtime.Call (Get_Var_Bind, "FileAccess", "get_var", 189129690, Runtime.Not_Null (Godot.Handle (Self)),
         [Allow_Objects_Argument'Address], Result.Value.Native'Address);
      return Result;
   end Get_Var;

   Store_8_Bind : Runtime.Method_Cache;

   function Store_8 (Self : Godot.FileAccess.FileAccess; Value : Interfaces.Unsigned_8) return Boolean is
      Value_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Value);
      Result : aliased Interfaces.Unsigned_8 := 0;
   begin
      Runtime.Call (Store_8_Bind, "FileAccess", "store_8", 3067735520, Runtime.Not_Null (Godot.Handle (Self)),
         [Value_Argument'Address], Result'Address);
      return Result /= 0;
   end Store_8;

   Store_16_Bind : Runtime.Method_Cache;

   function Store_16 (Self : Godot.FileAccess.FileAccess; Value : Interfaces.Unsigned_16) return Boolean is
      Value_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Value);
      Result : aliased Interfaces.Unsigned_8 := 0;
   begin
      Runtime.Call (Store_16_Bind, "FileAccess", "store_16", 3067735520, Runtime.Not_Null (Godot.Handle (Self)),
         [Value_Argument'Address], Result'Address);
      return Result /= 0;
   end Store_16;

   Store_32_Bind : Runtime.Method_Cache;

   function Store_32 (Self : Godot.FileAccess.FileAccess; Value : Interfaces.Unsigned_32) return Boolean is
      Value_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Value);
      Result : aliased Interfaces.Unsigned_8 := 0;
   begin
      Runtime.Call (Store_32_Bind, "FileAccess", "store_32", 3067735520, Runtime.Not_Null (Godot.Handle (Self)),
         [Value_Argument'Address], Result'Address);
      return Result /= 0;
   end Store_32;

   Store_64_Bind : Runtime.Method_Cache;

   function Store_64 (Self : Godot.FileAccess.FileAccess; Value : Interfaces.Unsigned_64) return Boolean is
      Value_Argument : aliased constant Interfaces.Integer_64 := Runtime.To_Integer_64 (Value);
      Result : aliased Interfaces.Unsigned_8 := 0;
   begin
      Runtime.Call (Store_64_Bind, "FileAccess", "store_64", 3067735520, Runtime.Not_Null (Godot.Handle (Self)),
         [Value_Argument'Address], Result'Address);
      return Result /= 0;
   end Store_64;

   Store_Half_Bind : Runtime.Method_Cache;

   function Store_Half (Self : Godot.FileAccess.FileAccess; Value : Float) return Boolean is
      Value_Argument : aliased constant Long_Float := Long_Float (Value);
      Result : aliased Interfaces.Unsigned_8 := 0;
   begin
      Runtime.Call (Store_Half_Bind, "FileAccess", "store_half", 330693286, Runtime.Not_Null (Godot.Handle (Self)),
         [Value_Argument'Address], Result'Address);
      return Result /= 0;
   end Store_Half;

   Store_Float_Bind : Runtime.Method_Cache;

   function Store_Float (Self : Godot.FileAccess.FileAccess; Value : Float) return Boolean is
      Value_Argument : aliased constant Long_Float := Long_Float (Value);
      Result : aliased Interfaces.Unsigned_8 := 0;
   begin
      Runtime.Call (Store_Float_Bind, "FileAccess", "store_float", 330693286, Runtime.Not_Null (Godot.Handle (Self)),
         [Value_Argument'Address], Result'Address);
      return Result /= 0;
   end Store_Float;

   Store_Double_Bind : Runtime.Method_Cache;

   function Store_Double (Self : Godot.FileAccess.FileAccess; Value : Long_Float) return Boolean is
      Value_Argument : aliased constant Long_Float := Value;
      Result : aliased Interfaces.Unsigned_8 := 0;
   begin
      Runtime.Call (Store_Double_Bind, "FileAccess", "store_double", 330693286,
         Runtime.Not_Null (Godot.Handle (Self)), [Value_Argument'Address], Result'Address);
      return Result /= 0;
   end Store_Double;

   Store_Real_Bind : Runtime.Method_Cache;

   function Store_Real (Self : Godot.FileAccess.FileAccess; Value : Float) return Boolean is
      Value_Argument : aliased constant Long_Float := Long_Float (Value);
      Result : aliased Interfaces.Unsigned_8 := 0;
   begin
      Runtime.Call (Store_Real_Bind, "FileAccess", "store_real", 330693286, Runtime.Not_Null (Godot.Handle (Self)),
         [Value_Argument'Address], Result'Address);
      return Result /= 0;
   end Store_Real;

   Store_Buffer_Bind : Runtime.Method_Cache;

   function Store_Buffer (Self : Godot.FileAccess.FileAccess; Buffer : Godot.PackedByteArray) return Boolean is
      Result : aliased Interfaces.Unsigned_8 := 0;
   begin
      Runtime.Call (Store_Buffer_Bind, "FileAccess", "store_buffer", 114037665,
         Runtime.Not_Null (Godot.Handle (Self)), [Buffer.Value.Native'Address], Result'Address);
      return Result /= 0;
   end Store_Buffer;

   Store_Line_Bind : Runtime.Method_Cache;

   function Store_Line (Self : Godot.FileAccess.FileAccess; Line : Godot.GString) return Boolean is
      Result : aliased Interfaces.Unsigned_8 := 0;
   begin
      Runtime.Call (Store_Line_Bind, "FileAccess", "store_line", 2323990056, Runtime.Not_Null (Godot.Handle (Self)),
         [Line.Value.Native'Address], Result'Address);
      return Result /= 0;
   end Store_Line;

   Store_Csv_Line_Bind : Runtime.Method_Cache;

   function Store_Csv_Line
     (Self   : Godot.FileAccess.FileAccess;
      Values : Godot.PackedStringArray;
      Delim  : Godot.GString := ",") return Boolean is
      Result : aliased Interfaces.Unsigned_8 := 0;
   begin
      Runtime.Call (Store_Csv_Line_Bind, "FileAccess", "store_csv_line", 1611473434,
         Runtime.Not_Null (Godot.Handle (Self)), [Values.Value.Native'Address, Delim.Value.Native'Address],
         Result'Address);
      return Result /= 0;
   end Store_Csv_Line;

   Store_String_Bind : Runtime.Method_Cache;

   function Store_String (Self : Godot.FileAccess.FileAccess; String : Godot.GString) return Boolean is
      Result : aliased Interfaces.Unsigned_8 := 0;
   begin
      Runtime.Call (Store_String_Bind, "FileAccess", "store_string", 2323990056,
         Runtime.Not_Null (Godot.Handle (Self)), [String.Value.Native'Address], Result'Address);
      return Result /= 0;
   end Store_String;

   Store_Var_Bind : Runtime.Method_Cache;

   function Store_Var
     (Self         : Godot.FileAccess.FileAccess;
      Value        : Godot.Variant;
      Full_Objects : Boolean := False) return Boolean is
      Full_Objects_Argument : aliased constant Interfaces.Unsigned_8 := Boolean'Pos (Full_Objects);
      Result : aliased Interfaces.Unsigned_8 := 0;
   begin
      Runtime.Call (Store_Var_Bind, "FileAccess", "store_var", 117357437, Runtime.Not_Null (Godot.Handle (Self)),
         [Value.Value.Native'Address, Full_Objects_Argument'Address], Result'Address);
      return Result /= 0;
   end Store_Var;

   Store_Pascal_String_Bind : Runtime.Method_Cache;

   function Store_Pascal_String (Self : Godot.FileAccess.FileAccess; String : Godot.GString) return Boolean is
      Result : aliased Interfaces.Unsigned_8 := 0;
   begin
      Runtime.Call (Store_Pascal_String_Bind, "FileAccess", "store_pascal_string", 2323990056,
         Runtime.Not_Null (Godot.Handle (Self)), [String.Value.Native'Address], Result'Address);
      return Result /= 0;
   end Store_Pascal_String;

   Get_Pascal_String_Bind : Runtime.Method_Cache;

   function Get_Pascal_String (Self : Godot.FileAccess.FileAccess) return Godot.GString is
      Result : aliased Godot.GString;
   begin
      Runtime.Call (Get_Pascal_String_Bind, "FileAccess", "get_pascal_string", 2841200299,
         Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, Result.Value.Native'Address);
      return Result;
   end Get_Pascal_String;

   Close_Bind : Runtime.Method_Cache;

   procedure Close (Self : Godot.FileAccess.FileAccess) is
   begin
      Runtime.Call (Close_Bind, "FileAccess", "close", 3218959716, Runtime.Not_Null (Godot.Handle (Self)),
         Runtime.NO_ARGUMENTS, System.Null_Address);
   end Close;

   File_Exists_Bind : Runtime.Method_Cache;

   function File_Exists (Path : Godot.GString) return Boolean is
      Result : aliased Interfaces.Unsigned_8 := 0;
   begin
      Runtime.Call (File_Exists_Bind, "FileAccess", "file_exists", 2323990056, System.Null_Address,
         [Path.Value.Native'Address], Result'Address);
      return Result /= 0;
   end File_Exists;

   Get_Modified_Time_Bind : Runtime.Method_Cache;

   function Get_Modified_Time (File : Godot.GString) return Interfaces.Unsigned_64 is
      Result : aliased Interfaces.Integer_64 := 0;
   begin
      Runtime.Call (Get_Modified_Time_Bind, "FileAccess", "get_modified_time", 1597066294, System.Null_Address,
         [File.Value.Native'Address], Result'Address);
      return Runtime.To_Unsigned_64 (Result);
   end Get_Modified_Time;

   Get_Access_Time_Bind : Runtime.Method_Cache;

   function Get_Access_Time (File : Godot.GString) return Interfaces.Unsigned_64 is
      Result : aliased Interfaces.Integer_64 := 0;
   begin
      Runtime.Call (Get_Access_Time_Bind, "FileAccess", "get_access_time", 1597066294, System.Null_Address,
         [File.Value.Native'Address], Result'Address);
      return Runtime.To_Unsigned_64 (Result);
   end Get_Access_Time;

   Get_Size_Bind : Runtime.Method_Cache;

   function Get_Size (File : Godot.GString) return Long_Long_Integer is
      Result : aliased Interfaces.Integer_64 := 0;
   begin
      Runtime.Call (Get_Size_Bind, "FileAccess", "get_size", 1597066294, System.Null_Address,
         [File.Value.Native'Address], Result'Address);
      return Long_Long_Integer (Result);
   end Get_Size;

   Get_Unix_Permissions_Bind : Runtime.Method_Cache;

   function Get_Unix_Permissions (File : Godot.GString) return Godot.FileAccess.UnixPermissionFlags is
      Result : aliased Interfaces.Integer_64 := 0;
   begin
      Runtime.Call (Get_Unix_Permissions_Bind, "FileAccess", "get_unix_permissions", 524341837, System.Null_Address,
         [File.Value.Native'Address], Result'Address);
      return Godot.FileAccess.UnixPermissionFlags (Runtime.To_Unsigned_64 (Result));
   end Get_Unix_Permissions;

   Set_Unix_Permissions_Bind : Runtime.Method_Cache;

   function Set_Unix_Permissions
     (File        : Godot.GString;
      Permissions : Godot.FileAccess.UnixPermissionFlags) return Godot.Global_Scope.Error is
      Permissions_Argument : aliased constant Interfaces.Integer_64 :=
        Runtime.To_Integer_64 (Interfaces.Unsigned_64 (Permissions));
      Result : aliased Interfaces.Integer_64 := 0;
   begin
      Runtime.Call (Set_Unix_Permissions_Bind, "FileAccess", "set_unix_permissions", 846038644, System.Null_Address,
         [File.Value.Native'Address, Permissions_Argument'Address], Result'Address);
      return Godot.Global_Scope.Error'Enum_Val (Result);
   end Set_Unix_Permissions;

   procedure Set_Unix_Permissions (File : Godot.GString; Permissions : Godot.FileAccess.UnixPermissionFlags) is
      Status_Of_Call : constant Godot.Global_Scope.Error := Set_Unix_Permissions (File => File,
        Permissions => Permissions);
   begin
      if Godot.Global_Scope."/=" (Status_Of_Call, Godot.Global_Scope.OK) then
         raise Godot_Error with "FileAccess.set_unix_permissions: " & Status_Of_Call'Image;
      end if;
   end Set_Unix_Permissions;

   Get_Hidden_Attribute_Bind : Runtime.Method_Cache;

   function Get_Hidden_Attribute (File : Godot.GString) return Boolean is
      Result : aliased Interfaces.Unsigned_8 := 0;
   begin
      Runtime.Call (Get_Hidden_Attribute_Bind, "FileAccess", "get_hidden_attribute", 2323990056, System.Null_Address,
         [File.Value.Native'Address], Result'Address);
      return Result /= 0;
   end Get_Hidden_Attribute;

   Set_Hidden_Attribute_Bind : Runtime.Method_Cache;

   function Set_Hidden_Attribute (File : Godot.GString; Hidden : Boolean) return Godot.Global_Scope.Error is
      Hidden_Argument : aliased constant Interfaces.Unsigned_8 := Boolean'Pos (Hidden);
      Result : aliased Interfaces.Integer_64 := 0;
   begin
      Runtime.Call (Set_Hidden_Attribute_Bind, "FileAccess", "set_hidden_attribute", 2892558115, System.Null_Address,
         [File.Value.Native'Address, Hidden_Argument'Address], Result'Address);
      return Godot.Global_Scope.Error'Enum_Val (Result);
   end Set_Hidden_Attribute;

   procedure Set_Hidden_Attribute (File : Godot.GString; Hidden : Boolean) is
      Status_Of_Call : constant Godot.Global_Scope.Error := Set_Hidden_Attribute (File => File, Hidden => Hidden);
   begin
      if Godot.Global_Scope."/=" (Status_Of_Call, Godot.Global_Scope.OK) then
         raise Godot_Error with "FileAccess.set_hidden_attribute: " & Status_Of_Call'Image;
      end if;
   end Set_Hidden_Attribute;

   Set_Read_Only_Attribute_Bind : Runtime.Method_Cache;

   function Set_Read_Only_Attribute (File : Godot.GString; Ro : Boolean) return Godot.Global_Scope.Error is
      Ro_Argument : aliased constant Interfaces.Unsigned_8 := Boolean'Pos (Ro);
      Result : aliased Interfaces.Integer_64 := 0;
   begin
      Runtime.Call (Set_Read_Only_Attribute_Bind, "FileAccess", "set_read_only_attribute", 2892558115,
         System.Null_Address, [File.Value.Native'Address, Ro_Argument'Address], Result'Address);
      return Godot.Global_Scope.Error'Enum_Val (Result);
   end Set_Read_Only_Attribute;

   procedure Set_Read_Only_Attribute (File : Godot.GString; Ro : Boolean) is
      Status_Of_Call : constant Godot.Global_Scope.Error := Set_Read_Only_Attribute (File => File, Ro => Ro);
   begin
      if Godot.Global_Scope."/=" (Status_Of_Call, Godot.Global_Scope.OK) then
         raise Godot_Error with "FileAccess.set_read_only_attribute: " & Status_Of_Call'Image;
      end if;
   end Set_Read_Only_Attribute;

   Get_Read_Only_Attribute_Bind : Runtime.Method_Cache;

   function Get_Read_Only_Attribute (File : Godot.GString) return Boolean is
      Result : aliased Interfaces.Unsigned_8 := 0;
   begin
      Runtime.Call (Get_Read_Only_Attribute_Bind, "FileAccess", "get_read_only_attribute", 2323990056,
         System.Null_Address, [File.Value.Native'Address], Result'Address);
      return Result /= 0;
   end Get_Read_Only_Attribute;

   Get_Extended_Attribute_Bind : Runtime.Method_Cache;

   function Get_Extended_Attribute
     (File           : Godot.GString;
      Attribute_Name : Godot.GString) return Godot.PackedByteArray is
      Result : aliased Godot.PackedByteArray;
   begin
      Runtime.Call (Get_Extended_Attribute_Bind, "FileAccess", "get_extended_attribute", 955893464,
         System.Null_Address, [File.Value.Native'Address, Attribute_Name.Value.Native'Address],
         Result.Value.Native'Address);
      return Result;
   end Get_Extended_Attribute;

   Get_Extended_Attribute_String_Bind : Runtime.Method_Cache;

   function Get_Extended_Attribute_String (File : Godot.GString; Attribute_Name : Godot.GString) return Godot.GString is
      Result : aliased Godot.GString;
   begin
      Runtime.Call (Get_Extended_Attribute_String_Bind, "FileAccess", "get_extended_attribute_string", 1218461987,
         System.Null_Address, [File.Value.Native'Address, Attribute_Name.Value.Native'Address],
         Result.Value.Native'Address);
      return Result;
   end Get_Extended_Attribute_String;

   Set_Extended_Attribute_Bind : Runtime.Method_Cache;

   function Set_Extended_Attribute
     (File           : Godot.GString;
      Attribute_Name : Godot.GString;
      Data           : Godot.PackedByteArray) return Godot.Global_Scope.Error is
      Result : aliased Interfaces.Integer_64 := 0;
   begin
      Runtime.Call (Set_Extended_Attribute_Bind, "FileAccess", "set_extended_attribute", 2643421469,
         System.Null_Address, [File.Value.Native'Address, Attribute_Name.Value.Native'Address,
         Data.Value.Native'Address], Result'Address);
      return Godot.Global_Scope.Error'Enum_Val (Result);
   end Set_Extended_Attribute;

   procedure Set_Extended_Attribute
     (File           : Godot.GString;
      Attribute_Name : Godot.GString;
      Data           : Godot.PackedByteArray) is
      Status_Of_Call : constant Godot.Global_Scope.Error := Set_Extended_Attribute (File => File,
        Attribute_Name => Attribute_Name, Data => Data);
   begin
      if Godot.Global_Scope."/=" (Status_Of_Call, Godot.Global_Scope.OK) then
         raise Godot_Error with "FileAccess.set_extended_attribute: " & Status_Of_Call'Image;
      end if;
   end Set_Extended_Attribute;

   Set_Extended_Attribute_String_Bind : Runtime.Method_Cache;

   function Set_Extended_Attribute_String
     (File           : Godot.GString;
      Attribute_Name : Godot.GString;
      Data           : Godot.GString) return Godot.Global_Scope.Error is
      Result : aliased Interfaces.Integer_64 := 0;
   begin
      Runtime.Call (Set_Extended_Attribute_String_Bind, "FileAccess", "set_extended_attribute_string", 699024349,
         System.Null_Address, [File.Value.Native'Address, Attribute_Name.Value.Native'Address,
         Data.Value.Native'Address], Result'Address);
      return Godot.Global_Scope.Error'Enum_Val (Result);
   end Set_Extended_Attribute_String;

   procedure Set_Extended_Attribute_String
     (File           : Godot.GString;
      Attribute_Name : Godot.GString;
      Data           : Godot.GString) is
      Status_Of_Call : constant Godot.Global_Scope.Error := Set_Extended_Attribute_String (File => File,
        Attribute_Name => Attribute_Name, Data => Data);
   begin
      if Godot.Global_Scope."/=" (Status_Of_Call, Godot.Global_Scope.OK) then
         raise Godot_Error with "FileAccess.set_extended_attribute_string: " & Status_Of_Call'Image;
      end if;
   end Set_Extended_Attribute_String;

   Remove_Extended_Attribute_Bind : Runtime.Method_Cache;

   function Remove_Extended_Attribute
     (File           : Godot.GString;
      Attribute_Name : Godot.GString) return Godot.Global_Scope.Error is
      Result : aliased Interfaces.Integer_64 := 0;
   begin
      Runtime.Call (Remove_Extended_Attribute_Bind, "FileAccess", "remove_extended_attribute", 852856452,
         System.Null_Address, [File.Value.Native'Address, Attribute_Name.Value.Native'Address], Result'Address);
      return Godot.Global_Scope.Error'Enum_Val (Result);
   end Remove_Extended_Attribute;

   procedure Remove_Extended_Attribute (File : Godot.GString; Attribute_Name : Godot.GString) is
      Status_Of_Call : constant Godot.Global_Scope.Error := Remove_Extended_Attribute (File => File,
        Attribute_Name => Attribute_Name);
   begin
      if Godot.Global_Scope."/=" (Status_Of_Call, Godot.Global_Scope.OK) then
         raise Godot_Error with "FileAccess.remove_extended_attribute: " & Status_Of_Call'Image;
      end if;
   end Remove_Extended_Attribute;

   Get_Extended_Attributes_List_Bind : Runtime.Method_Cache;

   function Get_Extended_Attributes_List (File : Godot.GString) return Godot.PackedStringArray is
      Result : aliased Godot.PackedStringArray;
   begin
      Runtime.Call (Get_Extended_Attributes_List_Bind, "FileAccess", "get_extended_attributes_list", 3538744774,
         System.Null_Address, [File.Value.Native'Address], Result.Value.Native'Address);
      return Result;
   end Get_Extended_Attributes_List;

   package body Extension is

      package Conversions is new System.Address_To_Access_Conversions (Extended);
      procedure Deallocate is new Ada.Unchecked_Deallocation (Extended, Conversions.Object_Pointer);

      Class : Registry.Class_Access;

      --  The typed generics' registrations, run by Register; or at once, for one instantiated after it.
      type Registration is access procedure;
      type Queued;
      type Queued_Access is access Queued;
      type Queued is record
         Run  : Registration;
         Next : Queued_Access;
      end record;
      First_Queued, Last_Queued : Queued_Access;

      procedure Enqueue (Run : Registration) is
         Item : constant Queued_Access := new Queued'(Run => Run, Next => null);
      begin
         if Last_Queued = null then
            First_Queued := Item;
         else
            Last_Queued.Next := Item;
         end if;
         Last_Queued := Item;
         if Registry."/=" (Class, null) then
            Run.all;
         end if;
      end Enqueue;

      procedure Run_Queued is
         Item : Queued_Access := First_Queued;
      begin
         while Item /= null loop
            Item.Run.all;
            Item := Item.Next;
         end loop;
      end Run_Queued;

      function New_Instance (Object : System.Address) return System.Address is
         Instance : constant Conversions.Object_Pointer := new Extended;
      begin
         Godot.Wrapper (Instance.all).Handle := Object;
         return Conversions.To_Address (Instance);
      end New_Instance;

      pragma Warnings (Off, "*is not modified, could be declared constant");
      Notification_Callback : access procedure (Self : in out Extended; What : Integer) := Notification;
      pragma Warnings (On, "*is not modified, could be declared constant");

      procedure Notify (Instance : System.Address; What : Integer) is
      begin
         Notification_Callback (Conversions.To_Pointer (Instance).all, What);
      end Notify;

      procedure Free_Instance (Instance : System.Address) is
         Pointer : Conversions.Object_Pointer := Conversions.To_Pointer (Instance);
      begin
         Godot.Wrapper (Pointer.all).Handle := System.Null_Address;
         Deallocate (Pointer);
      end Free_Instance;


      procedure Register is
      begin
         Class := Registry.New_Class (Name, "FileAccess", New_Instance'Unrestricted_Access,
           Free_Instance'Unrestricted_Access, Runs_In_Editor);
         if Notification /= null then
            Registry.Set_Notification (Class, Notify'Unrestricted_Access);
         end if;
         Registry.Register (Class);
         Run_Queued;
      end Register;

      procedure Add_Signal
        (Signal    : Standard.String;
         Arguments : Godot.Signals.Argument_List := Godot.Signals.NO_ARGUMENTS) is
      begin
         Registry.Add_Signal (Class, Signal, Arguments);
      end Add_Signal;

      type Method_Handler is new Godot.Callables.Handler with record
         Object : System.Address;
         Run    : Method;
      end record;

      overriding procedure Call
        (Self : in out Method_Handler; Arguments : Godot.Variant_Array; Result : in out Godot.Variant);

      overriding procedure Call
        (Self : in out Method_Handler; Arguments : Godot.Variant_Array; Result : in out Godot.Variant)
      is
         pragma Unreferenced (Result);
         Instance : constant System.Address := Registry.Instance_Of (Self.Object, Class);
      begin
         if System."=" (Instance, System.Null_Address) then
            raise Godot.Godot_Error with Name & ": the object of this Callable is gone";
         end if;
         Self.Run (Conversions.To_Pointer (Instance).all, Arguments);
      end Call;

      type Procedure_Binding is new Registry.Method_Binding with record
         Call : Method;
      end record;

      overriding procedure Invoke
        (Self      : Procedure_Binding;
         Instance  : System.Address;
         Arguments : Godot.Variant_Array;
         Result    : in out Godot.Variant);

      overriding procedure Invoke
        (Self      : Procedure_Binding;
         Instance  : System.Address;
         Arguments : Godot.Variant_Array;
         Result    : in out Godot.Variant)
      is
         pragma Unreferenced (Result);
      begin
         Self.Call (Conversions.To_Pointer (Instance).all, Arguments);
      end Invoke;

      type Function_Binding is new Registry.Method_Binding with record
         Call : Function_Method;
      end record;

      overriding procedure Invoke
        (Self      : Function_Binding;
         Instance  : System.Address;
         Arguments : Godot.Variant_Array;
         Result    : in out Godot.Variant);

      overriding procedure Invoke
        (Self      : Function_Binding;
         Instance  : System.Address;
         Arguments : Godot.Variant_Array;
         Result    : in out Godot.Variant) is
      begin
         Self.Call (Conversions.To_Pointer (Instance).all, Arguments, Result);
      end Invoke;

      type Getter_Binding is new Registry.Method_Binding with record
         Get : Getter;
      end record;

      overriding procedure Invoke
        (Self      : Getter_Binding;
         Instance  : System.Address;
         Arguments : Godot.Variant_Array;
         Result    : in out Godot.Variant);

      overriding procedure Invoke
        (Self      : Getter_Binding;
         Instance  : System.Address;
         Arguments : Godot.Variant_Array;
         Result    : in out Godot.Variant)
      is
         pragma Unreferenced (Arguments);
      begin
         Result := Self.Get (Conversions.To_Pointer (Instance).all);
      end Invoke;

      type Setter_Binding is new Registry.Method_Binding with record
         Set : Setter;
      end record;

      overriding procedure Invoke
        (Self      : Setter_Binding;
         Instance  : System.Address;
         Arguments : Godot.Variant_Array;
         Result    : in out Godot.Variant);

      overriding procedure Invoke
        (Self      : Setter_Binding;
         Instance  : System.Address;
         Arguments : Godot.Variant_Array;
         Result    : in out Godot.Variant)
      is
         pragma Unreferenced (Result);
      begin
         Self.Set (Conversions.To_Pointer (Instance).all, Arguments (Arguments'First));
      end Invoke;

      procedure Add_Method
        (Method_Name : Standard.String;
         Call        : not null Method;
         Arguments   : Godot.Signals.Argument_List := Godot.Signals.NO_ARGUMENTS;
         Defaults    : Godot.Variant_Array := Godot.NO_VARIANTS) is
      begin
         Registry.Add_Method
           (Class, Method_Name, new Procedure_Binding'(Call => Call), Arguments, Returns => False,
            Result => Godot.TYPE_NIL, Defaults => Defaults);
      end Add_Method;

      procedure Add_Method
        (Method_Name : Standard.String;
         Call        : not null Function_Method;
         Arguments   : Godot.Signals.Argument_List := Godot.Signals.NO_ARGUMENTS;
         Result      : Godot.Variant_Type := Godot.TYPE_NIL;
         Defaults    : Godot.Variant_Array := Godot.NO_VARIANTS) is
      begin
         Registry.Add_Method
           (Class, Method_Name, new Function_Binding'(Call => Call), Arguments, Returns => True,
            Result => Result, Defaults => Defaults);
      end Add_Method;

      procedure Add_Static_Method
        (Method_Name : Standard.String;
         Call        : not null Godot.Callables.Procedure_Access;
         Arguments   : Godot.Signals.Argument_List := Godot.Signals.NO_ARGUMENTS;
         Defaults    : Godot.Variant_Array := Godot.NO_VARIANTS) is
      begin
         Registry.Add_Static_Method (Class, Method_Name, Call, Arguments, Defaults);
      end Add_Static_Method;

      procedure Add_Static_Method
        (Method_Name : Standard.String;
         Call        : not null Godot.Callables.Function_Access;
         Arguments   : Godot.Signals.Argument_List := Godot.Signals.NO_ARGUMENTS;
         Result      : Godot.Variant_Type := Godot.TYPE_NIL;
         Defaults    : Godot.Variant_Array := Godot.NO_VARIANTS) is
      begin
         Registry.Add_Static_Method (Class, Method_Name, Call, Arguments, Result, Defaults);
      end Add_Static_Method;

      procedure Add_Property
        (Property    : Standard.String;
         Kind        : Godot.Variant_Type;
         Get         : not null Getter;
         Set         : Setter := null;
         Hint        : Godot.Global_Scope.PropertyHint := Godot.Global_Scope.PROPERTY_HINT_NONE;
         Hint_String : Standard.String := "";
         Usage       : Godot.Global_Scope.PropertyUsageFlags := Godot.Global_Scope.PROPERTY_USAGE_DEFAULT) is
      begin
         Registry.Add_Method
           (Class, "get_" & Property, new Getter_Binding'(Get => Get), Godot.Signals.NO_ARGUMENTS,
            Returns => True, Result => Kind);
         if Set /= null then
            Registry.Add_Method
              (Class, "set_" & Property, new Setter_Binding'(Set => Set), [("value", Kind)],
               Returns => False, Result => Godot.TYPE_NIL);
         end if;
         Registry.Add_Property
           (Class, Property, Kind, Interfaces.Unsigned_32 (Godot.Global_Scope.PropertyHint'Enum_Rep (Hint)),
            Hint_String, Interfaces.Unsigned_32 (Usage), (if Set = null then "" else "set_" & Property),
            "get_" & Property);
      end Add_Property;

      function To_Callable (Self : Extended; Call : not null Method) return Godot.Callable is
        (Godot.Callables.To_Callable
           (Method_Handler'(Object => Godot.Handle (Self), Run => Call), Target => Self));

      function Get (Item : Godot.Wrapper'Class) return access Extended is
        (Conversions.To_Pointer (Registry.Instance_Of (Godot.Handle (Item), Class)));

      package body Property is

         type Pointer_1 is access all Value;

         function Get_Thunk (Self : Extended) return Godot.Variant is (To_Variant (Get (Self)));

         procedure Set_Thunk (Self : in out Extended; Item : Godot.Variant) is
         begin
            Set (Self, From_Variant (Item));
         end Set_Thunk;

         procedure Add_To_Class is
         begin
            Add_Property
              (Property_Name, Kind_Of (Pointer_1'(null)), Get_Thunk'Unrestricted_Access,
               Set_Thunk'Unrestricted_Access, Hint, Hint_String, Usage);
         end Add_To_Class;

      begin
         Enqueue (Add_To_Class'Unrestricted_Access);
      end Property;

      package body Read_Only_Property is

         type Pointer_1 is access all Value;

         function Get_Thunk (Self : Extended) return Godot.Variant is (To_Variant (Get (Self)));

         procedure Add_To_Class is
         begin
            Add_Property
              (Property_Name, Kind_Of (Pointer_1'(null)), Get_Thunk'Unrestricted_Access,
               null, Hint, Hint_String, Usage);
         end Add_To_Class;

      begin
         Enqueue (Add_To_Class'Unrestricted_Access);
      end Read_Only_Property;

      package body Function_0 is

         type Pointer_0 is access all Result_Type;

         procedure Thunk
           (Self : in out Extended; Arguments : Godot.Variant_Array; Value : in out Godot.Variant) is
            pragma Unreferenced (Arguments);
         begin
            Value := To_Variant (Result_Type'(Call (Self)));
         end Thunk;

         procedure Add_To_Class is
         begin
            Add_Method (Method_Name, Thunk'Unrestricted_Access, Godot.Signals.NO_ARGUMENTS,
              Result => Kind_Of (Pointer_0'(null)));
         end Add_To_Class;

      begin
         Enqueue (Add_To_Class'Unrestricted_Access);
      end Function_0;

      package body Function_1 is

         type Pointer_1 is access all Argument_1;
         type Pointer_0 is access all Result_Type;

         procedure Thunk
           (Self : in out Extended; Arguments : Godot.Variant_Array; Value : in out Godot.Variant) is
         begin
            Value := To_Variant (Result_Type'(Call (Self, From_Variant (Arguments (Arguments'First + 0)))));
         end Thunk;

         procedure Add_To_Class is
         begin
            Add_Method (Method_Name, Thunk'Unrestricted_Access, [(+Name_1, Kind_Of (Pointer_1'(null)))],
              Result => Kind_Of (Pointer_0'(null)));
         end Add_To_Class;

      begin
         Enqueue (Add_To_Class'Unrestricted_Access);
      end Function_1;

      package body Function_2 is

         type Pointer_1 is access all Argument_1;
         type Pointer_2 is access all Argument_2;
         type Pointer_0 is access all Result_Type;

         procedure Thunk
           (Self : in out Extended; Arguments : Godot.Variant_Array; Value : in out Godot.Variant) is
         begin
            Value := To_Variant (Result_Type'(Call (Self, From_Variant (Arguments (Arguments'First + 0)),
              From_Variant (Arguments (Arguments'First + 1)))));
         end Thunk;

         procedure Add_To_Class is
         begin
            Add_Method (Method_Name, Thunk'Unrestricted_Access, [(+Name_1, Kind_Of (Pointer_1'(null))), (+Name_2,
              Kind_Of (Pointer_2'(null)))], Result => Kind_Of (Pointer_0'(null)));
         end Add_To_Class;

      begin
         Enqueue (Add_To_Class'Unrestricted_Access);
      end Function_2;

      package body Function_3 is

         type Pointer_1 is access all Argument_1;
         type Pointer_2 is access all Argument_2;
         type Pointer_3 is access all Argument_3;
         type Pointer_0 is access all Result_Type;

         procedure Thunk
           (Self : in out Extended; Arguments : Godot.Variant_Array; Value : in out Godot.Variant) is
         begin
            Value := To_Variant (Result_Type'(Call (Self, From_Variant (Arguments (Arguments'First + 0)),
              From_Variant (Arguments (Arguments'First + 1)), From_Variant (Arguments (Arguments'First + 2)))));
         end Thunk;

         procedure Add_To_Class is
         begin
            Add_Method (Method_Name, Thunk'Unrestricted_Access, [(+Name_1, Kind_Of (Pointer_1'(null))), (+Name_2,
              Kind_Of (Pointer_2'(null))), (+Name_3, Kind_Of (Pointer_3'(null)))],
              Result => Kind_Of (Pointer_0'(null)));
         end Add_To_Class;

      begin
         Enqueue (Add_To_Class'Unrestricted_Access);
      end Function_3;

      package body Function_4 is

         type Pointer_1 is access all Argument_1;
         type Pointer_2 is access all Argument_2;
         type Pointer_3 is access all Argument_3;
         type Pointer_4 is access all Argument_4;
         type Pointer_0 is access all Result_Type;

         procedure Thunk
           (Self : in out Extended; Arguments : Godot.Variant_Array; Value : in out Godot.Variant) is
         begin
            Value := To_Variant (Result_Type'(Call (Self, From_Variant (Arguments (Arguments'First + 0)),
              From_Variant (Arguments (Arguments'First + 1)), From_Variant (Arguments (Arguments'First + 2)),
              From_Variant (Arguments (Arguments'First + 3)))));
         end Thunk;

         procedure Add_To_Class is
         begin
            Add_Method (Method_Name, Thunk'Unrestricted_Access, [(+Name_1, Kind_Of (Pointer_1'(null))), (+Name_2,
              Kind_Of (Pointer_2'(null))), (+Name_3, Kind_Of (Pointer_3'(null))), (+Name_4,
              Kind_Of (Pointer_4'(null)))], Result => Kind_Of (Pointer_0'(null)));
         end Add_To_Class;

      begin
         Enqueue (Add_To_Class'Unrestricted_Access);
      end Function_4;

      package body Procedure_0 is

         procedure Thunk (Self : in out Extended; Arguments : Godot.Variant_Array) is
            pragma Unreferenced (Arguments);
         begin
            Call (Self);
         end Thunk;

         procedure Add_To_Class is
         begin
            Add_Method (Method_Name, Thunk'Unrestricted_Access, Godot.Signals.NO_ARGUMENTS);
         end Add_To_Class;

      begin
         Enqueue (Add_To_Class'Unrestricted_Access);
      end Procedure_0;

      package body Procedure_1 is

         type Pointer_1 is access all Argument_1;

         procedure Thunk (Self : in out Extended; Arguments : Godot.Variant_Array) is
         begin
            Call (Self, From_Variant (Arguments (Arguments'First + 0)));
         end Thunk;

         procedure Add_To_Class is
         begin
            Add_Method (Method_Name, Thunk'Unrestricted_Access, [(+Name_1, Kind_Of (Pointer_1'(null)))]);
         end Add_To_Class;

      begin
         Enqueue (Add_To_Class'Unrestricted_Access);
      end Procedure_1;

      package body Procedure_2 is

         type Pointer_1 is access all Argument_1;
         type Pointer_2 is access all Argument_2;

         procedure Thunk (Self : in out Extended; Arguments : Godot.Variant_Array) is
         begin
            Call (Self, From_Variant (Arguments (Arguments'First + 0)), From_Variant (Arguments (Arguments'First + 1)));
         end Thunk;

         procedure Add_To_Class is
         begin
            Add_Method (Method_Name, Thunk'Unrestricted_Access, [(+Name_1, Kind_Of (Pointer_1'(null))), (+Name_2,
              Kind_Of (Pointer_2'(null)))]);
         end Add_To_Class;

      begin
         Enqueue (Add_To_Class'Unrestricted_Access);
      end Procedure_2;

      package body Procedure_3 is

         type Pointer_1 is access all Argument_1;
         type Pointer_2 is access all Argument_2;
         type Pointer_3 is access all Argument_3;

         procedure Thunk (Self : in out Extended; Arguments : Godot.Variant_Array) is
         begin
            Call (Self, From_Variant (Arguments (Arguments'First + 0)), From_Variant (Arguments (Arguments'First + 1)),
              From_Variant (Arguments (Arguments'First + 2)));
         end Thunk;

         procedure Add_To_Class is
         begin
            Add_Method (Method_Name, Thunk'Unrestricted_Access, [(+Name_1, Kind_Of (Pointer_1'(null))), (+Name_2,
              Kind_Of (Pointer_2'(null))), (+Name_3, Kind_Of (Pointer_3'(null)))]);
         end Add_To_Class;

      begin
         Enqueue (Add_To_Class'Unrestricted_Access);
      end Procedure_3;

      package body Procedure_4 is

         type Pointer_1 is access all Argument_1;
         type Pointer_2 is access all Argument_2;
         type Pointer_3 is access all Argument_3;
         type Pointer_4 is access all Argument_4;

         procedure Thunk (Self : in out Extended; Arguments : Godot.Variant_Array) is
         begin
            Call (Self, From_Variant (Arguments (Arguments'First + 0)), From_Variant (Arguments (Arguments'First + 1)),
              From_Variant (Arguments (Arguments'First + 2)), From_Variant (Arguments (Arguments'First + 3)));
         end Thunk;

         procedure Add_To_Class is
         begin
            Add_Method (Method_Name, Thunk'Unrestricted_Access, [(+Name_1, Kind_Of (Pointer_1'(null))), (+Name_2,
              Kind_Of (Pointer_2'(null))), (+Name_3, Kind_Of (Pointer_3'(null))), (+Name_4,
              Kind_Of (Pointer_4'(null)))]);
         end Add_To_Class;

      begin
         Enqueue (Add_To_Class'Unrestricted_Access);
      end Procedure_4;

      package body Signal_0 is

         procedure Emit (Self : Extended) is
         begin
            Self.Emit_Signal (Godot.StringName'(Godot."+" (Signal_Name)));
         end Emit;

         procedure Add_To_Class is
         begin
            Add_Signal (Signal_Name, Godot.Signals.NO_ARGUMENTS);
         end Add_To_Class;

      begin
         Enqueue (Add_To_Class'Unrestricted_Access);
      end Signal_0;

      package body Signal_1 is

         type Pointer_1 is access all Argument_1;

         procedure Emit (Self : Extended; Item_1 : Argument_1) is
         begin
            Self.Emit_Signal (Godot.StringName'(Godot."+" (Signal_Name)), [To_Variant (Item_1)]);
         end Emit;

         procedure Add_To_Class is
         begin
            Add_Signal (Signal_Name, [(+Name_1, Kind_Of (Pointer_1'(null)))]);
         end Add_To_Class;

      begin
         Enqueue (Add_To_Class'Unrestricted_Access);
      end Signal_1;

      package body Signal_2 is

         type Pointer_1 is access all Argument_1;
         type Pointer_2 is access all Argument_2;

         procedure Emit (Self : Extended; Item_1 : Argument_1; Item_2 : Argument_2) is
         begin
            Self.Emit_Signal (Godot.StringName'(Godot."+" (Signal_Name)), [To_Variant (Item_1), To_Variant (Item_2)]);
         end Emit;

         procedure Add_To_Class is
         begin
            Add_Signal (Signal_Name, [(+Name_1, Kind_Of (Pointer_1'(null))), (+Name_2, Kind_Of (Pointer_2'(null)))]);
         end Add_To_Class;

      begin
         Enqueue (Add_To_Class'Unrestricted_Access);
      end Signal_2;

      package body Signal_3 is

         type Pointer_1 is access all Argument_1;
         type Pointer_2 is access all Argument_2;
         type Pointer_3 is access all Argument_3;

         procedure Emit (Self : Extended; Item_1 : Argument_1; Item_2 : Argument_2; Item_3 : Argument_3) is
         begin
            Self.Emit_Signal (Godot.StringName'(Godot."+" (Signal_Name)), [To_Variant (Item_1), To_Variant (Item_2),
              To_Variant (Item_3)]);
         end Emit;

         procedure Add_To_Class is
         begin
            Add_Signal (Signal_Name, [(+Name_1, Kind_Of (Pointer_1'(null))), (+Name_2, Kind_Of (Pointer_2'(null))),
              (+Name_3, Kind_Of (Pointer_3'(null)))]);
         end Add_To_Class;

      begin
         Enqueue (Add_To_Class'Unrestricted_Access);
      end Signal_3;

      package body Signal_4 is

         type Pointer_1 is access all Argument_1;
         type Pointer_2 is access all Argument_2;
         type Pointer_3 is access all Argument_3;
         type Pointer_4 is access all Argument_4;

         procedure Emit
           (Self : Extended; Item_1 : Argument_1; Item_2 : Argument_2; Item_3 : Argument_3; Item_4 : Argument_4) is
         begin
            Self.Emit_Signal (Godot.StringName'(Godot."+" (Signal_Name)), [To_Variant (Item_1), To_Variant (Item_2),
              To_Variant (Item_3), To_Variant (Item_4)]);
         end Emit;

         procedure Add_To_Class is
         begin
            Add_Signal (Signal_Name, [(+Name_1, Kind_Of (Pointer_1'(null))), (+Name_2, Kind_Of (Pointer_2'(null))),
              (+Name_3, Kind_Of (Pointer_3'(null))), (+Name_4, Kind_Of (Pointer_4'(null)))]);
         end Add_To_Class;

      begin
         Enqueue (Add_To_Class'Unrestricted_Access);
      end Signal_4;

   end Extension;

   procedure Register is
   begin
      Runtime.Register_Class ("FileAccess", Godot.FileAccess.FileAccess'Tag, Make'Access, Counted => True);
   end Register;

begin
   Register;
end Godot.FileAccess;
