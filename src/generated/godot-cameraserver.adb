--  GENERATED from extension_api.json by tools/generate.py. DO NOT EDIT.
--  Regenerate with: make generate

with Godot.Callables;
with Godot.CameraFeed;
with Godot.Runtime;
with Interfaces;
with System;
with Ada.Unchecked_Deallocation;
with System.Address_To_Access_Conversions;
with Godot.Registry;

package body Godot.CameraServer is

   pragma Warnings (Off, "use clause for type*");
   use type Interfaces.Integer_64;
   use type Interfaces.Unsigned_8;
   pragma Warnings (On, "use clause for type*");

   function Make (Handle : System.Address; Counted : Boolean) return Godot.Wrapper'Class is
   begin
      return Result : Godot.CameraServer.CameraServer do
         Godot.Wrapper (Result).Handle := Handle;
         Godot.Wrapper (Result).Counted := Counted;
      end return;
   end Make;

   Singleton_Object : Runtime.Singleton_Cache;

   function Singleton return CameraServer is
   begin
      return CameraServer (Runtime.Wrap (Runtime.Singleton (Singleton_Object, "CameraServer"), CameraServer'Tag,
        Owned => False));
   end Singleton;

   function Create return CameraServer'Class is
   begin
      return CameraServer'Class (Runtime.Construct_Object ("CameraServer", CameraServer'Tag));
   end Create;

   Set_Monitoring_Feeds_Bind : Runtime.Method_Cache;

   procedure Set_Monitoring_Feeds (Self : Godot.CameraServer.CameraServer; Is_Monitoring_Feeds : Boolean) is
      Is_Monitoring_Feeds_Argument : aliased constant Interfaces.Unsigned_8 := Boolean'Pos (Is_Monitoring_Feeds);
   begin
      Runtime.Call (Set_Monitoring_Feeds_Bind, "CameraServer", "set_monitoring_feeds", 2586408642,
         Runtime.Not_Null (Godot.Handle (Self)), [Is_Monitoring_Feeds_Argument'Address], System.Null_Address);
   end Set_Monitoring_Feeds;

   Is_Monitoring_Feeds_Bind : Runtime.Method_Cache;

   function Is_Monitoring_Feeds (Self : Godot.CameraServer.CameraServer) return Boolean is
      Result : aliased Interfaces.Unsigned_8 := 0;
   begin
      Runtime.Call (Is_Monitoring_Feeds_Bind, "CameraServer", "is_monitoring_feeds", 36873697,
         Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, Result'Address);
      return Result /= 0;
   end Is_Monitoring_Feeds;

   Get_Feed_Bind : Runtime.Method_Cache;

   function Get_Feed
     (Self  : Godot.CameraServer.CameraServer;
      Index : Integer) return Godot.CameraFeed.CameraFeed'Class is
      Index_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Index);
      Result : aliased System.Address := System.Null_Address;
   begin
      Runtime.Call (Get_Feed_Bind, "CameraServer", "get_feed", 361927068, Runtime.Not_Null (Godot.Handle (Self)),
         [Index_Argument'Address], Result'Address);
      return Godot.CameraFeed.CameraFeed'Class (Runtime.Wrap (Result, Godot.CameraFeed.CameraFeed'Tag, Owned => True));
   end Get_Feed;

   Get_Feed_Count_Bind : Runtime.Method_Cache;

   function Get_Feed_Count (Self : Godot.CameraServer.CameraServer) return Integer is
      Result : aliased Interfaces.Integer_64 := 0;
   begin
      Runtime.Call (Get_Feed_Count_Bind, "CameraServer", "get_feed_count", 2455072627,
         Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, Result'Address);
      return Integer (Result);
   end Get_Feed_Count;

   Feeds_Bind : Runtime.Method_Cache;

   function Feeds (Self : Godot.CameraServer.CameraServer) return Godot.GArray is
      Result : aliased Godot.GArray;
   begin
      Runtime.Call (Feeds_Bind, "CameraServer", "feeds", 2915620761, Runtime.Not_Null (Godot.Handle (Self)),
         Runtime.NO_ARGUMENTS, Result.Value.Native'Address);
      return Result;
   end Feeds;

   Add_Feed_Bind : Runtime.Method_Cache;

   procedure Add_Feed (Self : Godot.CameraServer.CameraServer; Feed : Godot.CameraFeed.CameraFeed'Class) is
      Feed_Argument : aliased constant System.Address := Godot.Handle (Feed);
   begin
      Runtime.Call (Add_Feed_Bind, "CameraServer", "add_feed", 3204782488, Runtime.Not_Null (Godot.Handle (Self)),
         [Feed_Argument'Address], System.Null_Address);
   end Add_Feed;

   Remove_Feed_Bind : Runtime.Method_Cache;

   procedure Remove_Feed (Self : Godot.CameraServer.CameraServer; Feed : Godot.CameraFeed.CameraFeed'Class) is
      Feed_Argument : aliased constant System.Address := Godot.Handle (Feed);
   begin
      Runtime.Call (Remove_Feed_Bind, "CameraServer", "remove_feed", 3204782488,
         Runtime.Not_Null (Godot.Handle (Self)), [Feed_Argument'Address], System.Null_Address);
   end Remove_Feed;

   procedure Set_Monitoring_Feeds (Is_Monitoring_Feeds : Boolean) is
   begin
      Set_Monitoring_Feeds (Singleton, Is_Monitoring_Feeds => Is_Monitoring_Feeds);
   end Set_Monitoring_Feeds;

   function Is_Monitoring_Feeds return Boolean is
   begin
      return Is_Monitoring_Feeds (Singleton);
   end Is_Monitoring_Feeds;

   function Get_Feed (Index : Integer) return Godot.CameraFeed.CameraFeed'Class is
   begin
      return Get_Feed (Singleton, Index => Index);
   end Get_Feed;

   function Get_Feed_Count return Integer is
   begin
      return Get_Feed_Count (Singleton);
   end Get_Feed_Count;

   function Feeds return Godot.GArray is
   begin
      return Feeds (Singleton);
   end Feeds;

   procedure Add_Feed (Feed : Godot.CameraFeed.CameraFeed'Class) is
   begin
      Add_Feed (Singleton, Feed => Feed);
   end Add_Feed;

   procedure Remove_Feed (Feed : Godot.CameraFeed.CameraFeed'Class) is
   begin
      Remove_Feed (Singleton, Feed => Feed);
   end Remove_Feed;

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
         Class := Registry.New_Class (Name, "CameraServer", New_Instance'Unrestricted_Access,
           Free_Instance'Unrestricted_Access, Runs_In_Editor);
         if Notification /= null then
            Registry.Set_Notification (Class, Notify'Unrestricted_Access);
         end if;
         Registry.Register (Class);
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
         Arguments   : Godot.Signals.Argument_List := Godot.Signals.NO_ARGUMENTS) is
      begin
         Registry.Add_Method
           (Class, Method_Name, new Procedure_Binding'(Call => Call), Arguments, Returns => False,
            Result => Godot.TYPE_NIL);
      end Add_Method;

      procedure Add_Method
        (Method_Name : Standard.String;
         Call        : not null Function_Method;
         Arguments   : Godot.Signals.Argument_List := Godot.Signals.NO_ARGUMENTS;
         Result      : Godot.Variant_Type := Godot.TYPE_NIL) is
      begin
         Registry.Add_Method
           (Class, Method_Name, new Function_Binding'(Call => Call), Arguments, Returns => True, Result => Result);
      end Add_Method;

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

   end Extension;

   procedure Register is
   begin
      Runtime.Register_Class ("CameraServer", Godot.CameraServer.CameraServer'Tag, Make'Access, Counted => False);
   end Register;

begin
   Register;
end Godot.CameraServer;
