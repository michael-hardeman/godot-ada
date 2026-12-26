--  GENERATED from extension_api.json by tools/generate.py. DO NOT EDIT.
--  Regenerate with: make generate

with Godot.Runtime;
with Interfaces;
with System;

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
      return RegExMatch'Class (Runtime.Construct_Object ("RegExMatch", RegExMatch'Tag));
   end Create;

   Get_Subject_Bind : Runtime.Method_Cache;

   function Get_Subject (Self : Godot.RegExMatch.RegExMatch) return Godot.GString is
      Result : aliased Godot.GString;
   begin
      Runtime.Call (Get_Subject_Bind, "RegExMatch", "get_subject", 201670096, Runtime.Not_Null (Godot.Handle (Self)),
         Runtime.NO_ARGUMENTS, Result.Value.Native'Address);
      return Result;
   end Get_Subject;

   Get_Group_Count_Bind : Runtime.Method_Cache;

   function Get_Group_Count (Self : Godot.RegExMatch.RegExMatch) return Integer is
      Result : aliased Interfaces.Integer_64 := 0;
   begin
      Runtime.Call (Get_Group_Count_Bind, "RegExMatch", "get_group_count", 3905245786,
         Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, Result'Address);
      return Integer (Result);
   end Get_Group_Count;

   Get_Names_Bind : Runtime.Method_Cache;

   function Get_Names (Self : Godot.RegExMatch.RegExMatch) return Godot.Dictionary is
      Result : aliased Godot.Dictionary;
   begin
      Runtime.Call (Get_Names_Bind, "RegExMatch", "get_names", 3102165223, Runtime.Not_Null (Godot.Handle (Self)),
         Runtime.NO_ARGUMENTS, Result.Value.Native'Address);
      return Result;
   end Get_Names;

   Get_Strings_Bind : Runtime.Method_Cache;

   function Get_Strings (Self : Godot.RegExMatch.RegExMatch) return Godot.PackedStringArray is
      Result : aliased Godot.PackedStringArray;
   begin
      Runtime.Call (Get_Strings_Bind, "RegExMatch", "get_strings", 1139954409, Runtime.Not_Null (Godot.Handle (Self)),
         Runtime.NO_ARGUMENTS, Result.Value.Native'Address);
      return Result;
   end Get_Strings;

   Get_String_Bind : Runtime.Method_Cache;

   function Get_String
     (Self : Godot.RegExMatch.RegExMatch;
      Name : Godot.Variant := Godot.To_Variant (Long_Long_Integer'(0))) return Godot.GString is
      Result : aliased Godot.GString;
   begin
      Runtime.Call (Get_String_Bind, "RegExMatch", "get_string", 687115856, Runtime.Not_Null (Godot.Handle (Self)),
         [Name.Value.Native'Address], Result.Value.Native'Address);
      return Result;
   end Get_String;

   Get_Start_Bind : Runtime.Method_Cache;

   function Get_Start
     (Self : Godot.RegExMatch.RegExMatch;
      Name : Godot.Variant := Godot.To_Variant (Long_Long_Integer'(0))) return Integer is
      Result : aliased Interfaces.Integer_64 := 0;
   begin
      Runtime.Call (Get_Start_Bind, "RegExMatch", "get_start", 490464691, Runtime.Not_Null (Godot.Handle (Self)),
         [Name.Value.Native'Address], Result'Address);
      return Integer (Result);
   end Get_Start;

   Get_End_Bind : Runtime.Method_Cache;

   function Get_End
     (Self : Godot.RegExMatch.RegExMatch;
      Name : Godot.Variant := Godot.To_Variant (Long_Long_Integer'(0))) return Integer is
      Result : aliased Interfaces.Integer_64 := 0;
   begin
      Runtime.Call (Get_End_Bind, "RegExMatch", "get_end", 490464691, Runtime.Not_Null (Godot.Handle (Self)),
         [Name.Value.Native'Address], Result'Address);
      return Integer (Result);
   end Get_End;

   package body Extension is


      procedure Register is
      begin
         Shared.Start_Class;
         Shared.Finish_Class;
      end Register;

   end Extension;

   procedure Register is
   begin
      Runtime.Register_Class ("RegExMatch", Godot.RegExMatch.RegExMatch'Tag, Make'Access, Counted => True);
   end Register;

begin
   Register;
end Godot.RegExMatch;
