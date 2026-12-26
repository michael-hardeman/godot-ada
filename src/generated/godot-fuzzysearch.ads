--  GENERATED from extension_api.json by tools/generate.py. DO NOT EDIT.
--  Regenerate with: make generate

with Godot.RefCounted;
limited with Godot.FuzzySearchMatch;

package Godot.FuzzySearch is

   type FuzzySearch is new Godot.RefCounted.RefCounted with null record;

   --  A new FuzzySearch, like FuzzySearch.new () in GDScript.
   function Create return FuzzySearch'Class;

   procedure Set_Start_Offset (Self : Godot.FuzzySearch.FuzzySearch; Start_Offset : Integer);

   function Get_Start_Offset (Self : Godot.FuzzySearch.FuzzySearch) return Integer;

   procedure Set_Max_Results (Self : Godot.FuzzySearch.FuzzySearch; Max_Results : Integer);

   function Get_Max_Results (Self : Godot.FuzzySearch.FuzzySearch) return Integer;

   procedure Set_Max_Misses (Self : Godot.FuzzySearch.FuzzySearch; Max_Misses : Integer);

   function Get_Max_Misses (Self : Godot.FuzzySearch.FuzzySearch) return Integer;

   procedure Set_Use_Exact_Tokens (Self : Godot.FuzzySearch.FuzzySearch; Use_Exact_Tokens : Boolean);

   function Get_Use_Exact_Tokens (Self : Godot.FuzzySearch.FuzzySearch) return Boolean;

   procedure Set_Case_Sensitive (Self : Godot.FuzzySearch.FuzzySearch; Case_Sensitive : Boolean);

   function Get_Case_Sensitive (Self : Godot.FuzzySearch.FuzzySearch) return Boolean;

   procedure Set_Filter_Low_Scores (Self : Godot.FuzzySearch.FuzzySearch; Filter_Low_Scores : Boolean);

   function Get_Filter_Low_Scores (Self : Godot.FuzzySearch.FuzzySearch) return Boolean;

   procedure Set_Filter_Factor (Self : Godot.FuzzySearch.FuzzySearch; Filter_Factor : Float);

   function Get_Filter_Factor (Self : Godot.FuzzySearch.FuzzySearch) return Float;

   procedure Set_Filter_Cutoff (Self : Godot.FuzzySearch.FuzzySearch; Filter_Cutoff : Float);

   function Get_Filter_Cutoff (Self : Godot.FuzzySearch.FuzzySearch) return Float;

   function Search
     (Self   : Godot.FuzzySearch.FuzzySearch;
      Query  : Godot.GString;
      Target : Godot.GString) return Godot.FuzzySearchMatch.FuzzySearchMatch'Class;

   function Search_All
     (Self    : Godot.FuzzySearch.FuzzySearch;
      Query   : Godot.GString;
      Targets : Godot.PackedStringArray) return Godot.GArray;

   --  Make Extended, an Ada type derived from FuzzySearch, a new Godot class named Name. Give the procedures
   --  that override Godot's virtual methods (Ready => My_Ready'Access...); leave out the others. Instantiate at
   --  library level, and call Register when your library initializes at the Scene level.
   --  Runs_In_Editor: run the class's code in the editor too, as GDScript's @tool does.
   generic
      type Extended is new Godot.FuzzySearch.FuzzySearch with private;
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

end Godot.FuzzySearch;
