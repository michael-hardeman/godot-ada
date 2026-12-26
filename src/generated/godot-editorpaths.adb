--  GENERATED from extension_api.json by tools/generate.py. DO NOT EDIT.
--  Regenerate with: make generate

with Godot.Runtime;
with Interfaces;
with System;

package body Godot.EditorPaths is

   pragma Warnings (Off, "use clause for type*");
   use type Interfaces.Integer_64;
   use type Interfaces.Unsigned_8;
   pragma Warnings (On, "use clause for type*");

   function Make (Handle : System.Address; Counted : Boolean) return Godot.Wrapper'Class is
   begin
      return Result : Godot.EditorPaths.EditorPaths do
         Godot.Wrapper (Result).Handle := Handle;
         Godot.Wrapper (Result).Counted := Counted;
      end return;
   end Make;

   function Create return EditorPaths'Class is
   begin
      return EditorPaths'Class (Runtime.Construct_Object ("EditorPaths", EditorPaths'Tag));
   end Create;

   Get_Data_Dir_Bind : Runtime.Method_Cache;

   function Get_Data_Dir (Self : Godot.EditorPaths.EditorPaths) return Godot.GString is
      Result : aliased Godot.GString;
   begin
      Runtime.Call (Get_Data_Dir_Bind, "EditorPaths", "get_data_dir", 201670096,
         Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, Result.Value.Native'Address);
      return Result;
   end Get_Data_Dir;

   Get_Config_Dir_Bind : Runtime.Method_Cache;

   function Get_Config_Dir (Self : Godot.EditorPaths.EditorPaths) return Godot.GString is
      Result : aliased Godot.GString;
   begin
      Runtime.Call (Get_Config_Dir_Bind, "EditorPaths", "get_config_dir", 201670096,
         Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, Result.Value.Native'Address);
      return Result;
   end Get_Config_Dir;

   Get_Cache_Dir_Bind : Runtime.Method_Cache;

   function Get_Cache_Dir (Self : Godot.EditorPaths.EditorPaths) return Godot.GString is
      Result : aliased Godot.GString;
   begin
      Runtime.Call (Get_Cache_Dir_Bind, "EditorPaths", "get_cache_dir", 201670096,
         Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, Result.Value.Native'Address);
      return Result;
   end Get_Cache_Dir;

   Is_Self_Contained_Bind : Runtime.Method_Cache;

   function Is_Self_Contained (Self : Godot.EditorPaths.EditorPaths) return Boolean is
      Result : aliased Interfaces.Unsigned_8 := 0;
   begin
      Runtime.Call (Is_Self_Contained_Bind, "EditorPaths", "is_self_contained", 36873697,
         Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, Result'Address);
      return Result /= 0;
   end Is_Self_Contained;

   Get_Self_Contained_File_Bind : Runtime.Method_Cache;

   function Get_Self_Contained_File (Self : Godot.EditorPaths.EditorPaths) return Godot.GString is
      Result : aliased Godot.GString;
   begin
      Runtime.Call (Get_Self_Contained_File_Bind, "EditorPaths", "get_self_contained_file", 201670096,
         Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, Result.Value.Native'Address);
      return Result;
   end Get_Self_Contained_File;

   Get_Project_Settings_Dir_Bind : Runtime.Method_Cache;

   function Get_Project_Settings_Dir (Self : Godot.EditorPaths.EditorPaths) return Godot.GString is
      Result : aliased Godot.GString;
   begin
      Runtime.Call (Get_Project_Settings_Dir_Bind, "EditorPaths", "get_project_settings_dir", 201670096,
         Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, Result.Value.Native'Address);
      return Result;
   end Get_Project_Settings_Dir;

   package body Extension is


      procedure Register is
      begin
         Shared.Start_Class;
         Shared.Finish_Class;
      end Register;

   end Extension;

   procedure Register is
   begin
      Runtime.Register_Class ("EditorPaths", Godot.EditorPaths.EditorPaths'Tag, Make'Access, Counted => False);
   end Register;

begin
   Register;
end Godot.EditorPaths;
