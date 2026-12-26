--  GENERATED from extension_api.json by tools/generate.py. DO NOT EDIT.
--  Regenerate with: make generate

with Godot.Runtime;
with Interfaces;
with System;
with Ada.Unchecked_Deallocation;
with System.Address_To_Access_Conversions;
with Godot.Registry;

package body Godot.ScriptBacktrace is

   pragma Warnings (Off, "use clause for type*");
   use type Interfaces.Integer_64;
   use type Interfaces.Unsigned_8;
   pragma Warnings (On, "use clause for type*");

   function Make (Handle : System.Address; Counted : Boolean) return Godot.Wrapper'Class is
   begin
      return Result : Godot.ScriptBacktrace.ScriptBacktrace do
         Godot.Wrapper (Result).Handle := Handle;
         Godot.Wrapper (Result).Counted := Counted;
      end return;
   end Make;

   function Create return ScriptBacktrace'Class is
   begin
      return ScriptBacktrace'Class (Runtime.Construct_Object ("ScriptBacktrace", ScriptBacktrace'Tag, Counted => True));
   end Create;

   Get_Language_Name_Bind : Runtime.Method_Cache;

   function Get_Language_Name (Self : Godot.ScriptBacktrace.ScriptBacktrace) return Godot.GString is
      Result : aliased Godot.GString;
   begin
      Runtime.Call (Get_Language_Name_Bind, "ScriptBacktrace", "get_language_name", 201670096, Godot.Handle (Self),
         Runtime.NO_ARGUMENTS, Result.Value.Native'Address);
      return Result;
   end Get_Language_Name;

   Is_Empty_Bind : Runtime.Method_Cache;

   function Is_Empty (Self : Godot.ScriptBacktrace.ScriptBacktrace) return Boolean is
      Result : aliased Interfaces.Unsigned_8 := 0;
   begin
      Runtime.Call (Is_Empty_Bind, "ScriptBacktrace", "is_empty", 36873697, Godot.Handle (Self), Runtime.NO_ARGUMENTS,
         Result'Address);
      return Result /= 0;
   end Is_Empty;

   Get_Frame_Count_Bind : Runtime.Method_Cache;

   function Get_Frame_Count (Self : Godot.ScriptBacktrace.ScriptBacktrace) return Integer is
      Result : aliased Interfaces.Integer_64 := 0;
   begin
      Runtime.Call (Get_Frame_Count_Bind, "ScriptBacktrace", "get_frame_count", 3905245786, Godot.Handle (Self),
         Runtime.NO_ARGUMENTS, Result'Address);
      return Integer (Result);
   end Get_Frame_Count;

   Get_Frame_Function_Bind : Runtime.Method_Cache;

   function Get_Frame_Function (Self : Godot.ScriptBacktrace.ScriptBacktrace; Index : Integer) return Godot.GString is
      Index_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Index);
      Result : aliased Godot.GString;
   begin
      Runtime.Call (Get_Frame_Function_Bind, "ScriptBacktrace", "get_frame_function", 844755477, Godot.Handle (Self),
         [Index_Argument'Address], Result.Value.Native'Address);
      return Result;
   end Get_Frame_Function;

   Get_Frame_File_Bind : Runtime.Method_Cache;

   function Get_Frame_File (Self : Godot.ScriptBacktrace.ScriptBacktrace; Index : Integer) return Godot.GString is
      Index_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Index);
      Result : aliased Godot.GString;
   begin
      Runtime.Call (Get_Frame_File_Bind, "ScriptBacktrace", "get_frame_file", 844755477, Godot.Handle (Self),
         [Index_Argument'Address], Result.Value.Native'Address);
      return Result;
   end Get_Frame_File;

   Get_Frame_Line_Bind : Runtime.Method_Cache;

   function Get_Frame_Line (Self : Godot.ScriptBacktrace.ScriptBacktrace; Index : Integer) return Integer is
      Index_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Index);
      Result : aliased Interfaces.Integer_64 := 0;
   begin
      Runtime.Call (Get_Frame_Line_Bind, "ScriptBacktrace", "get_frame_line", 923996154, Godot.Handle (Self),
         [Index_Argument'Address], Result'Address);
      return Integer (Result);
   end Get_Frame_Line;

   Get_Global_Variable_Count_Bind : Runtime.Method_Cache;

   function Get_Global_Variable_Count (Self : Godot.ScriptBacktrace.ScriptBacktrace) return Integer is
      Result : aliased Interfaces.Integer_64 := 0;
   begin
      Runtime.Call (Get_Global_Variable_Count_Bind, "ScriptBacktrace", "get_global_variable_count", 3905245786,
         Godot.Handle (Self), Runtime.NO_ARGUMENTS, Result'Address);
      return Integer (Result);
   end Get_Global_Variable_Count;

   Get_Global_Variable_Name_Bind : Runtime.Method_Cache;

   function Get_Global_Variable_Name
     (Self           : Godot.ScriptBacktrace.ScriptBacktrace;
      Variable_Index : Integer) return Godot.GString is
      Variable_Index_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Variable_Index);
      Result : aliased Godot.GString;
   begin
      Runtime.Call (Get_Global_Variable_Name_Bind, "ScriptBacktrace", "get_global_variable_name", 844755477,
         Godot.Handle (Self), [Variable_Index_Argument'Address], Result.Value.Native'Address);
      return Result;
   end Get_Global_Variable_Name;

   Get_Global_Variable_Value_Bind : Runtime.Method_Cache;

   function Get_Global_Variable_Value
     (Self           : Godot.ScriptBacktrace.ScriptBacktrace;
      Variable_Index : Integer) return Godot.Variant is
      Variable_Index_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Variable_Index);
      Result : aliased Godot.Variant;
   begin
      Runtime.Call (Get_Global_Variable_Value_Bind, "ScriptBacktrace", "get_global_variable_value", 4227898402,
         Godot.Handle (Self), [Variable_Index_Argument'Address], Result.Value.Native'Address);
      return Result;
   end Get_Global_Variable_Value;

   Get_Local_Variable_Count_Bind : Runtime.Method_Cache;

   function Get_Local_Variable_Count
     (Self        : Godot.ScriptBacktrace.ScriptBacktrace;
      Frame_Index : Integer) return Integer is
      Frame_Index_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Frame_Index);
      Result : aliased Interfaces.Integer_64 := 0;
   begin
      Runtime.Call (Get_Local_Variable_Count_Bind, "ScriptBacktrace", "get_local_variable_count", 923996154,
         Godot.Handle (Self), [Frame_Index_Argument'Address], Result'Address);
      return Integer (Result);
   end Get_Local_Variable_Count;

   Get_Local_Variable_Name_Bind : Runtime.Method_Cache;

   function Get_Local_Variable_Name
     (Self           : Godot.ScriptBacktrace.ScriptBacktrace;
      Frame_Index    : Integer;
      Variable_Index : Integer) return Godot.GString is
      Frame_Index_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Frame_Index);
      Variable_Index_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Variable_Index);
      Result : aliased Godot.GString;
   begin
      Runtime.Call (Get_Local_Variable_Name_Bind, "ScriptBacktrace", "get_local_variable_name", 1391810591,
         Godot.Handle (Self), [Frame_Index_Argument'Address, Variable_Index_Argument'Address],
         Result.Value.Native'Address);
      return Result;
   end Get_Local_Variable_Name;

   Get_Local_Variable_Value_Bind : Runtime.Method_Cache;

   function Get_Local_Variable_Value
     (Self           : Godot.ScriptBacktrace.ScriptBacktrace;
      Frame_Index    : Integer;
      Variable_Index : Integer) return Godot.Variant is
      Frame_Index_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Frame_Index);
      Variable_Index_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Variable_Index);
      Result : aliased Godot.Variant;
   begin
      Runtime.Call (Get_Local_Variable_Value_Bind, "ScriptBacktrace", "get_local_variable_value", 678354945,
         Godot.Handle (Self), [Frame_Index_Argument'Address, Variable_Index_Argument'Address],
         Result.Value.Native'Address);
      return Result;
   end Get_Local_Variable_Value;

   Get_Member_Variable_Count_Bind : Runtime.Method_Cache;

   function Get_Member_Variable_Count
     (Self        : Godot.ScriptBacktrace.ScriptBacktrace;
      Frame_Index : Integer) return Integer is
      Frame_Index_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Frame_Index);
      Result : aliased Interfaces.Integer_64 := 0;
   begin
      Runtime.Call (Get_Member_Variable_Count_Bind, "ScriptBacktrace", "get_member_variable_count", 923996154,
         Godot.Handle (Self), [Frame_Index_Argument'Address], Result'Address);
      return Integer (Result);
   end Get_Member_Variable_Count;

   Get_Member_Variable_Name_Bind : Runtime.Method_Cache;

   function Get_Member_Variable_Name
     (Self           : Godot.ScriptBacktrace.ScriptBacktrace;
      Frame_Index    : Integer;
      Variable_Index : Integer) return Godot.GString is
      Frame_Index_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Frame_Index);
      Variable_Index_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Variable_Index);
      Result : aliased Godot.GString;
   begin
      Runtime.Call (Get_Member_Variable_Name_Bind, "ScriptBacktrace", "get_member_variable_name", 1391810591,
         Godot.Handle (Self), [Frame_Index_Argument'Address, Variable_Index_Argument'Address],
         Result.Value.Native'Address);
      return Result;
   end Get_Member_Variable_Name;

   Get_Member_Variable_Value_Bind : Runtime.Method_Cache;

   function Get_Member_Variable_Value
     (Self           : Godot.ScriptBacktrace.ScriptBacktrace;
      Frame_Index    : Integer;
      Variable_Index : Integer) return Godot.Variant is
      Frame_Index_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Frame_Index);
      Variable_Index_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Variable_Index);
      Result : aliased Godot.Variant;
   begin
      Runtime.Call (Get_Member_Variable_Value_Bind, "ScriptBacktrace", "get_member_variable_value", 678354945,
         Godot.Handle (Self), [Frame_Index_Argument'Address, Variable_Index_Argument'Address],
         Result.Value.Native'Address);
      return Result;
   end Get_Member_Variable_Value;

   Format_Bind : Runtime.Method_Cache;

   function Format
     (Self          : Godot.ScriptBacktrace.ScriptBacktrace;
      Indent_All    : Integer := 0;
      Indent_Frames : Integer := 4) return Godot.GString is
      Indent_All_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Indent_All);
      Indent_Frames_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Indent_Frames);
      Result : aliased Godot.GString;
   begin
      Runtime.Call (Format_Bind, "ScriptBacktrace", "format", 3464456933, Godot.Handle (Self),
         [Indent_All_Argument'Address, Indent_Frames_Argument'Address], Result.Value.Native'Address);
      return Result;
   end Format;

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
         Class := Registry.New_Class (Name, "ScriptBacktrace", New_Instance'Unrestricted_Access,
           Free_Instance'Unrestricted_Access, Runs_In_Editor);
         Registry.Register (Class);
      end Register;

      function Get (Item : Godot.Wrapper'Class) return access Extended is
        (Conversions.To_Pointer (Registry.Instance_Of (Godot.Handle (Item), Class)));

   end Extension;

   procedure Register is
   begin
      Runtime.Register_Class ("ScriptBacktrace", Godot.ScriptBacktrace.ScriptBacktrace'Tag, Make'Access);
   end Register;

begin
   Register;
end Godot.ScriptBacktrace;
