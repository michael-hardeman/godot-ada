--  GENERATED from extension_api.json by tools/generate.py. DO NOT EDIT.
--  Regenerate with: make generate

with Godot.Runtime;
with System;
with Ada.Unchecked_Deallocation;
with System.Address_To_Access_Conversions;
with Godot.Registry;

package body Godot.Time is

   pragma Warnings (Off, "use clause for type*");
   use type Interfaces.Integer_64;
   use type Interfaces.Unsigned_8;
   pragma Warnings (On, "use clause for type*");

   function Make (Handle : System.Address; Counted : Boolean) return Godot.Wrapper'Class is
   begin
      return Result : Godot.Time.Time do
         Godot.Wrapper (Result).Handle := Handle;
         Godot.Wrapper (Result).Counted := Counted;
      end return;
   end Make;

   Singleton_Object : Runtime.Singleton_Cache;

   function Singleton return Time is
   begin
      return Time (Runtime.Wrap (Runtime.Singleton (Singleton_Object, "Time"), Time'Tag, Owned => False));
   end Singleton;

   function Create return Time'Class is
   begin
      return Time'Class (Runtime.Construct_Object ("Time", Time'Tag));
   end Create;

   Get_Datetime_Dict_From_Unix_Time_Bind : Runtime.Method_Cache;

   function Get_Datetime_Dict_From_Unix_Time
     (Self          : Godot.Time.Time;
      Unix_Time_Val : Long_Long_Integer) return Godot.Dictionary is
      Unix_Time_Val_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Unix_Time_Val);
      Result : aliased Godot.Dictionary;
   begin
      Runtime.Call (Get_Datetime_Dict_From_Unix_Time_Bind, "Time", "get_datetime_dict_from_unix_time", 3485342025,
         Runtime.Not_Null (Godot.Handle (Self)), [Unix_Time_Val_Argument'Address], Result.Value.Native'Address);
      return Result;
   end Get_Datetime_Dict_From_Unix_Time;

   Get_Date_Dict_From_Unix_Time_Bind : Runtime.Method_Cache;

   function Get_Date_Dict_From_Unix_Time
     (Self          : Godot.Time.Time;
      Unix_Time_Val : Long_Long_Integer) return Godot.Dictionary is
      Unix_Time_Val_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Unix_Time_Val);
      Result : aliased Godot.Dictionary;
   begin
      Runtime.Call (Get_Date_Dict_From_Unix_Time_Bind, "Time", "get_date_dict_from_unix_time", 3485342025,
         Runtime.Not_Null (Godot.Handle (Self)), [Unix_Time_Val_Argument'Address], Result.Value.Native'Address);
      return Result;
   end Get_Date_Dict_From_Unix_Time;

   Get_Time_Dict_From_Unix_Time_Bind : Runtime.Method_Cache;

   function Get_Time_Dict_From_Unix_Time
     (Self          : Godot.Time.Time;
      Unix_Time_Val : Long_Long_Integer) return Godot.Dictionary is
      Unix_Time_Val_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Unix_Time_Val);
      Result : aliased Godot.Dictionary;
   begin
      Runtime.Call (Get_Time_Dict_From_Unix_Time_Bind, "Time", "get_time_dict_from_unix_time", 3485342025,
         Runtime.Not_Null (Godot.Handle (Self)), [Unix_Time_Val_Argument'Address], Result.Value.Native'Address);
      return Result;
   end Get_Time_Dict_From_Unix_Time;

   Get_Datetime_String_From_Unix_Time_Bind : Runtime.Method_Cache;

   function Get_Datetime_String_From_Unix_Time
     (Self          : Godot.Time.Time;
      Unix_Time_Val : Long_Long_Integer;
      Use_Space     : Boolean := False) return Godot.GString is
      Unix_Time_Val_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Unix_Time_Val);
      Use_Space_Argument : aliased constant Interfaces.Unsigned_8 := Boolean'Pos (Use_Space);
      Result : aliased Godot.GString;
   begin
      Runtime.Call (Get_Datetime_String_From_Unix_Time_Bind, "Time", "get_datetime_string_from_unix_time", 2311239925,
         Runtime.Not_Null (Godot.Handle (Self)), [Unix_Time_Val_Argument'Address, Use_Space_Argument'Address],
         Result.Value.Native'Address);
      return Result;
   end Get_Datetime_String_From_Unix_Time;

   Get_Date_String_From_Unix_Time_Bind : Runtime.Method_Cache;

   function Get_Date_String_From_Unix_Time
     (Self          : Godot.Time.Time;
      Unix_Time_Val : Long_Long_Integer) return Godot.GString is
      Unix_Time_Val_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Unix_Time_Val);
      Result : aliased Godot.GString;
   begin
      Runtime.Call (Get_Date_String_From_Unix_Time_Bind, "Time", "get_date_string_from_unix_time", 844755477,
         Runtime.Not_Null (Godot.Handle (Self)), [Unix_Time_Val_Argument'Address], Result.Value.Native'Address);
      return Result;
   end Get_Date_String_From_Unix_Time;

   Get_Time_String_From_Unix_Time_Bind : Runtime.Method_Cache;

   function Get_Time_String_From_Unix_Time
     (Self          : Godot.Time.Time;
      Unix_Time_Val : Long_Long_Integer) return Godot.GString is
      Unix_Time_Val_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Unix_Time_Val);
      Result : aliased Godot.GString;
   begin
      Runtime.Call (Get_Time_String_From_Unix_Time_Bind, "Time", "get_time_string_from_unix_time", 844755477,
         Runtime.Not_Null (Godot.Handle (Self)), [Unix_Time_Val_Argument'Address], Result.Value.Native'Address);
      return Result;
   end Get_Time_String_From_Unix_Time;

   Get_Datetime_Dict_From_Datetime_String_Bind : Runtime.Method_Cache;

   function Get_Datetime_Dict_From_Datetime_String
     (Self     : Godot.Time.Time;
      Datetime : Godot.GString;
      Weekday  : Boolean) return Godot.Dictionary is
      Weekday_Argument : aliased constant Interfaces.Unsigned_8 := Boolean'Pos (Weekday);
      Result : aliased Godot.Dictionary;
   begin
      Runtime.Call (Get_Datetime_Dict_From_Datetime_String_Bind, "Time", "get_datetime_dict_from_datetime_string",
         3253569256, Runtime.Not_Null (Godot.Handle (Self)), [Datetime.Value.Native'Address,
         Weekday_Argument'Address], Result.Value.Native'Address);
      return Result;
   end Get_Datetime_Dict_From_Datetime_String;

   Get_Datetime_String_From_Datetime_Dict_Bind : Runtime.Method_Cache;

   function Get_Datetime_String_From_Datetime_Dict
     (Self      : Godot.Time.Time;
      Datetime  : Godot.Dictionary;
      Use_Space : Boolean) return Godot.GString is
      Use_Space_Argument : aliased constant Interfaces.Unsigned_8 := Boolean'Pos (Use_Space);
      Result : aliased Godot.GString;
   begin
      Runtime.Call (Get_Datetime_String_From_Datetime_Dict_Bind, "Time", "get_datetime_string_from_datetime_dict",
         1898123706, Runtime.Not_Null (Godot.Handle (Self)), [Datetime.Value.Native'Address,
         Use_Space_Argument'Address], Result.Value.Native'Address);
      return Result;
   end Get_Datetime_String_From_Datetime_Dict;

   Get_Unix_Time_From_Datetime_Dict_Bind : Runtime.Method_Cache;

   function Get_Unix_Time_From_Datetime_Dict
     (Self     : Godot.Time.Time;
      Datetime : Godot.Dictionary) return Long_Long_Integer is
      Result : aliased Interfaces.Integer_64 := 0;
   begin
      Runtime.Call (Get_Unix_Time_From_Datetime_Dict_Bind, "Time", "get_unix_time_from_datetime_dict", 3021115443,
         Runtime.Not_Null (Godot.Handle (Self)), [Datetime.Value.Native'Address], Result'Address);
      return Long_Long_Integer (Result);
   end Get_Unix_Time_From_Datetime_Dict;

   Get_Unix_Time_From_Datetime_String_Bind : Runtime.Method_Cache;

   function Get_Unix_Time_From_Datetime_String
     (Self     : Godot.Time.Time;
      Datetime : Godot.GString) return Long_Long_Integer is
      Result : aliased Interfaces.Integer_64 := 0;
   begin
      Runtime.Call (Get_Unix_Time_From_Datetime_String_Bind, "Time", "get_unix_time_from_datetime_string", 1321353865,
         Runtime.Not_Null (Godot.Handle (Self)), [Datetime.Value.Native'Address], Result'Address);
      return Long_Long_Integer (Result);
   end Get_Unix_Time_From_Datetime_String;

   Get_Offset_String_From_Offset_Minutes_Bind : Runtime.Method_Cache;

   function Get_Offset_String_From_Offset_Minutes
     (Self           : Godot.Time.Time;
      Offset_Minutes : Long_Long_Integer) return Godot.GString is
      Offset_Minutes_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Offset_Minutes);
      Result : aliased Godot.GString;
   begin
      Runtime.Call (Get_Offset_String_From_Offset_Minutes_Bind, "Time", "get_offset_string_from_offset_minutes",
         844755477, Runtime.Not_Null (Godot.Handle (Self)), [Offset_Minutes_Argument'Address],
         Result.Value.Native'Address);
      return Result;
   end Get_Offset_String_From_Offset_Minutes;

   Get_Datetime_Dict_From_System_Bind : Runtime.Method_Cache;

   function Get_Datetime_Dict_From_System (Self : Godot.Time.Time; Utc : Boolean := False) return Godot.Dictionary is
      Utc_Argument : aliased constant Interfaces.Unsigned_8 := Boolean'Pos (Utc);
      Result : aliased Godot.Dictionary;
   begin
      Runtime.Call (Get_Datetime_Dict_From_System_Bind, "Time", "get_datetime_dict_from_system", 205769976,
         Runtime.Not_Null (Godot.Handle (Self)), [Utc_Argument'Address], Result.Value.Native'Address);
      return Result;
   end Get_Datetime_Dict_From_System;

   Get_Date_Dict_From_System_Bind : Runtime.Method_Cache;

   function Get_Date_Dict_From_System (Self : Godot.Time.Time; Utc : Boolean := False) return Godot.Dictionary is
      Utc_Argument : aliased constant Interfaces.Unsigned_8 := Boolean'Pos (Utc);
      Result : aliased Godot.Dictionary;
   begin
      Runtime.Call (Get_Date_Dict_From_System_Bind, "Time", "get_date_dict_from_system", 205769976,
         Runtime.Not_Null (Godot.Handle (Self)), [Utc_Argument'Address], Result.Value.Native'Address);
      return Result;
   end Get_Date_Dict_From_System;

   Get_Time_Dict_From_System_Bind : Runtime.Method_Cache;

   function Get_Time_Dict_From_System (Self : Godot.Time.Time; Utc : Boolean := False) return Godot.Dictionary is
      Utc_Argument : aliased constant Interfaces.Unsigned_8 := Boolean'Pos (Utc);
      Result : aliased Godot.Dictionary;
   begin
      Runtime.Call (Get_Time_Dict_From_System_Bind, "Time", "get_time_dict_from_system", 205769976,
         Runtime.Not_Null (Godot.Handle (Self)), [Utc_Argument'Address], Result.Value.Native'Address);
      return Result;
   end Get_Time_Dict_From_System;

   Get_Datetime_String_From_System_Bind : Runtime.Method_Cache;

   function Get_Datetime_String_From_System
     (Self      : Godot.Time.Time;
      Utc       : Boolean := False;
      Use_Space : Boolean := False) return Godot.GString is
      Utc_Argument : aliased constant Interfaces.Unsigned_8 := Boolean'Pos (Utc);
      Use_Space_Argument : aliased constant Interfaces.Unsigned_8 := Boolean'Pos (Use_Space);
      Result : aliased Godot.GString;
   begin
      Runtime.Call (Get_Datetime_String_From_System_Bind, "Time", "get_datetime_string_from_system", 1136425492,
         Runtime.Not_Null (Godot.Handle (Self)), [Utc_Argument'Address, Use_Space_Argument'Address],
         Result.Value.Native'Address);
      return Result;
   end Get_Datetime_String_From_System;

   Get_Date_String_From_System_Bind : Runtime.Method_Cache;

   function Get_Date_String_From_System (Self : Godot.Time.Time; Utc : Boolean := False) return Godot.GString is
      Utc_Argument : aliased constant Interfaces.Unsigned_8 := Boolean'Pos (Utc);
      Result : aliased Godot.GString;
   begin
      Runtime.Call (Get_Date_String_From_System_Bind, "Time", "get_date_string_from_system", 1162154673,
         Runtime.Not_Null (Godot.Handle (Self)), [Utc_Argument'Address], Result.Value.Native'Address);
      return Result;
   end Get_Date_String_From_System;

   Get_Time_String_From_System_Bind : Runtime.Method_Cache;

   function Get_Time_String_From_System (Self : Godot.Time.Time; Utc : Boolean := False) return Godot.GString is
      Utc_Argument : aliased constant Interfaces.Unsigned_8 := Boolean'Pos (Utc);
      Result : aliased Godot.GString;
   begin
      Runtime.Call (Get_Time_String_From_System_Bind, "Time", "get_time_string_from_system", 1162154673,
         Runtime.Not_Null (Godot.Handle (Self)), [Utc_Argument'Address], Result.Value.Native'Address);
      return Result;
   end Get_Time_String_From_System;

   Get_Time_Zone_From_System_Bind : Runtime.Method_Cache;

   function Get_Time_Zone_From_System (Self : Godot.Time.Time) return Godot.Dictionary is
      Result : aliased Godot.Dictionary;
   begin
      Runtime.Call (Get_Time_Zone_From_System_Bind, "Time", "get_time_zone_from_system", 3102165223,
         Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, Result.Value.Native'Address);
      return Result;
   end Get_Time_Zone_From_System;

   Get_Unix_Time_From_System_Bind : Runtime.Method_Cache;

   function Get_Unix_Time_From_System (Self : Godot.Time.Time) return Long_Float is
      Result : aliased Long_Float := 0.0;
   begin
      Runtime.Call (Get_Unix_Time_From_System_Bind, "Time", "get_unix_time_from_system", 1740695150,
         Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, Result'Address);
      return Result;
   end Get_Unix_Time_From_System;

   Get_Ticks_Msec_Bind : Runtime.Method_Cache;

   function Get_Ticks_Msec (Self : Godot.Time.Time) return Interfaces.Unsigned_64 is
      Result : aliased Interfaces.Integer_64 := 0;
   begin
      Runtime.Call (Get_Ticks_Msec_Bind, "Time", "get_ticks_msec", 3905245786, Runtime.Not_Null (Godot.Handle (Self)),
         Runtime.NO_ARGUMENTS, Result'Address);
      return Runtime.To_Unsigned_64 (Result);
   end Get_Ticks_Msec;

   Get_Ticks_Usec_Bind : Runtime.Method_Cache;

   function Get_Ticks_Usec (Self : Godot.Time.Time) return Interfaces.Unsigned_64 is
      Result : aliased Interfaces.Integer_64 := 0;
   begin
      Runtime.Call (Get_Ticks_Usec_Bind, "Time", "get_ticks_usec", 3905245786, Runtime.Not_Null (Godot.Handle (Self)),
         Runtime.NO_ARGUMENTS, Result'Address);
      return Runtime.To_Unsigned_64 (Result);
   end Get_Ticks_Usec;

   function Get_Datetime_Dict_From_Unix_Time (Unix_Time_Val : Long_Long_Integer) return Godot.Dictionary is
   begin
      return Get_Datetime_Dict_From_Unix_Time (Singleton, Unix_Time_Val => Unix_Time_Val);
   end Get_Datetime_Dict_From_Unix_Time;

   function Get_Date_Dict_From_Unix_Time (Unix_Time_Val : Long_Long_Integer) return Godot.Dictionary is
   begin
      return Get_Date_Dict_From_Unix_Time (Singleton, Unix_Time_Val => Unix_Time_Val);
   end Get_Date_Dict_From_Unix_Time;

   function Get_Time_Dict_From_Unix_Time (Unix_Time_Val : Long_Long_Integer) return Godot.Dictionary is
   begin
      return Get_Time_Dict_From_Unix_Time (Singleton, Unix_Time_Val => Unix_Time_Val);
   end Get_Time_Dict_From_Unix_Time;

   function Get_Datetime_String_From_Unix_Time
     (Unix_Time_Val : Long_Long_Integer;
      Use_Space     : Boolean := False) return Godot.GString is
   begin
      return Get_Datetime_String_From_Unix_Time (Singleton, Unix_Time_Val => Unix_Time_Val, Use_Space => Use_Space);
   end Get_Datetime_String_From_Unix_Time;

   function Get_Date_String_From_Unix_Time (Unix_Time_Val : Long_Long_Integer) return Godot.GString is
   begin
      return Get_Date_String_From_Unix_Time (Singleton, Unix_Time_Val => Unix_Time_Val);
   end Get_Date_String_From_Unix_Time;

   function Get_Time_String_From_Unix_Time (Unix_Time_Val : Long_Long_Integer) return Godot.GString is
   begin
      return Get_Time_String_From_Unix_Time (Singleton, Unix_Time_Val => Unix_Time_Val);
   end Get_Time_String_From_Unix_Time;

   function Get_Datetime_Dict_From_Datetime_String
     (Datetime : Godot.GString;
      Weekday  : Boolean) return Godot.Dictionary is
   begin
      return Get_Datetime_Dict_From_Datetime_String (Singleton, Datetime => Datetime, Weekday => Weekday);
   end Get_Datetime_Dict_From_Datetime_String;

   function Get_Datetime_String_From_Datetime_Dict
     (Datetime  : Godot.Dictionary;
      Use_Space : Boolean) return Godot.GString is
   begin
      return Get_Datetime_String_From_Datetime_Dict (Singleton, Datetime => Datetime, Use_Space => Use_Space);
   end Get_Datetime_String_From_Datetime_Dict;

   function Get_Unix_Time_From_Datetime_Dict (Datetime : Godot.Dictionary) return Long_Long_Integer is
   begin
      return Get_Unix_Time_From_Datetime_Dict (Singleton, Datetime => Datetime);
   end Get_Unix_Time_From_Datetime_Dict;

   function Get_Unix_Time_From_Datetime_String (Datetime : Godot.GString) return Long_Long_Integer is
   begin
      return Get_Unix_Time_From_Datetime_String (Singleton, Datetime => Datetime);
   end Get_Unix_Time_From_Datetime_String;

   function Get_Offset_String_From_Offset_Minutes (Offset_Minutes : Long_Long_Integer) return Godot.GString is
   begin
      return Get_Offset_String_From_Offset_Minutes (Singleton, Offset_Minutes => Offset_Minutes);
   end Get_Offset_String_From_Offset_Minutes;

   function Get_Datetime_Dict_From_System (Utc : Boolean := False) return Godot.Dictionary is
   begin
      return Get_Datetime_Dict_From_System (Singleton, Utc => Utc);
   end Get_Datetime_Dict_From_System;

   function Get_Date_Dict_From_System (Utc : Boolean := False) return Godot.Dictionary is
   begin
      return Get_Date_Dict_From_System (Singleton, Utc => Utc);
   end Get_Date_Dict_From_System;

   function Get_Time_Dict_From_System (Utc : Boolean := False) return Godot.Dictionary is
   begin
      return Get_Time_Dict_From_System (Singleton, Utc => Utc);
   end Get_Time_Dict_From_System;

   function Get_Datetime_String_From_System
     (Utc       : Boolean := False;
      Use_Space : Boolean := False) return Godot.GString is
   begin
      return Get_Datetime_String_From_System (Singleton, Utc => Utc, Use_Space => Use_Space);
   end Get_Datetime_String_From_System;

   function Get_Date_String_From_System (Utc : Boolean := False) return Godot.GString is
   begin
      return Get_Date_String_From_System (Singleton, Utc => Utc);
   end Get_Date_String_From_System;

   function Get_Time_String_From_System (Utc : Boolean := False) return Godot.GString is
   begin
      return Get_Time_String_From_System (Singleton, Utc => Utc);
   end Get_Time_String_From_System;

   function Get_Time_Zone_From_System return Godot.Dictionary is
   begin
      return Get_Time_Zone_From_System (Singleton);
   end Get_Time_Zone_From_System;

   function Get_Unix_Time_From_System return Long_Float is
   begin
      return Get_Unix_Time_From_System (Singleton);
   end Get_Unix_Time_From_System;

   function Get_Ticks_Msec return Interfaces.Unsigned_64 is
   begin
      return Get_Ticks_Msec (Singleton);
   end Get_Ticks_Msec;

   function Get_Ticks_Usec return Interfaces.Unsigned_64 is
   begin
      return Get_Ticks_Usec (Singleton);
   end Get_Ticks_Usec;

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
         Class := Registry.New_Class (Name, "Time", New_Instance'Unrestricted_Access,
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
      Runtime.Register_Class ("Time", Godot.Time.Time'Tag, Make'Access, Counted => False);
   end Register;

begin
   Register;
end Godot.Time;
