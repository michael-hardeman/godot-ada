--  GENERATED from extension_api.json by tools/generate.py. DO NOT EDIT.
--  Regenerate with: make generate

with Godot.Callables;
with Godot.Classes;
with Godot.Global_Scope;
with Godot.Properties;
with Godot.RefCounted;
with Godot.Signals;
limited with Godot.Node;

package Godot.Resource is

   --  Base class for serializable objects.
   --
   --  Resource is the base class for all Godot-specific resource types, serving primarily as data containers.
   --  Since they inherit from RefCounted, resources are reference-counted and freed when no longer in use. They
   --  can also be nested within other resources, and saved on disk. PackedScene, one of the most common Objects
   --  in a Godot project, is also a resource, uniquely capable of storing and instantiating the Nodes it
   --  contains as many times as desired.
   --  In GDScript, resources can be loaded from disk by their resource_path using @GDScript.Load or
   --  @GDScript.Preload.
   --  The engine keeps a global cache of all loaded resources, referenced by paths (see
   --  ResourceLoader.Has_Cached). A resource will be cached when loaded for the first time and removed from
   --  cache once all references are released. When a resource is cached, subsequent loads using its path will
   --  return the cached reference.
   --  Note: In C#, resources will not be freed instantly after they are no longer in use. Instead, garbage
   --  collection will run periodically and will free resources that are no longer in use. This means that unused
   --  resources will remain in memory for a while before being removed.
   type Resource is new Godot.RefCounted.RefCounted with null record;

   type DeepDuplicateMode is
      --  No subresources at all are duplicated. This is useful even in a deep duplication to have all the
      --  arrays and dictionaries duplicated but still pointing to the original resources.
     (DEEP_DUPLICATE_NONE,
      --  Only subresources without a path or with a scene-local path will be duplicated.
      DEEP_DUPLICATE_INTERNAL,
      --  Every subresource found will be duplicated, even if it has a non-local path. In other words, even
      --  potentially big resources stored separately will be duplicated.
      DEEP_DUPLICATE_ALL);
   for DeepDuplicateMode use
     (DEEP_DUPLICATE_NONE => 0,
      DEEP_DUPLICATE_INTERNAL => 1,
      DEEP_DUPLICATE_ALL => 2);
   for DeepDuplicateMode'Size use 64;

   --  A new Resource, like Resource.new () in GDScript.
   function Create return Resource'Class;

   --  The unique path to this resource. If it has been saved to disk, the value will be its filepath. If the
   --  resource is exclusively contained within a scene, the value will be the PackedScene's filepath, followed
   --  by a unique identifier.
   --  Note: Setting this property manually may fail if a resource with the same path has already been previously
   --  loaded. If necessary, use Take_Over_Path.
   procedure Set_Path (Self : Godot.Resource.Resource; Path : Godot.GString);

   --  Sets the resource_path to Path, potentially overriding an existing cache entry for this path. Further
   --  attempts to load an overridden resource by path will instead return this resource.
   procedure Take_Over_Path (Self : Godot.Resource.Resource; Path : Godot.GString);

   --  The unique path to this resource. If it has been saved to disk, the value will be its filepath. If the
   --  resource is exclusively contained within a scene, the value will be the PackedScene's filepath, followed
   --  by a unique identifier.
   --  Note: Setting this property manually may fail if a resource with the same path has already been previously
   --  loaded. If necessary, use Take_Over_Path.
   function Get_Path (Self : Godot.Resource.Resource) return Godot.GString;

   --  Sets the resource's path to Path without involving the resource cache. Useful for handling
   --  ResourceFormatLoader.CacheMode values when implementing a custom resource format by extending
   --  ResourceFormatLoader and ResourceFormatSaver.
   procedure Set_Path_Cache (Self : Godot.Resource.Resource; Path : Godot.GString);

   --  An optional name for this resource. When defined, its value is displayed to represent the resource in the
   --  Inspector dock. For built-in scripts, the name is displayed as part of the tab name in the script editor.
   --  Note: Some resource formats do not support resource names. You can still set the name in the editor or via
   --  code, but it will be lost when the resource is reloaded. For example, only built-in scripts can have a
   --  resource name, while scripts stored in separate files cannot.
   procedure Set_Name (Self : Godot.Resource.Resource; Name : Godot.GString);

   --  An optional name for this resource. When defined, its value is displayed to represent the resource in the
   --  Inspector dock. For built-in scripts, the name is displayed as part of the tab name in the script editor.
   --  Note: Some resource formats do not support resource names. You can still set the name in the editor or via
   --  code, but it will be lost when the resource is reloaded. For example, only built-in scripts can have a
   --  resource name, while scripts stored in separate files cannot.
   function Get_Name (Self : Godot.Resource.Resource) return Godot.GString;

   --  Returns the RID of this resource (or an empty RID). Many resources (such as Texture2D, Mesh, and so on)
   --  are high-level abstractions of resources stored in a specialized server (DisplayServer, RenderingServer,
   --  etc.), so this function will return the original RID.
   function Get_Rid (Self : Godot.Resource.Resource) return Godot.RID;

   --  If true, the resource is duplicated for each instance of all scenes using it. At run-time, the resource
   --  can be modified in one scene without affecting other instances (see PackedScene.Instantiate).
   --  Note: Changing this property at run-time has no effect on already created duplicate resources.
   procedure Set_Local_To_Scene (Self : Godot.Resource.Resource; Enable : Boolean);

   --  If true, the resource is duplicated for each instance of all scenes using it. At run-time, the resource
   --  can be modified in one scene without affecting other instances (see PackedScene.Instantiate).
   --  Note: Changing this property at run-time has no effect on already created duplicate resources.
   function Is_Local_To_Scene (Self : Godot.Resource.Resource) return Boolean;

   --  If resource_local_to_scene is set to true and the resource has been loaded from a PackedScene
   --  instantiation, returns the root Node of the scene where this resource is used. Otherwise, returns null.
   function Get_Local_Scene (Self : Godot.Resource.Resource) return Godot.Node.Node'Class;

   --  Calls Setup_Local_To_Scene. If resource_local_to_scene is set to true, this method is automatically called
   --  from PackedScene.Instantiate by the newly duplicated resource within the scene instance.
   procedure Setup_Local_To_Scene (Self : Godot.Resource.Resource);

   --  Makes the resource clear its non-exported properties. See also Reset_State. Useful when implementing a
   --  custom resource format by extending ResourceFormatLoader and ResourceFormatSaver.
   procedure Reset_State (Self : Godot.Resource.Resource);

   --  In the internal cache for scene-unique IDs, sets the ID of this resource to Id for the scene at Path. If
   --  Id is empty, the cache entry for Path is cleared. Useful to keep scene-unique IDs the same when
   --  implementing a VCS-friendly custom resource format by extending ResourceFormatLoader and
   --  ResourceFormatSaver.
   --  Note: This method is only implemented when running in an editor context.
   procedure Set_Id_For_Path
     (Self : Godot.Resource.Resource;
      Path : Godot.GString;
      Id   : Godot.GString);

   --  From the internal cache for scene-unique IDs, returns the ID of this resource for the scene at Path. If
   --  there is no entry, an empty string is returned. Useful to keep scene-unique IDs the same when implementing
   --  a VCS-friendly custom resource format by extending ResourceFormatLoader and ResourceFormatSaver.
   --  Note: This method is only implemented when running in an editor context. At runtime, it returns an empty
   --  string.
   function Get_Id_For_Path (Self : Godot.Resource.Resource; Path : Godot.GString) return Godot.GString;

   --  Returns true if the resource is saved on disk as a part of another resource's file.
   function Is_Built_In (Self : Godot.Resource.Resource) return Boolean;

   --  Generates a unique identifier for a resource to be contained inside a PackedScene, based on the current
   --  date, time, and a random value. The returned string is only composed of letters (a to y) and numbers (0 to
   --  8). See also resource_scene_unique_id.
   function Generate_Scene_Unique_Id return Godot.GString;

   --  A unique identifier relative to this resource's scene. If left empty, the ID is automatically generated
   --  when this resource is saved inside a PackedScene. If the resource is not inside a scene, this property is
   --  empty by default.
   --  Note: When the PackedScene is saved, if multiple resources in the same scene use the same ID, only the
   --  earliest resource in the scene hierarchy keeps the original ID. The other resources are assigned new IDs
   --  from Generate_Scene_Unique_Id.
   --  Note: Setting this property does not emit the changed signal.
   --  Warning: When setting, the ID must only consist of letters, numbers, and underscores. Otherwise, it will
   --  fail and default to a randomly generated ID.
   procedure Set_Scene_Unique_Id (Self : Godot.Resource.Resource; Id : Godot.GString);

   --  A unique identifier relative to this resource's scene. If left empty, the ID is automatically generated
   --  when this resource is saved inside a PackedScene. If the resource is not inside a scene, this property is
   --  empty by default.
   --  Note: When the PackedScene is saved, if multiple resources in the same scene use the same ID, only the
   --  earliest resource in the scene hierarchy keeps the original ID. The other resources are assigned new IDs
   --  from Generate_Scene_Unique_Id.
   --  Note: Setting this property does not emit the changed signal.
   --  Warning: When setting, the ID must only consist of letters, numbers, and underscores. Otherwise, it will
   --  fail and default to a randomly generated ID.
   function Get_Scene_Unique_Id (Self : Godot.Resource.Resource) return Godot.GString;

   --  Emits the changed signal. This method is called automatically for some built-in resources.
   --  Note: For custom resources, it's recommended to call this method whenever a meaningful change occurs, such
   --  as a modified property. This ensures that custom Objects depending on the resource are properly updated.
   --
   --    var damage:
   --        set(new_value):
   --            if damage != new_value:
   --                damage = new_value
   --                emit_changed()
   procedure Emit_Changed (Self : Godot.Resource.Resource);

   --  Duplicates this resource, returning a new resource with its exported or PROPERTY_USAGE_STORAGE properties
   --  copied from the original.
   --  If Deep is false, a shallow copy is returned: nested Array, Dictionary, and Resource properties are not
   --  duplicated and are shared with the original resource.
   --  If Deep is true, a deep copy is returned: all nested arrays, dictionaries, and packed arrays are also
   --  duplicated (recursively). Any Resource found inside will only be duplicated if it's local, like
   --  DEEP_DUPLICATE_INTERNAL used with Duplicate_Deep.
   --  The following exceptions apply:
   --  - Subresource properties with the PROPERTY_USAGE_ALWAYS_DUPLICATE flag are always duplicated (recursively
   --  or not, depending on Deep).
   --  - Subresource properties with the PROPERTY_USAGE_NEVER_DUPLICATE flag are never duplicated.
   --  Note: For custom resources, this method will fail if Object.Init has been defined with required
   --  parameters.
   --  Note: When duplicating with Deep set to true, each resource found, including the one on which this method
   --  is called, will be only duplicated once and referenced as many times as needed in the duplicate. For
   --  instance, if you are duplicating resource A that happens to have resource B referenced twice, you'll get a
   --  new resource A' referencing a new resource B' twice.
   function Duplicate (Self : Godot.Resource.Resource; Deep : Boolean := False) return Godot.Resource.Resource'Class;

   --  Duplicates this resource, deeply, like Duplicate when passing true, with extra control over how
   --  subresources are handled.
   function Duplicate_Deep
     (Self                   : Godot.Resource.Resource;
      Deep_Subresources_Mode : Godot.Resource.DeepDuplicateMode := Godot.Resource.DEEP_DUPLICATE_INTERNAL)
     return Godot.Resource.Resource'Class;

   --  Copies the data from Resource into this resource. Both resources must share the same class.
   function Copy_From_Resource
     (Self           : Godot.Resource.Resource;
      Resource_Value : Godot.Resource.Resource'Class) return Godot.Global_Scope.Error;

   --  Copy_From_Resource, raising Godot_Error unless the result is OK.
   procedure Copy_From_Resource (Self : Godot.Resource.Resource; Resource_Value : Godot.Resource.Resource'Class);

   --  Make Extended, an Ada type derived from Resource, a new Godot class named Name. Give the procedures that
   --  override Godot's virtual methods (Ready => My_Ready'Access...); leave out the others. Instantiate at
   --  library level, and call Register when your library initializes at the Scene level (on the main thread).
   --  Runs_In_Editor: run the class's code in the editor too, as GDScript's @tool does.
   generic
      type Extended is new Godot.Resource.Resource with private;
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
      --  PackedScene.Instantiate, if the original's resource_local_to_scene is set to true.
      --  Example: Set a random damage value to every local resource from an instantiated scene:
      --
      --    extends Resource
      --
      --    var damage = 0
      --
      --    func _setup_local_to_scene():
      --        damage = randi_range(10, 40)
      Setup_Local_To_Scene :
        access procedure
          (Self : in out Extended) := null;
      --  Override this method to return a custom RID when Get_Rid is called.
      Get_Rid :
        access function
          (Self : in out Extended)
          return Godot.RID := null;
      --  For resources that store state in non-exported properties, such as via Object.Validate_Property or
      --  Object.Get_Property_List, this method must be implemented to clear them.
      Reset_State :
        access procedure
          (Self : in out Extended) := null;
      --  Override this method to execute additional logic after Set_Path_Cache is called on this object.
      Set_Path_Cache :
        access procedure
          (Self : in out Extended;
           Path : Godot.GString) := null;
   package Extension is

      package Shared is new Godot.Classes
        (Extended, Name, "Resource", Runs_In_Editor, Notification, Is_Abstract, Is_Virtual, Icon, Image,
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

end Godot.Resource;
