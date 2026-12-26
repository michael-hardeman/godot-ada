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
      return Godot.DirAccess.DirAccess'Class (Runtime.Wrap (Result, Godot.DirAccess.DirAccess'Tag, Counted => True,
         Owned => True));
   end Open;

   Get_Open_Error_Bind : Runtime.Method_Cache;

   function Get_Open_Error return Godot.Global_Scope.Error is
      Result : aliased Interfaces.Integer_64 := 0;
   begin
      Runtime.Call (Get_Open_Error_Bind, "DirAccess", "get_open_error", 166280745, System.Null_Address,
         Runtime.NO_ARGUMENTS, Result'Address);
      return Godot.Global_Scope.Error'Enum_Val (Result);
   end Get_Open_Error;

   Create_Temp_Bind : Runtime.Method_Cache;

   function Create_Temp
     (Prefix : Godot.GString := +"";
      Keep   : Boolean := False) return Godot.DirAccess.DirAccess'Class is
      Keep_Argument : aliased constant Interfaces.Unsigned_8 := Boolean'Pos (Keep);
      Result : aliased System.Address := System.Null_Address;
   begin
      Runtime.Call (Create_Temp_Bind, "DirAccess", "create_temp", 812913566, System.Null_Address,
         [Prefix.Value.Native'Address, Keep_Argument'Address], Result'Address);
      return Godot.DirAccess.DirAccess'Class (Runtime.Wrap (Result, Godot.DirAccess.DirAccess'Tag, Counted => True,
         Owned => True));
   end Create_Temp;

   List_Dir_Begin_Bind : Runtime.Method_Cache;

   function List_Dir_Begin (Self : Godot.DirAccess.DirAccess) return Godot.Global_Scope.Error is
      Result : aliased Interfaces.Integer_64 := 0;
   begin
      Runtime.Call (List_Dir_Begin_Bind, "DirAccess", "list_dir_begin", 166280745, Godot.Handle (Self),
         Runtime.NO_ARGUMENTS, Result'Address);
      return Godot.Global_Scope.Error'Enum_Val (Result);
   end List_Dir_Begin;

   Get_Next_Bind : Runtime.Method_Cache;

   function Get_Next (Self : Godot.DirAccess.DirAccess) return Godot.GString is
      Result : aliased Godot.GString;
   begin
      Runtime.Call (Get_Next_Bind, "DirAccess", "get_next", 2841200299, Godot.Handle (Self), Runtime.NO_ARGUMENTS,
         Result.Value.Native'Address);
      return Result;
   end Get_Next;

   Current_Is_Dir_Bind : Runtime.Method_Cache;

   function Current_Is_Dir (Self : Godot.DirAccess.DirAccess) return Boolean is
      Result : aliased Interfaces.Unsigned_8 := 0;
   begin
      Runtime.Call (Current_Is_Dir_Bind, "DirAccess", "current_is_dir", 36873697, Godot.Handle (Self),
         Runtime.NO_ARGUMENTS, Result'Address);
      return Result /= 0;
   end Current_Is_Dir;

   List_Dir_End_Bind : Runtime.Method_Cache;

   procedure List_Dir_End (Self : Godot.DirAccess.DirAccess) is
   begin
      Runtime.Call (List_Dir_End_Bind, "DirAccess", "list_dir_end", 3218959716, Godot.Handle (Self),
         Runtime.NO_ARGUMENTS, System.Null_Address);
   end List_Dir_End;

   Get_Files_Bind : Runtime.Method_Cache;

   function Get_Files (Self : Godot.DirAccess.DirAccess) return Godot.PackedStringArray is
      Result : aliased Godot.PackedStringArray;
   begin
      Runtime.Call (Get_Files_Bind, "DirAccess", "get_files", 2981934095, Godot.Handle (Self), Runtime.NO_ARGUMENTS,
         Result.Value.Native'Address);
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
      Runtime.Call (Get_Directories_Bind, "DirAccess", "get_directories", 2981934095, Godot.Handle (Self),
         Runtime.NO_ARGUMENTS, Result.Value.Native'Address);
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
      Runtime.Call (Get_Current_Drive_Bind, "DirAccess", "get_current_drive", 2455072627, Godot.Handle (Self),
         Runtime.NO_ARGUMENTS, Result'Address);
      return Integer (Result);
   end Get_Current_Drive;

   Change_Dir_Bind : Runtime.Method_Cache;

   function Change_Dir (Self : Godot.DirAccess.DirAccess; To_Dir : Godot.GString) return Godot.Global_Scope.Error is
      Result : aliased Interfaces.Integer_64 := 0;
   begin
      Runtime.Call (Change_Dir_Bind, "DirAccess", "change_dir", 166001499, Godot.Handle (Self),
         [To_Dir.Value.Native'Address], Result'Address);
      return Godot.Global_Scope.Error'Enum_Val (Result);
   end Change_Dir;

   Get_Current_Dir_Bind : Runtime.Method_Cache;

   function Get_Current_Dir (Self : Godot.DirAccess.DirAccess; Include_Drive : Boolean := True) return Godot.GString is
      Include_Drive_Argument : aliased constant Interfaces.Unsigned_8 := Boolean'Pos (Include_Drive);
      Result : aliased Godot.GString;
   begin
      Runtime.Call (Get_Current_Dir_Bind, "DirAccess", "get_current_dir", 1287308131, Godot.Handle (Self),
         [Include_Drive_Argument'Address], Result.Value.Native'Address);
      return Result;
   end Get_Current_Dir;

   Make_Dir_Bind : Runtime.Method_Cache;

   function Make_Dir (Self : Godot.DirAccess.DirAccess; Path : Godot.GString) return Godot.Global_Scope.Error is
      Result : aliased Interfaces.Integer_64 := 0;
   begin
      Runtime.Call (Make_Dir_Bind, "DirAccess", "make_dir", 166001499, Godot.Handle (Self),
         [Path.Value.Native'Address], Result'Address);
      return Godot.Global_Scope.Error'Enum_Val (Result);
   end Make_Dir;

   Make_Dir_Absolute_Bind : Runtime.Method_Cache;

   function Make_Dir_Absolute (Path : Godot.GString) return Godot.Global_Scope.Error is
      Result : aliased Interfaces.Integer_64 := 0;
   begin
      Runtime.Call (Make_Dir_Absolute_Bind, "DirAccess", "make_dir_absolute", 166001499, System.Null_Address,
         [Path.Value.Native'Address], Result'Address);
      return Godot.Global_Scope.Error'Enum_Val (Result);
   end Make_Dir_Absolute;

   Make_Dir_Recursive_Bind : Runtime.Method_Cache;

   function Make_Dir_Recursive
     (Self : Godot.DirAccess.DirAccess;
      Path : Godot.GString) return Godot.Global_Scope.Error is
      Result : aliased Interfaces.Integer_64 := 0;
   begin
      Runtime.Call (Make_Dir_Recursive_Bind, "DirAccess", "make_dir_recursive", 166001499, Godot.Handle (Self),
         [Path.Value.Native'Address], Result'Address);
      return Godot.Global_Scope.Error'Enum_Val (Result);
   end Make_Dir_Recursive;

   Make_Dir_Recursive_Absolute_Bind : Runtime.Method_Cache;

   function Make_Dir_Recursive_Absolute (Path : Godot.GString) return Godot.Global_Scope.Error is
      Result : aliased Interfaces.Integer_64 := 0;
   begin
      Runtime.Call (Make_Dir_Recursive_Absolute_Bind, "DirAccess", "make_dir_recursive_absolute", 166001499,
         System.Null_Address, [Path.Value.Native'Address], Result'Address);
      return Godot.Global_Scope.Error'Enum_Val (Result);
   end Make_Dir_Recursive_Absolute;

   File_Exists_Bind : Runtime.Method_Cache;

   function File_Exists (Self : Godot.DirAccess.DirAccess; Path : Godot.GString) return Boolean is
      Result : aliased Interfaces.Unsigned_8 := 0;
   begin
      Runtime.Call (File_Exists_Bind, "DirAccess", "file_exists", 2323990056, Godot.Handle (Self),
         [Path.Value.Native'Address], Result'Address);
      return Result /= 0;
   end File_Exists;

   Dir_Exists_Bind : Runtime.Method_Cache;

   function Dir_Exists (Self : Godot.DirAccess.DirAccess; Path : Godot.GString) return Boolean is
      Result : aliased Interfaces.Unsigned_8 := 0;
   begin
      Runtime.Call (Dir_Exists_Bind, "DirAccess", "dir_exists", 2323990056, Godot.Handle (Self),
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
      Runtime.Call (Get_Space_Left_Bind, "DirAccess", "get_space_left", 2455072627, Godot.Handle (Self),
         Runtime.NO_ARGUMENTS, Result'Address);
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
      Runtime.Call (Copy_Bind, "DirAccess", "copy", 1063198817, Godot.Handle (Self), [From.Value.Native'Address,
         To.Value.Native'Address, Chmod_Flags_Argument'Address], Result'Address);
      return Godot.Global_Scope.Error'Enum_Val (Result);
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

   Rename_Bind : Runtime.Method_Cache;

   function Rename
     (Self : Godot.DirAccess.DirAccess;
      From : Godot.GString;
      To   : Godot.GString) return Godot.Global_Scope.Error is
      Result : aliased Interfaces.Integer_64 := 0;
   begin
      Runtime.Call (Rename_Bind, "DirAccess", "rename", 852856452, Godot.Handle (Self), [From.Value.Native'Address,
         To.Value.Native'Address], Result'Address);
      return Godot.Global_Scope.Error'Enum_Val (Result);
   end Rename;

   Rename_Absolute_Bind : Runtime.Method_Cache;

   function Rename_Absolute (From : Godot.GString; To : Godot.GString) return Godot.Global_Scope.Error is
      Result : aliased Interfaces.Integer_64 := 0;
   begin
      Runtime.Call (Rename_Absolute_Bind, "DirAccess", "rename_absolute", 852856452, System.Null_Address,
         [From.Value.Native'Address, To.Value.Native'Address], Result'Address);
      return Godot.Global_Scope.Error'Enum_Val (Result);
   end Rename_Absolute;

   Remove_Bind : Runtime.Method_Cache;

   function Remove (Self : Godot.DirAccess.DirAccess; Path : Godot.GString) return Godot.Global_Scope.Error is
      Result : aliased Interfaces.Integer_64 := 0;
   begin
      Runtime.Call (Remove_Bind, "DirAccess", "remove", 166001499, Godot.Handle (Self), [Path.Value.Native'Address],
         Result'Address);
      return Godot.Global_Scope.Error'Enum_Val (Result);
   end Remove;

   Remove_Absolute_Bind : Runtime.Method_Cache;

   function Remove_Absolute (Path : Godot.GString) return Godot.Global_Scope.Error is
      Result : aliased Interfaces.Integer_64 := 0;
   begin
      Runtime.Call (Remove_Absolute_Bind, "DirAccess", "remove_absolute", 166001499, System.Null_Address,
         [Path.Value.Native'Address], Result'Address);
      return Godot.Global_Scope.Error'Enum_Val (Result);
   end Remove_Absolute;

   Is_Link_Bind : Runtime.Method_Cache;

   function Is_Link (Self : Godot.DirAccess.DirAccess; Path : Godot.GString) return Boolean is
      Result : aliased Interfaces.Unsigned_8 := 0;
   begin
      Runtime.Call (Is_Link_Bind, "DirAccess", "is_link", 2323990056, Godot.Handle (Self),
         [Path.Value.Native'Address], Result'Address);
      return Result /= 0;
   end Is_Link;

   Read_Link_Bind : Runtime.Method_Cache;

   function Read_Link (Self : Godot.DirAccess.DirAccess; Path : Godot.GString) return Godot.GString is
      Result : aliased Godot.GString;
   begin
      Runtime.Call (Read_Link_Bind, "DirAccess", "read_link", 1703090593, Godot.Handle (Self),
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
      Runtime.Call (Create_Link_Bind, "DirAccess", "create_link", 852856452, Godot.Handle (Self),
         [Source.Value.Native'Address, Target.Value.Native'Address], Result'Address);
      return Godot.Global_Scope.Error'Enum_Val (Result);
   end Create_Link;

   Is_Bundle_Bind : Runtime.Method_Cache;

   function Is_Bundle (Self : Godot.DirAccess.DirAccess; Path : Godot.GString) return Boolean is
      Result : aliased Interfaces.Unsigned_8 := 0;
   begin
      Runtime.Call (Is_Bundle_Bind, "DirAccess", "is_bundle", 3927539163, Godot.Handle (Self),
         [Path.Value.Native'Address], Result'Address);
      return Result /= 0;
   end Is_Bundle;

   Set_Include_Navigational_Bind : Runtime.Method_Cache;

   procedure Set_Include_Navigational (Self : Godot.DirAccess.DirAccess; Enable : Boolean) is
      Enable_Argument : aliased constant Interfaces.Unsigned_8 := Boolean'Pos (Enable);
   begin
      Runtime.Call (Set_Include_Navigational_Bind, "DirAccess", "set_include_navigational", 2586408642,
         Godot.Handle (Self), [Enable_Argument'Address], System.Null_Address);
   end Set_Include_Navigational;

   Get_Include_Navigational_Bind : Runtime.Method_Cache;

   function Get_Include_Navigational (Self : Godot.DirAccess.DirAccess) return Boolean is
      Result : aliased Interfaces.Unsigned_8 := 0;
   begin
      Runtime.Call (Get_Include_Navigational_Bind, "DirAccess", "get_include_navigational", 36873697,
         Godot.Handle (Self), Runtime.NO_ARGUMENTS, Result'Address);
      return Result /= 0;
   end Get_Include_Navigational;

   Set_Include_Hidden_Bind : Runtime.Method_Cache;

   procedure Set_Include_Hidden (Self : Godot.DirAccess.DirAccess; Enable : Boolean) is
      Enable_Argument : aliased constant Interfaces.Unsigned_8 := Boolean'Pos (Enable);
   begin
      Runtime.Call (Set_Include_Hidden_Bind, "DirAccess", "set_include_hidden", 2586408642, Godot.Handle (Self),
         [Enable_Argument'Address], System.Null_Address);
   end Set_Include_Hidden;

   Get_Include_Hidden_Bind : Runtime.Method_Cache;

   function Get_Include_Hidden (Self : Godot.DirAccess.DirAccess) return Boolean is
      Result : aliased Interfaces.Unsigned_8 := 0;
   begin
      Runtime.Call (Get_Include_Hidden_Bind, "DirAccess", "get_include_hidden", 36873697, Godot.Handle (Self),
         Runtime.NO_ARGUMENTS, Result'Address);
      return Result /= 0;
   end Get_Include_Hidden;

   Get_Filesystem_Type_Bind : Runtime.Method_Cache;

   function Get_Filesystem_Type (Self : Godot.DirAccess.DirAccess) return Godot.GString is
      Result : aliased Godot.GString;
   begin
      Runtime.Call (Get_Filesystem_Type_Bind, "DirAccess", "get_filesystem_type", 201670096, Godot.Handle (Self),
         Runtime.NO_ARGUMENTS, Result.Value.Native'Address);
      return Result;
   end Get_Filesystem_Type;

   Is_Case_Sensitive_Bind : Runtime.Method_Cache;

   function Is_Case_Sensitive (Self : Godot.DirAccess.DirAccess; Path : Godot.GString) return Boolean is
      Result : aliased Interfaces.Unsigned_8 := 0;
   begin
      Runtime.Call (Is_Case_Sensitive_Bind, "DirAccess", "is_case_sensitive", 3927539163, Godot.Handle (Self),
         [Path.Value.Native'Address], Result'Address);
      return Result /= 0;
   end Is_Case_Sensitive;

   Is_Equivalent_Bind : Runtime.Method_Cache;

   function Is_Equivalent
     (Self   : Godot.DirAccess.DirAccess;
      Path_A : Godot.GString;
      Path_B : Godot.GString) return Boolean is
      Result : aliased Interfaces.Unsigned_8 := 0;
   begin
      Runtime.Call (Is_Equivalent_Bind, "DirAccess", "is_equivalent", 820780508, Godot.Handle (Self),
         [Path_A.Value.Native'Address, Path_B.Value.Native'Address], Result'Address);
      return Result /= 0;
   end Is_Equivalent;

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
         Class := Registry.New_Class (Name, "DirAccess", New_Instance'Unrestricted_Access,
           Free_Instance'Unrestricted_Access, Runs_In_Editor);
         Registry.Register (Class);
      end Register;

      function Get (Item : Godot.Wrapper'Class) return access Extended is
        (Conversions.To_Pointer (Registry.Instance_Of (Godot.Handle (Item), Class)));

   end Extension;

   procedure Register is
   begin
      Runtime.Register_Class ("DirAccess", Godot.DirAccess.DirAccess'Tag, Make'Access);
   end Register;

begin
   Register;
end Godot.DirAccess;
