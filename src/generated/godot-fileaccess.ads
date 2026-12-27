--  GENERATED from extension_api.json by tools/generate.py. DO NOT EDIT.
--  Regenerate with: make generate

with Godot.Callables;
with Godot.Classes;
with Godot.Global_Scope;
with Godot.Properties;
with Godot.RefCounted;
with Godot.Signals;
with Interfaces;

package Godot.FileAccess is

   --  Provides methods for file reading and writing operations.
   --
   --  This class can be used to permanently store data in the user device's file system and to read from it.
   --  This is useful for storing game save data or player configuration files.
   --  Example: How to write and read from a file. The file named "save_game.dat" will be stored in the user data
   --  folder, as specified in the Data paths ($DOCS_URL/tutorials/io/data_paths.html) documentation:
   --
   --    func save_to_file(content):
   --        var file = FileAccess.open("user://save_game.dat", FileAccess.WRITE)
   --        file.store_string(content)
   --
   --    func load_from_file():
   --        var file = FileAccess.open("user://save_game.dat", FileAccess.READ)
   --        var content = file.get_as_text()
   --        return content
   --
   --  A FileAccess instance has its own file cursor, which is the position in bytes in the file where the next
   --  read/write operation will occur. Functions such as Get_8, Get_16, Store_8, and Store_16 will move the file
   --  cursor forward by the number of bytes read/written. The file cursor can be moved to a specific position
   --  using Seek or Seek_End, and its position can be retrieved using Get_Position.
   --  A FileAccess instance will close its file when the instance is freed. Since it inherits RefCounted, this
   --  happens automatically when it is no longer in use. Close can be called to close it earlier. In C#, the
   --  reference must be disposed manually, which can be done with the using statement or by calling the Dispose
   --  method directly.
   --  Note: To access project resources once exported, it is recommended to use ResourceLoader instead of
   --  FileAccess, as some files are converted to engine-specific formats and their original source files might
   --  not be present in the exported PCK package. If using FileAccess, make sure the file is included in the
   --  export by changing its import mode to Keep File (exported as is) in the Import dock, or, for files where
   --  this option is not available, change the non-resource export filter in the Export dialog to include the
   --  file's extension (e.g. *.txt).
   --  Note: Files are automatically closed only if the process exits "normally" (such as by clicking the window
   --  manager's close button or pressing Alt + F4). If you stop the project execution by pressing F8 while the
   --  project is running, the file won't be closed as the game process will be killed. You can work around this
   --  by calling Flush at regular intervals.
   type FileAccess is new Godot.RefCounted.RefCounted with null record;

   type ModeFlags is
      --  Opens the file for read operations. The file cursor is positioned at the beginning of the file.
     (READ,
      --  Opens the file for write operations. If the file exists, it is truncated to zero length and its
      --  contents are cleared. Otherwise, it is created.
      --  Note: When creating a file it must be in an already existing directory. To recursively create
      --  directories for a file path, see DirAccess.Make_Dir_Recursive.
      WRITE,
      --  Opens the file for read and write operations. Does not truncate the file. The file cursor is
      --  positioned at the beginning of the file.
      READ_WRITE,
      --  Opens the file for read and write operations. If the file exists, it is truncated to zero length and
      --  its contents are cleared. Otherwise, it is created. The file cursor is positioned at the beginning
      --  of the file.
      --  Note: When creating a file it must be in an already existing directory. To recursively create
      --  directories for a file path, see DirAccess.Make_Dir_Recursive.
      WRITE_READ);
   for ModeFlags use
     (READ => 1,
      WRITE => 2,
      READ_WRITE => 3,
      WRITE_READ => 7);
   for ModeFlags'Size use 64;

   type CompressionMode is
      --  Uses the FastLZ (https://fastlz.org/) compression method.
     (COMPRESSION_FASTLZ,
      --  Uses the DEFLATE (https://en.wikipedia.org/wiki/DEFLATE) compression method.
      COMPRESSION_DEFLATE,
      --  Uses the Zstandard (https://facebook.github.io/zstd/) compression method.
      COMPRESSION_ZSTD,
      --  Uses the gzip (https://www.gzip.org/) compression method.
      COMPRESSION_GZIP,
      --  Uses the brotli (https://github.com/google/brotli) compression method (only decompression is
      --  supported).
      COMPRESSION_BROTLI);
   for CompressionMode use
     (COMPRESSION_FASTLZ => 0,
      COMPRESSION_DEFLATE => 1,
      COMPRESSION_ZSTD => 2,
      COMPRESSION_GZIP => 3,
      COMPRESSION_BROTLI => 4);
   for CompressionMode'Size use 64;

   type UnixPermissionFlags is new Interfaces.Unsigned_64;
   --  Execute for other bit.
   UNIX_EXECUTE_OTHER     : constant UnixPermissionFlags := 1;
   --  Write for other bit.
   UNIX_WRITE_OTHER       : constant UnixPermissionFlags := 2;
   --  Read for other bit.
   UNIX_READ_OTHER        : constant UnixPermissionFlags := 4;
   --  Execute for group bit.
   UNIX_EXECUTE_GROUP     : constant UnixPermissionFlags := 8;
   --  Write for group bit.
   UNIX_WRITE_GROUP       : constant UnixPermissionFlags := 16;
   --  Read for group bit.
   UNIX_READ_GROUP        : constant UnixPermissionFlags := 32;
   --  Execute for owner bit.
   UNIX_EXECUTE_OWNER     : constant UnixPermissionFlags := 64;
   --  Write for owner bit.
   UNIX_WRITE_OWNER       : constant UnixPermissionFlags := 128;
   --  Read for owner bit.
   UNIX_READ_OWNER        : constant UnixPermissionFlags := 256;
   --  Restricted deletion (sticky) bit.
   UNIX_RESTRICTED_DELETE : constant UnixPermissionFlags := 512;
   --  Set group id on execution bit.
   UNIX_SET_GROUP_ID      : constant UnixPermissionFlags := 1024;
   --  Set user id on execution bit.
   UNIX_SET_USER_ID       : constant UnixPermissionFlags := 2048;

   --  Creates a new FileAccess object and opens the file for writing or reading, depending on the flags.
   --  Returns null if opening the file failed. You can use Get_Open_Error to check the error that occurred.
   function Open (Path : Godot.GString; Flags : Godot.FileAccess.ModeFlags) return Godot.FileAccess.FileAccess'Class;

   --  Creates a new FileAccess object and opens an encrypted file in write or read mode. You need to pass a
   --  binary key to encrypt/decrypt it.
   --  Note: The provided key must be 32 bytes long.
   --  Returns null if opening the file failed. You can use Get_Open_Error to check the error that occurred.
   function Open_Encrypted
     (Path       : Godot.GString;
      Mode_Flags : Godot.FileAccess.ModeFlags;
      Key        : Godot.PackedByteArray;
      Iv         : Godot.PackedByteArray := Godot.Empty) return Godot.FileAccess.FileAccess'Class;

   --  Creates a new FileAccess object and opens an encrypted file in write or read mode. You need to pass a
   --  password to encrypt/decrypt it.
   --  Returns null if opening the file failed. You can use Get_Open_Error to check the error that occurred.
   function Open_Encrypted_With_Pass
     (Path       : Godot.GString;
      Mode_Flags : Godot.FileAccess.ModeFlags;
      Pass       : Godot.GString) return Godot.FileAccess.FileAccess'Class;

   --  Creates a new FileAccess object and opens a compressed file for reading or writing.
   --  Note: Open_Compressed can only read files that were saved by Godot, not third-party compression formats.
   --  See GitHub issue #28999 (https://github.com/godotengine/godot/issues/28999) for a workaround.
   --  Returns null if opening the file failed. You can use Get_Open_Error to check the error that occurred.
   function Open_Compressed
     (Path             : Godot.GString;
      Mode_Flags       : Godot.FileAccess.ModeFlags;
      Compression_Mode : Godot.FileAccess.CompressionMode := Godot.FileAccess.COMPRESSION_FASTLZ)
     return Godot.FileAccess.FileAccess'Class;

   --  Returns the result of the last Open call in the current thread.
   function Get_Open_Error return Godot.Global_Scope.Error;

   --  Get_Open_Error, raising Godot_Error unless the result is OK.
   procedure Get_Open_Error;

   --  Creates a temporary file. This file will be freed when the returned FileAccess is freed.
   --  If Prefix is not empty, it will be prefixed to the file name, separated by a -.
   --  If Extension is not empty, it will be appended to the temporary file name.
   --  If Keep is true, the file is not deleted when the returned FileAccess is freed.
   --  Returns null if opening the file failed. You can use Get_Open_Error to check the error that occurred.
   function Create_Temp
     (Mode_Flags : Godot.FileAccess.ModeFlags;
      Prefix     : Godot.GString := "";
      Extension  : Godot.GString := "";
      Keep       : Boolean := False) return Godot.FileAccess.FileAccess'Class;

   --  Returns the whole Path file contents as a PackedByteArray without any decoding.
   --  Returns an empty PackedByteArray if an error occurred while opening the file. You can use Get_Open_Error
   --  to check the error that occurred.
   function Get_File_As_Bytes (Path : Godot.GString) return Godot.PackedByteArray;

   --  Returns the whole Path file contents as a String. Text is interpreted as being UTF-8 encoded.
   --  Returns an empty String if an error occurred while opening the file. You can use Get_Open_Error to check
   --  the error that occurred.
   function Get_File_As_String (Path : Godot.GString) return Godot.GString;

   --  Resizes the file to a specified length. The file must be open in a mode that permits writing. If the file
   --  is extended, NUL characters are appended. If the file is truncated, all data from the end file to the
   --  original length of the file is lost.
   function Resize (Self : Godot.FileAccess.FileAccess; Length : Long_Long_Integer) return Godot.Global_Scope.Error;

   --  Resize, raising Godot_Error unless the result is OK.
   procedure Resize (Self : Godot.FileAccess.FileAccess; Length : Long_Long_Integer);

   --  Writes the file's buffer to disk. Flushing is automatically performed when the file is closed. This means
   --  you don't need to call Flush manually before closing a file. Still, calling Flush can be used to ensure
   --  the data is safe even if the project crashes instead of being closed gracefully.
   --  Note: Only call Flush when you actually need it. Otherwise, it will decrease performance due to constant
   --  disk writes.
   procedure Flush (Self : Godot.FileAccess.FileAccess);

   --  Returns the path as a String for the current open file.
   function Get_Path (Self : Godot.FileAccess.FileAccess) return Godot.GString;

   --  Returns the absolute path as a String for the current open file.
   function Get_Path_Absolute (Self : Godot.FileAccess.FileAccess) return Godot.GString;

   --  Returns true if the file is currently opened.
   function Is_Open (Self : Godot.FileAccess.FileAccess) return Boolean;

   --  Sets the file cursor to the specified position in bytes, from the beginning of the file. This changes the
   --  value returned by Get_Position.
   procedure Seek (Self : Godot.FileAccess.FileAccess; Position : Interfaces.Unsigned_64);

   --  Sets the file cursor to the specified position in bytes, from the end of the file. This changes the value
   --  returned by Get_Position.
   --  Note: This is an offset, so you should use negative numbers otherwise the file cursor will move past the
   --  end of the file.
   procedure Seek_End (Self : Godot.FileAccess.FileAccess; Position : Long_Long_Integer := 0);

   --  Returns the file cursor's position in bytes from the beginning of the file. This is the file
   --  reading/writing cursor set by Seek or Seek_End and advanced by read/write operations.
   function Get_Position (Self : Godot.FileAccess.FileAccess) return Interfaces.Unsigned_64;

   --  Returns the size of the file in bytes. For a pipe, returns the number of bytes available for reading from
   --  the pipe.
   function Get_Length (Self : Godot.FileAccess.FileAccess) return Interfaces.Unsigned_64;

   --  Returns true if the file cursor has already read past the end of the file.
   --  Note: eof_reached() == false cannot be used to check whether there is more data available. To loop while
   --  there is more data available, use:
   --
   --    while file.get_position() < file.get_length():
   --        # Read data
   function Eof_Reached (Self : Godot.FileAccess.FileAccess) return Boolean;

   --  Returns the next 8 bits from the file as an integer. This advances the file cursor by 1 byte. See Store_8
   --  for details on what values can be stored and retrieved this way.
   function Get_8 (Self : Godot.FileAccess.FileAccess) return Interfaces.Unsigned_8;

   --  Returns the next 16 bits from the file as an integer. This advances the file cursor by 2 bytes. See
   --  Store_16 for details on what values can be stored and retrieved this way.
   function Get_16 (Self : Godot.FileAccess.FileAccess) return Interfaces.Unsigned_16;

   --  Returns the next 32 bits from the file as an integer. This advances the file cursor by 4 bytes. See
   --  Store_32 for details on what values can be stored and retrieved this way.
   function Get_32 (Self : Godot.FileAccess.FileAccess) return Interfaces.Unsigned_32;

   --  Returns the next 64 bits from the file as an integer. This advances the file cursor by 8 bytes. See
   --  Store_64 for details on what values can be stored and retrieved this way.
   function Get_64 (Self : Godot.FileAccess.FileAccess) return Interfaces.Unsigned_64;

   --  Returns the next 16 bits from the file as a half-precision floating-point number. This advances the file
   --  cursor by 2 bytes.
   function Get_Half (Self : Godot.FileAccess.FileAccess) return Float;

   --  Returns the next 32 bits from the file as a floating-point number. This advances the file cursor by 4
   --  bytes.
   function Get_Float (Self : Godot.FileAccess.FileAccess) return Float;

   --  Returns the next 64 bits from the file as a floating-point number. This advances the file cursor by 8
   --  bytes.
   function Get_Double (Self : Godot.FileAccess.FileAccess) return Long_Float;

   --  Returns the next bits from the file as a floating-point number. This advances the file cursor by either 4
   --  or 8 bytes, depending on the precision used by the Godot build that saved the file.
   --  If the file was saved by a Godot build compiled with the precision=single option (the default), the number
   --  of read bits for that file is 32. Otherwise, if compiled with the precision=double option, the number of
   --  read bits is 64.
   function Get_Real (Self : Godot.FileAccess.FileAccess) return Float;

   --  Returns next Length bytes of the file as a PackedByteArray. This advances the file cursor by Length bytes.
   function Get_Buffer (Self : Godot.FileAccess.FileAccess; Length : Long_Long_Integer) return Godot.PackedByteArray;

   --  Returns the next line of the file as a String. The returned string doesn't include newline (\n) or
   --  carriage return (\r) characters, but does include any other leading or trailing whitespace. This advances
   --  the file cursor to after the newline character at the end of the line.
   --  Text is interpreted as being UTF-8 encoded.
   function Get_Line (Self : Godot.FileAccess.FileAccess) return Godot.GString;

   --  Returns the next value of the file in CSV (Comma-Separated Values) format. You can pass a different
   --  delimiter Delim to use other than the default "," (comma). This delimiter must be one-character long, and
   --  cannot be a double quotation mark.
   --  Text is interpreted as being UTF-8 encoded. Text values must be enclosed in double quotes if they include
   --  the delimiter character. Double quotes within a text value can be escaped by doubling their occurrence.
   --  This advances the file cursor to after the newline character at the end of the line.
   --  For example, the following CSV lines are valid and will be properly parsed as two strings each:
   --
   --    Alice,"Hello, Bob!"
   --    Bob,Alice! What a surprise!
   --    Alice,"I thought you'd reply with ""Hello, world""."
   --
   --  Note how the second line can omit the enclosing quotes as it does not include the delimiter. However it
   --  could very well use quotes, it was only written without for demonstration purposes. The third line must
   --  use "" for each quotation mark that needs to be interpreted as such instead of the end of a text value.
   function Get_Csv_Line
     (Self  : Godot.FileAccess.FileAccess;
      Delim : Godot.GString := ",") return Godot.PackedStringArray;

   --  Returns the whole file as a String. Text is interpreted as being UTF-8 encoded. This ignores the file
   --  cursor and does not affect it.
   function Get_As_Text (Self : Godot.FileAccess.FileAccess) return Godot.GString;

   --  Returns an MD5 String representing the file at the given path or an empty String on failure.
   function Get_Md_5 (Path : Godot.GString) return Godot.GString;

   --  Returns an SHA-256 String representing the file at the given path or an empty String on failure.
   function Get_Sha_256 (Path : Godot.GString) return Godot.GString;

   --  If true, the file is read with big-endian endianness (https://en.wikipedia.org/wiki/Endianness). If false,
   --  the file is read with little-endian endianness. If in doubt, leave this to false as most files are written
   --  with little-endian endianness.
   --  Note: This is always reset to system endianness, which is little-endian on all supported platforms,
   --  whenever you open the file. Therefore, you must set big_endian after opening the file, not before.
   function Is_Big_Endian (Self : Godot.FileAccess.FileAccess) return Boolean;

   --  If true, the file is read with big-endian endianness (https://en.wikipedia.org/wiki/Endianness). If false,
   --  the file is read with little-endian endianness. If in doubt, leave this to false as most files are written
   --  with little-endian endianness.
   --  Note: This is always reset to system endianness, which is little-endian on all supported platforms,
   --  whenever you open the file. Therefore, you must set big_endian after opening the file, not before.
   procedure Set_Big_Endian (Self : Godot.FileAccess.FileAccess; Big_Endian : Boolean);

   --  Returns the last error that happened when trying to perform operations. Compare with the ERR_FILE_*
   --  constants from Error.
   function Get_Error (Self : Godot.FileAccess.FileAccess) return Godot.Global_Scope.Error;

   --  Get_Error, raising Godot_Error unless the result is OK.
   procedure Get_Error (Self : Godot.FileAccess.FileAccess);

   --  Returns the next Variant value from the file. If Allow_Objects is true, decoding objects is allowed. This
   --  advances the file cursor by the number of bytes read.
   --  Internally, this uses the same decoding mechanism as the @GlobalScope.Bytes_To_Var method, as described in
   --  the Binary serialization API ($DOCS_URL/tutorials/io/binary_serialization_api.html) documentation.
   --  Warning: Deserialized objects can contain code which gets executed. Do not use this option if the
   --  serialized object comes from untrusted sources to avoid potential security threats such as remote code
   --  execution.
   function Get_Var (Self : Godot.FileAccess.FileAccess; Allow_Objects : Boolean := False) return Godot.Variant;

   --  Stores an integer as 8 bits in the file. This advances the file cursor by 1 byte. Returns true if the
   --  operation is successful.
   --  Note: The Value should lie in the interval [0, 255]. Any other value will overflow and wrap around.
   --  Note: If an error occurs, the resulting value of the file position indicator is indeterminate.
   --  To store a signed integer, use Store_64, or convert it manually (see Store_16 for an example).
   function Store_8 (Self : Godot.FileAccess.FileAccess; Value : Interfaces.Unsigned_8) return Boolean;

   --  Stores an integer as 16 bits in the file. This advances the file cursor by 2 bytes. Returns true if the
   --  operation is successful.
   --  Note: The Value should lie in the interval [0, 2^16 - 1]. Any other value will overflow and wrap around.
   --  Note: If an error occurs, the resulting value of the file position indicator is indeterminate.
   --  To store a signed integer, use Store_64 or store a signed integer from the interval [-2^15, 2^15 - 1]
   --  (i.e. keeping one bit for the signedness) and compute its sign manually when reading. For example:
   --
   --    const MAX_15B = 1 << 15
   --    const MAX_16B = 1 << 16
   --
   --    func unsigned16_to_signed(unsigned):
   --        return (unsigned + MAX_15B) % MAX_16B - MAX_15B
   --
   --    func _ready():
   --        var f = FileAccess.open("user://file.dat", FileAccess.WRITE_READ)
   --        f.store_16(-42) # This wraps around and stores 65494 (2^16 - 42).
   --        f.store_16(121) # In bounds, will store 121.
   --        f.seek(0) # Go back to start to read the stored value.
   --        var read1 = f.get_16() # 65494
   --        var read2 = f.get_16() # 121
   --        var converted1 = unsigned16_to_signed(read1) # -42
   --        var converted2 = unsigned16_to_signed(read2) # 121
   function Store_16 (Self : Godot.FileAccess.FileAccess; Value : Interfaces.Unsigned_16) return Boolean;

   --  Stores an integer as 32 bits in the file. This advances the file cursor by 4 bytes. Returns true if the
   --  operation is successful.
   --  Note: The Value should lie in the interval [0, 2^32 - 1]. Any other value will overflow and wrap around.
   --  Note: If an error occurs, the resulting value of the file position indicator is indeterminate.
   --  To store a signed integer, use Store_64, or convert it manually (see Store_16 for an example).
   function Store_32 (Self : Godot.FileAccess.FileAccess; Value : Interfaces.Unsigned_32) return Boolean;

   --  Stores an integer as 64 bits in the file. This advances the file cursor by 8 bytes. Returns true if the
   --  operation is successful.
   --  Note: The Value must lie in the interval [-2^63, 2^63 - 1] (i.e. be a valid int value).
   --  Note: If an error occurs, the resulting value of the file position indicator is indeterminate.
   function Store_64 (Self : Godot.FileAccess.FileAccess; Value : Interfaces.Unsigned_64) return Boolean;

   --  Stores a half-precision floating-point number as 16 bits in the file. This advances the file cursor by 2
   --  bytes. Returns true if the operation is successful.
   --  Note: If an error occurs, the resulting value of the file position indicator is indeterminate.
   function Store_Half (Self : Godot.FileAccess.FileAccess; Value : Float) return Boolean;

   --  Stores a floating-point number as 32 bits in the file. This advances the file cursor by 4 bytes. Returns
   --  true if the operation is successful.
   --  Note: If an error occurs, the resulting value of the file position indicator is indeterminate.
   function Store_Float (Self : Godot.FileAccess.FileAccess; Value : Float) return Boolean;

   --  Stores a floating-point number as 64 bits in the file. This advances the file cursor by 8 bytes. Returns
   --  true if the operation is successful.
   --  Note: If an error occurs, the resulting value of the file position indicator is indeterminate.
   function Store_Double (Self : Godot.FileAccess.FileAccess; Value : Long_Float) return Boolean;

   --  Stores a floating-point number in the file. This advances the file cursor by either 4 or 8 bytes,
   --  depending on the precision used by the current Godot build.
   --  If using a Godot build compiled with the precision=single option (the default), this method will save a
   --  32-bit float. Otherwise, if compiled with the precision=double option, this will save a 64-bit float.
   --  Returns true if the operation is successful.
   --  Note: If an error occurs, the resulting value of the file position indicator is indeterminate.
   function Store_Real (Self : Godot.FileAccess.FileAccess; Value : Float) return Boolean;

   --  Stores the given array of bytes in the file. This advances the file cursor by the number of bytes written.
   --  Returns true if the operation is successful.
   --  Note: If an error occurs, the resulting value of the file position indicator is indeterminate.
   function Store_Buffer (Self : Godot.FileAccess.FileAccess; Buffer : Godot.PackedByteArray) return Boolean;

   --  Stores Line in the file followed by a newline character (\n), encoding the text as UTF-8. This advances
   --  the file cursor by the length of the line, after the newline character. The amount of bytes written
   --  depends on the UTF-8 encoded bytes, which may be different from String.Length which counts the number of
   --  UTF-32 codepoints. Returns true if the operation is successful.
   --  Note: If an error occurs, the resulting value of the file position indicator is indeterminate.
   function Store_Line (Self : Godot.FileAccess.FileAccess; Line : Godot.GString) return Boolean;

   --  Stores the given PackedStringArray in the file as a line formatted in the CSV (Comma-Separated Values)
   --  format. You can pass a different delimiter Delim to use other than the default "," (comma). This delimiter
   --  must be one-character long.
   --  Text will be encoded as UTF-8. Returns true if the operation is successful.
   --  Note: If an error occurs, the resulting value of the file position indicator is indeterminate.
   function Store_Csv_Line
     (Self   : Godot.FileAccess.FileAccess;
      Values : Godot.PackedStringArray;
      Delim  : Godot.GString := ",") return Boolean;

   --  Stores String in the file without a newline character (\n), encoding the text as UTF-8. This advances the
   --  file cursor by the length of the string in UTF-8 encoded bytes, which may be different from String.Length
   --  which counts the number of UTF-32 codepoints. Returns true if the operation is successful.
   --  Note: This method is intended to be used to write text files. The string is stored as a UTF-8 encoded
   --  buffer without string length or terminating zero, which means that it can't be loaded back easily. If you
   --  want to store a retrievable string in a binary file, consider using Store_Pascal_String instead. For
   --  retrieving strings from a text file, you can use get_buffer(length).get_string_from_utf8() (if you know
   --  the length) or Get_As_Text.
   --  Note: If an error occurs, the resulting value of the file position indicator is indeterminate.
   function Store_String (Self : Godot.FileAccess.FileAccess; String : Godot.GString) return Boolean;

   --  Stores any Variant value in the file. If Full_Objects is true, encoding objects is allowed (and can
   --  potentially include code). This advances the file cursor by the number of bytes written. Returns true if
   --  the operation is successful.
   --  Internally, this uses the same encoding mechanism as the @GlobalScope.Var_To_Bytes method, as described in
   --  the Binary serialization API ($DOCS_URL/tutorials/io/binary_serialization_api.html) documentation.
   --  Note: Not all properties are included. Only properties that are configured with the PROPERTY_USAGE_STORAGE
   --  flag set will be serialized. You can add a new usage flag to a property by overriding the
   --  Object.Get_Property_List method in your class. You can also check how property usage is configured by
   --  calling Object.Get_Property_List. See PropertyUsageFlags for the possible usage flags.
   --  Note: If an error occurs, the resulting value of the file position indicator is indeterminate.
   function Store_Var
     (Self         : Godot.FileAccess.FileAccess;
      Value        : Godot.Variant;
      Full_Objects : Boolean := False) return Boolean;

   --  Stores the given String as a line in the file in Pascal format (i.e. also store the length of the string).
   --  Text will be encoded as UTF-8. This advances the file cursor by the number of bytes written depending on
   --  the UTF-8 encoded bytes, which may be different from String.Length which counts the number of UTF-32
   --  codepoints. Returns true if the operation is successful.
   --  Note: If an error occurs, the resulting value of the file position indicator is indeterminate.
   function Store_Pascal_String (Self : Godot.FileAccess.FileAccess; String : Godot.GString) return Boolean;

   --  Returns a String saved in Pascal format from the file, meaning that the length of the string is explicitly
   --  stored at the start. See Store_Pascal_String. This may include newline characters. The file cursor is
   --  advanced after the bytes read.
   --  Text is interpreted as being UTF-8 encoded.
   function Get_Pascal_String (Self : Godot.FileAccess.FileAccess) return Godot.GString;

   --  Closes the currently opened file and prevents subsequent read/write operations. Use Flush to persist the
   --  data to disk without closing the file.
   --  Note: FileAccess will automatically close when it's freed, which happens when it goes out of scope or when
   --  it gets assigned with null. In C# the reference must be disposed after we are done using it, this can be
   --  done with the using statement or calling the Dispose method directly.
   procedure Close (Self : Godot.FileAccess.FileAccess);

   --  Returns true if the file exists in the given path.
   --  Note: Many resources types are imported (e.g. textures or sound files), and their source asset will not be
   --  included in the exported game, as only the imported version is used. See ResourceLoader.Exists for an
   --  alternative approach that takes resource remapping into account.
   --  For a non-static, relative equivalent, use DirAccess.File_Exists.
   function File_Exists (Path : Godot.GString) return Boolean;

   --  Returns the last time the File was modified in Unix timestamp format, or 0 on error. This Unix timestamp
   --  can be converted to another format using the Time singleton.
   function Get_Modified_Time (File : Godot.GString) return Interfaces.Unsigned_64;

   --  Returns the last time the File was accessed in Unix timestamp format, or 0 on error. This Unix timestamp
   --  can be converted to another format using the Time singleton.
   function Get_Access_Time (File : Godot.GString) return Interfaces.Unsigned_64;

   --  Returns the size of the file at the given path, in bytes, or -1 on error.
   function Get_Size (File : Godot.GString) return Long_Long_Integer;

   --  Returns the UNIX permissions of the file at the given path.
   --  Note: This method is implemented on iOS, Linux/BSD, and macOS.
   function Get_Unix_Permissions (File : Godot.GString) return Godot.FileAccess.UnixPermissionFlags;

   --  Sets file UNIX permissions.
   --  Note: This method is implemented on iOS, Linux/BSD, and macOS.
   function Set_Unix_Permissions
     (File        : Godot.GString;
      Permissions : Godot.FileAccess.UnixPermissionFlags) return Godot.Global_Scope.Error;

   --  Set_Unix_Permissions, raising Godot_Error unless the result is OK.
   procedure Set_Unix_Permissions (File : Godot.GString; Permissions : Godot.FileAccess.UnixPermissionFlags);

   --  Returns true if the hidden attribute is set on the file at the given path.
   --  Note: This method is implemented on iOS, BSD, macOS, and Windows.
   function Get_Hidden_Attribute (File : Godot.GString) return Boolean;

   --  Sets file hidden attribute.
   --  Note: This method is implemented on iOS, BSD, macOS, and Windows.
   function Set_Hidden_Attribute (File : Godot.GString; Hidden : Boolean) return Godot.Global_Scope.Error;

   --  Set_Hidden_Attribute, raising Godot_Error unless the result is OK.
   procedure Set_Hidden_Attribute (File : Godot.GString; Hidden : Boolean);

   --  Sets file read only attribute.
   --  Note: This method is implemented on iOS, BSD, macOS, and Windows.
   function Set_Read_Only_Attribute (File : Godot.GString; Ro : Boolean) return Godot.Global_Scope.Error;

   --  Set_Read_Only_Attribute, raising Godot_Error unless the result is OK.
   procedure Set_Read_Only_Attribute (File : Godot.GString; Ro : Boolean);

   --  Returns true if the read only attribute is set on the file at the given path.
   --  Note: This method is implemented on iOS, BSD, macOS, and Windows.
   function Get_Read_Only_Attribute (File : Godot.GString) return Boolean;

   --  Reads the file extended attribute with name Attribute_Name as a byte array.
   --  Note: This method is implemented on Linux, macOS, and Windows.
   --  Note: Extended attributes support depends on the file system. Attributes will be lost when the file is
   --  moved between incompatible file systems.
   --  Note: On Linux, only "user" namespace attributes are accessible, namespace prefix should not be included.
   --  Note: On Windows, alternate data streams are used to store extended attributes.
   function Get_Extended_Attribute
     (File           : Godot.GString;
      Attribute_Name : Godot.GString) return Godot.PackedByteArray;

   --  Reads the file extended attribute with name Attribute_Name as a UTF-8 encoded string.
   --  Note: This method is implemented on Linux, macOS, and Windows.
   --  Note: Extended attributes support depends on the file system. Attributes will be lost when the file is
   --  moved between incompatible file systems.
   --  Note: On Linux, only "user" namespace attributes are accessible, namespace prefix should not be included.
   --  Note: On Windows, alternate data streams are used to store extended attributes.
   function Get_Extended_Attribute_String (File : Godot.GString; Attribute_Name : Godot.GString) return Godot.GString;

   --  Writes file extended attribute with name Attribute_Name as a byte array.
   --  Note: This method is implemented on Linux, macOS, and Windows.
   --  Note: Extended attributes support depends on the file system. Attributes will be lost when the file is
   --  moved between incompatible file systems.
   --  Note: On Linux, only "user" namespace attributes are accessible, namespace prefix should not be included.
   --  Note: On Windows, alternate data streams are used to store extended attributes.
   function Set_Extended_Attribute
     (File           : Godot.GString;
      Attribute_Name : Godot.GString;
      Data           : Godot.PackedByteArray) return Godot.Global_Scope.Error;

   --  Set_Extended_Attribute, raising Godot_Error unless the result is OK.
   procedure Set_Extended_Attribute
     (File           : Godot.GString;
      Attribute_Name : Godot.GString;
      Data           : Godot.PackedByteArray);

   --  Writes file extended attribute with name Attribute_Name as a UTF-8 encoded string.
   --  Note: This method is implemented on Linux, macOS, and Windows.
   --  Note: Extended attributes support depends on the file system. Attributes will be lost when the file is
   --  moved between incompatible file systems.
   --  Note: On Linux, only "user" namespace attributes are accessible, namespace prefix should not be included.
   --  Note: On Windows, alternate data streams are used to store extended attributes.
   function Set_Extended_Attribute_String
     (File           : Godot.GString;
      Attribute_Name : Godot.GString;
      Data           : Godot.GString) return Godot.Global_Scope.Error;

   --  Set_Extended_Attribute_String, raising Godot_Error unless the result is OK.
   procedure Set_Extended_Attribute_String
     (File           : Godot.GString;
      Attribute_Name : Godot.GString;
      Data           : Godot.GString);

   --  Removes file extended attribute with name Attribute_Name.
   --  Note: This method is implemented on Linux, macOS, and Windows.
   --  Note: Extended attributes support depends on the file system. Attributes will be lost when the file is
   --  moved between incompatible file systems.
   --  Note: On Linux, only "user" namespace attributes are accessible, namespace prefix should not be included.
   --  Note: On Windows, alternate data streams are used to store extended attributes.
   function Remove_Extended_Attribute
     (File           : Godot.GString;
      Attribute_Name : Godot.GString) return Godot.Global_Scope.Error;

   --  Remove_Extended_Attribute, raising Godot_Error unless the result is OK.
   procedure Remove_Extended_Attribute (File : Godot.GString; Attribute_Name : Godot.GString);

   --  Returns a list of file extended attributes.
   --  Note: This method is implemented on Linux, macOS, and Windows.
   --  Note: Extended attributes support depends on the file system. Attributes will be lost when the file is
   --  moved between incompatible file systems.
   --  Note: On Linux, only "user" namespace attributes are accessible, namespace prefix should not be included.
   --  Note: On Windows, alternate data streams are used to store extended attributes.
   function Get_Extended_Attributes_List (File : Godot.GString) return Godot.PackedStringArray;

   --  Make Extended, an Ada type derived from FileAccess, a new Godot class named Name. Give the procedures that
   --  override Godot's virtual methods (Ready => My_Ready'Access...); leave out the others. Instantiate at
   --  library level, and call Register when your library initializes at the Scene level (on the main thread).
   --  Runs_In_Editor: run the class's code in the editor too, as GDScript's @tool does.
   generic
      type Extended is new Godot.FileAccess.FileAccess with private;
      Name : Standard.String;
      Runs_In_Editor : Boolean := False;
      --  Every notification the object receives, as _notification in GDScript: What is one of the
      --  NOTIFICATION_ constants of this class and its ancestors, such as NOTIFICATION_READY.
      Notification : access procedure (Self : in out Extended; What : Integer) := null;
      --  The class options and object callbacks below are documented in Godot.Classes.
      Is_Abstract : Boolean := False;
      Is_Virtual : Boolean := False;
      Icon : Standard.String := "";
      Image : access function (Self : Extended) return Standard.String := null;
      Revert_Property : access function
        (Self : Extended; Property : Standard.String; Value : out Godot.Variant) return Boolean := null;
      Validate_Property : access procedure
        (Self : Extended; Property : Standard.String; Usage : in out Godot.Global_Scope.PropertyUsageFlags)
        := null;
      Get_Property : access function
        (Self : Extended; Property : Standard.String; Value : out Godot.Variant) return Boolean := null;
      Set_Property : access function
        (Self : in out Extended; Property : Standard.String; Value : Godot.Variant) return Boolean := null;
      Property_List : access function (Self : Extended) return Godot.Properties.Property_List := null;
   package Extension is

      package Shared is new Godot.Classes
        (Extended, Name, "FileAccess", Runs_In_Editor, Notification, Is_Abstract, Is_Virtual, Icon, Image,
         Revert_Property, Validate_Property, Get_Property, Set_Property, Property_List);

      --  Make the class known to Godot, with the overrides given and every method, property and signal
      --  instantiated so far.
      procedure Register;

      --  Methods, properties and signals: see Godot.Classes, which documents them.
      procedure Add_Signal
        (Signal    : Standard.String;
         Arguments : Godot.Signals.Argument_List := Godot.Signals.NO_ARGUMENTS) renames Shared.Add_Signal;
      subtype Method is Shared.Method;
      function To_Callable (Self : Extended; Call : not null Method) return Godot.Callable
        renames Shared.To_Callable;
      procedure Add_Method
        (Method_Name : Standard.String;
         Call        : not null Method;
         Arguments   : Godot.Signals.Argument_List := Godot.Signals.NO_ARGUMENTS;
         Defaults    : Godot.Variant_Array := Godot.NO_VARIANTS) renames Shared.Add_Method;
      subtype Function_Method is Shared.Function_Method;
      procedure Add_Method
        (Method_Name : Standard.String;
         Call        : not null Function_Method;
         Arguments   : Godot.Signals.Argument_List := Godot.Signals.NO_ARGUMENTS;
         Result      : Godot.Variant_Type := Godot.TYPE_NIL;
         Defaults    : Godot.Variant_Array := Godot.NO_VARIANTS) renames Shared.Add_Method;
      procedure Add_Static_Method
        (Method_Name : Standard.String;
         Call        : not null Godot.Callables.Procedure_Access;
         Arguments   : Godot.Signals.Argument_List := Godot.Signals.NO_ARGUMENTS;
         Defaults    : Godot.Variant_Array := Godot.NO_VARIANTS) renames Shared.Add_Static_Method;
      procedure Add_Static_Method
        (Method_Name : Standard.String;
         Call        : not null Godot.Callables.Function_Access;
         Arguments   : Godot.Signals.Argument_List := Godot.Signals.NO_ARGUMENTS;
         Result      : Godot.Variant_Type := Godot.TYPE_NIL;
         Defaults    : Godot.Variant_Array := Godot.NO_VARIANTS) renames Shared.Add_Static_Method;
      subtype Getter is Shared.Getter;
      subtype Setter is Shared.Setter;
      procedure Add_Property
        (Property    : Standard.String;
         Kind        : Godot.Variant_Type;
         Get         : not null Getter;
         Set         : Setter := null;
         Hint        : Godot.Global_Scope.PropertyHint := Godot.Global_Scope.PROPERTY_HINT_NONE;
         Hint_String : Standard.String := "";
         Usage       : Godot.Global_Scope.PropertyUsageFlags := Godot.Global_Scope.PROPERTY_USAGE_DEFAULT)
        renames Shared.Add_Property;
      function Get (Item : Godot.Wrapper'Class) return access Extended renames Shared.Get;
      procedure Add_Constant
        (Constant_Name : Standard.String;
         Value         : Long_Long_Integer;
         Enum_Name     : Standard.String := "";
         Bitfield      : Boolean := False) renames Shared.Add_Constant;
      procedure Add_Group (Group_Name : Standard.String; Prefix : Standard.String := "")
        renames Shared.Add_Group;
      procedure Add_Subgroup (Subgroup_Name : Standard.String; Prefix : Standard.String := "")
        renames Shared.Add_Subgroup;
      procedure Add_Editor_Plugin renames Shared.Add_Editor_Plugin;

      --  Typed properties of common types, added by plain calls after Register (see Godot.Classes.Typed).
      package Booleans is new Shared.Typed (Boolean, Godot.To_Variant, Godot.From_Variant, Godot.Kind_Of);
      package Integers is new Shared.Typed
        (Long_Long_Integer, Godot.To_Variant, Godot.From_Variant, Godot.Kind_Of);
      package Floats is new Shared.Typed (Long_Float, Godot.To_Variant, Godot.From_Variant, Godot.Kind_Of);
      package Strings is new Shared.Typed
        (Standard.String, Godot.To_Variant, Godot.From_Variant, Godot.Kind_Of);
      package Vector2s is new Shared.Typed
        (Godot.Vector2, Godot.To_Variant, Godot.From_Variant, Godot.Kind_Of);
      package Vector3s is new Shared.Typed
        (Godot.Vector3, Godot.To_Variant, Godot.From_Variant, Godot.Kind_Of);

      generic package Property renames Shared.Property;
      generic package Read_Only_Property renames Shared.Read_Only_Property;
      generic package Indexed_Property renames Shared.Indexed_Property;
      generic package Typed renames Shared.Typed;
      generic package Enumeration renames Shared.Enumeration;
      generic package Group renames Shared.Group;
      generic package Subgroup renames Shared.Subgroup;
      generic package Function_0 renames Shared.Function_0;
      generic package Function_1 renames Shared.Function_1;
      generic package Function_2 renames Shared.Function_2;
      generic package Function_3 renames Shared.Function_3;
      generic package Function_4 renames Shared.Function_4;
      generic package Procedure_0 renames Shared.Procedure_0;
      generic package Procedure_1 renames Shared.Procedure_1;
      generic package Procedure_2 renames Shared.Procedure_2;
      generic package Procedure_3 renames Shared.Procedure_3;
      generic package Procedure_4 renames Shared.Procedure_4;
      generic package Signal_0 renames Shared.Signal_0;
      generic package Signal_1 renames Shared.Signal_1;
      generic package Signal_2 renames Shared.Signal_2;
      generic package Signal_3 renames Shared.Signal_3;
      generic package Signal_4 renames Shared.Signal_4;
      generic package Script_Procedure_0 renames Shared.Script_Procedure_0;
      generic package Script_Procedure_1 renames Shared.Script_Procedure_1;
      generic package Script_Procedure_2 renames Shared.Script_Procedure_2;
      generic package Script_Procedure_3 renames Shared.Script_Procedure_3;
      generic package Script_Procedure_4 renames Shared.Script_Procedure_4;
      generic package Script_Function_0 renames Shared.Script_Function_0;
      generic package Script_Function_1 renames Shared.Script_Function_1;
      generic package Script_Function_2 renames Shared.Script_Function_2;
      generic package Script_Function_3 renames Shared.Script_Function_3;
      generic package Script_Function_4 renames Shared.Script_Function_4;

   end Extension;

private

   --  Tell the runtime about this class, as the package elaborates.
   procedure Register;

end Godot.FileAccess;
