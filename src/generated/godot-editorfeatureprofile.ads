--  GENERATED from extension_api.json by tools/generate.py. DO NOT EDIT.
--  Regenerate with: make generate

with Godot.Callables;
with Godot.Classes;
with Godot.Global_Scope;
with Godot.Properties;
with Godot.RefCounted;
with Godot.Signals;

package Godot.EditorFeatureProfile is

   --  An editor feature profile which can be used to disable specific features.
   --
   --  An editor feature profile can be used to disable specific features of the Godot editor. When disabled, the
   --  features won't appear in the editor, which makes the editor less cluttered. This is useful in education
   --  settings to reduce confusion or when working in a team. For example, artists and level designers could use
   --  a feature profile that disables the script editor to avoid accidentally making changes to files they
   --  aren't supposed to edit.
   --  To manage editor feature profiles visually, use Editor > Manage Feature Profiles... at the top of the
   --  editor window.
   type EditorFeatureProfile is new Godot.RefCounted.RefCounted with null record;

   type Feature is
      --  The 3D editor. If this feature is disabled, the 3D editor won't display but 3D nodes will still
      --  display in the Create New Node dialog.
     (FEATURE_3D,
      --  The Script tab, which contains the script editor and class reference browser. If this feature is
      --  disabled, the Script tab won't display.
      FEATURE_SCRIPT,
      --  The Asset Store tab. If this feature is disabled, the Asset Store tab won't display.
      FEATURE_ASSET_LIB,
      --  Scene tree editing. If this feature is disabled, the Scene tree dock will still be visible but will
      --  be read-only.
      FEATURE_SCENE_TREE,
      --  The Node dock. If this feature is disabled, signals and groups won't be visible and modifiable from
      --  the editor.
      FEATURE_NODE_DOCK,
      --  The FileSystem dock. If this feature is disabled, the FileSystem dock won't be visible.
      FEATURE_FILESYSTEM_DOCK,
      --  The Import dock. If this feature is disabled, the Import dock won't be visible.
      FEATURE_IMPORT_DOCK,
      --  The History dock. If this feature is disabled, the History dock won't be visible.
      FEATURE_HISTORY_DOCK,
      --  The Game tab, which allows embedding the game window and selecting nodes by clicking inside of it.
      --  If this feature is disabled, the Game tab won't display.
      FEATURE_GAME,
      --  The Signals dock. If this feature is disabled, signals won't be visible and modifiable from the
      --  editor.
      FEATURE_SIGNALS_DOCK,
      --  The Groups dock. If this feature is disabled, groups won't be visible and modifiable from the
      --  editor.
      FEATURE_GROUPS_DOCK,
      --  Represents the size of the Feature enum.
      FEATURE_MAX);
   for Feature use
     (FEATURE_3D => 0,
      FEATURE_SCRIPT => 1,
      FEATURE_ASSET_LIB => 2,
      FEATURE_SCENE_TREE => 3,
      FEATURE_NODE_DOCK => 4,
      FEATURE_FILESYSTEM_DOCK => 5,
      FEATURE_IMPORT_DOCK => 6,
      FEATURE_HISTORY_DOCK => 7,
      FEATURE_GAME => 8,
      FEATURE_SIGNALS_DOCK => 9,
      FEATURE_GROUPS_DOCK => 10,
      FEATURE_MAX => 11);
   for Feature'Size use 64;

   --  A new EditorFeatureProfile, like EditorFeatureProfile.new () in GDScript.
   function Create return EditorFeatureProfile'Class;

   --  If Disable is true, disables the class specified by Class_Name. When disabled, the class won't appear in
   --  the Create New Node dialog.
   procedure Set_Disable_Class
     (Self       : Godot.EditorFeatureProfile.EditorFeatureProfile;
      Class_Name : Godot.StringName;
      Disable    : Boolean);

   --  Returns true if the class specified by Class_Name is disabled. When disabled, the class won't appear in
   --  the Create New Node dialog.
   function Is_Class_Disabled
     (Self       : Godot.EditorFeatureProfile.EditorFeatureProfile;
      Class_Name : Godot.StringName) return Boolean;

   --  If Disable is true, disables editing for the class specified by Class_Name. When disabled, the class will
   --  still appear in the Create New Node dialog but the Inspector will be read-only when selecting a node that
   --  extends the class.
   procedure Set_Disable_Class_Editor
     (Self       : Godot.EditorFeatureProfile.EditorFeatureProfile;
      Class_Name : Godot.StringName;
      Disable    : Boolean);

   --  Returns true if editing for the class specified by Class_Name is disabled. When disabled, the class will
   --  still appear in the Create New Node dialog but the Inspector will be read-only when selecting a node that
   --  extends the class.
   function Is_Class_Editor_Disabled
     (Self       : Godot.EditorFeatureProfile.EditorFeatureProfile;
      Class_Name : Godot.StringName) return Boolean;

   --  If Disable is true, disables editing for Property in the class specified by Class_Name. When a property is
   --  disabled, it won't appear in the Inspector when selecting a node that extends the class specified by
   --  Class_Name.
   procedure Set_Disable_Class_Property
     (Self       : Godot.EditorFeatureProfile.EditorFeatureProfile;
      Class_Name : Godot.StringName;
      Property   : Godot.StringName;
      Disable    : Boolean);

   --  Returns true if Property is disabled in the class specified by Class_Name. When a property is disabled, it
   --  won't appear in the Inspector when selecting a node that extends the class specified by Class_Name.
   function Is_Class_Property_Disabled
     (Self       : Godot.EditorFeatureProfile.EditorFeatureProfile;
      Class_Name : Godot.StringName;
      Property   : Godot.StringName) return Boolean;

   --  If Disable is true, disables the editor feature specified in Feature. When a feature is disabled, it will
   --  disappear from the editor entirely.
   procedure Set_Disable_Feature
     (Self          : Godot.EditorFeatureProfile.EditorFeatureProfile;
      Feature_Value : Godot.EditorFeatureProfile.Feature;
      Disable       : Boolean);

   --  Returns true if the Feature is disabled. When a feature is disabled, it will disappear from the editor
   --  entirely.
   function Is_Feature_Disabled
     (Self          : Godot.EditorFeatureProfile.EditorFeatureProfile;
      Feature_Value : Godot.EditorFeatureProfile.Feature) return Boolean;

   --  Returns the specified Feature's human-readable name.
   function Get_Feature_Name
     (Self          : Godot.EditorFeatureProfile.EditorFeatureProfile;
      Feature_Value : Godot.EditorFeatureProfile.Feature) return Godot.GString;

   --  Saves the editor feature profile to a file in JSON format. It can then be imported using the feature
   --  profile manager's Import button or the Load_From_File method.
   --  Note: Feature profiles created via the user interface are saved in the feature_profiles directory, as a
   --  file with the .profile extension. The editor configuration folder can be found by using
   --  EditorPaths.Get_Config_Dir.
   function Save_To_File
     (Self : Godot.EditorFeatureProfile.EditorFeatureProfile;
      Path : Godot.GString) return Godot.Global_Scope.Error;

   --  Save_To_File, raising Godot_Error unless the result is OK.
   procedure Save_To_File (Self : Godot.EditorFeatureProfile.EditorFeatureProfile; Path : Godot.GString);

   --  Loads an editor feature profile from a file. The file must follow the JSON format obtained by using the
   --  feature profile manager's Export button or the Save_To_File method.
   --  Note: Feature profiles created via the user interface are loaded from the feature_profiles directory, as a
   --  file with the .profile extension. The editor configuration folder can be found by using
   --  EditorPaths.Get_Config_Dir.
   function Load_From_File
     (Self : Godot.EditorFeatureProfile.EditorFeatureProfile;
      Path : Godot.GString) return Godot.Global_Scope.Error;

   --  Load_From_File, raising Godot_Error unless the result is OK.
   procedure Load_From_File (Self : Godot.EditorFeatureProfile.EditorFeatureProfile; Path : Godot.GString);

   --  Make Extended, an Ada type derived from EditorFeatureProfile, a new Godot class named Name. Give the
   --  procedures that override Godot's virtual methods (Ready => My_Ready'Access...); leave out the others.
   --  Instantiate at library level, and call Register when your library initializes at the Scene level (on the
   --  main thread).
   --  Runs_In_Editor: run the class's code in the editor too, as GDScript's @tool does.
   generic
      type Extended is new Godot.EditorFeatureProfile.EditorFeatureProfile with private;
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
        (Extended, Name, "EditorFeatureProfile", Runs_In_Editor, Notification, Is_Abstract, Is_Virtual, Icon, Image,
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

end Godot.EditorFeatureProfile;
