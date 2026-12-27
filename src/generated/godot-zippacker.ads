--  GENERATED from extension_api.json by tools/generate.py. DO NOT EDIT.
--  Regenerate with: make generate

with Godot.Callables;
with Godot.Classes;
with Godot.Global_Scope;
with Godot.Properties;
with Godot.RefCounted;
with Godot.Signals;
with Interfaces;
limited with Godot.FileAccess;

package Godot.ZIPPacker is

   --  Allows the creation of ZIP files.
   --
   --  This class implements a writer that allows storing the multiple blobs in a ZIP archive. See also ZIPReader
   --  and PCKPacker.
   --
   --    # Create a ZIP archive with a single file at its root.
   --    func write_zip_file():
   --        var writer = ZIPPacker.new()
   --        var err = writer.open("user://archive.zip")
   --        if err != OK:
   --            return err
   --        writer.start_file("hello.txt")
   --        writer.write_file("Hello World".to_utf8_buffer())
   --        writer.close_file()
   --
   --        writer.close()
   --        return OK
   type ZIPPacker is new Godot.RefCounted.RefCounted with null record;

   type ZipAppend is
      --  Create a new zip archive at the given path.
     (APPEND_CREATE,
      --  Append a new zip archive to the end of the already existing file at the given path.
      APPEND_CREATEAFTER,
      --  Add new files to the existing zip archive at the given path.
      APPEND_ADDINZIP);
   for ZipAppend use
     (APPEND_CREATE => 0,
      APPEND_CREATEAFTER => 1,
      APPEND_ADDINZIP => 2);
   for ZipAppend'Size use 64;

   type CompressionLevel is
      --  Start a file with the default Deflate compression level (6). This is a good compromise between speed
      --  and file size.
     (COMPRESSION_DEFAULT,
      --  Start a file with no compression. This is also known as the "Store" compression mode and is the
      --  fastest method of packing files inside a ZIP archive. Consider using this mode for files that are
      --  already compressed (such as JPEG, PNG, MP3, or Ogg Vorbis files).
      COMPRESSION_NONE,
      --  Start a file with the fastest Deflate compression level (1). This is fast to compress, but results
      --  in larger file sizes than COMPRESSION_DEFAULT. Decompression speed is generally unaffected by the
      --  chosen compression level.
      COMPRESSION_FAST,
      --  Start a file with the best Deflate compression level (9). This is slow to compress, but results in
      --  smaller file sizes than COMPRESSION_DEFAULT. Decompression speed is generally unaffected by the
      --  chosen compression level.
      COMPRESSION_BEST);
   for CompressionLevel use
     (COMPRESSION_DEFAULT => -1,
      COMPRESSION_NONE => 0,
      COMPRESSION_FAST => 1,
      COMPRESSION_BEST => 9);
   for CompressionLevel'Size use 64;

   --  A new ZIPPacker, like ZIPPacker.new () in GDScript.
   function Create return ZIPPacker'Class;

   --  Opens a zip file for writing at the given path using the specified write mode.
   --  This must be called before everything else.
   function Open
     (Self   : Godot.ZIPPacker.ZIPPacker;
      Path   : Godot.GString;
      Append : Godot.ZIPPacker.ZipAppend := Godot.ZIPPacker.APPEND_CREATE) return Godot.Global_Scope.Error;

   --  Open, raising Godot_Error unless the result is OK.
   procedure Open
     (Self   : Godot.ZIPPacker.ZIPPacker;
      Path   : Godot.GString;
      Append : Godot.ZIPPacker.ZipAppend := Godot.ZIPPacker.APPEND_CREATE);

   --  The compression level used when Start_File is called. Use ZIPPacker.CompressionLevel as a reference.
   procedure Set_Compression_Level (Self : Godot.ZIPPacker.ZIPPacker; Compression_Level : Integer);

   --  The compression level used when Start_File is called. Use ZIPPacker.CompressionLevel as a reference.
   function Get_Compression_Level (Self : Godot.ZIPPacker.ZIPPacker) return Integer;

   --  Adds directory to the archive. If Modified_Time is set to 0, current system time is used.
   --  Note: Directories are automatically created when Start_File is called, use this function before adding
   --  files to create directories with custom permissions and modification time.
   function Add_Directory
     (Self          : Godot.ZIPPacker.ZIPPacker;
      Path          : Godot.GString;
      Permissions   : Godot.FileAccess.UnixPermissionFlags;
      Modified_Time : Interfaces.Unsigned_64 := 0) return Godot.Global_Scope.Error;

   --  Add_Directory, raising Godot_Error unless the result is OK.
   procedure Add_Directory
     (Self          : Godot.ZIPPacker.ZIPPacker;
      Path          : Godot.GString;
      Permissions   : Godot.FileAccess.UnixPermissionFlags;
      Modified_Time : Interfaces.Unsigned_64 := 0);

   --  Add_Directory with Permissions at its default.
   function Add_Directory
     (Self          : Godot.ZIPPacker.ZIPPacker;
      Path          : Godot.GString;
      Modified_Time : Interfaces.Unsigned_64 := 0) return Godot.Global_Scope.Error;

   --  Add_Directory, raising Godot_Error unless the result is OK.
   procedure Add_Directory
     (Self          : Godot.ZIPPacker.ZIPPacker;
      Path          : Godot.GString;
      Modified_Time : Interfaces.Unsigned_64 := 0);

   --  Starts writing to a file within the archive. Only one file can be written at the same time. If
   --  Modified_Time is set to 0, current system time is used.
   --  Must be called after Open.
   function Start_File
     (Self          : Godot.ZIPPacker.ZIPPacker;
      Path          : Godot.GString;
      Permissions   : Godot.FileAccess.UnixPermissionFlags;
      Modified_Time : Interfaces.Unsigned_64 := 0) return Godot.Global_Scope.Error;

   --  Start_File, raising Godot_Error unless the result is OK.
   procedure Start_File
     (Self          : Godot.ZIPPacker.ZIPPacker;
      Path          : Godot.GString;
      Permissions   : Godot.FileAccess.UnixPermissionFlags;
      Modified_Time : Interfaces.Unsigned_64 := 0);

   --  Start_File with Permissions at its default.
   function Start_File
     (Self          : Godot.ZIPPacker.ZIPPacker;
      Path          : Godot.GString;
      Modified_Time : Interfaces.Unsigned_64 := 0) return Godot.Global_Scope.Error;

   --  Start_File, raising Godot_Error unless the result is OK.
   procedure Start_File
     (Self          : Godot.ZIPPacker.ZIPPacker;
      Path          : Godot.GString;
      Modified_Time : Interfaces.Unsigned_64 := 0);

   --  Write the given Data to the file.
   --  Needs to be called after Start_File.
   function Write_File
     (Self : Godot.ZIPPacker.ZIPPacker;
      Data : Godot.PackedByteArray) return Godot.Global_Scope.Error;

   --  Write_File, raising Godot_Error unless the result is OK.
   procedure Write_File (Self : Godot.ZIPPacker.ZIPPacker; Data : Godot.PackedByteArray);

   --  Stops writing to a file within the archive.
   --  It will fail if there is no open file.
   function Close_File (Self : Godot.ZIPPacker.ZIPPacker) return Godot.Global_Scope.Error;

   --  Close_File, raising Godot_Error unless the result is OK.
   procedure Close_File (Self : Godot.ZIPPacker.ZIPPacker);

   --  Closes the underlying resources used by this instance.
   function Close (Self : Godot.ZIPPacker.ZIPPacker) return Godot.Global_Scope.Error;

   --  Close, raising Godot_Error unless the result is OK.
   procedure Close (Self : Godot.ZIPPacker.ZIPPacker);

   --  Make Extended, an Ada type derived from ZIPPacker, a new Godot class named Name. Give the procedures that
   --  override Godot's virtual methods (Ready => My_Ready'Access...); leave out the others. Instantiate at
   --  library level, and call Register when your library initializes at the Scene level (on the main thread).
   --  Runs_In_Editor: run the class's code in the editor too, as GDScript's @tool does.
   generic
      type Extended is new Godot.ZIPPacker.ZIPPacker with private;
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
        (Extended, Name, "ZIPPacker", Runs_In_Editor, Notification, Is_Abstract, Is_Virtual, Icon, Image,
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

end Godot.ZIPPacker;
