--  GENERATED from extension_api.json by tools/generate.py. DO NOT EDIT.
--  Regenerate with: make generate

with Godot.EditorExportPlatform;
with Godot.EditorExportPlugin;
with Godot.Node;
with Godot.Resource;
with System;

--  Calls from the engine to the Ada procedures overriding the virtual methods of EditorExportPlugin.
package Godot.Virtuals.EditorExportPlugin is

   pragma Warnings (Off, "unit*is not referenced");

   generic
      type Extended is new Godot.EditorExportPlugin.EditorExportPlugin with private;
      Callback :
        access procedure
          (Self       : in out Extended;
           Path       : Godot.GString;
           Type_Value : Godot.GString;
           Features   : Godot.PackedStringArray);
   procedure Export_File (Instance, Arguments, Result : System.Address);

   generic
      type Extended is new Godot.EditorExportPlugin.EditorExportPlugin with private;
      Callback :
        access procedure
          (Self     : in out Extended;
           Features : Godot.PackedStringArray;
           Is_Debug : Boolean;
           Path     : Godot.GString;
           Flags    : Interfaces.Unsigned_32);
   procedure Export_Begin (Instance, Arguments, Result : System.Address);

   generic
      type Extended is new Godot.EditorExportPlugin.EditorExportPlugin with private;
      Callback :
        access procedure
          (Self : in out Extended);
   procedure Export_End (Instance, Arguments, Result : System.Address);

   generic
      type Extended is new Godot.EditorExportPlugin.EditorExportPlugin with private;
      Callback :
        access procedure
          (Self               : in out Extended;
           Path               : Godot.GString;
           Will_Build_Archive : Boolean);
   procedure End_Generate_Apple_Embedded_Project (Instance, Arguments, Result : System.Address);

   generic
      type Extended is new Godot.EditorExportPlugin.EditorExportPlugin with private;
      Callback :
        access function
          (Self     : in out Extended;
           Platform : Godot.EditorExportPlatform.EditorExportPlatform'Class;
           Features : Godot.PackedStringArray)
          return Boolean;
   procedure Begin_Customize_Resources (Instance, Arguments, Result : System.Address);

   generic
      type Extended is new Godot.EditorExportPlugin.EditorExportPlugin with private;
      Callback :
        access function
          (Self           : in out Extended;
           Resource_Value : Godot.Resource.Resource'Class;
           Path           : Godot.GString)
          return Godot.Resource.Resource'Class;
   procedure Customize_Resource (Instance, Arguments, Result : System.Address);

   generic
      type Extended is new Godot.EditorExportPlugin.EditorExportPlugin with private;
      Callback :
        access function
          (Self     : in out Extended;
           Platform : Godot.EditorExportPlatform.EditorExportPlatform'Class;
           Features : Godot.PackedStringArray)
          return Boolean;
   procedure Begin_Customize_Scenes (Instance, Arguments, Result : System.Address);

   generic
      type Extended is new Godot.EditorExportPlugin.EditorExportPlugin with private;
      Callback :
        access function
          (Self  : in out Extended;
           Scene : Godot.Node.Node'Class;
           Path  : Godot.GString)
          return Godot.Node.Node'Class;
   procedure Customize_Scene (Instance, Arguments, Result : System.Address);

   generic
      type Extended is new Godot.EditorExportPlugin.EditorExportPlugin with private;
      Callback :
        access function
          (Self : in out Extended)
          return Interfaces.Unsigned_64;
   procedure Get_Customization_Configuration_Hash (Instance, Arguments, Result : System.Address);

   generic
      type Extended is new Godot.EditorExportPlugin.EditorExportPlugin with private;
      Callback :
        access procedure
          (Self : in out Extended);
   procedure End_Customize_Scenes (Instance, Arguments, Result : System.Address);

   generic
      type Extended is new Godot.EditorExportPlugin.EditorExportPlugin with private;
      Callback :
        access procedure
          (Self : in out Extended);
   procedure End_Customize_Resources (Instance, Arguments, Result : System.Address);

   generic
      type Extended is new Godot.EditorExportPlugin.EditorExportPlugin with private;
      Callback :
        access function
          (Self     : in out Extended;
           Platform : Godot.EditorExportPlatform.EditorExportPlatform'Class)
          return Godot.GArray;
   procedure Get_Export_Options (Instance, Arguments, Result : System.Address);

   generic
      type Extended is new Godot.EditorExportPlugin.EditorExportPlugin with private;
      Callback :
        access function
          (Self     : in out Extended;
           Platform : Godot.EditorExportPlatform.EditorExportPlatform'Class)
          return Godot.Dictionary;
   procedure Get_Export_Options_Overrides (Instance, Arguments, Result : System.Address);

   generic
      type Extended is new Godot.EditorExportPlugin.EditorExportPlugin with private;
      Callback :
        access function
          (Self     : in out Extended;
           Platform : Godot.EditorExportPlatform.EditorExportPlatform'Class)
          return Boolean;
   procedure Should_Update_Export_Options (Instance, Arguments, Result : System.Address);

   generic
      type Extended is new Godot.EditorExportPlugin.EditorExportPlugin with private;
      Callback :
        access function
          (Self     : in out Extended;
           Platform : Godot.EditorExportPlatform.EditorExportPlatform'Class;
           Option   : Godot.GString)
          return Boolean;
   procedure Get_Export_Option_Visibility (Instance, Arguments, Result : System.Address);

   generic
      type Extended is new Godot.EditorExportPlugin.EditorExportPlugin with private;
      Callback :
        access function
          (Self     : in out Extended;
           Platform : Godot.EditorExportPlatform.EditorExportPlatform'Class;
           Option   : Godot.GString)
          return Godot.GString;
   procedure Get_Export_Option_Warning (Instance, Arguments, Result : System.Address);

   generic
      type Extended is new Godot.EditorExportPlugin.EditorExportPlugin with private;
      Callback :
        access function
          (Self     : in out Extended;
           Platform : Godot.EditorExportPlatform.EditorExportPlatform'Class;
           Debug    : Boolean)
          return Godot.PackedStringArray;
   procedure Get_Export_Features (Instance, Arguments, Result : System.Address);

   generic
      type Extended is new Godot.EditorExportPlugin.EditorExportPlugin with private;
      Callback :
        access function
          (Self : in out Extended)
          return Godot.GString;
   procedure Get_Name (Instance, Arguments, Result : System.Address);

   generic
      type Extended is new Godot.EditorExportPlugin.EditorExportPlugin with private;
      Callback :
        access function
          (Self     : in out Extended;
           Platform : Godot.EditorExportPlatform.EditorExportPlatform'Class)
          return Boolean;
   procedure Supports_Platform (Instance, Arguments, Result : System.Address);

   generic
      type Extended is new Godot.EditorExportPlugin.EditorExportPlugin with private;
      Callback :
        access function
          (Self     : in out Extended;
           Platform : Godot.EditorExportPlatform.EditorExportPlatform'Class;
           Debug    : Boolean)
          return Godot.PackedStringArray;
   procedure Get_Android_Dependencies (Instance, Arguments, Result : System.Address);

   generic
      type Extended is new Godot.EditorExportPlugin.EditorExportPlugin with private;
      Callback :
        access function
          (Self     : in out Extended;
           Platform : Godot.EditorExportPlatform.EditorExportPlatform'Class;
           Debug    : Boolean)
          return Godot.PackedStringArray;
   procedure Get_Android_Dependencies_Maven_Repos (Instance, Arguments, Result : System.Address);

   generic
      type Extended is new Godot.EditorExportPlugin.EditorExportPlugin with private;
      Callback :
        access function
          (Self     : in out Extended;
           Platform : Godot.EditorExportPlatform.EditorExportPlatform'Class;
           Debug    : Boolean)
          return Godot.PackedStringArray;
   procedure Get_Android_Libraries (Instance, Arguments, Result : System.Address);

   generic
      type Extended is new Godot.EditorExportPlugin.EditorExportPlugin with private;
      Callback :
        access function
          (Self     : in out Extended;
           Platform : Godot.EditorExportPlatform.EditorExportPlatform'Class;
           Debug    : Boolean)
          return Godot.GString;
   procedure Get_Android_Manifest_Activity_Element_Contents (Instance, Arguments, Result : System.Address);

   generic
      type Extended is new Godot.EditorExportPlugin.EditorExportPlugin with private;
      Callback :
        access function
          (Self     : in out Extended;
           Platform : Godot.EditorExportPlatform.EditorExportPlatform'Class;
           Debug    : Boolean)
          return Godot.GString;
   procedure Get_Android_Manifest_Application_Element_Contents (Instance, Arguments, Result : System.Address);

   generic
      type Extended is new Godot.EditorExportPlugin.EditorExportPlugin with private;
      Callback :
        access function
          (Self     : in out Extended;
           Platform : Godot.EditorExportPlatform.EditorExportPlatform'Class;
           Debug    : Boolean)
          return Godot.GString;
   procedure Get_Android_Manifest_Element_Contents (Instance, Arguments, Result : System.Address);

   generic
      type Extended is new Godot.EditorExportPlugin.EditorExportPlugin with private;
      Callback :
        access function
          (Self          : in out Extended;
           Platform      : Godot.EditorExportPlatform.EditorExportPlatform'Class;
           Manifest_Data : Godot.PackedByteArray)
          return Godot.PackedByteArray;
   procedure Update_Android_Prebuilt_Manifest (Instance, Arguments, Result : System.Address);

end Godot.Virtuals.EditorExportPlugin;
