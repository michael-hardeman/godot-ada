--  GENERATED from extension_api.json by tools/generate.py. DO NOT EDIT.
--  Regenerate with: make generate

with Godot.Runtime;
with Interfaces;
with System;
with Ada.Unchecked_Deallocation;
with System.Address_To_Access_Conversions;
with Godot.Registry;

package body Godot.RegExMatch is

   pragma Warnings (Off, "use clause for type*");
   use type Interfaces.Integer_64;
   use type Interfaces.Unsigned_8;
   pragma Warnings (On, "use clause for type*");

   function Make (Handle : System.Address; Counted : Boolean) return Godot.Wrapper'Class is
   begin
      return Result : Godot.RegExMatch.RegExMatch do
         Godot.Wrapper (Result).Handle := Handle;
         Godot.Wrapper (Result).Counted := Counted;
      end return;
   end Make;

   function Create return RegExMatch'Class is
   begin
      return RegExMatch'Class (Runtime.Construct_Object ("RegExMatch", RegExMatch'Tag, Counted => True));
   end Create;

   Get_Subject_Bind : Runtime.Method_Cache;

   function Get_Subject (Self : Godot.RegExMatch.RegExMatch) return Godot.GString is
      Result : aliased Godot.GString;
   begin
      Runtime.Call (Get_Subject_Bind, "RegExMatch", "get_subject", 201670096, Godot.Handle (Self),
         Runtime.NO_ARGUMENTS, Result.Value.Native'Address);
      return Result;
   end Get_Subject;

   Get_Group_Count_Bind : Runtime.Method_Cache;

   function Get_Group_Count (Self : Godot.RegExMatch.RegExMatch) return Integer is
      Result : aliased Interfaces.Integer_64 := 0;
   begin
      Runtime.Call (Get_Group_Count_Bind, "RegExMatch", "get_group_count", 3905245786, Godot.Handle (Self),
         Runtime.NO_ARGUMENTS, Result'Address);
      return Integer (Result);
   end Get_Group_Count;

   Get_Names_Bind : Runtime.Method_Cache;

   function Get_Names (Self : Godot.RegExMatch.RegExMatch) return Godot.Dictionary is
      Result : aliased Godot.Dictionary;
   begin
      Runtime.Call (Get_Names_Bind, "RegExMatch", "get_names", 3102165223, Godot.Handle (Self), Runtime.NO_ARGUMENTS,
         Result.Value.Native'Address);
      return Result;
   end Get_Names;

   Get_Strings_Bind : Runtime.Method_Cache;

   function Get_Strings (Self : Godot.RegExMatch.RegExMatch) return Godot.PackedStringArray is
      Result : aliased Godot.PackedStringArray;
   begin
      Runtime.Call (Get_Strings_Bind, "RegExMatch", "get_strings", 1139954409, Godot.Handle (Self),
         Runtime.NO_ARGUMENTS, Result.Value.Native'Address);
      return Result;
   end Get_Strings;

   Get_String_Bind : Runtime.Method_Cache;

   function Get_String (Self : Godot.RegExMatch.RegExMatch; Name : Godot.Variant) return Godot.GString is
      Result : aliased Godot.GString;
   begin
      Runtime.Call (Get_String_Bind, "RegExMatch", "get_string", 687115856, Godot.Handle (Self),
         [Name.Value.Native'Address], Result.Value.Native'Address);
      return Result;
   end Get_String;

   Get_Start_Bind : Runtime.Method_Cache;

   function Get_Start (Self : Godot.RegExMatch.RegExMatch; Name : Godot.Variant) return Integer is
      Result : aliased Interfaces.Integer_64 := 0;
   begin
      Runtime.Call (Get_Start_Bind, "RegExMatch", "get_start", 490464691, Godot.Handle (Self),
         [Name.Value.Native'Address], Result'Address);
      return Integer (Result);
   end Get_Start;

   Get_End_Bind : Runtime.Method_Cache;

   function Get_End (Self : Godot.RegExMatch.RegExMatch; Name : Godot.Variant) return Integer is
      Result : aliased Interfaces.Integer_64 := 0;
   begin
      Runtime.Call (Get_End_Bind, "RegExMatch", "get_end", 490464691, Godot.Handle (Self),
         [Name.Value.Native'Address], Result'Address);
      return Integer (Result);
   end Get_End;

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
         Class := Registry.New_Class (Name, "RegExMatch", New_Instance'Unrestricted_Access,
           Free_Instance'Unrestricted_Access, Runs_In_Editor);
         Registry.Register (Class);
      end Register;

      function Get (Item : Godot.Wrapper'Class) return access Extended is
        (Conversions.To_Pointer (Registry.Instance_Of (Godot.Handle (Item), Class)));

   end Extension;

   procedure Register is
   begin
      Runtime.Register_Class ("RegExMatch", Godot.RegExMatch.RegExMatch'Tag, Make'Access);
   end Register;

begin
   Register;
end Godot.RegExMatch;
