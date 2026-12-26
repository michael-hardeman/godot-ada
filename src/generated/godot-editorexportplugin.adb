--  GENERATED from extension_api.json by tools/generate.py. DO NOT EDIT.
--  Regenerate with: make generate

with Godot.EditorExportPlatform;
with Godot.EditorExportPreset;
with Godot.Node;
with Godot.Resource;
with Godot.Runtime;
with Godot.Virtuals;
with System;
with Ada.Unchecked_Deallocation;
with System.Address_To_Access_Conversions;
with Godot.Registry;
with Godot.Virtuals.EditorExportPlugin;

package body Godot.EditorExportPlugin is

   pragma Warnings (Off, "use clause for type*");
   use type Interfaces.Integer_64;
   use type Interfaces.Unsigned_8;
   pragma Warnings (On, "use clause for type*");

   function Make (Handle : System.Address; Counted : Boolean) return Godot.Wrapper'Class is
   begin
      return Result : Godot.EditorExportPlugin.EditorExportPlugin do
         Godot.Wrapper (Result).Handle := Handle;
         Godot.Wrapper (Result).Counted := Counted;
      end return;
   end Make;

   function Create return EditorExportPlugin'Class is
   begin
      return EditorExportPlugin'Class (Runtime.Construct_Object ("EditorExportPlugin", EditorExportPlugin'Tag));
   end Create;

   Add_Shared_Object_Bind : Runtime.Method_Cache;

   procedure Add_Shared_Object
     (Self   : Godot.EditorExportPlugin.EditorExportPlugin;
      Path   : Godot.GString;
      Tags   : Godot.PackedStringArray;
      Target : Godot.GString) is
   begin
      Runtime.Call (Add_Shared_Object_Bind, "EditorExportPlugin", "add_shared_object", 3098291045,
         Runtime.Not_Null (Godot.Handle (Self)), [Path.Value.Native'Address, Tags.Value.Native'Address,
         Target.Value.Native'Address], System.Null_Address);
   end Add_Shared_Object;

   Add_File_Bind : Runtime.Method_Cache;

   procedure Add_File
     (Self  : Godot.EditorExportPlugin.EditorExportPlugin;
      Path  : Godot.GString;
      File  : Godot.PackedByteArray;
      Remap : Boolean) is
      Remap_Argument : aliased constant Interfaces.Unsigned_8 := Boolean'Pos (Remap);
   begin
      Runtime.Call (Add_File_Bind, "EditorExportPlugin", "add_file", 527928637,
         Runtime.Not_Null (Godot.Handle (Self)), [Path.Value.Native'Address, File.Value.Native'Address,
         Remap_Argument'Address], System.Null_Address);
   end Add_File;

   Add_Apple_Embedded_Platform_Project_Static_Lib_Bind : Runtime.Method_Cache;

   procedure Add_Apple_Embedded_Platform_Project_Static_Lib
     (Self : Godot.EditorExportPlugin.EditorExportPlugin;
      Path : Godot.GString) is
   begin
      Runtime.Call (Add_Apple_Embedded_Platform_Project_Static_Lib_Bind, "EditorExportPlugin",
         "add_apple_embedded_platform_project_static_lib", 83702148, Runtime.Not_Null (Godot.Handle (Self)),
         [Path.Value.Native'Address], System.Null_Address);
   end Add_Apple_Embedded_Platform_Project_Static_Lib;

   Add_Apple_Embedded_Platform_Framework_Bind : Runtime.Method_Cache;

   procedure Add_Apple_Embedded_Platform_Framework
     (Self : Godot.EditorExportPlugin.EditorExportPlugin;
      Path : Godot.GString) is
   begin
      Runtime.Call (Add_Apple_Embedded_Platform_Framework_Bind, "EditorExportPlugin",
         "add_apple_embedded_platform_framework", 83702148, Runtime.Not_Null (Godot.Handle (Self)),
         [Path.Value.Native'Address], System.Null_Address);
   end Add_Apple_Embedded_Platform_Framework;

   Add_Apple_Embedded_Platform_Embedded_Framework_Bind : Runtime.Method_Cache;

   procedure Add_Apple_Embedded_Platform_Embedded_Framework
     (Self : Godot.EditorExportPlugin.EditorExportPlugin;
      Path : Godot.GString) is
   begin
      Runtime.Call (Add_Apple_Embedded_Platform_Embedded_Framework_Bind, "EditorExportPlugin",
         "add_apple_embedded_platform_embedded_framework", 83702148, Runtime.Not_Null (Godot.Handle (Self)),
         [Path.Value.Native'Address], System.Null_Address);
   end Add_Apple_Embedded_Platform_Embedded_Framework;

   Add_Apple_Embedded_Platform_Plist_Content_Bind : Runtime.Method_Cache;

   procedure Add_Apple_Embedded_Platform_Plist_Content
     (Self          : Godot.EditorExportPlugin.EditorExportPlugin;
      Plist_Content : Godot.GString) is
   begin
      Runtime.Call (Add_Apple_Embedded_Platform_Plist_Content_Bind, "EditorExportPlugin",
         "add_apple_embedded_platform_plist_content", 83702148, Runtime.Not_Null (Godot.Handle (Self)),
         [Plist_Content.Value.Native'Address], System.Null_Address);
   end Add_Apple_Embedded_Platform_Plist_Content;

   Add_Apple_Embedded_Platform_Linker_Flags_Bind : Runtime.Method_Cache;

   procedure Add_Apple_Embedded_Platform_Linker_Flags
     (Self  : Godot.EditorExportPlugin.EditorExportPlugin;
      Flags : Godot.GString) is
   begin
      Runtime.Call (Add_Apple_Embedded_Platform_Linker_Flags_Bind, "EditorExportPlugin",
         "add_apple_embedded_platform_linker_flags", 83702148, Runtime.Not_Null (Godot.Handle (Self)),
         [Flags.Value.Native'Address], System.Null_Address);
   end Add_Apple_Embedded_Platform_Linker_Flags;

   Add_Apple_Embedded_Platform_Bundle_File_Bind : Runtime.Method_Cache;

   procedure Add_Apple_Embedded_Platform_Bundle_File
     (Self : Godot.EditorExportPlugin.EditorExportPlugin;
      Path : Godot.GString) is
   begin
      Runtime.Call (Add_Apple_Embedded_Platform_Bundle_File_Bind, "EditorExportPlugin",
         "add_apple_embedded_platform_bundle_file", 83702148, Runtime.Not_Null (Godot.Handle (Self)),
         [Path.Value.Native'Address], System.Null_Address);
   end Add_Apple_Embedded_Platform_Bundle_File;

   Add_Apple_Embedded_Platform_Cpp_Code_Bind : Runtime.Method_Cache;

   procedure Add_Apple_Embedded_Platform_Cpp_Code
     (Self : Godot.EditorExportPlugin.EditorExportPlugin;
      Code : Godot.GString) is
   begin
      Runtime.Call (Add_Apple_Embedded_Platform_Cpp_Code_Bind, "EditorExportPlugin",
         "add_apple_embedded_platform_cpp_code", 83702148, Runtime.Not_Null (Godot.Handle (Self)),
         [Code.Value.Native'Address], System.Null_Address);
   end Add_Apple_Embedded_Platform_Cpp_Code;

   Add_Apple_Embedded_Platform_Spm_Package_Bind : Runtime.Method_Cache;

   procedure Add_Apple_Embedded_Platform_Spm_Package
     (Self     : Godot.EditorExportPlugin.EditorExportPlugin;
      Url      : Godot.GString;
      Version  : Godot.GString;
      Products : Godot.PackedStringArray) is
   begin
      Runtime.Call (Add_Apple_Embedded_Platform_Spm_Package_Bind, "EditorExportPlugin",
         "add_apple_embedded_platform_spm_package", 3533781844, Runtime.Not_Null (Godot.Handle (Self)),
         [Url.Value.Native'Address, Version.Value.Native'Address, Products.Value.Native'Address], System.Null_Address);
   end Add_Apple_Embedded_Platform_Spm_Package;

   Add_Ios_Project_Static_Lib_Bind : Runtime.Method_Cache;

   procedure Add_Ios_Project_Static_Lib (Self : Godot.EditorExportPlugin.EditorExportPlugin; Path : Godot.GString) is
   begin
      Runtime.Call (Add_Ios_Project_Static_Lib_Bind, "EditorExportPlugin", "add_ios_project_static_lib", 83702148,
         Runtime.Not_Null (Godot.Handle (Self)), [Path.Value.Native'Address], System.Null_Address);
   end Add_Ios_Project_Static_Lib;

   Add_Ios_Framework_Bind : Runtime.Method_Cache;

   procedure Add_Ios_Framework (Self : Godot.EditorExportPlugin.EditorExportPlugin; Path : Godot.GString) is
   begin
      Runtime.Call (Add_Ios_Framework_Bind, "EditorExportPlugin", "add_ios_framework", 83702148,
         Runtime.Not_Null (Godot.Handle (Self)), [Path.Value.Native'Address], System.Null_Address);
   end Add_Ios_Framework;

   Add_Ios_Embedded_Framework_Bind : Runtime.Method_Cache;

   procedure Add_Ios_Embedded_Framework (Self : Godot.EditorExportPlugin.EditorExportPlugin; Path : Godot.GString) is
   begin
      Runtime.Call (Add_Ios_Embedded_Framework_Bind, "EditorExportPlugin", "add_ios_embedded_framework", 83702148,
         Runtime.Not_Null (Godot.Handle (Self)), [Path.Value.Native'Address], System.Null_Address);
   end Add_Ios_Embedded_Framework;

   Add_Ios_Plist_Content_Bind : Runtime.Method_Cache;

   procedure Add_Ios_Plist_Content
     (Self          : Godot.EditorExportPlugin.EditorExportPlugin;
      Plist_Content : Godot.GString) is
   begin
      Runtime.Call (Add_Ios_Plist_Content_Bind, "EditorExportPlugin", "add_ios_plist_content", 83702148,
         Runtime.Not_Null (Godot.Handle (Self)), [Plist_Content.Value.Native'Address], System.Null_Address);
   end Add_Ios_Plist_Content;

   Add_Ios_Linker_Flags_Bind : Runtime.Method_Cache;

   procedure Add_Ios_Linker_Flags (Self : Godot.EditorExportPlugin.EditorExportPlugin; Flags : Godot.GString) is
   begin
      Runtime.Call (Add_Ios_Linker_Flags_Bind, "EditorExportPlugin", "add_ios_linker_flags", 83702148,
         Runtime.Not_Null (Godot.Handle (Self)), [Flags.Value.Native'Address], System.Null_Address);
   end Add_Ios_Linker_Flags;

   Add_Ios_Bundle_File_Bind : Runtime.Method_Cache;

   procedure Add_Ios_Bundle_File (Self : Godot.EditorExportPlugin.EditorExportPlugin; Path : Godot.GString) is
   begin
      Runtime.Call (Add_Ios_Bundle_File_Bind, "EditorExportPlugin", "add_ios_bundle_file", 83702148,
         Runtime.Not_Null (Godot.Handle (Self)), [Path.Value.Native'Address], System.Null_Address);
   end Add_Ios_Bundle_File;

   Add_Ios_Cpp_Code_Bind : Runtime.Method_Cache;

   procedure Add_Ios_Cpp_Code (Self : Godot.EditorExportPlugin.EditorExportPlugin; Code : Godot.GString) is
   begin
      Runtime.Call (Add_Ios_Cpp_Code_Bind, "EditorExportPlugin", "add_ios_cpp_code", 83702148,
         Runtime.Not_Null (Godot.Handle (Self)), [Code.Value.Native'Address], System.Null_Address);
   end Add_Ios_Cpp_Code;

   Add_Macos_Plugin_File_Bind : Runtime.Method_Cache;

   procedure Add_Macos_Plugin_File (Self : Godot.EditorExportPlugin.EditorExportPlugin; Path : Godot.GString) is
   begin
      Runtime.Call (Add_Macos_Plugin_File_Bind, "EditorExportPlugin", "add_macos_plugin_file", 83702148,
         Runtime.Not_Null (Godot.Handle (Self)), [Path.Value.Native'Address], System.Null_Address);
   end Add_Macos_Plugin_File;

   Skip_Bind : Runtime.Method_Cache;

   procedure Skip (Self : Godot.EditorExportPlugin.EditorExportPlugin) is
   begin
      Runtime.Call (Skip_Bind, "EditorExportPlugin", "skip", 3218959716, Runtime.Not_Null (Godot.Handle (Self)),
         Runtime.NO_ARGUMENTS, System.Null_Address);
   end Skip;

   Get_Option_Bind : Runtime.Method_Cache;

   function Get_Option
     (Self : Godot.EditorExportPlugin.EditorExportPlugin;
      Name : Godot.StringName) return Godot.Variant is
      Result : aliased Godot.Variant;
   begin
      Runtime.Call (Get_Option_Bind, "EditorExportPlugin", "get_option", 2760726917,
         Runtime.Not_Null (Godot.Handle (Self)), [Name.Value.Native'Address], Result.Value.Native'Address);
      return Result;
   end Get_Option;

   Get_Export_Preset_Bind : Runtime.Method_Cache;

   function Get_Export_Preset
     (Self : Godot.EditorExportPlugin.EditorExportPlugin) return Godot.EditorExportPreset.EditorExportPreset'Class is
      Result : aliased System.Address := System.Null_Address;
   begin
      Runtime.Call (Get_Export_Preset_Bind, "EditorExportPlugin", "get_export_preset", 1610607222,
         Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, Result'Address);
      return Godot.EditorExportPreset.EditorExportPreset'Class (Runtime.Wrap (Result,
         Godot.EditorExportPreset.EditorExportPreset'Tag, Owned => True));
   end Get_Export_Preset;

   Get_Export_Platform_Bind : Runtime.Method_Cache;

   function Get_Export_Platform
     (Self : Godot.EditorExportPlugin.EditorExportPlugin)
     return Godot.EditorExportPlatform.EditorExportPlatform'Class is
      Result : aliased System.Address := System.Null_Address;
   begin
      Runtime.Call (Get_Export_Platform_Bind, "EditorExportPlugin", "get_export_platform", 282254641,
         Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, Result'Address);
      return Godot.EditorExportPlatform.EditorExportPlatform'Class (Runtime.Wrap (Result,
         Godot.EditorExportPlatform.EditorExportPlatform'Tag, Owned => True));
   end Get_Export_Platform;

   package body Extension is

      package Conversions is new System.Address_To_Access_Conversions (Extended);
      procedure Deallocate is new Ada.Unchecked_Deallocation (Extended, Conversions.Object_Pointer);

      Class : Registry.Class_Access;

      --  The typed generics' registrations, run by Register; or at once, for one instantiated after it.
      type Registration is access procedure;
      type Queued;
      type Queued_Access is access Queued;
      type Queued is record
         Run  : Registration;
         Next : Queued_Access;
      end record;
      First_Queued, Last_Queued : Queued_Access;

      procedure Enqueue (Run : Registration) is
         Item : constant Queued_Access := new Queued'(Run => Run, Next => null);
      begin
         if Last_Queued = null then
            First_Queued := Item;
         else
            Last_Queued.Next := Item;
         end if;
         Last_Queued := Item;
         if Registry."/=" (Class, null) then
            Run.all;
         end if;
      end Enqueue;

      procedure Run_Queued is
         Item : Queued_Access := First_Queued;
      begin
         while Item /= null loop
            Item.Run.all;
            Item := Item.Next;
         end loop;
      end Run_Queued;

      function New_Instance (Object : System.Address) return System.Address is
         Instance : constant Conversions.Object_Pointer := new Extended;
      begin
         Godot.Wrapper (Instance.all).Handle := Object;
         return Conversions.To_Address (Instance);
      end New_Instance;

      pragma Warnings (Off, "*is not modified, could be declared constant");
      Notification_Callback : access procedure (Self : in out Extended; What : Integer) := Notification;
      pragma Warnings (On, "*is not modified, could be declared constant");

      procedure Notify (Instance : System.Address; What : Integer) is
      begin
         Notification_Callback (Conversions.To_Pointer (Instance).all, What);
      end Notify;

      procedure Free_Instance (Instance : System.Address) is
         Pointer : Conversions.Object_Pointer := Conversions.To_Pointer (Instance);
      begin
         Godot.Wrapper (Pointer.all).Handle := System.Null_Address;
         Deallocate (Pointer);
      end Free_Instance;

      pragma Warnings (Off, "*is not modified, could be declared constant");
      Export_File_Callback :
        access procedure
          (Self       : in out Extended;
           Path       : Godot.GString;
           Type_Value : Godot.GString;
           Features   : Godot.PackedStringArray) := Export_File;
      procedure Export_File_Thunk
        is new Godot.Virtuals.EditorExportPlugin.Export_File
          (Extended, Export_File_Callback);
      Export_Begin_Callback :
        access procedure
          (Self     : in out Extended;
           Features : Godot.PackedStringArray;
           Is_Debug : Boolean;
           Path     : Godot.GString;
           Flags    : Interfaces.Unsigned_32) := Export_Begin;
      procedure Export_Begin_Thunk
        is new Godot.Virtuals.EditorExportPlugin.Export_Begin
          (Extended, Export_Begin_Callback);
      Export_End_Callback :
        access procedure
          (Self : in out Extended) := Export_End;
      procedure Export_End_Thunk
        is new Godot.Virtuals.EditorExportPlugin.Export_End
          (Extended, Export_End_Callback);
      End_Generate_Apple_Embedded_Project_Callback :
        access procedure
          (Self               : in out Extended;
           Path               : Godot.GString;
           Will_Build_Archive : Boolean) := End_Generate_Apple_Embedded_Project;
      procedure End_Generate_Apple_Embedded_Project_Thunk
        is new Godot.Virtuals.EditorExportPlugin.End_Generate_Apple_Embedded_Project
          (Extended, End_Generate_Apple_Embedded_Project_Callback);
      Begin_Customize_Resources_Callback :
        access function
          (Self     : in out Extended;
           Platform : Godot.EditorExportPlatform.EditorExportPlatform'Class;
           Features : Godot.PackedStringArray)
          return Boolean := Begin_Customize_Resources;
      procedure Begin_Customize_Resources_Thunk
        is new Godot.Virtuals.EditorExportPlugin.Begin_Customize_Resources
          (Extended, Begin_Customize_Resources_Callback);
      Customize_Resource_Callback :
        access function
          (Self           : in out Extended;
           Resource_Value : Godot.Resource.Resource'Class;
           Path           : Godot.GString)
          return Godot.Resource.Resource'Class := Customize_Resource;
      procedure Customize_Resource_Thunk
        is new Godot.Virtuals.EditorExportPlugin.Customize_Resource
          (Extended, Customize_Resource_Callback);
      Begin_Customize_Scenes_Callback :
        access function
          (Self     : in out Extended;
           Platform : Godot.EditorExportPlatform.EditorExportPlatform'Class;
           Features : Godot.PackedStringArray)
          return Boolean := Begin_Customize_Scenes;
      procedure Begin_Customize_Scenes_Thunk
        is new Godot.Virtuals.EditorExportPlugin.Begin_Customize_Scenes
          (Extended, Begin_Customize_Scenes_Callback);
      Customize_Scene_Callback :
        access function
          (Self  : in out Extended;
           Scene : Godot.Node.Node'Class;
           Path  : Godot.GString)
          return Godot.Node.Node'Class := Customize_Scene;
      procedure Customize_Scene_Thunk
        is new Godot.Virtuals.EditorExportPlugin.Customize_Scene
          (Extended, Customize_Scene_Callback);
      Get_Customization_Configuration_Hash_Callback :
        access function
          (Self : in out Extended)
          return Interfaces.Unsigned_64 := Get_Customization_Configuration_Hash;
      procedure Get_Customization_Configuration_Hash_Thunk
        is new Godot.Virtuals.EditorExportPlugin.Get_Customization_Configuration_Hash
          (Extended, Get_Customization_Configuration_Hash_Callback);
      End_Customize_Scenes_Callback :
        access procedure
          (Self : in out Extended) := End_Customize_Scenes;
      procedure End_Customize_Scenes_Thunk
        is new Godot.Virtuals.EditorExportPlugin.End_Customize_Scenes
          (Extended, End_Customize_Scenes_Callback);
      End_Customize_Resources_Callback :
        access procedure
          (Self : in out Extended) := End_Customize_Resources;
      procedure End_Customize_Resources_Thunk
        is new Godot.Virtuals.EditorExportPlugin.End_Customize_Resources
          (Extended, End_Customize_Resources_Callback);
      Get_Export_Options_Callback :
        access function
          (Self     : in out Extended;
           Platform : Godot.EditorExportPlatform.EditorExportPlatform'Class)
          return Godot.GArray := Get_Export_Options;
      procedure Get_Export_Options_Thunk
        is new Godot.Virtuals.EditorExportPlugin.Get_Export_Options
          (Extended, Get_Export_Options_Callback);
      Get_Export_Options_Overrides_Callback :
        access function
          (Self     : in out Extended;
           Platform : Godot.EditorExportPlatform.EditorExportPlatform'Class)
          return Godot.Dictionary := Get_Export_Options_Overrides;
      procedure Get_Export_Options_Overrides_Thunk
        is new Godot.Virtuals.EditorExportPlugin.Get_Export_Options_Overrides
          (Extended, Get_Export_Options_Overrides_Callback);
      Should_Update_Export_Options_Callback :
        access function
          (Self     : in out Extended;
           Platform : Godot.EditorExportPlatform.EditorExportPlatform'Class)
          return Boolean := Should_Update_Export_Options;
      procedure Should_Update_Export_Options_Thunk
        is new Godot.Virtuals.EditorExportPlugin.Should_Update_Export_Options
          (Extended, Should_Update_Export_Options_Callback);
      Get_Export_Option_Visibility_Callback :
        access function
          (Self     : in out Extended;
           Platform : Godot.EditorExportPlatform.EditorExportPlatform'Class;
           Option   : Godot.GString)
          return Boolean := Get_Export_Option_Visibility;
      procedure Get_Export_Option_Visibility_Thunk
        is new Godot.Virtuals.EditorExportPlugin.Get_Export_Option_Visibility
          (Extended, Get_Export_Option_Visibility_Callback);
      Get_Export_Option_Warning_Callback :
        access function
          (Self     : in out Extended;
           Platform : Godot.EditorExportPlatform.EditorExportPlatform'Class;
           Option   : Godot.GString)
          return Godot.GString := Get_Export_Option_Warning;
      procedure Get_Export_Option_Warning_Thunk
        is new Godot.Virtuals.EditorExportPlugin.Get_Export_Option_Warning
          (Extended, Get_Export_Option_Warning_Callback);
      Get_Export_Features_Callback :
        access function
          (Self     : in out Extended;
           Platform : Godot.EditorExportPlatform.EditorExportPlatform'Class;
           Debug    : Boolean)
          return Godot.PackedStringArray := Get_Export_Features;
      procedure Get_Export_Features_Thunk
        is new Godot.Virtuals.EditorExportPlugin.Get_Export_Features
          (Extended, Get_Export_Features_Callback);
      Get_Name_Callback :
        access function
          (Self : in out Extended)
          return Godot.GString := Get_Name;
      procedure Get_Name_Thunk
        is new Godot.Virtuals.EditorExportPlugin.Get_Name
          (Extended, Get_Name_Callback);
      Supports_Platform_Callback :
        access function
          (Self     : in out Extended;
           Platform : Godot.EditorExportPlatform.EditorExportPlatform'Class)
          return Boolean := Supports_Platform;
      procedure Supports_Platform_Thunk
        is new Godot.Virtuals.EditorExportPlugin.Supports_Platform
          (Extended, Supports_Platform_Callback);
      Get_Android_Dependencies_Callback :
        access function
          (Self     : in out Extended;
           Platform : Godot.EditorExportPlatform.EditorExportPlatform'Class;
           Debug    : Boolean)
          return Godot.PackedStringArray := Get_Android_Dependencies;
      procedure Get_Android_Dependencies_Thunk
        is new Godot.Virtuals.EditorExportPlugin.Get_Android_Dependencies
          (Extended, Get_Android_Dependencies_Callback);
      Get_Android_Dependencies_Maven_Repos_Callback :
        access function
          (Self     : in out Extended;
           Platform : Godot.EditorExportPlatform.EditorExportPlatform'Class;
           Debug    : Boolean)
          return Godot.PackedStringArray := Get_Android_Dependencies_Maven_Repos;
      procedure Get_Android_Dependencies_Maven_Repos_Thunk
        is new Godot.Virtuals.EditorExportPlugin.Get_Android_Dependencies_Maven_Repos
          (Extended, Get_Android_Dependencies_Maven_Repos_Callback);
      Get_Android_Libraries_Callback :
        access function
          (Self     : in out Extended;
           Platform : Godot.EditorExportPlatform.EditorExportPlatform'Class;
           Debug    : Boolean)
          return Godot.PackedStringArray := Get_Android_Libraries;
      procedure Get_Android_Libraries_Thunk
        is new Godot.Virtuals.EditorExportPlugin.Get_Android_Libraries
          (Extended, Get_Android_Libraries_Callback);
      Get_Android_Manifest_Activity_Element_Contents_Callback :
        access function
          (Self     : in out Extended;
           Platform : Godot.EditorExportPlatform.EditorExportPlatform'Class;
           Debug    : Boolean)
          return Godot.GString := Get_Android_Manifest_Activity_Element_Contents;
      procedure Get_Android_Manifest_Activity_Element_Contents_Thunk
        is new Godot.Virtuals.EditorExportPlugin.Get_Android_Manifest_Activity_Element_Contents
          (Extended, Get_Android_Manifest_Activity_Element_Contents_Callback);
      Get_Android_Manifest_Application_Element_Contents_Callback :
        access function
          (Self     : in out Extended;
           Platform : Godot.EditorExportPlatform.EditorExportPlatform'Class;
           Debug    : Boolean)
          return Godot.GString := Get_Android_Manifest_Application_Element_Contents;
      procedure Get_Android_Manifest_Application_Element_Contents_Thunk
        is new Godot.Virtuals.EditorExportPlugin.Get_Android_Manifest_Application_Element_Contents
          (Extended, Get_Android_Manifest_Application_Element_Contents_Callback);
      Get_Android_Manifest_Element_Contents_Callback :
        access function
          (Self     : in out Extended;
           Platform : Godot.EditorExportPlatform.EditorExportPlatform'Class;
           Debug    : Boolean)
          return Godot.GString := Get_Android_Manifest_Element_Contents;
      procedure Get_Android_Manifest_Element_Contents_Thunk
        is new Godot.Virtuals.EditorExportPlugin.Get_Android_Manifest_Element_Contents
          (Extended, Get_Android_Manifest_Element_Contents_Callback);
      Update_Android_Prebuilt_Manifest_Callback :
        access function
          (Self          : in out Extended;
           Platform      : Godot.EditorExportPlatform.EditorExportPlatform'Class;
           Manifest_Data : Godot.PackedByteArray)
          return Godot.PackedByteArray := Update_Android_Prebuilt_Manifest;
      procedure Update_Android_Prebuilt_Manifest_Thunk
        is new Godot.Virtuals.EditorExportPlugin.Update_Android_Prebuilt_Manifest
          (Extended, Update_Android_Prebuilt_Manifest_Callback);
      pragma Warnings (On, "*is not modified, could be declared constant");

      procedure Register is
      begin
         Class := Registry.New_Class (Name, "EditorExportPlugin", New_Instance'Unrestricted_Access,
           Free_Instance'Unrestricted_Access, Runs_In_Editor);
         if Export_File /= null then
            Registry.Add_Virtual (Class, "_export_file", Export_File_Thunk'Unrestricted_Access);
         end if;
         if Export_Begin /= null then
            Registry.Add_Virtual (Class, "_export_begin", Export_Begin_Thunk'Unrestricted_Access);
         end if;
         if Export_End /= null then
            Registry.Add_Virtual (Class, "_export_end", Export_End_Thunk'Unrestricted_Access);
         end if;
         if End_Generate_Apple_Embedded_Project /= null then
            Registry.Add_Virtual (Class, "_end_generate_apple_embedded_project",
              End_Generate_Apple_Embedded_Project_Thunk'Unrestricted_Access);
         end if;
         if Begin_Customize_Resources /= null then
            Registry.Add_Virtual (Class, "_begin_customize_resources",
              Begin_Customize_Resources_Thunk'Unrestricted_Access);
         end if;
         if Customize_Resource /= null then
            Registry.Add_Virtual (Class, "_customize_resource", Customize_Resource_Thunk'Unrestricted_Access);
         end if;
         if Begin_Customize_Scenes /= null then
            Registry.Add_Virtual (Class, "_begin_customize_scenes", Begin_Customize_Scenes_Thunk'Unrestricted_Access);
         end if;
         if Customize_Scene /= null then
            Registry.Add_Virtual (Class, "_customize_scene", Customize_Scene_Thunk'Unrestricted_Access);
         end if;
         if Get_Customization_Configuration_Hash /= null then
            Registry.Add_Virtual (Class, "_get_customization_configuration_hash",
              Get_Customization_Configuration_Hash_Thunk'Unrestricted_Access);
         end if;
         if End_Customize_Scenes /= null then
            Registry.Add_Virtual (Class, "_end_customize_scenes", End_Customize_Scenes_Thunk'Unrestricted_Access);
         end if;
         if End_Customize_Resources /= null then
            Registry.Add_Virtual (Class, "_end_customize_resources", End_Customize_Resources_Thunk'Unrestricted_Access);
         end if;
         if Get_Export_Options /= null then
            Registry.Add_Virtual (Class, "_get_export_options", Get_Export_Options_Thunk'Unrestricted_Access);
         end if;
         if Get_Export_Options_Overrides /= null then
            Registry.Add_Virtual (Class, "_get_export_options_overrides",
              Get_Export_Options_Overrides_Thunk'Unrestricted_Access);
         end if;
         if Should_Update_Export_Options /= null then
            Registry.Add_Virtual (Class, "_should_update_export_options",
              Should_Update_Export_Options_Thunk'Unrestricted_Access);
         end if;
         if Get_Export_Option_Visibility /= null then
            Registry.Add_Virtual (Class, "_get_export_option_visibility",
              Get_Export_Option_Visibility_Thunk'Unrestricted_Access);
         end if;
         if Get_Export_Option_Warning /= null then
            Registry.Add_Virtual (Class, "_get_export_option_warning",
              Get_Export_Option_Warning_Thunk'Unrestricted_Access);
         end if;
         if Get_Export_Features /= null then
            Registry.Add_Virtual (Class, "_get_export_features", Get_Export_Features_Thunk'Unrestricted_Access);
         end if;
         if Get_Name /= null then
            Registry.Add_Virtual (Class, "_get_name", Get_Name_Thunk'Unrestricted_Access);
         end if;
         if Supports_Platform /= null then
            Registry.Add_Virtual (Class, "_supports_platform", Supports_Platform_Thunk'Unrestricted_Access);
         end if;
         if Get_Android_Dependencies /= null then
            Registry.Add_Virtual (Class, "_get_android_dependencies",
              Get_Android_Dependencies_Thunk'Unrestricted_Access);
         end if;
         if Get_Android_Dependencies_Maven_Repos /= null then
            Registry.Add_Virtual (Class, "_get_android_dependencies_maven_repos",
              Get_Android_Dependencies_Maven_Repos_Thunk'Unrestricted_Access);
         end if;
         if Get_Android_Libraries /= null then
            Registry.Add_Virtual (Class, "_get_android_libraries", Get_Android_Libraries_Thunk'Unrestricted_Access);
         end if;
         if Get_Android_Manifest_Activity_Element_Contents /= null then
            Registry.Add_Virtual (Class, "_get_android_manifest_activity_element_contents",
              Get_Android_Manifest_Activity_Element_Contents_Thunk'Unrestricted_Access);
         end if;
         if Get_Android_Manifest_Application_Element_Contents /= null then
            Registry.Add_Virtual (Class, "_get_android_manifest_application_element_contents",
              Get_Android_Manifest_Application_Element_Contents_Thunk'Unrestricted_Access);
         end if;
         if Get_Android_Manifest_Element_Contents /= null then
            Registry.Add_Virtual (Class, "_get_android_manifest_element_contents",
              Get_Android_Manifest_Element_Contents_Thunk'Unrestricted_Access);
         end if;
         if Update_Android_Prebuilt_Manifest /= null then
            Registry.Add_Virtual (Class, "_update_android_prebuilt_manifest",
              Update_Android_Prebuilt_Manifest_Thunk'Unrestricted_Access);
         end if;
         if Notification /= null then
            Registry.Set_Notification (Class, Notify'Unrestricted_Access);
         end if;
         Registry.Register (Class);
         Run_Queued;
      end Register;

      procedure Add_Signal
        (Signal    : Standard.String;
         Arguments : Godot.Signals.Argument_List := Godot.Signals.NO_ARGUMENTS) is
      begin
         Registry.Add_Signal (Class, Signal, Arguments);
      end Add_Signal;

      type Method_Handler is new Godot.Callables.Handler with record
         Object : System.Address;
         Run    : Method;
      end record;

      overriding procedure Call
        (Self : in out Method_Handler; Arguments : Godot.Variant_Array; Result : in out Godot.Variant);

      overriding procedure Call
        (Self : in out Method_Handler; Arguments : Godot.Variant_Array; Result : in out Godot.Variant)
      is
         pragma Unreferenced (Result);
         Instance : constant System.Address := Registry.Instance_Of (Self.Object, Class);
      begin
         if System."=" (Instance, System.Null_Address) then
            raise Godot.Godot_Error with Name & ": the object of this Callable is gone";
         end if;
         Self.Run (Conversions.To_Pointer (Instance).all, Arguments);
      end Call;

      type Procedure_Binding is new Registry.Method_Binding with record
         Call : Method;
      end record;

      overriding procedure Invoke
        (Self      : Procedure_Binding;
         Instance  : System.Address;
         Arguments : Godot.Variant_Array;
         Result    : in out Godot.Variant);

      overriding procedure Invoke
        (Self      : Procedure_Binding;
         Instance  : System.Address;
         Arguments : Godot.Variant_Array;
         Result    : in out Godot.Variant)
      is
         pragma Unreferenced (Result);
      begin
         Self.Call (Conversions.To_Pointer (Instance).all, Arguments);
      end Invoke;

      type Function_Binding is new Registry.Method_Binding with record
         Call : Function_Method;
      end record;

      overriding procedure Invoke
        (Self      : Function_Binding;
         Instance  : System.Address;
         Arguments : Godot.Variant_Array;
         Result    : in out Godot.Variant);

      overriding procedure Invoke
        (Self      : Function_Binding;
         Instance  : System.Address;
         Arguments : Godot.Variant_Array;
         Result    : in out Godot.Variant) is
      begin
         Self.Call (Conversions.To_Pointer (Instance).all, Arguments, Result);
      end Invoke;

      type Getter_Binding is new Registry.Method_Binding with record
         Get : Getter;
      end record;

      overriding procedure Invoke
        (Self      : Getter_Binding;
         Instance  : System.Address;
         Arguments : Godot.Variant_Array;
         Result    : in out Godot.Variant);

      overriding procedure Invoke
        (Self      : Getter_Binding;
         Instance  : System.Address;
         Arguments : Godot.Variant_Array;
         Result    : in out Godot.Variant)
      is
         pragma Unreferenced (Arguments);
      begin
         Result := Self.Get (Conversions.To_Pointer (Instance).all);
      end Invoke;

      type Setter_Binding is new Registry.Method_Binding with record
         Set : Setter;
      end record;

      overriding procedure Invoke
        (Self      : Setter_Binding;
         Instance  : System.Address;
         Arguments : Godot.Variant_Array;
         Result    : in out Godot.Variant);

      overriding procedure Invoke
        (Self      : Setter_Binding;
         Instance  : System.Address;
         Arguments : Godot.Variant_Array;
         Result    : in out Godot.Variant)
      is
         pragma Unreferenced (Result);
      begin
         Self.Set (Conversions.To_Pointer (Instance).all, Arguments (Arguments'First));
      end Invoke;

      procedure Add_Method
        (Method_Name : Standard.String;
         Call        : not null Method;
         Arguments   : Godot.Signals.Argument_List := Godot.Signals.NO_ARGUMENTS;
         Defaults    : Godot.Variant_Array := Godot.NO_VARIANTS) is
      begin
         Registry.Add_Method
           (Class, Method_Name, new Procedure_Binding'(Call => Call), Arguments, Returns => False,
            Result => Godot.TYPE_NIL, Defaults => Defaults);
      end Add_Method;

      procedure Add_Method
        (Method_Name : Standard.String;
         Call        : not null Function_Method;
         Arguments   : Godot.Signals.Argument_List := Godot.Signals.NO_ARGUMENTS;
         Result      : Godot.Variant_Type := Godot.TYPE_NIL;
         Defaults    : Godot.Variant_Array := Godot.NO_VARIANTS) is
      begin
         Registry.Add_Method
           (Class, Method_Name, new Function_Binding'(Call => Call), Arguments, Returns => True,
            Result => Result, Defaults => Defaults);
      end Add_Method;

      procedure Add_Static_Method
        (Method_Name : Standard.String;
         Call        : not null Godot.Callables.Procedure_Access;
         Arguments   : Godot.Signals.Argument_List := Godot.Signals.NO_ARGUMENTS;
         Defaults    : Godot.Variant_Array := Godot.NO_VARIANTS) is
      begin
         Registry.Add_Static_Method (Class, Method_Name, Call, Arguments, Defaults);
      end Add_Static_Method;

      procedure Add_Static_Method
        (Method_Name : Standard.String;
         Call        : not null Godot.Callables.Function_Access;
         Arguments   : Godot.Signals.Argument_List := Godot.Signals.NO_ARGUMENTS;
         Result      : Godot.Variant_Type := Godot.TYPE_NIL;
         Defaults    : Godot.Variant_Array := Godot.NO_VARIANTS) is
      begin
         Registry.Add_Static_Method (Class, Method_Name, Call, Arguments, Result, Defaults);
      end Add_Static_Method;

      procedure Add_Property
        (Property    : Standard.String;
         Kind        : Godot.Variant_Type;
         Get         : not null Getter;
         Set         : Setter := null;
         Hint        : Godot.Global_Scope.PropertyHint := Godot.Global_Scope.PROPERTY_HINT_NONE;
         Hint_String : Standard.String := "";
         Usage       : Godot.Global_Scope.PropertyUsageFlags := Godot.Global_Scope.PROPERTY_USAGE_DEFAULT) is
      begin
         Registry.Add_Method
           (Class, "get_" & Property, new Getter_Binding'(Get => Get), Godot.Signals.NO_ARGUMENTS,
            Returns => True, Result => Kind);
         if Set /= null then
            Registry.Add_Method
              (Class, "set_" & Property, new Setter_Binding'(Set => Set), [("value", Kind)],
               Returns => False, Result => Godot.TYPE_NIL);
         end if;
         Registry.Add_Property
           (Class, Property, Kind, Interfaces.Unsigned_32 (Godot.Global_Scope.PropertyHint'Enum_Rep (Hint)),
            Hint_String, Interfaces.Unsigned_32 (Usage), (if Set = null then "" else "set_" & Property),
            "get_" & Property);
      end Add_Property;

      function To_Callable (Self : Extended; Call : not null Method) return Godot.Callable is
        (Godot.Callables.To_Callable
           (Method_Handler'(Object => Godot.Handle (Self), Run => Call), Target => Self));

      function Get (Item : Godot.Wrapper'Class) return access Extended is
        (Conversions.To_Pointer (Registry.Instance_Of (Godot.Handle (Item), Class)));

      package body Property is

         type Pointer_1 is access all Value;

         function Get_Thunk (Self : Extended) return Godot.Variant is (To_Variant (Get (Self)));

         procedure Set_Thunk (Self : in out Extended; Item : Godot.Variant) is
         begin
            Set (Self, From_Variant (Item));
         end Set_Thunk;

         procedure Add_To_Class is
         begin
            Add_Property
              (Property_Name, Kind_Of (Pointer_1'(null)), Get_Thunk'Unrestricted_Access,
               Set_Thunk'Unrestricted_Access, Hint, Hint_String, Usage);
         end Add_To_Class;

      begin
         Enqueue (Add_To_Class'Unrestricted_Access);
      end Property;

      package body Read_Only_Property is

         type Pointer_1 is access all Value;

         function Get_Thunk (Self : Extended) return Godot.Variant is (To_Variant (Get (Self)));

         procedure Add_To_Class is
         begin
            Add_Property
              (Property_Name, Kind_Of (Pointer_1'(null)), Get_Thunk'Unrestricted_Access,
               null, Hint, Hint_String, Usage);
         end Add_To_Class;

      begin
         Enqueue (Add_To_Class'Unrestricted_Access);
      end Read_Only_Property;

      package body Function_0 is

         type Pointer_0 is access all Result_Type;

         procedure Thunk
           (Self : in out Extended; Arguments : Godot.Variant_Array; Value : in out Godot.Variant) is
            pragma Unreferenced (Arguments);
         begin
            Value := To_Variant (Result_Type'(Call (Self)));
         end Thunk;

         procedure Add_To_Class is
         begin
            Add_Method (Method_Name, Thunk'Unrestricted_Access, Godot.Signals.NO_ARGUMENTS,
              Result => Kind_Of (Pointer_0'(null)));
         end Add_To_Class;

      begin
         Enqueue (Add_To_Class'Unrestricted_Access);
      end Function_0;

      package body Function_1 is

         type Pointer_1 is access all Argument_1;
         type Pointer_0 is access all Result_Type;

         procedure Thunk
           (Self : in out Extended; Arguments : Godot.Variant_Array; Value : in out Godot.Variant) is
         begin
            Value := To_Variant (Result_Type'(Call (Self, From_Variant (Arguments (Arguments'First + 0)))));
         end Thunk;

         procedure Add_To_Class is
         begin
            Add_Method (Method_Name, Thunk'Unrestricted_Access, [(+Name_1, Kind_Of (Pointer_1'(null)))],
              Result => Kind_Of (Pointer_0'(null)));
         end Add_To_Class;

      begin
         Enqueue (Add_To_Class'Unrestricted_Access);
      end Function_1;

      package body Function_2 is

         type Pointer_1 is access all Argument_1;
         type Pointer_2 is access all Argument_2;
         type Pointer_0 is access all Result_Type;

         procedure Thunk
           (Self : in out Extended; Arguments : Godot.Variant_Array; Value : in out Godot.Variant) is
         begin
            Value := To_Variant (Result_Type'(Call (Self, From_Variant (Arguments (Arguments'First + 0)),
              From_Variant (Arguments (Arguments'First + 1)))));
         end Thunk;

         procedure Add_To_Class is
         begin
            Add_Method (Method_Name, Thunk'Unrestricted_Access, [(+Name_1, Kind_Of (Pointer_1'(null))), (+Name_2,
              Kind_Of (Pointer_2'(null)))], Result => Kind_Of (Pointer_0'(null)));
         end Add_To_Class;

      begin
         Enqueue (Add_To_Class'Unrestricted_Access);
      end Function_2;

      package body Function_3 is

         type Pointer_1 is access all Argument_1;
         type Pointer_2 is access all Argument_2;
         type Pointer_3 is access all Argument_3;
         type Pointer_0 is access all Result_Type;

         procedure Thunk
           (Self : in out Extended; Arguments : Godot.Variant_Array; Value : in out Godot.Variant) is
         begin
            Value := To_Variant (Result_Type'(Call (Self, From_Variant (Arguments (Arguments'First + 0)),
              From_Variant (Arguments (Arguments'First + 1)), From_Variant (Arguments (Arguments'First + 2)))));
         end Thunk;

         procedure Add_To_Class is
         begin
            Add_Method (Method_Name, Thunk'Unrestricted_Access, [(+Name_1, Kind_Of (Pointer_1'(null))), (+Name_2,
              Kind_Of (Pointer_2'(null))), (+Name_3, Kind_Of (Pointer_3'(null)))],
              Result => Kind_Of (Pointer_0'(null)));
         end Add_To_Class;

      begin
         Enqueue (Add_To_Class'Unrestricted_Access);
      end Function_3;

      package body Function_4 is

         type Pointer_1 is access all Argument_1;
         type Pointer_2 is access all Argument_2;
         type Pointer_3 is access all Argument_3;
         type Pointer_4 is access all Argument_4;
         type Pointer_0 is access all Result_Type;

         procedure Thunk
           (Self : in out Extended; Arguments : Godot.Variant_Array; Value : in out Godot.Variant) is
         begin
            Value := To_Variant (Result_Type'(Call (Self, From_Variant (Arguments (Arguments'First + 0)),
              From_Variant (Arguments (Arguments'First + 1)), From_Variant (Arguments (Arguments'First + 2)),
              From_Variant (Arguments (Arguments'First + 3)))));
         end Thunk;

         procedure Add_To_Class is
         begin
            Add_Method (Method_Name, Thunk'Unrestricted_Access, [(+Name_1, Kind_Of (Pointer_1'(null))), (+Name_2,
              Kind_Of (Pointer_2'(null))), (+Name_3, Kind_Of (Pointer_3'(null))), (+Name_4,
              Kind_Of (Pointer_4'(null)))], Result => Kind_Of (Pointer_0'(null)));
         end Add_To_Class;

      begin
         Enqueue (Add_To_Class'Unrestricted_Access);
      end Function_4;

      package body Procedure_0 is

         procedure Thunk (Self : in out Extended; Arguments : Godot.Variant_Array) is
            pragma Unreferenced (Arguments);
         begin
            Call (Self);
         end Thunk;

         procedure Add_To_Class is
         begin
            Add_Method (Method_Name, Thunk'Unrestricted_Access, Godot.Signals.NO_ARGUMENTS);
         end Add_To_Class;

      begin
         Enqueue (Add_To_Class'Unrestricted_Access);
      end Procedure_0;

      package body Procedure_1 is

         type Pointer_1 is access all Argument_1;

         procedure Thunk (Self : in out Extended; Arguments : Godot.Variant_Array) is
         begin
            Call (Self, From_Variant (Arguments (Arguments'First + 0)));
         end Thunk;

         procedure Add_To_Class is
         begin
            Add_Method (Method_Name, Thunk'Unrestricted_Access, [(+Name_1, Kind_Of (Pointer_1'(null)))]);
         end Add_To_Class;

      begin
         Enqueue (Add_To_Class'Unrestricted_Access);
      end Procedure_1;

      package body Procedure_2 is

         type Pointer_1 is access all Argument_1;
         type Pointer_2 is access all Argument_2;

         procedure Thunk (Self : in out Extended; Arguments : Godot.Variant_Array) is
         begin
            Call (Self, From_Variant (Arguments (Arguments'First + 0)), From_Variant (Arguments (Arguments'First + 1)));
         end Thunk;

         procedure Add_To_Class is
         begin
            Add_Method (Method_Name, Thunk'Unrestricted_Access, [(+Name_1, Kind_Of (Pointer_1'(null))), (+Name_2,
              Kind_Of (Pointer_2'(null)))]);
         end Add_To_Class;

      begin
         Enqueue (Add_To_Class'Unrestricted_Access);
      end Procedure_2;

      package body Procedure_3 is

         type Pointer_1 is access all Argument_1;
         type Pointer_2 is access all Argument_2;
         type Pointer_3 is access all Argument_3;

         procedure Thunk (Self : in out Extended; Arguments : Godot.Variant_Array) is
         begin
            Call (Self, From_Variant (Arguments (Arguments'First + 0)), From_Variant (Arguments (Arguments'First + 1)),
              From_Variant (Arguments (Arguments'First + 2)));
         end Thunk;

         procedure Add_To_Class is
         begin
            Add_Method (Method_Name, Thunk'Unrestricted_Access, [(+Name_1, Kind_Of (Pointer_1'(null))), (+Name_2,
              Kind_Of (Pointer_2'(null))), (+Name_3, Kind_Of (Pointer_3'(null)))]);
         end Add_To_Class;

      begin
         Enqueue (Add_To_Class'Unrestricted_Access);
      end Procedure_3;

      package body Procedure_4 is

         type Pointer_1 is access all Argument_1;
         type Pointer_2 is access all Argument_2;
         type Pointer_3 is access all Argument_3;
         type Pointer_4 is access all Argument_4;

         procedure Thunk (Self : in out Extended; Arguments : Godot.Variant_Array) is
         begin
            Call (Self, From_Variant (Arguments (Arguments'First + 0)), From_Variant (Arguments (Arguments'First + 1)),
              From_Variant (Arguments (Arguments'First + 2)), From_Variant (Arguments (Arguments'First + 3)));
         end Thunk;

         procedure Add_To_Class is
         begin
            Add_Method (Method_Name, Thunk'Unrestricted_Access, [(+Name_1, Kind_Of (Pointer_1'(null))), (+Name_2,
              Kind_Of (Pointer_2'(null))), (+Name_3, Kind_Of (Pointer_3'(null))), (+Name_4,
              Kind_Of (Pointer_4'(null)))]);
         end Add_To_Class;

      begin
         Enqueue (Add_To_Class'Unrestricted_Access);
      end Procedure_4;

      package body Signal_0 is

         procedure Emit (Self : Extended) is
         begin
            Self.Emit_Signal (Godot.StringName'(Godot."+" (Signal_Name)));
         end Emit;

         procedure Add_To_Class is
         begin
            Add_Signal (Signal_Name, Godot.Signals.NO_ARGUMENTS);
         end Add_To_Class;

      begin
         Enqueue (Add_To_Class'Unrestricted_Access);
      end Signal_0;

      package body Signal_1 is

         type Pointer_1 is access all Argument_1;

         procedure Emit (Self : Extended; Item_1 : Argument_1) is
         begin
            Self.Emit_Signal (Godot.StringName'(Godot."+" (Signal_Name)), [To_Variant (Item_1)]);
         end Emit;

         procedure Add_To_Class is
         begin
            Add_Signal (Signal_Name, [(+Name_1, Kind_Of (Pointer_1'(null)))]);
         end Add_To_Class;

      begin
         Enqueue (Add_To_Class'Unrestricted_Access);
      end Signal_1;

      package body Signal_2 is

         type Pointer_1 is access all Argument_1;
         type Pointer_2 is access all Argument_2;

         procedure Emit (Self : Extended; Item_1 : Argument_1; Item_2 : Argument_2) is
         begin
            Self.Emit_Signal (Godot.StringName'(Godot."+" (Signal_Name)), [To_Variant (Item_1), To_Variant (Item_2)]);
         end Emit;

         procedure Add_To_Class is
         begin
            Add_Signal (Signal_Name, [(+Name_1, Kind_Of (Pointer_1'(null))), (+Name_2, Kind_Of (Pointer_2'(null)))]);
         end Add_To_Class;

      begin
         Enqueue (Add_To_Class'Unrestricted_Access);
      end Signal_2;

      package body Signal_3 is

         type Pointer_1 is access all Argument_1;
         type Pointer_2 is access all Argument_2;
         type Pointer_3 is access all Argument_3;

         procedure Emit (Self : Extended; Item_1 : Argument_1; Item_2 : Argument_2; Item_3 : Argument_3) is
         begin
            Self.Emit_Signal (Godot.StringName'(Godot."+" (Signal_Name)), [To_Variant (Item_1), To_Variant (Item_2),
              To_Variant (Item_3)]);
         end Emit;

         procedure Add_To_Class is
         begin
            Add_Signal (Signal_Name, [(+Name_1, Kind_Of (Pointer_1'(null))), (+Name_2, Kind_Of (Pointer_2'(null))),
              (+Name_3, Kind_Of (Pointer_3'(null)))]);
         end Add_To_Class;

      begin
         Enqueue (Add_To_Class'Unrestricted_Access);
      end Signal_3;

      package body Signal_4 is

         type Pointer_1 is access all Argument_1;
         type Pointer_2 is access all Argument_2;
         type Pointer_3 is access all Argument_3;
         type Pointer_4 is access all Argument_4;

         procedure Emit
           (Self : Extended; Item_1 : Argument_1; Item_2 : Argument_2; Item_3 : Argument_3; Item_4 : Argument_4) is
         begin
            Self.Emit_Signal (Godot.StringName'(Godot."+" (Signal_Name)), [To_Variant (Item_1), To_Variant (Item_2),
              To_Variant (Item_3), To_Variant (Item_4)]);
         end Emit;

         procedure Add_To_Class is
         begin
            Add_Signal (Signal_Name, [(+Name_1, Kind_Of (Pointer_1'(null))), (+Name_2, Kind_Of (Pointer_2'(null))),
              (+Name_3, Kind_Of (Pointer_3'(null))), (+Name_4, Kind_Of (Pointer_4'(null)))]);
         end Add_To_Class;

      begin
         Enqueue (Add_To_Class'Unrestricted_Access);
      end Signal_4;

   end Extension;

   procedure Register is
   begin
      Runtime.Register_Class ("EditorExportPlugin", Godot.EditorExportPlugin.EditorExportPlugin'Tag, Make'Access,
        Counted => True);
   end Register;

begin
   Register;
end Godot.EditorExportPlugin;
