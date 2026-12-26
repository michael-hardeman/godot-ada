--  GENERATED from extension_api.json by tools/generate.py. DO NOT EDIT.
--  Regenerate with: make generate

with Godot.EditorSyntaxHighlighter;

package Godot.GDScriptSyntaxHighlighter is

   type GDScriptSyntaxHighlighter is new Godot.EditorSyntaxHighlighter.EditorSyntaxHighlighter with null record;

   --  A new GDScriptSyntaxHighlighter, like GDScriptSyntaxHighlighter.new () in GDScript.
   function Create return GDScriptSyntaxHighlighter'Class;

   --  Make Extended, an Ada type derived from GDScriptSyntaxHighlighter, a new Godot class named Name. Give the
   --  procedures that override Godot's virtual methods (Ready => My_Ready'Access...); leave out the others.
   --  Instantiate at library level, and call Register when your library initializes at the Scene level.
   --  Runs_In_Editor: run the class's code in the editor too, as GDScript's @tool does.
   generic
      type Extended is new Godot.GDScriptSyntaxHighlighter.GDScriptSyntaxHighlighter with private;
      Name : Standard.String;
      Runs_In_Editor : Boolean := False;
      Get_Name :
        access function
          (Self : in out Extended)
          return Godot.GString := null;
      Get_Supported_Languages :
        access function
          (Self : in out Extended)
          return Godot.PackedStringArray := null;
      Create :
        access function
          (Self : in out Extended)
          return Godot.EditorSyntaxHighlighter.EditorSyntaxHighlighter'Class := null;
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

end Godot.GDScriptSyntaxHighlighter;
