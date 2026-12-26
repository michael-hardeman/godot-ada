--  GENERATED from extension_api.json by tools/generate.py. DO NOT EDIT.
--  Regenerate with: make generate

with Godot.SyntaxHighlighter;
with System;

--  Calls from the engine to the Ada procedures overriding the virtual methods of SyntaxHighlighter.
package Godot.Virtuals.SyntaxHighlighter is

   pragma Warnings (Off, "unit*is not referenced");

   generic
      type Extended is new Godot.SyntaxHighlighter.SyntaxHighlighter with private;
      Callback :
        access function
          (Self : in out Extended;
           Line : Integer)
          return Godot.Dictionary;
   procedure Get_Line_Syntax_Highlighting (Instance, Arguments, Result : System.Address);

   generic
      type Extended is new Godot.SyntaxHighlighter.SyntaxHighlighter with private;
      Callback :
        access procedure
          (Self : in out Extended);
   procedure Clear_Highlighting_Cache (Instance, Arguments, Result : System.Address);

   generic
      type Extended is new Godot.SyntaxHighlighter.SyntaxHighlighter with private;
      Callback :
        access procedure
          (Self : in out Extended);
   procedure Update_Cache (Instance, Arguments, Result : System.Address);

end Godot.Virtuals.SyntaxHighlighter;
