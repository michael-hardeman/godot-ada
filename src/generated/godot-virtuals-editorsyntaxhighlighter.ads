--  GENERATED from extension_api.json by tools/generate.py. DO NOT EDIT.
--  Regenerate with: make generate

with Godot.EditorSyntaxHighlighter;
with System;

--  Calls from the engine to the Ada procedures overriding the virtual methods of EditorSyntaxHighlighter.
package Godot.Virtuals.EditorSyntaxHighlighter is

   pragma Warnings (Off, "unit*is not referenced");

   generic
      type Extended is new Godot.EditorSyntaxHighlighter.EditorSyntaxHighlighter with private;
      Callback :
        access function
          (Self : in out Extended)
          return Godot.GString;
   procedure Get_Name (Instance, Arguments, Result : System.Address);

   generic
      type Extended is new Godot.EditorSyntaxHighlighter.EditorSyntaxHighlighter with private;
      Callback :
        access function
          (Self : in out Extended)
          return Godot.PackedStringArray;
   procedure Get_Supported_Languages (Instance, Arguments, Result : System.Address);

   generic
      type Extended is new Godot.EditorSyntaxHighlighter.EditorSyntaxHighlighter with private;
      Callback :
        access function
          (Self : in out Extended)
          return Godot.EditorSyntaxHighlighter.EditorSyntaxHighlighter'Class;
   procedure Create (Instance, Arguments, Result : System.Address);

end Godot.Virtuals.EditorSyntaxHighlighter;
