--  GENERATED from extension_api.json by tools/generate.py. DO NOT EDIT.
--  Regenerate with: make generate

with Godot.Runtime;
with System;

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


      procedure Register is
      begin
         Shared.Start_Class;
         Shared.Finish_Class;
      end Register;

   end Extension;

   procedure Register is
   begin
      Runtime.Register_Class ("Time", Godot.Time.Time'Tag, Make'Access, Counted => False);
   end Register;

begin
   Register;
end Godot.Time;
