--  GENERATED from extension_api.json by tools/generate.py. DO NOT EDIT.
--  Regenerate with: make generate

with Godot.Global_Scope;
with Godot.RefCounted;
limited with Godot.RegExMatch;

package Godot.RegEx is

   type RegEx is new Godot.RefCounted.RefCounted with null record;

   --  A new RegEx, like RegEx.new () in GDScript.
   function Create return RegEx'Class;

   function Create_From_String (Pattern : Godot.GString; Show_Error : Boolean := True) return Godot.RegEx.RegEx'Class;

   procedure Clear (Self : Godot.RegEx.RegEx);

   function Compile
     (Self       : Godot.RegEx.RegEx;
      Pattern    : Godot.GString;
      Show_Error : Boolean := True) return Godot.Global_Scope.Error;

   function Search
     (Self      : Godot.RegEx.RegEx;
      Subject   : Godot.GString;
      Offset    : Integer := 0;
      End_Value : Integer := -1) return Godot.RegExMatch.RegExMatch'Class;

   function Search_All
     (Self      : Godot.RegEx.RegEx;
      Subject   : Godot.GString;
      Offset    : Integer := 0;
      End_Value : Integer := -1) return Godot.GArray;

   function Sub
     (Self        : Godot.RegEx.RegEx;
      Subject     : Godot.GString;
      Replacement : Godot.GString;
      All_Value   : Boolean := False;
      Offset      : Integer := 0;
      End_Value   : Integer := -1) return Godot.GString;

   function Is_Valid (Self : Godot.RegEx.RegEx) return Boolean;

   function Get_Pattern (Self : Godot.RegEx.RegEx) return Godot.GString;

   function Get_Group_Count (Self : Godot.RegEx.RegEx) return Integer;

   function Get_Names (Self : Godot.RegEx.RegEx) return Godot.PackedStringArray;

   --  Make Extended, an Ada type derived from RegEx, a new Godot class named Name. Give the procedures that
   --  override Godot's virtual methods (Ready => My_Ready'Access...); leave out the others. Instantiate at
   --  library level, and call Register when your library initializes at the Scene level.
   --  Runs_In_Editor: run the class's code in the editor too, as GDScript's @tool does.
   generic
      type Extended is new Godot.RegEx.RegEx with private;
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

end Godot.RegEx;
