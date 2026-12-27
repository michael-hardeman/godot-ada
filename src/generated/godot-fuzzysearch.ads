--  GENERATED from extension_api.json by tools/generate.py. DO NOT EDIT.
--  Regenerate with: make generate

with Godot.Callables;
with Godot.Classes;
with Godot.Global_Scope;
with Godot.Properties;
with Godot.RefCounted;
with Godot.Signals;
limited with Godot.FuzzySearchMatch;

package Godot.FuzzySearch is

   --  Provides fuzzy string searching and matching capabilities.
   --
   --  The fuzzy search algorithm is designed to find target strings which mostly match a query string while
   --  allowing for breaks, typos, and out of order matches.
   --
   --    var items := ["Potion of Healing", "Greater Health Potion", "Poison Vial"]
   --    var fuzzy := FuzzySearch.new()
   --
   --    for result in fuzzy.search_all("health potion", items):
   --        # Prints "Greater Health Potion", "Potion of Healing"
   --        print(result.target)
   type FuzzySearch is new Godot.RefCounted.RefCounted with null record;

   --  A new FuzzySearch, like FuzzySearch.new () in GDScript.
   function Create return FuzzySearch'Class;

   --  Number of leading characters to omit from matching. For example, this can be used to skip a common prefix
   --  such as res://.
   procedure Set_Start_Offset (Self : Godot.FuzzySearch.FuzzySearch; Start_Offset : Integer);

   --  Number of leading characters to omit from matching. For example, this can be used to skip a common prefix
   --  such as res://.
   function Get_Start_Offset (Self : Godot.FuzzySearch.FuzzySearch) return Integer;

   --  Maximum number of results which can be returned by Search_All.
   procedure Set_Max_Results (Self : Godot.FuzzySearch.FuzzySearch; Max_Results : Integer);

   --  Maximum number of results which can be returned by Search_All.
   function Get_Max_Results (Self : Godot.FuzzySearch.FuzzySearch) return Integer;

   --  Maximum number of non-matched characters in the query before skipping a target as non-matching. This
   --  option is ignored if use_exact_tokens is true.
   procedure Set_Max_Misses (Self : Godot.FuzzySearch.FuzzySearch; Max_Misses : Integer);

   --  Maximum number of non-matched characters in the query before skipping a target as non-matching. This
   --  option is ignored if use_exact_tokens is true.
   function Get_Max_Misses (Self : Godot.FuzzySearch.FuzzySearch) return Integer;

   --  If true, only targets which contain each token as a non-overlapping substring are returned. Gaps and
   --  missed characters are not considered valid matches, but case_sensitive is still used.
   procedure Set_Use_Exact_Tokens (Self : Godot.FuzzySearch.FuzzySearch; Use_Exact_Tokens : Boolean);

   --  If true, only targets which contain each token as a non-overlapping substring are returned. Gaps and
   --  missed characters are not considered valid matches, but case_sensitive is still used.
   function Get_Use_Exact_Tokens (Self : Godot.FuzzySearch.FuzzySearch) return Boolean;

   --  Whether the query character casing should be matched exactly or not.
   procedure Set_Case_Sensitive (Self : Godot.FuzzySearch.FuzzySearch; Case_Sensitive : Boolean);

   --  Whether the query character casing should be matched exactly or not.
   function Get_Case_Sensitive (Self : Godot.FuzzySearch.FuzzySearch) return Boolean;

   --  If true, lower quality matches are not returned by Search_All. The default filtering behavior is tuned to
   --  keep exact matches and reject significantly broken up matches. Setting this to false can potentially
   --  improve results when searching a small number of items.
   procedure Set_Filter_Low_Scores (Self : Godot.FuzzySearch.FuzzySearch; Filter_Low_Scores : Boolean);

   --  If true, lower quality matches are not returned by Search_All. The default filtering behavior is tuned to
   --  keep exact matches and reject significantly broken up matches. Setting this to false can potentially
   --  improve results when searching a small number of items.
   function Get_Filter_Low_Scores (Self : Godot.FuzzySearch.FuzzySearch) return Boolean;

   --  Biases the filtering cutoff score between the average score and max score. Value should be between 0 and
   --  1.
   procedure Set_Filter_Factor (Self : Godot.FuzzySearch.FuzzySearch; Filter_Factor : Float);

   --  Biases the filtering cutoff score between the average score and max score. Value should be between 0 and
   --  1.
   function Get_Filter_Factor (Self : Godot.FuzzySearch.FuzzySearch) return Float;

   --  Minimum score for filtering results returned by Search_All.
   procedure Set_Filter_Cutoff (Self : Godot.FuzzySearch.FuzzySearch; Filter_Cutoff : Float);

   --  Minimum score for filtering results returned by Search_All.
   function Get_Filter_Cutoff (Self : Godot.FuzzySearch.FuzzySearch) return Float;

   --  Searches the Target for Query, returning a FuzzySearchMatch instance on success or null otherwise.
   function Search
     (Self   : Godot.FuzzySearch.FuzzySearch;
      Query  : Godot.GString;
      Target : Godot.GString) return Godot.FuzzySearchMatch.FuzzySearchMatch'Class;

   --  Searches all of Targets for Query and returns up to the top max_results scoring values. The results are
   --  sorted by score in descending order. Low quality results are removed if filter_low_scores is true.
   --  Godot types: the result is Array[FuzzySearchMatch].
   function Search_All
     (Self    : Godot.FuzzySearch.FuzzySearch;
      Query   : Godot.GString;
      Targets : Godot.PackedStringArray) return Godot.GArray;

   --  Make Extended, an Ada type derived from FuzzySearch, a new Godot class named Name. Give the procedures
   --  that override Godot's virtual methods (Ready => My_Ready'Access...); leave out the others. Instantiate at
   --  library level, and call Register when your library initializes at the Scene level (on the main thread).
   --  Runs_In_Editor: run the class's code in the editor too, as GDScript's @tool does.
   generic
      type Extended is new Godot.FuzzySearch.FuzzySearch with private;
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
        (Extended, Name, "FuzzySearch", Runs_In_Editor, Notification, Is_Abstract, Is_Virtual, Icon, Image,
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

end Godot.FuzzySearch;
