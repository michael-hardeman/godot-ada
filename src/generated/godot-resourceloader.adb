--  GENERATED from extension_api.json by tools/generate.py. DO NOT EDIT.
--  Regenerate with: make generate

with Godot.Resource;
with Godot.ResourceFormatLoader;
with Godot.Runtime;
with Interfaces;
with System;
with Ada.Unchecked_Deallocation;
with System.Address_To_Access_Conversions;
with Godot.Registry;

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
        Counted => False, Owned => False));
   end Singleton;

   function Create return ResourceLoader'Class is
   begin
      return ResourceLoader'Class (Runtime.Construct_Object ("ResourceLoader", ResourceLoader'Tag, Counted => False));
   end Create;

   Load_Threaded_Request_Bind : Runtime.Method_Cache;

   function Load_Threaded_Request
     (Self            : Godot.ResourceLoader.ResourceLoader;
      Path            : Godot.GString;
      Type_Hint       : Godot.GString := +"";
      Use_Sub_Threads : Boolean := False;
      Cache_Mode      : Godot.ResourceLoader.CacheMode := Godot.ResourceLoader.CACHE_MODE_REUSE)
     return Godot.Global_Scope.Error is
      Use_Sub_Threads_Argument : aliased constant Interfaces.Unsigned_8 := Boolean'Pos (Use_Sub_Threads);
      Cache_Mode_Argument : aliased constant Interfaces.Integer_64 :=
        Godot.ResourceLoader.CacheMode'Enum_Rep (Cache_Mode);
      Result : aliased Interfaces.Integer_64 := 0;
   begin
      Runtime.Call (Load_Threaded_Request_Bind, "ResourceLoader", "load_threaded_request", 3614384323,
         Godot.Handle (Self), [Path.Value.Native'Address, Type_Hint.Value.Native'Address,
         Use_Sub_Threads_Argument'Address, Cache_Mode_Argument'Address], Result'Address);
      return Godot.Global_Scope.Error'Enum_Val (Result);
   end Load_Threaded_Request;

   Load_Threaded_Get_Status_Bind : Runtime.Method_Cache;

   function Load_Threaded_Get_Status
     (Self     : Godot.ResourceLoader.ResourceLoader;
      Path     : Godot.GString;
      Progress : Godot.GArray := Godot.Empty) return Godot.ResourceLoader.ThreadLoadStatus is
      Result : aliased Interfaces.Integer_64 := 0;
   begin
      Runtime.Call (Load_Threaded_Get_Status_Bind, "ResourceLoader", "load_threaded_get_status", 4137685479,
         Godot.Handle (Self), [Path.Value.Native'Address, Progress.Value.Native'Address], Result'Address);
      return Godot.ResourceLoader.ThreadLoadStatus'Enum_Val (Result);
   end Load_Threaded_Get_Status;

   Load_Threaded_Get_Bind : Runtime.Method_Cache;

   function Load_Threaded_Get
     (Self : Godot.ResourceLoader.ResourceLoader;
      Path : Godot.GString) return Godot.Resource.Resource'Class is
      Result : aliased System.Address := System.Null_Address;
   begin
      Runtime.Call (Load_Threaded_Get_Bind, "ResourceLoader", "load_threaded_get", 1748875256, Godot.Handle (Self),
         [Path.Value.Native'Address], Result'Address);
      return Godot.Resource.Resource'Class (Runtime.Wrap (Result, Godot.Resource.Resource'Tag, Counted => True,
         Owned => True));
   end Load_Threaded_Get;

   Load_Bind : Runtime.Method_Cache;

   function Load
     (Self       : Godot.ResourceLoader.ResourceLoader;
      Path       : Godot.GString;
      Type_Hint  : Godot.GString := +"";
      Cache_Mode : Godot.ResourceLoader.CacheMode := Godot.ResourceLoader.CACHE_MODE_REUSE)
     return Godot.Resource.Resource'Class is
      Cache_Mode_Argument : aliased constant Interfaces.Integer_64 :=
        Godot.ResourceLoader.CacheMode'Enum_Rep (Cache_Mode);
      Result : aliased System.Address := System.Null_Address;
   begin
      Runtime.Call (Load_Bind, "ResourceLoader", "load", 3358495409, Godot.Handle (Self), [Path.Value.Native'Address,
         Type_Hint.Value.Native'Address, Cache_Mode_Argument'Address], Result'Address);
      return Godot.Resource.Resource'Class (Runtime.Wrap (Result, Godot.Resource.Resource'Tag, Counted => True,
         Owned => True));
   end Load;

   Get_Recognized_Extensions_For_Type_Bind : Runtime.Method_Cache;

   function Get_Recognized_Extensions_For_Type
     (Self       : Godot.ResourceLoader.ResourceLoader;
      Type_Value : Godot.GString) return Godot.PackedStringArray is
      Result : aliased Godot.PackedStringArray;
   begin
      Runtime.Call (Get_Recognized_Extensions_For_Type_Bind, "ResourceLoader", "get_recognized_extensions_for_type",
         3538744774, Godot.Handle (Self), [Type_Value.Value.Native'Address], Result.Value.Native'Address);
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
         Godot.Handle (Self), [Format_Loader_Argument'Address, At_Front_Argument'Address], System.Null_Address);
   end Add_Resource_Format_Loader;

   Remove_Resource_Format_Loader_Bind : Runtime.Method_Cache;

   procedure Remove_Resource_Format_Loader
     (Self          : Godot.ResourceLoader.ResourceLoader;
      Format_Loader : Godot.ResourceFormatLoader.ResourceFormatLoader'Class) is
      Format_Loader_Argument : aliased constant System.Address := Godot.Handle (Format_Loader);
   begin
      Runtime.Call (Remove_Resource_Format_Loader_Bind, "ResourceLoader", "remove_resource_format_loader", 405397102,
         Godot.Handle (Self), [Format_Loader_Argument'Address], System.Null_Address);
   end Remove_Resource_Format_Loader;

   Set_Abort_On_Missing_Resources_Bind : Runtime.Method_Cache;

   procedure Set_Abort_On_Missing_Resources (Self : Godot.ResourceLoader.ResourceLoader; Abort_Value : Boolean) is
      Abort_Value_Argument : aliased constant Interfaces.Unsigned_8 := Boolean'Pos (Abort_Value);
   begin
      Runtime.Call (Set_Abort_On_Missing_Resources_Bind, "ResourceLoader", "set_abort_on_missing_resources",
         2586408642, Godot.Handle (Self), [Abort_Value_Argument'Address], System.Null_Address);
   end Set_Abort_On_Missing_Resources;

   Get_Dependencies_Bind : Runtime.Method_Cache;

   function Get_Dependencies
     (Self : Godot.ResourceLoader.ResourceLoader;
      Path : Godot.GString) return Godot.PackedStringArray is
      Result : aliased Godot.PackedStringArray;
   begin
      Runtime.Call (Get_Dependencies_Bind, "ResourceLoader", "get_dependencies", 3538744774, Godot.Handle (Self),
         [Path.Value.Native'Address], Result.Value.Native'Address);
      return Result;
   end Get_Dependencies;

   Has_Cached_Bind : Runtime.Method_Cache;

   function Has_Cached (Self : Godot.ResourceLoader.ResourceLoader; Path : Godot.GString) return Boolean is
      Result : aliased Interfaces.Unsigned_8 := 0;
   begin
      Runtime.Call (Has_Cached_Bind, "ResourceLoader", "has_cached", 2323990056, Godot.Handle (Self),
         [Path.Value.Native'Address], Result'Address);
      return Result /= 0;
   end Has_Cached;

   Get_Cached_Ref_Bind : Runtime.Method_Cache;

   function Get_Cached_Ref
     (Self : Godot.ResourceLoader.ResourceLoader;
      Path : Godot.GString) return Godot.Resource.Resource'Class is
      Result : aliased System.Address := System.Null_Address;
   begin
      Runtime.Call (Get_Cached_Ref_Bind, "ResourceLoader", "get_cached_ref", 1748875256, Godot.Handle (Self),
         [Path.Value.Native'Address], Result'Address);
      return Godot.Resource.Resource'Class (Runtime.Wrap (Result, Godot.Resource.Resource'Tag, Counted => True,
         Owned => True));
   end Get_Cached_Ref;

   Exists_Bind : Runtime.Method_Cache;

   function Exists
     (Self      : Godot.ResourceLoader.ResourceLoader;
      Path      : Godot.GString;
      Type_Hint : Godot.GString := +"") return Boolean is
      Result : aliased Interfaces.Unsigned_8 := 0;
   begin
      Runtime.Call (Exists_Bind, "ResourceLoader", "exists", 4185558881, Godot.Handle (Self),
         [Path.Value.Native'Address, Type_Hint.Value.Native'Address], Result'Address);
      return Result /= 0;
   end Exists;

   Get_Resource_Uid_Bind : Runtime.Method_Cache;

   function Get_Resource_Uid
     (Self : Godot.ResourceLoader.ResourceLoader;
      Path : Godot.GString) return Long_Long_Integer is
      Result : aliased Interfaces.Integer_64 := 0;
   begin
      Runtime.Call (Get_Resource_Uid_Bind, "ResourceLoader", "get_resource_uid", 1597066294, Godot.Handle (Self),
         [Path.Value.Native'Address], Result'Address);
      return Long_Long_Integer (Result);
   end Get_Resource_Uid;

   Get_Resource_Type_Bind : Runtime.Method_Cache;

   function Get_Resource_Type (Self : Godot.ResourceLoader.ResourceLoader; Path : Godot.GString) return Godot.GString is
      Result : aliased Godot.GString;
   begin
      Runtime.Call (Get_Resource_Type_Bind, "ResourceLoader", "get_resource_type", 1703090593, Godot.Handle (Self),
         [Path.Value.Native'Address], Result.Value.Native'Address);
      return Result;
   end Get_Resource_Type;

   List_Directory_Bind : Runtime.Method_Cache;

   function List_Directory
     (Self           : Godot.ResourceLoader.ResourceLoader;
      Directory_Path : Godot.GString) return Godot.PackedStringArray is
      Result : aliased Godot.PackedStringArray;
   begin
      Runtime.Call (List_Directory_Bind, "ResourceLoader", "list_directory", 3538744774, Godot.Handle (Self),
         [Directory_Path.Value.Native'Address], Result.Value.Native'Address);
      return Result;
   end List_Directory;

   package body Extension is

      package Conversions is new System.Address_To_Access_Conversions (Extended);
      procedure Deallocate is new Ada.Unchecked_Deallocation (Extended, Conversions.Object_Pointer);

      Class : Registry.Class_Access;

      function New_Instance (Object : System.Address) return System.Address is
         Instance : constant Conversions.Object_Pointer := new Extended;
      begin
         Godot.Wrapper (Instance.all).Handle := Object;
         return Conversions.To_Address (Instance);
      end New_Instance;

      procedure Free_Instance (Instance : System.Address) is
         Pointer : Conversions.Object_Pointer := Conversions.To_Pointer (Instance);
      begin
         Godot.Wrapper (Pointer.all).Handle := System.Null_Address;
         Deallocate (Pointer);
      end Free_Instance;


      procedure Register is
      begin
         Class := Registry.New_Class (Name, "ResourceLoader", New_Instance'Unrestricted_Access,
           Free_Instance'Unrestricted_Access, Runs_In_Editor);
         Registry.Register (Class);
      end Register;

      function Get (Item : Godot.Wrapper'Class) return access Extended is
        (Conversions.To_Pointer (Registry.Instance_Of (Godot.Handle (Item), Class)));

   end Extension;

   procedure Register is
   begin
      Runtime.Register_Class ("ResourceLoader", Godot.ResourceLoader.ResourceLoader'Tag, Make'Access);
   end Register;

begin
   Register;
end Godot.ResourceLoader;
