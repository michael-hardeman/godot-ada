--  GENERATED from extension_api.json by tools/generate.py. DO NOT EDIT.
--  Regenerate with: make generate

with Godot.Callables;
with Godot.Classes;
with Godot.Global_Scope;
with Godot.Object;
with Godot.Properties;
with Godot.Signals;
limited with Godot.Resource;
limited with Godot.ResourceFormatLoader;

package Godot.ResourceLoader is

   --  A singleton for loading resource files.
   --
   --  A singleton used to load resource files from the filesystem.
   --  It uses the many ResourceFormatLoader classes registered in the engine (either built-in or from a plugin)
   --  to load files into memory and convert them to a format that can be used by the engine.
   --  Note: You have to import the files into the engine first to load them using Load. If you want to load
   --  Images at run-time, you may use Image.Load. If you want to import audio files, you can use the snippet
   --  described in AudioStreamMP3.data.
   --  Note: Non-resource files such as plain text files cannot be read using ResourceLoader. Use FileAccess for
   --  those files instead, and be aware that non-resource files are not exported by default (see notes in the
   --  FileAccess class description for instructions on exporting them).
   type ResourceLoader is new Godot.Object.Object with null record;

   type ThreadLoadStatus is
      --  The resource is invalid, or has not been loaded with Load_Threaded_Request.
     (THREAD_LOAD_INVALID_RESOURCE,
      --  The resource is still being loaded.
      THREAD_LOAD_IN_PROGRESS,
      --  Some error occurred during loading and it failed.
      THREAD_LOAD_FAILED,
      --  The resource was loaded successfully and can be accessed via Load_Threaded_Get.
      THREAD_LOAD_LOADED);
   for ThreadLoadStatus use
     (THREAD_LOAD_INVALID_RESOURCE => 0,
      THREAD_LOAD_IN_PROGRESS => 1,
      THREAD_LOAD_FAILED => 2,
      THREAD_LOAD_LOADED => 3);
   for ThreadLoadStatus'Size use 64;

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

   --  The engine's one instance of this class.
   function Singleton return ResourceLoader;

   --  A new ResourceLoader, like ResourceLoader.new () in GDScript.
   function Create return ResourceLoader'Class;

   --  Loads the resource using threads. If Use_Sub_Threads is true, multiple threads will be used to load the
   --  resource, which makes loading faster, but may affect the main thread (and thus cause game slowdowns).
   --  The Cache_Mode parameter defines whether and how the cache should be used or updated when loading the
   --  resource.
   function Load_Threaded_Request
     (Self            : Godot.ResourceLoader.ResourceLoader;
      Path            : Godot.GString;
      Type_Hint       : Godot.GString := "";
      Use_Sub_Threads : Boolean := False;
      Cache_Mode      : Godot.ResourceLoader.CacheMode := Godot.ResourceLoader.CACHE_MODE_REUSE)
     return Godot.Global_Scope.Error;

   --  Load_Threaded_Request, raising Godot_Error unless the result is OK.
   procedure Load_Threaded_Request
     (Self            : Godot.ResourceLoader.ResourceLoader;
      Path            : Godot.GString;
      Type_Hint       : Godot.GString := "";
      Use_Sub_Threads : Boolean := False;
      Cache_Mode      : Godot.ResourceLoader.CacheMode := Godot.ResourceLoader.CACHE_MODE_REUSE);

   --  Returns the status of a threaded loading operation started with Load_Threaded_Request for the resource at
   --  Path.
   --  An array variable can optionally be passed via Progress, and will return a one-element array containing
   --  the ratio of completion of the threaded loading (between 0.0 and 1.0).
   --  Note: The recommended way of using this method is to call it during different frames (e.g., in
   --  Node.Process, instead of a loop).
   function Load_Threaded_Get_Status
     (Self     : Godot.ResourceLoader.ResourceLoader;
      Path     : Godot.GString;
      Progress : Godot.GArray := Godot.Empty) return Godot.ResourceLoader.ThreadLoadStatus;

   --  Returns the resource loaded by Load_Threaded_Request.
   --  If this is called before the loading thread is done (i.e. Load_Threaded_Get_Status is not
   --  THREAD_LOAD_LOADED), the calling thread will be blocked until the resource has finished loading. However,
   --  it's recommended to use Load_Threaded_Get_Status to known when the load has actually completed.
   function Load_Threaded_Get
     (Self : Godot.ResourceLoader.ResourceLoader;
      Path : Godot.GString) return Godot.Resource.Resource'Class;

   --  Loads a resource at the given Path, caching the result for further access.
   --  The registered ResourceFormatLoaders are queried sequentially to find the first one which can handle the
   --  file's extension, and then attempt loading. If loading fails, the remaining ResourceFormatLoaders are also
   --  attempted.
   --  An optional Type_Hint can be used to further specify the Resource type that should be handled by the
   --  ResourceFormatLoader. Anything that inherits from Resource can be used as a type hint, for example Image.
   --  The Cache_Mode property defines whether and how the cache should be used or updated when loading the
   --  resource.
   --  Returns an empty resource if no ResourceFormatLoader could handle the file, and prints an error if no file
   --  is found at the specified path.
   --  GDScript has a simplified @GDScript.Load built-in method which can be used in most situations, leaving the
   --  use of ResourceLoader for more advanced scenarios.
   --  Note: If ProjectSettings.editor/export/convert_text_resources_to_binary is true, @GDScript.Load will not
   --  be able to read converted files in an exported project. If you rely on run-time loading of files present
   --  within the PCK, set ProjectSettings.editor/export/convert_text_resources_to_binary to false.
   --  Note: Relative paths will be prefixed with "res://" before loading, to avoid unexpected results make sure
   --  your paths are absolute.
   function Load
     (Self       : Godot.ResourceLoader.ResourceLoader;
      Path       : Godot.GString;
      Type_Hint  : Godot.GString := "";
      Cache_Mode : Godot.ResourceLoader.CacheMode := Godot.ResourceLoader.CACHE_MODE_REUSE)
     return Godot.Resource.Resource'Class;

   --  Returns the list of recognized extensions for a resource type.
   function Get_Recognized_Extensions_For_Type
     (Self       : Godot.ResourceLoader.ResourceLoader;
      Type_Value : Godot.GString) return Godot.PackedStringArray;

   --  Registers a new ResourceFormatLoader. The ResourceLoader will use the ResourceFormatLoader as described in
   --  Load.
   --  This method is performed implicitly for ResourceFormatLoaders written in GDScript (see
   --  ResourceFormatLoader for more information).
   procedure Add_Resource_Format_Loader
     (Self          : Godot.ResourceLoader.ResourceLoader;
      Format_Loader : Godot.ResourceFormatLoader.ResourceFormatLoader'Class;
      At_Front      : Boolean := False);

   --  Unregisters the given ResourceFormatLoader.
   procedure Remove_Resource_Format_Loader
     (Self          : Godot.ResourceLoader.ResourceLoader;
      Format_Loader : Godot.ResourceFormatLoader.ResourceFormatLoader'Class);

   --  Changes the behavior on missing sub-resources. The default behavior is to abort loading.
   procedure Set_Abort_On_Missing_Resources (Self : Godot.ResourceLoader.ResourceLoader; Abort_Value : Boolean);

   --  Returns the dependencies for the resource at the given Path.
   --  Each dependency is a string that can be divided into sections by ::. There can be either one section or
   --  three sections, with the second section always being empty. When there is one section, it contains the
   --  file path. When there are three sections, the first section contains the UID and the third section
   --  contains the fallback path.
   --
   --    for dependency in ResourceLoader.get_dependencies(path):
   --        if dependency.contains("::"):
   --            print(dependency.get_slice("::", 0)) # Prints the UID.
   --            print(dependency.get_slice("::", 2)) # Prints the fallback path.
   --        else:
   --            print(dependency) # Prints the path.
   function Get_Dependencies
     (Self : Godot.ResourceLoader.ResourceLoader;
      Path : Godot.GString) return Godot.PackedStringArray;

   --  Returns whether a cached resource is available for the given Path.
   --  Once a resource has been loaded by the engine, it is cached in memory for faster access, and future calls
   --  to the Load method will use the cached version. The cached resource can be overridden by using
   --  Resource.Take_Over_Path on a new resource for that same path.
   function Has_Cached (Self : Godot.ResourceLoader.ResourceLoader; Path : Godot.GString) return Boolean;

   --  Returns the cached resource reference for the given Path.
   --  Note: If the resource is not cached, the returned Resource will be invalid.
   function Get_Cached_Ref
     (Self : Godot.ResourceLoader.ResourceLoader;
      Path : Godot.GString) return Godot.Resource.Resource'Class;

   --  Returns whether a recognized resource exists for the given Path.
   --  An optional Type_Hint can be used to further specify the Resource type that should be handled by the
   --  ResourceFormatLoader. Anything that inherits from Resource can be used as a type hint, for example Image.
   --  Note: If you use Resource.Take_Over_Path, this method will return true for the taken path even if the
   --  resource wasn't saved (i.e. exists only in resource cache).
   function Exists
     (Self      : Godot.ResourceLoader.ResourceLoader;
      Path      : Godot.GString;
      Type_Hint : Godot.GString := "") return Boolean;

   --  Returns the ID associated with a given resource path, or -1 when no such ID exists.
   function Get_Resource_Uid
     (Self : Godot.ResourceLoader.ResourceLoader;
      Path : Godot.GString) return Long_Long_Integer;

   --  Returns the resource type associated with a given resource path.
   function Get_Resource_Type (Self : Godot.ResourceLoader.ResourceLoader; Path : Godot.GString) return Godot.GString;

   --  Lists a directory, returning all resources and subdirectories contained within. The resource files have
   --  the original file names as visible in the editor before exporting. The directories have "/" appended.
   --
   --    # Prints ["extra_data/", "model.gltf", "model.tscn", "model_slime.png"]
   --    print(ResourceLoader.list_directory("res://assets/enemies/slime"))
   --
   --  Note: The order of files and directories returned by this method is not deterministic, and can vary
   --  between operating systems.
   --  Note: To normally traverse the filesystem, see DirAccess.
   function List_Directory
     (Self           : Godot.ResourceLoader.ResourceLoader;
      Directory_Path : Godot.GString) return Godot.PackedStringArray;

   --  The methods above, called on the Singleton.
   function Load_Threaded_Request
     (Path            : Godot.GString;
      Type_Hint       : Godot.GString := "";
      Use_Sub_Threads : Boolean := False;
      Cache_Mode      : Godot.ResourceLoader.CacheMode := Godot.ResourceLoader.CACHE_MODE_REUSE)
     return Godot.Global_Scope.Error;
   procedure Load_Threaded_Request
     (Path            : Godot.GString;
      Type_Hint       : Godot.GString := "";
      Use_Sub_Threads : Boolean := False;
      Cache_Mode      : Godot.ResourceLoader.CacheMode := Godot.ResourceLoader.CACHE_MODE_REUSE);
   function Load_Threaded_Get_Status
     (Path     : Godot.GString;
      Progress : Godot.GArray := Godot.Empty) return Godot.ResourceLoader.ThreadLoadStatus;
   function Load_Threaded_Get (Path : Godot.GString) return Godot.Resource.Resource'Class;
   function Load
     (Path       : Godot.GString;
      Type_Hint  : Godot.GString := "";
      Cache_Mode : Godot.ResourceLoader.CacheMode := Godot.ResourceLoader.CACHE_MODE_REUSE)
     return Godot.Resource.Resource'Class;
   function Get_Recognized_Extensions_For_Type (Type_Value : Godot.GString) return Godot.PackedStringArray;
   procedure Add_Resource_Format_Loader
     (Format_Loader : Godot.ResourceFormatLoader.ResourceFormatLoader'Class;
      At_Front      : Boolean := False);
   procedure Remove_Resource_Format_Loader (Format_Loader : Godot.ResourceFormatLoader.ResourceFormatLoader'Class);
   procedure Set_Abort_On_Missing_Resources (Abort_Value : Boolean);
   function Get_Dependencies (Path : Godot.GString) return Godot.PackedStringArray;
   function Has_Cached (Path : Godot.GString) return Boolean;
   function Get_Cached_Ref (Path : Godot.GString) return Godot.Resource.Resource'Class;
   function Exists (Path : Godot.GString; Type_Hint : Godot.GString := "") return Boolean;
   function Get_Resource_Uid (Path : Godot.GString) return Long_Long_Integer;
   function Get_Resource_Type (Path : Godot.GString) return Godot.GString;
   function List_Directory (Directory_Path : Godot.GString) return Godot.PackedStringArray;

   --  Make Extended, an Ada type derived from ResourceLoader, a new Godot class named Name. Give the procedures
   --  that override Godot's virtual methods (Ready => My_Ready'Access...); leave out the others. Instantiate at
   --  library level, and call Register when your library initializes at the Scene level (on the main thread).
   --  Runs_In_Editor: run the class's code in the editor too, as GDScript's @tool does.
   generic
      type Extended is new Godot.ResourceLoader.ResourceLoader with private;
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
        (Extended, Name, "ResourceLoader", Runs_In_Editor, Notification, Is_Abstract, Is_Virtual, Icon, Image,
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

end Godot.ResourceLoader;
