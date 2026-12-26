--  GENERATED from extension_api.json by tools/generate.py. DO NOT EDIT.
--  Regenerate with: make generate

with Godot.Runtime;
with Interfaces;
with System;

package body Godot.EditorFileSystemDirectory is

   pragma Warnings (Off, "use clause for type*");
   use type Interfaces.Integer_64;
   use type Interfaces.Unsigned_8;
   pragma Warnings (On, "use clause for type*");

   function Make (Handle : System.Address; Counted : Boolean) return Godot.Wrapper'Class is
   begin
      return Result : Godot.EditorFileSystemDirectory.EditorFileSystemDirectory do
         Godot.Wrapper (Result).Handle := Handle;
         Godot.Wrapper (Result).Counted := Counted;
      end return;
   end Make;

   function Create return EditorFileSystemDirectory'Class is
   begin
      return EditorFileSystemDirectory'Class (Runtime.Construct_Object ("EditorFileSystemDirectory",
        EditorFileSystemDirectory'Tag));
   end Create;

   Get_Subdir_Count_Bind : Runtime.Method_Cache;

   function Get_Subdir_Count (Self : Godot.EditorFileSystemDirectory.EditorFileSystemDirectory) return Integer is
      Result : aliased Interfaces.Integer_64 := 0;
   begin
      Runtime.Call (Get_Subdir_Count_Bind, "EditorFileSystemDirectory", "get_subdir_count", 3905245786,
         Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, Result'Address);
      return Integer (Result);
   end Get_Subdir_Count;

   Get_Subdir_Bind : Runtime.Method_Cache;

   function Get_Subdir
     (Self : Godot.EditorFileSystemDirectory.EditorFileSystemDirectory;
      Idx  : Integer) return Godot.EditorFileSystemDirectory.EditorFileSystemDirectory'Class is
      Idx_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Idx);
      Result : aliased System.Address := System.Null_Address;
   begin
      Runtime.Call (Get_Subdir_Bind, "EditorFileSystemDirectory", "get_subdir", 2330964164,
         Runtime.Not_Null (Godot.Handle (Self)), [Idx_Argument'Address], Result'Address);
      return Godot.EditorFileSystemDirectory.EditorFileSystemDirectory'Class (Runtime.Wrap (Result,
         Godot.EditorFileSystemDirectory.EditorFileSystemDirectory'Tag, Owned => False));
   end Get_Subdir;

   Get_File_Count_Bind : Runtime.Method_Cache;

   function Get_File_Count (Self : Godot.EditorFileSystemDirectory.EditorFileSystemDirectory) return Integer is
      Result : aliased Interfaces.Integer_64 := 0;
   begin
      Runtime.Call (Get_File_Count_Bind, "EditorFileSystemDirectory", "get_file_count", 3905245786,
         Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, Result'Address);
      return Integer (Result);
   end Get_File_Count;

   Get_File_Bind : Runtime.Method_Cache;

   function Get_File
     (Self : Godot.EditorFileSystemDirectory.EditorFileSystemDirectory;
      Idx  : Integer) return Godot.GString is
      Idx_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Idx);
      Result : aliased Godot.GString;
   begin
      Runtime.Call (Get_File_Bind, "EditorFileSystemDirectory", "get_file", 844755477,
         Runtime.Not_Null (Godot.Handle (Self)), [Idx_Argument'Address], Result.Value.Native'Address);
      return Result;
   end Get_File;

   Get_File_Path_Bind : Runtime.Method_Cache;

   function Get_File_Path
     (Self : Godot.EditorFileSystemDirectory.EditorFileSystemDirectory;
      Idx  : Integer) return Godot.GString is
      Idx_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Idx);
      Result : aliased Godot.GString;
   begin
      Runtime.Call (Get_File_Path_Bind, "EditorFileSystemDirectory", "get_file_path", 844755477,
         Runtime.Not_Null (Godot.Handle (Self)), [Idx_Argument'Address], Result.Value.Native'Address);
      return Result;
   end Get_File_Path;

   Get_File_Type_Bind : Runtime.Method_Cache;

   function Get_File_Type
     (Self : Godot.EditorFileSystemDirectory.EditorFileSystemDirectory;
      Idx  : Integer) return Godot.StringName is
      Idx_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Idx);
      Result : aliased Godot.StringName;
   begin
      Runtime.Call (Get_File_Type_Bind, "EditorFileSystemDirectory", "get_file_type", 659327637,
         Runtime.Not_Null (Godot.Handle (Self)), [Idx_Argument'Address], Result.Value.Native'Address);
      return Result;
   end Get_File_Type;

   Get_File_Script_Class_Name_Bind : Runtime.Method_Cache;

   function Get_File_Script_Class_Name
     (Self : Godot.EditorFileSystemDirectory.EditorFileSystemDirectory;
      Idx  : Integer) return Godot.GString is
      Idx_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Idx);
      Result : aliased Godot.GString;
   begin
      Runtime.Call (Get_File_Script_Class_Name_Bind, "EditorFileSystemDirectory", "get_file_script_class_name",
         844755477, Runtime.Not_Null (Godot.Handle (Self)), [Idx_Argument'Address], Result.Value.Native'Address);
      return Result;
   end Get_File_Script_Class_Name;

   Get_File_Script_Class_Extends_Bind : Runtime.Method_Cache;

   function Get_File_Script_Class_Extends
     (Self : Godot.EditorFileSystemDirectory.EditorFileSystemDirectory;
      Idx  : Integer) return Godot.GString is
      Idx_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Idx);
      Result : aliased Godot.GString;
   begin
      Runtime.Call (Get_File_Script_Class_Extends_Bind, "EditorFileSystemDirectory", "get_file_script_class_extends",
         844755477, Runtime.Not_Null (Godot.Handle (Self)), [Idx_Argument'Address], Result.Value.Native'Address);
      return Result;
   end Get_File_Script_Class_Extends;

   Get_File_Import_Is_Valid_Bind : Runtime.Method_Cache;

   function Get_File_Import_Is_Valid
     (Self : Godot.EditorFileSystemDirectory.EditorFileSystemDirectory;
      Idx  : Integer) return Boolean is
      Idx_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Idx);
      Result : aliased Interfaces.Unsigned_8 := 0;
   begin
      Runtime.Call (Get_File_Import_Is_Valid_Bind, "EditorFileSystemDirectory", "get_file_import_is_valid",
         1116898809, Runtime.Not_Null (Godot.Handle (Self)), [Idx_Argument'Address], Result'Address);
      return Result /= 0;
   end Get_File_Import_Is_Valid;

   Get_Name_Bind : Runtime.Method_Cache;

   function Get_Name (Self : Godot.EditorFileSystemDirectory.EditorFileSystemDirectory) return Godot.GString is
      Result : aliased Godot.GString;
   begin
      Runtime.Call (Get_Name_Bind, "EditorFileSystemDirectory", "get_name", 2841200299,
         Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, Result.Value.Native'Address);
      return Result;
   end Get_Name;

   Get_Path_Bind : Runtime.Method_Cache;

   function Get_Path (Self : Godot.EditorFileSystemDirectory.EditorFileSystemDirectory) return Godot.GString is
      Result : aliased Godot.GString;
   begin
      Runtime.Call (Get_Path_Bind, "EditorFileSystemDirectory", "get_path", 201670096,
         Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, Result.Value.Native'Address);
      return Result;
   end Get_Path;

   Get_Parent_Bind : Runtime.Method_Cache;

   function Get_Parent
     (Self : Godot.EditorFileSystemDirectory.EditorFileSystemDirectory)
     return Godot.EditorFileSystemDirectory.EditorFileSystemDirectory'Class is
      Result : aliased System.Address := System.Null_Address;
   begin
      Runtime.Call (Get_Parent_Bind, "EditorFileSystemDirectory", "get_parent", 842323275,
         Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, Result'Address);
      return Godot.EditorFileSystemDirectory.EditorFileSystemDirectory'Class (Runtime.Wrap (Result,
         Godot.EditorFileSystemDirectory.EditorFileSystemDirectory'Tag, Owned => False));
   end Get_Parent;

   Find_File_Index_Bind : Runtime.Method_Cache;

   function Find_File_Index
     (Self : Godot.EditorFileSystemDirectory.EditorFileSystemDirectory;
      Name : Godot.GString) return Integer is
      Result : aliased Interfaces.Integer_64 := 0;
   begin
      Runtime.Call (Find_File_Index_Bind, "EditorFileSystemDirectory", "find_file_index", 1321353865,
         Runtime.Not_Null (Godot.Handle (Self)), [Name.Value.Native'Address], Result'Address);
      return Integer (Result);
   end Find_File_Index;

   Find_Dir_Index_Bind : Runtime.Method_Cache;

   function Find_Dir_Index
     (Self : Godot.EditorFileSystemDirectory.EditorFileSystemDirectory;
      Name : Godot.GString) return Integer is
      Result : aliased Interfaces.Integer_64 := 0;
   begin
      Runtime.Call (Find_Dir_Index_Bind, "EditorFileSystemDirectory", "find_dir_index", 1321353865,
         Runtime.Not_Null (Godot.Handle (Self)), [Name.Value.Native'Address], Result'Address);
      return Integer (Result);
   end Find_Dir_Index;

   package body Extension is


      procedure Register is
      begin
         Shared.Start_Class;
         Shared.Finish_Class;
      end Register;

   end Extension;

   procedure Register is
   begin
      Runtime.Register_Class ("EditorFileSystemDirectory",
        Godot.EditorFileSystemDirectory.EditorFileSystemDirectory'Tag, Make'Access, Counted => False);
   end Register;

begin
   Register;
end Godot.EditorFileSystemDirectory;
