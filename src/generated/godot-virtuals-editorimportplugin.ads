--  GENERATED from extension_api.json by tools/generate.py. DO NOT EDIT.
--  Regenerate with: make generate

with Godot.EditorImportPlugin;
with Godot.Global_Scope;
with System;

--  Calls from the engine to the Ada procedures overriding the virtual methods of EditorImportPlugin.
package Godot.Virtuals.EditorImportPlugin is

   pragma Warnings (Off, "unit*is not referenced");

   generic
      type Extended is new Godot.EditorImportPlugin.EditorImportPlugin with private;
      Callback :
        access function
          (Self : in out Extended)
          return Godot.GString;
   procedure Get_Importer_Name (Instance, Arguments, Result : System.Address);

   generic
      type Extended is new Godot.EditorImportPlugin.EditorImportPlugin with private;
      Callback :
        access function
          (Self : in out Extended)
          return Godot.GString;
   procedure Get_Visible_Name (Instance, Arguments, Result : System.Address);

   generic
      type Extended is new Godot.EditorImportPlugin.EditorImportPlugin with private;
      Callback :
        access function
          (Self : in out Extended)
          return Integer;
   procedure Get_Preset_Count (Instance, Arguments, Result : System.Address);

   generic
      type Extended is new Godot.EditorImportPlugin.EditorImportPlugin with private;
      Callback :
        access function
          (Self         : in out Extended;
           Preset_Index : Integer)
          return Godot.GString;
   procedure Get_Preset_Name (Instance, Arguments, Result : System.Address);

   generic
      type Extended is new Godot.EditorImportPlugin.EditorImportPlugin with private;
      Callback :
        access function
          (Self : in out Extended)
          return Godot.PackedStringArray;
   procedure Get_Recognized_Extensions (Instance, Arguments, Result : System.Address);

   generic
      type Extended is new Godot.EditorImportPlugin.EditorImportPlugin with private;
      Callback :
        access function
          (Self         : in out Extended;
           Path         : Godot.GString;
           Preset_Index : Integer)
          return Godot.GArray;
   procedure Get_Import_Options (Instance, Arguments, Result : System.Address);

   generic
      type Extended is new Godot.EditorImportPlugin.EditorImportPlugin with private;
      Callback :
        access function
          (Self : in out Extended)
          return Godot.GString;
   procedure Get_Save_Extension (Instance, Arguments, Result : System.Address);

   generic
      type Extended is new Godot.EditorImportPlugin.EditorImportPlugin with private;
      Callback :
        access function
          (Self : in out Extended)
          return Godot.GString;
   procedure Get_Resource_Type (Instance, Arguments, Result : System.Address);

   generic
      type Extended is new Godot.EditorImportPlugin.EditorImportPlugin with private;
      Callback :
        access function
          (Self : in out Extended)
          return Float;
   procedure Get_Priority (Instance, Arguments, Result : System.Address);

   generic
      type Extended is new Godot.EditorImportPlugin.EditorImportPlugin with private;
      Callback :
        access function
          (Self : in out Extended)
          return Integer;
   procedure Get_Import_Order (Instance, Arguments, Result : System.Address);

   generic
      type Extended is new Godot.EditorImportPlugin.EditorImportPlugin with private;
      Callback :
        access function
          (Self : in out Extended)
          return Integer;
   procedure Get_Format_Version (Instance, Arguments, Result : System.Address);

   generic
      type Extended is new Godot.EditorImportPlugin.EditorImportPlugin with private;
      Callback :
        access function
          (Self        : in out Extended;
           Path        : Godot.GString;
           Option_Name : Godot.StringName;
           Options     : Godot.Dictionary)
          return Boolean;
   procedure Get_Option_Visibility (Instance, Arguments, Result : System.Address);

   generic
      type Extended is new Godot.EditorImportPlugin.EditorImportPlugin with private;
      Callback :
        access function
          (Self              : in out Extended;
           Source_File       : Godot.GString;
           Save_Path         : Godot.GString;
           Options           : Godot.Dictionary;
           Platform_Variants : Godot.GArray;
           Gen_Files         : Godot.GArray)
          return Godot.Global_Scope.Error;
   procedure Import (Instance, Arguments, Result : System.Address);

   generic
      type Extended is new Godot.EditorImportPlugin.EditorImportPlugin with private;
      Callback :
        access function
          (Self : in out Extended)
          return Boolean;
   procedure Can_Import_Threaded (Instance, Arguments, Result : System.Address);

end Godot.Virtuals.EditorImportPlugin;
