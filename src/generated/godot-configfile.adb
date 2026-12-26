--  GENERATED from extension_api.json by tools/generate.py. DO NOT EDIT.
--  Regenerate with: make generate

with Godot.Runtime;
with Interfaces;
with System;
with Ada.Unchecked_Deallocation;
with System.Address_To_Access_Conversions;
with Godot.Registry;

package body Godot.ConfigFile is

   pragma Warnings (Off, "use clause for type*");
   use type Interfaces.Integer_64;
   use type Interfaces.Unsigned_8;
   pragma Warnings (On, "use clause for type*");

   function Make (Handle : System.Address; Counted : Boolean) return Godot.Wrapper'Class is
   begin
      return Result : Godot.ConfigFile.ConfigFile do
         Godot.Wrapper (Result).Handle := Handle;
         Godot.Wrapper (Result).Counted := Counted;
      end return;
   end Make;

   function Create return ConfigFile'Class is
   begin
      return ConfigFile'Class (Runtime.Construct_Object ("ConfigFile", ConfigFile'Tag, Counted => True));
   end Create;

   Set_Value_Bind : Runtime.Method_Cache;

   procedure Set_Value
     (Self    : Godot.ConfigFile.ConfigFile;
      Section : Godot.GString;
      Key     : Godot.GString;
      Value   : Godot.Variant) is
   begin
      Runtime.Call (Set_Value_Bind, "ConfigFile", "set_value", 2504492430, Godot.Handle (Self),
         [Section.Value.Native'Address, Key.Value.Native'Address, Value.Value.Native'Address], System.Null_Address);
   end Set_Value;

   Get_Value_Bind : Runtime.Method_Cache;

   function Get_Value
     (Self    : Godot.ConfigFile.ConfigFile;
      Section : Godot.GString;
      Key     : Godot.GString;
      Default : Godot.Variant := Godot.NIL) return Godot.Variant is
      Result : aliased Godot.Variant;
   begin
      Runtime.Call (Get_Value_Bind, "ConfigFile", "get_value", 89809366, Godot.Handle (Self),
         [Section.Value.Native'Address, Key.Value.Native'Address, Default.Value.Native'Address],
         Result.Value.Native'Address);
      return Result;
   end Get_Value;

   Has_Section_Bind : Runtime.Method_Cache;

   function Has_Section (Self : Godot.ConfigFile.ConfigFile; Section : Godot.GString) return Boolean is
      Result : aliased Interfaces.Unsigned_8 := 0;
   begin
      Runtime.Call (Has_Section_Bind, "ConfigFile", "has_section", 3927539163, Godot.Handle (Self),
         [Section.Value.Native'Address], Result'Address);
      return Result /= 0;
   end Has_Section;

   Has_Section_Key_Bind : Runtime.Method_Cache;

   function Has_Section_Key
     (Self    : Godot.ConfigFile.ConfigFile;
      Section : Godot.GString;
      Key     : Godot.GString) return Boolean is
      Result : aliased Interfaces.Unsigned_8 := 0;
   begin
      Runtime.Call (Has_Section_Key_Bind, "ConfigFile", "has_section_key", 820780508, Godot.Handle (Self),
         [Section.Value.Native'Address, Key.Value.Native'Address], Result'Address);
      return Result /= 0;
   end Has_Section_Key;

   Get_Sections_Bind : Runtime.Method_Cache;

   function Get_Sections (Self : Godot.ConfigFile.ConfigFile) return Godot.PackedStringArray is
      Result : aliased Godot.PackedStringArray;
   begin
      Runtime.Call (Get_Sections_Bind, "ConfigFile", "get_sections", 1139954409, Godot.Handle (Self),
         Runtime.NO_ARGUMENTS, Result.Value.Native'Address);
      return Result;
   end Get_Sections;

   Get_Section_Keys_Bind : Runtime.Method_Cache;

   function Get_Section_Keys
     (Self    : Godot.ConfigFile.ConfigFile;
      Section : Godot.GString) return Godot.PackedStringArray is
      Result : aliased Godot.PackedStringArray;
   begin
      Runtime.Call (Get_Section_Keys_Bind, "ConfigFile", "get_section_keys", 4291131558, Godot.Handle (Self),
         [Section.Value.Native'Address], Result.Value.Native'Address);
      return Result;
   end Get_Section_Keys;

   Erase_Section_Bind : Runtime.Method_Cache;

   procedure Erase_Section (Self : Godot.ConfigFile.ConfigFile; Section : Godot.GString) is
   begin
      Runtime.Call (Erase_Section_Bind, "ConfigFile", "erase_section", 83702148, Godot.Handle (Self),
         [Section.Value.Native'Address], System.Null_Address);
   end Erase_Section;

   Erase_Section_Key_Bind : Runtime.Method_Cache;

   procedure Erase_Section_Key
     (Self    : Godot.ConfigFile.ConfigFile;
      Section : Godot.GString;
      Key     : Godot.GString) is
   begin
      Runtime.Call (Erase_Section_Key_Bind, "ConfigFile", "erase_section_key", 3186203200, Godot.Handle (Self),
         [Section.Value.Native'Address, Key.Value.Native'Address], System.Null_Address);
   end Erase_Section_Key;

   Load_Bind : Runtime.Method_Cache;

   function Load (Self : Godot.ConfigFile.ConfigFile; Path : Godot.GString) return Godot.Global_Scope.Error is
      Result : aliased Interfaces.Integer_64 := 0;
   begin
      Runtime.Call (Load_Bind, "ConfigFile", "load", 166001499, Godot.Handle (Self), [Path.Value.Native'Address],
         Result'Address);
      return Godot.Global_Scope.Error'Enum_Val (Result);
   end Load;

   Parse_Bind : Runtime.Method_Cache;

   function Parse (Self : Godot.ConfigFile.ConfigFile; Data : Godot.GString) return Godot.Global_Scope.Error is
      Result : aliased Interfaces.Integer_64 := 0;
   begin
      Runtime.Call (Parse_Bind, "ConfigFile", "parse", 166001499, Godot.Handle (Self), [Data.Value.Native'Address],
         Result'Address);
      return Godot.Global_Scope.Error'Enum_Val (Result);
   end Parse;

   Save_Bind : Runtime.Method_Cache;

   function Save (Self : Godot.ConfigFile.ConfigFile; Path : Godot.GString) return Godot.Global_Scope.Error is
      Result : aliased Interfaces.Integer_64 := 0;
   begin
      Runtime.Call (Save_Bind, "ConfigFile", "save", 166001499, Godot.Handle (Self), [Path.Value.Native'Address],
         Result'Address);
      return Godot.Global_Scope.Error'Enum_Val (Result);
   end Save;

   Encode_To_Text_Bind : Runtime.Method_Cache;

   function Encode_To_Text (Self : Godot.ConfigFile.ConfigFile) return Godot.GString is
      Result : aliased Godot.GString;
   begin
      Runtime.Call (Encode_To_Text_Bind, "ConfigFile", "encode_to_text", 201670096, Godot.Handle (Self),
         Runtime.NO_ARGUMENTS, Result.Value.Native'Address);
      return Result;
   end Encode_To_Text;

   Load_Encrypted_Bind : Runtime.Method_Cache;

   function Load_Encrypted
     (Self : Godot.ConfigFile.ConfigFile;
      Path : Godot.GString;
      Key  : Godot.PackedByteArray) return Godot.Global_Scope.Error is
      Result : aliased Interfaces.Integer_64 := 0;
   begin
      Runtime.Call (Load_Encrypted_Bind, "ConfigFile", "load_encrypted", 887037711, Godot.Handle (Self),
         [Path.Value.Native'Address, Key.Value.Native'Address], Result'Address);
      return Godot.Global_Scope.Error'Enum_Val (Result);
   end Load_Encrypted;

   Load_Encrypted_Pass_Bind : Runtime.Method_Cache;

   function Load_Encrypted_Pass
     (Self     : Godot.ConfigFile.ConfigFile;
      Path     : Godot.GString;
      Password : Godot.GString) return Godot.Global_Scope.Error is
      Result : aliased Interfaces.Integer_64 := 0;
   begin
      Runtime.Call (Load_Encrypted_Pass_Bind, "ConfigFile", "load_encrypted_pass", 852856452, Godot.Handle (Self),
         [Path.Value.Native'Address, Password.Value.Native'Address], Result'Address);
      return Godot.Global_Scope.Error'Enum_Val (Result);
   end Load_Encrypted_Pass;

   Save_Encrypted_Bind : Runtime.Method_Cache;

   function Save_Encrypted
     (Self : Godot.ConfigFile.ConfigFile;
      Path : Godot.GString;
      Key  : Godot.PackedByteArray) return Godot.Global_Scope.Error is
      Result : aliased Interfaces.Integer_64 := 0;
   begin
      Runtime.Call (Save_Encrypted_Bind, "ConfigFile", "save_encrypted", 887037711, Godot.Handle (Self),
         [Path.Value.Native'Address, Key.Value.Native'Address], Result'Address);
      return Godot.Global_Scope.Error'Enum_Val (Result);
   end Save_Encrypted;

   Save_Encrypted_Pass_Bind : Runtime.Method_Cache;

   function Save_Encrypted_Pass
     (Self     : Godot.ConfigFile.ConfigFile;
      Path     : Godot.GString;
      Password : Godot.GString) return Godot.Global_Scope.Error is
      Result : aliased Interfaces.Integer_64 := 0;
   begin
      Runtime.Call (Save_Encrypted_Pass_Bind, "ConfigFile", "save_encrypted_pass", 852856452, Godot.Handle (Self),
         [Path.Value.Native'Address, Password.Value.Native'Address], Result'Address);
      return Godot.Global_Scope.Error'Enum_Val (Result);
   end Save_Encrypted_Pass;

   Clear_Bind : Runtime.Method_Cache;

   procedure Clear (Self : Godot.ConfigFile.ConfigFile) is
   begin
      Runtime.Call (Clear_Bind, "ConfigFile", "clear", 3218959716, Godot.Handle (Self), Runtime.NO_ARGUMENTS,
         System.Null_Address);
   end Clear;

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
         Class := Registry.New_Class (Name, "ConfigFile", New_Instance'Unrestricted_Access,
           Free_Instance'Unrestricted_Access, Runs_In_Editor);
         Registry.Register (Class);
      end Register;

      function Get (Item : Godot.Wrapper'Class) return access Extended is
        (Conversions.To_Pointer (Registry.Instance_Of (Godot.Handle (Item), Class)));

   end Extension;

   procedure Register is
   begin
      Runtime.Register_Class ("ConfigFile", Godot.ConfigFile.ConfigFile'Tag, Make'Access);
   end Register;

begin
   Register;
end Godot.ConfigFile;
