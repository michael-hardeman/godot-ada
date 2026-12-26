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
      return TranslationDomain'Class (Runtime.Construct_Object ("TranslationDomain", TranslationDomain'Tag));
   end Create;

   Get_Translation_Object_Bind : Runtime.Method_Cache;

   function Get_Translation_Object
     (Self   : Godot.TranslationDomain.TranslationDomain;
      Locale : Godot.GString) return Godot.Translation.Translation'Class is
      Result : aliased System.Address := System.Null_Address;
   begin
      Runtime.Call (Get_Translation_Object_Bind, "TranslationDomain", "get_translation_object", 606768082,
         Runtime.Not_Null (Godot.Handle (Self)), [Locale.Value.Native'Address], Result'Address);
      return Godot.Translation.Translation'Class (Runtime.Wrap (Result, Godot.Translation.Translation'Tag,
         Owned => True));
   end Get_Translation_Object;

   Add_Translation_Bind : Runtime.Method_Cache;

   procedure Add_Translation
     (Self              : Godot.TranslationDomain.TranslationDomain;
      Translation_Value : Godot.Translation.Translation'Class) is
      Translation_Value_Argument : aliased constant System.Address := Godot.Handle (Translation_Value);
   begin
      Runtime.Call (Add_Translation_Bind, "TranslationDomain", "add_translation", 1466479800,
         Runtime.Not_Null (Godot.Handle (Self)), [Translation_Value_Argument'Address], System.Null_Address);
   end Add_Translation;

   Remove_Translation_Bind : Runtime.Method_Cache;

   procedure Remove_Translation
     (Self              : Godot.TranslationDomain.TranslationDomain;
      Translation_Value : Godot.Translation.Translation'Class) is
      Translation_Value_Argument : aliased constant System.Address := Godot.Handle (Translation_Value);
   begin
      Runtime.Call (Remove_Translation_Bind, "TranslationDomain", "remove_translation", 1466479800,
         Runtime.Not_Null (Godot.Handle (Self)), [Translation_Value_Argument'Address], System.Null_Address);
   end Remove_Translation;

   Clear_Bind : Runtime.Method_Cache;

   procedure Clear (Self : Godot.TranslationDomain.TranslationDomain) is
   begin
      Runtime.Call (Clear_Bind, "TranslationDomain", "clear", 3218959716, Runtime.Not_Null (Godot.Handle (Self)),
         Runtime.NO_ARGUMENTS, System.Null_Address);
   end Clear;

   Get_Translations_Bind : Runtime.Method_Cache;

   function Get_Translations (Self : Godot.TranslationDomain.TranslationDomain) return Godot.GArray is
      Result : aliased Godot.GArray;
   begin
      Runtime.Call (Get_Translations_Bind, "TranslationDomain", "get_translations", 3995934104,
         Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, Result.Value.Native'Address);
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
         Runtime.Not_Null (Godot.Handle (Self)), [Locale.Value.Native'Address, Exact_Argument'Address], Result'Address);
      return Result /= 0;
   end Has_Translation_For_Locale;

   Has_Translation_Bind : Runtime.Method_Cache;

   function Has_Translation
     (Self              : Godot.TranslationDomain.TranslationDomain;
      Translation_Value : Godot.Translation.Translation'Class) return Boolean is
      Translation_Value_Argument : aliased constant System.Address := Godot.Handle (Translation_Value);
      Result : aliased Interfaces.Unsigned_8 := 0;
   begin
      Runtime.Call (Has_Translation_Bind, "TranslationDomain", "has_translation", 2696976312,
         Runtime.Not_Null (Godot.Handle (Self)), [Translation_Value_Argument'Address], Result'Address);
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
      Runtime.Call (Find_Translations_Bind, "TranslationDomain", "find_translations", 2109650934,
         Runtime.Not_Null (Godot.Handle (Self)), [Locale.Value.Native'Address, Exact_Argument'Address],
         Result.Value.Native'Address);
      return Result;
   end Find_Translations;

   Translate_Bind : Runtime.Method_Cache;

   function Translate
     (Self    : Godot.TranslationDomain.TranslationDomain;
      Message : Godot.StringName;
      Context : Godot.StringName := "") return Godot.StringName is
      Result : aliased Godot.StringName;
   begin
      Runtime.Call (Translate_Bind, "TranslationDomain", "translate", 1829228469,
         Runtime.Not_Null (Godot.Handle (Self)), [Message.Value.Native'Address, Context.Value.Native'Address],
         Result.Value.Native'Address);
      return Result;
   end Translate;

   Translate_Plural_Bind : Runtime.Method_Cache;

   function Translate_Plural
     (Self           : Godot.TranslationDomain.TranslationDomain;
      Message        : Godot.StringName;
      Message_Plural : Godot.StringName;
      N              : Integer;
      Context        : Godot.StringName := "") return Godot.StringName is
      N_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (N);
      Result : aliased Godot.StringName;
   begin
      Runtime.Call (Translate_Plural_Bind, "TranslationDomain", "translate_plural", 229954002,
         Runtime.Not_Null (Godot.Handle (Self)), [Message.Value.Native'Address, Message_Plural.Value.Native'Address,
         N_Argument'Address, Context.Value.Native'Address], Result.Value.Native'Address);
      return Result;
   end Translate_Plural;

   Get_Locale_Override_Bind : Runtime.Method_Cache;

   function Get_Locale_Override (Self : Godot.TranslationDomain.TranslationDomain) return Godot.GString is
      Result : aliased Godot.GString;
   begin
      Runtime.Call (Get_Locale_Override_Bind, "TranslationDomain", "get_locale_override", 201670096,
         Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, Result.Value.Native'Address);
      return Result;
   end Get_Locale_Override;

   Set_Locale_Override_Bind : Runtime.Method_Cache;

   procedure Set_Locale_Override (Self : Godot.TranslationDomain.TranslationDomain; Locale : Godot.GString) is
   begin
      Runtime.Call (Set_Locale_Override_Bind, "TranslationDomain", "set_locale_override", 83702148,
         Runtime.Not_Null (Godot.Handle (Self)), [Locale.Value.Native'Address], System.Null_Address);
   end Set_Locale_Override;

   Is_Enabled_Bind : Runtime.Method_Cache;

   function Is_Enabled (Self : Godot.TranslationDomain.TranslationDomain) return Boolean is
      Result : aliased Interfaces.Unsigned_8 := 0;
   begin
      Runtime.Call (Is_Enabled_Bind, "TranslationDomain", "is_enabled", 36873697,
         Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, Result'Address);
      return Result /= 0;
   end Is_Enabled;

   Set_Enabled_Bind : Runtime.Method_Cache;

   procedure Set_Enabled (Self : Godot.TranslationDomain.TranslationDomain; Enabled : Boolean) is
      Enabled_Argument : aliased constant Interfaces.Unsigned_8 := Boolean'Pos (Enabled);
   begin
      Runtime.Call (Set_Enabled_Bind, "TranslationDomain", "set_enabled", 2586408642,
         Runtime.Not_Null (Godot.Handle (Self)), [Enabled_Argument'Address], System.Null_Address);
   end Set_Enabled;

   Is_Pseudolocalization_Enabled_Bind : Runtime.Method_Cache;

   function Is_Pseudolocalization_Enabled (Self : Godot.TranslationDomain.TranslationDomain) return Boolean is
      Result : aliased Interfaces.Unsigned_8 := 0;
   begin
      Runtime.Call (Is_Pseudolocalization_Enabled_Bind, "TranslationDomain", "is_pseudolocalization_enabled",
         36873697, Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, Result'Address);
      return Result /= 0;
   end Is_Pseudolocalization_Enabled;

   Set_Pseudolocalization_Enabled_Bind : Runtime.Method_Cache;

   procedure Set_Pseudolocalization_Enabled (Self : Godot.TranslationDomain.TranslationDomain; Enabled : Boolean) is
      Enabled_Argument : aliased constant Interfaces.Unsigned_8 := Boolean'Pos (Enabled);
   begin
      Runtime.Call (Set_Pseudolocalization_Enabled_Bind, "TranslationDomain", "set_pseudolocalization_enabled",
         2586408642, Runtime.Not_Null (Godot.Handle (Self)), [Enabled_Argument'Address], System.Null_Address);
   end Set_Pseudolocalization_Enabled;

   Is_Pseudolocalization_Accents_Enabled_Bind : Runtime.Method_Cache;

   function Is_Pseudolocalization_Accents_Enabled (Self : Godot.TranslationDomain.TranslationDomain) return Boolean is
      Result : aliased Interfaces.Unsigned_8 := 0;
   begin
      Runtime.Call (Is_Pseudolocalization_Accents_Enabled_Bind, "TranslationDomain",
         "is_pseudolocalization_accents_enabled", 36873697, Runtime.Not_Null (Godot.Handle (Self)),
         Runtime.NO_ARGUMENTS, Result'Address);
      return Result /= 0;
   end Is_Pseudolocalization_Accents_Enabled;

   Set_Pseudolocalization_Accents_Enabled_Bind : Runtime.Method_Cache;

   procedure Set_Pseudolocalization_Accents_Enabled
     (Self    : Godot.TranslationDomain.TranslationDomain;
      Enabled : Boolean) is
      Enabled_Argument : aliased constant Interfaces.Unsigned_8 := Boolean'Pos (Enabled);
   begin
      Runtime.Call (Set_Pseudolocalization_Accents_Enabled_Bind, "TranslationDomain",
         "set_pseudolocalization_accents_enabled", 2586408642, Runtime.Not_Null (Godot.Handle (Self)),
         [Enabled_Argument'Address], System.Null_Address);
   end Set_Pseudolocalization_Accents_Enabled;

   Is_Pseudolocalization_Double_Vowels_Enabled_Bind : Runtime.Method_Cache;

   function Is_Pseudolocalization_Double_Vowels_Enabled
     (Self : Godot.TranslationDomain.TranslationDomain) return Boolean is
      Result : aliased Interfaces.Unsigned_8 := 0;
   begin
      Runtime.Call (Is_Pseudolocalization_Double_Vowels_Enabled_Bind, "TranslationDomain",
         "is_pseudolocalization_double_vowels_enabled", 36873697, Runtime.Not_Null (Godot.Handle (Self)),
         Runtime.NO_ARGUMENTS, Result'Address);
      return Result /= 0;
   end Is_Pseudolocalization_Double_Vowels_Enabled;

   Set_Pseudolocalization_Double_Vowels_Enabled_Bind : Runtime.Method_Cache;

   procedure Set_Pseudolocalization_Double_Vowels_Enabled
     (Self    : Godot.TranslationDomain.TranslationDomain;
      Enabled : Boolean) is
      Enabled_Argument : aliased constant Interfaces.Unsigned_8 := Boolean'Pos (Enabled);
   begin
      Runtime.Call (Set_Pseudolocalization_Double_Vowels_Enabled_Bind, "TranslationDomain",
         "set_pseudolocalization_double_vowels_enabled", 2586408642, Runtime.Not_Null (Godot.Handle (Self)),
         [Enabled_Argument'Address], System.Null_Address);
   end Set_Pseudolocalization_Double_Vowels_Enabled;

   Is_Pseudolocalization_Fake_Bidi_Enabled_Bind : Runtime.Method_Cache;

   function Is_Pseudolocalization_Fake_Bidi_Enabled (Self : Godot.TranslationDomain.TranslationDomain) return Boolean is
      Result : aliased Interfaces.Unsigned_8 := 0;
   begin
      Runtime.Call (Is_Pseudolocalization_Fake_Bidi_Enabled_Bind, "TranslationDomain",
         "is_pseudolocalization_fake_bidi_enabled", 36873697, Runtime.Not_Null (Godot.Handle (Self)),
         Runtime.NO_ARGUMENTS, Result'Address);
      return Result /= 0;
   end Is_Pseudolocalization_Fake_Bidi_Enabled;

   Set_Pseudolocalization_Fake_Bidi_Enabled_Bind : Runtime.Method_Cache;

   procedure Set_Pseudolocalization_Fake_Bidi_Enabled
     (Self    : Godot.TranslationDomain.TranslationDomain;
      Enabled : Boolean) is
      Enabled_Argument : aliased constant Interfaces.Unsigned_8 := Boolean'Pos (Enabled);
   begin
      Runtime.Call (Set_Pseudolocalization_Fake_Bidi_Enabled_Bind, "TranslationDomain",
         "set_pseudolocalization_fake_bidi_enabled", 2586408642, Runtime.Not_Null (Godot.Handle (Self)),
         [Enabled_Argument'Address], System.Null_Address);
   end Set_Pseudolocalization_Fake_Bidi_Enabled;

   Is_Pseudolocalization_Override_Enabled_Bind : Runtime.Method_Cache;

   function Is_Pseudolocalization_Override_Enabled (Self : Godot.TranslationDomain.TranslationDomain) return Boolean is
      Result : aliased Interfaces.Unsigned_8 := 0;
   begin
      Runtime.Call (Is_Pseudolocalization_Override_Enabled_Bind, "TranslationDomain",
         "is_pseudolocalization_override_enabled", 36873697, Runtime.Not_Null (Godot.Handle (Self)),
         Runtime.NO_ARGUMENTS, Result'Address);
      return Result /= 0;
   end Is_Pseudolocalization_Override_Enabled;

   Set_Pseudolocalization_Override_Enabled_Bind : Runtime.Method_Cache;

   procedure Set_Pseudolocalization_Override_Enabled
     (Self    : Godot.TranslationDomain.TranslationDomain;
      Enabled : Boolean) is
      Enabled_Argument : aliased constant Interfaces.Unsigned_8 := Boolean'Pos (Enabled);
   begin
      Runtime.Call (Set_Pseudolocalization_Override_Enabled_Bind, "TranslationDomain",
         "set_pseudolocalization_override_enabled", 2586408642, Runtime.Not_Null (Godot.Handle (Self)),
         [Enabled_Argument'Address], System.Null_Address);
   end Set_Pseudolocalization_Override_Enabled;

   Is_Pseudolocalization_Skip_Placeholders_Enabled_Bind : Runtime.Method_Cache;

   function Is_Pseudolocalization_Skip_Placeholders_Enabled
     (Self : Godot.TranslationDomain.TranslationDomain) return Boolean is
      Result : aliased Interfaces.Unsigned_8 := 0;
   begin
      Runtime.Call (Is_Pseudolocalization_Skip_Placeholders_Enabled_Bind, "TranslationDomain",
         "is_pseudolocalization_skip_placeholders_enabled", 36873697, Runtime.Not_Null (Godot.Handle (Self)),
         Runtime.NO_ARGUMENTS, Result'Address);
      return Result /= 0;
   end Is_Pseudolocalization_Skip_Placeholders_Enabled;

   Set_Pseudolocalization_Skip_Placeholders_Enabled_Bind : Runtime.Method_Cache;

   procedure Set_Pseudolocalization_Skip_Placeholders_Enabled
     (Self    : Godot.TranslationDomain.TranslationDomain;
      Enabled : Boolean) is
      Enabled_Argument : aliased constant Interfaces.Unsigned_8 := Boolean'Pos (Enabled);
   begin
      Runtime.Call (Set_Pseudolocalization_Skip_Placeholders_Enabled_Bind, "TranslationDomain",
         "set_pseudolocalization_skip_placeholders_enabled", 2586408642, Runtime.Not_Null (Godot.Handle (Self)),
         [Enabled_Argument'Address], System.Null_Address);
   end Set_Pseudolocalization_Skip_Placeholders_Enabled;

   Get_Pseudolocalization_Expansion_Ratio_Bind : Runtime.Method_Cache;

   function Get_Pseudolocalization_Expansion_Ratio (Self : Godot.TranslationDomain.TranslationDomain) return Float is
      Result : aliased Long_Float := 0.0;
   begin
      Runtime.Call (Get_Pseudolocalization_Expansion_Ratio_Bind, "TranslationDomain",
         "get_pseudolocalization_expansion_ratio", 1740695150, Runtime.Not_Null (Godot.Handle (Self)),
         Runtime.NO_ARGUMENTS, Result'Address);
      return Float (Result);
   end Get_Pseudolocalization_Expansion_Ratio;

   Set_Pseudolocalization_Expansion_Ratio_Bind : Runtime.Method_Cache;

   procedure Set_Pseudolocalization_Expansion_Ratio (Self : Godot.TranslationDomain.TranslationDomain; Ratio : Float) is
      Ratio_Argument : aliased constant Long_Float := Long_Float (Ratio);
   begin
      Runtime.Call (Set_Pseudolocalization_Expansion_Ratio_Bind, "TranslationDomain",
         "set_pseudolocalization_expansion_ratio", 373806689, Runtime.Not_Null (Godot.Handle (Self)),
         [Ratio_Argument'Address], System.Null_Address);
   end Set_Pseudolocalization_Expansion_Ratio;

   Get_Pseudolocalization_Prefix_Bind : Runtime.Method_Cache;

   function Get_Pseudolocalization_Prefix (Self : Godot.TranslationDomain.TranslationDomain) return Godot.GString is
      Result : aliased Godot.GString;
   begin
      Runtime.Call (Get_Pseudolocalization_Prefix_Bind, "TranslationDomain", "get_pseudolocalization_prefix",
         201670096, Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, Result.Value.Native'Address);
      return Result;
   end Get_Pseudolocalization_Prefix;

   Set_Pseudolocalization_Prefix_Bind : Runtime.Method_Cache;

   procedure Set_Pseudolocalization_Prefix (Self : Godot.TranslationDomain.TranslationDomain; Prefix : Godot.GString) is
   begin
      Runtime.Call (Set_Pseudolocalization_Prefix_Bind, "TranslationDomain", "set_pseudolocalization_prefix",
         83702148, Runtime.Not_Null (Godot.Handle (Self)), [Prefix.Value.Native'Address], System.Null_Address);
   end Set_Pseudolocalization_Prefix;

   Get_Pseudolocalization_Suffix_Bind : Runtime.Method_Cache;

   function Get_Pseudolocalization_Suffix (Self : Godot.TranslationDomain.TranslationDomain) return Godot.GString is
      Result : aliased Godot.GString;
   begin
      Runtime.Call (Get_Pseudolocalization_Suffix_Bind, "TranslationDomain", "get_pseudolocalization_suffix",
         201670096, Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, Result.Value.Native'Address);
      return Result;
   end Get_Pseudolocalization_Suffix;

   Set_Pseudolocalization_Suffix_Bind : Runtime.Method_Cache;

   procedure Set_Pseudolocalization_Suffix (Self : Godot.TranslationDomain.TranslationDomain; Suffix : Godot.GString) is
   begin
      Runtime.Call (Set_Pseudolocalization_Suffix_Bind, "TranslationDomain", "set_pseudolocalization_suffix",
         83702148, Runtime.Not_Null (Godot.Handle (Self)), [Suffix.Value.Native'Address], System.Null_Address);
   end Set_Pseudolocalization_Suffix;

   Pseudolocalize_Bind : Runtime.Method_Cache;

   function Pseudolocalize
     (Self    : Godot.TranslationDomain.TranslationDomain;
      Message : Godot.StringName) return Godot.StringName is
      Result : aliased Godot.StringName;
   begin
      Runtime.Call (Pseudolocalize_Bind, "TranslationDomain", "pseudolocalize", 1965194235,
         Runtime.Not_Null (Godot.Handle (Self)), [Message.Value.Native'Address], Result.Value.Native'Address);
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
         Class := Registry.New_Class (Name, "TranslationDomain", New_Instance'Unrestricted_Access,
           Free_Instance'Unrestricted_Access, Runs_In_Editor);
         if Notification /= null then
            Registry.Set_Notification (Class, Notify'Unrestricted_Access);
         end if;
         Registry.Register (Class);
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

      package body Typed_Property is

         function Get_Thunk (Self : Extended) return Godot.Variant is (To_Variant (Get (Self)));

         procedure Set_Thunk (Self : in out Extended; Item : Godot.Variant) is
         begin
            Set (Self, From_Variant (Item));
         end Set_Thunk;

         procedure Add
           (Property    : Standard.String;
            Hint        : Godot.Global_Scope.PropertyHint := Godot.Global_Scope.PROPERTY_HINT_NONE;
            Hint_String : Standard.String := "";
            Usage       : Godot.Global_Scope.PropertyUsageFlags := Godot.Global_Scope.PROPERTY_USAGE_DEFAULT) is
         begin
            Add_Property
              (Property, Kind, Get_Thunk'Unrestricted_Access, Set_Thunk'Unrestricted_Access, Hint, Hint_String,
               Usage);
         end Add;

      end Typed_Property;

      package body Function_0 is

         procedure Thunk
           (Self : in out Extended; Arguments : Godot.Variant_Array; Value : in out Godot.Variant) is
            pragma Unreferenced (Arguments);
         begin
            Value := To_Variant (Call (Self));
         end Thunk;

         procedure Add (Method_Name : Standard.String) is
         begin
            Add_Method (Method_Name, Thunk'Unrestricted_Access, Godot.Signals.NO_ARGUMENTS, Result => Result_Kind);
         end Add;

      end Function_0;

      package body Function_1 is

         procedure Thunk
           (Self : in out Extended; Arguments : Godot.Variant_Array; Value : in out Godot.Variant) is
         begin
            Value := To_Variant (Call (Self, From_Variant (Arguments (Arguments'First + 0))));
         end Thunk;

         procedure Add (Method_Name : Standard.String; Name_1 : Standard.String := "arg_1") is
         begin
            Add_Method (Method_Name, Thunk'Unrestricted_Access, [(+Name_1, Kind_1)], Result => Result_Kind);
         end Add;

      end Function_1;

      package body Function_2 is

         procedure Thunk
           (Self : in out Extended; Arguments : Godot.Variant_Array; Value : in out Godot.Variant) is
         begin
            Value := To_Variant (Call (Self, From_Variant (Arguments (Arguments'First + 0)),
              From_Variant (Arguments (Arguments'First + 1))));
         end Thunk;

         procedure Add (Method_Name : Standard.String; Name_1 : Standard.String := "arg_1"; Name_2 : Standard.String :=
           "arg_2") is
         begin
            Add_Method (Method_Name, Thunk'Unrestricted_Access, [(+Name_1, Kind_1), (+Name_2, Kind_2)],
              Result => Result_Kind);
         end Add;

      end Function_2;

      package body Procedure_0 is

         procedure Thunk (Self : in out Extended; Arguments : Godot.Variant_Array) is
            pragma Unreferenced (Arguments);
         begin
            Call (Self);
         end Thunk;

         procedure Add (Method_Name : Standard.String) is
         begin
            Add_Method (Method_Name, Thunk'Unrestricted_Access, Godot.Signals.NO_ARGUMENTS);
         end Add;

      end Procedure_0;

      package body Procedure_1 is

         procedure Thunk (Self : in out Extended; Arguments : Godot.Variant_Array) is
         begin
            Call (Self, From_Variant (Arguments (Arguments'First + 0)));
         end Thunk;

         procedure Add (Method_Name : Standard.String; Name_1 : Standard.String := "arg_1") is
         begin
            Add_Method (Method_Name, Thunk'Unrestricted_Access, [(+Name_1, Kind_1)]);
         end Add;

      end Procedure_1;

      package body Procedure_2 is

         procedure Thunk (Self : in out Extended; Arguments : Godot.Variant_Array) is
         begin
            Call (Self, From_Variant (Arguments (Arguments'First + 0)), From_Variant (Arguments (Arguments'First + 1)));
         end Thunk;

         procedure Add (Method_Name : Standard.String; Name_1 : Standard.String := "arg_1"; Name_2 : Standard.String :=
           "arg_2") is
         begin
            Add_Method (Method_Name, Thunk'Unrestricted_Access, [(+Name_1, Kind_1), (+Name_2, Kind_2)]);
         end Add;

      end Procedure_2;

   end Extension;

   procedure Register is
   begin
      Runtime.Register_Class ("TranslationDomain", Godot.TranslationDomain.TranslationDomain'Tag, Make'Access,
        Counted => True);
   end Register;

begin
   Register;
end Godot.TranslationDomain;
