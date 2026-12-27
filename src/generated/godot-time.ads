--  GENERATED from extension_api.json by tools/generate.py. DO NOT EDIT.
--  Regenerate with: make generate

with Godot.Callables;
with Godot.Classes;
with Godot.Global_Scope;
with Godot.Object;
with Godot.Properties;
with Godot.Signals;
with Interfaces;

package Godot.Time is

   --  A singleton for working with time data.
   --
   --  The Time singleton allows converting time between various formats and also getting time information from
   --  the system.
   --  This class conforms with as many of the ISO 8601 standards as possible. All dates follow the Proleptic
   --  Gregorian calendar. As such, the day before 1582-10-15 is 1582-10-14, not 1582-10-04. The year before 1 AD
   --  (aka 1 BC) is number 0, with the year before that (2 BC) being -1, etc.
   --  Conversion methods assume "the same timezone", and do not handle timezone conversions or DST
   --  automatically. Leap seconds are also not handled, they must be done manually if desired. Suffixes such as
   --  "Z" are not handled, you need to strip them away manually.
   --  When getting time information from the system, the time can either be in the local timezone or UTC
   --  depending on the utc parameter. However, the Get_Unix_Time_From_System method always uses UTC as it
   --  returns the seconds passed since the Unix epoch (https://en.wikipedia.org/wiki/Unix_time).
   --  Important: The _from_system methods use the system clock that the user can manually set. Never use this
   --  method for precise time calculation since its results are subject to automatic adjustments by the user or
   --  the operating system. Always use Get_Ticks_Usec or Get_Ticks_Msec for precise time calculation instead,
   --  since they are guaranteed to be monotonic (i.e. never decrease).
   type Time is new Godot.Object.Object with null record;

   type Month is
      --  The month of January, represented numerically as 01.
     (MONTH_JANUARY,
      --  The month of February, represented numerically as 02.
      MONTH_FEBRUARY,
      --  The month of March, represented numerically as 03.
      MONTH_MARCH,
      --  The month of April, represented numerically as 04.
      MONTH_APRIL,
      --  The month of May, represented numerically as 05.
      MONTH_MAY,
      --  The month of June, represented numerically as 06.
      MONTH_JUNE,
      --  The month of July, represented numerically as 07.
      MONTH_JULY,
      --  The month of August, represented numerically as 08.
      MONTH_AUGUST,
      --  The month of September, represented numerically as 09.
      MONTH_SEPTEMBER,
      --  The month of October, represented numerically as 10.
      MONTH_OCTOBER,
      --  The month of November, represented numerically as 11.
      MONTH_NOVEMBER,
      --  The month of December, represented numerically as 12.
      MONTH_DECEMBER);
   for Month use
     (MONTH_JANUARY => 1,
      MONTH_FEBRUARY => 2,
      MONTH_MARCH => 3,
      MONTH_APRIL => 4,
      MONTH_MAY => 5,
      MONTH_JUNE => 6,
      MONTH_JULY => 7,
      MONTH_AUGUST => 8,
      MONTH_SEPTEMBER => 9,
      MONTH_OCTOBER => 10,
      MONTH_NOVEMBER => 11,
      MONTH_DECEMBER => 12);
   for Month'Size use 64;

   type Weekday is
      --  The day of the week Sunday, represented numerically as 0.
     (WEEKDAY_SUNDAY,
      --  The day of the week Monday, represented numerically as 1.
      WEEKDAY_MONDAY,
      --  The day of the week Tuesday, represented numerically as 2.
      WEEKDAY_TUESDAY,
      --  The day of the week Wednesday, represented numerically as 3.
      WEEKDAY_WEDNESDAY,
      --  The day of the week Thursday, represented numerically as 4.
      WEEKDAY_THURSDAY,
      --  The day of the week Friday, represented numerically as 5.
      WEEKDAY_FRIDAY,
      --  The day of the week Saturday, represented numerically as 6.
      WEEKDAY_SATURDAY);
   for Weekday use
     (WEEKDAY_SUNDAY => 0,
      WEEKDAY_MONDAY => 1,
      WEEKDAY_TUESDAY => 2,
      WEEKDAY_WEDNESDAY => 3,
      WEEKDAY_THURSDAY => 4,
      WEEKDAY_FRIDAY => 5,
      WEEKDAY_SATURDAY => 6);
   for Weekday'Size use 64;

   --  The engine's one instance of this class.
   function Singleton return Time;

   --  A new Time, like Time.new () in GDScript.
   function Create return Time'Class;

   --  Converts the given Unix timestamp to a dictionary of keys: year, month, day, weekday, hour, minute, and
   --  second.
   --  The returned Dictionary's values will be the same as the Get_Datetime_Dict_From_System if the Unix
   --  timestamp is the current time, with the exception of Daylight Savings Time as it cannot be determined from
   --  the epoch.
   function Get_Datetime_Dict_From_Unix_Time
     (Self          : Godot.Time.Time;
      Unix_Time_Val : Long_Long_Integer) return Godot.Dictionary;

   --  Converts the given Unix timestamp to a dictionary of keys: year, month, day, and weekday.
   function Get_Date_Dict_From_Unix_Time
     (Self          : Godot.Time.Time;
      Unix_Time_Val : Long_Long_Integer) return Godot.Dictionary;

   --  Converts the given time to a dictionary of keys: hour, minute, and second.
   function Get_Time_Dict_From_Unix_Time
     (Self          : Godot.Time.Time;
      Unix_Time_Val : Long_Long_Integer) return Godot.Dictionary;

   --  Converts the given Unix timestamp to an ISO 8601 date and time string (YYYY-MM-DDTHH:MM:SS).
   --  If Use_Space is true, the date and time bits are separated by an empty space character instead of the
   --  letter T.
   function Get_Datetime_String_From_Unix_Time
     (Self          : Godot.Time.Time;
      Unix_Time_Val : Long_Long_Integer;
      Use_Space     : Boolean := False) return Godot.GString;

   --  Converts the given Unix timestamp to an ISO 8601 date string (YYYY-MM-DD).
   function Get_Date_String_From_Unix_Time
     (Self          : Godot.Time.Time;
      Unix_Time_Val : Long_Long_Integer) return Godot.GString;

   --  Converts the given Unix timestamp to an ISO 8601 time string (HH:MM:SS).
   function Get_Time_String_From_Unix_Time
     (Self          : Godot.Time.Time;
      Unix_Time_Val : Long_Long_Integer) return Godot.GString;

   --  Converts the given ISO 8601 date and time string (YYYY-MM-DDTHH:MM:SS) to a dictionary of keys: year,
   --  month, day, [code skip-lint]weekday[/code], hour, minute, and second.
   --  If Weekday is false, then the [code skip-lint]weekday[/code] entry is excluded (the calculation is
   --  relatively expensive).
   --  Note: Any decimal fraction in the time string will be ignored silently.
   function Get_Datetime_Dict_From_Datetime_String
     (Self     : Godot.Time.Time;
      Datetime : Godot.GString;
      Weekday  : Boolean) return Godot.Dictionary;

   --  Converts the given dictionary of keys to an ISO 8601 date and time string (YYYY-MM-DDTHH:MM:SS).
   --  The given dictionary can be populated with the following keys: year, month, day, hour, minute, and second.
   --  Any other entries (including dst) are ignored.
   --  If the dictionary is empty, 0 is returned. If some keys are omitted, they default to the equivalent values
   --  for the Unix epoch timestamp 0 (1970-01-01 at 00:00:00).
   --  If Use_Space is true, the date and time bits are separated by an empty space character instead of the
   --  letter T.
   function Get_Datetime_String_From_Datetime_Dict
     (Self      : Godot.Time.Time;
      Datetime  : Godot.Dictionary;
      Use_Space : Boolean) return Godot.GString;

   --  Converts a dictionary of time values to a Unix timestamp.
   --  The given dictionary can be populated with the following keys: year, month, day, hour, minute, and second.
   --  Any other entries (including dst) are ignored.
   --  If the dictionary is empty, 0 is returned. If some keys are omitted, they default to the equivalent values
   --  for the Unix epoch timestamp 0 (1970-01-01 at 00:00:00).
   --  You can pass the output from Get_Datetime_Dict_From_Unix_Time directly into this function and get the same
   --  as what was put in.
   --  Note: Unix timestamps are often in UTC. This method does not do any timezone conversion, so the timestamp
   --  will be in the same timezone as the given datetime dictionary.
   function Get_Unix_Time_From_Datetime_Dict
     (Self     : Godot.Time.Time;
      Datetime : Godot.Dictionary) return Long_Long_Integer;

   --  Converts the given ISO 8601 date and/or time string to a Unix timestamp. The string can contain a date
   --  only, a time only, or both.
   --  Note: Unix timestamps are often in UTC. This method does not do any timezone conversion, so the timestamp
   --  will be in the same timezone as the given datetime string.
   --  Note: Any decimal fraction in the time string will be ignored silently.
   function Get_Unix_Time_From_Datetime_String
     (Self     : Godot.Time.Time;
      Datetime : Godot.GString) return Long_Long_Integer;

   --  Converts the given timezone offset in minutes to a timezone offset string. For example, -480 returns
   --  "-08:00", 345 returns "+05:45", and 0 returns "+00:00".
   function Get_Offset_String_From_Offset_Minutes
     (Self           : Godot.Time.Time;
      Offset_Minutes : Long_Long_Integer) return Godot.GString;

   --  Returns the current date as a dictionary of keys: year, month, day, weekday, hour, minute, second, and dst
   --  (Daylight Savings Time).
   function Get_Datetime_Dict_From_System (Self : Godot.Time.Time; Utc : Boolean := False) return Godot.Dictionary;

   --  Returns the current date as a dictionary of keys: year, month, day, and weekday.
   --  The returned values are in the system's local time when Utc is false, otherwise they are in UTC.
   function Get_Date_Dict_From_System (Self : Godot.Time.Time; Utc : Boolean := False) return Godot.Dictionary;

   --  Returns the current time as a dictionary of keys: hour, minute, and second.
   --  The returned values are in the system's local time when Utc is false, otherwise they are in UTC.
   function Get_Time_Dict_From_System (Self : Godot.Time.Time; Utc : Boolean := False) return Godot.Dictionary;

   --  Returns the current date and time as an ISO 8601 date and time string (YYYY-MM-DDTHH:MM:SS).
   --  The returned values are in the system's local time when Utc is false, otherwise they are in UTC.
   --  If Use_Space is true, the date and time bits are separated by an empty space character instead of the
   --  letter T.
   function Get_Datetime_String_From_System
     (Self      : Godot.Time.Time;
      Utc       : Boolean := False;
      Use_Space : Boolean := False) return Godot.GString;

   --  Returns the current date as an ISO 8601 date string (YYYY-MM-DD).
   --  The returned values are in the system's local time when Utc is false, otherwise they are in UTC.
   function Get_Date_String_From_System (Self : Godot.Time.Time; Utc : Boolean := False) return Godot.GString;

   --  Returns the current time as an ISO 8601 time string (HH:MM:SS).
   --  The returned values are in the system's local time when Utc is false, otherwise they are in UTC.
   function Get_Time_String_From_System (Self : Godot.Time.Time; Utc : Boolean := False) return Godot.GString;

   --  Returns the current time zone as a dictionary of keys: bias and name.
   --  - bias is the offset from UTC in minutes, since not all time zones are multiples of an hour from UTC.
   --  - name is the localized name of the time zone, according to the OS locale settings of the current user.
   function Get_Time_Zone_From_System (Self : Godot.Time.Time) return Godot.Dictionary;

   --  Returns the current Unix timestamp in seconds based on the system time in UTC. This method is implemented
   --  by the operating system and always returns the time in UTC. The Unix timestamp is the number of seconds
   --  passed since 1970-01-01 at 00:00:00, the Unix epoch (https://en.wikipedia.org/wiki/Unix_time).
   --  Note: Unlike other methods that use integer timestamps, this method returns the timestamp as a float for
   --  sub-second precision.
   function Get_Unix_Time_From_System (Self : Godot.Time.Time) return Long_Float;

   --  Returns the amount of time passed in milliseconds since the engine started.
   --  Will always be positive or 0 and uses a 64-bit value (it will wrap after roughly 500 million years).
   function Get_Ticks_Msec (Self : Godot.Time.Time) return Interfaces.Unsigned_64;

   --  Returns the amount of time passed in microseconds since the engine started.
   --  Will always be positive or 0 and uses a 64-bit value (it will wrap after roughly half a million years).
   function Get_Ticks_Usec (Self : Godot.Time.Time) return Interfaces.Unsigned_64;

   --  The methods above, called on the Singleton.
   function Get_Datetime_Dict_From_Unix_Time (Unix_Time_Val : Long_Long_Integer) return Godot.Dictionary;
   function Get_Date_Dict_From_Unix_Time (Unix_Time_Val : Long_Long_Integer) return Godot.Dictionary;
   function Get_Time_Dict_From_Unix_Time (Unix_Time_Val : Long_Long_Integer) return Godot.Dictionary;
   function Get_Datetime_String_From_Unix_Time
     (Unix_Time_Val : Long_Long_Integer;
      Use_Space     : Boolean := False) return Godot.GString;
   function Get_Date_String_From_Unix_Time (Unix_Time_Val : Long_Long_Integer) return Godot.GString;
   function Get_Time_String_From_Unix_Time (Unix_Time_Val : Long_Long_Integer) return Godot.GString;
   function Get_Datetime_Dict_From_Datetime_String
     (Datetime : Godot.GString;
      Weekday  : Boolean) return Godot.Dictionary;
   function Get_Datetime_String_From_Datetime_Dict
     (Datetime  : Godot.Dictionary;
      Use_Space : Boolean) return Godot.GString;
   function Get_Unix_Time_From_Datetime_Dict (Datetime : Godot.Dictionary) return Long_Long_Integer;
   function Get_Unix_Time_From_Datetime_String (Datetime : Godot.GString) return Long_Long_Integer;
   function Get_Offset_String_From_Offset_Minutes (Offset_Minutes : Long_Long_Integer) return Godot.GString;
   function Get_Datetime_Dict_From_System (Utc : Boolean := False) return Godot.Dictionary;
   function Get_Date_Dict_From_System (Utc : Boolean := False) return Godot.Dictionary;
   function Get_Time_Dict_From_System (Utc : Boolean := False) return Godot.Dictionary;
   function Get_Datetime_String_From_System
     (Utc       : Boolean := False;
      Use_Space : Boolean := False) return Godot.GString;
   function Get_Date_String_From_System (Utc : Boolean := False) return Godot.GString;
   function Get_Time_String_From_System (Utc : Boolean := False) return Godot.GString;
   function Get_Time_Zone_From_System return Godot.Dictionary;
   function Get_Unix_Time_From_System return Long_Float;
   function Get_Ticks_Msec return Interfaces.Unsigned_64;
   function Get_Ticks_Usec return Interfaces.Unsigned_64;

   --  Make Extended, an Ada type derived from Time, a new Godot class named Name. Give the procedures that
   --  override Godot's virtual methods (Ready => My_Ready'Access...); leave out the others. Instantiate at
   --  library level, and call Register when your library initializes at the Scene level (on the main thread).
   --  Runs_In_Editor: run the class's code in the editor too, as GDScript's @tool does.
   generic
      type Extended is new Godot.Time.Time with private;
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
        (Extended, Name, "Time", Runs_In_Editor, Notification, Is_Abstract, Is_Virtual, Icon, Image,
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

end Godot.Time;
