--  GENERATED from extension_api.json by tools/generate.py. DO NOT EDIT.
--  Regenerate with: make generate

with Godot.EditorSceneFormatImporter;
with Godot.Object;
with System;

--  Calls from the engine to the Ada procedures overriding the virtual methods of EditorSceneFormatImporter.
package Godot.Virtuals.EditorSceneFormatImporter is

   pragma Warnings (Off, "unit*is not referenced");

   generic
      type Extended is new Godot.EditorSceneFormatImporter.EditorSceneFormatImporter with private;
      Callback :
        access function
          (Self : in out Extended)
          return Godot.PackedStringArray;
   procedure Get_Extensions (Instance, Arguments, Result : System.Address);

   generic
      type Extended is new Godot.EditorSceneFormatImporter.EditorSceneFormatImporter with private;
      Callback :
        access function
          (Self    : in out Extended;
           Path    : Godot.GString;
           Flags   : Interfaces.Unsigned_32;
           Options : Godot.Dictionary)
          return Godot.Object.Object'Class;
   procedure Import_Scene (Instance, Arguments, Result : System.Address);

   generic
      type Extended is new Godot.EditorSceneFormatImporter.EditorSceneFormatImporter with private;
      Callback :
        access procedure
          (Self : in out Extended;
           Path : Godot.GString);
   procedure Get_Import_Options (Instance, Arguments, Result : System.Address);

   generic
      type Extended is new Godot.EditorSceneFormatImporter.EditorSceneFormatImporter with private;
      Callback :
        access function
          (Self          : in out Extended;
           Path          : Godot.GString;
           For_Animation : Boolean;
           Option        : Godot.GString)
          return Godot.Variant;
   procedure Get_Option_Visibility (Instance, Arguments, Result : System.Address);

end Godot.Virtuals.EditorSceneFormatImporter;
