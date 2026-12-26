--  GENERATED from extension_api.json by tools/generate.py. DO NOT EDIT.
--  Regenerate with: make generate

with Godot.Runtime;
with Interfaces;
with System;
with Ada.Unchecked_Deallocation;
with System.Address_To_Access_Conversions;
with Godot.Registry;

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
      return EditorPaths'Class (Runtime.Construct_Object ("EditorPaths", EditorPaths'Tag, Counted => False));
   end Create;

   Get_Data_Dir_Bind : Runtime.Method_Cache;

   function Get_Data_Dir (Self : Godot.EditorPaths.EditorPaths) return Godot.GString is
      Result : aliased Godot.GString;
   begin
      Runtime.Call (Get_Data_Dir_Bind, "EditorPaths", "get_data_dir", 201670096, Godot.Handle (Self),
         Runtime.NO_ARGUMENTS, Result.Value.Native'Address);
      return Result;
   end Get_Data_Dir;

   Get_Config_Dir_Bind : Runtime.Method_Cache;

   function Get_Config_Dir (Self : Godot.EditorPaths.EditorPaths) return Godot.GString is
      Result : aliased Godot.GString;
   begin
      Runtime.Call (Get_Config_Dir_Bind, "EditorPaths", "get_config_dir", 201670096, Godot.Handle (Self),
         Runtime.NO_ARGUMENTS, Result.Value.Native'Address);
      return Result;
   end Get_Config_Dir;

   Get_Cache_Dir_Bind : Runtime.Method_Cache;

   function Get_Cache_Dir (Self : Godot.EditorPaths.EditorPaths) return Godot.GString is
      Result : aliased Godot.GString;
   begin
      Runtime.Call (Get_Cache_Dir_Bind, "EditorPaths", "get_cache_dir", 201670096, Godot.Handle (Self),
         Runtime.NO_ARGUMENTS, Result.Value.Native'Address);
      return Result;
   end Get_Cache_Dir;

   Is_Self_Contained_Bind : Runtime.Method_Cache;

   function Is_Self_Contained (Self : Godot.EditorPaths.EditorPaths) return Boolean is
      Result : aliased Interfaces.Unsigned_8 := 0;
   begin
      Runtime.Call (Is_Self_Contained_Bind, "EditorPaths", "is_self_contained", 36873697, Godot.Handle (Self),
         Runtime.NO_ARGUMENTS, Result'Address);
      return Result /= 0;
   end Is_Self_Contained;

   Get_Self_Contained_File_Bind : Runtime.Method_Cache;

   function Get_Self_Contained_File (Self : Godot.EditorPaths.EditorPaths) return Godot.GString is
      Result : aliased Godot.GString;
   begin
      Runtime.Call (Get_Self_Contained_File_Bind, "EditorPaths", "get_self_contained_file", 201670096,
         Godot.Handle (Self), Runtime.NO_ARGUMENTS, Result.Value.Native'Address);
      return Result;
   end Get_Self_Contained_File;

   Get_Project_Settings_Dir_Bind : Runtime.Method_Cache;

   function Get_Project_Settings_Dir (Self : Godot.EditorPaths.EditorPaths) return Godot.GString is
      Result : aliased Godot.GString;
   begin
      Runtime.Call (Get_Project_Settings_Dir_Bind, "EditorPaths", "get_project_settings_dir", 201670096,
         Godot.Handle (Self), Runtime.NO_ARGUMENTS, Result.Value.Native'Address);
      return Result;
   end Get_Project_Settings_Dir;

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
         Class := Registry.New_Class (Name, "EditorPaths", New_Instance'Unrestricted_Access,
           Free_Instance'Unrestricted_Access, Runs_In_Editor);
         Registry.Register (Class);
      end Register;

      function Get (Item : Godot.Wrapper'Class) return access Extended is
        (Conversions.To_Pointer (Registry.Instance_Of (Godot.Handle (Item), Class)));

   end Extension;

   procedure Register is
   begin
      Runtime.Register_Class ("EditorPaths", Godot.EditorPaths.EditorPaths'Tag, Make'Access);
   end Register;

begin
   Register;
end Godot.EditorPaths;
