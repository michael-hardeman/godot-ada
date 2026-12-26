--  GENERATED from extension_api.json by tools/generate.py. DO NOT EDIT.
--  Regenerate with: make generate

with Godot.Resource;
with Godot.ResourceFormatLoader;
with Godot.Runtime;
with Interfaces;
with System;

package body Godot.ResourceLoader is

   pragma Warnings (Off, "use clause for type*");
   use type Interfaces.Integer_64;
   use type Interfaces.Unsigned_8;
   pragma Warnings (On, "use clause for type*");

   function Make (Handle : System.Address; Counted : Boolean) return Godot.Wrapper'Class is
   begin
      return Result : Godot.ResourceLoader.ResourceLoader do
         Godot.Wrapper (Result).Handle := Handle;
         Godot.Wrapper (Result).Counted := Counted;
      end return;
   end Make;

   Singleton_Object : Runtime.Singleton_Cache;

   function Singleton return ResourceLoader is
   begin
      return ResourceLoader (Runtime.Wrap (Runtime.Singleton (Singleton_Object, "ResourceLoader"), ResourceLoader'Tag,
        Owned => False));
   end Singleton;

   function Create return ResourceLoader'Class is
   begin
      return ResourceLoader'Class (Runtime.Construct_Object ("ResourceLoader", ResourceLoader'Tag));
   end Create;

   Load_Threaded_Request_Bind : Runtime.Method_Cache;

   function Load_Threaded_Request
     (Self            : Godot.ResourceLoader.ResourceLoader;
      Path            : Godot.GString;
      Type_Hint       : Godot.GString := "";
      Use_Sub_Threads : Boolean := False;
      Cache_Mode      : Godot.ResourceLoader.CacheMode := Godot.ResourceLoader.CACHE_MODE_REUSE)
     return Godot.Global_Scope.Error is
      Use_Sub_Threads_Argument : aliased constant Interfaces.Unsigned_8 := Boolean'Pos (Use_Sub_Threads);
      Cache_Mode_Argument : aliased constant Interfaces.Integer_64 :=
        Godot.ResourceLoader.CacheMode'Enum_Rep (Cache_Mode);
      Result : aliased Interfaces.Integer_64 := 0;
   begin
      Runtime.Call (Load_Threaded_Request_Bind, "ResourceLoader", "load_threaded_request", 3614384323,
         Runtime.Not_Null (Godot.Handle (Self)), [Path.Value.Native'Address, Type_Hint.Value.Native'Address,
         Use_Sub_Threads_Argument'Address, Cache_Mode_Argument'Address], Result'Address);
      return Godot.Global_Scope.Error'Enum_Val (Result);
   end Load_Threaded_Request;

   procedure Load_Threaded_Request
     (Self            : Godot.ResourceLoader.ResourceLoader;
      Path            : Godot.GString;
      Type_Hint       : Godot.GString := "";
      Use_Sub_Threads : Boolean := False;
      Cache_Mode      : Godot.ResourceLoader.CacheMode := Godot.ResourceLoader.CACHE_MODE_REUSE) is
      Status_Of_Call : constant Godot.Global_Scope.Error := Load_Threaded_Request (Self => Self, Path => Path,
        Type_Hint => Type_Hint, Use_Sub_Threads => Use_Sub_Threads, Cache_Mode => Cache_Mode);
   begin
      if Godot.Global_Scope."/=" (Status_Of_Call, Godot.Global_Scope.OK) then
         raise Godot_Error with "ResourceLoader.load_threaded_request: " & Status_Of_Call'Image;
      end if;
   end Load_Threaded_Request;

   Load_Threaded_Get_Status_Bind : Runtime.Method_Cache;

   function Load_Threaded_Get_Status
     (Self     : Godot.ResourceLoader.ResourceLoader;
      Path     : Godot.GString;
      Progress : Godot.GArray := Godot.Empty) return Godot.ResourceLoader.ThreadLoadStatus is
      Result : aliased Interfaces.Integer_64 := 0;
   begin
      Runtime.Call (Load_Threaded_Get_Status_Bind, "ResourceLoader", "load_threaded_get_status", 4137685479,
         Runtime.Not_Null (Godot.Handle (Self)), [Path.Value.Native'Address, Progress.Value.Native'Address],
         Result'Address);
      return Godot.ResourceLoader.ThreadLoadStatus'Enum_Val (Result);
   end Load_Threaded_Get_Status;

   Load_Threaded_Get_Bind : Runtime.Method_Cache;

   function Load_Threaded_Get
     (Self : Godot.ResourceLoader.ResourceLoader;
      Path : Godot.GString) return Godot.Resource.Resource'Class is
      Result : aliased System.Address := System.Null_Address;
   begin
      Runtime.Call (Load_Threaded_Get_Bind, "ResourceLoader", "load_threaded_get", 1748875256,
         Runtime.Not_Null (Godot.Handle (Self)), [Path.Value.Native'Address], Result'Address);
      return Godot.Resource.Resource'Class (Runtime.Wrap (Result, Godot.Resource.Resource'Tag, Owned => True));
   end Load_Threaded_Get;

   Load_Bind : Runtime.Method_Cache;

   function Load
     (Self       : Godot.ResourceLoader.ResourceLoader;
      Path       : Godot.GString;
      Type_Hint  : Godot.GString := "";
      Cache_Mode : Godot.ResourceLoader.CacheMode := Godot.ResourceLoader.CACHE_MODE_REUSE)
     return Godot.Resource.Resource'Class is
      Cache_Mode_Argument : aliased constant Interfaces.Integer_64 :=
        Godot.ResourceLoader.CacheMode'Enum_Rep (Cache_Mode);
      Result : aliased System.Address := System.Null_Address;
   begin
      Runtime.Call (Load_Bind, "ResourceLoader", "load", 3358495409, Runtime.Not_Null (Godot.Handle (Self)),
         [Path.Value.Native'Address, Type_Hint.Value.Native'Address, Cache_Mode_Argument'Address], Result'Address);
      return Godot.Resource.Resource'Class (Runtime.Wrap (Result, Godot.Resource.Resource'Tag, Owned => True));
   end Load;

   Get_Recognized_Extensions_For_Type_Bind : Runtime.Method_Cache;

   function Get_Recognized_Extensions_For_Type
     (Self       : Godot.ResourceLoader.ResourceLoader;
      Type_Value : Godot.GString) return Godot.PackedStringArray is
      Result : aliased Godot.PackedStringArray;
   begin
      Runtime.Call (Get_Recognized_Extensions_For_Type_Bind, "ResourceLoader", "get_recognized_extensions_for_type",
         3538744774, Runtime.Not_Null (Godot.Handle (Self)), [Type_Value.Value.Native'Address],
         Result.Value.Native'Address);
      return Result;
   end Get_Recognized_Extensions_For_Type;

   Add_Resource_Format_Loader_Bind : Runtime.Method_Cache;

   procedure Add_Resource_Format_Loader
     (Self          : Godot.ResourceLoader.ResourceLoader;
      Format_Loader : Godot.ResourceFormatLoader.ResourceFormatLoader'Class;
      At_Front      : Boolean := False) is
      Format_Loader_Argument : aliased constant System.Address := Godot.Handle (Format_Loader);
      At_Front_Argument : aliased constant Interfaces.Unsigned_8 := Boolean'Pos (At_Front);
   begin
      Runtime.Call (Add_Resource_Format_Loader_Bind, "ResourceLoader", "add_resource_format_loader", 2896595483,
         Runtime.Not_Null (Godot.Handle (Self)), [Format_Loader_Argument'Address, At_Front_Argument'Address],
         System.Null_Address);
   end Add_Resource_Format_Loader;

   Remove_Resource_Format_Loader_Bind : Runtime.Method_Cache;

   procedure Remove_Resource_Format_Loader
     (Self          : Godot.ResourceLoader.ResourceLoader;
      Format_Loader : Godot.ResourceFormatLoader.ResourceFormatLoader'Class) is
      Format_Loader_Argument : aliased constant System.Address := Godot.Handle (Format_Loader);
   begin
      Runtime.Call (Remove_Resource_Format_Loader_Bind, "ResourceLoader", "remove_resource_format_loader", 405397102,
         Runtime.Not_Null (Godot.Handle (Self)), [Format_Loader_Argument'Address], System.Null_Address);
   end Remove_Resource_Format_Loader;

   Set_Abort_On_Missing_Resources_Bind : Runtime.Method_Cache;

   procedure Set_Abort_On_Missing_Resources (Self : Godot.ResourceLoader.ResourceLoader; Abort_Value : Boolean) is
      Abort_Value_Argument : aliased constant Interfaces.Unsigned_8 := Boolean'Pos (Abort_Value);
   begin
      Runtime.Call (Set_Abort_On_Missing_Resources_Bind, "ResourceLoader", "set_abort_on_missing_resources",
         2586408642, Runtime.Not_Null (Godot.Handle (Self)), [Abort_Value_Argument'Address], System.Null_Address);
   end Set_Abort_On_Missing_Resources;

   Get_Dependencies_Bind : Runtime.Method_Cache;

   function Get_Dependencies
     (Self : Godot.ResourceLoader.ResourceLoader;
      Path : Godot.GString) return Godot.PackedStringArray is
      Result : aliased Godot.PackedStringArray;
   begin
      Runtime.Call (Get_Dependencies_Bind, "ResourceLoader", "get_dependencies", 3538744774,
         Runtime.Not_Null (Godot.Handle (Self)), [Path.Value.Native'Address], Result.Value.Native'Address);
      return Result;
   end Get_Dependencies;

   Has_Cached_Bind : Runtime.Method_Cache;

   function Has_Cached (Self : Godot.ResourceLoader.ResourceLoader; Path : Godot.GString) return Boolean is
      Result : aliased Interfaces.Unsigned_8 := 0;
   begin
      Runtime.Call (Has_Cached_Bind, "ResourceLoader", "has_cached", 2323990056,
         Runtime.Not_Null (Godot.Handle (Self)), [Path.Value.Native'Address], Result'Address);
      return Result /= 0;
   end Has_Cached;

   Get_Cached_Ref_Bind : Runtime.Method_Cache;

   function Get_Cached_Ref
     (Self : Godot.ResourceLoader.ResourceLoader;
      Path : Godot.GString) return Godot.Resource.Resource'Class is
      Result : aliased System.Address := System.Null_Address;
   begin
      Runtime.Call (Get_Cached_Ref_Bind, "ResourceLoader", "get_cached_ref", 1748875256,
         Runtime.Not_Null (Godot.Handle (Self)), [Path.Value.Native'Address], Result'Address);
      return Godot.Resource.Resource'Class (Runtime.Wrap (Result, Godot.Resource.Resource'Tag, Owned => True));
   end Get_Cached_Ref;

   Exists_Bind : Runtime.Method_Cache;

   function Exists
     (Self      : Godot.ResourceLoader.ResourceLoader;
      Path      : Godot.GString;
      Type_Hint : Godot.GString := "") return Boolean is
      Result : aliased Interfaces.Unsigned_8 := 0;
   begin
      Runtime.Call (Exists_Bind, "ResourceLoader", "exists", 4185558881, Runtime.Not_Null (Godot.Handle (Self)),
         [Path.Value.Native'Address, Type_Hint.Value.Native'Address], Result'Address);
      return Result /= 0;
   end Exists;

   Get_Resource_Uid_Bind : Runtime.Method_Cache;

   function Get_Resource_Uid
     (Self : Godot.ResourceLoader.ResourceLoader;
      Path : Godot.GString) return Long_Long_Integer is
      Result : aliased Interfaces.Integer_64 := 0;
   begin
      Runtime.Call (Get_Resource_Uid_Bind, "ResourceLoader", "get_resource_uid", 1597066294,
         Runtime.Not_Null (Godot.Handle (Self)), [Path.Value.Native'Address], Result'Address);
      return Long_Long_Integer (Result);
   end Get_Resource_Uid;

   Get_Resource_Type_Bind : Runtime.Method_Cache;

   function Get_Resource_Type (Self : Godot.ResourceLoader.ResourceLoader; Path : Godot.GString) return Godot.GString is
      Result : aliased Godot.GString;
   begin
      Runtime.Call (Get_Resource_Type_Bind, "ResourceLoader", "get_resource_type", 1703090593,
         Runtime.Not_Null (Godot.Handle (Self)), [Path.Value.Native'Address], Result.Value.Native'Address);
      return Result;
   end Get_Resource_Type;

   List_Directory_Bind : Runtime.Method_Cache;

   function List_Directory
     (Self           : Godot.ResourceLoader.ResourceLoader;
      Directory_Path : Godot.GString) return Godot.PackedStringArray is
      Result : aliased Godot.PackedStringArray;
   begin
      Runtime.Call (List_Directory_Bind, "ResourceLoader", "list_directory", 3538744774,
         Runtime.Not_Null (Godot.Handle (Self)), [Directory_Path.Value.Native'Address], Result.Value.Native'Address);
      return Result;
   end List_Directory;

   function Load_Threaded_Request
     (Path            : Godot.GString;
      Type_Hint       : Godot.GString := "";
      Use_Sub_Threads : Boolean := False;
      Cache_Mode      : Godot.ResourceLoader.CacheMode := Godot.ResourceLoader.CACHE_MODE_REUSE)
     return Godot.Global_Scope.Error is
   begin
      return Load_Threaded_Request (Singleton, Path => Path, Type_Hint => Type_Hint,
        Use_Sub_Threads => Use_Sub_Threads, Cache_Mode => Cache_Mode);
   end Load_Threaded_Request;

   procedure Load_Threaded_Request
     (Path            : Godot.GString;
      Type_Hint       : Godot.GString := "";
      Use_Sub_Threads : Boolean := False;
      Cache_Mode      : Godot.ResourceLoader.CacheMode := Godot.ResourceLoader.CACHE_MODE_REUSE) is
   begin
      Load_Threaded_Request (Singleton, Path => Path, Type_Hint => Type_Hint, Use_Sub_Threads => Use_Sub_Threads,
        Cache_Mode => Cache_Mode);
   end Load_Threaded_Request;

   function Load_Threaded_Get_Status
     (Path     : Godot.GString;
      Progress : Godot.GArray := Godot.Empty) return Godot.ResourceLoader.ThreadLoadStatus is
   begin
      return Load_Threaded_Get_Status (Singleton, Path => Path, Progress => Progress);
   end Load_Threaded_Get_Status;

   function Load_Threaded_Get (Path : Godot.GString) return Godot.Resource.Resource'Class is
   begin
      return Load_Threaded_Get (Singleton, Path => Path);
   end Load_Threaded_Get;

   function Load
     (Path       : Godot.GString;
      Type_Hint  : Godot.GString := "";
      Cache_Mode : Godot.ResourceLoader.CacheMode := Godot.ResourceLoader.CACHE_MODE_REUSE)
     return Godot.Resource.Resource'Class is
   begin
      return Load (Singleton, Path => Path, Type_Hint => Type_Hint, Cache_Mode => Cache_Mode);
   end Load;

   function Get_Recognized_Extensions_For_Type (Type_Value : Godot.GString) return Godot.PackedStringArray is
   begin
      return Get_Recognized_Extensions_For_Type (Singleton, Type_Value => Type_Value);
   end Get_Recognized_Extensions_For_Type;

   procedure Add_Resource_Format_Loader
     (Format_Loader : Godot.ResourceFormatLoader.ResourceFormatLoader'Class;
      At_Front      : Boolean := False) is
   begin
      Add_Resource_Format_Loader (Singleton, Format_Loader => Format_Loader, At_Front => At_Front);
   end Add_Resource_Format_Loader;

   procedure Remove_Resource_Format_Loader (Format_Loader : Godot.ResourceFormatLoader.ResourceFormatLoader'Class) is
   begin
      Remove_Resource_Format_Loader (Singleton, Format_Loader => Format_Loader);
   end Remove_Resource_Format_Loader;

   procedure Set_Abort_On_Missing_Resources (Abort_Value : Boolean) is
   begin
      Set_Abort_On_Missing_Resources (Singleton, Abort_Value => Abort_Value);
   end Set_Abort_On_Missing_Resources;

   function Get_Dependencies (Path : Godot.GString) return Godot.PackedStringArray is
   begin
      return Get_Dependencies (Singleton, Path => Path);
   end Get_Dependencies;

   function Has_Cached (Path : Godot.GString) return Boolean is
   begin
      return Has_Cached (Singleton, Path => Path);
   end Has_Cached;

   function Get_Cached_Ref (Path : Godot.GString) return Godot.Resource.Resource'Class is
   begin
      return Get_Cached_Ref (Singleton, Path => Path);
   end Get_Cached_Ref;

   function Exists (Path : Godot.GString; Type_Hint : Godot.GString := "") return Boolean is
   begin
      return Exists (Singleton, Path => Path, Type_Hint => Type_Hint);
   end Exists;

   function Get_Resource_Uid (Path : Godot.GString) return Long_Long_Integer is
   begin
      return Get_Resource_Uid (Singleton, Path => Path);
   end Get_Resource_Uid;

   function Get_Resource_Type (Path : Godot.GString) return Godot.GString is
   begin
      return Get_Resource_Type (Singleton, Path => Path);
   end Get_Resource_Type;

   function List_Directory (Directory_Path : Godot.GString) return Godot.PackedStringArray is
   begin
      return List_Directory (Singleton, Directory_Path => Directory_Path);
   end List_Directory;

   package body Extension is


      procedure Register is
      begin
         Shared.Start_Class;
         Shared.Finish_Class;
      end Register;

   end Extension;

   procedure Register is
   begin
      Runtime.Register_Class ("ResourceLoader", Godot.ResourceLoader.ResourceLoader'Tag, Make'Access, Counted => False);
   end Register;

begin
   Register;
end Godot.ResourceLoader;
