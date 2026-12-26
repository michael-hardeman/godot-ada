--  GENERATED from extension_api.json by tools/generate.py. DO NOT EDIT.
--  Regenerate with: make generate

with Godot.Runtime;
with Interfaces;
with System;
with Ada.Unchecked_Deallocation;
with System.Address_To_Access_Conversions;
with Godot.Registry;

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
        EditorFileSystemDirectory'Tag, Counted => False));
   end Create;

   Get_Subdir_Count_Bind : Runtime.Method_Cache;

   function Get_Subdir_Count (Self : Godot.EditorFileSystemDirectory.EditorFileSystemDirectory) return Integer is
      Result : aliased Interfaces.Integer_64 := 0;
   begin
      Runtime.Call (Get_Subdir_Count_Bind, "EditorFileSystemDirectory", "get_subdir_count", 3905245786,
         Godot.Handle (Self), Runtime.NO_ARGUMENTS, Result'Address);
      return Integer (Result);
   end Get_Subdir_Count;

   Get_Subdir_Bind : Runtime.Method_Cache;

   function Get_Subdir
     (Self : Godot.EditorFileSystemDirectory.EditorFileSystemDirectory;
      Idx  : Integer) return Godot.EditorFileSystemDirectory.EditorFileSystemDirectory'Class is
      Idx_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Idx);
      Result : aliased System.Address := System.Null_Address;
   begin
      Runtime.Call (Get_Subdir_Bind, "EditorFileSystemDirectory", "get_subdir", 2330964164, Godot.Handle (Self),
         [Idx_Argument'Address], Result'Address);
      return Godot.EditorFileSystemDirectory.EditorFileSystemDirectory'Class (Runtime.Wrap (Result,
         Godot.EditorFileSystemDirectory.EditorFileSystemDirectory'Tag, Counted => False, Owned => True));
   end Get_Subdir;

   Get_File_Count_Bind : Runtime.Method_Cache;

   function Get_File_Count (Self : Godot.EditorFileSystemDirectory.EditorFileSystemDirectory) return Integer is
      Result : aliased Interfaces.Integer_64 := 0;
   begin
      Runtime.Call (Get_File_Count_Bind, "EditorFileSystemDirectory", "get_file_count", 3905245786,
         Godot.Handle (Self), Runtime.NO_ARGUMENTS, Result'Address);
      return Integer (Result);
   end Get_File_Count;

   Get_File_Bind : Runtime.Method_Cache;

   function Get_File
     (Self : Godot.EditorFileSystemDirectory.EditorFileSystemDirectory;
      Idx  : Integer) return Godot.GString is
      Idx_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Idx);
      Result : aliased Godot.GString;
   begin
      Runtime.Call (Get_File_Bind, "EditorFileSystemDirectory", "get_file", 844755477, Godot.Handle (Self),
         [Idx_Argument'Address], Result.Value.Native'Address);
      return Result;
   end Get_File;

   Get_File_Path_Bind : Runtime.Method_Cache;

   function Get_File_Path
     (Self : Godot.EditorFileSystemDirectory.EditorFileSystemDirectory;
      Idx  : Integer) return Godot.GString is
      Idx_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Idx);
      Result : aliased Godot.GString;
   begin
      Runtime.Call (Get_File_Path_Bind, "EditorFileSystemDirectory", "get_file_path", 844755477, Godot.Handle (Self),
         [Idx_Argument'Address], Result.Value.Native'Address);
      return Result;
   end Get_File_Path;

   Get_File_Type_Bind : Runtime.Method_Cache;

   function Get_File_Type
     (Self : Godot.EditorFileSystemDirectory.EditorFileSystemDirectory;
      Idx  : Integer) return Godot.StringName is
      Idx_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Idx);
      Result : aliased Godot.StringName;
   begin
      Runtime.Call (Get_File_Type_Bind, "EditorFileSystemDirectory", "get_file_type", 659327637, Godot.Handle (Self),
         [Idx_Argument'Address], Result.Value.Native'Address);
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
         844755477, Godot.Handle (Self), [Idx_Argument'Address], Result.Value.Native'Address);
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
         844755477, Godot.Handle (Self), [Idx_Argument'Address], Result.Value.Native'Address);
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
         1116898809, Godot.Handle (Self), [Idx_Argument'Address], Result'Address);
      return Result /= 0;
   end Get_File_Import_Is_Valid;

   Get_Name_Bind : Runtime.Method_Cache;

   function Get_Name (Self : Godot.EditorFileSystemDirectory.EditorFileSystemDirectory) return Godot.GString is
      Result : aliased Godot.GString;
   begin
      Runtime.Call (Get_Name_Bind, "EditorFileSystemDirectory", "get_name", 2841200299, Godot.Handle (Self),
         Runtime.NO_ARGUMENTS, Result.Value.Native'Address);
      return Result;
   end Get_Name;

   Get_Path_Bind : Runtime.Method_Cache;

   function Get_Path (Self : Godot.EditorFileSystemDirectory.EditorFileSystemDirectory) return Godot.GString is
      Result : aliased Godot.GString;
   begin
      Runtime.Call (Get_Path_Bind, "EditorFileSystemDirectory", "get_path", 201670096, Godot.Handle (Self),
         Runtime.NO_ARGUMENTS, Result.Value.Native'Address);
      return Result;
   end Get_Path;

   Get_Parent_Bind : Runtime.Method_Cache;

   function Get_Parent
     (Self : Godot.EditorFileSystemDirectory.EditorFileSystemDirectory)
     return Godot.EditorFileSystemDirectory.EditorFileSystemDirectory'Class is
      Result : aliased System.Address := System.Null_Address;
   begin
      Runtime.Call (Get_Parent_Bind, "EditorFileSystemDirectory", "get_parent", 842323275, Godot.Handle (Self),
         Runtime.NO_ARGUMENTS, Result'Address);
      return Godot.EditorFileSystemDirectory.EditorFileSystemDirectory'Class (Runtime.Wrap (Result,
         Godot.EditorFileSystemDirectory.EditorFileSystemDirectory'Tag, Counted => False, Owned => True));
   end Get_Parent;

   Find_File_Index_Bind : Runtime.Method_Cache;

   function Find_File_Index
     (Self : Godot.EditorFileSystemDirectory.EditorFileSystemDirectory;
      Name : Godot.GString) return Integer is
      Result : aliased Interfaces.Integer_64 := 0;
   begin
      Runtime.Call (Find_File_Index_Bind, "EditorFileSystemDirectory", "find_file_index", 1321353865,
         Godot.Handle (Self), [Name.Value.Native'Address], Result'Address);
      return Integer (Result);
   end Find_File_Index;

   Find_Dir_Index_Bind : Runtime.Method_Cache;

   function Find_Dir_Index
     (Self : Godot.EditorFileSystemDirectory.EditorFileSystemDirectory;
      Name : Godot.GString) return Integer is
      Result : aliased Interfaces.Integer_64 := 0;
   begin
      Runtime.Call (Find_Dir_Index_Bind, "EditorFileSystemDirectory", "find_dir_index", 1321353865,
         Godot.Handle (Self), [Name.Value.Native'Address], Result'Address);
      return Integer (Result);
   end Find_Dir_Index;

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
         Class := Registry.New_Class (Name, "EditorFileSystemDirectory", New_Instance'Unrestricted_Access,
           Free_Instance'Unrestricted_Access, Runs_In_Editor);
         Registry.Register (Class);
      end Register;

      function Get (Item : Godot.Wrapper'Class) return access Extended is
        (Conversions.To_Pointer (Registry.Instance_Of (Godot.Handle (Item), Class)));

   end Extension;

   procedure Register is
   begin
      Runtime.Register_Class ("EditorFileSystemDirectory",
        Godot.EditorFileSystemDirectory.EditorFileSystemDirectory'Tag, Make'Access);
   end Register;

begin
   Register;
end Godot.EditorFileSystemDirectory;
