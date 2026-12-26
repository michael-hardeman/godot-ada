--  GENERATED from extension_api.json by tools/generate.py. DO NOT EDIT.
--  Regenerate with: make generate

with Godot.EditorFileSystemImportFormatSupportQuery;
with System;

--  Calls from the engine to the Ada procedures overriding the virtual methods of
--  EditorFileSystemImportFormatSupportQuery.
package Godot.Virtuals.EditorFileSystemImportFormatSupportQuery is

   pragma Warnings (Off, "unit*is not referenced");

   generic
      type Extended is new Godot.EditorFileSystemImportFormatSupportQuery.EditorFileSystemImportFormatSupportQuery
        with private;
      Callback :
        access function
          (Self : in out Extended)
          return Boolean;
   procedure Is_Active (Instance, Arguments, Result : System.Address);

   generic
      type Extended is new Godot.EditorFileSystemImportFormatSupportQuery.EditorFileSystemImportFormatSupportQuery
        with private;
      Callback :
        access function
          (Self : in out Extended)
          return Godot.PackedStringArray;
   procedure Get_File_Extensions (Instance, Arguments, Result : System.Address);

   generic
      type Extended is new Godot.EditorFileSystemImportFormatSupportQuery.EditorFileSystemImportFormatSupportQuery
        with private;
      Callback :
        access function
          (Self : in out Extended)
          return Boolean;
   procedure Query (Instance, Arguments, Result : System.Address);

end Godot.Virtuals.EditorFileSystemImportFormatSupportQuery;
