--  GENERATED from extension_api.json by tools/generate.py. DO NOT EDIT.
--  Regenerate with: make generate

with Godot.Runtime;
with Interfaces;
with System;
with Ada.Unchecked_Deallocation;
with System.Address_To_Access_Conversions;
with Godot.Registry;

package body Godot.EditorExportPreset is

   pragma Warnings (Off, "use clause for type*");
   use type Interfaces.Integer_64;
   use type Interfaces.Unsigned_8;
   pragma Warnings (On, "use clause for type*");

   function Make (Handle : System.Address; Counted : Boolean) return Godot.Wrapper'Class is
   begin
      return Result : Godot.EditorExportPreset.EditorExportPreset do
         Godot.Wrapper (Result).Handle := Handle;
         Godot.Wrapper (Result).Counted := Counted;
      end return;
   end Make;

   Has_Bind : Runtime.Method_Cache;

   function Has (Self : Godot.EditorExportPreset.EditorExportPreset; Property : Godot.StringName) return Boolean is
      Result : aliased Interfaces.Unsigned_8 := 0;
   begin
      Runtime.Call (Has_Bind, "EditorExportPreset", "has", 2619796661, Godot.Handle (Self),
         [Property.Value.Native'Address], Result'Address);
      return Result /= 0;
   end Has;

   Get_Files_To_Export_Bind : Runtime.Method_Cache;

   function Get_Files_To_Export (Self : Godot.EditorExportPreset.EditorExportPreset) return Godot.PackedStringArray is
      Result : aliased Godot.PackedStringArray;
   begin
      Runtime.Call (Get_Files_To_Export_Bind, "EditorExportPreset", "get_files_to_export", 1139954409,
         Godot.Handle (Self), Runtime.NO_ARGUMENTS, Result.Value.Native'Address);
      return Result;
   end Get_Files_To_Export;

   Get_Customized_Files_Bind : Runtime.Method_Cache;

   function Get_Customized_Files (Self : Godot.EditorExportPreset.EditorExportPreset) return Godot.Dictionary is
      Result : aliased Godot.Dictionary;
   begin
      Runtime.Call (Get_Customized_Files_Bind, "EditorExportPreset", "get_customized_files", 3102165223,
         Godot.Handle (Self), Runtime.NO_ARGUMENTS, Result.Value.Native'Address);
      return Result;
   end Get_Customized_Files;

   Get_Customized_Files_Count_Bind : Runtime.Method_Cache;

   function Get_Customized_Files_Count (Self : Godot.EditorExportPreset.EditorExportPreset) return Integer is
      Result : aliased Interfaces.Integer_64 := 0;
   begin
      Runtime.Call (Get_Customized_Files_Count_Bind, "EditorExportPreset", "get_customized_files_count", 3905245786,
         Godot.Handle (Self), Runtime.NO_ARGUMENTS, Result'Address);
      return Integer (Result);
   end Get_Customized_Files_Count;

   Has_Export_File_Bind : Runtime.Method_Cache;

   function Has_Export_File (Self : Godot.EditorExportPreset.EditorExportPreset; Path : Godot.GString) return Boolean is
      Result : aliased Interfaces.Unsigned_8 := 0;
   begin
      Runtime.Call (Has_Export_File_Bind, "EditorExportPreset", "has_export_file", 2323990056, Godot.Handle (Self),
         [Path.Value.Native'Address], Result'Address);
      return Result /= 0;
   end Has_Export_File;

   Get_File_Export_Mode_Bind : Runtime.Method_Cache;

   function Get_File_Export_Mode
     (Self    : Godot.EditorExportPreset.EditorExportPreset;
      Path    : Godot.GString;
      Default : Godot.EditorExportPreset.FileExportMode := Godot.EditorExportPreset.MODE_FILE_NOT_CUSTOMIZED)
     return Godot.EditorExportPreset.FileExportMode is
      Default_Argument : aliased constant Interfaces.Integer_64 :=
        Godot.EditorExportPreset.FileExportMode'Enum_Rep (Default);
      Result : aliased Interfaces.Integer_64 := 0;
   begin
      Runtime.Call (Get_File_Export_Mode_Bind, "EditorExportPreset", "get_file_export_mode", 407825436,
         Godot.Handle (Self), [Path.Value.Native'Address, Default_Argument'Address], Result'Address);
      return Godot.EditorExportPreset.FileExportMode'Enum_Val (Result);
   end Get_File_Export_Mode;

   Get_Project_Setting_Bind : Runtime.Method_Cache;

   function Get_Project_Setting
     (Self : Godot.EditorExportPreset.EditorExportPreset;
      Name : Godot.StringName) return Godot.Variant is
      Result : aliased Godot.Variant;
   begin
      Runtime.Call (Get_Project_Setting_Bind, "EditorExportPreset", "get_project_setting", 2138907829,
         Godot.Handle (Self), [Name.Value.Native'Address], Result.Value.Native'Address);
      return Result;
   end Get_Project_Setting;

   Get_Preset_Name_Bind : Runtime.Method_Cache;

   function Get_Preset_Name (Self : Godot.EditorExportPreset.EditorExportPreset) return Godot.GString is
      Result : aliased Godot.GString;
   begin
      Runtime.Call (Get_Preset_Name_Bind, "EditorExportPreset", "get_preset_name", 201670096, Godot.Handle (Self),
         Runtime.NO_ARGUMENTS, Result.Value.Native'Address);
      return Result;
   end Get_Preset_Name;

   Is_Runnable_Bind : Runtime.Method_Cache;

   function Is_Runnable (Self : Godot.EditorExportPreset.EditorExportPreset) return Boolean is
      Result : aliased Interfaces.Unsigned_8 := 0;
   begin
      Runtime.Call (Is_Runnable_Bind, "EditorExportPreset", "is_runnable", 36873697, Godot.Handle (Self),
         Runtime.NO_ARGUMENTS, Result'Address);
      return Result /= 0;
   end Is_Runnable;

   Are_Advanced_Options_Enabled_Bind : Runtime.Method_Cache;

   function Are_Advanced_Options_Enabled (Self : Godot.EditorExportPreset.EditorExportPreset) return Boolean is
      Result : aliased Interfaces.Unsigned_8 := 0;
   begin
      Runtime.Call (Are_Advanced_Options_Enabled_Bind, "EditorExportPreset", "are_advanced_options_enabled", 36873697,
         Godot.Handle (Self), Runtime.NO_ARGUMENTS, Result'Address);
      return Result /= 0;
   end Are_Advanced_Options_Enabled;

   Is_Dedicated_Server_Bind : Runtime.Method_Cache;

   function Is_Dedicated_Server (Self : Godot.EditorExportPreset.EditorExportPreset) return Boolean is
      Result : aliased Interfaces.Unsigned_8 := 0;
   begin
      Runtime.Call (Is_Dedicated_Server_Bind, "EditorExportPreset", "is_dedicated_server", 36873697,
         Godot.Handle (Self), Runtime.NO_ARGUMENTS, Result'Address);
      return Result /= 0;
   end Is_Dedicated_Server;

   Get_Export_Filter_Bind : Runtime.Method_Cache;

   function Get_Export_Filter
     (Self : Godot.EditorExportPreset.EditorExportPreset) return Godot.EditorExportPreset.ExportFilter is
      Result : aliased Interfaces.Integer_64 := 0;
   begin
      Runtime.Call (Get_Export_Filter_Bind, "EditorExportPreset", "get_export_filter", 4227045696,
         Godot.Handle (Self), Runtime.NO_ARGUMENTS, Result'Address);
      return Godot.EditorExportPreset.ExportFilter'Enum_Val (Result);
   end Get_Export_Filter;

   Get_Include_Filter_Bind : Runtime.Method_Cache;

   function Get_Include_Filter (Self : Godot.EditorExportPreset.EditorExportPreset) return Godot.GString is
      Result : aliased Godot.GString;
   begin
      Runtime.Call (Get_Include_Filter_Bind, "EditorExportPreset", "get_include_filter", 201670096,
         Godot.Handle (Self), Runtime.NO_ARGUMENTS, Result.Value.Native'Address);
      return Result;
   end Get_Include_Filter;

   Get_Exclude_Filter_Bind : Runtime.Method_Cache;

   function Get_Exclude_Filter (Self : Godot.EditorExportPreset.EditorExportPreset) return Godot.GString is
      Result : aliased Godot.GString;
   begin
      Runtime.Call (Get_Exclude_Filter_Bind, "EditorExportPreset", "get_exclude_filter", 201670096,
         Godot.Handle (Self), Runtime.NO_ARGUMENTS, Result.Value.Native'Address);
      return Result;
   end Get_Exclude_Filter;

   Get_Custom_Features_Bind : Runtime.Method_Cache;

   function Get_Custom_Features (Self : Godot.EditorExportPreset.EditorExportPreset) return Godot.GString is
      Result : aliased Godot.GString;
   begin
      Runtime.Call (Get_Custom_Features_Bind, "EditorExportPreset", "get_custom_features", 201670096,
         Godot.Handle (Self), Runtime.NO_ARGUMENTS, Result.Value.Native'Address);
      return Result;
   end Get_Custom_Features;

   Get_Patches_Bind : Runtime.Method_Cache;

   function Get_Patches (Self : Godot.EditorExportPreset.EditorExportPreset) return Godot.PackedStringArray is
      Result : aliased Godot.PackedStringArray;
   begin
      Runtime.Call (Get_Patches_Bind, "EditorExportPreset", "get_patches", 1139954409, Godot.Handle (Self),
         Runtime.NO_ARGUMENTS, Result.Value.Native'Address);
      return Result;
   end Get_Patches;

   Get_Export_Path_Bind : Runtime.Method_Cache;

   function Get_Export_Path (Self : Godot.EditorExportPreset.EditorExportPreset) return Godot.GString is
      Result : aliased Godot.GString;
   begin
      Runtime.Call (Get_Export_Path_Bind, "EditorExportPreset", "get_export_path", 201670096, Godot.Handle (Self),
         Runtime.NO_ARGUMENTS, Result.Value.Native'Address);
      return Result;
   end Get_Export_Path;

   Get_Encryption_In_Filter_Bind : Runtime.Method_Cache;

   function Get_Encryption_In_Filter (Self : Godot.EditorExportPreset.EditorExportPreset) return Godot.GString is
      Result : aliased Godot.GString;
   begin
      Runtime.Call (Get_Encryption_In_Filter_Bind, "EditorExportPreset", "get_encryption_in_filter", 201670096,
         Godot.Handle (Self), Runtime.NO_ARGUMENTS, Result.Value.Native'Address);
      return Result;
   end Get_Encryption_In_Filter;

   Get_Encryption_Ex_Filter_Bind : Runtime.Method_Cache;

   function Get_Encryption_Ex_Filter (Self : Godot.EditorExportPreset.EditorExportPreset) return Godot.GString is
      Result : aliased Godot.GString;
   begin
      Runtime.Call (Get_Encryption_Ex_Filter_Bind, "EditorExportPreset", "get_encryption_ex_filter", 201670096,
         Godot.Handle (Self), Runtime.NO_ARGUMENTS, Result.Value.Native'Address);
      return Result;
   end Get_Encryption_Ex_Filter;

   Get_Encrypt_Pck_Bind : Runtime.Method_Cache;

   function Get_Encrypt_Pck (Self : Godot.EditorExportPreset.EditorExportPreset) return Boolean is
      Result : aliased Interfaces.Unsigned_8 := 0;
   begin
      Runtime.Call (Get_Encrypt_Pck_Bind, "EditorExportPreset", "get_encrypt_pck", 36873697, Godot.Handle (Self),
         Runtime.NO_ARGUMENTS, Result'Address);
      return Result /= 0;
   end Get_Encrypt_Pck;

   Get_Encrypt_Directory_Bind : Runtime.Method_Cache;

   function Get_Encrypt_Directory (Self : Godot.EditorExportPreset.EditorExportPreset) return Boolean is
      Result : aliased Interfaces.Unsigned_8 := 0;
   begin
      Runtime.Call (Get_Encrypt_Directory_Bind, "EditorExportPreset", "get_encrypt_directory", 36873697,
         Godot.Handle (Self), Runtime.NO_ARGUMENTS, Result'Address);
      return Result /= 0;
   end Get_Encrypt_Directory;

   Get_Encryption_Key_Bind : Runtime.Method_Cache;

   function Get_Encryption_Key (Self : Godot.EditorExportPreset.EditorExportPreset) return Godot.GString is
      Result : aliased Godot.GString;
   begin
      Runtime.Call (Get_Encryption_Key_Bind, "EditorExportPreset", "get_encryption_key", 201670096,
         Godot.Handle (Self), Runtime.NO_ARGUMENTS, Result.Value.Native'Address);
      return Result;
   end Get_Encryption_Key;

   Resolve_Encryption_Key_Bind : Runtime.Method_Cache;

   function Resolve_Encryption_Key (Self : Godot.EditorExportPreset.EditorExportPreset) return Godot.PackedByteArray is
      Result : aliased Godot.PackedByteArray;
   begin
      Runtime.Call (Resolve_Encryption_Key_Bind, "EditorExportPreset", "resolve_encryption_key", 2115431945,
         Godot.Handle (Self), Runtime.NO_ARGUMENTS, Result.Value.Native'Address);
      return Result;
   end Resolve_Encryption_Key;

   Get_Script_Export_Mode_Bind : Runtime.Method_Cache;

   function Get_Script_Export_Mode
     (Self : Godot.EditorExportPreset.EditorExportPreset) return Godot.EditorExportPreset.ScriptExportMode is
      Result : aliased Interfaces.Integer_64 := 0;
   begin
      Runtime.Call (Get_Script_Export_Mode_Bind, "EditorExportPreset", "get_script_export_mode", 2835358398,
         Godot.Handle (Self), Runtime.NO_ARGUMENTS, Result'Address);
      return Godot.EditorExportPreset.ScriptExportMode'Enum_Val (Result);
   end Get_Script_Export_Mode;

   Get_Or_Env_Bind : Runtime.Method_Cache;

   function Get_Or_Env
     (Self    : Godot.EditorExportPreset.EditorExportPreset;
      Name    : Godot.StringName;
      Env_Var : Godot.GString) return Godot.Variant is
      Result : aliased Godot.Variant;
   begin
      Runtime.Call (Get_Or_Env_Bind, "EditorExportPreset", "get_or_env", 389838787, Godot.Handle (Self),
         [Name.Value.Native'Address, Env_Var.Value.Native'Address], Result.Value.Native'Address);
      return Result;
   end Get_Or_Env;

   Get_Version_Bind : Runtime.Method_Cache;

   function Get_Version
     (Self            : Godot.EditorExportPreset.EditorExportPreset;
      Name            : Godot.StringName;
      Windows_Version : Boolean) return Godot.GString is
      Windows_Version_Argument : aliased constant Interfaces.Unsigned_8 := Boolean'Pos (Windows_Version);
      Result : aliased Godot.GString;
   begin
      Runtime.Call (Get_Version_Bind, "EditorExportPreset", "get_version", 1132184663, Godot.Handle (Self),
         [Name.Value.Native'Address, Windows_Version_Argument'Address], Result.Value.Native'Address);
      return Result;
   end Get_Version;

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
         Class := Registry.New_Class (Name, "EditorExportPreset", New_Instance'Unrestricted_Access,
           Free_Instance'Unrestricted_Access, Runs_In_Editor);
         Registry.Register (Class);
      end Register;

      function Get (Item : Godot.Wrapper'Class) return access Extended is
        (Conversions.To_Pointer (Registry.Instance_Of (Godot.Handle (Item), Class)));

   end Extension;

   procedure Register is
   begin
      Runtime.Register_Class ("EditorExportPreset", Godot.EditorExportPreset.EditorExportPreset'Tag, Make'Access);
   end Register;

begin
   Register;
end Godot.EditorExportPreset;
