--  GENERATED from extension_api.json by tools/generate.py. DO NOT EDIT.
--  Regenerate with: make generate

with Godot.Callables;
with Godot.Classes;
with Godot.Global_Scope;
with Godot.RefCounted;
with Godot.Signals;
limited with Godot.Translation;

package Godot.TranslationDomain is

   type TranslationDomain is new Godot.RefCounted.RefCounted with null record;

   --  A new TranslationDomain, like TranslationDomain.new () in GDScript.
   function Create return TranslationDomain'Class;

   function Get_Translation_Object
     (Self   : Godot.TranslationDomain.TranslationDomain;
      Locale : Godot.GString) return Godot.Translation.Translation'Class;

   procedure Add_Translation
     (Self              : Godot.TranslationDomain.TranslationDomain;
      Translation_Value : Godot.Translation.Translation'Class);

   procedure Remove_Translation
     (Self              : Godot.TranslationDomain.TranslationDomain;
      Translation_Value : Godot.Translation.Translation'Class);

   procedure Clear (Self : Godot.TranslationDomain.TranslationDomain);

   --  Godot types: the result is Array[Translation].
   function Get_Translations (Self : Godot.TranslationDomain.TranslationDomain) return Godot.GArray;

   function Has_Translation_For_Locale
     (Self   : Godot.TranslationDomain.TranslationDomain;
      Locale : Godot.GString;
      Exact  : Boolean) return Boolean;

   function Has_Translation
     (Self              : Godot.TranslationDomain.TranslationDomain;
      Translation_Value : Godot.Translation.Translation'Class) return Boolean;

   --  Godot types: the result is Array[Translation].
   function Find_Translations
     (Self   : Godot.TranslationDomain.TranslationDomain;
      Locale : Godot.GString;
      Exact  : Boolean) return Godot.GArray;

   function Translate
     (Self    : Godot.TranslationDomain.TranslationDomain;
      Message : Godot.StringName;
      Context : Godot.StringName := "") return Godot.StringName;

   function Translate_Plural
     (Self           : Godot.TranslationDomain.TranslationDomain;
      Message        : Godot.StringName;
      Message_Plural : Godot.StringName;
      N              : Integer;
      Context        : Godot.StringName := "") return Godot.StringName;

   function Get_Locale_Override (Self : Godot.TranslationDomain.TranslationDomain) return Godot.GString;

   procedure Set_Locale_Override (Self : Godot.TranslationDomain.TranslationDomain; Locale : Godot.GString);

   function Is_Enabled (Self : Godot.TranslationDomain.TranslationDomain) return Boolean;

   procedure Set_Enabled (Self : Godot.TranslationDomain.TranslationDomain; Enabled : Boolean);

   function Is_Pseudolocalization_Enabled (Self : Godot.TranslationDomain.TranslationDomain) return Boolean;

   procedure Set_Pseudolocalization_Enabled (Self : Godot.TranslationDomain.TranslationDomain; Enabled : Boolean);

   function Is_Pseudolocalization_Accents_Enabled (Self : Godot.TranslationDomain.TranslationDomain) return Boolean;

   procedure Set_Pseudolocalization_Accents_Enabled
     (Self    : Godot.TranslationDomain.TranslationDomain;
      Enabled : Boolean);

   function Is_Pseudolocalization_Double_Vowels_Enabled
     (Self : Godot.TranslationDomain.TranslationDomain) return Boolean;

   procedure Set_Pseudolocalization_Double_Vowels_Enabled
     (Self    : Godot.TranslationDomain.TranslationDomain;
      Enabled : Boolean);

   function Is_Pseudolocalization_Fake_Bidi_Enabled (Self : Godot.TranslationDomain.TranslationDomain) return Boolean;

   procedure Set_Pseudolocalization_Fake_Bidi_Enabled
     (Self    : Godot.TranslationDomain.TranslationDomain;
      Enabled : Boolean);

   function Is_Pseudolocalization_Override_Enabled (Self : Godot.TranslationDomain.TranslationDomain) return Boolean;

   procedure Set_Pseudolocalization_Override_Enabled
     (Self    : Godot.TranslationDomain.TranslationDomain;
      Enabled : Boolean);

   function Is_Pseudolocalization_Skip_Placeholders_Enabled
     (Self : Godot.TranslationDomain.TranslationDomain) return Boolean;

   procedure Set_Pseudolocalization_Skip_Placeholders_Enabled
     (Self    : Godot.TranslationDomain.TranslationDomain;
      Enabled : Boolean);

   function Get_Pseudolocalization_Expansion_Ratio (Self : Godot.TranslationDomain.TranslationDomain) return Float;

   procedure Set_Pseudolocalization_Expansion_Ratio (Self : Godot.TranslationDomain.TranslationDomain; Ratio : Float);

   function Get_Pseudolocalization_Prefix (Self : Godot.TranslationDomain.TranslationDomain) return Godot.GString;

   procedure Set_Pseudolocalization_Prefix (Self : Godot.TranslationDomain.TranslationDomain; Prefix : Godot.GString);

   function Get_Pseudolocalization_Suffix (Self : Godot.TranslationDomain.TranslationDomain) return Godot.GString;

   procedure Set_Pseudolocalization_Suffix (Self : Godot.TranslationDomain.TranslationDomain; Suffix : Godot.GString);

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
   package Extension is

      package Shared is new Godot.Classes (Extended, Name, "TranslationDomain", Runs_In_Editor, Notification);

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
      generic package Property renames Shared.Property;
      generic package Read_Only_Property renames Shared.Read_Only_Property;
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

   end Extension;

private

   --  Tell the runtime about this class, as the package elaborates.
   procedure Register;

end Godot.TranslationDomain;
