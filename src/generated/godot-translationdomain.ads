--  GENERATED from extension_api.json by tools/generate.py. DO NOT EDIT.
--  Regenerate with: make generate

with Godot.Callables;
with Godot.Classes;
with Godot.Global_Scope;
with Godot.Properties;
with Godot.RefCounted;
with Godot.Signals;
limited with Godot.Translation;

package Godot.TranslationDomain is

   --  A self-contained collection of Translation resources.
   --
   --  TranslationDomain is a self-contained collection of Translation resources. Translations can be added to or
   --  removed from it.
   --  If you're working with the main translation domain, it is more convenient to use the wrap methods on
   --  TranslationServer.
   type TranslationDomain is new Godot.RefCounted.RefCounted with null record;

   --  A new TranslationDomain, like TranslationDomain.new () in GDScript.
   function Create return TranslationDomain'Class;

   --  Returns the Translation instance that best matches Locale. Returns null if there are no matches.
   function Get_Translation_Object
     (Self   : Godot.TranslationDomain.TranslationDomain;
      Locale : Godot.GString) return Godot.Translation.Translation'Class;

   --  Adds a translation.
   procedure Add_Translation
     (Self              : Godot.TranslationDomain.TranslationDomain;
      Translation_Value : Godot.Translation.Translation'Class);

   --  Removes the given translation.
   procedure Remove_Translation
     (Self              : Godot.TranslationDomain.TranslationDomain;
      Translation_Value : Godot.Translation.Translation'Class);

   --  Removes all translations.
   procedure Clear (Self : Godot.TranslationDomain.TranslationDomain);

   --  Returns all available Translation instances as added by Add_Translation.
   --  Godot types: the result is Array[Translation].
   function Get_Translations (Self : Godot.TranslationDomain.TranslationDomain) return Godot.GArray;

   --  Returns true if there are any Translation instances that match Locale (see
   --  TranslationServer.Compare_Locales). If Exact is true, only instances whose locale exactly equals Locale
   --  are considered.
   function Has_Translation_For_Locale
     (Self   : Godot.TranslationDomain.TranslationDomain;
      Locale : Godot.GString;
      Exact  : Boolean) return Boolean;

   --  Returns true if this translation domain contains the given Translation.
   function Has_Translation
     (Self              : Godot.TranslationDomain.TranslationDomain;
      Translation_Value : Godot.Translation.Translation'Class) return Boolean;

   --  Returns the Translation instances that match Locale (see TranslationServer.Compare_Locales). If Exact is
   --  true, only instances whose locale exactly equals Locale will be returned.
   --  Godot types: the result is Array[Translation].
   function Find_Translations
     (Self   : Godot.TranslationDomain.TranslationDomain;
      Locale : Godot.GString;
      Exact  : Boolean) return Godot.GArray;

   --  Returns the current locale's translation for the given message and context.
   function Translate
     (Self    : Godot.TranslationDomain.TranslationDomain;
      Message : Godot.StringName;
      Context : Godot.StringName := "") return Godot.StringName;

   --  Returns the current locale's translation for the given message, plural message and context.
   --  The number N is the number or quantity of the plural object. It will be used to guide the translation
   --  system to fetch the correct plural form for the selected language.
   function Translate_Plural
     (Self           : Godot.TranslationDomain.TranslationDomain;
      Message        : Godot.StringName;
      Message_Plural : Godot.StringName;
      N              : Integer;
      Context        : Godot.StringName := "") return Godot.StringName;

   --  Returns the locale override of the domain. Returns an empty string if locale override is disabled.
   function Get_Locale_Override (Self : Godot.TranslationDomain.TranslationDomain) return Godot.GString;

   --  Sets the locale override of the domain.
   --  If Locale is an empty string, locale override is disabled. Otherwise, Locale will be standardized to match
   --  known locales (e.g. en-US would be matched to en_US).
   --  Note: Calling this method does not automatically update texts in the scene tree. Please propagate the
   --  MainLoop.NOTIFICATION_TRANSLATION_CHANGED signal manually.
   procedure Set_Locale_Override (Self : Godot.TranslationDomain.TranslationDomain; Locale : Godot.GString);

   --  If true, translation is enabled. Otherwise, Translate and Translate_Plural will return the input message
   --  unchanged regardless of the current locale.
   function Is_Enabled (Self : Godot.TranslationDomain.TranslationDomain) return Boolean;

   --  If true, translation is enabled. Otherwise, Translate and Translate_Plural will return the input message
   --  unchanged regardless of the current locale.
   procedure Set_Enabled (Self : Godot.TranslationDomain.TranslationDomain; Enabled : Boolean);

   --  If true, enables pseudolocalization for the project. This can be used to spot untranslatable strings or
   --  layout issues that may occur once the project is localized to languages that have longer strings than the
   --  source language.
   --  Note: Updating this property does not automatically update texts in the scene tree. Please propagate the
   --  MainLoop.NOTIFICATION_TRANSLATION_CHANGED notification manually after you have finished modifying
   --  pseudolocalization related options.
   function Is_Pseudolocalization_Enabled (Self : Godot.TranslationDomain.TranslationDomain) return Boolean;

   --  If true, enables pseudolocalization for the project. This can be used to spot untranslatable strings or
   --  layout issues that may occur once the project is localized to languages that have longer strings than the
   --  source language.
   --  Note: Updating this property does not automatically update texts in the scene tree. Please propagate the
   --  MainLoop.NOTIFICATION_TRANSLATION_CHANGED notification manually after you have finished modifying
   --  pseudolocalization related options.
   procedure Set_Pseudolocalization_Enabled (Self : Godot.TranslationDomain.TranslationDomain; Enabled : Boolean);

   --  Replace all characters with their accented variants during pseudolocalization.
   --  Note: Updating this property does not automatically update texts in the scene tree. Please propagate the
   --  MainLoop.NOTIFICATION_TRANSLATION_CHANGED notification manually after you have finished modifying
   --  pseudolocalization related options.
   function Is_Pseudolocalization_Accents_Enabled (Self : Godot.TranslationDomain.TranslationDomain) return Boolean;

   --  Replace all characters with their accented variants during pseudolocalization.
   --  Note: Updating this property does not automatically update texts in the scene tree. Please propagate the
   --  MainLoop.NOTIFICATION_TRANSLATION_CHANGED notification manually after you have finished modifying
   --  pseudolocalization related options.
   procedure Set_Pseudolocalization_Accents_Enabled
     (Self    : Godot.TranslationDomain.TranslationDomain;
      Enabled : Boolean);

   --  Double vowels in strings during pseudolocalization to simulate the lengthening of text due to
   --  localization.
   --  Note: Updating this property does not automatically update texts in the scene tree. Please propagate the
   --  MainLoop.NOTIFICATION_TRANSLATION_CHANGED notification manually after you have finished modifying
   --  pseudolocalization related options.
   function Is_Pseudolocalization_Double_Vowels_Enabled
     (Self : Godot.TranslationDomain.TranslationDomain) return Boolean;

   --  Double vowels in strings during pseudolocalization to simulate the lengthening of text due to
   --  localization.
   --  Note: Updating this property does not automatically update texts in the scene tree. Please propagate the
   --  MainLoop.NOTIFICATION_TRANSLATION_CHANGED notification manually after you have finished modifying
   --  pseudolocalization related options.
   procedure Set_Pseudolocalization_Double_Vowels_Enabled
     (Self    : Godot.TranslationDomain.TranslationDomain;
      Enabled : Boolean);

   --  If true, emulate bidirectional (right-to-left) text when pseudolocalization is enabled. This can be used
   --  to spot issues with RTL layout and UI mirroring that will crop up if the project is localized to RTL
   --  languages such as Arabic or Hebrew.
   --  Note: Updating this property does not automatically update texts in the scene tree. Please propagate the
   --  MainLoop.NOTIFICATION_TRANSLATION_CHANGED notification manually after you have finished modifying
   --  pseudolocalization related options.
   function Is_Pseudolocalization_Fake_Bidi_Enabled (Self : Godot.TranslationDomain.TranslationDomain) return Boolean;

   --  If true, emulate bidirectional (right-to-left) text when pseudolocalization is enabled. This can be used
   --  to spot issues with RTL layout and UI mirroring that will crop up if the project is localized to RTL
   --  languages such as Arabic or Hebrew.
   --  Note: Updating this property does not automatically update texts in the scene tree. Please propagate the
   --  MainLoop.NOTIFICATION_TRANSLATION_CHANGED notification manually after you have finished modifying
   --  pseudolocalization related options.
   procedure Set_Pseudolocalization_Fake_Bidi_Enabled
     (Self    : Godot.TranslationDomain.TranslationDomain;
      Enabled : Boolean);

   --  Replace all characters in the string with *. Useful for finding non-localizable strings.
   --  Note: Updating this property does not automatically update texts in the scene tree. Please propagate the
   --  MainLoop.NOTIFICATION_TRANSLATION_CHANGED notification manually after you have finished modifying
   --  pseudolocalization related options.
   function Is_Pseudolocalization_Override_Enabled (Self : Godot.TranslationDomain.TranslationDomain) return Boolean;

   --  Replace all characters in the string with *. Useful for finding non-localizable strings.
   --  Note: Updating this property does not automatically update texts in the scene tree. Please propagate the
   --  MainLoop.NOTIFICATION_TRANSLATION_CHANGED notification manually after you have finished modifying
   --  pseudolocalization related options.
   procedure Set_Pseudolocalization_Override_Enabled
     (Self    : Godot.TranslationDomain.TranslationDomain;
      Enabled : Boolean);

   --  Skip placeholders for string formatting like %s or %f during pseudolocalization. Useful to identify
   --  strings which need additional control characters to display correctly.
   --  Note: Updating this property does not automatically update texts in the scene tree. Please propagate the
   --  MainLoop.NOTIFICATION_TRANSLATION_CHANGED notification manually after you have finished modifying
   --  pseudolocalization related options.
   function Is_Pseudolocalization_Skip_Placeholders_Enabled
     (Self : Godot.TranslationDomain.TranslationDomain) return Boolean;

   --  Skip placeholders for string formatting like %s or %f during pseudolocalization. Useful to identify
   --  strings which need additional control characters to display correctly.
   --  Note: Updating this property does not automatically update texts in the scene tree. Please propagate the
   --  MainLoop.NOTIFICATION_TRANSLATION_CHANGED notification manually after you have finished modifying
   --  pseudolocalization related options.
   procedure Set_Pseudolocalization_Skip_Placeholders_Enabled
     (Self    : Godot.TranslationDomain.TranslationDomain;
      Enabled : Boolean);

   --  The expansion ratio to use during pseudolocalization. A value of 0.3 is sufficient for most practical
   --  purposes, and will increase the length of each string by 30%.
   --  Note: Updating this property does not automatically update texts in the scene tree. Please propagate the
   --  MainLoop.NOTIFICATION_TRANSLATION_CHANGED notification manually after you have finished modifying
   --  pseudolocalization related options.
   function Get_Pseudolocalization_Expansion_Ratio (Self : Godot.TranslationDomain.TranslationDomain) return Float;

   --  The expansion ratio to use during pseudolocalization. A value of 0.3 is sufficient for most practical
   --  purposes, and will increase the length of each string by 30%.
   --  Note: Updating this property does not automatically update texts in the scene tree. Please propagate the
   --  MainLoop.NOTIFICATION_TRANSLATION_CHANGED notification manually after you have finished modifying
   --  pseudolocalization related options.
   procedure Set_Pseudolocalization_Expansion_Ratio (Self : Godot.TranslationDomain.TranslationDomain; Ratio : Float);

   --  Prefix that will be prepended to the pseudolocalized string.
   --  Note: Updating this property does not automatically update texts in the scene tree. Please propagate the
   --  MainLoop.NOTIFICATION_TRANSLATION_CHANGED notification manually after you have finished modifying
   --  pseudolocalization related options.
   function Get_Pseudolocalization_Prefix (Self : Godot.TranslationDomain.TranslationDomain) return Godot.GString;

   --  Prefix that will be prepended to the pseudolocalized string.
   --  Note: Updating this property does not automatically update texts in the scene tree. Please propagate the
   --  MainLoop.NOTIFICATION_TRANSLATION_CHANGED notification manually after you have finished modifying
   --  pseudolocalization related options.
   procedure Set_Pseudolocalization_Prefix (Self : Godot.TranslationDomain.TranslationDomain; Prefix : Godot.GString);

   --  Suffix that will be appended to the pseudolocalized string.
   --  Note: Updating this property does not automatically update texts in the scene tree. Please propagate the
   --  MainLoop.NOTIFICATION_TRANSLATION_CHANGED notification manually after you have finished modifying
   --  pseudolocalization related options.
   function Get_Pseudolocalization_Suffix (Self : Godot.TranslationDomain.TranslationDomain) return Godot.GString;

   --  Suffix that will be appended to the pseudolocalized string.
   --  Note: Updating this property does not automatically update texts in the scene tree. Please propagate the
   --  MainLoop.NOTIFICATION_TRANSLATION_CHANGED notification manually after you have finished modifying
   --  pseudolocalization related options.
   procedure Set_Pseudolocalization_Suffix (Self : Godot.TranslationDomain.TranslationDomain; Suffix : Godot.GString);

   --  Returns the pseudolocalized string based on the Message passed in.
   function Pseudolocalize
     (Self    : Godot.TranslationDomain.TranslationDomain;
      Message : Godot.StringName) return Godot.StringName;

   --  Make Extended, an Ada type derived from TranslationDomain, a new Godot class named Name. Give the
   --  procedures that override Godot's virtual methods (Ready => My_Ready'Access...); leave out the others.
   --  Instantiate at library level, and call Register when your library initializes at the Scene level (on the
   --  main thread).
   --  Runs_In_Editor: run the class's code in the editor too, as GDScript's @tool does.
   generic
      type Extended is new Godot.TranslationDomain.TranslationDomain with private;
      Name : Standard.String;
      Runs_In_Editor : Boolean := False;
      --  Every notification the object receives, as _notification in GDScript: What is one of the
      --  NOTIFICATION_ constants of this class and its ancestors, such as NOTIFICATION_READY.
      Notification : access procedure (Self : in out Extended; What : Integer) := null;
      --  The class options and object callbacks below are documented in Godot.Classes.
      Is_Abstract : Boolean := False;
      Is_Virtual : Boolean := False;
      Icon : Standard.String := "";
      Image : access function (Self : Extended) return Standard.String := null;
      Revert_Property : access function
        (Self : Extended; Property : Standard.String; Value : out Godot.Variant) return Boolean := null;
      Validate_Property : access procedure
        (Self : Extended; Property : Standard.String; Usage : in out Godot.Global_Scope.PropertyUsageFlags)
        := null;
      Get_Property : access function
        (Self : Extended; Property : Standard.String; Value : out Godot.Variant) return Boolean := null;
      Set_Property : access function
        (Self : in out Extended; Property : Standard.String; Value : Godot.Variant) return Boolean := null;
      Property_List : access function (Self : Extended) return Godot.Properties.Property_List := null;
   package Extension is

      package Shared is new Godot.Classes
        (Extended, Name, "TranslationDomain", Runs_In_Editor, Notification, Is_Abstract, Is_Virtual, Icon, Image,
         Revert_Property, Validate_Property, Get_Property, Set_Property, Property_List);

      --  Make the class known to Godot, with the overrides given and every method, property and signal
      --  instantiated so far.
      procedure Register;

      --  Methods, properties and signals: see Godot.Classes, which documents them.
      procedure Add_Signal
        (Signal    : Standard.String;
         Arguments : Godot.Signals.Argument_List := Godot.Signals.NO_ARGUMENTS) renames Shared.Add_Signal;
      subtype Method is Shared.Method;
      function To_Callable (Self : Extended; Call : not null Method) return Godot.Callable
        renames Shared.To_Callable;
      procedure Add_Method
        (Method_Name : Standard.String;
         Call        : not null Method;
         Arguments   : Godot.Signals.Argument_List := Godot.Signals.NO_ARGUMENTS;
         Defaults    : Godot.Variant_Array := Godot.NO_VARIANTS) renames Shared.Add_Method;
      subtype Function_Method is Shared.Function_Method;
      procedure Add_Method
        (Method_Name : Standard.String;
         Call        : not null Function_Method;
         Arguments   : Godot.Signals.Argument_List := Godot.Signals.NO_ARGUMENTS;
         Result      : Godot.Variant_Type := Godot.TYPE_NIL;
         Defaults    : Godot.Variant_Array := Godot.NO_VARIANTS) renames Shared.Add_Method;
      procedure Add_Static_Method
        (Method_Name : Standard.String;
         Call        : not null Godot.Callables.Procedure_Access;
         Arguments   : Godot.Signals.Argument_List := Godot.Signals.NO_ARGUMENTS;
         Defaults    : Godot.Variant_Array := Godot.NO_VARIANTS) renames Shared.Add_Static_Method;
      procedure Add_Static_Method
        (Method_Name : Standard.String;
         Call        : not null Godot.Callables.Function_Access;
         Arguments   : Godot.Signals.Argument_List := Godot.Signals.NO_ARGUMENTS;
         Result      : Godot.Variant_Type := Godot.TYPE_NIL;
         Defaults    : Godot.Variant_Array := Godot.NO_VARIANTS) renames Shared.Add_Static_Method;
      subtype Getter is Shared.Getter;
      subtype Setter is Shared.Setter;
      procedure Add_Property
        (Property    : Standard.String;
         Kind        : Godot.Variant_Type;
         Get         : not null Getter;
         Set         : Setter := null;
         Hint        : Godot.Global_Scope.PropertyHint := Godot.Global_Scope.PROPERTY_HINT_NONE;
         Hint_String : Standard.String := "";
         Usage       : Godot.Global_Scope.PropertyUsageFlags := Godot.Global_Scope.PROPERTY_USAGE_DEFAULT)
        renames Shared.Add_Property;
      function Get (Item : Godot.Wrapper'Class) return access Extended renames Shared.Get;
      procedure Add_Constant
        (Constant_Name : Standard.String;
         Value         : Long_Long_Integer;
         Enum_Name     : Standard.String := "";
         Bitfield      : Boolean := False) renames Shared.Add_Constant;
      procedure Add_Group (Group_Name : Standard.String; Prefix : Standard.String := "")
        renames Shared.Add_Group;
      procedure Add_Subgroup (Subgroup_Name : Standard.String; Prefix : Standard.String := "")
        renames Shared.Add_Subgroup;
      procedure Add_Editor_Plugin renames Shared.Add_Editor_Plugin;

      --  Typed properties of common types, added by plain calls after Register (see Godot.Classes.Typed).
      package Booleans is new Shared.Typed (Boolean, Godot.To_Variant, Godot.From_Variant, Godot.Kind_Of);
      package Integers is new Shared.Typed
        (Long_Long_Integer, Godot.To_Variant, Godot.From_Variant, Godot.Kind_Of);
      package Floats is new Shared.Typed (Long_Float, Godot.To_Variant, Godot.From_Variant, Godot.Kind_Of);
      package Strings is new Shared.Typed
        (Standard.String, Godot.To_Variant, Godot.From_Variant, Godot.Kind_Of);
      package Vector2s is new Shared.Typed
        (Godot.Vector2, Godot.To_Variant, Godot.From_Variant, Godot.Kind_Of);
      package Vector3s is new Shared.Typed
        (Godot.Vector3, Godot.To_Variant, Godot.From_Variant, Godot.Kind_Of);

      generic package Property renames Shared.Property;
      generic package Read_Only_Property renames Shared.Read_Only_Property;
      generic package Indexed_Property renames Shared.Indexed_Property;
      generic package Typed renames Shared.Typed;
      generic package Enumeration renames Shared.Enumeration;
      generic package Group renames Shared.Group;
      generic package Subgroup renames Shared.Subgroup;
      generic package Function_0 renames Shared.Function_0;
      generic package Function_1 renames Shared.Function_1;
      generic package Function_2 renames Shared.Function_2;
      generic package Function_3 renames Shared.Function_3;
      generic package Function_4 renames Shared.Function_4;
      generic package Procedure_0 renames Shared.Procedure_0;
      generic package Procedure_1 renames Shared.Procedure_1;
      generic package Procedure_2 renames Shared.Procedure_2;
      generic package Procedure_3 renames Shared.Procedure_3;
      generic package Procedure_4 renames Shared.Procedure_4;
      generic package Signal_0 renames Shared.Signal_0;
      generic package Signal_1 renames Shared.Signal_1;
      generic package Signal_2 renames Shared.Signal_2;
      generic package Signal_3 renames Shared.Signal_3;
      generic package Signal_4 renames Shared.Signal_4;
      generic package Script_Procedure_0 renames Shared.Script_Procedure_0;
      generic package Script_Procedure_1 renames Shared.Script_Procedure_1;
      generic package Script_Procedure_2 renames Shared.Script_Procedure_2;
      generic package Script_Procedure_3 renames Shared.Script_Procedure_3;
      generic package Script_Procedure_4 renames Shared.Script_Procedure_4;
      generic package Script_Function_0 renames Shared.Script_Function_0;
      generic package Script_Function_1 renames Shared.Script_Function_1;
      generic package Script_Function_2 renames Shared.Script_Function_2;
      generic package Script_Function_3 renames Shared.Script_Function_3;
      generic package Script_Function_4 renames Shared.Script_Function_4;

   end Extension;

private

   --  Tell the runtime about this class, as the package elaborates.
   procedure Register;

end Godot.TranslationDomain;
