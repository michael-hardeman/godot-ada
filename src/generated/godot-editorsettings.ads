--  GENERATED from extension_api.json by tools/generate.py. DO NOT EDIT.
--  Regenerate with: make generate

with Godot.Callables;
with Godot.Classes;
with Godot.Global_Scope;
with Godot.Properties;
with Godot.Resource;
with Godot.Signals;
limited with Godot.InputEvent;
limited with Godot.Shortcut;

package Godot.EditorSettings is

   --  Object that holds the project-independent editor settings.
   --
   --  Object that holds the project-independent editor settings. These settings are generally visible in the
   --  Editor > Editor Settings menu.
   --  Property names use slash delimiters to distinguish sections. Setting values can be of any Variant type.
   --  It's recommended to use snake_case for editor settings to be consistent with the Godot editor itself.
   --  Editor settings are saved automatically when changed.
   --  Accessing the settings can be done using the following methods, such as:
   --
   --    var settings = EditorInterface.get_editor_settings()
   --    # `settings.set("some/property", 10)` also works as this class overrides `_set()` internally.
   --    settings.set_setting("some/property", 10)
   --    # `settings.get("some/property")` also works as this class overrides `_get()` internally.
   --    settings.get_setting("some/property")
   --    var list_of_settings = settings.get_property_list()
   --
   --  Note: This class shouldn't be instantiated directly. Instead, access the singleton using
   --  EditorInterface.Get_Editor_Settings.
   type EditorSettings is new Godot.Resource.Resource with null record;

   --  Emitted after any editor setting has changed. It's used by various editor plugins to update their visuals
   --  on theme changes or logic on configuration changes.
   NOTIFICATION_EDITOR_SETTINGS_CHANGED : constant := 10000;

   --  A new EditorSettings, like EditorSettings.new () in GDScript.
   function Create return EditorSettings'Class;

   --  Returns true if the setting specified by Name exists, false otherwise.
   function Has_Setting (Self : Godot.EditorSettings.EditorSettings; Name : Godot.GString) return Boolean;

   --  Sets the Value of the setting specified by Name. This is equivalent to using Object.Set on the
   --  EditorSettings instance.
   procedure Set_Setting
     (Self  : Godot.EditorSettings.EditorSettings;
      Name  : Godot.GString;
      Value : Godot.Variant);

   --  Returns the value of the setting specified by Name. This is equivalent to using Object.Get on the
   --  EditorSettings instance.
   function Get_Setting (Self : Godot.EditorSettings.EditorSettings; Name : Godot.GString) return Godot.Variant;

   --  Erases the setting whose name is specified by Property.
   procedure Erase (Self : Godot.EditorSettings.EditorSettings; Property : Godot.GString);

   --  Sets the initial value of the setting specified by Name to Value. This is used to provide a value for the
   --  Revert button in the Editor Settings. If Update_Current is true, the setting is reset to Value as well.
   procedure Set_Initial_Value
     (Self           : Godot.EditorSettings.EditorSettings;
      Name           : Godot.StringName;
      Value          : Godot.Variant;
      Update_Current : Boolean);

   --  Adds a custom property info to a property. The dictionary must contain:
   --  - name: String (the name of the property)
   --  - type: int (see Variant.Type)
   --  - optionally hint: int (see PropertyHint) and hint_string: String
   --
   --    var settings = EditorInterface.get_editor_settings()
   --    settings.set("category/property_name", 0)
   --
   --    var property_info = {
   --        "name": "category/property_name",
   --        "type": TYPE_INT,
   --        "hint": PROPERTY_HINT_ENUM,
   --        "hint_string": "one,two,three"
   --    }
   --
   --    settings.add_property_info(property_info)
   procedure Add_Property_Info (Self : Godot.EditorSettings.EditorSettings; Info : Godot.Dictionary);

   --  Sets project-specific metadata with the Section, Key and Data specified. This metadata is stored outside
   --  the project folder and therefore won't be checked into version control. See also Get_Project_Metadata.
   procedure Set_Project_Metadata
     (Self    : Godot.EditorSettings.EditorSettings;
      Section : Godot.GString;
      Key     : Godot.GString;
      Data    : Godot.Variant);

   --  Returns project-specific metadata for the Section and Key specified. If the metadata doesn't exist,
   --  Default will be returned instead. See also Set_Project_Metadata.
   function Get_Project_Metadata
     (Self    : Godot.EditorSettings.EditorSettings;
      Section : Godot.GString;
      Key     : Godot.GString;
      Default : Godot.Variant := Godot.NIL) return Godot.Variant;

   --  Sets the list of favorite files and directories for this project.
   procedure Set_Favorites (Self : Godot.EditorSettings.EditorSettings; Dirs : Godot.PackedStringArray);

   --  Returns the list of favorite files and directories for this project.
   function Get_Favorites (Self : Godot.EditorSettings.EditorSettings) return Godot.PackedStringArray;

   --  Sets the list of recently visited folders in the file dialog for this project.
   procedure Set_Recent_Dirs (Self : Godot.EditorSettings.EditorSettings; Dirs : Godot.PackedStringArray);

   --  Returns the list of recently visited folders in the file dialog for this project.
   function Get_Recent_Dirs (Self : Godot.EditorSettings.EditorSettings) return Godot.PackedStringArray;

   --  Overrides the built-in editor action Name with the input actions defined in Actions_List.
   --  Godot types: Actions_List is Array[InputEvent].
   procedure Set_Builtin_Action_Override
     (Self         : Godot.EditorSettings.EditorSettings;
      Name         : Godot.GString;
      Actions_List : Godot.GArray);

   --  Adds a Shortcut whose path is specified by Path.
   --  The Path determines how the shortcut is organized and displayed in the editor's shortcut settings. The
   --  path format affects the display as follows:
   --  - "name" (no slash): Creates a category named name with the shortcut displayed as name.
   --  - "category/name" (single slash): Displays as name in the category section.
   --  - "category/name/extra" (multiple slashes): Extra path components are ignored, so this behaves the same as
   --  "category/name".
   --  Note: Shortcuts are only saved to the editor settings if they differ from their original/default state.
   --  This means empty shortcuts that were originally empty will not persist between editor sessions and must be
   --  re-added. If a shortcut with the same Path already exists, this method will update it with the new
   --  Shortcut instead of creating a duplicate.
   --
   --    # Add a custom shortcut for a plugin action.
   --    var my_shortcut = Shortcut.new()
   --    var input_event = InputEventKey.new()
   --    input_event.keycode = KEY_F5
   --    input_event.ctrl_pressed = true
   --    my_shortcut.events.append(input_event)
   --
   --    # This will appear under the "My Plugin" category as "Reload Data".
   --    EditorInterface.get_editor_settings().add_shortcut("my_plugin/reload_data", my_shortcut)
   --
   --    # This will appear under the "Test Action" category as "Test Action".
   --    EditorInterface.get_editor_settings().add_shortcut("test_action", my_shortcut)
   procedure Add_Shortcut
     (Self           : Godot.EditorSettings.EditorSettings;
      Path           : Godot.GString;
      Shortcut_Value : Godot.Shortcut.Shortcut'Class);

   --  Removes the shortcut specified by Path.
   procedure Remove_Shortcut (Self : Godot.EditorSettings.EditorSettings; Path : Godot.GString);

   --  Returns true if the shortcut specified by Path matches the event specified by Event, false otherwise.
   function Is_Shortcut
     (Self  : Godot.EditorSettings.EditorSettings;
      Path  : Godot.GString;
      Event : Godot.InputEvent.InputEvent'Class) return Boolean;

   --  Returns true if the shortcut specified by Path exists, false otherwise.
   function Has_Shortcut (Self : Godot.EditorSettings.EditorSettings; Path : Godot.GString) return Boolean;

   --  Returns the shortcut specified by Path. Tries to find a built-in action if no shortcut with the provided
   --  path is found in the shortcut list. If found, adds it to the list and returns it, otherwise returns null.
   function Get_Shortcut
     (Self : Godot.EditorSettings.EditorSettings;
      Path : Godot.GString) return Godot.Shortcut.Shortcut'Class;

   --  Returns the list of stored shortcut paths.
   function Get_Shortcut_List (Self : Godot.EditorSettings.EditorSettings) return Godot.PackedStringArray;

   --  Checks if any settings with the prefix Setting_Prefix exist in the set of changed settings. See also
   --  Get_Changed_Settings.
   function Check_Changed_Settings_In_Group
     (Self           : Godot.EditorSettings.EditorSettings;
      Setting_Prefix : Godot.GString) return Boolean;

   --  Gets an array of the settings which have been changed since the last save. Note that internally
   --  changed_settings is cleared after a successful save, so generally the most appropriate place to use this
   --  method is when processing NOTIFICATION_EDITOR_SETTINGS_CHANGED.
   function Get_Changed_Settings (Self : Godot.EditorSettings.EditorSettings) return Godot.PackedStringArray;

   --  Marks the passed editor setting as being changed, see Get_Changed_Settings. Only settings which exist (see
   --  Has_Setting) will be accepted.
   procedure Mark_Setting_Changed (Self : Godot.EditorSettings.EditorSettings; Setting : Godot.GString);

   --  Make Extended, an Ada type derived from EditorSettings, a new Godot class named Name. Give the procedures
   --  that override Godot's virtual methods (Ready => My_Ready'Access...); leave out the others. Instantiate at
   --  library level, and call Register when your library initializes at the Scene level (on the main thread).
   --  Runs_In_Editor: run the class's code in the editor too, as GDScript's @tool does.
   generic
      type Extended is new Godot.EditorSettings.EditorSettings with private;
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
      --  Override this method to customize the newly duplicated resource created from
      --  PackedScene.Instantiate, if the original's resource_local_to_scene is set to true. (Godot's
      --  _setup_local_to_scene; in full: Godot.Resource.Extension)
      Setup_Local_To_Scene :
        access procedure
          (Self : in out Extended) := null;
      --  Override this method to return a custom RID when Get_Rid is called. (Godot's _get_rid; in full:
      --  Godot.Resource.Extension)
      Get_Rid :
        access function
          (Self : in out Extended)
          return Godot.RID := null;
      --  For resources that store state in non-exported properties, such as via Object.Validate_Property or
      --  Object.Get_Property_List, this method must be implemented to clear them. (Godot's _reset_state; in
      --  full: Godot.Resource.Extension)
      Reset_State :
        access procedure
          (Self : in out Extended) := null;
      --  Override this method to execute additional logic after Set_Path_Cache is called on this object.
      --  (Godot's _set_path_cache; in full: Godot.Resource.Extension)
      Set_Path_Cache :
        access procedure
          (Self : in out Extended;
           Path : Godot.GString) := null;
   package Extension is

      package Shared is new Godot.Classes
        (Extended, Name, "EditorSettings", Runs_In_Editor, Notification, Is_Abstract, Is_Virtual, Icon, Image,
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

end Godot.EditorSettings;
