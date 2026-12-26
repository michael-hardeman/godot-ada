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
        TranslationServer'Tag, Owned => False));
   end Singleton;

   function Create return TranslationServer'Class is
   begin
      return TranslationServer'Class (Runtime.Construct_Object ("TranslationServer", TranslationServer'Tag));
   end Create;

   Set_Locale_Bind : Runtime.Method_Cache;

   procedure Set_Locale (Self : Godot.TranslationServer.TranslationServer; Locale : Godot.GString) is
   begin
      Runtime.Call (Set_Locale_Bind, "TranslationServer", "set_locale", 83702148,
         Runtime.Not_Null (Godot.Handle (Self)), [Locale.Value.Native'Address], System.Null_Address);
   end Set_Locale;

   Get_Locale_Bind : Runtime.Method_Cache;

   function Get_Locale (Self : Godot.TranslationServer.TranslationServer) return Godot.GString is
      Result : aliased Godot.GString;
   begin
      Runtime.Call (Get_Locale_Bind, "TranslationServer", "get_locale", 201670096,
         Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, Result.Value.Native'Address);
      return Result;
   end Get_Locale;

   Get_Tool_Locale_Bind : Runtime.Method_Cache;

   function Get_Tool_Locale (Self : Godot.TranslationServer.TranslationServer) return Godot.GString is
      Result : aliased Godot.GString;
   begin
      Runtime.Call (Get_Tool_Locale_Bind, "TranslationServer", "get_tool_locale", 2841200299,
         Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, Result.Value.Native'Address);
      return Result;
   end Get_Tool_Locale;

   Compare_Locales_Bind : Runtime.Method_Cache;

   function Compare_Locales
     (Self     : Godot.TranslationServer.TranslationServer;
      Locale_A : Godot.GString;
      Locale_B : Godot.GString) return Integer is
      Result : aliased Interfaces.Integer_64 := 0;
   begin
      Runtime.Call (Compare_Locales_Bind, "TranslationServer", "compare_locales", 2878152881,
         Runtime.Not_Null (Godot.Handle (Self)), [Locale_A.Value.Native'Address, Locale_B.Value.Native'Address],
         Result'Address);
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
         Runtime.Not_Null (Godot.Handle (Self)), [Locale.Value.Native'Address, Add_Defaults_Argument'Address],
         Result.Value.Native'Address);
      return Result;
   end Standardize_Locale;

   Get_All_Languages_Bind : Runtime.Method_Cache;

   function Get_All_Languages (Self : Godot.TranslationServer.TranslationServer) return Godot.PackedStringArray is
      Result : aliased Godot.PackedStringArray;
   begin
      Runtime.Call (Get_All_Languages_Bind, "TranslationServer", "get_all_languages", 1139954409,
         Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, Result.Value.Native'Address);
      return Result;
   end Get_All_Languages;

   Get_Language_Name_Bind : Runtime.Method_Cache;

   function Get_Language_Name
     (Self     : Godot.TranslationServer.TranslationServer;
      Language : Godot.GString) return Godot.GString is
      Result : aliased Godot.GString;
   begin
      Runtime.Call (Get_Language_Name_Bind, "TranslationServer", "get_language_name", 3135753539,
         Runtime.Not_Null (Godot.Handle (Self)), [Language.Value.Native'Address], Result.Value.Native'Address);
      return Result;
   end Get_Language_Name;

   Get_All_Scripts_Bind : Runtime.Method_Cache;

   function Get_All_Scripts (Self : Godot.TranslationServer.TranslationServer) return Godot.PackedStringArray is
      Result : aliased Godot.PackedStringArray;
   begin
      Runtime.Call (Get_All_Scripts_Bind, "TranslationServer", "get_all_scripts", 1139954409,
         Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, Result.Value.Native'Address);
      return Result;
   end Get_All_Scripts;

   Get_Script_Name_Bind : Runtime.Method_Cache;

   function Get_Script_Name
     (Self   : Godot.TranslationServer.TranslationServer;
      Script : Godot.GString) return Godot.GString is
      Result : aliased Godot.GString;
   begin
      Runtime.Call (Get_Script_Name_Bind, "TranslationServer", "get_script_name", 3135753539,
         Runtime.Not_Null (Godot.Handle (Self)), [Script.Value.Native'Address], Result.Value.Native'Address);
      return Result;
   end Get_Script_Name;

   Get_All_Countries_Bind : Runtime.Method_Cache;

   function Get_All_Countries (Self : Godot.TranslationServer.TranslationServer) return Godot.PackedStringArray is
      Result : aliased Godot.PackedStringArray;
   begin
      Runtime.Call (Get_All_Countries_Bind, "TranslationServer", "get_all_countries", 1139954409,
         Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, Result.Value.Native'Address);
      return Result;
   end Get_All_Countries;

   Get_Country_Name_Bind : Runtime.Method_Cache;

   function Get_Country_Name
     (Self    : Godot.TranslationServer.TranslationServer;
      Country : Godot.GString) return Godot.GString is
      Result : aliased Godot.GString;
   begin
      Runtime.Call (Get_Country_Name_Bind, "TranslationServer", "get_country_name", 3135753539,
         Runtime.Not_Null (Godot.Handle (Self)), [Country.Value.Native'Address], Result.Value.Native'Address);
      return Result;
   end Get_Country_Name;

   Get_Locale_Name_Bind : Runtime.Method_Cache;

   function Get_Locale_Name
     (Self   : Godot.TranslationServer.TranslationServer;
      Locale : Godot.GString) return Godot.GString is
      Result : aliased Godot.GString;
   begin
      Runtime.Call (Get_Locale_Name_Bind, "TranslationServer", "get_locale_name", 3135753539,
         Runtime.Not_Null (Godot.Handle (Self)), [Locale.Value.Native'Address], Result.Value.Native'Address);
      return Result;
   end Get_Locale_Name;

   Get_Plural_Rules_Bind : Runtime.Method_Cache;

   function Get_Plural_Rules
     (Self   : Godot.TranslationServer.TranslationServer;
      Locale : Godot.GString) return Godot.GString is
      Result : aliased Godot.GString;
   begin
      Runtime.Call (Get_Plural_Rules_Bind, "TranslationServer", "get_plural_rules", 3135753539,
         Runtime.Not_Null (Godot.Handle (Self)), [Locale.Value.Native'Address], Result.Value.Native'Address);
      return Result;
   end Get_Plural_Rules;

   Translate_Bind : Runtime.Method_Cache;

   function Translate
     (Self    : Godot.TranslationServer.TranslationServer;
      Message : Godot.StringName;
      Context : Godot.StringName := "") return Godot.StringName is
      Result : aliased Godot.StringName;
   begin
      Runtime.Call (Translate_Bind, "TranslationServer", "translate", 1829228469,
         Runtime.Not_Null (Godot.Handle (Self)), [Message.Value.Native'Address, Context.Value.Native'Address],
         Result.Value.Native'Address);
      return Result;
   end Translate;

   Translate_Plural_Bind : Runtime.Method_Cache;

   function Translate_Plural
     (Self           : Godot.TranslationServer.TranslationServer;
      Message        : Godot.StringName;
      Plural_Message : Godot.StringName;
      N              : Integer;
      Context        : Godot.StringName := "") return Godot.StringName is
      N_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (N);
      Result : aliased Godot.StringName;
   begin
      Runtime.Call (Translate_Plural_Bind, "TranslationServer", "translate_plural", 229954002,
         Runtime.Not_Null (Godot.Handle (Self)), [Message.Value.Native'Address, Plural_Message.Value.Native'Address,
         N_Argument'Address, Context.Value.Native'Address], Result.Value.Native'Address);
      return Result;
   end Translate_Plural;

   Add_Translation_Bind : Runtime.Method_Cache;

   procedure Add_Translation
     (Self              : Godot.TranslationServer.TranslationServer;
      Translation_Value : Godot.Translation.Translation'Class) is
      Translation_Value_Argument : aliased constant System.Address := Godot.Handle (Translation_Value);
   begin
      Runtime.Call (Add_Translation_Bind, "TranslationServer", "add_translation", 1466479800,
         Runtime.Not_Null (Godot.Handle (Self)), [Translation_Value_Argument'Address], System.Null_Address);
   end Add_Translation;

   Remove_Translation_Bind : Runtime.Method_Cache;

   procedure Remove_Translation
     (Self              : Godot.TranslationServer.TranslationServer;
      Translation_Value : Godot.Translation.Translation'Class) is
      Translation_Value_Argument : aliased constant System.Address := Godot.Handle (Translation_Value);
   begin
      Runtime.Call (Remove_Translation_Bind, "TranslationServer", "remove_translation", 1466479800,
         Runtime.Not_Null (Godot.Handle (Self)), [Translation_Value_Argument'Address], System.Null_Address);
   end Remove_Translation;

   Get_Translation_Object_Bind : Runtime.Method_Cache;

   function Get_Translation_Object
     (Self   : Godot.TranslationServer.TranslationServer;
      Locale : Godot.GString) return Godot.Translation.Translation'Class is
      Result : aliased System.Address := System.Null_Address;
   begin
      Runtime.Call (Get_Translation_Object_Bind, "TranslationServer", "get_translation_object", 2065240175,
         Runtime.Not_Null (Godot.Handle (Self)), [Locale.Value.Native'Address], Result'Address);
      return Godot.Translation.Translation'Class (Runtime.Wrap (Result, Godot.Translation.Translation'Tag,
         Owned => True));
   end Get_Translation_Object;

   Get_Translations_Bind : Runtime.Method_Cache;

   function Get_Translations (Self : Godot.TranslationServer.TranslationServer) return Godot.GArray is
      Result : aliased Godot.GArray;
   begin
      Runtime.Call (Get_Translations_Bind, "TranslationServer", "get_translations", 3995934104,
         Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, Result.Value.Native'Address);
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
      Runtime.Call (Find_Translations_Bind, "TranslationServer", "find_translations", 2109650934,
         Runtime.Not_Null (Godot.Handle (Self)), [Locale.Value.Native'Address, Exact_Argument'Address],
         Result.Value.Native'Address);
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
         Runtime.Not_Null (Godot.Handle (Self)), [Locale.Value.Native'Address, Exact_Argument'Address], Result'Address);
      return Result /= 0;
   end Has_Translation_For_Locale;

   Has_Translation_Bind : Runtime.Method_Cache;

   function Has_Translation
     (Self              : Godot.TranslationServer.TranslationServer;
      Translation_Value : Godot.Translation.Translation'Class) return Boolean is
      Translation_Value_Argument : aliased constant System.Address := Godot.Handle (Translation_Value);
      Result : aliased Interfaces.Unsigned_8 := 0;
   begin
      Runtime.Call (Has_Translation_Bind, "TranslationServer", "has_translation", 2696976312,
         Runtime.Not_Null (Godot.Handle (Self)), [Translation_Value_Argument'Address], Result'Address);
      return Result /= 0;
   end Has_Translation;

   Has_Domain_Bind : Runtime.Method_Cache;

   function Has_Domain (Self : Godot.TranslationServer.TranslationServer; Domain : Godot.StringName) return Boolean is
      Result : aliased Interfaces.Unsigned_8 := 0;
   begin
      Runtime.Call (Has_Domain_Bind, "TranslationServer", "has_domain", 2619796661,
         Runtime.Not_Null (Godot.Handle (Self)), [Domain.Value.Native'Address], Result'Address);
      return Result /= 0;
   end Has_Domain;

   Get_Or_Add_Domain_Bind : Runtime.Method_Cache;

   function Get_Or_Add_Domain
     (Self   : Godot.TranslationServer.TranslationServer;
      Domain : Godot.StringName) return Godot.TranslationDomain.TranslationDomain'Class is
      Result : aliased System.Address := System.Null_Address;
   begin
      Runtime.Call (Get_Or_Add_Domain_Bind, "TranslationServer", "get_or_add_domain", 397200075,
         Runtime.Not_Null (Godot.Handle (Self)), [Domain.Value.Native'Address], Result'Address);
      return Godot.TranslationDomain.TranslationDomain'Class (Runtime.Wrap (Result,
         Godot.TranslationDomain.TranslationDomain'Tag, Owned => True));
   end Get_Or_Add_Domain;

   Remove_Domain_Bind : Runtime.Method_Cache;

   procedure Remove_Domain (Self : Godot.TranslationServer.TranslationServer; Domain : Godot.StringName) is
   begin
      Runtime.Call (Remove_Domain_Bind, "TranslationServer", "remove_domain", 3304788590,
         Runtime.Not_Null (Godot.Handle (Self)), [Domain.Value.Native'Address], System.Null_Address);
   end Remove_Domain;

   Clear_Bind : Runtime.Method_Cache;

   procedure Clear (Self : Godot.TranslationServer.TranslationServer) is
   begin
      Runtime.Call (Clear_Bind, "TranslationServer", "clear", 3218959716, Runtime.Not_Null (Godot.Handle (Self)),
         Runtime.NO_ARGUMENTS, System.Null_Address);
   end Clear;

   Get_Loaded_Locales_Bind : Runtime.Method_Cache;

   function Get_Loaded_Locales (Self : Godot.TranslationServer.TranslationServer) return Godot.PackedStringArray is
      Result : aliased Godot.PackedStringArray;
   begin
      Runtime.Call (Get_Loaded_Locales_Bind, "TranslationServer", "get_loaded_locales", 1139954409,
         Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, Result.Value.Native'Address);
      return Result;
   end Get_Loaded_Locales;

   Format_Number_Bind : Runtime.Method_Cache;

   function Format_Number
     (Self   : Godot.TranslationServer.TranslationServer;
      Number : Godot.GString;
      Locale : Godot.GString) return Godot.GString is
      Result : aliased Godot.GString;
   begin
      Runtime.Call (Format_Number_Bind, "TranslationServer", "format_number", 315676799,
         Runtime.Not_Null (Godot.Handle (Self)), [Number.Value.Native'Address, Locale.Value.Native'Address],
         Result.Value.Native'Address);
      return Result;
   end Format_Number;

   Get_Percent_Sign_Bind : Runtime.Method_Cache;

   function Get_Percent_Sign
     (Self   : Godot.TranslationServer.TranslationServer;
      Locale : Godot.GString) return Godot.GString is
      Result : aliased Godot.GString;
   begin
      Runtime.Call (Get_Percent_Sign_Bind, "TranslationServer", "get_percent_sign", 3135753539,
         Runtime.Not_Null (Godot.Handle (Self)), [Locale.Value.Native'Address], Result.Value.Native'Address);
      return Result;
   end Get_Percent_Sign;

   Parse_Number_Bind : Runtime.Method_Cache;

   function Parse_Number
     (Self   : Godot.TranslationServer.TranslationServer;
      Number : Godot.GString;
      Locale : Godot.GString) return Godot.GString is
      Result : aliased Godot.GString;
   begin
      Runtime.Call (Parse_Number_Bind, "TranslationServer", "parse_number", 315676799,
         Runtime.Not_Null (Godot.Handle (Self)), [Number.Value.Native'Address, Locale.Value.Native'Address],
         Result.Value.Native'Address);
      return Result;
   end Parse_Number;

   Is_Pseudolocalization_Enabled_Bind : Runtime.Method_Cache;

   function Is_Pseudolocalization_Enabled (Self : Godot.TranslationServer.TranslationServer) return Boolean is
      Result : aliased Interfaces.Unsigned_8 := 0;
   begin
      Runtime.Call (Is_Pseudolocalization_Enabled_Bind, "TranslationServer", "is_pseudolocalization_enabled",
         36873697, Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, Result'Address);
      return Result /= 0;
   end Is_Pseudolocalization_Enabled;

   Set_Pseudolocalization_Enabled_Bind : Runtime.Method_Cache;

   procedure Set_Pseudolocalization_Enabled (Self : Godot.TranslationServer.TranslationServer; Enabled : Boolean) is
      Enabled_Argument : aliased constant Interfaces.Unsigned_8 := Boolean'Pos (Enabled);
   begin
      Runtime.Call (Set_Pseudolocalization_Enabled_Bind, "TranslationServer", "set_pseudolocalization_enabled",
         2586408642, Runtime.Not_Null (Godot.Handle (Self)), [Enabled_Argument'Address], System.Null_Address);
   end Set_Pseudolocalization_Enabled;

   Reload_Pseudolocalization_Bind : Runtime.Method_Cache;

   procedure Reload_Pseudolocalization (Self : Godot.TranslationServer.TranslationServer) is
   begin
      Runtime.Call (Reload_Pseudolocalization_Bind, "TranslationServer", "reload_pseudolocalization", 3218959716,
         Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, System.Null_Address);
   end Reload_Pseudolocalization;

   Pseudolocalize_Bind : Runtime.Method_Cache;

   function Pseudolocalize
     (Self    : Godot.TranslationServer.TranslationServer;
      Message : Godot.StringName) return Godot.StringName is
      Result : aliased Godot.StringName;
   begin
      Runtime.Call (Pseudolocalize_Bind, "TranslationServer", "pseudolocalize", 1965194235,
         Runtime.Not_Null (Godot.Handle (Self)), [Message.Value.Native'Address], Result.Value.Native'Address);
      return Result;
   end Pseudolocalize;

   procedure Set_Locale (Locale : Godot.GString) is
   begin
      Set_Locale (Singleton, Locale => Locale);
   end Set_Locale;

   function Get_Locale return Godot.GString is
   begin
      return Get_Locale (Singleton);
   end Get_Locale;

   function Get_Tool_Locale return Godot.GString is
   begin
      return Get_Tool_Locale (Singleton);
   end Get_Tool_Locale;

   function Compare_Locales (Locale_A : Godot.GString; Locale_B : Godot.GString) return Integer is
   begin
      return Compare_Locales (Singleton, Locale_A => Locale_A, Locale_B => Locale_B);
   end Compare_Locales;

   function Standardize_Locale (Locale : Godot.GString; Add_Defaults : Boolean := False) return Godot.GString is
   begin
      return Standardize_Locale (Singleton, Locale => Locale, Add_Defaults => Add_Defaults);
   end Standardize_Locale;

   function Get_All_Languages return Godot.PackedStringArray is
   begin
      return Get_All_Languages (Singleton);
   end Get_All_Languages;

   function Get_Language_Name (Language : Godot.GString) return Godot.GString is
   begin
      return Get_Language_Name (Singleton, Language => Language);
   end Get_Language_Name;

   function Get_All_Scripts return Godot.PackedStringArray is
   begin
      return Get_All_Scripts (Singleton);
   end Get_All_Scripts;

   function Get_Script_Name (Script : Godot.GString) return Godot.GString is
   begin
      return Get_Script_Name (Singleton, Script => Script);
   end Get_Script_Name;

   function Get_All_Countries return Godot.PackedStringArray is
   begin
      return Get_All_Countries (Singleton);
   end Get_All_Countries;

   function Get_Country_Name (Country : Godot.GString) return Godot.GString is
   begin
      return Get_Country_Name (Singleton, Country => Country);
   end Get_Country_Name;

   function Get_Locale_Name (Locale : Godot.GString) return Godot.GString is
   begin
      return Get_Locale_Name (Singleton, Locale => Locale);
   end Get_Locale_Name;

   function Get_Plural_Rules (Locale : Godot.GString) return Godot.GString is
   begin
      return Get_Plural_Rules (Singleton, Locale => Locale);
   end Get_Plural_Rules;

   function Translate (Message : Godot.StringName; Context : Godot.StringName := "") return Godot.StringName is
   begin
      return Translate (Singleton, Message => Message, Context => Context);
   end Translate;

   function Translate_Plural
     (Message        : Godot.StringName;
      Plural_Message : Godot.StringName;
      N              : Integer;
      Context        : Godot.StringName := "") return Godot.StringName is
   begin
      return Translate_Plural (Singleton, Message => Message, Plural_Message => Plural_Message, N => N,
        Context => Context);
   end Translate_Plural;

   procedure Add_Translation (Translation_Value : Godot.Translation.Translation'Class) is
   begin
      Add_Translation (Singleton, Translation_Value => Translation_Value);
   end Add_Translation;

   procedure Remove_Translation (Translation_Value : Godot.Translation.Translation'Class) is
   begin
      Remove_Translation (Singleton, Translation_Value => Translation_Value);
   end Remove_Translation;

   function Get_Translation_Object (Locale : Godot.GString) return Godot.Translation.Translation'Class is
   begin
      return Get_Translation_Object (Singleton, Locale => Locale);
   end Get_Translation_Object;

   function Get_Translations return Godot.GArray is
   begin
      return Get_Translations (Singleton);
   end Get_Translations;

   function Find_Translations (Locale : Godot.GString; Exact : Boolean) return Godot.GArray is
   begin
      return Find_Translations (Singleton, Locale => Locale, Exact => Exact);
   end Find_Translations;

   function Has_Translation_For_Locale (Locale : Godot.GString; Exact : Boolean) return Boolean is
   begin
      return Has_Translation_For_Locale (Singleton, Locale => Locale, Exact => Exact);
   end Has_Translation_For_Locale;

   function Has_Translation (Translation_Value : Godot.Translation.Translation'Class) return Boolean is
   begin
      return Has_Translation (Singleton, Translation_Value => Translation_Value);
   end Has_Translation;

   function Has_Domain (Domain : Godot.StringName) return Boolean is
   begin
      return Has_Domain (Singleton, Domain => Domain);
   end Has_Domain;

   function Get_Or_Add_Domain (Domain : Godot.StringName) return Godot.TranslationDomain.TranslationDomain'Class is
   begin
      return Get_Or_Add_Domain (Singleton, Domain => Domain);
   end Get_Or_Add_Domain;

   procedure Remove_Domain (Domain : Godot.StringName) is
   begin
      Remove_Domain (Singleton, Domain => Domain);
   end Remove_Domain;

   procedure Clear is
   begin
      Clear (Singleton);
   end Clear;

   function Get_Loaded_Locales return Godot.PackedStringArray is
   begin
      return Get_Loaded_Locales (Singleton);
   end Get_Loaded_Locales;

   function Format_Number (Number : Godot.GString; Locale : Godot.GString) return Godot.GString is
   begin
      return Format_Number (Singleton, Number => Number, Locale => Locale);
   end Format_Number;

   function Get_Percent_Sign (Locale : Godot.GString) return Godot.GString is
   begin
      return Get_Percent_Sign (Singleton, Locale => Locale);
   end Get_Percent_Sign;

   function Parse_Number (Number : Godot.GString; Locale : Godot.GString) return Godot.GString is
   begin
      return Parse_Number (Singleton, Number => Number, Locale => Locale);
   end Parse_Number;

   function Is_Pseudolocalization_Enabled return Boolean is
   begin
      return Is_Pseudolocalization_Enabled (Singleton);
   end Is_Pseudolocalization_Enabled;

   procedure Set_Pseudolocalization_Enabled (Enabled : Boolean) is
   begin
      Set_Pseudolocalization_Enabled (Singleton, Enabled => Enabled);
   end Set_Pseudolocalization_Enabled;

   procedure Reload_Pseudolocalization is
   begin
      Reload_Pseudolocalization (Singleton);
   end Reload_Pseudolocalization;

   function Pseudolocalize (Message : Godot.StringName) return Godot.StringName is
   begin
      return Pseudolocalize (Singleton, Message => Message);
   end Pseudolocalize;

   package body Extension is

      package Conversions is new System.Address_To_Access_Conversions (Extended);
      procedure Deallocate is new Ada.Unchecked_Deallocation (Extended, Conversions.Object_Pointer);

      Class : Registry.Class_Access;

      --  The typed generics' registrations, run by Register; or at once, for one instantiated after it.
      type Registration is access procedure;
      type Queued;
      type Queued_Access is access Queued;
      type Queued is record
         Run  : Registration;
         Next : Queued_Access;
      end record;
      First_Queued, Last_Queued : Queued_Access;

      procedure Enqueue (Run : Registration) is
         Item : constant Queued_Access := new Queued'(Run => Run, Next => null);
      begin
         if Last_Queued = null then
            First_Queued := Item;
         else
            Last_Queued.Next := Item;
         end if;
         Last_Queued := Item;
         if Registry."/=" (Class, null) then
            Run.all;
         end if;
      end Enqueue;

      procedure Run_Queued is
         Item : Queued_Access := First_Queued;
      begin
         while Item /= null loop
            Item.Run.all;
            Item := Item.Next;
         end loop;
      end Run_Queued;

      function New_Instance (Object : System.Address) return System.Address is
         Instance : constant Conversions.Object_Pointer := new Extended;
      begin
         Godot.Wrapper (Instance.all).Handle := Object;
         return Conversions.To_Address (Instance);
      end New_Instance;

      pragma Warnings (Off, "*is not modified, could be declared constant");
      Notification_Callback : access procedure (Self : in out Extended; What : Integer) := Notification;
      pragma Warnings (On, "*is not modified, could be declared constant");

      procedure Notify (Instance : System.Address; What : Integer) is
      begin
         Notification_Callback (Conversions.To_Pointer (Instance).all, What);
      end Notify;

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
         if Notification /= null then
            Registry.Set_Notification (Class, Notify'Unrestricted_Access);
         end if;
         Registry.Register (Class);
         Run_Queued;
      end Register;

      procedure Add_Signal
        (Signal    : Standard.String;
         Arguments : Godot.Signals.Argument_List := Godot.Signals.NO_ARGUMENTS) is
      begin
         Registry.Add_Signal (Class, Signal, Arguments);
      end Add_Signal;

      type Method_Handler is new Godot.Callables.Handler with record
         Object : System.Address;
         Run    : Method;
      end record;

      overriding procedure Call
        (Self : in out Method_Handler; Arguments : Godot.Variant_Array; Result : in out Godot.Variant);

      overriding procedure Call
        (Self : in out Method_Handler; Arguments : Godot.Variant_Array; Result : in out Godot.Variant)
      is
         pragma Unreferenced (Result);
         Instance : constant System.Address := Registry.Instance_Of (Self.Object, Class);
      begin
         if System."=" (Instance, System.Null_Address) then
            raise Godot.Godot_Error with Name & ": the object of this Callable is gone";
         end if;
         Self.Run (Conversions.To_Pointer (Instance).all, Arguments);
      end Call;

      type Procedure_Binding is new Registry.Method_Binding with record
         Call : Method;
      end record;

      overriding procedure Invoke
        (Self      : Procedure_Binding;
         Instance  : System.Address;
         Arguments : Godot.Variant_Array;
         Result    : in out Godot.Variant);

      overriding procedure Invoke
        (Self      : Procedure_Binding;
         Instance  : System.Address;
         Arguments : Godot.Variant_Array;
         Result    : in out Godot.Variant)
      is
         pragma Unreferenced (Result);
      begin
         Self.Call (Conversions.To_Pointer (Instance).all, Arguments);
      end Invoke;

      type Function_Binding is new Registry.Method_Binding with record
         Call : Function_Method;
      end record;

      overriding procedure Invoke
        (Self      : Function_Binding;
         Instance  : System.Address;
         Arguments : Godot.Variant_Array;
         Result    : in out Godot.Variant);

      overriding procedure Invoke
        (Self      : Function_Binding;
         Instance  : System.Address;
         Arguments : Godot.Variant_Array;
         Result    : in out Godot.Variant) is
      begin
         Self.Call (Conversions.To_Pointer (Instance).all, Arguments, Result);
      end Invoke;

      type Getter_Binding is new Registry.Method_Binding with record
         Get : Getter;
      end record;

      overriding procedure Invoke
        (Self      : Getter_Binding;
         Instance  : System.Address;
         Arguments : Godot.Variant_Array;
         Result    : in out Godot.Variant);

      overriding procedure Invoke
        (Self      : Getter_Binding;
         Instance  : System.Address;
         Arguments : Godot.Variant_Array;
         Result    : in out Godot.Variant)
      is
         pragma Unreferenced (Arguments);
      begin
         Result := Self.Get (Conversions.To_Pointer (Instance).all);
      end Invoke;

      type Setter_Binding is new Registry.Method_Binding with record
         Set : Setter;
      end record;

      overriding procedure Invoke
        (Self      : Setter_Binding;
         Instance  : System.Address;
         Arguments : Godot.Variant_Array;
         Result    : in out Godot.Variant);

      overriding procedure Invoke
        (Self      : Setter_Binding;
         Instance  : System.Address;
         Arguments : Godot.Variant_Array;
         Result    : in out Godot.Variant)
      is
         pragma Unreferenced (Result);
      begin
         Self.Set (Conversions.To_Pointer (Instance).all, Arguments (Arguments'First));
      end Invoke;

      procedure Add_Method
        (Method_Name : Standard.String;
         Call        : not null Method;
         Arguments   : Godot.Signals.Argument_List := Godot.Signals.NO_ARGUMENTS;
         Defaults    : Godot.Variant_Array := Godot.NO_VARIANTS) is
      begin
         Registry.Add_Method
           (Class, Method_Name, new Procedure_Binding'(Call => Call), Arguments, Returns => False,
            Result => Godot.TYPE_NIL, Defaults => Defaults);
      end Add_Method;

      procedure Add_Method
        (Method_Name : Standard.String;
         Call        : not null Function_Method;
         Arguments   : Godot.Signals.Argument_List := Godot.Signals.NO_ARGUMENTS;
         Result      : Godot.Variant_Type := Godot.TYPE_NIL;
         Defaults    : Godot.Variant_Array := Godot.NO_VARIANTS) is
      begin
         Registry.Add_Method
           (Class, Method_Name, new Function_Binding'(Call => Call), Arguments, Returns => True,
            Result => Result, Defaults => Defaults);
      end Add_Method;

      procedure Add_Static_Method
        (Method_Name : Standard.String;
         Call        : not null Godot.Callables.Procedure_Access;
         Arguments   : Godot.Signals.Argument_List := Godot.Signals.NO_ARGUMENTS;
         Defaults    : Godot.Variant_Array := Godot.NO_VARIANTS) is
      begin
         Registry.Add_Static_Method (Class, Method_Name, Call, Arguments, Defaults);
      end Add_Static_Method;

      procedure Add_Static_Method
        (Method_Name : Standard.String;
         Call        : not null Godot.Callables.Function_Access;
         Arguments   : Godot.Signals.Argument_List := Godot.Signals.NO_ARGUMENTS;
         Result      : Godot.Variant_Type := Godot.TYPE_NIL;
         Defaults    : Godot.Variant_Array := Godot.NO_VARIANTS) is
      begin
         Registry.Add_Static_Method (Class, Method_Name, Call, Arguments, Result, Defaults);
      end Add_Static_Method;

      procedure Add_Property
        (Property    : Standard.String;
         Kind        : Godot.Variant_Type;
         Get         : not null Getter;
         Set         : Setter := null;
         Hint        : Godot.Global_Scope.PropertyHint := Godot.Global_Scope.PROPERTY_HINT_NONE;
         Hint_String : Standard.String := "";
         Usage       : Godot.Global_Scope.PropertyUsageFlags := Godot.Global_Scope.PROPERTY_USAGE_DEFAULT) is
      begin
         Registry.Add_Method
           (Class, "get_" & Property, new Getter_Binding'(Get => Get), Godot.Signals.NO_ARGUMENTS,
            Returns => True, Result => Kind);
         if Set /= null then
            Registry.Add_Method
              (Class, "set_" & Property, new Setter_Binding'(Set => Set), [("value", Kind)],
               Returns => False, Result => Godot.TYPE_NIL);
         end if;
         Registry.Add_Property
           (Class, Property, Kind, Interfaces.Unsigned_32 (Godot.Global_Scope.PropertyHint'Enum_Rep (Hint)),
            Hint_String, Interfaces.Unsigned_32 (Usage), (if Set = null then "" else "set_" & Property),
            "get_" & Property);
      end Add_Property;

      function To_Callable (Self : Extended; Call : not null Method) return Godot.Callable is
        (Godot.Callables.To_Callable
           (Method_Handler'(Object => Godot.Handle (Self), Run => Call), Target => Self));

      function Get (Item : Godot.Wrapper'Class) return access Extended is
        (Conversions.To_Pointer (Registry.Instance_Of (Godot.Handle (Item), Class)));

      package body Property is

         type Pointer_1 is access all Value;

         function Get_Thunk (Self : Extended) return Godot.Variant is (To_Variant (Get (Self)));

         procedure Set_Thunk (Self : in out Extended; Item : Godot.Variant) is
         begin
            Set (Self, From_Variant (Item));
         end Set_Thunk;

         procedure Add_To_Class is
         begin
            Add_Property
              (Property_Name, Kind_Of (Pointer_1'(null)), Get_Thunk'Unrestricted_Access,
               Set_Thunk'Unrestricted_Access, Hint, Hint_String, Usage);
         end Add_To_Class;

      begin
         Enqueue (Add_To_Class'Unrestricted_Access);
      end Property;

      package body Read_Only_Property is

         type Pointer_1 is access all Value;

         function Get_Thunk (Self : Extended) return Godot.Variant is (To_Variant (Get (Self)));

         procedure Add_To_Class is
         begin
            Add_Property
              (Property_Name, Kind_Of (Pointer_1'(null)), Get_Thunk'Unrestricted_Access,
               null, Hint, Hint_String, Usage);
         end Add_To_Class;

      begin
         Enqueue (Add_To_Class'Unrestricted_Access);
      end Read_Only_Property;

      package body Function_0 is

         type Pointer_0 is access all Result_Type;

         procedure Thunk
           (Self : in out Extended; Arguments : Godot.Variant_Array; Value : in out Godot.Variant) is
            pragma Unreferenced (Arguments);
         begin
            Value := To_Variant (Result_Type'(Call (Self)));
         end Thunk;

         procedure Add_To_Class is
         begin
            Add_Method (Method_Name, Thunk'Unrestricted_Access, Godot.Signals.NO_ARGUMENTS,
              Result => Kind_Of (Pointer_0'(null)));
         end Add_To_Class;

      begin
         Enqueue (Add_To_Class'Unrestricted_Access);
      end Function_0;

      package body Function_1 is

         type Pointer_1 is access all Argument_1;
         type Pointer_0 is access all Result_Type;

         procedure Thunk
           (Self : in out Extended; Arguments : Godot.Variant_Array; Value : in out Godot.Variant) is
         begin
            Value := To_Variant (Result_Type'(Call (Self, From_Variant (Arguments (Arguments'First + 0)))));
         end Thunk;

         procedure Add_To_Class is
         begin
            Add_Method (Method_Name, Thunk'Unrestricted_Access, [(+Name_1, Kind_Of (Pointer_1'(null)))],
              Result => Kind_Of (Pointer_0'(null)));
         end Add_To_Class;

      begin
         Enqueue (Add_To_Class'Unrestricted_Access);
      end Function_1;

      package body Function_2 is

         type Pointer_1 is access all Argument_1;
         type Pointer_2 is access all Argument_2;
         type Pointer_0 is access all Result_Type;

         procedure Thunk
           (Self : in out Extended; Arguments : Godot.Variant_Array; Value : in out Godot.Variant) is
         begin
            Value := To_Variant (Result_Type'(Call (Self, From_Variant (Arguments (Arguments'First + 0)),
              From_Variant (Arguments (Arguments'First + 1)))));
         end Thunk;

         procedure Add_To_Class is
         begin
            Add_Method (Method_Name, Thunk'Unrestricted_Access, [(+Name_1, Kind_Of (Pointer_1'(null))), (+Name_2,
              Kind_Of (Pointer_2'(null)))], Result => Kind_Of (Pointer_0'(null)));
         end Add_To_Class;

      begin
         Enqueue (Add_To_Class'Unrestricted_Access);
      end Function_2;

      package body Function_3 is

         type Pointer_1 is access all Argument_1;
         type Pointer_2 is access all Argument_2;
         type Pointer_3 is access all Argument_3;
         type Pointer_0 is access all Result_Type;

         procedure Thunk
           (Self : in out Extended; Arguments : Godot.Variant_Array; Value : in out Godot.Variant) is
         begin
            Value := To_Variant (Result_Type'(Call (Self, From_Variant (Arguments (Arguments'First + 0)),
              From_Variant (Arguments (Arguments'First + 1)), From_Variant (Arguments (Arguments'First + 2)))));
         end Thunk;

         procedure Add_To_Class is
         begin
            Add_Method (Method_Name, Thunk'Unrestricted_Access, [(+Name_1, Kind_Of (Pointer_1'(null))), (+Name_2,
              Kind_Of (Pointer_2'(null))), (+Name_3, Kind_Of (Pointer_3'(null)))],
              Result => Kind_Of (Pointer_0'(null)));
         end Add_To_Class;

      begin
         Enqueue (Add_To_Class'Unrestricted_Access);
      end Function_3;

      package body Function_4 is

         type Pointer_1 is access all Argument_1;
         type Pointer_2 is access all Argument_2;
         type Pointer_3 is access all Argument_3;
         type Pointer_4 is access all Argument_4;
         type Pointer_0 is access all Result_Type;

         procedure Thunk
           (Self : in out Extended; Arguments : Godot.Variant_Array; Value : in out Godot.Variant) is
         begin
            Value := To_Variant (Result_Type'(Call (Self, From_Variant (Arguments (Arguments'First + 0)),
              From_Variant (Arguments (Arguments'First + 1)), From_Variant (Arguments (Arguments'First + 2)),
              From_Variant (Arguments (Arguments'First + 3)))));
         end Thunk;

         procedure Add_To_Class is
         begin
            Add_Method (Method_Name, Thunk'Unrestricted_Access, [(+Name_1, Kind_Of (Pointer_1'(null))), (+Name_2,
              Kind_Of (Pointer_2'(null))), (+Name_3, Kind_Of (Pointer_3'(null))), (+Name_4,
              Kind_Of (Pointer_4'(null)))], Result => Kind_Of (Pointer_0'(null)));
         end Add_To_Class;

      begin
         Enqueue (Add_To_Class'Unrestricted_Access);
      end Function_4;

      package body Procedure_0 is

         procedure Thunk (Self : in out Extended; Arguments : Godot.Variant_Array) is
            pragma Unreferenced (Arguments);
         begin
            Call (Self);
         end Thunk;

         procedure Add_To_Class is
         begin
            Add_Method (Method_Name, Thunk'Unrestricted_Access, Godot.Signals.NO_ARGUMENTS);
         end Add_To_Class;

      begin
         Enqueue (Add_To_Class'Unrestricted_Access);
      end Procedure_0;

      package body Procedure_1 is

         type Pointer_1 is access all Argument_1;

         procedure Thunk (Self : in out Extended; Arguments : Godot.Variant_Array) is
         begin
            Call (Self, From_Variant (Arguments (Arguments'First + 0)));
         end Thunk;

         procedure Add_To_Class is
         begin
            Add_Method (Method_Name, Thunk'Unrestricted_Access, [(+Name_1, Kind_Of (Pointer_1'(null)))]);
         end Add_To_Class;

      begin
         Enqueue (Add_To_Class'Unrestricted_Access);
      end Procedure_1;

      package body Procedure_2 is

         type Pointer_1 is access all Argument_1;
         type Pointer_2 is access all Argument_2;

         procedure Thunk (Self : in out Extended; Arguments : Godot.Variant_Array) is
         begin
            Call (Self, From_Variant (Arguments (Arguments'First + 0)), From_Variant (Arguments (Arguments'First + 1)));
         end Thunk;

         procedure Add_To_Class is
         begin
            Add_Method (Method_Name, Thunk'Unrestricted_Access, [(+Name_1, Kind_Of (Pointer_1'(null))), (+Name_2,
              Kind_Of (Pointer_2'(null)))]);
         end Add_To_Class;

      begin
         Enqueue (Add_To_Class'Unrestricted_Access);
      end Procedure_2;

      package body Procedure_3 is

         type Pointer_1 is access all Argument_1;
         type Pointer_2 is access all Argument_2;
         type Pointer_3 is access all Argument_3;

         procedure Thunk (Self : in out Extended; Arguments : Godot.Variant_Array) is
         begin
            Call (Self, From_Variant (Arguments (Arguments'First + 0)), From_Variant (Arguments (Arguments'First + 1)),
              From_Variant (Arguments (Arguments'First + 2)));
         end Thunk;

         procedure Add_To_Class is
         begin
            Add_Method (Method_Name, Thunk'Unrestricted_Access, [(+Name_1, Kind_Of (Pointer_1'(null))), (+Name_2,
              Kind_Of (Pointer_2'(null))), (+Name_3, Kind_Of (Pointer_3'(null)))]);
         end Add_To_Class;

      begin
         Enqueue (Add_To_Class'Unrestricted_Access);
      end Procedure_3;

      package body Procedure_4 is

         type Pointer_1 is access all Argument_1;
         type Pointer_2 is access all Argument_2;
         type Pointer_3 is access all Argument_3;
         type Pointer_4 is access all Argument_4;

         procedure Thunk (Self : in out Extended; Arguments : Godot.Variant_Array) is
         begin
            Call (Self, From_Variant (Arguments (Arguments'First + 0)), From_Variant (Arguments (Arguments'First + 1)),
              From_Variant (Arguments (Arguments'First + 2)), From_Variant (Arguments (Arguments'First + 3)));
         end Thunk;

         procedure Add_To_Class is
         begin
            Add_Method (Method_Name, Thunk'Unrestricted_Access, [(+Name_1, Kind_Of (Pointer_1'(null))), (+Name_2,
              Kind_Of (Pointer_2'(null))), (+Name_3, Kind_Of (Pointer_3'(null))), (+Name_4,
              Kind_Of (Pointer_4'(null)))]);
         end Add_To_Class;

      begin
         Enqueue (Add_To_Class'Unrestricted_Access);
      end Procedure_4;

      package body Signal_0 is

         procedure Emit (Self : Extended) is
         begin
            Self.Emit_Signal (Godot.StringName'(Godot."+" (Signal_Name)));
         end Emit;

         procedure Add_To_Class is
         begin
            Add_Signal (Signal_Name, Godot.Signals.NO_ARGUMENTS);
         end Add_To_Class;

      begin
         Enqueue (Add_To_Class'Unrestricted_Access);
      end Signal_0;

      package body Signal_1 is

         type Pointer_1 is access all Argument_1;

         procedure Emit (Self : Extended; Item_1 : Argument_1) is
         begin
            Self.Emit_Signal (Godot.StringName'(Godot."+" (Signal_Name)), [To_Variant (Item_1)]);
         end Emit;

         procedure Add_To_Class is
         begin
            Add_Signal (Signal_Name, [(+Name_1, Kind_Of (Pointer_1'(null)))]);
         end Add_To_Class;

      begin
         Enqueue (Add_To_Class'Unrestricted_Access);
      end Signal_1;

      package body Signal_2 is

         type Pointer_1 is access all Argument_1;
         type Pointer_2 is access all Argument_2;

         procedure Emit (Self : Extended; Item_1 : Argument_1; Item_2 : Argument_2) is
         begin
            Self.Emit_Signal (Godot.StringName'(Godot."+" (Signal_Name)), [To_Variant (Item_1), To_Variant (Item_2)]);
         end Emit;

         procedure Add_To_Class is
         begin
            Add_Signal (Signal_Name, [(+Name_1, Kind_Of (Pointer_1'(null))), (+Name_2, Kind_Of (Pointer_2'(null)))]);
         end Add_To_Class;

      begin
         Enqueue (Add_To_Class'Unrestricted_Access);
      end Signal_2;

      package body Signal_3 is

         type Pointer_1 is access all Argument_1;
         type Pointer_2 is access all Argument_2;
         type Pointer_3 is access all Argument_3;

         procedure Emit (Self : Extended; Item_1 : Argument_1; Item_2 : Argument_2; Item_3 : Argument_3) is
         begin
            Self.Emit_Signal (Godot.StringName'(Godot."+" (Signal_Name)), [To_Variant (Item_1), To_Variant (Item_2),
              To_Variant (Item_3)]);
         end Emit;

         procedure Add_To_Class is
         begin
            Add_Signal (Signal_Name, [(+Name_1, Kind_Of (Pointer_1'(null))), (+Name_2, Kind_Of (Pointer_2'(null))),
              (+Name_3, Kind_Of (Pointer_3'(null)))]);
         end Add_To_Class;

      begin
         Enqueue (Add_To_Class'Unrestricted_Access);
      end Signal_3;

      package body Signal_4 is

         type Pointer_1 is access all Argument_1;
         type Pointer_2 is access all Argument_2;
         type Pointer_3 is access all Argument_3;
         type Pointer_4 is access all Argument_4;

         procedure Emit
           (Self : Extended; Item_1 : Argument_1; Item_2 : Argument_2; Item_3 : Argument_3; Item_4 : Argument_4) is
         begin
            Self.Emit_Signal (Godot.StringName'(Godot."+" (Signal_Name)), [To_Variant (Item_1), To_Variant (Item_2),
              To_Variant (Item_3), To_Variant (Item_4)]);
         end Emit;

         procedure Add_To_Class is
         begin
            Add_Signal (Signal_Name, [(+Name_1, Kind_Of (Pointer_1'(null))), (+Name_2, Kind_Of (Pointer_2'(null))),
              (+Name_3, Kind_Of (Pointer_3'(null))), (+Name_4, Kind_Of (Pointer_4'(null)))]);
         end Add_To_Class;

      begin
         Enqueue (Add_To_Class'Unrestricted_Access);
      end Signal_4;

   end Extension;

   procedure Register is
   begin
      Runtime.Register_Class ("TranslationServer", Godot.TranslationServer.TranslationServer'Tag, Make'Access,
        Counted => False);
   end Register;

begin
   Register;
end Godot.TranslationServer;
