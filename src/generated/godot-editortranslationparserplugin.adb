--  GENERATED from extension_api.json by tools/generate.py. DO NOT EDIT.
--  Regenerate with: make generate

with Godot.Runtime;
with Godot.Virtuals;
with Interfaces;
with System;
with Godot.Virtuals.EditorTranslationParserPlugin;

package body Godot.EditorTranslationParserPlugin is

   pragma Warnings (Off, "use clause for type*");
   use type Interfaces.Integer_64;
   use type Interfaces.Unsigned_8;
   pragma Warnings (On, "use clause for type*");

   function Make (Handle : System.Address; Counted : Boolean) return Godot.Wrapper'Class is
   begin
      return Result : Godot.EditorTranslationParserPlugin.EditorTranslationParserPlugin do
         Godot.Wrapper (Result).Handle := Handle;
         Godot.Wrapper (Result).Counted := Counted;
      end return;
   end Make;

   function Create return EditorTranslationParserPlugin'Class is
   begin
      return EditorTranslationParserPlugin'Class (Runtime.Construct_Object ("EditorTranslationParserPlugin",
        EditorTranslationParserPlugin'Tag));
   end Create;

   package body Extension is

      pragma Warnings (Off, "*is not modified, could be declared constant");
      Parse_File_Callback :
        access function
          (Self : in out Extended;
           Path : Godot.GString)
          return Godot.GArray := Parse_File;
      procedure Parse_File_Thunk
        is new Godot.Virtuals.EditorTranslationParserPlugin.Parse_File
          (Extended, Parse_File_Callback);
      Get_Recognized_Extensions_Callback :
        access function
          (Self : in out Extended)
          return Godot.PackedStringArray := Get_Recognized_Extensions;
      procedure Get_Recognized_Extensions_Thunk
        is new Godot.Virtuals.EditorTranslationParserPlugin.Get_Recognized_Extensions
          (Extended, Get_Recognized_Extensions_Callback);
      Customize_Strings_Callback :
        access function
          (Self    : in out Extended;
           Strings : Godot.GArray)
          return Godot.GArray := Customize_Strings;
      procedure Customize_Strings_Thunk
        is new Godot.Virtuals.EditorTranslationParserPlugin.Customize_Strings
          (Extended, Customize_Strings_Callback);
      pragma Warnings (On, "*is not modified, could be declared constant");

      procedure Register is
      begin
         Shared.Start_Class;
         if Parse_File /= null then
            Shared.Add_Virtual ("_parse_file", Parse_File_Thunk'Unrestricted_Access);
         end if;
         if Get_Recognized_Extensions /= null then
            Shared.Add_Virtual ("_get_recognized_extensions", Get_Recognized_Extensions_Thunk'Unrestricted_Access);
         end if;
         if Customize_Strings /= null then
            Shared.Add_Virtual ("_customize_strings", Customize_Strings_Thunk'Unrestricted_Access);
         end if;
         Shared.Finish_Class;
      end Register;

   end Extension;

   procedure Register is
   begin
      Runtime.Register_Class ("EditorTranslationParserPlugin",
        Godot.EditorTranslationParserPlugin.EditorTranslationParserPlugin'Tag, Make'Access, Counted => True);
   end Register;

begin
   Register;
end Godot.EditorTranslationParserPlugin;
