--  GENERATED from extension_api.json by tools/generate.py. DO NOT EDIT.
--  Regenerate with: make generate

with Godot.SyntaxHighlighter;

package Godot.CodeHighlighter is

   type CodeHighlighter is new Godot.SyntaxHighlighter.SyntaxHighlighter with null record;

   --  A new CodeHighlighter, like CodeHighlighter.new () in GDScript.
   function Create return CodeHighlighter'Class;

   procedure Add_Keyword_Color
     (Self        : Godot.CodeHighlighter.CodeHighlighter;
      Keyword     : Godot.GString;
      Color_Value : Godot.Color);

   procedure Remove_Keyword_Color (Self : Godot.CodeHighlighter.CodeHighlighter; Keyword : Godot.GString);

   function Has_Keyword_Color (Self : Godot.CodeHighlighter.CodeHighlighter; Keyword : Godot.GString) return Boolean;

   function Get_Keyword_Color
     (Self    : Godot.CodeHighlighter.CodeHighlighter;
      Keyword : Godot.GString) return Godot.Color;

   procedure Set_Keyword_Colors (Self : Godot.CodeHighlighter.CodeHighlighter; Keywords : Godot.Dictionary);

   procedure Clear_Keyword_Colors (Self : Godot.CodeHighlighter.CodeHighlighter);

   function Get_Keyword_Colors (Self : Godot.CodeHighlighter.CodeHighlighter) return Godot.Dictionary;

   procedure Add_Member_Keyword_Color
     (Self           : Godot.CodeHighlighter.CodeHighlighter;
      Member_Keyword : Godot.GString;
      Color_Value    : Godot.Color);

   procedure Remove_Member_Keyword_Color
     (Self           : Godot.CodeHighlighter.CodeHighlighter;
      Member_Keyword : Godot.GString);

   function Has_Member_Keyword_Color
     (Self           : Godot.CodeHighlighter.CodeHighlighter;
      Member_Keyword : Godot.GString) return Boolean;

   function Get_Member_Keyword_Color
     (Self           : Godot.CodeHighlighter.CodeHighlighter;
      Member_Keyword : Godot.GString) return Godot.Color;

   procedure Set_Member_Keyword_Colors
     (Self           : Godot.CodeHighlighter.CodeHighlighter;
      Member_Keyword : Godot.Dictionary);

   procedure Clear_Member_Keyword_Colors (Self : Godot.CodeHighlighter.CodeHighlighter);

   function Get_Member_Keyword_Colors (Self : Godot.CodeHighlighter.CodeHighlighter) return Godot.Dictionary;

   procedure Add_Color_Region
     (Self        : Godot.CodeHighlighter.CodeHighlighter;
      Start_Key   : Godot.GString;
      End_Key     : Godot.GString;
      Color_Value : Godot.Color;
      Line_Only   : Boolean := False);

   procedure Remove_Color_Region (Self : Godot.CodeHighlighter.CodeHighlighter; Start_Key : Godot.GString);

   function Has_Color_Region (Self : Godot.CodeHighlighter.CodeHighlighter; Start_Key : Godot.GString) return Boolean;

   procedure Set_Color_Regions (Self : Godot.CodeHighlighter.CodeHighlighter; Color_Regions : Godot.Dictionary);

   procedure Clear_Color_Regions (Self : Godot.CodeHighlighter.CodeHighlighter);

   function Get_Color_Regions (Self : Godot.CodeHighlighter.CodeHighlighter) return Godot.Dictionary;

   procedure Set_Function_Color (Self : Godot.CodeHighlighter.CodeHighlighter; Color_Value : Godot.Color);

   function Get_Function_Color (Self : Godot.CodeHighlighter.CodeHighlighter) return Godot.Color;

   procedure Set_Number_Color (Self : Godot.CodeHighlighter.CodeHighlighter; Color_Value : Godot.Color);

   function Get_Number_Color (Self : Godot.CodeHighlighter.CodeHighlighter) return Godot.Color;

   procedure Set_Symbol_Color (Self : Godot.CodeHighlighter.CodeHighlighter; Color_Value : Godot.Color);

   function Get_Symbol_Color (Self : Godot.CodeHighlighter.CodeHighlighter) return Godot.Color;

   procedure Set_Member_Variable_Color (Self : Godot.CodeHighlighter.CodeHighlighter; Color_Value : Godot.Color);

   function Get_Member_Variable_Color (Self : Godot.CodeHighlighter.CodeHighlighter) return Godot.Color;

   --  Make Extended, an Ada type derived from CodeHighlighter, a new Godot class named Name. Give the procedures
   --  that override Godot's virtual methods (Ready => My_Ready'Access...); leave out the others. Instantiate at
   --  library level, and call Register when your library initializes at the Scene level.
   --  Runs_In_Editor: run the class's code in the editor too, as GDScript's @tool does.
   generic
      type Extended is new Godot.CodeHighlighter.CodeHighlighter with private;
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

end Godot.CodeHighlighter;
