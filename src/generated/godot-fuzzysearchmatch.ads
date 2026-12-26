--  GENERATED from extension_api.json by tools/generate.py. DO NOT EDIT.
--  Regenerate with: make generate

with Godot.RefCounted;

package Godot.FuzzySearchMatch is

   type FuzzySearchMatch is new Godot.RefCounted.RefCounted with null record;

   --  A new FuzzySearchMatch, like FuzzySearchMatch.new () in GDScript.
   function Create return FuzzySearchMatch'Class;

   procedure Set_Target (Self : Godot.FuzzySearchMatch.FuzzySearchMatch; Target : Godot.GString);

   function Get_Target (Self : Godot.FuzzySearchMatch.FuzzySearchMatch) return Godot.GString;

   procedure Set_Score (Self : Godot.FuzzySearchMatch.FuzzySearchMatch; Score : Integer);

   function Get_Score (Self : Godot.FuzzySearchMatch.FuzzySearchMatch) return Integer;

   procedure Set_Original_Index (Self : Godot.FuzzySearchMatch.FuzzySearchMatch; Original_Index : Integer);

   function Get_Original_Index (Self : Godot.FuzzySearchMatch.FuzzySearchMatch) return Integer;

   function Get_Matched_Substrings (Self : Godot.FuzzySearchMatch.FuzzySearchMatch) return Godot.GArray;

   --  Make Extended, an Ada type derived from FuzzySearchMatch, a new Godot class named Name. Give the
   --  procedures that override Godot's virtual methods (Ready => My_Ready'Access...); leave out the others.
   --  Instantiate at library level, and call Register when your library initializes at the Scene level.
   --  Runs_In_Editor: run the class's code in the editor too, as GDScript's @tool does.
   generic
      type Extended is new Godot.FuzzySearchMatch.FuzzySearchMatch with private;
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

end Godot.FuzzySearchMatch;
