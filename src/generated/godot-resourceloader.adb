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

      package Conversions is new System.Address_To_Access_Conversions (Extended);
      procedure Deallocate is new Ada.Unchecked_Deallocation (Extended, Conversions.Object_Pointer);

      Class : Registry.Class_Access;

      --  The typed generics' registrations, run by Register; or at once, for one instantiated after it.
      type Registration is access procedure;
      type Queued;
      type Queued_Access is access Queued;
      type Queued is record
         Run  : Registration;
         Next : Queued_Access;
      end record;
      First_Queued, Last_Queued : Queued_Access;

      procedure Enqueue (Run : Registration) is
         Item : constant Queued_Access := new Queued'(Run => Run, Next => null);
      begin
         if Last_Queued = null then
            First_Queued := Item;
         else
            Last_Queued.Next := Item;
         end if;
         Last_Queued := Item;
         if Registry."/=" (Class, null) then
            Run.all;
         end if;
      end Enqueue;

      procedure Run_Queued is
         Item : Queued_Access := First_Queued;
      begin
         while Item /= null loop
            Item.Run.all;
            Item := Item.Next;
         end loop;
      end Run_Queued;

      function New_Instance (Object : System.Address) return System.Address is
         Instance : constant Conversions.Object_Pointer := new Extended;
      begin
         Godot.Wrapper (Instance.all).Handle := Object;
         return Conversions.To_Address (Instance);
      end New_Instance;

      pragma Warnings (Off, "*is not modified, could be declared constant");
      Notification_Callback : access procedure (Self : in out Extended; What : Integer) := Notification;
      pragma Warnings (On, "*is not modified, could be declared constant");

      procedure Notify (Instance : System.Address; What : Integer) is
      begin
         Notification_Callback (Conversions.To_Pointer (Instance).all, What);
      end Notify;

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
         if Notification /= null then
            Registry.Set_Notification (Class, Notify'Unrestricted_Access);
         end if;
         Registry.Register (Class);
         Run_Queued;
      end Register;

      procedure Add_Signal
        (Signal    : Standard.String;
         Arguments : Godot.Signals.Argument_List := Godot.Signals.NO_ARGUMENTS) is
      begin
         Registry.Add_Signal (Class, Signal, Arguments);
      end Add_Signal;

      type Method_Handler is new Godot.Callables.Handler with record
         Object : System.Address;
         Run    : Method;
      end record;

      overriding procedure Call
        (Self : in out Method_Handler; Arguments : Godot.Variant_Array; Result : in out Godot.Variant);

      overriding procedure Call
        (Self : in out Method_Handler; Arguments : Godot.Variant_Array; Result : in out Godot.Variant)
      is
         pragma Unreferenced (Result);
         Instance : constant System.Address := Registry.Instance_Of (Self.Object, Class);
      begin
         if System."=" (Instance, System.Null_Address) then
            raise Godot.Godot_Error with Name & ": the object of this Callable is gone";
         end if;
         Self.Run (Conversions.To_Pointer (Instance).all, Arguments);
      end Call;

      type Procedure_Binding is new Registry.Method_Binding with record
         Call : Method;
      end record;

      overriding procedure Invoke
        (Self      : Procedure_Binding;
         Instance  : System.Address;
         Arguments : Godot.Variant_Array;
         Result    : in out Godot.Variant);

      overriding procedure Invoke
        (Self      : Procedure_Binding;
         Instance  : System.Address;
         Arguments : Godot.Variant_Array;
         Result    : in out Godot.Variant)
      is
         pragma Unreferenced (Result);
      begin
         Self.Call (Conversions.To_Pointer (Instance).all, Arguments);
      end Invoke;

      type Function_Binding is new Registry.Method_Binding with record
         Call : Function_Method;
      end record;

      overriding procedure Invoke
        (Self      : Function_Binding;
         Instance  : System.Address;
         Arguments : Godot.Variant_Array;
         Result    : in out Godot.Variant);

      overriding procedure Invoke
        (Self      : Function_Binding;
         Instance  : System.Address;
         Arguments : Godot.Variant_Array;
         Result    : in out Godot.Variant) is
      begin
         Self.Call (Conversions.To_Pointer (Instance).all, Arguments, Result);
      end Invoke;

      type Getter_Binding is new Registry.Method_Binding with record
         Get : Getter;
      end record;

      overriding procedure Invoke
        (Self      : Getter_Binding;
         Instance  : System.Address;
         Arguments : Godot.Variant_Array;
         Result    : in out Godot.Variant);

      overriding procedure Invoke
        (Self      : Getter_Binding;
         Instance  : System.Address;
         Arguments : Godot.Variant_Array;
         Result    : in out Godot.Variant)
      is
         pragma Unreferenced (Arguments);
      begin
         Result := Self.Get (Conversions.To_Pointer (Instance).all);
      end Invoke;

      type Setter_Binding is new Registry.Method_Binding with record
         Set : Setter;
      end record;

      overriding procedure Invoke
        (Self      : Setter_Binding;
         Instance  : System.Address;
         Arguments : Godot.Variant_Array;
         Result    : in out Godot.Variant);

      overriding procedure Invoke
        (Self      : Setter_Binding;
         Instance  : System.Address;
         Arguments : Godot.Variant_Array;
         Result    : in out Godot.Variant)
      is
         pragma Unreferenced (Result);
      begin
         Self.Set (Conversions.To_Pointer (Instance).all, Arguments (Arguments'First));
      end Invoke;

      procedure Add_Method
        (Method_Name : Standard.String;
         Call        : not null Method;
         Arguments   : Godot.Signals.Argument_List := Godot.Signals.NO_ARGUMENTS;
         Defaults    : Godot.Variant_Array := Godot.NO_VARIANTS) is
      begin
         Registry.Add_Method
           (Class, Method_Name, new Procedure_Binding'(Call => Call), Arguments, Returns => False,
            Result => Godot.TYPE_NIL, Defaults => Defaults);
      end Add_Method;

      procedure Add_Method
        (Method_Name : Standard.String;
         Call        : not null Function_Method;
         Arguments   : Godot.Signals.Argument_List := Godot.Signals.NO_ARGUMENTS;
         Result      : Godot.Variant_Type := Godot.TYPE_NIL;
         Defaults    : Godot.Variant_Array := Godot.NO_VARIANTS) is
      begin
         Registry.Add_Method
           (Class, Method_Name, new Function_Binding'(Call => Call), Arguments, Returns => True,
            Result => Result, Defaults => Defaults);
      end Add_Method;

      procedure Add_Static_Method
        (Method_Name : Standard.String;
         Call        : not null Godot.Callables.Procedure_Access;
         Arguments   : Godot.Signals.Argument_List := Godot.Signals.NO_ARGUMENTS;
         Defaults    : Godot.Variant_Array := Godot.NO_VARIANTS) is
      begin
         Registry.Add_Static_Method (Class, Method_Name, Call, Arguments, Defaults);
      end Add_Static_Method;

      procedure Add_Static_Method
        (Method_Name : Standard.String;
         Call        : not null Godot.Callables.Function_Access;
         Arguments   : Godot.Signals.Argument_List := Godot.Signals.NO_ARGUMENTS;
         Result      : Godot.Variant_Type := Godot.TYPE_NIL;
         Defaults    : Godot.Variant_Array := Godot.NO_VARIANTS) is
      begin
         Registry.Add_Static_Method (Class, Method_Name, Call, Arguments, Result, Defaults);
      end Add_Static_Method;

      procedure Add_Property
        (Property    : Standard.String;
         Kind        : Godot.Variant_Type;
         Get         : not null Getter;
         Set         : Setter := null;
         Hint        : Godot.Global_Scope.PropertyHint := Godot.Global_Scope.PROPERTY_HINT_NONE;
         Hint_String : Standard.String := "";
         Usage       : Godot.Global_Scope.PropertyUsageFlags := Godot.Global_Scope.PROPERTY_USAGE_DEFAULT) is
      begin
         Registry.Add_Method
           (Class, "get_" & Property, new Getter_Binding'(Get => Get), Godot.Signals.NO_ARGUMENTS,
            Returns => True, Result => Kind);
         if Set /= null then
            Registry.Add_Method
              (Class, "set_" & Property, new Setter_Binding'(Set => Set), [("value", Kind)],
               Returns => False, Result => Godot.TYPE_NIL);
         end if;
         Registry.Add_Property
           (Class, Property, Kind, Interfaces.Unsigned_32 (Godot.Global_Scope.PropertyHint'Enum_Rep (Hint)),
            Hint_String, Interfaces.Unsigned_32 (Usage), (if Set = null then "" else "set_" & Property),
            "get_" & Property);
      end Add_Property;

      function To_Callable (Self : Extended; Call : not null Method) return Godot.Callable is
        (Godot.Callables.To_Callable
           (Method_Handler'(Object => Godot.Handle (Self), Run => Call), Target => Self));

      function Get (Item : Godot.Wrapper'Class) return access Extended is
        (Conversions.To_Pointer (Registry.Instance_Of (Godot.Handle (Item), Class)));

      package body Property is

         type Pointer_1 is access all Value;

         function Get_Thunk (Self : Extended) return Godot.Variant is (To_Variant (Get (Self)));

         procedure Set_Thunk (Self : in out Extended; Item : Godot.Variant) is
         begin
            Set (Self, From_Variant (Item));
         end Set_Thunk;

         procedure Add_To_Class is
         begin
            Add_Property
              (Property_Name, Kind_Of (Pointer_1'(null)), Get_Thunk'Unrestricted_Access,
               Set_Thunk'Unrestricted_Access, Hint, Hint_String, Usage);
         end Add_To_Class;

      begin
         Enqueue (Add_To_Class'Unrestricted_Access);
      end Property;

      package body Read_Only_Property is

         type Pointer_1 is access all Value;

         function Get_Thunk (Self : Extended) return Godot.Variant is (To_Variant (Get (Self)));

         procedure Add_To_Class is
         begin
            Add_Property
              (Property_Name, Kind_Of (Pointer_1'(null)), Get_Thunk'Unrestricted_Access,
               null, Hint, Hint_String, Usage);
         end Add_To_Class;

      begin
         Enqueue (Add_To_Class'Unrestricted_Access);
      end Read_Only_Property;

      package body Function_0 is

         type Pointer_0 is access all Result_Type;

         procedure Thunk
           (Self : in out Extended; Arguments : Godot.Variant_Array; Value : in out Godot.Variant) is
            pragma Unreferenced (Arguments);
         begin
            Value := To_Variant (Result_Type'(Call (Self)));
         end Thunk;

         procedure Add_To_Class is
         begin
            Add_Method (Method_Name, Thunk'Unrestricted_Access, Godot.Signals.NO_ARGUMENTS,
              Result => Kind_Of (Pointer_0'(null)));
         end Add_To_Class;

      begin
         Enqueue (Add_To_Class'Unrestricted_Access);
      end Function_0;

      package body Function_1 is

         type Pointer_1 is access all Argument_1;
         type Pointer_0 is access all Result_Type;

         procedure Thunk
           (Self : in out Extended; Arguments : Godot.Variant_Array; Value : in out Godot.Variant) is
         begin
            Value := To_Variant (Result_Type'(Call (Self, From_Variant (Arguments (Arguments'First + 0)))));
         end Thunk;

         procedure Add_To_Class is
         begin
            Add_Method (Method_Name, Thunk'Unrestricted_Access, [(+Name_1, Kind_Of (Pointer_1'(null)))],
              Result => Kind_Of (Pointer_0'(null)));
         end Add_To_Class;

      begin
         Enqueue (Add_To_Class'Unrestricted_Access);
      end Function_1;

      package body Function_2 is

         type Pointer_1 is access all Argument_1;
         type Pointer_2 is access all Argument_2;
         type Pointer_0 is access all Result_Type;

         procedure Thunk
           (Self : in out Extended; Arguments : Godot.Variant_Array; Value : in out Godot.Variant) is
         begin
            Value := To_Variant (Result_Type'(Call (Self, From_Variant (Arguments (Arguments'First + 0)),
              From_Variant (Arguments (Arguments'First + 1)))));
         end Thunk;

         procedure Add_To_Class is
         begin
            Add_Method (Method_Name, Thunk'Unrestricted_Access, [(+Name_1, Kind_Of (Pointer_1'(null))), (+Name_2,
              Kind_Of (Pointer_2'(null)))], Result => Kind_Of (Pointer_0'(null)));
         end Add_To_Class;

      begin
         Enqueue (Add_To_Class'Unrestricted_Access);
      end Function_2;

      package body Function_3 is

         type Pointer_1 is access all Argument_1;
         type Pointer_2 is access all Argument_2;
         type Pointer_3 is access all Argument_3;
         type Pointer_0 is access all Result_Type;

         procedure Thunk
           (Self : in out Extended; Arguments : Godot.Variant_Array; Value : in out Godot.Variant) is
         begin
            Value := To_Variant (Result_Type'(Call (Self, From_Variant (Arguments (Arguments'First + 0)),
              From_Variant (Arguments (Arguments'First + 1)), From_Variant (Arguments (Arguments'First + 2)))));
         end Thunk;

         procedure Add_To_Class is
         begin
            Add_Method (Method_Name, Thunk'Unrestricted_Access, [(+Name_1, Kind_Of (Pointer_1'(null))), (+Name_2,
              Kind_Of (Pointer_2'(null))), (+Name_3, Kind_Of (Pointer_3'(null)))],
              Result => Kind_Of (Pointer_0'(null)));
         end Add_To_Class;

      begin
         Enqueue (Add_To_Class'Unrestricted_Access);
      end Function_3;

      package body Function_4 is

         type Pointer_1 is access all Argument_1;
         type Pointer_2 is access all Argument_2;
         type Pointer_3 is access all Argument_3;
         type Pointer_4 is access all Argument_4;
         type Pointer_0 is access all Result_Type;

         procedure Thunk
           (Self : in out Extended; Arguments : Godot.Variant_Array; Value : in out Godot.Variant) is
         begin
            Value := To_Variant (Result_Type'(Call (Self, From_Variant (Arguments (Arguments'First + 0)),
              From_Variant (Arguments (Arguments'First + 1)), From_Variant (Arguments (Arguments'First + 2)),
              From_Variant (Arguments (Arguments'First + 3)))));
         end Thunk;

         procedure Add_To_Class is
         begin
            Add_Method (Method_Name, Thunk'Unrestricted_Access, [(+Name_1, Kind_Of (Pointer_1'(null))), (+Name_2,
              Kind_Of (Pointer_2'(null))), (+Name_3, Kind_Of (Pointer_3'(null))), (+Name_4,
              Kind_Of (Pointer_4'(null)))], Result => Kind_Of (Pointer_0'(null)));
         end Add_To_Class;

      begin
         Enqueue (Add_To_Class'Unrestricted_Access);
      end Function_4;

      package body Procedure_0 is

         procedure Thunk (Self : in out Extended; Arguments : Godot.Variant_Array) is
            pragma Unreferenced (Arguments);
         begin
            Call (Self);
         end Thunk;

         procedure Add_To_Class is
         begin
            Add_Method (Method_Name, Thunk'Unrestricted_Access, Godot.Signals.NO_ARGUMENTS);
         end Add_To_Class;

      begin
         Enqueue (Add_To_Class'Unrestricted_Access);
      end Procedure_0;

      package body Procedure_1 is

         type Pointer_1 is access all Argument_1;

         procedure Thunk (Self : in out Extended; Arguments : Godot.Variant_Array) is
         begin
            Call (Self, From_Variant (Arguments (Arguments'First + 0)));
         end Thunk;

         procedure Add_To_Class is
         begin
            Add_Method (Method_Name, Thunk'Unrestricted_Access, [(+Name_1, Kind_Of (Pointer_1'(null)))]);
         end Add_To_Class;

      begin
         Enqueue (Add_To_Class'Unrestricted_Access);
      end Procedure_1;

      package body Procedure_2 is

         type Pointer_1 is access all Argument_1;
         type Pointer_2 is access all Argument_2;

         procedure Thunk (Self : in out Extended; Arguments : Godot.Variant_Array) is
         begin
            Call (Self, From_Variant (Arguments (Arguments'First + 0)), From_Variant (Arguments (Arguments'First + 1)));
         end Thunk;

         procedure Add_To_Class is
         begin
            Add_Method (Method_Name, Thunk'Unrestricted_Access, [(+Name_1, Kind_Of (Pointer_1'(null))), (+Name_2,
              Kind_Of (Pointer_2'(null)))]);
         end Add_To_Class;

      begin
         Enqueue (Add_To_Class'Unrestricted_Access);
      end Procedure_2;

      package body Procedure_3 is

         type Pointer_1 is access all Argument_1;
         type Pointer_2 is access all Argument_2;
         type Pointer_3 is access all Argument_3;

         procedure Thunk (Self : in out Extended; Arguments : Godot.Variant_Array) is
         begin
            Call (Self, From_Variant (Arguments (Arguments'First + 0)), From_Variant (Arguments (Arguments'First + 1)),
              From_Variant (Arguments (Arguments'First + 2)));
         end Thunk;

         procedure Add_To_Class is
         begin
            Add_Method (Method_Name, Thunk'Unrestricted_Access, [(+Name_1, Kind_Of (Pointer_1'(null))), (+Name_2,
              Kind_Of (Pointer_2'(null))), (+Name_3, Kind_Of (Pointer_3'(null)))]);
         end Add_To_Class;

      begin
         Enqueue (Add_To_Class'Unrestricted_Access);
      end Procedure_3;

      package body Procedure_4 is

         type Pointer_1 is access all Argument_1;
         type Pointer_2 is access all Argument_2;
         type Pointer_3 is access all Argument_3;
         type Pointer_4 is access all Argument_4;

         procedure Thunk (Self : in out Extended; Arguments : Godot.Variant_Array) is
         begin
            Call (Self, From_Variant (Arguments (Arguments'First + 0)), From_Variant (Arguments (Arguments'First + 1)),
              From_Variant (Arguments (Arguments'First + 2)), From_Variant (Arguments (Arguments'First + 3)));
         end Thunk;

         procedure Add_To_Class is
         begin
            Add_Method (Method_Name, Thunk'Unrestricted_Access, [(+Name_1, Kind_Of (Pointer_1'(null))), (+Name_2,
              Kind_Of (Pointer_2'(null))), (+Name_3, Kind_Of (Pointer_3'(null))), (+Name_4,
              Kind_Of (Pointer_4'(null)))]);
         end Add_To_Class;

      begin
         Enqueue (Add_To_Class'Unrestricted_Access);
      end Procedure_4;

      package body Signal_0 is

         procedure Emit (Self : Extended) is
         begin
            Self.Emit_Signal (Godot.StringName'(Godot."+" (Signal_Name)));
         end Emit;

         procedure Add_To_Class is
         begin
            Add_Signal (Signal_Name, Godot.Signals.NO_ARGUMENTS);
         end Add_To_Class;

      begin
         Enqueue (Add_To_Class'Unrestricted_Access);
      end Signal_0;

      package body Signal_1 is

         type Pointer_1 is access all Argument_1;

         procedure Emit (Self : Extended; Item_1 : Argument_1) is
         begin
            Self.Emit_Signal (Godot.StringName'(Godot."+" (Signal_Name)), [To_Variant (Item_1)]);
         end Emit;

         procedure Add_To_Class is
         begin
            Add_Signal (Signal_Name, [(+Name_1, Kind_Of (Pointer_1'(null)))]);
         end Add_To_Class;

      begin
         Enqueue (Add_To_Class'Unrestricted_Access);
      end Signal_1;

      package body Signal_2 is

         type Pointer_1 is access all Argument_1;
         type Pointer_2 is access all Argument_2;

         procedure Emit (Self : Extended; Item_1 : Argument_1; Item_2 : Argument_2) is
         begin
            Self.Emit_Signal (Godot.StringName'(Godot."+" (Signal_Name)), [To_Variant (Item_1), To_Variant (Item_2)]);
         end Emit;

         procedure Add_To_Class is
         begin
            Add_Signal (Signal_Name, [(+Name_1, Kind_Of (Pointer_1'(null))), (+Name_2, Kind_Of (Pointer_2'(null)))]);
         end Add_To_Class;

      begin
         Enqueue (Add_To_Class'Unrestricted_Access);
      end Signal_2;

      package body Signal_3 is

         type Pointer_1 is access all Argument_1;
         type Pointer_2 is access all Argument_2;
         type Pointer_3 is access all Argument_3;

         procedure Emit (Self : Extended; Item_1 : Argument_1; Item_2 : Argument_2; Item_3 : Argument_3) is
         begin
            Self.Emit_Signal (Godot.StringName'(Godot."+" (Signal_Name)), [To_Variant (Item_1), To_Variant (Item_2),
              To_Variant (Item_3)]);
         end Emit;

         procedure Add_To_Class is
         begin
            Add_Signal (Signal_Name, [(+Name_1, Kind_Of (Pointer_1'(null))), (+Name_2, Kind_Of (Pointer_2'(null))),
              (+Name_3, Kind_Of (Pointer_3'(null)))]);
         end Add_To_Class;

      begin
         Enqueue (Add_To_Class'Unrestricted_Access);
      end Signal_3;

      package body Signal_4 is

         type Pointer_1 is access all Argument_1;
         type Pointer_2 is access all Argument_2;
         type Pointer_3 is access all Argument_3;
         type Pointer_4 is access all Argument_4;

         procedure Emit
           (Self : Extended; Item_1 : Argument_1; Item_2 : Argument_2; Item_3 : Argument_3; Item_4 : Argument_4) is
         begin
            Self.Emit_Signal (Godot.StringName'(Godot."+" (Signal_Name)), [To_Variant (Item_1), To_Variant (Item_2),
              To_Variant (Item_3), To_Variant (Item_4)]);
         end Emit;

         procedure Add_To_Class is
         begin
            Add_Signal (Signal_Name, [(+Name_1, Kind_Of (Pointer_1'(null))), (+Name_2, Kind_Of (Pointer_2'(null))),
              (+Name_3, Kind_Of (Pointer_3'(null))), (+Name_4, Kind_Of (Pointer_4'(null)))]);
         end Add_To_Class;

      begin
         Enqueue (Add_To_Class'Unrestricted_Access);
      end Signal_4;

   end Extension;

   procedure Register is
   begin
      Runtime.Register_Class ("ResourceLoader", Godot.ResourceLoader.ResourceLoader'Tag, Make'Access, Counted => False);
   end Register;

begin
   Register;
end Godot.ResourceLoader;
