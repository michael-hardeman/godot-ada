--  GENERATED from extension_api.json by tools/generate.py. DO NOT EDIT.
--  Regenerate with: make generate

with Godot.Callables;
with Godot.Classes;
with Godot.Global_Scope;
with Godot.Properties;
with Godot.RefCounted;
with Godot.Signals;

package Godot.ResourceFormatLoader is

   --  Loads a specific resource type from a file.
   --
   --  Godot loads resources in the editor or in exported games using ResourceFormatLoaders. They are queried
   --  automatically via the ResourceLoader singleton, or when a resource with internal dependencies is loaded.
   --  Each file type may load as a different resource type, so multiple ResourceFormatLoaders are registered in
   --  the engine.
   --  Extending this class allows you to define your own loader. Be sure to respect the documented return types
   --  and values. You should give it a global class name with class_name for it to be registered. Like built-in
   --  ResourceFormatLoaders, it will be called automatically when loading resources of its handled type(s). You
   --  may also implement a ResourceFormatSaver.
   --  Note: You can also extend EditorImportPlugin if the resource type you need exists but Godot is unable to
   --  load its format. Choosing one way over another depends on if the format is suitable or not for the final
   --  exported game. For example, it's better to import .png textures as .ctex (CompressedTexture2D) first, so
   --  they can be loaded with better efficiency on the graphics card.
   type ResourceFormatLoader is new Godot.RefCounted.RefCounted with null record;

   type CacheMode is
      --  Neither the main resource (the one requested to be loaded) nor any of its subresources are retrieved
      --  from cache nor stored into it. Dependencies (external resources) are loaded with CACHE_MODE_REUSE.
     (CACHE_MODE_IGNORE,
      --  The main resource (the one requested to be loaded), its subresources, and its dependencies (external
      --  resources) are retrieved from cache if present, instead of loaded. Those not cached are loaded and
      --  then stored into the cache. The same rules are propagated recursively down the tree of dependencies
      --  (external resources).
      CACHE_MODE_REUSE,
      --  Like CACHE_MODE_REUSE, but the cache is checked for the main resource (the one requested to be
      --  loaded) as well as for each of its subresources. Those already in the cache, as long as the loaded
      --  and cached types match, have their data refreshed from storage into the already existing instances.
      --  Otherwise, they are recreated as completely new objects.
      CACHE_MODE_REPLACE,
      --  Like CACHE_MODE_IGNORE, but propagated recursively down the tree of dependencies (external
      --  resources).
      CACHE_MODE_IGNORE_DEEP,
      --  Like CACHE_MODE_REPLACE, but propagated recursively down the tree of dependencies (external
      --  resources).
      CACHE_MODE_REPLACE_DEEP);
   for CacheMode use
     (CACHE_MODE_IGNORE => 0,
      CACHE_MODE_REUSE => 1,
      CACHE_MODE_REPLACE => 2,
      CACHE_MODE_IGNORE_DEEP => 3,
      CACHE_MODE_REPLACE_DEEP => 4);
   for CacheMode'Size use 64;

   --  A new ResourceFormatLoader, like ResourceFormatLoader.new () in GDScript.
   function Create return ResourceFormatLoader'Class;

   --  Make Extended, an Ada type derived from ResourceFormatLoader, a new Godot class named Name. Give the
   --  procedures that override Godot's virtual methods (Ready => My_Ready'Access...); leave out the others.
   --  Instantiate at library level, and call Register when your library initializes at the Scene level (on the
   --  main thread).
   --  Runs_In_Editor: run the class's code in the editor too, as GDScript's @tool does.
   generic
      type Extended is new Godot.ResourceFormatLoader.ResourceFormatLoader with private;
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
      --  Gets the list of extensions for files this loader is able to read.
      Get_Recognized_Extensions :
        access function
          (Self : in out Extended)
          return Godot.PackedStringArray := null;
      --  Tells whether or not this loader should load a resource from its resource path for a given type.
      --  If it is not implemented, the default behavior returns whether the path's extension is within the
      --  ones provided by Get_Recognized_Extensions, and if the type is within the ones provided by
      --  Get_Resource_Type.
      Recognize_Path :
        access function
          (Self       : in out Extended;
           Path       : Godot.GString;
           Type_Value : Godot.StringName)
          return Boolean := null;
      --  Tells which resource class this loader can load.
      --  Note: Custom resource types defined by scripts aren't known by the ClassDB, so you might just handle
      --  "Resource" for them.
      Handles_Type :
        access function
          (Self       : in out Extended;
           Type_Value : Godot.StringName)
          return Boolean := null;
      --  Gets the class name of the resource associated with the given path. If the loader cannot handle it,
      --  it should return "".
      --  Note: Custom resource types defined by scripts aren't known by the ClassDB, so you might just return
      --  "Resource" for them.
      Get_Resource_Type :
        access function
          (Self : in out Extended;
           Path : Godot.GString)
          return Godot.GString := null;
      --  Returns the script class name associated with the Resource under the given Path. If the resource has
      --  no script or the script isn't a named class, it should return "".
      Get_Resource_Script_Class :
        access function
          (Self : in out Extended;
           Path : Godot.GString)
          return Godot.GString := null;
      --  Should return the unique ID for the resource associated with the given path. If this method is not
      --  overridden, a .uid file is generated along with the resource file, containing the unique ID.
      Get_Resource_Uid :
        access function
          (Self : in out Extended;
           Path : Godot.GString)
          return Long_Long_Integer := null;
      --  Should return the dependencies for the resource at the given Path. Each dependency is a string
      --  composed of one to three sections separated by ::, with trailing empty sections omitted:
      --  - The first section should contain the UID if the resource has one. Otherwise, it should contain the
      --  file path.
      --  - The second section should contain the class name of the dependency if Add_Types is true.
      --  Otherwise, it should be empty.
      --  - The third section should contain the fallback path if the resource has a UID. Otherwise, it should
      --  be empty.
      --
      --    func _get_dependencies(path, add_types):
      --        return [
      --            "uid://fqgvuwrkuixh::Script::res://script.gd",
      --            "uid://fqgvuwrkuixh::::res://script.gd",
      --            "res://script.gd::Script",
      --            "res://script.gd",
      --        ]
      --
      --  Note: Custom resource types defined by scripts aren't known by the ClassDB, so "Resource" can be
      --  used for the class name.
      Get_Dependencies :
        access function
          (Self      : in out Extended;
           Path      : Godot.GString;
           Add_Types : Boolean)
          return Godot.PackedStringArray := null;
      --  If implemented, renames dependencies within the given resource and saves it. Renames_Value is a
      --  dictionary { String => String } mapping old dependency paths to new paths.
      --  Returns OK on success, or an Error constant in case of failure.
      Rename_Dependencies :
        access function
          (Self          : in out Extended;
           Path          : Godot.GString;
           Renames_Value : Godot.Dictionary)
          return Godot.Global_Scope.Error := null;
      Exists :
        access function
          (Self : in out Extended;
           Path : Godot.GString)
          return Boolean := null;
      Get_Classes_Used :
        access function
          (Self : in out Extended;
           Path : Godot.GString)
          return Godot.PackedStringArray := null;
      --  Loads a resource when the engine finds this loader to be compatible. If the loaded resource is the
      --  result of an import, Original_Path will target the source file. Returns a Resource object on
      --  success, or an Error constant in case of failure.
      --  The Cache_Mode property defines whether and how the cache should be used or updated when loading the
      --  resource. See CacheMode for details.
      Load :
        access function
          (Self            : in out Extended;
           Path            : Godot.GString;
           Original_Path   : Godot.GString;
           Use_Sub_Threads : Boolean;
           Cache_Mode      : Integer)
          return Godot.Variant := null;
   package Extension is

      package Shared is new Godot.Classes
        (Extended, Name, "ResourceFormatLoader", Runs_In_Editor, Notification, Is_Abstract, Is_Virtual, Icon, Image,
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

end Godot.ResourceFormatLoader;
