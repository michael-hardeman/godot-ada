--  GENERATED from extension_api.json by tools/generate.py. DO NOT EDIT.
--  Regenerate with: make generate

with Godot.Callables;
with Godot.Classes;
with Godot.EditorExportPlatform;
with Godot.Global_Scope;
with Godot.Properties;
with Godot.Signals;
limited with Godot.EditorExportPreset;
limited with Godot.Texture2D;

package Godot.EditorExportPlatformExtension is

   --  Base class for custom EditorExportPlatform implementations (plugins).
   --
   --  External EditorExportPlatform implementations should inherit from this class.
   --  To use EditorExportPlatform, register it using the EditorPlugin.Add_Export_Platform method first.
   type EditorExportPlatformExtension is new Godot.EditorExportPlatform.EditorExportPlatform with null record;

   --  A new EditorExportPlatformExtension, like EditorExportPlatformExtension.new () in GDScript.
   function Create return EditorExportPlatformExtension'Class;

   --  Sets current configuration error message text. This method should be called only from the Can_Export,
   --  Has_Valid_Export_Configuration, or Has_Valid_Project_Configuration implementations.
   procedure Set_Config_Error
     (Self       : Godot.EditorExportPlatformExtension.EditorExportPlatformExtension;
      Error_Text : Godot.GString);

   --  Returns current configuration error message text. This method should be called only from the Can_Export,
   --  Has_Valid_Export_Configuration, or Has_Valid_Project_Configuration implementations.
   function Get_Config_Error
     (Self : Godot.EditorExportPlatformExtension.EditorExportPlatformExtension) return Godot.GString;

   --  Set to true is export templates are missing from the current configuration. This method should be called
   --  only from the Can_Export, Has_Valid_Export_Configuration, or Has_Valid_Project_Configuration
   --  implementations.
   procedure Set_Config_Missing_Templates
     (Self              : Godot.EditorExportPlatformExtension.EditorExportPlatformExtension;
      Missing_Templates : Boolean);

   --  Returns true is export templates are missing from the current configuration. This method should be called
   --  only from the Can_Export, Has_Valid_Export_Configuration, or Has_Valid_Project_Configuration
   --  implementations.
   function Get_Config_Missing_Templates
     (Self : Godot.EditorExportPlatformExtension.EditorExportPlatformExtension) return Boolean;

   --  Make Extended, an Ada type derived from EditorExportPlatformExtension, a new Godot class named Name. Give
   --  the procedures that override Godot's virtual methods (Ready => My_Ready'Access...); leave out the others.
   --  Instantiate at library level, and call Register when your library initializes at the Scene level (on the
   --  main thread).
   --  Runs_In_Editor: run the class's code in the editor too, as GDScript's @tool does.
   generic
      type Extended is new Godot.EditorExportPlatformExtension.EditorExportPlatformExtension with private;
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
      --  Returns array of platform specific features for the specified Preset.
      Get_Preset_Features :
        access function
          (Self   : in out Extended;
           Preset : Godot.EditorExportPreset.EditorExportPreset'Class)
          return Godot.PackedStringArray := null;
      --  Returns true if specified file is a valid executable (native executable or script) for the target
      --  platform.
      Is_Executable :
        access function
          (Self : in out Extended;
           Path : Godot.GString)
          return Boolean := null;
      --  Returns a property list, as an Array of dictionaries. Each Dictionary must at least contain the
      --  name: StringName and type: Variant.Type entries.
      --  Additionally, the following keys are supported:
      --  - hint: PropertyHint
      --  - hint_string: String
      --  - usage: PropertyUsageFlags
      --  - class_name: StringName
      --  - default_value: Variant, default value of the property.
      --  - update_visibility: bool, if set to true, Get_Export_Option_Visibility is called for each property
      --  when this property is changed.
      --  - required: bool, if set to true, this property warnings are critical, and should be resolved to
      --  make export possible. This value is a hint for the Has_Valid_Export_Configuration implementation,
      --  and not used by the engine directly.
      --  See also Object.Get_Property_List.
      Get_Export_Options :
        access function
          (Self : in out Extended)
          return Godot.GArray := null;
      --  Returns true if export options list is changed and presets should be updated.
      Should_Update_Export_Options :
        access function
          (Self : in out Extended)
          return Boolean := null;
      --  Validates Option and returns visibility for the specified Preset. Default implementation return true
      --  for all options.
      Get_Export_Option_Visibility :
        access function
          (Self   : in out Extended;
           Preset : Godot.EditorExportPreset.EditorExportPreset'Class;
           Option : Godot.GString)
          return Boolean := null;
      --  Validates Option and returns warning message for the specified Preset. Default implementation return
      --  empty string for all options.
      Get_Export_Option_Warning :
        access function
          (Self   : in out Extended;
           Preset : Godot.EditorExportPreset.EditorExportPreset'Class;
           Option : Godot.StringName)
          return Godot.GString := null;
      --  Returns target OS name.
      Get_Os_Name :
        access function
          (Self : in out Extended)
          return Godot.GString := null;
      --  Returns export platform name.
      Get_Name :
        access function
          (Self : in out Extended)
          return Godot.GString := null;
      --  Returns the platform logo displayed in the export dialog. The logo should be 32x32 pixels, adjusted
      --  for the current editor scale (see EditorInterface.Get_Editor_Scale).
      Get_Logo :
        access function
          (Self : in out Extended)
          return Godot.Texture2D.Texture2D'Class := null;
      --  Returns true if remote deploy options are changed and editor interface should be updated.
      Poll_Export :
        access function
          (Self : in out Extended)
          return Boolean := null;
      --  Returns the number of devices (or other options) available in the remote deploy menu.
      Get_Options_Count :
        access function
          (Self : in out Extended)
          return Integer := null;
      --  Returns tooltip of the remote deploy menu button.
      Get_Options_Tooltip :
        access function
          (Self : in out Extended)
          return Godot.GString := null;
      --  Returns the item icon for the specified Device in the remote deploy menu. The icon should be 16x16
      --  pixels, adjusted for the current editor scale (see EditorInterface.Get_Editor_Scale).
      Get_Option_Icon :
        access function
          (Self   : in out Extended;
           Device : Integer)
          return Godot.Texture2D.Texture2D'Class := null;
      --  Returns remote deploy menu item label for the specified Device.
      Get_Option_Label :
        access function
          (Self   : in out Extended;
           Device : Integer)
          return Godot.GString := null;
      --  Returns remote deploy menu item tooltip for the specified Device.
      Get_Option_Tooltip :
        access function
          (Self   : in out Extended;
           Device : Integer)
          return Godot.GString := null;
      --  Returns device architecture for remote deploy.
      Get_Device_Architecture :
        access function
          (Self   : in out Extended;
           Device : Integer)
          return Godot.GString := null;
      --  Called by the editor before platform is unregistered.
      Cleanup :
        access procedure
          (Self : in out Extended) := null;
      --  This method is called when Device remote deploy menu option is selected.
      --  Implementation should export project to a temporary location, upload and run it on the specific
      --  Device, or perform another action associated with the menu item.
      Run :
        access function
          (Self        : in out Extended;
           Preset      : Godot.EditorExportPreset.EditorExportPreset'Class;
           Device      : Integer;
           Debug_Flags : Godot.EditorExportPlatform.DebugFlags)
          return Godot.Global_Scope.Error := null;
      --  Returns the icon of the remote deploy menu button. The icon should be 16x16 pixels, adjusted for the
      --  current editor scale (see EditorInterface.Get_Editor_Scale).
      Get_Run_Icon :
        access function
          (Self : in out Extended)
          return Godot.Texture2D.Texture2D'Class := null;
      --  Returns true if the specified Preset is valid and can be exported. Use Set_Config_Error and
      --  Set_Config_Missing_Templates to set error details.
      --  Usual implementations call Has_Valid_Export_Configuration and Has_Valid_Project_Configuration to
      --  determine if exporting is possible.
      Can_Export :
        access function
          (Self   : in out Extended;
           Preset : Godot.EditorExportPreset.EditorExportPreset'Class;
           Debug  : Boolean)
          return Boolean := null;
      --  Returns true if export configuration is valid.
      Has_Valid_Export_Configuration :
        access function
          (Self   : in out Extended;
           Preset : Godot.EditorExportPreset.EditorExportPreset'Class;
           Debug  : Boolean)
          return Boolean := null;
      --  Returns true if project configuration is valid.
      Has_Valid_Project_Configuration :
        access function
          (Self   : in out Extended;
           Preset : Godot.EditorExportPreset.EditorExportPreset'Class)
          return Boolean := null;
      --  Returns array of supported binary extensions for the full project export.
      Get_Binary_Extensions :
        access function
          (Self   : in out Extended;
           Preset : Godot.EditorExportPreset.EditorExportPreset'Class)
          return Godot.PackedStringArray := null;
      --  Creates a full project at Path for the specified Preset.
      --  This method is called when "Export" button is pressed in the export dialog.
      --  This method implementation can call EditorExportPlatform.Save_Pack or EditorExportPlatform.Save_Zip
      --  to use default PCK/ZIP export process, or calls EditorExportPlatform.Export_Project_Files and
      --  implement custom callback for processing each exported file.
      Export_Project :
        access function
          (Self   : in out Extended;
           Preset : Godot.EditorExportPreset.EditorExportPreset'Class;
           Debug  : Boolean;
           Path   : Godot.GString;
           Flags  : Godot.EditorExportPlatform.DebugFlags)
          return Godot.Global_Scope.Error := null;
      --  Creates a PCK archive at Path for the specified Preset.
      --  This method is called when "Export PCK/ZIP" button is pressed in the export dialog, with "Export as
      --  Patch" disabled, and PCK is selected as a file type.
      Export_Pack :
        access function
          (Self   : in out Extended;
           Preset : Godot.EditorExportPreset.EditorExportPreset'Class;
           Debug  : Boolean;
           Path   : Godot.GString;
           Flags  : Godot.EditorExportPlatform.DebugFlags)
          return Godot.Global_Scope.Error := null;
      --  Create a ZIP archive at Path for the specified Preset.
      --  This method is called when "Export PCK/ZIP" button is pressed in the export dialog, with "Export as
      --  Patch" disabled, and ZIP is selected as a file type.
      Export_Zip :
        access function
          (Self   : in out Extended;
           Preset : Godot.EditorExportPreset.EditorExportPreset'Class;
           Debug  : Boolean;
           Path   : Godot.GString;
           Flags  : Godot.EditorExportPlatform.DebugFlags)
          return Godot.Global_Scope.Error := null;
      --  Creates a patch PCK archive at Path for the specified Preset, containing only the files that have
      --  changed since the last patch.
      --  This method is called when "Export PCK/ZIP" button is pressed in the export dialog, with "Export as
      --  Patch" enabled, and PCK is selected as a file type.
      --  Note: The patches provided in Patches have already been loaded when this method is called and are
      --  merely provided as context. When empty the patches defined in the export preset have been loaded
      --  instead.
      Export_Pack_Patch :
        access function
          (Self    : in out Extended;
           Preset  : Godot.EditorExportPreset.EditorExportPreset'Class;
           Debug   : Boolean;
           Path    : Godot.GString;
           Patches : Godot.PackedStringArray;
           Flags   : Godot.EditorExportPlatform.DebugFlags)
          return Godot.Global_Scope.Error := null;
      --  Create a ZIP archive at Path for the specified Preset, containing only the files that have changed
      --  since the last patch.
      --  This method is called when "Export PCK/ZIP" button is pressed in the export dialog, with "Export as
      --  Patch" enabled, and ZIP is selected as a file type.
      --  Note: The patches provided in Patches have already been loaded when this method is called and are
      --  merely provided as context. When empty the patches defined in the export preset have been loaded
      --  instead.
      Export_Zip_Patch :
        access function
          (Self    : in out Extended;
           Preset  : Godot.EditorExportPreset.EditorExportPreset'Class;
           Debug   : Boolean;
           Path    : Godot.GString;
           Patches : Godot.PackedStringArray;
           Flags   : Godot.EditorExportPlatform.DebugFlags)
          return Godot.Global_Scope.Error := null;
      --  Returns array of platform specific features.
      Get_Platform_Features :
        access function
          (Self : in out Extended)
          return Godot.PackedStringArray := null;
      --  Returns protocol used for remote debugging. Default implementation return tcp://.
      Get_Debug_Protocol :
        access function
          (Self : in out Extended)
          return Godot.GString := null;
      --  Initializes the plugin. Called by the editor when platform is registered.
      Initialize :
        access procedure
          (Self : in out Extended) := null;
   package Extension is

      package Shared is new Godot.Classes
        (Extended, Name, "EditorExportPlatformExtension", Runs_In_Editor, Notification, Is_Abstract, Is_Virtual, Icon,
          Image,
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

end Godot.EditorExportPlatformExtension;
