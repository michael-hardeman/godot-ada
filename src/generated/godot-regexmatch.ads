--  GENERATED from extension_api.json by tools/generate.py. DO NOT EDIT.
--  Regenerate with: make generate

with Godot.RefCounted;

package Godot.RegExMatch is

   type RegExMatch is new Godot.RefCounted.RefCounted with null record;

   --  A new RegExMatch, like RegExMatch.new () in GDScript.
   function Create return RegExMatch'Class;

   function Get_Subject (Self : Godot.RegExMatch.RegExMatch) return Godot.GString;

   function Get_Group_Count (Self : Godot.RegExMatch.RegExMatch) return Integer;

   function Get_Names (Self : Godot.RegExMatch.RegExMatch) return Godot.Dictionary;

   function Get_Strings (Self : Godot.RegExMatch.RegExMatch) return Godot.PackedStringArray;

   function Get_String (Self : Godot.RegExMatch.RegExMatch; Name : Godot.Variant) return Godot.GString;

   function Get_Start (Self : Godot.RegExMatch.RegExMatch; Name : Godot.Variant) return Integer;

   function Get_End (Self : Godot.RegExMatch.RegExMatch; Name : Godot.Variant) return Integer;

   --  Make Extended, an Ada type derived from RegExMatch, a new Godot class named Name. Give the procedures that
   --  override Godot's virtual methods (Ready => My_Ready'Access...); leave out the others. Instantiate at
   --  library level, and call Register when your library initializes at the Scene level.
   --  Runs_In_Editor: run the class's code in the editor too, as GDScript's @tool does.
   generic
      type Extended is new Godot.RegExMatch.RegExMatch with private;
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

end Godot.RegExMatch;
