--  GENERATED from extension_api.json by tools/generate.py. DO NOT EDIT.
--  Regenerate with: make generate

with Godot.EditorTranslationParserPlugin;
with System;

--  Calls from the engine to the Ada procedures overriding the virtual methods of EditorTranslationParserPlugin.
package Godot.Virtuals.EditorTranslationParserPlugin is

   pragma Warnings (Off, "unit*is not referenced");

   generic
      type Extended is new Godot.EditorTranslationParserPlugin.EditorTranslationParserPlugin with private;
      Callback :
        access function
          (Self : in out Extended;
           Path : Godot.GString)
          return Godot.GArray;
   procedure Parse_File (Instance, Arguments, Result : System.Address);

   generic
      type Extended is new Godot.EditorTranslationParserPlugin.EditorTranslationParserPlugin with private;
      Callback :
        access function
          (Self : in out Extended)
          return Godot.PackedStringArray;
   procedure Get_Recognized_Extensions (Instance, Arguments, Result : System.Address);

   generic
      type Extended is new Godot.EditorTranslationParserPlugin.EditorTranslationParserPlugin with private;
      Callback :
        access function
          (Self    : in out Extended;
           Strings : Godot.GArray)
          return Godot.GArray;
   procedure Customize_Strings (Instance, Arguments, Result : System.Address);

end Godot.Virtuals.EditorTranslationParserPlugin;
