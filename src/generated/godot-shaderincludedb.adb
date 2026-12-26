--  GENERATED from extension_api.json by tools/generate.py. DO NOT EDIT.
--  Regenerate with: make generate

with Godot.Runtime;
with Interfaces;
with System;
with Ada.Unchecked_Deallocation;
with System.Address_To_Access_Conversions;
with Godot.Registry;

package body Godot.ShaderIncludeDB is

   pragma Warnings (Off, "use clause for type*");
   use type Interfaces.Integer_64;
   use type Interfaces.Unsigned_8;
   pragma Warnings (On, "use clause for type*");

   function Make (Handle : System.Address; Counted : Boolean) return Godot.Wrapper'Class is
   begin
      return Result : Godot.ShaderIncludeDB.ShaderIncludeDB do
         Godot.Wrapper (Result).Handle := Handle;
         Godot.Wrapper (Result).Counted := Counted;
      end return;
   end Make;

   function Create return ShaderIncludeDB'Class is
   begin
      return ShaderIncludeDB'Class (Runtime.Construct_Object ("ShaderIncludeDB", ShaderIncludeDB'Tag,
        Counted => False));
   end Create;

   List_Built_In_Include_Files_Bind : Runtime.Method_Cache;

   function List_Built_In_Include_Files return Godot.PackedStringArray is
      Result : aliased Godot.PackedStringArray;
   begin
      Runtime.Call (List_Built_In_Include_Files_Bind, "ShaderIncludeDB", "list_built_in_include_files", 2981934095,
         System.Null_Address, Runtime.NO_ARGUMENTS, Result.Value.Native'Address);
      return Result;
   end List_Built_In_Include_Files;

   Has_Built_In_Include_File_Bind : Runtime.Method_Cache;

   function Has_Built_In_Include_File (Filename : Godot.GString) return Boolean is
      Result : aliased Interfaces.Unsigned_8 := 0;
   begin
      Runtime.Call (Has_Built_In_Include_File_Bind, "ShaderIncludeDB", "has_built_in_include_file", 2323990056,
         System.Null_Address, [Filename.Value.Native'Address], Result'Address);
      return Result /= 0;
   end Has_Built_In_Include_File;

   Get_Built_In_Include_File_Bind : Runtime.Method_Cache;

   function Get_Built_In_Include_File (Filename : Godot.GString) return Godot.GString is
      Result : aliased Godot.GString;
   begin
      Runtime.Call (Get_Built_In_Include_File_Bind, "ShaderIncludeDB", "get_built_in_include_file", 1703090593,
         System.Null_Address, [Filename.Value.Native'Address], Result.Value.Native'Address);
      return Result;
   end Get_Built_In_Include_File;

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
         Class := Registry.New_Class (Name, "ShaderIncludeDB", New_Instance'Unrestricted_Access,
           Free_Instance'Unrestricted_Access, Runs_In_Editor);
         Registry.Register (Class);
      end Register;

      function Get (Item : Godot.Wrapper'Class) return access Extended is
        (Conversions.To_Pointer (Registry.Instance_Of (Godot.Handle (Item), Class)));

   end Extension;

   procedure Register is
   begin
      Runtime.Register_Class ("ShaderIncludeDB", Godot.ShaderIncludeDB.ShaderIncludeDB'Tag, Make'Access);
   end Register;

begin
   Register;
end Godot.ShaderIncludeDB;
