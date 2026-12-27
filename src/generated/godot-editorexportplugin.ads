--  GENERATED from extension_api.json by tools/generate.py. DO NOT EDIT.
--  Regenerate with: make generate

with Godot.Callables;
with Godot.Classes;
with Godot.Global_Scope;
with Godot.Properties;
with Godot.RefCounted;
with Godot.Signals;
with Interfaces;
limited with Godot.EditorExportPlatform;
limited with Godot.EditorExportPreset;
limited with Godot.Node;
limited with Godot.Resource;

package Godot.EditorExportPlugin is

   --  A script that is executed when exporting the project.
   --
   --  EditorExportPlugins are automatically invoked whenever the user exports the project. They can be used to
   --  modify scenes and resources during project export based on what Feature Tags
   --  ($DOCS_URL/tutorials/export/feature_tags.html) are set. For each plugin, Export_Begin is called at the
   --  beginning of the export process and then Export_File is called for each exported file.
   --  Register a EditorExportPlugin by creating a new EditorPlugin and calling its
   --  EditorPlugin.Add_Export_Plugin method.
   type EditorExportPlugin is new Godot.RefCounted.RefCounted with null record;

   --  A new EditorExportPlugin, like EditorExportPlugin.new () in GDScript.
   function Create return EditorExportPlugin'Class;

   --  Adds a shared object or a directory containing only shared objects with the given Tags and destination
   --  Path.
   --  Note: In case of macOS exports, those shared objects will be added to Frameworks directory of app bundle.
   --  In case of a directory code-sign will error if you place non code object in directory.
   procedure Add_Shared_Object
     (Self   : Godot.EditorExportPlugin.EditorExportPlugin;
      Path   : Godot.GString;
      Tags   : Godot.PackedStringArray;
      Target : Godot.GString);

   --  Adds a custom file to be exported. Path is the virtual path that can be used to load the file, File is the
   --  binary data of the file.
   --  When called inside Export_File and Remap is true, the current file will not be exported, but instead
   --  remapped to this custom file. Remap is ignored when called in other places.
   --  File will not be imported, so consider using Customize_Resource to remap imported resources.
   procedure Add_File
     (Self  : Godot.EditorExportPlugin.EditorExportPlugin;
      Path  : Godot.GString;
      File  : Godot.PackedByteArray;
      Remap : Boolean);

   --  Adds a static library from the given Path to the Apple embedded platform project.
   procedure Add_Apple_Embedded_Platform_Project_Static_Lib
     (Self : Godot.EditorExportPlugin.EditorExportPlugin;
      Path : Godot.GString);

   --  Adds a static library (*.a) or a dynamic library (*.dylib, *.framework) to the Linking Phase to the Apple
   --  embedded platform's Xcode project.
   procedure Add_Apple_Embedded_Platform_Framework
     (Self : Godot.EditorExportPlugin.EditorExportPlugin;
      Path : Godot.GString);

   --  Adds a dynamic library (*.dylib, *.framework) to the Linking Phase in the Apple embedded platform's Xcode
   --  project and embeds it into the resulting binary.
   --  Note: For static libraries (*.a), this works in the same way as Add_Apple_Embedded_Platform_Framework.
   --  Note: This method should not be used for System libraries as they are already present on the device.
   procedure Add_Apple_Embedded_Platform_Embedded_Framework
     (Self : Godot.EditorExportPlugin.EditorExportPlugin;
      Path : Godot.GString);

   --  Adds additional fields to the Apple embedded platform's project Info.plist file.
   procedure Add_Apple_Embedded_Platform_Plist_Content
     (Self          : Godot.EditorExportPlugin.EditorExportPlugin;
      Plist_Content : Godot.GString);

   --  Adds linker flags for the Apple embedded platform export.
   procedure Add_Apple_Embedded_Platform_Linker_Flags
     (Self  : Godot.EditorExportPlugin.EditorExportPlugin;
      Flags : Godot.GString);

   --  Adds an Apple embedded platform bundle file from the given Path to the exported project.
   procedure Add_Apple_Embedded_Platform_Bundle_File
     (Self : Godot.EditorExportPlugin.EditorExportPlugin;
      Path : Godot.GString);

   --  Adds C++ code to the Apple embedded platform export. The final code is created from the code appended by
   --  each active export plugin.
   procedure Add_Apple_Embedded_Platform_Cpp_Code
     (Self : Godot.EditorExportPlugin.EditorExportPlugin;
      Code : Godot.GString);

   --  Adds a Swift Package Manager package to the Apple embedded platform's Xcode project. The Url is the URL of
   --  the package, Version is the version requirement (e.g. "1.0.0"), and Products is an array of product names
   --  to include from the package.
   --  Note: Only supported on iOS and visionOS.
   procedure Add_Apple_Embedded_Platform_Spm_Package
     (Self     : Godot.EditorExportPlugin.EditorExportPlugin;
      Url      : Godot.GString;
      Version  : Godot.GString;
      Products : Godot.PackedStringArray);

   --  Adds a static library from the given Path to the iOS project.
   procedure Add_Ios_Project_Static_Lib (Self : Godot.EditorExportPlugin.EditorExportPlugin; Path : Godot.GString);

   --  Adds a static library (*.a) or a dynamic library (*.dylib, *.framework) to the Linking Phase to the iOS
   --  Xcode project.
   procedure Add_Ios_Framework (Self : Godot.EditorExportPlugin.EditorExportPlugin; Path : Godot.GString);

   --  Adds a dynamic library (*.dylib, *.framework) to Linking Phase in iOS's Xcode project and embeds it into
   --  resulting binary.
   --  Note: For static libraries (*.a), this works the in same way as Add_Apple_Embedded_Platform_Framework.
   --  Note: This method should not be used for System libraries as they are already present on the device.
   procedure Add_Ios_Embedded_Framework (Self : Godot.EditorExportPlugin.EditorExportPlugin; Path : Godot.GString);

   --  Adds additional fields to the iOS project Info.plist file.
   procedure Add_Ios_Plist_Content
     (Self          : Godot.EditorExportPlugin.EditorExportPlugin;
      Plist_Content : Godot.GString);

   --  Adds linker flags for the iOS export.
   procedure Add_Ios_Linker_Flags (Self : Godot.EditorExportPlugin.EditorExportPlugin; Flags : Godot.GString);

   --  Adds an iOS bundle file from the given Path to the exported project.
   procedure Add_Ios_Bundle_File (Self : Godot.EditorExportPlugin.EditorExportPlugin; Path : Godot.GString);

   --  Adds C++ code to the iOS export. The final code is created from the code appended by each active export
   --  plugin.
   procedure Add_Ios_Cpp_Code (Self : Godot.EditorExportPlugin.EditorExportPlugin; Code : Godot.GString);

   --  Adds file or directory matching Path to PlugIns directory of macOS app bundle.
   --  Note: This is useful only for macOS exports.
   procedure Add_Macos_Plugin_File (Self : Godot.EditorExportPlugin.EditorExportPlugin; Path : Godot.GString);

   --  To be called inside Export_File. Skips the current file, so it's not included in the export.
   procedure Skip (Self : Godot.EditorExportPlugin.EditorExportPlugin);

   --  Returns the current value of an export option supplied by Get_Export_Options.
   function Get_Option
     (Self : Godot.EditorExportPlugin.EditorExportPlugin;
      Name : Godot.StringName) return Godot.Variant;

   --  Returns currently used export preset.
   function Get_Export_Preset
     (Self : Godot.EditorExportPlugin.EditorExportPlugin) return Godot.EditorExportPreset.EditorExportPreset'Class;

   --  Returns currently used export platform.
   function Get_Export_Platform
     (Self : Godot.EditorExportPlugin.EditorExportPlugin)
     return Godot.EditorExportPlatform.EditorExportPlatform'Class;

   --  Make Extended, an Ada type derived from EditorExportPlugin, a new Godot class named Name. Give the
   --  procedures that override Godot's virtual methods (Ready => My_Ready'Access...); leave out the others.
   --  Instantiate at library level, and call Register when your library initializes at the Scene level (on the
   --  main thread).
   --  Runs_In_Editor: run the class's code in the editor too, as GDScript's @tool does.
   generic
      type Extended is new Godot.EditorExportPlugin.EditorExportPlugin with private;
      Name : Standard.String;
      Runs_In_Editor : Boolean := False;
      --  Every notification the object receives, as _notification in GDScript: What is one of the
      --  NOTIFICATION_ constants of this class and its ancestors, such as NOTIFICATION_READY.
      Notification : access procedure (Self : in out Extended; What : Integer) := null;
      --  The class options and object callbacks below are documented in Godot.Classes.
      Is_Abstract : Boolean := False;
      Is_Virtual : Boolean := False;
      Icon : Standard.String := "";
      Image : access function (Self : Extended) return Standard.String := null;
      Revert_Property : access function
        (Self : Extended; Property : Standard.String; Value : out Godot.Variant) return Boolean := null;
      Validate_Property : access procedure
        (Self : Extended; Property : Standard.String; Usage : in out Godot.Global_Scope.PropertyUsageFlags)
        := null;
      Get_Property : access function
        (Self : Extended; Property : Standard.String; Value : out Godot.Variant) return Boolean := null;
      Set_Property : access function
        (Self : in out Extended; Property : Standard.String; Value : Godot.Variant) return Boolean := null;
      Property_List : access function (Self : Extended) return Godot.Properties.Property_List := null;
      --  Virtual method to be overridden by the user. Called for each exported file before Customize_Resource
      --  and Customize_Scene. The arguments can be used to identify the file. Path is the path of the file,
      --  Type_Value is the Resource represented by the file (e.g. PackedScene), and Features is the list of
      --  features for the export.
      --  Calling Skip inside this callback will make the file not included in the export.
      Export_File :
        access procedure
          (Self       : in out Extended;
           Path       : Godot.GString;
           Type_Value : Godot.GString;
           Features   : Godot.PackedStringArray) := null;
      --  Virtual method to be overridden by the user. It is called when the export starts and provides all
      --  information about the export. Features is the list of features for the export, Is_Debug is true for
      --  debug builds, Path is the target path for the exported project. Flags is only used when running a
      --  runnable profile, e.g. when using native run on Android.
      Export_Begin :
        access procedure
          (Self     : in out Extended;
           Features : Godot.PackedStringArray;
           Is_Debug : Boolean;
           Path     : Godot.GString;
           Flags    : Interfaces.Unsigned_32) := null;
      --  Virtual method to be overridden by the user. Called when the export is finished.
      Export_End :
        access procedure
          (Self : in out Extended) := null;
      --  This is called after Xcode project generation, but before it is built.
      --  Note: Only supported on iOS and visionOS.
      End_Generate_Apple_Embedded_Project :
        access procedure
          (Self               : in out Extended;
           Path               : Godot.GString;
           Will_Build_Archive : Boolean) := null;
      --  Return true if this plugin will customize resources based on the platform and features used.
      --  When enabled, Get_Customization_Configuration_Hash and Customize_Resource will be called and must be
      --  implemented.
      Begin_Customize_Resources :
        access function
          (Self     : in out Extended;
           Platform : Godot.EditorExportPlatform.EditorExportPlatform'Class;
           Features : Godot.PackedStringArray)
          return Boolean := null;
      --  Customize a resource. If changes are made to it, return the same or a new resource. Otherwise,
      --  return null. When a new resource is returned, Resource will be replaced by a copy of the new
      --  resource.
      --  The Path argument is only used when customizing an actual file, otherwise this means that this
      --  resource is part of another one and it will be empty.
      --  Implementing this method is required if Begin_Customize_Resources returns true.
      --  Note: When customizing any of the following types and returning another resource, the other resource
      --  should not be skipped using Skip in Export_File:
      --  - AtlasTexture
      --  - CompressedCubemap
      --  - CompressedCubemapArray
      --  - CompressedTexture2D
      --  - CompressedTexture2DArray
      --  - CompressedTexture3D
      Customize_Resource :
        access function
          (Self           : in out Extended;
           Resource_Value : Godot.Resource.Resource'Class;
           Path           : Godot.GString)
          return Godot.Resource.Resource'Class := null;
      --  Return true if this plugin will customize scenes based on the platform and features used.
      --  When enabled, Get_Customization_Configuration_Hash and Customize_Scene will be called and must be
      --  implemented.
      --  Note: Customize_Scene will only be called for scenes that have been modified since the last export.
      Begin_Customize_Scenes :
        access function
          (Self     : in out Extended;
           Platform : Godot.EditorExportPlatform.EditorExportPlatform'Class;
           Features : Godot.PackedStringArray)
          return Boolean := null;
      --  Customize a scene. If changes are made to it, return the same or a new scene. Otherwise, return
      --  null. If a new scene is returned, it is up to you to dispose of the old one.
      --  Implementing this method is required if Begin_Customize_Scenes returns true.
      --  Note: To change a variable in your scene, use the @export annotation when declaring it.
      Customize_Scene :
        access function
          (Self  : in out Extended;
           Scene : Godot.Node.Node'Class;
           Path  : Godot.GString)
          return Godot.Node.Node'Class := null;
      --  Return a hash based on the configuration passed (for both scenes and resources). This helps keep
      --  separate caches for separate export configurations.
      --  Implementing this method is required if Begin_Customize_Resources returns true.
      --  Note: Customize_Resource and Customize_Scene will not be called when the EditorExportPlugin script
      --  is modified unless this hash changes too.
      Get_Customization_Configuration_Hash :
        access function
          (Self : in out Extended)
          return Interfaces.Unsigned_64 := null;
      --  This is called when the customization process for scenes ends.
      End_Customize_Scenes :
        access procedure
          (Self : in out Extended) := null;
      --  This is called when the customization process for resources ends.
      End_Customize_Resources :
        access procedure
          (Self : in out Extended) := null;
      --  Return a list of export options that can be configured for this export plugin.
      --  Each element in the return value is a Dictionary with the following keys:
      --  - option: A dictionary with the structure documented by Object.Get_Property_List, but all keys are
      --  optional.
      --  - default_value: The default value for this option.
      --  - update_visibility: An optional boolean value. If set to true, the preset will emit
      --  Object.property_list_changed when the option is changed.
      Get_Export_Options :
        access function
          (Self     : in out Extended;
           Platform : Godot.EditorExportPlatform.EditorExportPlatform'Class)
          return Godot.GArray := null;
      --  Return a Dictionary of override values for export options, that will be used instead of
      --  user-provided values. Overridden options will be hidden from the user interface.
      --
      --    class MyExportPlugin extends EditorExportPlugin:
      --        func _get_name() -> String:
      --            return "MyExportPlugin"
      --
      --        func _supports_platform(platform) -> bool:
      --            if platform is EditorExportPlatformPC:
      --                # Run on all desktop platforms including Windows, MacOS and Linux.
      --                return true
      --            return false
      --
      --        func _get_export_options_overrides(platform) -> Dictionary:
      --            # Override "Embed PCK" to always be enabled.
      --            return {
      --                "binary_format/embed_pck": true,
      --            }
      Get_Export_Options_Overrides :
        access function
          (Self     : in out Extended;
           Platform : Godot.EditorExportPlatform.EditorExportPlatform'Class)
          return Godot.Dictionary := null;
      --  Return true if the result of Get_Export_Options has changed and the export options of the preset
      --  corresponding to Platform should be updated.
      Should_Update_Export_Options :
        access function
          (Self     : in out Extended;
           Platform : Godot.EditorExportPlatform.EditorExportPlatform'Class)
          return Boolean := null;
      --  Validates Option and returns the visibility for the specified Platform. The default implementation
      --  returns true for all options.
      Get_Export_Option_Visibility :
        access function
          (Self     : in out Extended;
           Platform : Godot.EditorExportPlatform.EditorExportPlatform'Class;
           Option   : Godot.GString)
          return Boolean := null;
      --  Check the requirements for the given Option and return a non-empty warning string if they are not
      --  met.
      --  Note: Use Get_Option to check the value of the export options.
      Get_Export_Option_Warning :
        access function
          (Self     : in out Extended;
           Platform : Godot.EditorExportPlatform.EditorExportPlatform'Class;
           Option   : Godot.GString)
          return Godot.GString := null;
      --  Return a PackedStringArray of additional features this preset, for the given Platform, should have.
      Get_Export_Features :
        access function
          (Self     : in out Extended;
           Platform : Godot.EditorExportPlatform.EditorExportPlatform'Class;
           Debug    : Boolean)
          return Godot.PackedStringArray := null;
      --  Return the name identifier of this plugin (for future identification by the exporter). The plugins
      --  are sorted by name before exporting.
      --  Implementing this method is required.
      Get_Name :
        access function
          (Self : in out Extended)
          return Godot.GString := null;
      --  Return true if the plugin supports the given Platform.
      Supports_Platform :
        access function
          (Self     : in out Extended;
           Platform : Godot.EditorExportPlatform.EditorExportPlatform'Class)
          return Boolean := null;
      --  Virtual method to be overridden by the user. This is called to retrieve the set of Android
      --  dependencies provided by this plugin. Each returned Android dependency should have the format of an
      --  Android remote binary dependency: org.godot.example:my-plugin:0.0.0
      --  For more information see Android documentation on dependencies
      --  (https://developer.android.com/build/dependencies?agpversion=4.1#dependency-types).
      --  Note: Only supported on Android and requires
      --  EditorExportPlatformAndroid.gradle_build/use_gradle_build to be enabled.
      Get_Android_Dependencies :
        access function
          (Self     : in out Extended;
           Platform : Godot.EditorExportPlatform.EditorExportPlatform'Class;
           Debug    : Boolean)
          return Godot.PackedStringArray := null;
      --  Virtual method to be overridden by the user. This is called to retrieve the URLs of Maven
      --  repositories for the set of Android dependencies provided by this plugin.
      --  For more information see Gradle documentation on dependency management
      --  (https://docs.gradle.org/current/userguide/dependency_management.html#sec:maven_repo).
      --  Note: Google's Maven repo and the Maven Central repo are already included by default.
      --  Note: Only supported on Android and requires
      --  EditorExportPlatformAndroid.gradle_build/use_gradle_build to be enabled.
      Get_Android_Dependencies_Maven_Repos :
        access function
          (Self     : in out Extended;
           Platform : Godot.EditorExportPlatform.EditorExportPlatform'Class;
           Debug    : Boolean)
          return Godot.PackedStringArray := null;
      --  Virtual method to be overridden by the user. This is called to retrieve the local paths of the
      --  Android libraries archive (AAR) files provided by this plugin.
      --  Note: Relative paths must be relative to Godot's res://addons/ directory. For example, an AAR file
      --  located under res://addons/hello_world_plugin/HelloWorld.release.aar can be returned as an absolute
      --  path using res://addons/hello_world_plugin/HelloWorld.release.aar or a relative path using
      --  hello_world_plugin/HelloWorld.release.aar.
      --  Note: Only supported on Android and requires
      --  EditorExportPlatformAndroid.gradle_build/use_gradle_build to be enabled.
      Get_Android_Libraries :
        access function
          (Self     : in out Extended;
           Platform : Godot.EditorExportPlatform.EditorExportPlatform'Class;
           Debug    : Boolean)
          return Godot.PackedStringArray := null;
      --  Virtual method to be overridden by the user. This is used at export time to update the contents of
      --  the activity element in the generated Android manifest.
      --  Note: Only supported on Android and requires
      --  EditorExportPlatformAndroid.gradle_build/use_gradle_build to be enabled.
      Get_Android_Manifest_Activity_Element_Contents :
        access function
          (Self     : in out Extended;
           Platform : Godot.EditorExportPlatform.EditorExportPlatform'Class;
           Debug    : Boolean)
          return Godot.GString := null;
      --  Virtual method to be overridden by the user. This is used at export time to update the contents of
      --  the application element in the generated Android manifest.
      --  Note: Only supported on Android and requires
      --  EditorExportPlatformAndroid.gradle_build/use_gradle_build to be enabled.
      Get_Android_Manifest_Application_Element_Contents :
        access function
          (Self     : in out Extended;
           Platform : Godot.EditorExportPlatform.EditorExportPlatform'Class;
           Debug    : Boolean)
          return Godot.GString := null;
      --  Virtual method to be overridden by the user. This is used at export time to update the contents of
      --  the manifest element in the generated Android manifest.
      --  Note: Only supported on Android and requires
      --  EditorExportPlatformAndroid.gradle_build/use_gradle_build to be enabled.
      Get_Android_Manifest_Element_Contents :
        access function
          (Self     : in out Extended;
           Platform : Godot.EditorExportPlatform.EditorExportPlatform'Class;
           Debug    : Boolean)
          return Godot.GString := null;
      --  Provide access to the Android prebuilt manifest and allows the plugin to modify it if needed.
      --  Implementers of this virtual method should take the binary manifest data from Manifest_Data, copy
      --  it, modify it, and then return it with the modifications.
      --  If no modifications are needed, then an empty PackedByteArray should be returned.
      Update_Android_Prebuilt_Manifest :
        access function
          (Self          : in out Extended;
           Platform      : Godot.EditorExportPlatform.EditorExportPlatform'Class;
           Manifest_Data : Godot.PackedByteArray)
          return Godot.PackedByteArray := null;
   package Extension is

      package Shared is new Godot.Classes
        (Extended, Name, "EditorExportPlugin", Runs_In_Editor, Notification, Is_Abstract, Is_Virtual, Icon, Image,
         Revert_Property, Validate_Property, Get_Property, Set_Property, Property_List);

      --  Make the class known to Godot, with the overrides given and every method, property and signal
      --  instantiated so far.
      procedure Register;

      --  Methods, properties and signals: see Godot.Classes, which documents them.
      procedure Add_Signal
        (Signal    : Standard.String;
         Arguments : Godot.Signals.Argument_List := Godot.Signals.NO_ARGUMENTS) renames Shared.Add_Signal;
      subtype Method is Shared.Method;
      function To_Callable (Self : Extended; Call : not null Method) return Godot.Callable
        renames Shared.To_Callable;
      procedure Add_Method
        (Method_Name : Standard.String;
         Call        : not null Method;
         Arguments   : Godot.Signals.Argument_List := Godot.Signals.NO_ARGUMENTS;
         Defaults    : Godot.Variant_Array := Godot.NO_VARIANTS) renames Shared.Add_Method;
      subtype Function_Method is Shared.Function_Method;
      procedure Add_Method
        (Method_Name : Standard.String;
         Call        : not null Function_Method;
         Arguments   : Godot.Signals.Argument_List := Godot.Signals.NO_ARGUMENTS;
         Result      : Godot.Variant_Type := Godot.TYPE_NIL;
         Defaults    : Godot.Variant_Array := Godot.NO_VARIANTS) renames Shared.Add_Method;
      procedure Add_Static_Method
        (Method_Name : Standard.String;
         Call        : not null Godot.Callables.Procedure_Access;
         Arguments   : Godot.Signals.Argument_List := Godot.Signals.NO_ARGUMENTS;
         Defaults    : Godot.Variant_Array := Godot.NO_VARIANTS) renames Shared.Add_Static_Method;
      procedure Add_Static_Method
        (Method_Name : Standard.String;
         Call        : not null Godot.Callables.Function_Access;
         Arguments   : Godot.Signals.Argument_List := Godot.Signals.NO_ARGUMENTS;
         Result      : Godot.Variant_Type := Godot.TYPE_NIL;
         Defaults    : Godot.Variant_Array := Godot.NO_VARIANTS) renames Shared.Add_Static_Method;
      subtype Getter is Shared.Getter;
      subtype Setter is Shared.Setter;
      procedure Add_Property
        (Property    : Standard.String;
         Kind        : Godot.Variant_Type;
         Get         : not null Getter;
         Set         : Setter := null;
         Hint        : Godot.Global_Scope.PropertyHint := Godot.Global_Scope.PROPERTY_HINT_NONE;
         Hint_String : Standard.String := "";
         Usage       : Godot.Global_Scope.PropertyUsageFlags := Godot.Global_Scope.PROPERTY_USAGE_DEFAULT)
        renames Shared.Add_Property;
      function Get (Item : Godot.Wrapper'Class) return access Extended renames Shared.Get;
      procedure Add_Constant
        (Constant_Name : Standard.String;
         Value         : Long_Long_Integer;
         Enum_Name     : Standard.String := "";
         Bitfield      : Boolean := False) renames Shared.Add_Constant;
      procedure Add_Group (Group_Name : Standard.String; Prefix : Standard.String := "")
        renames Shared.Add_Group;
      procedure Add_Subgroup (Subgroup_Name : Standard.String; Prefix : Standard.String := "")
        renames Shared.Add_Subgroup;
      procedure Add_Editor_Plugin renames Shared.Add_Editor_Plugin;

      --  Typed properties of common types, added by plain calls after Register (see Godot.Classes.Typed).
      package Booleans is new Shared.Typed (Boolean, Godot.To_Variant, Godot.From_Variant, Godot.Kind_Of);
      package Integers is new Shared.Typed
        (Long_Long_Integer, Godot.To_Variant, Godot.From_Variant, Godot.Kind_Of);
      package Floats is new Shared.Typed (Long_Float, Godot.To_Variant, Godot.From_Variant, Godot.Kind_Of);
      package Strings is new Shared.Typed
        (Standard.String, Godot.To_Variant, Godot.From_Variant, Godot.Kind_Of);
      package Vector2s is new Shared.Typed
        (Godot.Vector2, Godot.To_Variant, Godot.From_Variant, Godot.Kind_Of);
      package Vector3s is new Shared.Typed
        (Godot.Vector3, Godot.To_Variant, Godot.From_Variant, Godot.Kind_Of);

      generic package Property renames Shared.Property;
      generic package Read_Only_Property renames Shared.Read_Only_Property;
      generic package Indexed_Property renames Shared.Indexed_Property;
      generic package Typed renames Shared.Typed;
      generic package Enumeration renames Shared.Enumeration;
      generic package Group renames Shared.Group;
      generic package Subgroup renames Shared.Subgroup;
      generic package Function_0 renames Shared.Function_0;
      generic package Function_1 renames Shared.Function_1;
      generic package Function_2 renames Shared.Function_2;
      generic package Function_3 renames Shared.Function_3;
      generic package Function_4 renames Shared.Function_4;
      generic package Procedure_0 renames Shared.Procedure_0;
      generic package Procedure_1 renames Shared.Procedure_1;
      generic package Procedure_2 renames Shared.Procedure_2;
      generic package Procedure_3 renames Shared.Procedure_3;
      generic package Procedure_4 renames Shared.Procedure_4;
      generic package Signal_0 renames Shared.Signal_0;
      generic package Signal_1 renames Shared.Signal_1;
      generic package Signal_2 renames Shared.Signal_2;
      generic package Signal_3 renames Shared.Signal_3;
      generic package Signal_4 renames Shared.Signal_4;
      generic package Script_Procedure_0 renames Shared.Script_Procedure_0;
      generic package Script_Procedure_1 renames Shared.Script_Procedure_1;
      generic package Script_Procedure_2 renames Shared.Script_Procedure_2;
      generic package Script_Procedure_3 renames Shared.Script_Procedure_3;
      generic package Script_Procedure_4 renames Shared.Script_Procedure_4;
      generic package Script_Function_0 renames Shared.Script_Function_0;
      generic package Script_Function_1 renames Shared.Script_Function_1;
      generic package Script_Function_2 renames Shared.Script_Function_2;
      generic package Script_Function_3 renames Shared.Script_Function_3;
      generic package Script_Function_4 renames Shared.Script_Function_4;

   end Extension;

private

   --  Tell the runtime about this class, as the package elaborates.
   procedure Register;

end Godot.EditorExportPlugin;
