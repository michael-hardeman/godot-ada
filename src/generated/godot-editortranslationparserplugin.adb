--  GENERATED from extension_api.json by tools/generate.py. DO NOT EDIT.
--  Regenerate with: make generate

with Godot.Runtime;
with Godot.Virtuals;
with Interfaces;
with System;
with Ada.Unchecked_Deallocation;
with System.Address_To_Access_Conversions;
with Godot.Registry;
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
        EditorTranslationParserPlugin'Tag, Counted => True));
   end Create;

   package body Extension is

      package Conversions is new System.Address_To_Access_Conversions (Extended);
      procedure Deallocate is new Ada.Unchecked_Deallocation (Extended, Conversions.Object_Pointer);

      Class : Registry.Class_Access;

      function New_Instance (Object : System.Address) return System.Address is
         Instance : constant Conversions.Object_Pointer := new Extended;
      begin
         Godot.Wrapper (Instance.all).Handle := Object;
         return Conversions.To_Address (Instance);
      end New_Instance;

      procedure Free_Instance (Instance : System.Address) is
         Pointer : Conversions.Object_Pointer := Conversions.To_Pointer (Instance);
      begin
         Godot.Wrapper (Pointer.all).Handle := System.Null_Address;
         Deallocate (Pointer);
      end Free_Instance;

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
         Class := Registry.New_Class (Name, "EditorTranslationParserPlugin", New_Instance'Unrestricted_Access,
           Free_Instance'Unrestricted_Access, Runs_In_Editor);
         if Parse_File /= null then
            Registry.Add_Virtual (Class, "_parse_file", Parse_File_Thunk'Unrestricted_Access);
         end if;
         if Get_Recognized_Extensions /= null then
            Registry.Add_Virtual (Class, "_get_recognized_extensions",
              Get_Recognized_Extensions_Thunk'Unrestricted_Access);
         end if;
         if Customize_Strings /= null then
            Registry.Add_Virtual (Class, "_customize_strings", Customize_Strings_Thunk'Unrestricted_Access);
         end if;
         Registry.Register (Class);
      end Register;

      function Get (Item : Godot.Wrapper'Class) return access Extended is
        (Conversions.To_Pointer (Registry.Instance_Of (Godot.Handle (Item), Class)));

   end Extension;

   procedure Register is
   begin
      Runtime.Register_Class ("EditorTranslationParserPlugin",
        Godot.EditorTranslationParserPlugin.EditorTranslationParserPlugin'Tag, Make'Access);
   end Register;

begin
   Register;
end Godot.EditorTranslationParserPlugin;
