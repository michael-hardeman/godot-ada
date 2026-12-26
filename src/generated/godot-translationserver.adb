--  GENERATED from extension_api.json by tools/generate.py. DO NOT EDIT.
--  Regenerate with: make generate

with Godot.Runtime;
with Godot.Translation;
with Godot.TranslationDomain;
with Interfaces;
with System;
with Ada.Unchecked_Deallocation;
with System.Address_To_Access_Conversions;
with Godot.Registry;

package body Godot.TranslationServer is

   pragma Warnings (Off, "use clause for type*");
   use type Interfaces.Integer_64;
   use type Interfaces.Unsigned_8;
   pragma Warnings (On, "use clause for type*");

   function Make (Handle : System.Address; Counted : Boolean) return Godot.Wrapper'Class is
   begin
      return Result : Godot.TranslationServer.TranslationServer do
         Godot.Wrapper (Result).Handle := Handle;
         Godot.Wrapper (Result).Counted := Counted;
      end return;
   end Make;

   Singleton_Object : Runtime.Singleton_Cache;

   function Singleton return TranslationServer is
   begin
      return TranslationServer (Runtime.Wrap (Runtime.Singleton (Singleton_Object, "TranslationServer"),
        TranslationServer'Tag, Counted => False, Owned => False));
   end Singleton;

   function Create return TranslationServer'Class is
   begin
      return TranslationServer'Class (Runtime.Construct_Object ("TranslationServer", TranslationServer'Tag,
        Counted => False));
   end Create;

   Set_Locale_Bind : Runtime.Method_Cache;

   procedure Set_Locale (Self : Godot.TranslationServer.TranslationServer; Locale : Godot.GString) is
   begin
      Runtime.Call (Set_Locale_Bind, "TranslationServer", "set_locale", 83702148, Godot.Handle (Self),
         [Locale.Value.Native'Address], System.Null_Address);
   end Set_Locale;

   Get_Locale_Bind : Runtime.Method_Cache;

   function Get_Locale (Self : Godot.TranslationServer.TranslationServer) return Godot.GString is
      Result : aliased Godot.GString;
   begin
      Runtime.Call (Get_Locale_Bind, "TranslationServer", "get_locale", 201670096, Godot.Handle (Self),
         Runtime.NO_ARGUMENTS, Result.Value.Native'Address);
      return Result;
   end Get_Locale;

   Get_Tool_Locale_Bind : Runtime.Method_Cache;

   function Get_Tool_Locale (Self : Godot.TranslationServer.TranslationServer) return Godot.GString is
      Result : aliased Godot.GString;
   begin
      Runtime.Call (Get_Tool_Locale_Bind, "TranslationServer", "get_tool_locale", 2841200299, Godot.Handle (Self),
         Runtime.NO_ARGUMENTS, Result.Value.Native'Address);
      return Result;
   end Get_Tool_Locale;

   Compare_Locales_Bind : Runtime.Method_Cache;

   function Compare_Locales
     (Self     : Godot.TranslationServer.TranslationServer;
      Locale_A : Godot.GString;
      Locale_B : Godot.GString) return Integer is
      Result : aliased Interfaces.Integer_64 := 0;
   begin
      Runtime.Call (Compare_Locales_Bind, "TranslationServer", "compare_locales", 2878152881, Godot.Handle (Self),
         [Locale_A.Value.Native'Address, Locale_B.Value.Native'Address], Result'Address);
      return Integer (Result);
   end Compare_Locales;

   Standardize_Locale_Bind : Runtime.Method_Cache;

   function Standardize_Locale
     (Self         : Godot.TranslationServer.TranslationServer;
      Locale       : Godot.GString;
      Add_Defaults : Boolean := False) return Godot.GString is
      Add_Defaults_Argument : aliased constant Interfaces.Unsigned_8 := Boolean'Pos (Add_Defaults);
      Result : aliased Godot.GString;
   begin
      Runtime.Call (Standardize_Locale_Bind, "TranslationServer", "standardize_locale", 4216441673,
         Godot.Handle (Self), [Locale.Value.Native'Address, Add_Defaults_Argument'Address],
         Result.Value.Native'Address);
      return Result;
   end Standardize_Locale;

   Get_All_Languages_Bind : Runtime.Method_Cache;

   function Get_All_Languages (Self : Godot.TranslationServer.TranslationServer) return Godot.PackedStringArray is
      Result : aliased Godot.PackedStringArray;
   begin
      Runtime.Call (Get_All_Languages_Bind, "TranslationServer", "get_all_languages", 1139954409, Godot.Handle (Self),
         Runtime.NO_ARGUMENTS, Result.Value.Native'Address);
      return Result;
   end Get_All_Languages;

   Get_Language_Name_Bind : Runtime.Method_Cache;

   function Get_Language_Name
     (Self     : Godot.TranslationServer.TranslationServer;
      Language : Godot.GString) return Godot.GString is
      Result : aliased Godot.GString;
   begin
      Runtime.Call (Get_Language_Name_Bind, "TranslationServer", "get_language_name", 3135753539, Godot.Handle (Self),
         [Language.Value.Native'Address], Result.Value.Native'Address);
      return Result;
   end Get_Language_Name;

   Get_All_Scripts_Bind : Runtime.Method_Cache;

   function Get_All_Scripts (Self : Godot.TranslationServer.TranslationServer) return Godot.PackedStringArray is
      Result : aliased Godot.PackedStringArray;
   begin
      Runtime.Call (Get_All_Scripts_Bind, "TranslationServer", "get_all_scripts", 1139954409, Godot.Handle (Self),
         Runtime.NO_ARGUMENTS, Result.Value.Native'Address);
      return Result;
   end Get_All_Scripts;

   Get_Script_Name_Bind : Runtime.Method_Cache;

   function Get_Script_Name
     (Self   : Godot.TranslationServer.TranslationServer;
      Script : Godot.GString) return Godot.GString is
      Result : aliased Godot.GString;
   begin
      Runtime.Call (Get_Script_Name_Bind, "TranslationServer", "get_script_name", 3135753539, Godot.Handle (Self),
         [Script.Value.Native'Address], Result.Value.Native'Address);
      return Result;
   end Get_Script_Name;

   Get_All_Countries_Bind : Runtime.Method_Cache;

   function Get_All_Countries (Self : Godot.TranslationServer.TranslationServer) return Godot.PackedStringArray is
      Result : aliased Godot.PackedStringArray;
   begin
      Runtime.Call (Get_All_Countries_Bind, "TranslationServer", "get_all_countries", 1139954409, Godot.Handle (Self),
         Runtime.NO_ARGUMENTS, Result.Value.Native'Address);
      return Result;
   end Get_All_Countries;

   Get_Country_Name_Bind : Runtime.Method_Cache;

   function Get_Country_Name
     (Self    : Godot.TranslationServer.TranslationServer;
      Country : Godot.GString) return Godot.GString is
      Result : aliased Godot.GString;
   begin
      Runtime.Call (Get_Country_Name_Bind, "TranslationServer", "get_country_name", 3135753539, Godot.Handle (Self),
         [Country.Value.Native'Address], Result.Value.Native'Address);
      return Result;
   end Get_Country_Name;

   Get_Locale_Name_Bind : Runtime.Method_Cache;

   function Get_Locale_Name
     (Self   : Godot.TranslationServer.TranslationServer;
      Locale : Godot.GString) return Godot.GString is
      Result : aliased Godot.GString;
   begin
      Runtime.Call (Get_Locale_Name_Bind, "TranslationServer", "get_locale_name", 3135753539, Godot.Handle (Self),
         [Locale.Value.Native'Address], Result.Value.Native'Address);
      return Result;
   end Get_Locale_Name;

   Get_Plural_Rules_Bind : Runtime.Method_Cache;

   function Get_Plural_Rules
     (Self   : Godot.TranslationServer.TranslationServer;
      Locale : Godot.GString) return Godot.GString is
      Result : aliased Godot.GString;
   begin
      Runtime.Call (Get_Plural_Rules_Bind, "TranslationServer", "get_plural_rules", 3135753539, Godot.Handle (Self),
         [Locale.Value.Native'Address], Result.Value.Native'Address);
      return Result;
   end Get_Plural_Rules;

   Translate_Bind : Runtime.Method_Cache;

   function Translate
     (Self    : Godot.TranslationServer.TranslationServer;
      Message : Godot.StringName;
      Context : Godot.StringName := +"") return Godot.StringName is
      Result : aliased Godot.StringName;
   begin
      Runtime.Call (Translate_Bind, "TranslationServer", "translate", 1829228469, Godot.Handle (Self),
         [Message.Value.Native'Address, Context.Value.Native'Address], Result.Value.Native'Address);
      return Result;
   end Translate;

   Translate_Plural_Bind : Runtime.Method_Cache;

   function Translate_Plural
     (Self           : Godot.TranslationServer.TranslationServer;
      Message        : Godot.StringName;
      Plural_Message : Godot.StringName;
      N              : Integer;
      Context        : Godot.StringName := +"") return Godot.StringName is
      N_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (N);
      Result : aliased Godot.StringName;
   begin
      Runtime.Call (Translate_Plural_Bind, "TranslationServer", "translate_plural", 229954002, Godot.Handle (Self),
         [Message.Value.Native'Address, Plural_Message.Value.Native'Address, N_Argument'Address,
         Context.Value.Native'Address], Result.Value.Native'Address);
      return Result;
   end Translate_Plural;

   Add_Translation_Bind : Runtime.Method_Cache;

   procedure Add_Translation
     (Self              : Godot.TranslationServer.TranslationServer;
      Translation_Value : Godot.Translation.Translation'Class) is
      Translation_Value_Argument : aliased constant System.Address := Godot.Handle (Translation_Value);
   begin
      Runtime.Call (Add_Translation_Bind, "TranslationServer", "add_translation", 1466479800, Godot.Handle (Self),
         [Translation_Value_Argument'Address], System.Null_Address);
   end Add_Translation;

   Remove_Translation_Bind : Runtime.Method_Cache;

   procedure Remove_Translation
     (Self              : Godot.TranslationServer.TranslationServer;
      Translation_Value : Godot.Translation.Translation'Class) is
      Translation_Value_Argument : aliased constant System.Address := Godot.Handle (Translation_Value);
   begin
      Runtime.Call (Remove_Translation_Bind, "TranslationServer", "remove_translation", 1466479800,
         Godot.Handle (Self), [Translation_Value_Argument'Address], System.Null_Address);
   end Remove_Translation;

   Get_Translation_Object_Bind : Runtime.Method_Cache;

   function Get_Translation_Object
     (Self   : Godot.TranslationServer.TranslationServer;
      Locale : Godot.GString) return Godot.Translation.Translation'Class is
      Result : aliased System.Address := System.Null_Address;
   begin
      Runtime.Call (Get_Translation_Object_Bind, "TranslationServer", "get_translation_object", 2065240175,
         Godot.Handle (Self), [Locale.Value.Native'Address], Result'Address);
      return Godot.Translation.Translation'Class (Runtime.Wrap (Result, Godot.Translation.Translation'Tag,
         Counted => True, Owned => True));
   end Get_Translation_Object;

   Get_Translations_Bind : Runtime.Method_Cache;

   function Get_Translations (Self : Godot.TranslationServer.TranslationServer) return Godot.GArray is
      Result : aliased Godot.GArray;
   begin
      Runtime.Call (Get_Translations_Bind, "TranslationServer", "get_translations", 3995934104, Godot.Handle (Self),
         Runtime.NO_ARGUMENTS, Result.Value.Native'Address);
      return Result;
   end Get_Translations;

   Find_Translations_Bind : Runtime.Method_Cache;

   function Find_Translations
     (Self   : Godot.TranslationServer.TranslationServer;
      Locale : Godot.GString;
      Exact  : Boolean) return Godot.GArray is
      Exact_Argument : aliased constant Interfaces.Unsigned_8 := Boolean'Pos (Exact);
      Result : aliased Godot.GArray;
   begin
      Runtime.Call (Find_Translations_Bind, "TranslationServer", "find_translations", 2109650934, Godot.Handle (Self),
         [Locale.Value.Native'Address, Exact_Argument'Address], Result.Value.Native'Address);
      return Result;
   end Find_Translations;

   Has_Translation_For_Locale_Bind : Runtime.Method_Cache;

   function Has_Translation_For_Locale
     (Self   : Godot.TranslationServer.TranslationServer;
      Locale : Godot.GString;
      Exact  : Boolean) return Boolean is
      Exact_Argument : aliased constant Interfaces.Unsigned_8 := Boolean'Pos (Exact);
      Result : aliased Interfaces.Unsigned_8 := 0;
   begin
      Runtime.Call (Has_Translation_For_Locale_Bind, "TranslationServer", "has_translation_for_locale", 2034713381,
         Godot.Handle (Self), [Locale.Value.Native'Address, Exact_Argument'Address], Result'Address);
      return Result /= 0;
   end Has_Translation_For_Locale;

   Has_Translation_Bind : Runtime.Method_Cache;

   function Has_Translation
     (Self              : Godot.TranslationServer.TranslationServer;
      Translation_Value : Godot.Translation.Translation'Class) return Boolean is
      Translation_Value_Argument : aliased constant System.Address := Godot.Handle (Translation_Value);
      Result : aliased Interfaces.Unsigned_8 := 0;
   begin
      Runtime.Call (Has_Translation_Bind, "TranslationServer", "has_translation", 2696976312, Godot.Handle (Self),
         [Translation_Value_Argument'Address], Result'Address);
      return Result /= 0;
   end Has_Translation;

   Has_Domain_Bind : Runtime.Method_Cache;

   function Has_Domain (Self : Godot.TranslationServer.TranslationServer; Domain : Godot.StringName) return Boolean is
      Result : aliased Interfaces.Unsigned_8 := 0;
   begin
      Runtime.Call (Has_Domain_Bind, "TranslationServer", "has_domain", 2619796661, Godot.Handle (Self),
         [Domain.Value.Native'Address], Result'Address);
      return Result /= 0;
   end Has_Domain;

   Get_Or_Add_Domain_Bind : Runtime.Method_Cache;

   function Get_Or_Add_Domain
     (Self   : Godot.TranslationServer.TranslationServer;
      Domain : Godot.StringName) return Godot.TranslationDomain.TranslationDomain'Class is
      Result : aliased System.Address := System.Null_Address;
   begin
      Runtime.Call (Get_Or_Add_Domain_Bind, "TranslationServer", "get_or_add_domain", 397200075, Godot.Handle (Self),
         [Domain.Value.Native'Address], Result'Address);
      return Godot.TranslationDomain.TranslationDomain'Class (Runtime.Wrap (Result,
         Godot.TranslationDomain.TranslationDomain'Tag, Counted => True, Owned => True));
   end Get_Or_Add_Domain;

   Remove_Domain_Bind : Runtime.Method_Cache;

   procedure Remove_Domain (Self : Godot.TranslationServer.TranslationServer; Domain : Godot.StringName) is
   begin
      Runtime.Call (Remove_Domain_Bind, "TranslationServer", "remove_domain", 3304788590, Godot.Handle (Self),
         [Domain.Value.Native'Address], System.Null_Address);
   end Remove_Domain;

   Clear_Bind : Runtime.Method_Cache;

   procedure Clear (Self : Godot.TranslationServer.TranslationServer) is
   begin
      Runtime.Call (Clear_Bind, "TranslationServer", "clear", 3218959716, Godot.Handle (Self), Runtime.NO_ARGUMENTS,
         System.Null_Address);
   end Clear;

   Get_Loaded_Locales_Bind : Runtime.Method_Cache;

   function Get_Loaded_Locales (Self : Godot.TranslationServer.TranslationServer) return Godot.PackedStringArray is
      Result : aliased Godot.PackedStringArray;
   begin
      Runtime.Call (Get_Loaded_Locales_Bind, "TranslationServer", "get_loaded_locales", 1139954409,
         Godot.Handle (Self), Runtime.NO_ARGUMENTS, Result.Value.Native'Address);
      return Result;
   end Get_Loaded_Locales;

   Format_Number_Bind : Runtime.Method_Cache;

   function Format_Number
     (Self   : Godot.TranslationServer.TranslationServer;
      Number : Godot.GString;
      Locale : Godot.GString) return Godot.GString is
      Result : aliased Godot.GString;
   begin
      Runtime.Call (Format_Number_Bind, "TranslationServer", "format_number", 315676799, Godot.Handle (Self),
         [Number.Value.Native'Address, Locale.Value.Native'Address], Result.Value.Native'Address);
      return Result;
   end Format_Number;

   Get_Percent_Sign_Bind : Runtime.Method_Cache;

   function Get_Percent_Sign
     (Self   : Godot.TranslationServer.TranslationServer;
      Locale : Godot.GString) return Godot.GString is
      Result : aliased Godot.GString;
   begin
      Runtime.Call (Get_Percent_Sign_Bind, "TranslationServer", "get_percent_sign", 3135753539, Godot.Handle (Self),
         [Locale.Value.Native'Address], Result.Value.Native'Address);
      return Result;
   end Get_Percent_Sign;

   Parse_Number_Bind : Runtime.Method_Cache;

   function Parse_Number
     (Self   : Godot.TranslationServer.TranslationServer;
      Number : Godot.GString;
      Locale : Godot.GString) return Godot.GString is
      Result : aliased Godot.GString;
   begin
      Runtime.Call (Parse_Number_Bind, "TranslationServer", "parse_number", 315676799, Godot.Handle (Self),
         [Number.Value.Native'Address, Locale.Value.Native'Address], Result.Value.Native'Address);
      return Result;
   end Parse_Number;

   Is_Pseudolocalization_Enabled_Bind : Runtime.Method_Cache;

   function Is_Pseudolocalization_Enabled (Self : Godot.TranslationServer.TranslationServer) return Boolean is
      Result : aliased Interfaces.Unsigned_8 := 0;
   begin
      Runtime.Call (Is_Pseudolocalization_Enabled_Bind, "TranslationServer", "is_pseudolocalization_enabled",
         36873697, Godot.Handle (Self), Runtime.NO_ARGUMENTS, Result'Address);
      return Result /= 0;
   end Is_Pseudolocalization_Enabled;

   Set_Pseudolocalization_Enabled_Bind : Runtime.Method_Cache;

   procedure Set_Pseudolocalization_Enabled (Self : Godot.TranslationServer.TranslationServer; Enabled : Boolean) is
      Enabled_Argument : aliased constant Interfaces.Unsigned_8 := Boolean'Pos (Enabled);
   begin
      Runtime.Call (Set_Pseudolocalization_Enabled_Bind, "TranslationServer", "set_pseudolocalization_enabled",
         2586408642, Godot.Handle (Self), [Enabled_Argument'Address], System.Null_Address);
   end Set_Pseudolocalization_Enabled;

   Reload_Pseudolocalization_Bind : Runtime.Method_Cache;

   procedure Reload_Pseudolocalization (Self : Godot.TranslationServer.TranslationServer) is
   begin
      Runtime.Call (Reload_Pseudolocalization_Bind, "TranslationServer", "reload_pseudolocalization", 3218959716,
         Godot.Handle (Self), Runtime.NO_ARGUMENTS, System.Null_Address);
   end Reload_Pseudolocalization;

   Pseudolocalize_Bind : Runtime.Method_Cache;

   function Pseudolocalize
     (Self    : Godot.TranslationServer.TranslationServer;
      Message : Godot.StringName) return Godot.StringName is
      Result : aliased Godot.StringName;
   begin
      Runtime.Call (Pseudolocalize_Bind, "TranslationServer", "pseudolocalize", 1965194235, Godot.Handle (Self),
         [Message.Value.Native'Address], Result.Value.Native'Address);
      return Result;
   end Pseudolocalize;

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
         Class := Registry.New_Class (Name, "TranslationServer", New_Instance'Unrestricted_Access,
           Free_Instance'Unrestricted_Access, Runs_In_Editor);
         Registry.Register (Class);
      end Register;

      function Get (Item : Godot.Wrapper'Class) return access Extended is
        (Conversions.To_Pointer (Registry.Instance_Of (Godot.Handle (Item), Class)));

   end Extension;

   procedure Register is
   begin
      Runtime.Register_Class ("TranslationServer", Godot.TranslationServer.TranslationServer'Tag, Make'Access);
   end Register;

begin
   Register;
end Godot.TranslationServer;
