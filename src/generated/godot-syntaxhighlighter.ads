--  GENERATED from extension_api.json by tools/generate.py. DO NOT EDIT.
--  Regenerate with: make generate

with Godot.Resource;
limited with Godot.TextEdit;

package Godot.SyntaxHighlighter is

   type SyntaxHighlighter is new Godot.Resource.Resource with null record;

   --  A new SyntaxHighlighter, like SyntaxHighlighter.new () in GDScript.
   function Create return SyntaxHighlighter'Class;

   function Get_Line_Syntax_Highlighting
     (Self : Godot.SyntaxHighlighter.SyntaxHighlighter;
      Line : Integer) return Godot.Dictionary;

   procedure Update_Cache (Self : Godot.SyntaxHighlighter.SyntaxHighlighter);

   procedure Clear_Highlighting_Cache (Self : Godot.SyntaxHighlighter.SyntaxHighlighter);

   function Get_Text_Edit (Self : Godot.SyntaxHighlighter.SyntaxHighlighter) return Godot.TextEdit.TextEdit'Class;

   --  Make Extended, an Ada type derived from SyntaxHighlighter, a new Godot class named Name. Give the
   --  procedures that override Godot's virtual methods (Ready => My_Ready'Access...); leave out the others.
   --  Instantiate at library level, and call Register when your library initializes at the Scene level.
   --  Runs_In_Editor: run the class's code in the editor too, as GDScript's @tool does.
   generic
      type Extended is new Godot.SyntaxHighlighter.SyntaxHighlighter with private;
      Name : Standard.String;
      Runs_In_Editor : Boolean := False;
      Get_Line_Syntax_Highlighting :
        access function
          (Self : in out Extended;
           Line : Integer)
          return Godot.Dictionary := null;
      Clear_Highlighting_Cache :
        access procedure
          (Self : in out Extended) := null;
      Update_Cache :
        access procedure
          (Self : in out Extended) := null;
      Setup_Local_To_Scene :
        access procedure
          (Self : in out Extended) := null;
      Get_Rid :
        access function
          (Self : in out Extended)
          return Godot.RID := null;
      Reset_State :
        access procedure
          (Self : in out Extended) := null;
      Set_Path_Cache :
        access procedure
          (Self : in out Extended;
           Path : Godot.GString) := null;
   package Extension is

      procedure Register;

      --  The Ada object of Item, or null if Item is not an instance of this class.
      function Get (Item : Godot.Wrapper'Class) return access Extended;

   end Extension;

private

   --  Tell the runtime about this class, as the package elaborates.
   procedure Register;

end Godot.SyntaxHighlighter;
