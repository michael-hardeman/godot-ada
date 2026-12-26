--  GENERATED from extension_api.json by tools/generate.py. DO NOT EDIT.
--  Regenerate with: make generate

with Godot.Global_Scope;
with Godot.RefCounted;
with Interfaces;

package Godot.FileAccess is

   type FileAccess is new Godot.RefCounted.RefCounted with null record;

   type ModeFlags is
     (READ,
      WRITE,
      READ_WRITE,
      WRITE_READ);
   for ModeFlags use
     (READ => 1,
      WRITE => 2,
      READ_WRITE => 3,
      WRITE_READ => 7);
   for ModeFlags'Size use 64;

   type CompressionMode is
     (COMPRESSION_FASTLZ,
      COMPRESSION_DEFLATE,
      COMPRESSION_ZSTD,
      COMPRESSION_GZIP,
      COMPRESSION_BROTLI);
   for CompressionMode use
     (COMPRESSION_FASTLZ => 0,
      COMPRESSION_DEFLATE => 1,
      COMPRESSION_ZSTD => 2,
      COMPRESSION_GZIP => 3,
      COMPRESSION_BROTLI => 4);
   for CompressionMode'Size use 64;

   type UnixPermissionFlags is new Interfaces.Unsigned_64;
   UNIX_EXECUTE_OTHER     : constant UnixPermissionFlags := 1;
   UNIX_WRITE_OTHER       : constant UnixPermissionFlags := 2;
   UNIX_READ_OTHER        : constant UnixPermissionFlags := 4;
   UNIX_EXECUTE_GROUP     : constant UnixPermissionFlags := 8;
   UNIX_WRITE_GROUP       : constant UnixPermissionFlags := 16;
   UNIX_READ_GROUP        : constant UnixPermissionFlags := 32;
   UNIX_EXECUTE_OWNER     : constant UnixPermissionFlags := 64;
   UNIX_WRITE_OWNER       : constant UnixPermissionFlags := 128;
   UNIX_READ_OWNER        : constant UnixPermissionFlags := 256;
   UNIX_RESTRICTED_DELETE : constant UnixPermissionFlags := 512;
   UNIX_SET_GROUP_ID      : constant UnixPermissionFlags := 1024;
   UNIX_SET_USER_ID       : constant UnixPermissionFlags := 2048;

   function Open (Path : Godot.GString; Flags : Godot.FileAccess.ModeFlags) return Godot.FileAccess.FileAccess'Class;

   function Open_Encrypted
     (Path       : Godot.GString;
      Mode_Flags : Godot.FileAccess.ModeFlags;
      Key        : Godot.PackedByteArray;
      Iv         : Godot.PackedByteArray := Godot.Empty) return Godot.FileAccess.FileAccess'Class;

   function Open_Encrypted_With_Pass
     (Path       : Godot.GString;
      Mode_Flags : Godot.FileAccess.ModeFlags;
      Pass       : Godot.GString) return Godot.FileAccess.FileAccess'Class;

   function Open_Compressed
     (Path             : Godot.GString;
      Mode_Flags       : Godot.FileAccess.ModeFlags;
      Compression_Mode : Godot.FileAccess.CompressionMode := Godot.FileAccess.COMPRESSION_FASTLZ)
     return Godot.FileAccess.FileAccess'Class;

   function Get_Open_Error return Godot.Global_Scope.Error;

   function Create_Temp
     (Mode_Flags : Godot.FileAccess.ModeFlags;
      Prefix     : Godot.GString := +"";
      Extension  : Godot.GString := +"";
      Keep       : Boolean := False) return Godot.FileAccess.FileAccess'Class;

   function Get_File_As_Bytes (Path : Godot.GString) return Godot.PackedByteArray;

   function Get_File_As_String (Path : Godot.GString) return Godot.GString;

   function Resize (Self : Godot.FileAccess.FileAccess; Length : Long_Long_Integer) return Godot.Global_Scope.Error;

   procedure Flush (Self : Godot.FileAccess.FileAccess);

   function Get_Path (Self : Godot.FileAccess.FileAccess) return Godot.GString;

   function Get_Path_Absolute (Self : Godot.FileAccess.FileAccess) return Godot.GString;

   function Is_Open (Self : Godot.FileAccess.FileAccess) return Boolean;

   procedure Seek (Self : Godot.FileAccess.FileAccess; Position : Interfaces.Unsigned_64);

   procedure Seek_End (Self : Godot.FileAccess.FileAccess; Position : Long_Long_Integer := 0);

   function Get_Position (Self : Godot.FileAccess.FileAccess) return Interfaces.Unsigned_64;

   function Get_Length (Self : Godot.FileAccess.FileAccess) return Interfaces.Unsigned_64;

   function Eof_Reached (Self : Godot.FileAccess.FileAccess) return Boolean;

   function Get_8 (Self : Godot.FileAccess.FileAccess) return Interfaces.Unsigned_8;

   function Get_16 (Self : Godot.FileAccess.FileAccess) return Interfaces.Unsigned_16;

   function Get_32 (Self : Godot.FileAccess.FileAccess) return Interfaces.Unsigned_32;

   function Get_64 (Self : Godot.FileAccess.FileAccess) return Interfaces.Unsigned_64;

   function Get_Half (Self : Godot.FileAccess.FileAccess) return Float;

   function Get_Float (Self : Godot.FileAccess.FileAccess) return Float;

   function Get_Double (Self : Godot.FileAccess.FileAccess) return Long_Float;

   function Get_Real (Self : Godot.FileAccess.FileAccess) return Float;

   function Get_Buffer (Self : Godot.FileAccess.FileAccess; Length : Long_Long_Integer) return Godot.PackedByteArray;

   function Get_Line (Self : Godot.FileAccess.FileAccess) return Godot.GString;

   function Get_Csv_Line
     (Self  : Godot.FileAccess.FileAccess;
      Delim : Godot.GString := +",") return Godot.PackedStringArray;

   function Get_As_Text (Self : Godot.FileAccess.FileAccess) return Godot.GString;

   function Get_Md_5 (Path : Godot.GString) return Godot.GString;

   function Get_Sha_256 (Path : Godot.GString) return Godot.GString;

   function Is_Big_Endian (Self : Godot.FileAccess.FileAccess) return Boolean;

   procedure Set_Big_Endian (Self : Godot.FileAccess.FileAccess; Big_Endian : Boolean);

   function Get_Error (Self : Godot.FileAccess.FileAccess) return Godot.Global_Scope.Error;

   function Get_Var (Self : Godot.FileAccess.FileAccess; Allow_Objects : Boolean := False) return Godot.Variant;

   function Store_8 (Self : Godot.FileAccess.FileAccess; Value : Interfaces.Unsigned_8) return Boolean;

   function Store_16 (Self : Godot.FileAccess.FileAccess; Value : Interfaces.Unsigned_16) return Boolean;

   function Store_32 (Self : Godot.FileAccess.FileAccess; Value : Interfaces.Unsigned_32) return Boolean;

   function Store_64 (Self : Godot.FileAccess.FileAccess; Value : Interfaces.Unsigned_64) return Boolean;

   function Store_Half (Self : Godot.FileAccess.FileAccess; Value : Float) return Boolean;

   function Store_Float (Self : Godot.FileAccess.FileAccess; Value : Float) return Boolean;

   function Store_Double (Self : Godot.FileAccess.FileAccess; Value : Long_Float) return Boolean;

   function Store_Real (Self : Godot.FileAccess.FileAccess; Value : Float) return Boolean;

   function Store_Buffer (Self : Godot.FileAccess.FileAccess; Buffer : Godot.PackedByteArray) return Boolean;

   function Store_Line (Self : Godot.FileAccess.FileAccess; Line : Godot.GString) return Boolean;

   function Store_Csv_Line
     (Self   : Godot.FileAccess.FileAccess;
      Values : Godot.PackedStringArray;
      Delim  : Godot.GString := +",") return Boolean;

   function Store_String (Self : Godot.FileAccess.FileAccess; String : Godot.GString) return Boolean;

   function Store_Var
     (Self         : Godot.FileAccess.FileAccess;
      Value        : Godot.Variant;
      Full_Objects : Boolean := False) return Boolean;

   function Store_Pascal_String (Self : Godot.FileAccess.FileAccess; String : Godot.GString) return Boolean;

   function Get_Pascal_String (Self : Godot.FileAccess.FileAccess) return Godot.GString;

   procedure Close (Self : Godot.FileAccess.FileAccess);

   function File_Exists (Path : Godot.GString) return Boolean;

   function Get_Modified_Time (File : Godot.GString) return Interfaces.Unsigned_64;

   function Get_Access_Time (File : Godot.GString) return Interfaces.Unsigned_64;

   function Get_Size (File : Godot.GString) return Long_Long_Integer;

   function Get_Unix_Permissions (File : Godot.GString) return Godot.FileAccess.UnixPermissionFlags;

   function Set_Unix_Permissions
     (File        : Godot.GString;
      Permissions : Godot.FileAccess.UnixPermissionFlags) return Godot.Global_Scope.Error;

   function Get_Hidden_Attribute (File : Godot.GString) return Boolean;

   function Set_Hidden_Attribute (File : Godot.GString; Hidden : Boolean) return Godot.Global_Scope.Error;

   function Set_Read_Only_Attribute (File : Godot.GString; Ro : Boolean) return Godot.Global_Scope.Error;

   function Get_Read_Only_Attribute (File : Godot.GString) return Boolean;

   function Get_Extended_Attribute
     (File           : Godot.GString;
      Attribute_Name : Godot.GString) return Godot.PackedByteArray;

   function Get_Extended_Attribute_String (File : Godot.GString; Attribute_Name : Godot.GString) return Godot.GString;

   function Set_Extended_Attribute
     (File           : Godot.GString;
      Attribute_Name : Godot.GString;
      Data           : Godot.PackedByteArray) return Godot.Global_Scope.Error;

   function Set_Extended_Attribute_String
     (File           : Godot.GString;
      Attribute_Name : Godot.GString;
      Data           : Godot.GString) return Godot.Global_Scope.Error;

   function Remove_Extended_Attribute
     (File           : Godot.GString;
      Attribute_Name : Godot.GString) return Godot.Global_Scope.Error;

   function Get_Extended_Attributes_List (File : Godot.GString) return Godot.PackedStringArray;

   --  Make Extended, an Ada type derived from FileAccess, a new Godot class named Name. Give the procedures that
   --  override Godot's virtual methods (Ready => My_Ready'Access...); leave out the others. Instantiate at
   --  library level, and call Register when your library initializes at the Scene level.
   --  Runs_In_Editor: run the class's code in the editor too, as GDScript's @tool does.
   generic
      type Extended is new Godot.FileAccess.FileAccess with private;
      Name : Standard.String;
      Runs_In_Editor : Boolean := False;
   package Extension is

      procedure Register;

      --  The Ada object of Item, or null if Item is not an instance of this class.
      function Get (Item : Godot.Wrapper'Class) return access Extended;

   end Extension;

private

   --  Tell the runtime about this class, as the package elaborates.
   procedure Register;

end Godot.FileAccess;
