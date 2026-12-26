--  GENERATED from extension_api.json by tools/generate.py. DO NOT EDIT.
--  Regenerate with: make generate

with Godot.EditorExportPlatform;
with Godot.EditorExportPlatformExtension;
with Godot.EditorExportPreset;
with Godot.Global_Scope;
with Godot.Texture2D;
with System;

--  Calls from the engine to the Ada procedures overriding the virtual methods of EditorExportPlatformExtension.
package Godot.Virtuals.EditorExportPlatformExtension is

   pragma Warnings (Off, "unit*is not referenced");

   generic
      type Extended is new Godot.EditorExportPlatformExtension.EditorExportPlatformExtension with private;
      Callback :
        access function
          (Self   : in out Extended;
           Preset : Godot.EditorExportPreset.EditorExportPreset'Class)
          return Godot.PackedStringArray;
   procedure Get_Preset_Features (Instance, Arguments, Result : System.Address);

   generic
      type Extended is new Godot.EditorExportPlatformExtension.EditorExportPlatformExtension with private;
      Callback :
        access function
          (Self : in out Extended;
           Path : Godot.GString)
          return Boolean;
   procedure Is_Executable (Instance, Arguments, Result : System.Address);

   generic
      type Extended is new Godot.EditorExportPlatformExtension.EditorExportPlatformExtension with private;
      Callback :
        access function
          (Self : in out Extended)
          return Godot.GArray;
   procedure Get_Export_Options (Instance, Arguments, Result : System.Address);

   generic
      type Extended is new Godot.EditorExportPlatformExtension.EditorExportPlatformExtension with private;
      Callback :
        access function
          (Self : in out Extended)
          return Boolean;
   procedure Should_Update_Export_Options (Instance, Arguments, Result : System.Address);

   generic
      type Extended is new Godot.EditorExportPlatformExtension.EditorExportPlatformExtension with private;
      Callback :
        access function
          (Self   : in out Extended;
           Preset : Godot.EditorExportPreset.EditorExportPreset'Class;
           Option : Godot.GString)
          return Boolean;
   procedure Get_Export_Option_Visibility (Instance, Arguments, Result : System.Address);

   generic
      type Extended is new Godot.EditorExportPlatformExtension.EditorExportPlatformExtension with private;
      Callback :
        access function
          (Self   : in out Extended;
           Preset : Godot.EditorExportPreset.EditorExportPreset'Class;
           Option : Godot.StringName)
          return Godot.GString;
   procedure Get_Export_Option_Warning (Instance, Arguments, Result : System.Address);

   generic
      type Extended is new Godot.EditorExportPlatformExtension.EditorExportPlatformExtension with private;
      Callback :
        access function
          (Self : in out Extended)
          return Godot.GString;
   procedure Get_Os_Name (Instance, Arguments, Result : System.Address);

   generic
      type Extended is new Godot.EditorExportPlatformExtension.EditorExportPlatformExtension with private;
      Callback :
        access function
          (Self : in out Extended)
          return Godot.GString;
   procedure Get_Name (Instance, Arguments, Result : System.Address);

   generic
      type Extended is new Godot.EditorExportPlatformExtension.EditorExportPlatformExtension with private;
      Callback :
        access function
          (Self : in out Extended)
          return Godot.Texture2D.Texture2D'Class;
   procedure Get_Logo (Instance, Arguments, Result : System.Address);

   generic
      type Extended is new Godot.EditorExportPlatformExtension.EditorExportPlatformExtension with private;
      Callback :
        access function
          (Self : in out Extended)
          return Boolean;
   procedure Poll_Export (Instance, Arguments, Result : System.Address);

   generic
      type Extended is new Godot.EditorExportPlatformExtension.EditorExportPlatformExtension with private;
      Callback :
        access function
          (Self : in out Extended)
          return Integer;
   procedure Get_Options_Count (Instance, Arguments, Result : System.Address);

   generic
      type Extended is new Godot.EditorExportPlatformExtension.EditorExportPlatformExtension with private;
      Callback :
        access function
          (Self : in out Extended)
          return Godot.GString;
   procedure Get_Options_Tooltip (Instance, Arguments, Result : System.Address);

   generic
      type Extended is new Godot.EditorExportPlatformExtension.EditorExportPlatformExtension with private;
      Callback :
        access function
          (Self   : in out Extended;
           Device : Integer)
          return Godot.Texture2D.Texture2D'Class;
   procedure Get_Option_Icon (Instance, Arguments, Result : System.Address);

   generic
      type Extended is new Godot.EditorExportPlatformExtension.EditorExportPlatformExtension with private;
      Callback :
        access function
          (Self   : in out Extended;
           Device : Integer)
          return Godot.GString;
   procedure Get_Option_Label (Instance, Arguments, Result : System.Address);

   generic
      type Extended is new Godot.EditorExportPlatformExtension.EditorExportPlatformExtension with private;
      Callback :
        access function
          (Self   : in out Extended;
           Device : Integer)
          return Godot.GString;
   procedure Get_Option_Tooltip (Instance, Arguments, Result : System.Address);

   generic
      type Extended is new Godot.EditorExportPlatformExtension.EditorExportPlatformExtension with private;
      Callback :
        access function
          (Self   : in out Extended;
           Device : Integer)
          return Godot.GString;
   procedure Get_Device_Architecture (Instance, Arguments, Result : System.Address);

   generic
      type Extended is new Godot.EditorExportPlatformExtension.EditorExportPlatformExtension with private;
      Callback :
        access procedure
          (Self : in out Extended);
   procedure Cleanup (Instance, Arguments, Result : System.Address);

   generic
      type Extended is new Godot.EditorExportPlatformExtension.EditorExportPlatformExtension with private;
      Callback :
        access function
          (Self        : in out Extended;
           Preset      : Godot.EditorExportPreset.EditorExportPreset'Class;
           Device      : Integer;
           Debug_Flags : Godot.EditorExportPlatform.DebugFlags)
          return Godot.Global_Scope.Error;
   procedure Run (Instance, Arguments, Result : System.Address);

   generic
      type Extended is new Godot.EditorExportPlatformExtension.EditorExportPlatformExtension with private;
      Callback :
        access function
          (Self : in out Extended)
          return Godot.Texture2D.Texture2D'Class;
   procedure Get_Run_Icon (Instance, Arguments, Result : System.Address);

   generic
      type Extended is new Godot.EditorExportPlatformExtension.EditorExportPlatformExtension with private;
      Callback :
        access function
          (Self   : in out Extended;
           Preset : Godot.EditorExportPreset.EditorExportPreset'Class;
           Debug  : Boolean)
          return Boolean;
   procedure Can_Export (Instance, Arguments, Result : System.Address);

   generic
      type Extended is new Godot.EditorExportPlatformExtension.EditorExportPlatformExtension with private;
      Callback :
        access function
          (Self   : in out Extended;
           Preset : Godot.EditorExportPreset.EditorExportPreset'Class;
           Debug  : Boolean)
          return Boolean;
   procedure Has_Valid_Export_Configuration (Instance, Arguments, Result : System.Address);

   generic
      type Extended is new Godot.EditorExportPlatformExtension.EditorExportPlatformExtension with private;
      Callback :
        access function
          (Self   : in out Extended;
           Preset : Godot.EditorExportPreset.EditorExportPreset'Class)
          return Boolean;
   procedure Has_Valid_Project_Configuration (Instance, Arguments, Result : System.Address);

   generic
      type Extended is new Godot.EditorExportPlatformExtension.EditorExportPlatformExtension with private;
      Callback :
        access function
          (Self   : in out Extended;
           Preset : Godot.EditorExportPreset.EditorExportPreset'Class)
          return Godot.PackedStringArray;
   procedure Get_Binary_Extensions (Instance, Arguments, Result : System.Address);

   generic
      type Extended is new Godot.EditorExportPlatformExtension.EditorExportPlatformExtension with private;
      Callback :
        access function
          (Self   : in out Extended;
           Preset : Godot.EditorExportPreset.EditorExportPreset'Class;
           Debug  : Boolean;
           Path   : Godot.GString;
           Flags  : Godot.EditorExportPlatform.DebugFlags)
          return Godot.Global_Scope.Error;
   procedure Export_Project (Instance, Arguments, Result : System.Address);

   generic
      type Extended is new Godot.EditorExportPlatformExtension.EditorExportPlatformExtension with private;
      Callback :
        access function
          (Self   : in out Extended;
           Preset : Godot.EditorExportPreset.EditorExportPreset'Class;
           Debug  : Boolean;
           Path   : Godot.GString;
           Flags  : Godot.EditorExportPlatform.DebugFlags)
          return Godot.Global_Scope.Error;
   procedure Export_Pack (Instance, Arguments, Result : System.Address);

   generic
      type Extended is new Godot.EditorExportPlatformExtension.EditorExportPlatformExtension with private;
      Callback :
        access function
          (Self   : in out Extended;
           Preset : Godot.EditorExportPreset.EditorExportPreset'Class;
           Debug  : Boolean;
           Path   : Godot.GString;
           Flags  : Godot.EditorExportPlatform.DebugFlags)
          return Godot.Global_Scope.Error;
   procedure Export_Zip (Instance, Arguments, Result : System.Address);

   generic
      type Extended is new Godot.EditorExportPlatformExtension.EditorExportPlatformExtension with private;
      Callback :
        access function
          (Self    : in out Extended;
           Preset  : Godot.EditorExportPreset.EditorExportPreset'Class;
           Debug   : Boolean;
           Path    : Godot.GString;
           Patches : Godot.PackedStringArray;
           Flags   : Godot.EditorExportPlatform.DebugFlags)
          return Godot.Global_Scope.Error;
   procedure Export_Pack_Patch (Instance, Arguments, Result : System.Address);

   generic
      type Extended is new Godot.EditorExportPlatformExtension.EditorExportPlatformExtension with private;
      Callback :
        access function
          (Self    : in out Extended;
           Preset  : Godot.EditorExportPreset.EditorExportPreset'Class;
           Debug   : Boolean;
           Path    : Godot.GString;
           Patches : Godot.PackedStringArray;
           Flags   : Godot.EditorExportPlatform.DebugFlags)
          return Godot.Global_Scope.Error;
   procedure Export_Zip_Patch (Instance, Arguments, Result : System.Address);

   generic
      type Extended is new Godot.EditorExportPlatformExtension.EditorExportPlatformExtension with private;
      Callback :
        access function
          (Self : in out Extended)
          return Godot.PackedStringArray;
   procedure Get_Platform_Features (Instance, Arguments, Result : System.Address);

   generic
      type Extended is new Godot.EditorExportPlatformExtension.EditorExportPlatformExtension with private;
      Callback :
        access function
          (Self : in out Extended)
          return Godot.GString;
   procedure Get_Debug_Protocol (Instance, Arguments, Result : System.Address);

   generic
      type Extended is new Godot.EditorExportPlatformExtension.EditorExportPlatformExtension with private;
      Callback :
        access procedure
          (Self : in out Extended);
   procedure Initialize (Instance, Arguments, Result : System.Address);

end Godot.Virtuals.EditorExportPlatformExtension;
