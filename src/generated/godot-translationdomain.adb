--  GENERATED from extension_api.json by tools/generate.py. DO NOT EDIT.
--  Regenerate with: make generate

with Godot.Runtime;
with Godot.Translation;
with Interfaces;
with System;
with Ada.Unchecked_Deallocation;
with System.Address_To_Access_Conversions;
with Godot.Registry;

package body Godot.TranslationDomain is

   pragma Warnings (Off, "use clause for type*");
   use type Interfaces.Integer_64;
   use type Interfaces.Unsigned_8;
   pragma Warnings (On, "use clause for type*");

   function Make (Handle : System.Address; Counted : Boolean) return Godot.Wrapper'Class is
   begin
      return Result : Godot.TranslationDomain.TranslationDomain do
         Godot.Wrapper (Result).Handle := Handle;
         Godot.Wrapper (Result).Counted := Counted;
      end return;
   end Make;

   function Create return TranslationDomain'Class is
   begin
      return TranslationDomain'Class (Runtime.Construct_Object ("TranslationDomain", TranslationDomain'Tag,
        Counted => True));
   end Create;

   Get_Translation_Object_Bind : Runtime.Method_Cache;

   function Get_Translation_Object
     (Self   : Godot.TranslationDomain.TranslationDomain;
      Locale : Godot.GString) return Godot.Translation.Translation'Class is
      Result : aliased System.Address := System.Null_Address;
   begin
      Runtime.Call (Get_Translation_Object_Bind, "TranslationDomain", "get_translation_object", 606768082,
         Godot.Handle (Self), [Locale.Value.Native'Address], Result'Address);
      return Godot.Translation.Translation'Class (Runtime.Wrap (Result, Godot.Translation.Translation'Tag,
         Counted => True, Owned => True));
   end Get_Translation_Object;

   Add_Translation_Bind : Runtime.Method_Cache;

   procedure Add_Translation
     (Self              : Godot.TranslationDomain.TranslationDomain;
      Translation_Value : Godot.Translation.Translation'Class) is
      Translation_Value_Argument : aliased constant System.Address := Godot.Handle (Translation_Value);
   begin
      Runtime.Call (Add_Translation_Bind, "TranslationDomain", "add_translation", 1466479800, Godot.Handle (Self),
         [Translation_Value_Argument'Address], System.Null_Address);
   end Add_Translation;

   Remove_Translation_Bind : Runtime.Method_Cache;

   procedure Remove_Translation
     (Self              : Godot.TranslationDomain.TranslationDomain;
      Translation_Value : Godot.Translation.Translation'Class) is
      Translation_Value_Argument : aliased constant System.Address := Godot.Handle (Translation_Value);
   begin
      Runtime.Call (Remove_Translation_Bind, "TranslationDomain", "remove_translation", 1466479800,
         Godot.Handle (Self), [Translation_Value_Argument'Address], System.Null_Address);
   end Remove_Translation;

   Clear_Bind : Runtime.Method_Cache;

   procedure Clear (Self : Godot.TranslationDomain.TranslationDomain) is
   begin
      Runtime.Call (Clear_Bind, "TranslationDomain", "clear", 3218959716, Godot.Handle (Self), Runtime.NO_ARGUMENTS,
         System.Null_Address);
   end Clear;

   Get_Translations_Bind : Runtime.Method_Cache;

   function Get_Translations (Self : Godot.TranslationDomain.TranslationDomain) return Godot.GArray is
      Result : aliased Godot.GArray;
   begin
      Runtime.Call (Get_Translations_Bind, "TranslationDomain", "get_translations", 3995934104, Godot.Handle (Self),
         Runtime.NO_ARGUMENTS, Result.Value.Native'Address);
      return Result;
   end Get_Translations;

   Has_Translation_For_Locale_Bind : Runtime.Method_Cache;

   function Has_Translation_For_Locale
     (Self   : Godot.TranslationDomain.TranslationDomain;
      Locale : Godot.GString;
      Exact  : Boolean) return Boolean is
      Exact_Argument : aliased constant Interfaces.Unsigned_8 := Boolean'Pos (Exact);
      Result : aliased Interfaces.Unsigned_8 := 0;
   begin
      Runtime.Call (Has_Translation_For_Locale_Bind, "TranslationDomain", "has_translation_for_locale", 2034713381,
         Godot.Handle (Self), [Locale.Value.Native'Address, Exact_Argument'Address], Result'Address);
      return Result /= 0;
   end Has_Translation_For_Locale;

   Has_Translation_Bind : Runtime.Method_Cache;

   function Has_Translation
     (Self              : Godot.TranslationDomain.TranslationDomain;
      Translation_Value : Godot.Translation.Translation'Class) return Boolean is
      Translation_Value_Argument : aliased constant System.Address := Godot.Handle (Translation_Value);
      Result : aliased Interfaces.Unsigned_8 := 0;
   begin
      Runtime.Call (Has_Translation_Bind, "TranslationDomain", "has_translation", 2696976312, Godot.Handle (Self),
         [Translation_Value_Argument'Address], Result'Address);
      return Result /= 0;
   end Has_Translation;

   Find_Translations_Bind : Runtime.Method_Cache;

   function Find_Translations
     (Self   : Godot.TranslationDomain.TranslationDomain;
      Locale : Godot.GString;
      Exact  : Boolean) return Godot.GArray is
      Exact_Argument : aliased constant Interfaces.Unsigned_8 := Boolean'Pos (Exact);
      Result : aliased Godot.GArray;
   begin
      Runtime.Call (Find_Translations_Bind, "TranslationDomain", "find_translations", 2109650934, Godot.Handle (Self),
         [Locale.Value.Native'Address, Exact_Argument'Address], Result.Value.Native'Address);
      return Result;
   end Find_Translations;

   Translate_Bind : Runtime.Method_Cache;

   function Translate
     (Self    : Godot.TranslationDomain.TranslationDomain;
      Message : Godot.StringName;
      Context : Godot.StringName := +"") return Godot.StringName is
      Result : aliased Godot.StringName;
   begin
      Runtime.Call (Translate_Bind, "TranslationDomain", "translate", 1829228469, Godot.Handle (Self),
         [Message.Value.Native'Address, Context.Value.Native'Address], Result.Value.Native'Address);
      return Result;
   end Translate;

   Translate_Plural_Bind : Runtime.Method_Cache;

   function Translate_Plural
     (Self           : Godot.TranslationDomain.TranslationDomain;
      Message        : Godot.StringName;
      Message_Plural : Godot.StringName;
      N              : Integer;
      Context        : Godot.StringName := +"") return Godot.StringName is
      N_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (N);
      Result : aliased Godot.StringName;
   begin
      Runtime.Call (Translate_Plural_Bind, "TranslationDomain", "translate_plural", 229954002, Godot.Handle (Self),
         [Message.Value.Native'Address, Message_Plural.Value.Native'Address, N_Argument'Address,
         Context.Value.Native'Address], Result.Value.Native'Address);
      return Result;
   end Translate_Plural;

   Get_Locale_Override_Bind : Runtime.Method_Cache;

   function Get_Locale_Override (Self : Godot.TranslationDomain.TranslationDomain) return Godot.GString is
      Result : aliased Godot.GString;
   begin
      Runtime.Call (Get_Locale_Override_Bind, "TranslationDomain", "get_locale_override", 201670096,
         Godot.Handle (Self), Runtime.NO_ARGUMENTS, Result.Value.Native'Address);
      return Result;
   end Get_Locale_Override;

   Set_Locale_Override_Bind : Runtime.Method_Cache;

   procedure Set_Locale_Override (Self : Godot.TranslationDomain.TranslationDomain; Locale : Godot.GString) is
   begin
      Runtime.Call (Set_Locale_Override_Bind, "TranslationDomain", "set_locale_override", 83702148,
         Godot.Handle (Self), [Locale.Value.Native'Address], System.Null_Address);
   end Set_Locale_Override;

   Is_Enabled_Bind : Runtime.Method_Cache;

   function Is_Enabled (Self : Godot.TranslationDomain.TranslationDomain) return Boolean is
      Result : aliased Interfaces.Unsigned_8 := 0;
   begin
      Runtime.Call (Is_Enabled_Bind, "TranslationDomain", "is_enabled", 36873697, Godot.Handle (Self),
         Runtime.NO_ARGUMENTS, Result'Address);
      return Result /= 0;
   end Is_Enabled;

   Set_Enabled_Bind : Runtime.Method_Cache;

   procedure Set_Enabled (Self : Godot.TranslationDomain.TranslationDomain; Enabled : Boolean) is
      Enabled_Argument : aliased constant Interfaces.Unsigned_8 := Boolean'Pos (Enabled);
   begin
      Runtime.Call (Set_Enabled_Bind, "TranslationDomain", "set_enabled", 2586408642, Godot.Handle (Self),
         [Enabled_Argument'Address], System.Null_Address);
   end Set_Enabled;

   Is_Pseudolocalization_Enabled_Bind : Runtime.Method_Cache;

   function Is_Pseudolocalization_Enabled (Self : Godot.TranslationDomain.TranslationDomain) return Boolean is
      Result : aliased Interfaces.Unsigned_8 := 0;
   begin
      Runtime.Call (Is_Pseudolocalization_Enabled_Bind, "TranslationDomain", "is_pseudolocalization_enabled",
         36873697, Godot.Handle (Self), Runtime.NO_ARGUMENTS, Result'Address);
      return Result /= 0;
   end Is_Pseudolocalization_Enabled;

   Set_Pseudolocalization_Enabled_Bind : Runtime.Method_Cache;

   procedure Set_Pseudolocalization_Enabled (Self : Godot.TranslationDomain.TranslationDomain; Enabled : Boolean) is
      Enabled_Argument : aliased constant Interfaces.Unsigned_8 := Boolean'Pos (Enabled);
   begin
      Runtime.Call (Set_Pseudolocalization_Enabled_Bind, "TranslationDomain", "set_pseudolocalization_enabled",
         2586408642, Godot.Handle (Self), [Enabled_Argument'Address], System.Null_Address);
   end Set_Pseudolocalization_Enabled;

   Is_Pseudolocalization_Accents_Enabled_Bind : Runtime.Method_Cache;

   function Is_Pseudolocalization_Accents_Enabled (Self : Godot.TranslationDomain.TranslationDomain) return Boolean is
      Result : aliased Interfaces.Unsigned_8 := 0;
   begin
      Runtime.Call (Is_Pseudolocalization_Accents_Enabled_Bind, "TranslationDomain",
         "is_pseudolocalization_accents_enabled", 36873697, Godot.Handle (Self), Runtime.NO_ARGUMENTS, Result'Address);
      return Result /= 0;
   end Is_Pseudolocalization_Accents_Enabled;

   Set_Pseudolocalization_Accents_Enabled_Bind : Runtime.Method_Cache;

   procedure Set_Pseudolocalization_Accents_Enabled
     (Self    : Godot.TranslationDomain.TranslationDomain;
      Enabled : Boolean) is
      Enabled_Argument : aliased constant Interfaces.Unsigned_8 := Boolean'Pos (Enabled);
   begin
      Runtime.Call (Set_Pseudolocalization_Accents_Enabled_Bind, "TranslationDomain",
         "set_pseudolocalization_accents_enabled", 2586408642, Godot.Handle (Self), [Enabled_Argument'Address],
         System.Null_Address);
   end Set_Pseudolocalization_Accents_Enabled;

   Is_Pseudolocalization_Double_Vowels_Enabled_Bind : Runtime.Method_Cache;

   function Is_Pseudolocalization_Double_Vowels_Enabled
     (Self : Godot.TranslationDomain.TranslationDomain) return Boolean is
      Result : aliased Interfaces.Unsigned_8 := 0;
   begin
      Runtime.Call (Is_Pseudolocalization_Double_Vowels_Enabled_Bind, "TranslationDomain",
         "is_pseudolocalization_double_vowels_enabled", 36873697, Godot.Handle (Self), Runtime.NO_ARGUMENTS,
         Result'Address);
      return Result /= 0;
   end Is_Pseudolocalization_Double_Vowels_Enabled;

   Set_Pseudolocalization_Double_Vowels_Enabled_Bind : Runtime.Method_Cache;

   procedure Set_Pseudolocalization_Double_Vowels_Enabled
     (Self    : Godot.TranslationDomain.TranslationDomain;
      Enabled : Boolean) is
      Enabled_Argument : aliased constant Interfaces.Unsigned_8 := Boolean'Pos (Enabled);
   begin
      Runtime.Call (Set_Pseudolocalization_Double_Vowels_Enabled_Bind, "TranslationDomain",
         "set_pseudolocalization_double_vowels_enabled", 2586408642, Godot.Handle (Self), [Enabled_Argument'Address],
         System.Null_Address);
   end Set_Pseudolocalization_Double_Vowels_Enabled;

   Is_Pseudolocalization_Fake_Bidi_Enabled_Bind : Runtime.Method_Cache;

   function Is_Pseudolocalization_Fake_Bidi_Enabled (Self : Godot.TranslationDomain.TranslationDomain) return Boolean is
      Result : aliased Interfaces.Unsigned_8 := 0;
   begin
      Runtime.Call (Is_Pseudolocalization_Fake_Bidi_Enabled_Bind, "TranslationDomain",
         "is_pseudolocalization_fake_bidi_enabled", 36873697, Godot.Handle (Self), Runtime.NO_ARGUMENTS,
         Result'Address);
      return Result /= 0;
   end Is_Pseudolocalization_Fake_Bidi_Enabled;

   Set_Pseudolocalization_Fake_Bidi_Enabled_Bind : Runtime.Method_Cache;

   procedure Set_Pseudolocalization_Fake_Bidi_Enabled
     (Self    : Godot.TranslationDomain.TranslationDomain;
      Enabled : Boolean) is
      Enabled_Argument : aliased constant Interfaces.Unsigned_8 := Boolean'Pos (Enabled);
   begin
      Runtime.Call (Set_Pseudolocalization_Fake_Bidi_Enabled_Bind, "TranslationDomain",
         "set_pseudolocalization_fake_bidi_enabled", 2586408642, Godot.Handle (Self), [Enabled_Argument'Address],
         System.Null_Address);
   end Set_Pseudolocalization_Fake_Bidi_Enabled;

   Is_Pseudolocalization_Override_Enabled_Bind : Runtime.Method_Cache;

   function Is_Pseudolocalization_Override_Enabled (Self : Godot.TranslationDomain.TranslationDomain) return Boolean is
      Result : aliased Interfaces.Unsigned_8 := 0;
   begin
      Runtime.Call (Is_Pseudolocalization_Override_Enabled_Bind, "TranslationDomain",
         "is_pseudolocalization_override_enabled", 36873697, Godot.Handle (Self), Runtime.NO_ARGUMENTS, Result'Address);
      return Result /= 0;
   end Is_Pseudolocalization_Override_Enabled;

   Set_Pseudolocalization_Override_Enabled_Bind : Runtime.Method_Cache;

   procedure Set_Pseudolocalization_Override_Enabled
     (Self    : Godot.TranslationDomain.TranslationDomain;
      Enabled : Boolean) is
      Enabled_Argument : aliased constant Interfaces.Unsigned_8 := Boolean'Pos (Enabled);
   begin
      Runtime.Call (Set_Pseudolocalization_Override_Enabled_Bind, "TranslationDomain",
         "set_pseudolocalization_override_enabled", 2586408642, Godot.Handle (Self), [Enabled_Argument'Address],
         System.Null_Address);
   end Set_Pseudolocalization_Override_Enabled;

   Is_Pseudolocalization_Skip_Placeholders_Enabled_Bind : Runtime.Method_Cache;

   function Is_Pseudolocalization_Skip_Placeholders_Enabled
     (Self : Godot.TranslationDomain.TranslationDomain) return Boolean is
      Result : aliased Interfaces.Unsigned_8 := 0;
   begin
      Runtime.Call (Is_Pseudolocalization_Skip_Placeholders_Enabled_Bind, "TranslationDomain",
         "is_pseudolocalization_skip_placeholders_enabled", 36873697, Godot.Handle (Self), Runtime.NO_ARGUMENTS,
         Result'Address);
      return Result /= 0;
   end Is_Pseudolocalization_Skip_Placeholders_Enabled;

   Set_Pseudolocalization_Skip_Placeholders_Enabled_Bind : Runtime.Method_Cache;

   procedure Set_Pseudolocalization_Skip_Placeholders_Enabled
     (Self    : Godot.TranslationDomain.TranslationDomain;
      Enabled : Boolean) is
      Enabled_Argument : aliased constant Interfaces.Unsigned_8 := Boolean'Pos (Enabled);
   begin
      Runtime.Call (Set_Pseudolocalization_Skip_Placeholders_Enabled_Bind, "TranslationDomain",
         "set_pseudolocalization_skip_placeholders_enabled", 2586408642, Godot.Handle (Self),
         [Enabled_Argument'Address], System.Null_Address);
   end Set_Pseudolocalization_Skip_Placeholders_Enabled;

   Get_Pseudolocalization_Expansion_Ratio_Bind : Runtime.Method_Cache;

   function Get_Pseudolocalization_Expansion_Ratio (Self : Godot.TranslationDomain.TranslationDomain) return Float is
      Result : aliased Long_Float := 0.0;
   begin
      Runtime.Call (Get_Pseudolocalization_Expansion_Ratio_Bind, "TranslationDomain",
         "get_pseudolocalization_expansion_ratio", 1740695150, Godot.Handle (Self), Runtime.NO_ARGUMENTS,
         Result'Address);
      return Float (Result);
   end Get_Pseudolocalization_Expansion_Ratio;

   Set_Pseudolocalization_Expansion_Ratio_Bind : Runtime.Method_Cache;

   procedure Set_Pseudolocalization_Expansion_Ratio (Self : Godot.TranslationDomain.TranslationDomain; Ratio : Float) is
      Ratio_Argument : aliased constant Long_Float := Long_Float (Ratio);
   begin
      Runtime.Call (Set_Pseudolocalization_Expansion_Ratio_Bind, "TranslationDomain",
         "set_pseudolocalization_expansion_ratio", 373806689, Godot.Handle (Self), [Ratio_Argument'Address],
         System.Null_Address);
   end Set_Pseudolocalization_Expansion_Ratio;

   Get_Pseudolocalization_Prefix_Bind : Runtime.Method_Cache;

   function Get_Pseudolocalization_Prefix (Self : Godot.TranslationDomain.TranslationDomain) return Godot.GString is
      Result : aliased Godot.GString;
   begin
      Runtime.Call (Get_Pseudolocalization_Prefix_Bind, "TranslationDomain", "get_pseudolocalization_prefix",
         201670096, Godot.Handle (Self), Runtime.NO_ARGUMENTS, Result.Value.Native'Address);
      return Result;
   end Get_Pseudolocalization_Prefix;

   Set_Pseudolocalization_Prefix_Bind : Runtime.Method_Cache;

   procedure Set_Pseudolocalization_Prefix (Self : Godot.TranslationDomain.TranslationDomain; Prefix : Godot.GString) is
   begin
      Runtime.Call (Set_Pseudolocalization_Prefix_Bind, "TranslationDomain", "set_pseudolocalization_prefix",
         83702148, Godot.Handle (Self), [Prefix.Value.Native'Address], System.Null_Address);
   end Set_Pseudolocalization_Prefix;

   Get_Pseudolocalization_Suffix_Bind : Runtime.Method_Cache;

   function Get_Pseudolocalization_Suffix (Self : Godot.TranslationDomain.TranslationDomain) return Godot.GString is
      Result : aliased Godot.GString;
   begin
      Runtime.Call (Get_Pseudolocalization_Suffix_Bind, "TranslationDomain", "get_pseudolocalization_suffix",
         201670096, Godot.Handle (Self), Runtime.NO_ARGUMENTS, Result.Value.Native'Address);
      return Result;
   end Get_Pseudolocalization_Suffix;

   Set_Pseudolocalization_Suffix_Bind : Runtime.Method_Cache;

   procedure Set_Pseudolocalization_Suffix (Self : Godot.TranslationDomain.TranslationDomain; Suffix : Godot.GString) is
   begin
      Runtime.Call (Set_Pseudolocalization_Suffix_Bind, "TranslationDomain", "set_pseudolocalization_suffix",
         83702148, Godot.Handle (Self), [Suffix.Value.Native'Address], System.Null_Address);
   end Set_Pseudolocalization_Suffix;

   Pseudolocalize_Bind : Runtime.Method_Cache;

   function Pseudolocalize
     (Self    : Godot.TranslationDomain.TranslationDomain;
      Message : Godot.StringName) return Godot.StringName is
      Result : aliased Godot.StringName;
   begin
      Runtime.Call (Pseudolocalize_Bind, "TranslationDomain", "pseudolocalize", 1965194235, Godot.Handle (Self),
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
         Class := Registry.New_Class (Name, "TranslationDomain", New_Instance'Unrestricted_Access,
           Free_Instance'Unrestricted_Access, Runs_In_Editor);
         Registry.Register (Class);
      end Register;

      function Get (Item : Godot.Wrapper'Class) return access Extended is
        (Conversions.To_Pointer (Registry.Instance_Of (Godot.Handle (Item), Class)));

   end Extension;

   procedure Register is
   begin
      Runtime.Register_Class ("TranslationDomain", Godot.TranslationDomain.TranslationDomain'Tag, Make'Access);
   end Register;

begin
   Register;
end Godot.TranslationDomain;
