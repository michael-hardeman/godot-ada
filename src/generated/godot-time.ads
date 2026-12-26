--  GENERATED from extension_api.json by tools/generate.py. DO NOT EDIT.
--  Regenerate with: make generate

with Godot.Callables;
with Godot.Classes;
with Godot.Global_Scope;
with Godot.Object;
with Godot.Signals;
with Interfaces;

package Godot.Time is

   type Time is new Godot.Object.Object with null record;

   type Month is
     (MONTH_JANUARY,
      MONTH_FEBRUARY,
      MONTH_MARCH,
      MONTH_APRIL,
      MONTH_MAY,
      MONTH_JUNE,
      MONTH_JULY,
      MONTH_AUGUST,
      MONTH_SEPTEMBER,
      MONTH_OCTOBER,
      MONTH_NOVEMBER,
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
     (WEEKDAY_SUNDAY,
      WEEKDAY_MONDAY,
      WEEKDAY_TUESDAY,
      WEEKDAY_WEDNESDAY,
      WEEKDAY_THURSDAY,
      WEEKDAY_FRIDAY,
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

   function Get_Datetime_Dict_From_Unix_Time
     (Self          : Godot.Time.Time;
      Unix_Time_Val : Long_Long_Integer) return Godot.Dictionary;

   function Get_Date_Dict_From_Unix_Time
     (Self          : Godot.Time.Time;
      Unix_Time_Val : Long_Long_Integer) return Godot.Dictionary;

   function Get_Time_Dict_From_Unix_Time
     (Self          : Godot.Time.Time;
      Unix_Time_Val : Long_Long_Integer) return Godot.Dictionary;

   function Get_Datetime_String_From_Unix_Time
     (Self          : Godot.Time.Time;
      Unix_Time_Val : Long_Long_Integer;
      Use_Space     : Boolean := False) return Godot.GString;

   function Get_Date_String_From_Unix_Time
     (Self          : Godot.Time.Time;
      Unix_Time_Val : Long_Long_Integer) return Godot.GString;

   function Get_Time_String_From_Unix_Time
     (Self          : Godot.Time.Time;
      Unix_Time_Val : Long_Long_Integer) return Godot.GString;

   function Get_Datetime_Dict_From_Datetime_String
     (Self     : Godot.Time.Time;
      Datetime : Godot.GString;
      Weekday  : Boolean) return Godot.Dictionary;

   function Get_Datetime_String_From_Datetime_Dict
     (Self      : Godot.Time.Time;
      Datetime  : Godot.Dictionary;
      Use_Space : Boolean) return Godot.GString;

   function Get_Unix_Time_From_Datetime_Dict
     (Self     : Godot.Time.Time;
      Datetime : Godot.Dictionary) return Long_Long_Integer;

   function Get_Unix_Time_From_Datetime_String
     (Self     : Godot.Time.Time;
      Datetime : Godot.GString) return Long_Long_Integer;

   function Get_Offset_String_From_Offset_Minutes
     (Self           : Godot.Time.Time;
      Offset_Minutes : Long_Long_Integer) return Godot.GString;

   function Get_Datetime_Dict_From_System (Self : Godot.Time.Time; Utc : Boolean := False) return Godot.Dictionary;

   function Get_Date_Dict_From_System (Self : Godot.Time.Time; Utc : Boolean := False) return Godot.Dictionary;

   function Get_Time_Dict_From_System (Self : Godot.Time.Time; Utc : Boolean := False) return Godot.Dictionary;

   function Get_Datetime_String_From_System
     (Self      : Godot.Time.Time;
      Utc       : Boolean := False;
      Use_Space : Boolean := False) return Godot.GString;

   function Get_Date_String_From_System (Self : Godot.Time.Time; Utc : Boolean := False) return Godot.GString;

   function Get_Time_String_From_System (Self : Godot.Time.Time; Utc : Boolean := False) return Godot.GString;

   function Get_Time_Zone_From_System (Self : Godot.Time.Time) return Godot.Dictionary;

   function Get_Unix_Time_From_System (Self : Godot.Time.Time) return Long_Float;

   function Get_Ticks_Msec (Self : Godot.Time.Time) return Interfaces.Unsigned_64;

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
   package Extension is

      package Shared is new Godot.Classes (Extended, Name, "Time", Runs_In_Editor, Notification);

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
      generic package Property renames Shared.Property;
      generic package Read_Only_Property renames Shared.Read_Only_Property;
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

   end Extension;

private

   --  Tell the runtime about this class, as the package elaborates.
   procedure Register;

end Godot.Time;
