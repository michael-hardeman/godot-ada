--  GENERATED from extension_api.json by tools/generate.py. DO NOT EDIT.
--  Regenerate with: make generate

with Godot.Global_Scope;
with Godot.Object;
limited with Godot.Resource;
limited with Godot.ResourceFormatLoader;

package Godot.ResourceLoader is

   type ResourceLoader is new Godot.Object.Object with null record;

   type ThreadLoadStatus is
     (THREAD_LOAD_INVALID_RESOURCE,
      THREAD_LOAD_IN_PROGRESS,
      THREAD_LOAD_FAILED,
      THREAD_LOAD_LOADED);
   for ThreadLoadStatus use
     (THREAD_LOAD_INVALID_RESOURCE => 0,
      THREAD_LOAD_IN_PROGRESS => 1,
      THREAD_LOAD_FAILED => 2,
      THREAD_LOAD_LOADED => 3);
   for ThreadLoadStatus'Size use 64;

   type CacheMode is
     (CACHE_MODE_IGNORE,
      CACHE_MODE_REUSE,
      CACHE_MODE_REPLACE,
      CACHE_MODE_IGNORE_DEEP,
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

   function Load_Threaded_Request
     (Self            : Godot.ResourceLoader.ResourceLoader;
      Path            : Godot.GString;
      Type_Hint       : Godot.GString := +"";
      Use_Sub_Threads : Boolean := False;
      Cache_Mode      : Godot.ResourceLoader.CacheMode := Godot.ResourceLoader.CACHE_MODE_REUSE)
     return Godot.Global_Scope.Error;

   function Load_Threaded_Get_Status
     (Self     : Godot.ResourceLoader.ResourceLoader;
      Path     : Godot.GString;
      Progress : Godot.GArray := Godot.Empty) return Godot.ResourceLoader.ThreadLoadStatus;

   function Load_Threaded_Get
     (Self : Godot.ResourceLoader.ResourceLoader;
      Path : Godot.GString) return Godot.Resource.Resource'Class;

   function Load
     (Self       : Godot.ResourceLoader.ResourceLoader;
      Path       : Godot.GString;
      Type_Hint  : Godot.GString := +"";
      Cache_Mode : Godot.ResourceLoader.CacheMode := Godot.ResourceLoader.CACHE_MODE_REUSE)
     return Godot.Resource.Resource'Class;

   function Get_Recognized_Extensions_For_Type
     (Self       : Godot.ResourceLoader.ResourceLoader;
      Type_Value : Godot.GString) return Godot.PackedStringArray;

   procedure Add_Resource_Format_Loader
     (Self          : Godot.ResourceLoader.ResourceLoader;
      Format_Loader : Godot.ResourceFormatLoader.ResourceFormatLoader'Class;
      At_Front      : Boolean := False);

   procedure Remove_Resource_Format_Loader
     (Self          : Godot.ResourceLoader.ResourceLoader;
      Format_Loader : Godot.ResourceFormatLoader.ResourceFormatLoader'Class);

   procedure Set_Abort_On_Missing_Resources (Self : Godot.ResourceLoader.ResourceLoader; Abort_Value : Boolean);

   function Get_Dependencies
     (Self : Godot.ResourceLoader.ResourceLoader;
      Path : Godot.GString) return Godot.PackedStringArray;

   function Has_Cached (Self : Godot.ResourceLoader.ResourceLoader; Path : Godot.GString) return Boolean;

   function Get_Cached_Ref
     (Self : Godot.ResourceLoader.ResourceLoader;
      Path : Godot.GString) return Godot.Resource.Resource'Class;

   function Exists
     (Self      : Godot.ResourceLoader.ResourceLoader;
      Path      : Godot.GString;
      Type_Hint : Godot.GString := +"") return Boolean;

   function Get_Resource_Uid
     (Self : Godot.ResourceLoader.ResourceLoader;
      Path : Godot.GString) return Long_Long_Integer;

   function Get_Resource_Type (Self : Godot.ResourceLoader.ResourceLoader; Path : Godot.GString) return Godot.GString;

   function List_Directory
     (Self           : Godot.ResourceLoader.ResourceLoader;
      Directory_Path : Godot.GString) return Godot.PackedStringArray;

   --  Make Extended, an Ada type derived from ResourceLoader, a new Godot class named Name. Give the procedures
   --  that override Godot's virtual methods (Ready => My_Ready'Access...); leave out the others. Instantiate at
   --  library level, and call Register when your library initializes at the Scene level.
   --  Runs_In_Editor: run the class's code in the editor too, as GDScript's @tool does.
   generic
      type Extended is new Godot.ResourceLoader.ResourceLoader with private;
      Name : Standard.String;
      Runs_In_Editor : Boolean := False;
   package Extension is

      procedure Register;

      --  The Ada object of Item, or null if Item is not an instance of this class.
      function Get (Item : Godot.Wrapper'Class) return access Extended;

   end Extension;

private

   --  Tell the runtime about this class, as the package elaborates.
   procedure Register;

end Godot.ResourceLoader;
