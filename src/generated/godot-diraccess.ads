--  GENERATED from extension_api.json by tools/generate.py. DO NOT EDIT.
--  Regenerate with: make generate

with Godot.Callables;
with Godot.Classes;
with Godot.Global_Scope;
with Godot.Properties;
with Godot.RefCounted;
with Godot.Signals;
with Interfaces;

package Godot.DirAccess is

   --  Provides methods for managing directories and their content.
   --
   --  This class is used to manage directories and their content, even outside of the project folder.
   --  DirAccess can't be instantiated directly. Instead it is created with a static method that takes a path for
   --  which it will be opened.
   --  Most of the methods have a static alternative that can be used without creating a DirAccess. Static
   --  methods only support absolute paths (including res:// and user://).
   --
   --    # Standard
   --    var dir = DirAccess.open("user://levels")
   --    dir.make_dir("world1")
   --    # Static
   --    DirAccess.make_dir_absolute("user://levels/world1")
   --
   --  Note: Accessing project ("res://") directories once exported may behave unexpectedly as some files are
   --  converted to engine-specific formats and their original source files may not be present in the expected
   --  PCK package. Because of this, to access resources in an exported project, it is recommended to use
   --  ResourceLoader instead of FileAccess.
   --  Here is an example on how to iterate through the files of a directory:
   --
   --    func dir_contents(path):
   --        var dir = DirAccess.open(path)
   --        if dir:
   --            dir.list_dir_begin()
   --            var file_name = dir.get_next()
   --            while file_name != "":
   --                if dir.current_is_dir():
   --                    print("Found directory: " + file_name)
   --                else:
   --                    print("Found file: " + file_name)
   --                file_name = dir.get_next()
   --        else:
   --            print("An error occurred when trying to access the path.")
   --
   --  Keep in mind that file names may change or be remapped after export. If you want to see the actual
   --  resource file list as it appears in the editor, use ResourceLoader.List_Directory instead.
   type DirAccess is new Godot.RefCounted.RefCounted with null record;

   --  Creates a new DirAccess object and opens an existing directory of the filesystem. The Path argument can be
   --  within the project tree (res://folder), the user directory (user://folder) or an absolute path of the user
   --  filesystem (e.g. /tmp/folder or C:\tmp\folder).
   --  Returns null if opening the directory failed. You can use Get_Open_Error to check the error that occurred.
   function Open (Path : Godot.GString) return Godot.DirAccess.DirAccess'Class;

   --  Returns the result of the last Open call in the current thread.
   function Get_Open_Error return Godot.Global_Scope.Error;

   --  Get_Open_Error, raising Godot_Error unless the result is OK.
   procedure Get_Open_Error;

   --  Creates a temporary directory. This directory will be freed when the returned DirAccess is freed.
   --  If Prefix is not empty, it will be prefixed to the directory name, separated by a -.
   --  If Keep is true, the directory is not deleted when the returned DirAccess is freed.
   --  Returns null if opening the directory failed. You can use Get_Open_Error to check the error that occurred.
   function Create_Temp
     (Prefix : Godot.GString := "";
      Keep   : Boolean := False) return Godot.DirAccess.DirAccess'Class;

   --  Initializes the stream used to list all files and directories using the Get_Next function, closing the
   --  currently opened stream if needed. Once the stream has been processed, it should typically be closed with
   --  List_Dir_End.
   --  Affected by include_hidden and include_navigational.
   --  Note: The order of files and directories returned by this method is not deterministic, and can vary
   --  between operating systems. If you want a list of all files or folders sorted alphabetically, use Get_Files
   --  or Get_Directories.
   function List_Dir_Begin (Self : Godot.DirAccess.DirAccess) return Godot.Global_Scope.Error;

   --  List_Dir_Begin, raising Godot_Error unless the result is OK.
   procedure List_Dir_Begin (Self : Godot.DirAccess.DirAccess);

   --  Returns the next element (file or directory) in the current directory.
   --  The name of the file or directory is returned (and not its full path). Once the stream has been fully
   --  processed, the method returns an empty String and closes the stream automatically (i.e. List_Dir_End would
   --  not be mandatory in such a case).
   function Get_Next (Self : Godot.DirAccess.DirAccess) return Godot.GString;

   --  Returns whether the current item processed with the last Get_Next call is a directory (. and .. are
   --  considered directories).
   function Current_Is_Dir (Self : Godot.DirAccess.DirAccess) return Boolean;

   --  Closes the current stream opened with List_Dir_Begin (whether it has been fully processed with Get_Next
   --  does not matter).
   procedure List_Dir_End (Self : Godot.DirAccess.DirAccess);

   --  Returns a PackedStringArray containing filenames of the directory contents, excluding directories. The
   --  array is sorted alphabetically.
   --  Affected by include_hidden.
   --  Note: When used on a res:// path in an exported project, only the files actually included in the PCK at
   --  the given folder level are returned. In practice, this means that since imported resources are stored in a
   --  top-level .godot/ folder, only paths to *.gd and *.import files are returned (plus a few files such as
   --  project.godot or project.binary and the project icon). In an exported project, the list of returned files
   --  will also vary depending on whether ProjectSettings.editor/export/convert_text_resources_to_binary is
   --  true.
   function Get_Files (Self : Godot.DirAccess.DirAccess) return Godot.PackedStringArray;

   --  Returns a PackedStringArray containing filenames of the directory contents, excluding directories, at the
   --  given Path. The array is sorted alphabetically.
   --  Use Get_Files if you want more control of what gets included.
   --  Note: When used on a res:// path in an exported project, only the files included in the PCK at the given
   --  folder level are returned. In practice, this means that since imported resources are stored in a top-level
   --  .godot/ folder, only paths to .gd and .import files are returned (plus a few other files, such as
   --  project.godot or project.binary and the project icon). In an exported project, the list of returned files
   --  will also vary depending on ProjectSettings.editor/export/convert_text_resources_to_binary.
   function Get_Files_At (Path : Godot.GString) return Godot.PackedStringArray;

   --  Returns a PackedStringArray containing filenames of the directory contents, excluding files. The array is
   --  sorted alphabetically.
   --  Affected by include_hidden and include_navigational.
   --  Note: The returned directories in the editor and after exporting in the res:// directory may differ as
   --  some files are converted to engine-specific formats when exported.
   function Get_Directories (Self : Godot.DirAccess.DirAccess) return Godot.PackedStringArray;

   --  Returns a PackedStringArray containing filenames of the directory contents, excluding files, at the given
   --  Path. The array is sorted alphabetically.
   --  Use Get_Directories if you want more control of what gets included.
   --  Note: The returned directories in the editor and after exporting in the res:// directory may differ as
   --  some files are converted to engine-specific formats when exported.
   function Get_Directories_At (Path : Godot.GString) return Godot.PackedStringArray;

   --  On Windows, returns the number of drives (partitions) mounted on the current filesystem.
   --  On macOS and Android, returns the number of mounted volumes.
   --  On Linux, returns the number of mounted volumes and GTK 3 bookmarks.
   --  On other platforms, the method returns 0.
   function Get_Drive_Count return Integer;

   --  On Windows, returns the name of the drive (partition) passed as an argument (e.g. C:).
   --  On macOS, returns the path to the mounted volume passed as an argument.
   --  On Linux, returns the path to the mounted volume or GTK 3 bookmark passed as an argument.
   --  On Android (API level 30+), returns the path to the mounted volume as an argument.
   --  On other platforms, or if the requested drive does not exist, returns an empty String.
   function Get_Drive_Name (Idx : Integer) return Godot.GString;

   --  On Windows, returns the label of the drive (partition) passed as an argument.
   --  On other platforms, or if the requested drive does not exist, returns an empty String.
   function Get_Drive_Label (Idx : Integer) return Godot.GString;

   --  Returns the currently opened directory's drive index. See Get_Drive_Name to convert returned index to the
   --  name of the drive.
   function Get_Current_Drive (Self : Godot.DirAccess.DirAccess) return Integer;

   --  Changes the currently opened directory to the one passed as an argument. The argument can be relative to
   --  the current directory (e.g. newdir or ../newdir), or an absolute path (e.g. /tmp/newdir or
   --  res://somedir/newdir).
   --  Returns one of the Error code constants (OK on success).
   --  Note: The new directory must be within the same scope, e.g. when you had opened a directory inside res://,
   --  you can't change it to user:// directory. If you need to open a directory in another access scope, use
   --  Open to create a new instance instead.
   function Change_Dir (Self : Godot.DirAccess.DirAccess; To_Dir : Godot.GString) return Godot.Global_Scope.Error;

   --  Change_Dir, raising Godot_Error unless the result is OK.
   procedure Change_Dir (Self : Godot.DirAccess.DirAccess; To_Dir : Godot.GString);

   --  Returns the absolute path to the currently opened directory (e.g. res://folder or C:\tmp\folder).
   function Get_Current_Dir (Self : Godot.DirAccess.DirAccess; Include_Drive : Boolean := True) return Godot.GString;

   --  Creates a directory. The argument can be relative to the current directory, or an absolute path. The
   --  target directory should be placed in an already existing directory (to create the full path recursively,
   --  see Make_Dir_Recursive).
   --  Returns one of the Error code constants (OK on success).
   function Make_Dir (Self : Godot.DirAccess.DirAccess; Path : Godot.GString) return Godot.Global_Scope.Error;

   --  Make_Dir, raising Godot_Error unless the result is OK.
   procedure Make_Dir (Self : Godot.DirAccess.DirAccess; Path : Godot.GString);

   --  Static version of Make_Dir. Supports only absolute paths.
   function Make_Dir_Absolute (Path : Godot.GString) return Godot.Global_Scope.Error;

   --  Make_Dir_Absolute, raising Godot_Error unless the result is OK.
   procedure Make_Dir_Absolute (Path : Godot.GString);

   --  Creates a target directory and all necessary intermediate directories in its path, by calling Make_Dir
   --  recursively. The argument can be relative to the current directory, or an absolute path.
   --  Returns one of the Error code constants (OK on success).
   function Make_Dir_Recursive
     (Self : Godot.DirAccess.DirAccess;
      Path : Godot.GString) return Godot.Global_Scope.Error;

   --  Make_Dir_Recursive, raising Godot_Error unless the result is OK.
   procedure Make_Dir_Recursive (Self : Godot.DirAccess.DirAccess; Path : Godot.GString);

   --  Static version of Make_Dir_Recursive. Supports only absolute paths.
   function Make_Dir_Recursive_Absolute (Path : Godot.GString) return Godot.Global_Scope.Error;

   --  Make_Dir_Recursive_Absolute, raising Godot_Error unless the result is OK.
   procedure Make_Dir_Recursive_Absolute (Path : Godot.GString);

   --  Returns whether the target file exists. The argument can be relative to the current directory, or an
   --  absolute path.
   --  For a static equivalent, use FileAccess.File_Exists.
   --  Note: Many resources types are imported (e.g. textures or sound files), and their source asset will not be
   --  included in the exported game, as only the imported version is used. See ResourceLoader.Exists for an
   --  alternative approach that takes resource remapping into account.
   function File_Exists (Self : Godot.DirAccess.DirAccess; Path : Godot.GString) return Boolean;

   --  Returns whether the target directory exists. The argument can be relative to the current directory, or an
   --  absolute path.
   --  Note: The returned bool in the editor and after exporting when used on a path in the res:// directory may
   --  be different. Some files are converted to engine-specific formats when exported, potentially changing the
   --  directory structure.
   function Dir_Exists (Self : Godot.DirAccess.DirAccess; Path : Godot.GString) return Boolean;

   --  Static version of Dir_Exists. Supports only absolute paths.
   --  Note: The returned bool in the editor and after exporting when used on a path in the res:// directory may
   --  be different. Some files are converted to engine-specific formats when exported, potentially changing the
   --  directory structure.
   function Dir_Exists_Absolute (Path : Godot.GString) return Boolean;

   --  Returns the available space on the current directory's disk, in bytes. Returns 0 if the platform-specific
   --  method to query the available space fails.
   function Get_Space_Left (Self : Godot.DirAccess.DirAccess) return Interfaces.Unsigned_64;

   --  Copies the From file to the To destination. Both arguments should be paths to files, either relative or
   --  absolute. If the destination file exists and is not access-protected, it will be overwritten.
   --  If Chmod_Flags is different than -1, the Unix permissions for the destination path will be set to the
   --  provided value, if available on the current operating system.
   --  Returns one of the Error code constants (OK on success).
   function Copy
     (Self        : Godot.DirAccess.DirAccess;
      From        : Godot.GString;
      To          : Godot.GString;
      Chmod_Flags : Integer := -1) return Godot.Global_Scope.Error;

   --  Copy, raising Godot_Error unless the result is OK.
   procedure Copy
     (Self        : Godot.DirAccess.DirAccess;
      From        : Godot.GString;
      To          : Godot.GString;
      Chmod_Flags : Integer := -1);

   --  Static version of Copy. Supports only absolute paths.
   function Copy_Absolute
     (From        : Godot.GString;
      To          : Godot.GString;
      Chmod_Flags : Integer := -1) return Godot.Global_Scope.Error;

   --  Copy_Absolute, raising Godot_Error unless the result is OK.
   procedure Copy_Absolute
     (From        : Godot.GString;
      To          : Godot.GString;
      Chmod_Flags : Integer := -1);

   --  Renames (move) the From file or directory to the To destination. Both arguments should be paths to files
   --  or directories, either relative or absolute. If the destination file or directory exists and is not
   --  access-protected, it will be overwritten.
   --  Returns one of the Error code constants (OK on success).
   function Rename
     (Self : Godot.DirAccess.DirAccess;
      From : Godot.GString;
      To   : Godot.GString) return Godot.Global_Scope.Error;

   --  Rename, raising Godot_Error unless the result is OK.
   procedure Rename
     (Self : Godot.DirAccess.DirAccess;
      From : Godot.GString;
      To   : Godot.GString);

   --  Static version of Rename. Supports only absolute paths.
   function Rename_Absolute (From : Godot.GString; To : Godot.GString) return Godot.Global_Scope.Error;

   --  Rename_Absolute, raising Godot_Error unless the result is OK.
   procedure Rename_Absolute (From : Godot.GString; To : Godot.GString);

   --  Permanently deletes the target file or an empty directory. The argument can be relative to the current
   --  directory, or an absolute path. If the target directory is not empty, the operation will fail.
   --  If you don't want to delete the file/directory permanently, use OS.Move_To_Trash instead.
   --  Returns one of the Error code constants (OK on success).
   function Remove (Self : Godot.DirAccess.DirAccess; Path : Godot.GString) return Godot.Global_Scope.Error;

   --  Remove, raising Godot_Error unless the result is OK.
   procedure Remove (Self : Godot.DirAccess.DirAccess; Path : Godot.GString);

   --  Static version of Remove. Supports only absolute paths.
   function Remove_Absolute (Path : Godot.GString) return Godot.Global_Scope.Error;

   --  Remove_Absolute, raising Godot_Error unless the result is OK.
   procedure Remove_Absolute (Path : Godot.GString);

   --  Returns true if the file or directory is a symbolic link, directory junction, or other reparse point.
   --  Note: This method is implemented on macOS, Linux, and Windows.
   function Is_Link (Self : Godot.DirAccess.DirAccess; Path : Godot.GString) return Boolean;

   --  Returns target of the symbolic link.
   --  Note: This method is implemented on macOS, Linux, and Windows.
   function Read_Link (Self : Godot.DirAccess.DirAccess; Path : Godot.GString) return Godot.GString;

   --  Creates symbolic link between files or folders.
   --  Note: On Windows, this method works only if the application is running with elevated privileges or
   --  Developer Mode is enabled.
   --  Note: This method is implemented on macOS, Linux, and Windows.
   function Create_Link
     (Self   : Godot.DirAccess.DirAccess;
      Source : Godot.GString;
      Target : Godot.GString) return Godot.Global_Scope.Error;

   --  Create_Link, raising Godot_Error unless the result is OK.
   procedure Create_Link
     (Self   : Godot.DirAccess.DirAccess;
      Source : Godot.GString;
      Target : Godot.GString);

   --  Returns true if the directory is a macOS bundle.
   --  Note: This method is implemented on macOS.
   function Is_Bundle (Self : Godot.DirAccess.DirAccess; Path : Godot.GString) return Boolean;

   --  If true, . and .. are included when navigating the directory.
   --  Affects List_Dir_Begin and Get_Directories.
   procedure Set_Include_Navigational (Self : Godot.DirAccess.DirAccess; Enable : Boolean);

   --  If true, . and .. are included when navigating the directory.
   --  Affects List_Dir_Begin and Get_Directories.
   function Get_Include_Navigational (Self : Godot.DirAccess.DirAccess) return Boolean;

   --  If true, hidden files are included when navigating the directory.
   --  Affects List_Dir_Begin, Get_Directories and Get_Files.
   procedure Set_Include_Hidden (Self : Godot.DirAccess.DirAccess; Enable : Boolean);

   --  If true, hidden files are included when navigating the directory.
   --  Affects List_Dir_Begin, Get_Directories and Get_Files.
   function Get_Include_Hidden (Self : Godot.DirAccess.DirAccess) return Boolean;

   --  Returns file system type name of the current directory's disk. Returned values are uppercase strings like
   --  NTFS, FAT32, EXFAT, APFS, EXT4, BTRFS, and so on.
   --  Note: This method is implemented on macOS, Linux, Windows and for PCK virtual file system.
   function Get_Filesystem_Type (Self : Godot.DirAccess.DirAccess) return Godot.GString;

   --  Returns true if the file system or directory use case sensitive file names.
   --  Note: This method is implemented on macOS, Linux (for EXT4 and F2FS filesystems only) and Windows. On
   --  other platforms, it always returns true.
   function Is_Case_Sensitive (Self : Godot.DirAccess.DirAccess; Path : Godot.GString) return Boolean;

   --  Returns true if paths Path_A and Path_B resolve to the same file system object. Returns false otherwise,
   --  even if the files are bit-for-bit identical (e.g., identical copies of the file that are not symbolic
   --  links).
   function Is_Equivalent
     (Self   : Godot.DirAccess.DirAccess;
      Path_A : Godot.GString;
      Path_B : Godot.GString) return Boolean;

   --  Make Extended, an Ada type derived from DirAccess, a new Godot class named Name. Give the procedures that
   --  override Godot's virtual methods (Ready => My_Ready'Access...); leave out the others. Instantiate at
   --  library level, and call Register when your library initializes at the Scene level (on the main thread).
   --  Runs_In_Editor: run the class's code in the editor too, as GDScript's @tool does.
   generic
      type Extended is new Godot.DirAccess.DirAccess with private;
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
        (Extended, Name, "DirAccess", Runs_In_Editor, Notification, Is_Abstract, Is_Virtual, Icon, Image,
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

end Godot.DirAccess;
