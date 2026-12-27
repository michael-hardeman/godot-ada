--  GENERATED from extension_api.json by tools/generate.py. DO NOT EDIT.
--  Regenerate with: make generate

with Godot.Callables;
with Godot.Classes;
with Godot.Global_Scope;
with Godot.Properties;
with Godot.ResourceImporter;
with Godot.Signals;

package Godot.EditorImportPlugin is

   --  Registers a custom resource importer in the editor. Use the class to parse any file and import it as a new
   --  resource type.
   --
   --  EditorImportPlugins provide a way to extend the editor's resource import functionality. Use them to import
   --  resources from custom files or to provide alternatives to the editor's existing importers.
   --  EditorImportPlugins work by associating with specific file extensions and a resource type. See
   --  Get_Recognized_Extensions and Get_Resource_Type. They may optionally specify some import presets that
   --  affect the import process. EditorImportPlugins are responsible for creating the resources and saving them
   --  in the .godot/imported directory (see
   --  ProjectSettings.application/config/use_hidden_project_data_directory).
   --  Below is an example EditorImportPlugin that imports a Mesh from a file with the extension ".special" or
   --  ".spec":
   --
   --    @tool
   --    extends EditorImportPlugin
   --
   --    func _get_importer_name():
   --        return "my.special.plugin"
   --
   --    func _get_visible_name():
   --        return "Special Mesh"
   --
   --    func _get_recognized_extensions():
   --        return ["special", "spec"]
   --
   --    func _get_save_extension():
   --        return "mesh"
   --
   --    func _get_resource_type():
   --        return "Mesh"
   --
   --    func _get_preset_count():
   --        return 1
   --
   --    func _get_preset_name(preset_index):
   --        return "Default"
   --
   --    func _get_import_options(path, preset_index):
   --        return [{"name": "my_option", "default_value": false}]
   --
   --    func _import(source_file, save_path, options, platform_variants, gen_files):
   --        var file = FileAccess.open(source_file, FileAccess.READ)
   --        if file == null:
   --            return FAILED
   --        var mesh = ArrayMesh.new()
   --        # Fill the Mesh with data read in "file", left as an exercise to the reader.
   --
   --        var filename = save_path + "." + _get_save_extension()
   --        return ResourceSaver.save(mesh, filename)
   --
   --  To use EditorImportPlugin, register it using the EditorPlugin.Add_Import_Plugin method first.
   type EditorImportPlugin is new Godot.ResourceImporter.ResourceImporter with null record;

   --  A new EditorImportPlugin, like EditorImportPlugin.new () in GDScript.
   function Create return EditorImportPlugin'Class;

   --  This function can only be called during the Import callback and it allows manually importing resources
   --  from it. This is useful when the imported file generates external resources that require importing (as
   --  example, images). Custom parameters for the ".import" file can be passed via the Custom_Options.
   --  Additionally, in cases where multiple importers can handle a file, the Custom_Importer can be specified to
   --  force a specific one. This function performs a resource import and returns immediately with a success or
   --  error code. Generator_Parameters defines optional extra metadata which will be stored as [code
   --  skip-lint]generator_parameters[/code] in the remap section of the .import file, for example to store a md5
   --  hash of the source data.
   function Append_Import_External_Resource
     (Self                 : Godot.EditorImportPlugin.EditorImportPlugin;
      Path                 : Godot.GString;
      Custom_Options       : Godot.Dictionary := Godot.Empty;
      Custom_Importer      : Godot.GString := "";
      Generator_Parameters : Godot.Variant := Godot.NIL) return Godot.Global_Scope.Error;

   --  Append_Import_External_Resource, raising Godot_Error unless the result is OK.
   procedure Append_Import_External_Resource
     (Self                 : Godot.EditorImportPlugin.EditorImportPlugin;
      Path                 : Godot.GString;
      Custom_Options       : Godot.Dictionary := Godot.Empty;
      Custom_Importer      : Godot.GString := "";
      Generator_Parameters : Godot.Variant := Godot.NIL);

   --  Make Extended, an Ada type derived from EditorImportPlugin, a new Godot class named Name. Give the
   --  procedures that override Godot's virtual methods (Ready => My_Ready'Access...); leave out the others.
   --  Instantiate at library level, and call Register when your library initializes at the Scene level (on the
   --  main thread).
   --  Runs_In_Editor: run the class's code in the editor too, as GDScript's @tool does.
   generic
      type Extended is new Godot.EditorImportPlugin.EditorImportPlugin with private;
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
      --  Gets the unique name of the importer.
      Get_Importer_Name :
        access function
          (Self : in out Extended)
          return Godot.GString := null;
      --  Gets the name to display in the import window. You should choose this name as a continuation to
      --  "Import as", e.g. "Import as Special Mesh".
      Get_Visible_Name :
        access function
          (Self : in out Extended)
          return Godot.GString := null;
      --  Gets the number of initial presets defined by the plugin. Use Get_Import_Options to get the default
      --  options for the preset and Get_Preset_Name to get the name of the preset.
      --  By default, there are no presets.
      Get_Preset_Count :
        access function
          (Self : in out Extended)
          return Integer := null;
      --  Gets the name of the options preset at this index.
      Get_Preset_Name :
        access function
          (Self         : in out Extended;
           Preset_Index : Integer)
          return Godot.GString := null;
      --  Gets the list of file extensions to associate with this loader (case-insensitive). e.g. ["obj"].
      Get_Recognized_Extensions :
        access function
          (Self : in out Extended)
          return Godot.PackedStringArray := null;
      --  Gets the options and default values for the preset at this index. Returns an Array of Dictionaries
      --  with the following keys: name, default_value, property_hint (optional), hint_string (optional),
      --  usage (optional).
      Get_Import_Options :
        access function
          (Self         : in out Extended;
           Path         : Godot.GString;
           Preset_Index : Integer)
          return Godot.GArray := null;
      --  Gets the extension used to save this resource in the .godot/imported directory (see
      --  ProjectSettings.application/config/use_hidden_project_data_directory).
      Get_Save_Extension :
        access function
          (Self : in out Extended)
          return Godot.GString := null;
      --  Gets the Godot resource type associated with this loader. e.g. "Mesh" or "Animation".
      Get_Resource_Type :
        access function
          (Self : in out Extended)
          return Godot.GString := null;
      --  Gets the priority of this plugin for the recognized extension. Higher priority plugins will be
      --  preferred. The default priority is 1.0.
      Get_Priority :
        access function
          (Self : in out Extended)
          return Float := null;
      --  Gets the order of this importer to be run when importing resources. Importers with lower import
      --  orders will be called first, and higher values will be called later. Use this to ensure the importer
      --  runs after the dependencies are already imported. The default import order is 0 unless overridden by
      --  a specific importer. See ResourceImporter.ImportOrder for some predefined values.
      Get_Import_Order :
        access function
          (Self : in out Extended)
          return Integer := null;
      --  Gets the format version of this importer. Increment this version when making incompatible changes to
      --  the format of the imported resources.
      --  If not overridden, the format version is 0.
      Get_Format_Version :
        access function
          (Self : in out Extended)
          return Integer := null;
      --  Gets whether the import option specified by Option_Name should be visible in the Import dock. The
      --  default implementation always returns true, making all options visible. This is mainly useful for
      --  hiding options that depend on others if one of them is disabled.
      --
      --    func _get_option_visibility(path, option_name, options):
      --        # Only show the lossy quality setting if the compression mode is set to "Lossy".
      --        if option_name == "compress/lossy_quality" and options.has("compress/mode"):
      --            return int(options["compress/mode"]) == COMPRESS_LOSSY # This is a constant that you set
      --
      --        return true
      Get_Option_Visibility :
        access function
          (Self        : in out Extended;
           Path        : Godot.GString;
           Option_Name : Godot.StringName;
           Options     : Godot.Dictionary)
          return Boolean := null;
      --  Imports Source_File with the specified import Options. Should return @GlobalScope.OK if the import
      --  is successful.
      --  The imported resource is expected to be saved to save_path + "." + _get_save_extension(). If a
      --  different variant is preferred for a feature tag ($DOCS_URL/tutorials/export/feature_tags.html),
      --  save the variant to save_path + "." + tag + "." + _get_save_extension() and add the feature tag to
      --  Platform_Variants.
      --  If additional resource files are generated in the resource filesystem (res://), add their full path
      --  to Gen_Files so that the editor knows they depend on Source_File.
      --  This method must be overridden to do the actual importing work. See this class's description for an
      --  example of overriding this method.
      Import :
        access function
          (Self              : in out Extended;
           Source_File       : Godot.GString;
           Save_Path         : Godot.GString;
           Options           : Godot.Dictionary;
           Platform_Variants : Godot.GArray;
           Gen_Files         : Godot.GArray)
          return Godot.Global_Scope.Error := null;
      --  Tells whether this importer can be run in parallel on threads, or, on the contrary, it's only safe
      --  for the editor to call it from the main thread, for one file at a time.
      --  If this importer's implementation is thread-safe and can be run in parallel, override this with true
      --  to optimize for concurrency.
      --  If not overridden, returns false.
      Can_Import_Threaded :
        access function
          (Self : in out Extended)
          return Boolean := null;
      --  Called when the engine compilation profile editor wants to check what build options an imported
      --  resource needs. For example, ResourceImporterDynamicFont has a property called
      --  ResourceImporterDynamicFont.multichannel_signed_distance_field, that depends on the engine to be
      --  build with the "msdfgen" module. If that resource happened to be a custom one, it would be handled
      --  like this: (Godot's _get_build_dependencies; in full: Godot.ResourceImporter.Extension)
      Get_Build_Dependencies :
        access function
          (Self : in out Extended;
           Path : Godot.GString)
          return Godot.PackedStringArray := null;
   package Extension is

      package Shared is new Godot.Classes
        (Extended, Name, "EditorImportPlugin", Runs_In_Editor, Notification, Is_Abstract, Is_Virtual, Icon, Image,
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

end Godot.EditorImportPlugin;
