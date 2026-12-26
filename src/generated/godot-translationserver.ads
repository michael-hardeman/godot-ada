--  GENERATED from extension_api.json by tools/generate.py. DO NOT EDIT.
--  Regenerate with: make generate

with Godot.Callables;
with Godot.Global_Scope;
with Godot.Object;
with Godot.Signals;
limited with Godot.Translation;
limited with Godot.TranslationDomain;

package Godot.TranslationServer is

   type TranslationServer is new Godot.Object.Object with null record;

   --  The engine's one instance of this class.
   function Singleton return TranslationServer;

   --  A new TranslationServer, like TranslationServer.new () in GDScript.
   function Create return TranslationServer'Class;

   procedure Set_Locale (Self : Godot.TranslationServer.TranslationServer; Locale : Godot.GString);

   function Get_Locale (Self : Godot.TranslationServer.TranslationServer) return Godot.GString;

   function Get_Tool_Locale (Self : Godot.TranslationServer.TranslationServer) return Godot.GString;

   function Compare_Locales
     (Self     : Godot.TranslationServer.TranslationServer;
      Locale_A : Godot.GString;
      Locale_B : Godot.GString) return Integer;

   function Standardize_Locale
     (Self         : Godot.TranslationServer.TranslationServer;
      Locale       : Godot.GString;
      Add_Defaults : Boolean := False) return Godot.GString;

   function Get_All_Languages (Self : Godot.TranslationServer.TranslationServer) return Godot.PackedStringArray;

   function Get_Language_Name
     (Self     : Godot.TranslationServer.TranslationServer;
      Language : Godot.GString) return Godot.GString;

   function Get_All_Scripts (Self : Godot.TranslationServer.TranslationServer) return Godot.PackedStringArray;

   function Get_Script_Name
     (Self   : Godot.TranslationServer.TranslationServer;
      Script : Godot.GString) return Godot.GString;

   function Get_All_Countries (Self : Godot.TranslationServer.TranslationServer) return Godot.PackedStringArray;

   function Get_Country_Name
     (Self    : Godot.TranslationServer.TranslationServer;
      Country : Godot.GString) return Godot.GString;

   function Get_Locale_Name
     (Self   : Godot.TranslationServer.TranslationServer;
      Locale : Godot.GString) return Godot.GString;

   function Get_Plural_Rules
     (Self   : Godot.TranslationServer.TranslationServer;
      Locale : Godot.GString) return Godot.GString;

   function Translate
     (Self    : Godot.TranslationServer.TranslationServer;
      Message : Godot.StringName;
      Context : Godot.StringName := "") return Godot.StringName;

   function Translate_Plural
     (Self           : Godot.TranslationServer.TranslationServer;
      Message        : Godot.StringName;
      Plural_Message : Godot.StringName;
      N              : Integer;
      Context        : Godot.StringName := "") return Godot.StringName;

   procedure Add_Translation
     (Self              : Godot.TranslationServer.TranslationServer;
      Translation_Value : Godot.Translation.Translation'Class);

   procedure Remove_Translation
     (Self              : Godot.TranslationServer.TranslationServer;
      Translation_Value : Godot.Translation.Translation'Class);

   function Get_Translation_Object
     (Self   : Godot.TranslationServer.TranslationServer;
      Locale : Godot.GString) return Godot.Translation.Translation'Class;

   --  Godot types: the result is Array[Translation].
   function Get_Translations (Self : Godot.TranslationServer.TranslationServer) return Godot.GArray;

   --  Godot types: the result is Array[Translation].
   function Find_Translations
     (Self   : Godot.TranslationServer.TranslationServer;
      Locale : Godot.GString;
      Exact  : Boolean) return Godot.GArray;

   function Has_Translation_For_Locale
     (Self   : Godot.TranslationServer.TranslationServer;
      Locale : Godot.GString;
      Exact  : Boolean) return Boolean;

   function Has_Translation
     (Self              : Godot.TranslationServer.TranslationServer;
      Translation_Value : Godot.Translation.Translation'Class) return Boolean;

   function Has_Domain (Self : Godot.TranslationServer.TranslationServer; Domain : Godot.StringName) return Boolean;

   function Get_Or_Add_Domain
     (Self   : Godot.TranslationServer.TranslationServer;
      Domain : Godot.StringName) return Godot.TranslationDomain.TranslationDomain'Class;

   procedure Remove_Domain (Self : Godot.TranslationServer.TranslationServer; Domain : Godot.StringName);

   procedure Clear (Self : Godot.TranslationServer.TranslationServer);

   function Get_Loaded_Locales (Self : Godot.TranslationServer.TranslationServer) return Godot.PackedStringArray;

   function Format_Number
     (Self   : Godot.TranslationServer.TranslationServer;
      Number : Godot.GString;
      Locale : Godot.GString) return Godot.GString;

   function Get_Percent_Sign
     (Self   : Godot.TranslationServer.TranslationServer;
      Locale : Godot.GString) return Godot.GString;

   function Parse_Number
     (Self   : Godot.TranslationServer.TranslationServer;
      Number : Godot.GString;
      Locale : Godot.GString) return Godot.GString;

   function Is_Pseudolocalization_Enabled (Self : Godot.TranslationServer.TranslationServer) return Boolean;

   procedure Set_Pseudolocalization_Enabled (Self : Godot.TranslationServer.TranslationServer; Enabled : Boolean);

   procedure Reload_Pseudolocalization (Self : Godot.TranslationServer.TranslationServer);

   function Pseudolocalize
     (Self    : Godot.TranslationServer.TranslationServer;
      Message : Godot.StringName) return Godot.StringName;

   --  The methods above, called on the Singleton.
   procedure Set_Locale (Locale : Godot.GString);
   function Get_Locale return Godot.GString;
   function Get_Tool_Locale return Godot.GString;
   function Compare_Locales (Locale_A : Godot.GString; Locale_B : Godot.GString) return Integer;
   function Standardize_Locale (Locale : Godot.GString; Add_Defaults : Boolean := False) return Godot.GString;
   function Get_All_Languages return Godot.PackedStringArray;
   function Get_Language_Name (Language : Godot.GString) return Godot.GString;
   function Get_All_Scripts return Godot.PackedStringArray;
   function Get_Script_Name (Script : Godot.GString) return Godot.GString;
   function Get_All_Countries return Godot.PackedStringArray;
   function Get_Country_Name (Country : Godot.GString) return Godot.GString;
   function Get_Locale_Name (Locale : Godot.GString) return Godot.GString;
   function Get_Plural_Rules (Locale : Godot.GString) return Godot.GString;
   function Translate (Message : Godot.StringName; Context : Godot.StringName := "") return Godot.StringName;
   function Translate_Plural
     (Message        : Godot.StringName;
      Plural_Message : Godot.StringName;
      N              : Integer;
      Context        : Godot.StringName := "") return Godot.StringName;
   procedure Add_Translation (Translation_Value : Godot.Translation.Translation'Class);
   procedure Remove_Translation (Translation_Value : Godot.Translation.Translation'Class);
   function Get_Translation_Object (Locale : Godot.GString) return Godot.Translation.Translation'Class;
   function Get_Translations return Godot.GArray;
   function Find_Translations (Locale : Godot.GString; Exact : Boolean) return Godot.GArray;
   function Has_Translation_For_Locale (Locale : Godot.GString; Exact : Boolean) return Boolean;
   function Has_Translation (Translation_Value : Godot.Translation.Translation'Class) return Boolean;
   function Has_Domain (Domain : Godot.StringName) return Boolean;
   function Get_Or_Add_Domain (Domain : Godot.StringName) return Godot.TranslationDomain.TranslationDomain'Class;
   procedure Remove_Domain (Domain : Godot.StringName);
   procedure Clear;
   function Get_Loaded_Locales return Godot.PackedStringArray;
   function Format_Number (Number : Godot.GString; Locale : Godot.GString) return Godot.GString;
   function Get_Percent_Sign (Locale : Godot.GString) return Godot.GString;
   function Parse_Number (Number : Godot.GString; Locale : Godot.GString) return Godot.GString;
   function Is_Pseudolocalization_Enabled return Boolean;
   procedure Set_Pseudolocalization_Enabled (Enabled : Boolean);
   procedure Reload_Pseudolocalization;
   function Pseudolocalize (Message : Godot.StringName) return Godot.StringName;

   --  Make Extended, an Ada type derived from TranslationServer, a new Godot class named Name. Give the
   --  procedures that override Godot's virtual methods (Ready => My_Ready'Access...); leave out the others.
   --  Instantiate at library level, and call Register when your library initializes at the Scene level (on the
   --  main thread).
   --  Runs_In_Editor: run the class's code in the editor too, as GDScript's @tool does.
   generic
      type Extended is new Godot.TranslationServer.TranslationServer with private;
      Name : Standard.String;
      Runs_In_Editor : Boolean := False;
      --  Every notification the object receives, as _notification in GDScript: What is one of the
      --  NOTIFICATION_ constants of this class and its ancestors, such as NOTIFICATION_READY.
      Notification : access procedure (Self : in out Extended; What : Integer) := null;
   package Extension is

      procedure Register;

      --  Add a signal to the class, as the signal keyword in GDScript. Call after Register.
      procedure Add_Signal
        (Signal    : Standard.String;
         Arguments : Godot.Signals.Argument_List := Godot.Signals.NO_ARGUMENTS);

      type Method is access procedure (Self : in out Extended; Arguments : Godot.Variant_Array);

      --  A Callable running Call on Self, for Connect and anything else taking a Callable. It is tied to
      --  Self: when Self's engine object is freed, Godot disconnects it from every signal.
      function To_Callable (Self : Extended; Call : not null Method) return Godot.Callable;

      --  Add Call as the method Method_Name of the class, for GDScript, Object.Call, signals connected in the
      --  editor and AnimationPlayer method tracks. Arguments name and type its arguments (TYPE_NIL: any
      --  Variant); Godot refuses a call with another number of arguments, or with one it cannot convert to
      --  the declared type. Defaults are the values of the last Defaults'Length arguments when a call leaves
      --  them out, as in GDScript's func jump (height := 2.0). Call after Register.
      procedure Add_Method
        (Method_Name : Standard.String;
         Call        : not null Method;
         Arguments   : Godot.Signals.Argument_List := Godot.Signals.NO_ARGUMENTS;
         Defaults    : Godot.Variant_Array := Godot.NO_VARIANTS);

      type Function_Method is access procedure
        (Self : in out Extended; Arguments : Godot.Variant_Array; Result : in out Godot.Variant);

      --  The same for a method giving a value of type Result (TYPE_NIL: any Variant), which Call sets.
      procedure Add_Method
        (Method_Name : Standard.String;
         Call        : not null Function_Method;
         Arguments   : Godot.Signals.Argument_List := Godot.Signals.NO_ARGUMENTS;
         Result      : Godot.Variant_Type := Godot.TYPE_NIL;
         Defaults    : Godot.Variant_Array := Godot.NO_VARIANTS);

      --  Static methods, as static func in GDScript: called on the class (AdaPlayer.make ()), with no object.
      procedure Add_Static_Method
        (Method_Name : Standard.String;
         Call        : not null Godot.Callables.Procedure_Access;
         Arguments   : Godot.Signals.Argument_List := Godot.Signals.NO_ARGUMENTS;
         Defaults    : Godot.Variant_Array := Godot.NO_VARIANTS);

      procedure Add_Static_Method
        (Method_Name : Standard.String;
         Call        : not null Godot.Callables.Function_Access;
         Arguments   : Godot.Signals.Argument_List := Godot.Signals.NO_ARGUMENTS;
         Result      : Godot.Variant_Type := Godot.TYPE_NIL;
         Defaults    : Godot.Variant_Array := Godot.NO_VARIANTS);

      type Getter is access function (Self : Extended) return Godot.Variant;
      type Setter is access procedure (Self : in out Extended; Value : Godot.Variant);

      --  Add the property Property of type Kind, read by Get and written by Set (null: read-only), as
      --  @export does in GDScript. It is registered with the methods get_<Property> and set_<Property>. The
      --  inspector shows it and scenes save it, as Usage says; Hint and Hint_String refine how the editor
      --  edits it (PROPERTY_HINT_RANGE with "0,100,1" for @export_range (0, 100, 1)). Call after Register.
      procedure Add_Property
        (Property    : Standard.String;
         Kind        : Godot.Variant_Type;
         Get         : not null Getter;
         Set         : Setter := null;
         Hint        : Godot.Global_Scope.PropertyHint := Godot.Global_Scope.PROPERTY_HINT_NONE;
         Hint_String : Standard.String := "";
         Usage       : Godot.Global_Scope.PropertyUsageFlags := Godot.Global_Scope.PROPERTY_USAGE_DEFAULT);

      --  The Ada object of Item, or null if Item is not an instance of this class. It lives as long as the
      --  engine object: use it only while a wrapper such as Item keeps that alive, and not once another
      --  thread may have freed the object.
      function Get (Item : Godot.Wrapper'Class) return access Extended;

      --  Typed forms of Add_Property and Add_Method, for Ada values instead of Variants. A Value, Argument_N
      --  or Result_Type needs To_Variant and From_Variant, which default to the ones visible where you
      --  instantiate (Godot has them for Boolean, Long_Long_Integer, Long_Float, String, Wrapper'Class and
      --  the built-ins); Kind, Kind_N and Result_Kind are their Variant_Type. Instantiate at library level:
      --
      --     function Speed (Self : Player) return Long_Float is (Self.Speed);
      --     procedure Set_Speed (Self : in out Player; Value : Long_Float);
      --     package Speed_Property is new Player_Class.Typed_Property
      --       (Long_Float, TYPE_FLOAT, Speed, Set_Speed);
      --     function Jump (Self : in out Player; Height : Long_Float) return Boolean;
      --     package Jump_Method is new Player_Class.Function_1
      --       (Long_Float, TYPE_FLOAT, Boolean, TYPE_BOOL, Jump);
      --     ...  after Register: Speed_Property.Add ("speed"); Jump_Method.Add ("jump", "height");
      --
      --  More arguments, defaults and static methods take the Variant forms.
      generic
         type Value (<>) is private;
         Kind : Godot.Variant_Type;
         with function Get (Self : Extended) return Value;
         with procedure Set (Self : in out Extended; Item : Value);
         with function To_Variant (Item : Value) return Godot.Variant is <>;
         with function From_Variant (Item : Godot.Variant) return Value is <>;
      package Typed_Property is
         procedure Add
           (Property    : Standard.String;
            Hint        : Godot.Global_Scope.PropertyHint := Godot.Global_Scope.PROPERTY_HINT_NONE;
            Hint_String : Standard.String := "";
            Usage       : Godot.Global_Scope.PropertyUsageFlags := Godot.Global_Scope.PROPERTY_USAGE_DEFAULT);
      end Typed_Property;

      generic
         type Result_Type (<>) is private;
         Result_Kind : Godot.Variant_Type;
         with function Call (Self : in out Extended) return Result_Type;
         with function To_Variant (Item : Result_Type) return Godot.Variant is <>;
      package Function_0 is
         procedure Add (Method_Name : Standard.String);
      end Function_0;

      generic
         type Argument_1 (<>) is private;
         Kind_1 : Godot.Variant_Type;
         type Result_Type (<>) is private;
         Result_Kind : Godot.Variant_Type;
         with function Call (Self : in out Extended; Item_1 : Argument_1) return Result_Type;
         with function From_Variant (Item : Godot.Variant) return Argument_1 is <>;
         with function To_Variant (Item : Result_Type) return Godot.Variant is <>;
      package Function_1 is
         procedure Add (Method_Name : Standard.String; Name_1 : Standard.String := "arg_1");
      end Function_1;

      generic
         type Argument_1 (<>) is private;
         Kind_1 : Godot.Variant_Type;
         type Argument_2 (<>) is private;
         Kind_2 : Godot.Variant_Type;
         type Result_Type (<>) is private;
         Result_Kind : Godot.Variant_Type;
         with function Call (Self : in out Extended; Item_1 : Argument_1; Item_2 : Argument_2) return Result_Type;
         with function From_Variant (Item : Godot.Variant) return Argument_1 is <>;
         with function From_Variant (Item : Godot.Variant) return Argument_2 is <>;
         with function To_Variant (Item : Result_Type) return Godot.Variant is <>;
      package Function_2 is
         procedure Add (Method_Name : Standard.String; Name_1 : Standard.String := "arg_1"; Name_2 : Standard.String :=
           "arg_2");
      end Function_2;

      generic
         with procedure Call (Self : in out Extended);
      package Procedure_0 is
         procedure Add (Method_Name : Standard.String);
      end Procedure_0;

      generic
         type Argument_1 (<>) is private;
         Kind_1 : Godot.Variant_Type;
         with procedure Call (Self : in out Extended; Item_1 : Argument_1);
         with function From_Variant (Item : Godot.Variant) return Argument_1 is <>;
      package Procedure_1 is
         procedure Add (Method_Name : Standard.String; Name_1 : Standard.String := "arg_1");
      end Procedure_1;

      generic
         type Argument_1 (<>) is private;
         Kind_1 : Godot.Variant_Type;
         type Argument_2 (<>) is private;
         Kind_2 : Godot.Variant_Type;
         with procedure Call (Self : in out Extended; Item_1 : Argument_1; Item_2 : Argument_2);
         with function From_Variant (Item : Godot.Variant) return Argument_1 is <>;
         with function From_Variant (Item : Godot.Variant) return Argument_2 is <>;
      package Procedure_2 is
         procedure Add (Method_Name : Standard.String; Name_1 : Standard.String := "arg_1"; Name_2 : Standard.String :=
           "arg_2");
      end Procedure_2;

   end Extension;

private

   --  Tell the runtime about this class, as the package elaborates.
   procedure Register;

end Godot.TranslationServer;
