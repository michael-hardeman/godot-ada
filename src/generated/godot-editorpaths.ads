--  GENERATED from extension_api.json by tools/generate.py. DO NOT EDIT.
--  Regenerate with: make generate

with Godot.Callables;
with Godot.Classes;
with Godot.Global_Scope;
with Godot.Object;
with Godot.Properties;
with Godot.Signals;

package Godot.EditorPaths is

   --  Editor-only singleton that returns paths to various OS-specific data folders and files.
   --
   --  This editor-only singleton returns OS-specific paths to various data folders and files. It can be used in
   --  editor plugins to ensure files are saved in the correct location on each operating system.
   --  Note: This singleton is not accessible in exported projects. Attempting to access it in an exported
   --  project will result in a script error as the singleton won't be declared. To prevent script errors in
   --  exported projects, use Engine.Has_Singleton to check whether the singleton is available before using it.
   --  Note: On the Linux/BSD platform, Godot complies with the XDG Base Directory Specification
   --  (https://specifications.freedesktop.org/basedir-spec/basedir-spec-latest.html). You can override
   --  environment variables following the specification to change the editor and project data paths.
   type EditorPaths is new Godot.Object.Object with null record;

   --  A new EditorPaths, like EditorPaths.new () in GDScript.
   function Create return EditorPaths'Class;

   --  Returns the absolute path to the user's data folder. This folder should be used for persistent user data
   --  files such as installed export templates.
   --  Default paths per platform:
   --
   --    - Windows: %APPDATA%\Godot\                    (same as `get_config_dir()`)
   --    - macOS: ~/Library/Application Support/Godot/  (same as `get_config_dir()`)
   --    - Linux: ~/.local/share/godot/
   function Get_Data_Dir (Self : Godot.EditorPaths.EditorPaths) return Godot.GString;

   --  Returns the absolute path to the user's configuration folder. This folder should be used for persistent
   --  user configuration files.
   --  Default paths per platform:
   --
   --    - Windows: %APPDATA%\Godot\                    (same as `get_data_dir()`)
   --    - macOS: ~/Library/Application Support/Godot/  (same as `get_data_dir()`)
   --    - Linux: ~/.config/godot/
   function Get_Config_Dir (Self : Godot.EditorPaths.EditorPaths) return Godot.GString;

   --  Returns the absolute path to the user's cache folder. This folder should be used for temporary data that
   --  can be removed safely whenever the editor is closed (such as generated resource thumbnails).
   --  Default paths per platform:
   --
   --    - Windows: %LOCALAPPDATA%\Godot\
   --    - macOS: ~/Library/Caches/Godot/
   --    - Linux: ~/.cache/godot/
   function Get_Cache_Dir (Self : Godot.EditorPaths.EditorPaths) return Godot.GString;

   --  Returns true if the editor is marked as self-contained, false otherwise. When self-contained mode is
   --  enabled, user configuration, data and cache files are saved in an editor_data/ folder next to the editor
   --  binary. This makes portable usage easier and ensures the Godot editor minimizes file writes outside its
   --  own folder. Self-contained mode is not available for exported projects.
   --  Self-contained mode can be enabled by creating a file named ._sc_ or _sc_ in the same folder as the editor
   --  binary or macOS .app bundle while the editor is not running. See also Get_Self_Contained_File.
   --  Note: On macOS, quarantine flag should be manually removed before using self-contained mode, see Running
   --  on macOS (https://docs.godotengine.org/en/stable/tutorials/export/running_on_macos.html).
   --  Note: On macOS, placing _sc_ or any other file inside .app bundle will break digital signature and make it
   --  non-portable, consider placing it in the same folder as the .app bundle instead.
   --  Note: The Steam release of Godot uses self-contained mode by default.
   function Is_Self_Contained (Self : Godot.EditorPaths.EditorPaths) return Boolean;

   --  Returns the absolute path to the self-contained file that makes the current Godot editor instance be
   --  considered as self-contained. Returns an empty string if the current Godot editor instance isn't
   --  self-contained. See also Is_Self_Contained.
   function Get_Self_Contained_File (Self : Godot.EditorPaths.EditorPaths) return Godot.GString;

   --  Returns the relative path to the editor settings for this project. This is usually "res://.godot/editor".
   --  Projects all have a unique subdirectory inside the settings path where project-specific editor settings
   --  are saved.
   function Get_Project_Settings_Dir (Self : Godot.EditorPaths.EditorPaths) return Godot.GString;

   --  Make Extended, an Ada type derived from EditorPaths, a new Godot class named Name. Give the procedures
   --  that override Godot's virtual methods (Ready => My_Ready'Access...); leave out the others. Instantiate at
   --  library level, and call Register when your library initializes at the Scene level (on the main thread).
   --  Runs_In_Editor: run the class's code in the editor too, as GDScript's @tool does.
   generic
      type Extended is new Godot.EditorPaths.EditorPaths with private;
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
        (Extended, Name, "EditorPaths", Runs_In_Editor, Notification, Is_Abstract, Is_Virtual, Icon, Image,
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

end Godot.EditorPaths;
