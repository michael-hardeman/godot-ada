--  GENERATED from extension_api.json by tools/generate.py. DO NOT EDIT.
--  Regenerate with: make generate

with Godot.Object;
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

   --  Make Extended, an Ada type derived from Time, a new Godot class named Name. Give the procedures that
   --  override Godot's virtual methods (Ready => My_Ready'Access...); leave out the others. Instantiate at
   --  library level, and call Register when your library initializes at the Scene level.
   --  Runs_In_Editor: run the class's code in the editor too, as GDScript's @tool does.
   generic
      type Extended is new Godot.Time.Time with private;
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

end Godot.Time;
