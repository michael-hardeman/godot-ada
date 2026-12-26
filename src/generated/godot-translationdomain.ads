--  GENERATED from extension_api.json by tools/generate.py. DO NOT EDIT.
--  Regenerate with: make generate

with Godot.RefCounted;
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

   function Get_Translations (Self : Godot.TranslationDomain.TranslationDomain) return Godot.GArray;

   function Has_Translation_For_Locale
     (Self   : Godot.TranslationDomain.TranslationDomain;
      Locale : Godot.GString;
      Exact  : Boolean) return Boolean;

   function Has_Translation
     (Self              : Godot.TranslationDomain.TranslationDomain;
      Translation_Value : Godot.Translation.Translation'Class) return Boolean;

   function Find_Translations
     (Self   : Godot.TranslationDomain.TranslationDomain;
      Locale : Godot.GString;
      Exact  : Boolean) return Godot.GArray;

   function Translate
     (Self    : Godot.TranslationDomain.TranslationDomain;
      Message : Godot.StringName;
      Context : Godot.StringName := +"") return Godot.StringName;

   function Translate_Plural
     (Self           : Godot.TranslationDomain.TranslationDomain;
      Message        : Godot.StringName;
      Message_Plural : Godot.StringName;
      N              : Integer;
      Context        : Godot.StringName := +"") return Godot.StringName;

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
   --  Instantiate at library level, and call Register when your library initializes at the Scene level.
   --  Runs_In_Editor: run the class's code in the editor too, as GDScript's @tool does.
   generic
      type Extended is new Godot.TranslationDomain.TranslationDomain with private;
      Name : Standard.String;
      Runs_In_Editor : Boolean := False;
   package Extension is

      procedure Register;

      --  The Ada object of Item, or null if Item is not an instance of this class.
      function Get (Item : Godot.Wrapper'Class) return access Extended;

   end Extension;

private

   --  Tell the runtime about this class, as the package elaborates.
   procedure Register;

end Godot.TranslationDomain;
