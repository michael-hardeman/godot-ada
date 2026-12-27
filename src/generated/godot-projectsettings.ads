--  GENERATED from extension_api.json by tools/generate.py. DO NOT EDIT.
--  Regenerate with: make generate

with Godot.Callables;
with Godot.Classes;
with Godot.Global_Scope;
with Godot.Object;
with Godot.Properties;
with Godot.Signals;

package Godot.ProjectSettings is

   --  Stores globally-accessible variables.
   --
   --  Stores variables that can be accessed from everywhere. Use Get_Setting, Set_Setting or Has_Setting to
   --  access them. Variables stored in project.godot are also loaded into ProjectSettings, making this object
   --  very useful for reading custom game configuration options.
   --  When naming a Project Settings property, use the full path to the setting including the category. For
   --  example, "application/config/name" for the project name. Category and property names can be viewed in the
   --  Project Settings dialog.
   --  Feature tags: Project settings can be overridden for specific platforms and configurations (debug,
   --  release, ...) using feature tags ($DOCS_URL/tutorials/export/feature_tags.html).
   --  Overriding: Any project setting can be overridden by creating a file named override.cfg in the project's
   --  root directory. This file is in the same format as project.godot, and can also be written using
   --  ConfigFile. This can also be used in exported projects by placing this file in the same directory as the
   --  project binary. Overriding will still take the base project settings' feature tags
   --  ($DOCS_URL/tutorials/export/feature_tags.html) in account. Therefore, make sure to also override the
   --  setting with the desired feature tags if you want them to override base project settings on all platforms
   --  and configurations. Note that this file is only read during runtime, such as in exported builds or when
   --  running in the editor. As such, it cannot be used to enable/disable editor-only plugins.
   type ProjectSettings is new Godot.Object.Object with null record;

   --  The engine's one instance of this class.
   function Singleton return ProjectSettings;

   --  A new ProjectSettings, like ProjectSettings.new () in GDScript.
   function Create return ProjectSettings'Class;

   --  Returns true if a configuration value is present.
   --  Note: In order to be be detected, custom settings have to be either defined with Set_Setting, or exist in
   --  the project.godot file. This is especially relevant when using Set_Initial_Value.
   function Has_Setting (Self : Godot.ProjectSettings.ProjectSettings; Name : Godot.GString) return Boolean;

   --  Sets the value of a setting.
   --
   --    ProjectSettings.set_setting("application/config/name", "Example")
   --
   --  This can also be used to erase custom project settings. To do this change the setting value to null.
   procedure Set_Setting
     (Self  : Godot.ProjectSettings.ProjectSettings;
      Name  : Godot.GString;
      Value : Godot.Variant);

   --  Returns the value of the setting identified by Name. If the setting doesn't exist and Default_Value is
   --  specified, the value of Default_Value is returned. Otherwise, null is returned.
   --
   --    print(ProjectSettings.get_setting("application/config/name"))
   --    print(ProjectSettings.get_setting("application/config/custom_description", "No description specified."))
   --
   --  Note: This method doesn't take potential feature overrides into account automatically. Use
   --  Get_Setting_With_Override to handle seamlessly.
   --  See also Has_Setting to check whether a setting exists.
   function Get_Setting
     (Self          : Godot.ProjectSettings.ProjectSettings;
      Name          : Godot.GString;
      Default_Value : Godot.Variant := Godot.NIL) return Godot.Variant;

   --  Similar to Get_Setting, but applies feature tag overrides if any exists and is valid.
   --  Example: If the setting override "application/config/name.windows" exists, and the following code is
   --  executed on a Windows operating system, the overridden setting is printed instead:
   --
   --    print(ProjectSettings.get_setting_with_override("application/config/name"))
   function Get_Setting_With_Override
     (Self : Godot.ProjectSettings.ProjectSettings;
      Name : Godot.StringName) return Godot.Variant;

   --  Returns an Array of registered global classes. Each global class is represented as a Dictionary that
   --  contains the following entries:
   --  - base is a name of the base class;
   --  - class is a name of the registered global class;
   --  - icon is a path to a custom icon of the global class, if it has any;
   --  - language is a name of a programming language in which the global class is written;
   --  - path is a path to a file containing the global class.
   --  Note: Both the script and the icon paths are local to the project filesystem, i.e. they start with res://.
   --  Godot types: the result is Array[Dictionary].
   function Get_Global_Class_List (Self : Godot.ProjectSettings.ProjectSettings) return Godot.GArray;

   --  Similar to Get_Setting_With_Override, but applies feature tag overrides instead of current OS features.
   function Get_Setting_With_Override_And_Custom_Features
     (Self     : Godot.ProjectSettings.ProjectSettings;
      Name     : Godot.StringName;
      Features : Godot.PackedStringArray) return Godot.Variant;

   --  Sets the order of a configuration value (influences when saved to the config file).
   procedure Set_Order
     (Self     : Godot.ProjectSettings.ProjectSettings;
      Name     : Godot.GString;
      Position : Integer);

   --  Returns the order of a configuration value (influences when saved to the config file).
   function Get_Order (Self : Godot.ProjectSettings.ProjectSettings; Name : Godot.GString) return Integer;

   --  Sets the specified setting's initial value. This is the value the setting reverts to. The setting should
   --  already exist before calling this method. Note that project settings equal to their default value are not
   --  saved, so your code needs to account for that.
   --
   --    extends EditorPlugin
   --
   --    const SETTING_NAME = "addons/my_setting"
   --    const SETTING_DEFAULT = 10.0
   --
   --    func _enter_tree():
   --        if not ProjectSettings.has_setting(SETTING_NAME):
   --            ProjectSettings.set_setting(SETTING_NAME, SETTING_DEFAULT)
   --
   --        ProjectSettings.set_initial_value(SETTING_NAME, SETTING_DEFAULT)
   --
   --  If you have a project setting defined by an EditorPlugin, but want to use it in a running project, you
   --  will need a similar code at runtime.
   procedure Set_Initial_Value
     (Self  : Godot.ProjectSettings.ProjectSettings;
      Name  : Godot.GString;
      Value : Godot.Variant);

   --  Defines if the specified setting is considered basic or advanced. Basic settings will always be shown in
   --  the project settings. Advanced settings will only be shown if the user enables the "Advanced Settings"
   --  option.
   procedure Set_As_Basic
     (Self  : Godot.ProjectSettings.ProjectSettings;
      Name  : Godot.GString;
      Basic : Boolean);

   --  Defines if the specified setting is considered internal. An internal setting won't show up in the Project
   --  Settings dialog. This is mostly useful for addons that need to store their own internal settings without
   --  exposing them directly to the user.
   procedure Set_As_Internal
     (Self     : Godot.ProjectSettings.ProjectSettings;
      Name     : Godot.GString;
      Internal : Boolean);

   --  Adds a custom property info to a property. The dictionary must contain:
   --  - "name": String (the property's name)
   --  - "type": int (see Variant.Type)
   --  - optionally "hint": int (see PropertyHint) and "hint_string": String
   --
   --    ProjectSettings.set("category/property_name", 0)
   --
   --    var property_info = {
   --        "name": "category/property_name",
   --        "type": TYPE_INT,
   --        "hint": PROPERTY_HINT_ENUM,
   --        "hint_string": "one,two,three"
   --    }
   --
   --    ProjectSettings.add_property_info(property_info)
   --
   --  Note: Setting "usage" for the property is not supported. Use Set_As_Basic, Set_Restart_If_Changed, and
   --  Set_As_Internal to modify usage flags.
   procedure Add_Property_Info (Self : Godot.ProjectSettings.ProjectSettings; Hint : Godot.Dictionary);

   --  Sets whether a setting requires restarting the editor to properly take effect.
   --  Note: This is just a hint to display to the user that the editor must be restarted for changes to take
   --  effect. Enabling Set_Restart_If_Changed does not delay the setting being set when changed.
   procedure Set_Restart_If_Changed
     (Self    : Godot.ProjectSettings.ProjectSettings;
      Name    : Godot.GString;
      Restart : Boolean);

   --  Clears the whole configuration (not recommended, may break things).
   procedure Clear (Self : Godot.ProjectSettings.ProjectSettings; Name : Godot.GString);

   --  Returns the localized path (starting with res://) corresponding to the absolute, native OS Path. See also
   --  Globalize_Path.
   function Localize_Path (Self : Godot.ProjectSettings.ProjectSettings; Path : Godot.GString) return Godot.GString;

   --  Returns the absolute, native OS path corresponding to the localized Path (starting with res:// or
   --  user://). The returned path will vary depending on the operating system and user preferences. See File
   --  paths in Godot projects ($DOCS_URL/tutorials/io/data_paths.html) to see what those paths convert to. See
   --  also Localize_Path.
   --  Note: Globalize_Path with res:// will not work in an exported project. Instead, prepend the executable's
   --  base directory to the path when running from an exported project:
   --
   --    var path = ""
   --    if OS.has_feature("editor"):
   --        # Running from an editor binary.
   --        # `path` will contain the absolute path to `hello.txt` located in the project root.
   --        path = ProjectSettings.globalize_path("res://hello.txt")
   --    else:
   --        # Running from an exported project.
   --        # `path` will contain the absolute path to `hello.txt` next to the executable.
   --        # This is *not* identical to using `ProjectSettings.globalize_path()` with a `res://` path,
   --        # but is close enough in spirit.
   --        path = OS.get_executable_path().get_base_dir().path_join("hello.txt")
   function Globalize_Path (Self : Godot.ProjectSettings.ProjectSettings; Path : Godot.GString) return Godot.GString;

   --  Saves the configuration to the project.godot file.
   --  Note: This method is intended to be used by editor plugins, as modified ProjectSettings can't be loaded
   --  back in the running app. If you want to change project settings in exported projects, use Save_Custom to
   --  save an override.cfg file.
   function Save (Self : Godot.ProjectSettings.ProjectSettings) return Godot.Global_Scope.Error;

   --  Save, raising Godot_Error unless the result is OK.
   procedure Save (Self : Godot.ProjectSettings.ProjectSettings);

   --  Loads the contents of the .pck or .zip file specified by Pack into the resource filesystem (res://).
   --  Returns true on success.
   --  Note: If a file from Pack shares the same path as a file already in the resource filesystem, any attempts
   --  to load that file will use the file from Pack unless Replace_Files is set to false.
   --  Note: The optional Offset parameter can be used to specify the offset in bytes to the start of the
   --  resource pack. This is only supported for .pck files.
   --  Note: DirAccess will not show changes made to the contents of res:// after calling this function.
   function Load_Resource_Pack
     (Self          : Godot.ProjectSettings.ProjectSettings;
      Pack          : Godot.GString;
      Replace_Files : Boolean := True;
      Offset        : Integer := 0) return Boolean;

   --  Saves the configuration to a custom file. The file extension must be .godot (to save in text-based
   --  ConfigFile format) or .binary (to save in binary format). You can also save an override.cfg file, which is
   --  also text, but can be used in exported projects unlike other formats.
   function Save_Custom
     (Self : Godot.ProjectSettings.ProjectSettings;
      File : Godot.GString) return Godot.Global_Scope.Error;

   --  Save_Custom, raising Godot_Error unless the result is OK.
   procedure Save_Custom (Self : Godot.ProjectSettings.ProjectSettings; File : Godot.GString);

   --  Gets an array of the settings which have been changed since the last save. Note that internally
   --  changed_settings is cleared after a successful save, so generally the most appropriate place to use this
   --  method is when processing settings_changed.
   function Get_Changed_Settings (Self : Godot.ProjectSettings.ProjectSettings) return Godot.PackedStringArray;

   --  Checks if any settings with the prefix Setting_Prefix exist in the set of changed settings. See also
   --  Get_Changed_Settings.
   function Check_Changed_Settings_In_Group
     (Self           : Godot.ProjectSettings.ProjectSettings;
      Setting_Prefix : Godot.GString) return Boolean;

   --  The methods above, called on the Singleton.
   function Has_Setting (Name : Godot.GString) return Boolean;
   procedure Set_Setting (Name : Godot.GString; Value : Godot.Variant);
   function Get_Setting (Name : Godot.GString; Default_Value : Godot.Variant := Godot.NIL) return Godot.Variant;
   function Get_Setting_With_Override (Name : Godot.StringName) return Godot.Variant;
   function Get_Global_Class_List return Godot.GArray;
   function Get_Setting_With_Override_And_Custom_Features
     (Name     : Godot.StringName;
      Features : Godot.PackedStringArray) return Godot.Variant;
   procedure Set_Order (Name : Godot.GString; Position : Integer);
   function Get_Order (Name : Godot.GString) return Integer;
   procedure Set_Initial_Value (Name : Godot.GString; Value : Godot.Variant);
   procedure Set_As_Basic (Name : Godot.GString; Basic : Boolean);
   procedure Set_As_Internal (Name : Godot.GString; Internal : Boolean);
   procedure Add_Property_Info (Hint : Godot.Dictionary);
   procedure Set_Restart_If_Changed (Name : Godot.GString; Restart : Boolean);
   procedure Clear (Name : Godot.GString);
   function Localize_Path (Path : Godot.GString) return Godot.GString;
   function Globalize_Path (Path : Godot.GString) return Godot.GString;
   function Save return Godot.Global_Scope.Error;
   procedure Save;
   function Load_Resource_Pack
     (Pack          : Godot.GString;
      Replace_Files : Boolean := True;
      Offset        : Integer := 0) return Boolean;
   function Save_Custom (File : Godot.GString) return Godot.Global_Scope.Error;
   procedure Save_Custom (File : Godot.GString);
   function Get_Changed_Settings return Godot.PackedStringArray;
   function Check_Changed_Settings_In_Group (Setting_Prefix : Godot.GString) return Boolean;

   --  Make Extended, an Ada type derived from ProjectSettings, a new Godot class named Name. Give the procedures
   --  that override Godot's virtual methods (Ready => My_Ready'Access...); leave out the others. Instantiate at
   --  library level, and call Register when your library initializes at the Scene level (on the main thread).
   --  Runs_In_Editor: run the class's code in the editor too, as GDScript's @tool does.
   generic
      type Extended is new Godot.ProjectSettings.ProjectSettings with private;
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
   package Extension is

      package Shared is new Godot.Classes
        (Extended, Name, "ProjectSettings", Runs_In_Editor, Notification, Is_Abstract, Is_Virtual, Icon, Image,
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

end Godot.ProjectSettings;
