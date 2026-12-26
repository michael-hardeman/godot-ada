--  GENERATED from extension_api.json by tools/generate.py. DO NOT EDIT.
--  Regenerate with: make generate

with Godot.RegExMatch;
with Godot.Runtime;
with Interfaces;
with System;

package body Godot.RegEx is

   pragma Warnings (Off, "use clause for type*");
   use type Interfaces.Integer_64;
   use type Interfaces.Unsigned_8;
   pragma Warnings (On, "use clause for type*");

   function Make (Handle : System.Address; Counted : Boolean) return Godot.Wrapper'Class is
   begin
      return Result : Godot.RegEx.RegEx do
         Godot.Wrapper (Result).Handle := Handle;
         Godot.Wrapper (Result).Counted := Counted;
      end return;
   end Make;

   function Create return RegEx'Class is
   begin
      return RegEx'Class (Runtime.Construct_Object ("RegEx", RegEx'Tag));
   end Create;

   Create_From_String_Bind : Runtime.Method_Cache;

   function Create_From_String (Pattern : Godot.GString; Show_Error : Boolean := True) return Godot.RegEx.RegEx'Class is
      Show_Error_Argument : aliased constant Interfaces.Unsigned_8 := Boolean'Pos (Show_Error);
      Result : aliased System.Address := System.Null_Address;
   begin
      Runtime.Call (Create_From_String_Bind, "RegEx", "create_from_string", 4249111514, System.Null_Address,
         [Pattern.Value.Native'Address, Show_Error_Argument'Address], Result'Address);
      return Godot.RegEx.RegEx'Class (Runtime.Wrap (Result, Godot.RegEx.RegEx'Tag, Owned => True));
   end Create_From_String;

   Clear_Bind : Runtime.Method_Cache;

   procedure Clear (Self : Godot.RegEx.RegEx) is
   begin
      Runtime.Call (Clear_Bind, "RegEx", "clear", 3218959716, Runtime.Not_Null (Godot.Handle (Self)),
         Runtime.NO_ARGUMENTS, System.Null_Address);
   end Clear;

   Compile_Bind : Runtime.Method_Cache;

   function Compile
     (Self       : Godot.RegEx.RegEx;
      Pattern    : Godot.GString;
      Show_Error : Boolean := True) return Godot.Global_Scope.Error is
      Show_Error_Argument : aliased constant Interfaces.Unsigned_8 := Boolean'Pos (Show_Error);
      Result : aliased Interfaces.Integer_64 := 0;
   begin
      Runtime.Call (Compile_Bind, "RegEx", "compile", 3565188097, Runtime.Not_Null (Godot.Handle (Self)),
         [Pattern.Value.Native'Address, Show_Error_Argument'Address], Result'Address);
      return Godot.Global_Scope.Error'Enum_Val (Result);
   end Compile;

   procedure Compile
     (Self       : Godot.RegEx.RegEx;
      Pattern    : Godot.GString;
      Show_Error : Boolean := True) is
      Status_Of_Call : constant Godot.Global_Scope.Error := Compile (Self => Self, Pattern => Pattern,
        Show_Error => Show_Error);
   begin
      if Godot.Global_Scope."/=" (Status_Of_Call, Godot.Global_Scope.OK) then
         raise Godot_Error with "RegEx.compile: " & Status_Of_Call'Image;
      end if;
   end Compile;

   Search_Bind : Runtime.Method_Cache;

   function Search
     (Self      : Godot.RegEx.RegEx;
      Subject   : Godot.GString;
      Offset    : Integer := 0;
      End_Value : Integer := -1) return Godot.RegExMatch.RegExMatch'Class is
      Offset_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Offset);
      End_Value_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (End_Value);
      Result : aliased System.Address := System.Null_Address;
   begin
      Runtime.Call (Search_Bind, "RegEx", "search", 3365977994, Runtime.Not_Null (Godot.Handle (Self)),
         [Subject.Value.Native'Address, Offset_Argument'Address, End_Value_Argument'Address], Result'Address);
      return Godot.RegExMatch.RegExMatch'Class (Runtime.Wrap (Result, Godot.RegExMatch.RegExMatch'Tag, Owned => True));
   end Search;

   Search_All_Bind : Runtime.Method_Cache;

   function Search_All
     (Self      : Godot.RegEx.RegEx;
      Subject   : Godot.GString;
      Offset    : Integer := 0;
      End_Value : Integer := -1) return Godot.GArray is
      Offset_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Offset);
      End_Value_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (End_Value);
      Result : aliased Godot.GArray;
   begin
      Runtime.Call (Search_All_Bind, "RegEx", "search_all", 849021363, Runtime.Not_Null (Godot.Handle (Self)),
         [Subject.Value.Native'Address, Offset_Argument'Address, End_Value_Argument'Address],
         Result.Value.Native'Address);
      return Result;
   end Search_All;

   Sub_Bind : Runtime.Method_Cache;

   function Sub
     (Self        : Godot.RegEx.RegEx;
      Subject     : Godot.GString;
      Replacement : Godot.GString;
      All_Value   : Boolean := False;
      Offset      : Integer := 0;
      End_Value   : Integer := -1) return Godot.GString is
      All_Value_Argument : aliased constant Interfaces.Unsigned_8 := Boolean'Pos (All_Value);
      Offset_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Offset);
      End_Value_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (End_Value);
      Result : aliased Godot.GString;
   begin
      Runtime.Call (Sub_Bind, "RegEx", "sub", 54019702, Runtime.Not_Null (Godot.Handle (Self)),
         [Subject.Value.Native'Address, Replacement.Value.Native'Address, All_Value_Argument'Address,
         Offset_Argument'Address, End_Value_Argument'Address], Result.Value.Native'Address);
      return Result;
   end Sub;

   Is_Valid_Bind : Runtime.Method_Cache;

   function Is_Valid (Self : Godot.RegEx.RegEx) return Boolean is
      Result : aliased Interfaces.Unsigned_8 := 0;
   begin
      Runtime.Call (Is_Valid_Bind, "RegEx", "is_valid", 36873697, Runtime.Not_Null (Godot.Handle (Self)),
         Runtime.NO_ARGUMENTS, Result'Address);
      return Result /= 0;
   end Is_Valid;

   Get_Pattern_Bind : Runtime.Method_Cache;

   function Get_Pattern (Self : Godot.RegEx.RegEx) return Godot.GString is
      Result : aliased Godot.GString;
   begin
      Runtime.Call (Get_Pattern_Bind, "RegEx", "get_pattern", 201670096, Runtime.Not_Null (Godot.Handle (Self)),
         Runtime.NO_ARGUMENTS, Result.Value.Native'Address);
      return Result;
   end Get_Pattern;

   Get_Group_Count_Bind : Runtime.Method_Cache;

   function Get_Group_Count (Self : Godot.RegEx.RegEx) return Integer is
      Result : aliased Interfaces.Integer_64 := 0;
   begin
      Runtime.Call (Get_Group_Count_Bind, "RegEx", "get_group_count", 3905245786,
         Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, Result'Address);
      return Integer (Result);
   end Get_Group_Count;

   Get_Names_Bind : Runtime.Method_Cache;

   function Get_Names (Self : Godot.RegEx.RegEx) return Godot.PackedStringArray is
      Result : aliased Godot.PackedStringArray;
   begin
      Runtime.Call (Get_Names_Bind, "RegEx", "get_names", 1139954409, Runtime.Not_Null (Godot.Handle (Self)),
         Runtime.NO_ARGUMENTS, Result.Value.Native'Address);
      return Result;
   end Get_Names;

   package body Extension is


      procedure Register is
      begin
         Shared.Start_Class;
         Shared.Finish_Class;
      end Register;

   end Extension;

   procedure Register is
   begin
      Runtime.Register_Class ("RegEx", Godot.RegEx.RegEx'Tag, Make'Access, Counted => True);
   end Register;

begin
   Register;
end Godot.RegEx;
