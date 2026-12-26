--  GENERATED from extension_api.json by tools/generate.py. DO NOT EDIT.
--  Regenerate with: make generate

with Godot.Runtime;
with System;
with Ada.Unchecked_Deallocation;
with System.Address_To_Access_Conversions;
with Godot.Registry;

package body Godot.DirAccess is

   pragma Warnings (Off, "use clause for type*");
   use type Interfaces.Integer_64;
   use type Interfaces.Unsigned_8;
   pragma Warnings (On, "use clause for type*");

   function Make (Handle : System.Address; Counted : Boolean) return Godot.Wrapper'Class is
   begin
      return Result : Godot.DirAccess.DirAccess do
         Godot.Wrapper (Result).Handle := Handle;
         Godot.Wrapper (Result).Counted := Counted;
      end return;
   end Make;

   Open_Bind : Runtime.Method_Cache;

   function Open (Path : Godot.GString) return Godot.DirAccess.DirAccess'Class is
      Result : aliased System.Address := System.Null_Address;
   begin
      Runtime.Call (Open_Bind, "DirAccess", "open", 1923528528, System.Null_Address, [Path.Value.Native'Address],
         Result'Address);
      return Godot.DirAccess.DirAccess'Class (Runtime.Wrap (Result, Godot.DirAccess.DirAccess'Tag, Owned => True));
   end Open;

   Get_Open_Error_Bind : Runtime.Method_Cache;

   function Get_Open_Error return Godot.Global_Scope.Error is
      Result : aliased Interfaces.Integer_64 := 0;
   begin
      Runtime.Call (Get_Open_Error_Bind, "DirAccess", "get_open_error", 166280745, System.Null_Address,
         Runtime.NO_ARGUMENTS, Result'Address);
      return Godot.Global_Scope.Error'Enum_Val (Result);
   end Get_Open_Error;

   procedure Get_Open_Error is
      Status_Of_Call : constant Godot.Global_Scope.Error := Get_Open_Error;
   begin
      if Godot.Global_Scope."/=" (Status_Of_Call, Godot.Global_Scope.OK) then
         raise Godot_Error with "DirAccess.get_open_error: " & Status_Of_Call'Image;
      end if;
   end Get_Open_Error;

   Create_Temp_Bind : Runtime.Method_Cache;

   function Create_Temp
     (Prefix : Godot.GString := "";
      Keep   : Boolean := False) return Godot.DirAccess.DirAccess'Class is
      Keep_Argument : aliased constant Interfaces.Unsigned_8 := Boolean'Pos (Keep);
      Result : aliased System.Address := System.Null_Address;
   begin
      Runtime.Call (Create_Temp_Bind, "DirAccess", "create_temp", 812913566, System.Null_Address,
         [Prefix.Value.Native'Address, Keep_Argument'Address], Result'Address);
      return Godot.DirAccess.DirAccess'Class (Runtime.Wrap (Result, Godot.DirAccess.DirAccess'Tag, Owned => True));
   end Create_Temp;

   List_Dir_Begin_Bind : Runtime.Method_Cache;

   function List_Dir_Begin (Self : Godot.DirAccess.DirAccess) return Godot.Global_Scope.Error is
      Result : aliased Interfaces.Integer_64 := 0;
   begin
      Runtime.Call (List_Dir_Begin_Bind, "DirAccess", "list_dir_begin", 166280745,
         Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, Result'Address);
      return Godot.Global_Scope.Error'Enum_Val (Result);
   end List_Dir_Begin;

   procedure List_Dir_Begin (Self : Godot.DirAccess.DirAccess) is
      Status_Of_Call : constant Godot.Global_Scope.Error := List_Dir_Begin (Self => Self);
   begin
      if Godot.Global_Scope."/=" (Status_Of_Call, Godot.Global_Scope.OK) then
         raise Godot_Error with "DirAccess.list_dir_begin: " & Status_Of_Call'Image;
      end if;
   end List_Dir_Begin;

   Get_Next_Bind : Runtime.Method_Cache;

   function Get_Next (Self : Godot.DirAccess.DirAccess) return Godot.GString is
      Result : aliased Godot.GString;
   begin
      Runtime.Call (Get_Next_Bind, "DirAccess", "get_next", 2841200299, Runtime.Not_Null (Godot.Handle (Self)),
         Runtime.NO_ARGUMENTS, Result.Value.Native'Address);
      return Result;
   end Get_Next;

   Current_Is_Dir_Bind : Runtime.Method_Cache;

   function Current_Is_Dir (Self : Godot.DirAccess.DirAccess) return Boolean is
      Result : aliased Interfaces.Unsigned_8 := 0;
   begin
      Runtime.Call (Current_Is_Dir_Bind, "DirAccess", "current_is_dir", 36873697,
         Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, Result'Address);
      return Result /= 0;
   end Current_Is_Dir;

   List_Dir_End_Bind : Runtime.Method_Cache;

   procedure List_Dir_End (Self : Godot.DirAccess.DirAccess) is
   begin
      Runtime.Call (List_Dir_End_Bind, "DirAccess", "list_dir_end", 3218959716,
         Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, System.Null_Address);
   end List_Dir_End;

   Get_Files_Bind : Runtime.Method_Cache;

   function Get_Files (Self : Godot.DirAccess.DirAccess) return Godot.PackedStringArray is
      Result : aliased Godot.PackedStringArray;
   begin
      Runtime.Call (Get_Files_Bind, "DirAccess", "get_files", 2981934095, Runtime.Not_Null (Godot.Handle (Self)),
         Runtime.NO_ARGUMENTS, Result.Value.Native'Address);
      return Result;
   end Get_Files;

   Get_Files_At_Bind : Runtime.Method_Cache;

   function Get_Files_At (Path : Godot.GString) return Godot.PackedStringArray is
      Result : aliased Godot.PackedStringArray;
   begin
      Runtime.Call (Get_Files_At_Bind, "DirAccess", "get_files_at", 3538744774, System.Null_Address,
         [Path.Value.Native'Address], Result.Value.Native'Address);
      return Result;
   end Get_Files_At;

   Get_Directories_Bind : Runtime.Method_Cache;

   function Get_Directories (Self : Godot.DirAccess.DirAccess) return Godot.PackedStringArray is
      Result : aliased Godot.PackedStringArray;
   begin
      Runtime.Call (Get_Directories_Bind, "DirAccess", "get_directories", 2981934095,
         Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, Result.Value.Native'Address);
      return Result;
   end Get_Directories;

   Get_Directories_At_Bind : Runtime.Method_Cache;

   function Get_Directories_At (Path : Godot.GString) return Godot.PackedStringArray is
      Result : aliased Godot.PackedStringArray;
   begin
      Runtime.Call (Get_Directories_At_Bind, "DirAccess", "get_directories_at", 3538744774, System.Null_Address,
         [Path.Value.Native'Address], Result.Value.Native'Address);
      return Result;
   end Get_Directories_At;

   Get_Drive_Count_Bind : Runtime.Method_Cache;

   function Get_Drive_Count return Integer is
      Result : aliased Interfaces.Integer_64 := 0;
   begin
      Runtime.Call (Get_Drive_Count_Bind, "DirAccess", "get_drive_count", 2455072627, System.Null_Address,
         Runtime.NO_ARGUMENTS, Result'Address);
      return Integer (Result);
   end Get_Drive_Count;

   Get_Drive_Name_Bind : Runtime.Method_Cache;

   function Get_Drive_Name (Idx : Integer) return Godot.GString is
      Idx_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Idx);
      Result : aliased Godot.GString;
   begin
      Runtime.Call (Get_Drive_Name_Bind, "DirAccess", "get_drive_name", 990163283, System.Null_Address,
         [Idx_Argument'Address], Result.Value.Native'Address);
      return Result;
   end Get_Drive_Name;

   Get_Drive_Label_Bind : Runtime.Method_Cache;

   function Get_Drive_Label (Idx : Integer) return Godot.GString is
      Idx_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Idx);
      Result : aliased Godot.GString;
   begin
      Runtime.Call (Get_Drive_Label_Bind, "DirAccess", "get_drive_label", 990163283, System.Null_Address,
         [Idx_Argument'Address], Result.Value.Native'Address);
      return Result;
   end Get_Drive_Label;

   Get_Current_Drive_Bind : Runtime.Method_Cache;

   function Get_Current_Drive (Self : Godot.DirAccess.DirAccess) return Integer is
      Result : aliased Interfaces.Integer_64 := 0;
   begin
      Runtime.Call (Get_Current_Drive_Bind, "DirAccess", "get_current_drive", 2455072627,
         Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, Result'Address);
      return Integer (Result);
   end Get_Current_Drive;

   Change_Dir_Bind : Runtime.Method_Cache;

   function Change_Dir (Self : Godot.DirAccess.DirAccess; To_Dir : Godot.GString) return Godot.Global_Scope.Error is
      Result : aliased Interfaces.Integer_64 := 0;
   begin
      Runtime.Call (Change_Dir_Bind, "DirAccess", "change_dir", 166001499, Runtime.Not_Null (Godot.Handle (Self)),
         [To_Dir.Value.Native'Address], Result'Address);
      return Godot.Global_Scope.Error'Enum_Val (Result);
   end Change_Dir;

   procedure Change_Dir (Self : Godot.DirAccess.DirAccess; To_Dir : Godot.GString) is
      Status_Of_Call : constant Godot.Global_Scope.Error := Change_Dir (Self => Self, To_Dir => To_Dir);
   begin
      if Godot.Global_Scope."/=" (Status_Of_Call, Godot.Global_Scope.OK) then
         raise Godot_Error with "DirAccess.change_dir: " & Status_Of_Call'Image;
      end if;
   end Change_Dir;

   Get_Current_Dir_Bind : Runtime.Method_Cache;

   function Get_Current_Dir (Self : Godot.DirAccess.DirAccess; Include_Drive : Boolean := True) return Godot.GString is
      Include_Drive_Argument : aliased constant Interfaces.Unsigned_8 := Boolean'Pos (Include_Drive);
      Result : aliased Godot.GString;
   begin
      Runtime.Call (Get_Current_Dir_Bind, "DirAccess", "get_current_dir", 1287308131,
         Runtime.Not_Null (Godot.Handle (Self)), [Include_Drive_Argument'Address], Result.Value.Native'Address);
      return Result;
   end Get_Current_Dir;

   Make_Dir_Bind : Runtime.Method_Cache;

   function Make_Dir (Self : Godot.DirAccess.DirAccess; Path : Godot.GString) return Godot.Global_Scope.Error is
      Result : aliased Interfaces.Integer_64 := 0;
   begin
      Runtime.Call (Make_Dir_Bind, "DirAccess", "make_dir", 166001499, Runtime.Not_Null (Godot.Handle (Self)),
         [Path.Value.Native'Address], Result'Address);
      return Godot.Global_Scope.Error'Enum_Val (Result);
   end Make_Dir;

   procedure Make_Dir (Self : Godot.DirAccess.DirAccess; Path : Godot.GString) is
      Status_Of_Call : constant Godot.Global_Scope.Error := Make_Dir (Self => Self, Path => Path);
   begin
      if Godot.Global_Scope."/=" (Status_Of_Call, Godot.Global_Scope.OK) then
         raise Godot_Error with "DirAccess.make_dir: " & Status_Of_Call'Image;
      end if;
   end Make_Dir;

   Make_Dir_Absolute_Bind : Runtime.Method_Cache;

   function Make_Dir_Absolute (Path : Godot.GString) return Godot.Global_Scope.Error is
      Result : aliased Interfaces.Integer_64 := 0;
   begin
      Runtime.Call (Make_Dir_Absolute_Bind, "DirAccess", "make_dir_absolute", 166001499, System.Null_Address,
         [Path.Value.Native'Address], Result'Address);
      return Godot.Global_Scope.Error'Enum_Val (Result);
   end Make_Dir_Absolute;

   procedure Make_Dir_Absolute (Path : Godot.GString) is
      Status_Of_Call : constant Godot.Global_Scope.Error := Make_Dir_Absolute (Path => Path);
   begin
      if Godot.Global_Scope."/=" (Status_Of_Call, Godot.Global_Scope.OK) then
         raise Godot_Error with "DirAccess.make_dir_absolute: " & Status_Of_Call'Image;
      end if;
   end Make_Dir_Absolute;

   Make_Dir_Recursive_Bind : Runtime.Method_Cache;

   function Make_Dir_Recursive
     (Self : Godot.DirAccess.DirAccess;
      Path : Godot.GString) return Godot.Global_Scope.Error is
      Result : aliased Interfaces.Integer_64 := 0;
   begin
      Runtime.Call (Make_Dir_Recursive_Bind, "DirAccess", "make_dir_recursive", 166001499,
         Runtime.Not_Null (Godot.Handle (Self)), [Path.Value.Native'Address], Result'Address);
      return Godot.Global_Scope.Error'Enum_Val (Result);
   end Make_Dir_Recursive;

   procedure Make_Dir_Recursive (Self : Godot.DirAccess.DirAccess; Path : Godot.GString) is
      Status_Of_Call : constant Godot.Global_Scope.Error := Make_Dir_Recursive (Self => Self, Path => Path);
   begin
      if Godot.Global_Scope."/=" (Status_Of_Call, Godot.Global_Scope.OK) then
         raise Godot_Error with "DirAccess.make_dir_recursive: " & Status_Of_Call'Image;
      end if;
   end Make_Dir_Recursive;

   Make_Dir_Recursive_Absolute_Bind : Runtime.Method_Cache;

   function Make_Dir_Recursive_Absolute (Path : Godot.GString) return Godot.Global_Scope.Error is
      Result : aliased Interfaces.Integer_64 := 0;
   begin
      Runtime.Call (Make_Dir_Recursive_Absolute_Bind, "DirAccess", "make_dir_recursive_absolute", 166001499,
         System.Null_Address, [Path.Value.Native'Address], Result'Address);
      return Godot.Global_Scope.Error'Enum_Val (Result);
   end Make_Dir_Recursive_Absolute;

   procedure Make_Dir_Recursive_Absolute (Path : Godot.GString) is
      Status_Of_Call : constant Godot.Global_Scope.Error := Make_Dir_Recursive_Absolute (Path => Path);
   begin
      if Godot.Global_Scope."/=" (Status_Of_Call, Godot.Global_Scope.OK) then
         raise Godot_Error with "DirAccess.make_dir_recursive_absolute: " & Status_Of_Call'Image;
      end if;
   end Make_Dir_Recursive_Absolute;

   File_Exists_Bind : Runtime.Method_Cache;

   function File_Exists (Self : Godot.DirAccess.DirAccess; Path : Godot.GString) return Boolean is
      Result : aliased Interfaces.Unsigned_8 := 0;
   begin
      Runtime.Call (File_Exists_Bind, "DirAccess", "file_exists", 2323990056, Runtime.Not_Null (Godot.Handle (Self)),
         [Path.Value.Native'Address], Result'Address);
      return Result /= 0;
   end File_Exists;

   Dir_Exists_Bind : Runtime.Method_Cache;

   function Dir_Exists (Self : Godot.DirAccess.DirAccess; Path : Godot.GString) return Boolean is
      Result : aliased Interfaces.Unsigned_8 := 0;
   begin
      Runtime.Call (Dir_Exists_Bind, "DirAccess", "dir_exists", 2323990056, Runtime.Not_Null (Godot.Handle (Self)),
         [Path.Value.Native'Address], Result'Address);
      return Result /= 0;
   end Dir_Exists;

   Dir_Exists_Absolute_Bind : Runtime.Method_Cache;

   function Dir_Exists_Absolute (Path : Godot.GString) return Boolean is
      Result : aliased Interfaces.Unsigned_8 := 0;
   begin
      Runtime.Call (Dir_Exists_Absolute_Bind, "DirAccess", "dir_exists_absolute", 2323990056, System.Null_Address,
         [Path.Value.Native'Address], Result'Address);
      return Result /= 0;
   end Dir_Exists_Absolute;

   Get_Space_Left_Bind : Runtime.Method_Cache;

   function Get_Space_Left (Self : Godot.DirAccess.DirAccess) return Interfaces.Unsigned_64 is
      Result : aliased Interfaces.Integer_64 := 0;
   begin
      Runtime.Call (Get_Space_Left_Bind, "DirAccess", "get_space_left", 2455072627,
         Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, Result'Address);
      return Runtime.To_Unsigned_64 (Result);
   end Get_Space_Left;

   Copy_Bind : Runtime.Method_Cache;

   function Copy
     (Self        : Godot.DirAccess.DirAccess;
      From        : Godot.GString;
      To          : Godot.GString;
      Chmod_Flags : Integer := -1) return Godot.Global_Scope.Error is
      Chmod_Flags_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Chmod_Flags);
      Result : aliased Interfaces.Integer_64 := 0;
   begin
      Runtime.Call (Copy_Bind, "DirAccess", "copy", 1063198817, Runtime.Not_Null (Godot.Handle (Self)),
         [From.Value.Native'Address, To.Value.Native'Address, Chmod_Flags_Argument'Address], Result'Address);
      return Godot.Global_Scope.Error'Enum_Val (Result);
   end Copy;

   procedure Copy
     (Self        : Godot.DirAccess.DirAccess;
      From        : Godot.GString;
      To          : Godot.GString;
      Chmod_Flags : Integer := -1) is
      Status_Of_Call : constant Godot.Global_Scope.Error := Copy (Self => Self, From => From, To => To,
        Chmod_Flags => Chmod_Flags);
   begin
      if Godot.Global_Scope."/=" (Status_Of_Call, Godot.Global_Scope.OK) then
         raise Godot_Error with "DirAccess.copy: " & Status_Of_Call'Image;
      end if;
   end Copy;

   Copy_Absolute_Bind : Runtime.Method_Cache;

   function Copy_Absolute
     (From        : Godot.GString;
      To          : Godot.GString;
      Chmod_Flags : Integer := -1) return Godot.Global_Scope.Error is
      Chmod_Flags_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Chmod_Flags);
      Result : aliased Interfaces.Integer_64 := 0;
   begin
      Runtime.Call (Copy_Absolute_Bind, "DirAccess", "copy_absolute", 1063198817, System.Null_Address,
         [From.Value.Native'Address, To.Value.Native'Address, Chmod_Flags_Argument'Address], Result'Address);
      return Godot.Global_Scope.Error'Enum_Val (Result);
   end Copy_Absolute;

   procedure Copy_Absolute
     (From        : Godot.GString;
      To          : Godot.GString;
      Chmod_Flags : Integer := -1) is
      Status_Of_Call : constant Godot.Global_Scope.Error := Copy_Absolute (From => From, To => To,
        Chmod_Flags => Chmod_Flags);
   begin
      if Godot.Global_Scope."/=" (Status_Of_Call, Godot.Global_Scope.OK) then
         raise Godot_Error with "DirAccess.copy_absolute: " & Status_Of_Call'Image;
      end if;
   end Copy_Absolute;

   Rename_Bind : Runtime.Method_Cache;

   function Rename
     (Self : Godot.DirAccess.DirAccess;
      From : Godot.GString;
      To   : Godot.GString) return Godot.Global_Scope.Error is
      Result : aliased Interfaces.Integer_64 := 0;
   begin
      Runtime.Call (Rename_Bind, "DirAccess", "rename", 852856452, Runtime.Not_Null (Godot.Handle (Self)),
         [From.Value.Native'Address, To.Value.Native'Address], Result'Address);
      return Godot.Global_Scope.Error'Enum_Val (Result);
   end Rename;

   procedure Rename
     (Self : Godot.DirAccess.DirAccess;
      From : Godot.GString;
      To   : Godot.GString) is
      Status_Of_Call : constant Godot.Global_Scope.Error := Rename (Self => Self, From => From, To => To);
   begin
      if Godot.Global_Scope."/=" (Status_Of_Call, Godot.Global_Scope.OK) then
         raise Godot_Error with "DirAccess.rename: " & Status_Of_Call'Image;
      end if;
   end Rename;

   Rename_Absolute_Bind : Runtime.Method_Cache;

   function Rename_Absolute (From : Godot.GString; To : Godot.GString) return Godot.Global_Scope.Error is
      Result : aliased Interfaces.Integer_64 := 0;
   begin
      Runtime.Call (Rename_Absolute_Bind, "DirAccess", "rename_absolute", 852856452, System.Null_Address,
         [From.Value.Native'Address, To.Value.Native'Address], Result'Address);
      return Godot.Global_Scope.Error'Enum_Val (Result);
   end Rename_Absolute;

   procedure Rename_Absolute (From : Godot.GString; To : Godot.GString) is
      Status_Of_Call : constant Godot.Global_Scope.Error := Rename_Absolute (From => From, To => To);
   begin
      if Godot.Global_Scope."/=" (Status_Of_Call, Godot.Global_Scope.OK) then
         raise Godot_Error with "DirAccess.rename_absolute: " & Status_Of_Call'Image;
      end if;
   end Rename_Absolute;

   Remove_Bind : Runtime.Method_Cache;

   function Remove (Self : Godot.DirAccess.DirAccess; Path : Godot.GString) return Godot.Global_Scope.Error is
      Result : aliased Interfaces.Integer_64 := 0;
   begin
      Runtime.Call (Remove_Bind, "DirAccess", "remove", 166001499, Runtime.Not_Null (Godot.Handle (Self)),
         [Path.Value.Native'Address], Result'Address);
      return Godot.Global_Scope.Error'Enum_Val (Result);
   end Remove;

   procedure Remove (Self : Godot.DirAccess.DirAccess; Path : Godot.GString) is
      Status_Of_Call : constant Godot.Global_Scope.Error := Remove (Self => Self, Path => Path);
   begin
      if Godot.Global_Scope."/=" (Status_Of_Call, Godot.Global_Scope.OK) then
         raise Godot_Error with "DirAccess.remove: " & Status_Of_Call'Image;
      end if;
   end Remove;

   Remove_Absolute_Bind : Runtime.Method_Cache;

   function Remove_Absolute (Path : Godot.GString) return Godot.Global_Scope.Error is
      Result : aliased Interfaces.Integer_64 := 0;
   begin
      Runtime.Call (Remove_Absolute_Bind, "DirAccess", "remove_absolute", 166001499, System.Null_Address,
         [Path.Value.Native'Address], Result'Address);
      return Godot.Global_Scope.Error'Enum_Val (Result);
   end Remove_Absolute;

   procedure Remove_Absolute (Path : Godot.GString) is
      Status_Of_Call : constant Godot.Global_Scope.Error := Remove_Absolute (Path => Path);
   begin
      if Godot.Global_Scope."/=" (Status_Of_Call, Godot.Global_Scope.OK) then
         raise Godot_Error with "DirAccess.remove_absolute: " & Status_Of_Call'Image;
      end if;
   end Remove_Absolute;

   Is_Link_Bind : Runtime.Method_Cache;

   function Is_Link (Self : Godot.DirAccess.DirAccess; Path : Godot.GString) return Boolean is
      Result : aliased Interfaces.Unsigned_8 := 0;
   begin
      Runtime.Call (Is_Link_Bind, "DirAccess", "is_link", 2323990056, Runtime.Not_Null (Godot.Handle (Self)),
         [Path.Value.Native'Address], Result'Address);
      return Result /= 0;
   end Is_Link;

   Read_Link_Bind : Runtime.Method_Cache;

   function Read_Link (Self : Godot.DirAccess.DirAccess; Path : Godot.GString) return Godot.GString is
      Result : aliased Godot.GString;
   begin
      Runtime.Call (Read_Link_Bind, "DirAccess", "read_link", 1703090593, Runtime.Not_Null (Godot.Handle (Self)),
         [Path.Value.Native'Address], Result.Value.Native'Address);
      return Result;
   end Read_Link;

   Create_Link_Bind : Runtime.Method_Cache;

   function Create_Link
     (Self   : Godot.DirAccess.DirAccess;
      Source : Godot.GString;
      Target : Godot.GString) return Godot.Global_Scope.Error is
      Result : aliased Interfaces.Integer_64 := 0;
   begin
      Runtime.Call (Create_Link_Bind, "DirAccess", "create_link", 852856452, Runtime.Not_Null (Godot.Handle (Self)),
         [Source.Value.Native'Address, Target.Value.Native'Address], Result'Address);
      return Godot.Global_Scope.Error'Enum_Val (Result);
   end Create_Link;

   procedure Create_Link
     (Self   : Godot.DirAccess.DirAccess;
      Source : Godot.GString;
      Target : Godot.GString) is
      Status_Of_Call : constant Godot.Global_Scope.Error := Create_Link (Self => Self, Source => Source,
        Target => Target);
   begin
      if Godot.Global_Scope."/=" (Status_Of_Call, Godot.Global_Scope.OK) then
         raise Godot_Error with "DirAccess.create_link: " & Status_Of_Call'Image;
      end if;
   end Create_Link;

   Is_Bundle_Bind : Runtime.Method_Cache;

   function Is_Bundle (Self : Godot.DirAccess.DirAccess; Path : Godot.GString) return Boolean is
      Result : aliased Interfaces.Unsigned_8 := 0;
   begin
      Runtime.Call (Is_Bundle_Bind, "DirAccess", "is_bundle", 3927539163, Runtime.Not_Null (Godot.Handle (Self)),
         [Path.Value.Native'Address], Result'Address);
      return Result /= 0;
   end Is_Bundle;

   Set_Include_Navigational_Bind : Runtime.Method_Cache;

   procedure Set_Include_Navigational (Self : Godot.DirAccess.DirAccess; Enable : Boolean) is
      Enable_Argument : aliased constant Interfaces.Unsigned_8 := Boolean'Pos (Enable);
   begin
      Runtime.Call (Set_Include_Navigational_Bind, "DirAccess", "set_include_navigational", 2586408642,
         Runtime.Not_Null (Godot.Handle (Self)), [Enable_Argument'Address], System.Null_Address);
   end Set_Include_Navigational;

   Get_Include_Navigational_Bind : Runtime.Method_Cache;

   function Get_Include_Navigational (Self : Godot.DirAccess.DirAccess) return Boolean is
      Result : aliased Interfaces.Unsigned_8 := 0;
   begin
      Runtime.Call (Get_Include_Navigational_Bind, "DirAccess", "get_include_navigational", 36873697,
         Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, Result'Address);
      return Result /= 0;
   end Get_Include_Navigational;

   Set_Include_Hidden_Bind : Runtime.Method_Cache;

   procedure Set_Include_Hidden (Self : Godot.DirAccess.DirAccess; Enable : Boolean) is
      Enable_Argument : aliased constant Interfaces.Unsigned_8 := Boolean'Pos (Enable);
   begin
      Runtime.Call (Set_Include_Hidden_Bind, "DirAccess", "set_include_hidden", 2586408642,
         Runtime.Not_Null (Godot.Handle (Self)), [Enable_Argument'Address], System.Null_Address);
   end Set_Include_Hidden;

   Get_Include_Hidden_Bind : Runtime.Method_Cache;

   function Get_Include_Hidden (Self : Godot.DirAccess.DirAccess) return Boolean is
      Result : aliased Interfaces.Unsigned_8 := 0;
   begin
      Runtime.Call (Get_Include_Hidden_Bind, "DirAccess", "get_include_hidden", 36873697,
         Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, Result'Address);
      return Result /= 0;
   end Get_Include_Hidden;

   Get_Filesystem_Type_Bind : Runtime.Method_Cache;

   function Get_Filesystem_Type (Self : Godot.DirAccess.DirAccess) return Godot.GString is
      Result : aliased Godot.GString;
   begin
      Runtime.Call (Get_Filesystem_Type_Bind, "DirAccess", "get_filesystem_type", 201670096,
         Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, Result.Value.Native'Address);
      return Result;
   end Get_Filesystem_Type;

   Is_Case_Sensitive_Bind : Runtime.Method_Cache;

   function Is_Case_Sensitive (Self : Godot.DirAccess.DirAccess; Path : Godot.GString) return Boolean is
      Result : aliased Interfaces.Unsigned_8 := 0;
   begin
      Runtime.Call (Is_Case_Sensitive_Bind, "DirAccess", "is_case_sensitive", 3927539163,
         Runtime.Not_Null (Godot.Handle (Self)), [Path.Value.Native'Address], Result'Address);
      return Result /= 0;
   end Is_Case_Sensitive;

   Is_Equivalent_Bind : Runtime.Method_Cache;

   function Is_Equivalent
     (Self   : Godot.DirAccess.DirAccess;
      Path_A : Godot.GString;
      Path_B : Godot.GString) return Boolean is
      Result : aliased Interfaces.Unsigned_8 := 0;
   begin
      Runtime.Call (Is_Equivalent_Bind, "DirAccess", "is_equivalent", 820780508,
         Runtime.Not_Null (Godot.Handle (Self)), [Path_A.Value.Native'Address, Path_B.Value.Native'Address],
         Result'Address);
      return Result /= 0;
   end Is_Equivalent;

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
         Class := Registry.New_Class (Name, "DirAccess", New_Instance'Unrestricted_Access,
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
      Runtime.Register_Class ("DirAccess", Godot.DirAccess.DirAccess'Tag, Make'Access, Counted => True);
   end Register;

begin
   Register;
end Godot.DirAccess;
