--  GENERATED from extension_api.json by tools/generate.py. DO NOT EDIT.
--  Regenerate with: make generate

with Godot.Callables;
with Godot.Classes;
with Godot.Global_Scope;
with Godot.Object;
with Godot.Properties;
with Godot.Signals;
limited with Godot.EngineProfiler;
limited with Godot.ScriptLanguage;

package Godot.EngineDebugger is

   --  Exposes the internal debugger.
   --
   --  EngineDebugger handles the communication between the editor and the running game. It is active in the
   --  running game. Messages can be sent/received through it. It also manages the profilers.
   type EngineDebugger is new Godot.Object.Object with null record;

   --  The engine's one instance of this class.
   function Singleton return EngineDebugger;

   --  A new EngineDebugger, like EngineDebugger.new () in GDScript.
   function Create return EngineDebugger'Class;

   --  Returns true if the debugger is active otherwise false.
   function Is_Active (Self : Godot.EngineDebugger.EngineDebugger) return Boolean;

   --  Registers a profiler with the given Name. See EngineProfiler for more information.
   procedure Register_Profiler
     (Self     : Godot.EngineDebugger.EngineDebugger;
      Name     : Godot.StringName;
      Profiler : Godot.EngineProfiler.EngineProfiler'Class);

   --  Unregisters a profiler with given Name.
   procedure Unregister_Profiler (Self : Godot.EngineDebugger.EngineDebugger; Name : Godot.StringName);

   --  Returns true if a profiler with the given name is present and active otherwise false.
   function Is_Profiling (Self : Godot.EngineDebugger.EngineDebugger; Name : Godot.StringName) return Boolean;

   --  Returns true if a profiler with the given name is present otherwise false.
   function Has_Profiler (Self : Godot.EngineDebugger.EngineDebugger; Name : Godot.StringName) return Boolean;

   --  Calls the add callable of the profiler with given Name and Data.
   procedure Profiler_Add_Frame_Data
     (Self : Godot.EngineDebugger.EngineDebugger;
      Name : Godot.StringName;
      Data : Godot.GArray);

   --  Calls the toggle callable of the profiler with given Name and Arguments. Enables/Disables the same
   --  profiler depending on Enable argument.
   procedure Profiler_Enable
     (Self      : Godot.EngineDebugger.EngineDebugger;
      Name      : Godot.StringName;
      Enable    : Boolean;
      Arguments : Godot.GArray := Godot.Empty);

   --  Registers a message capture with given Name. If Name is "my_message" then messages starting with
   --  "my_message:" will be called with the given callable.
   --  The callable must accept a message string and a data array as argument. The callable should return true if
   --  the message is recognized.
   --  Note: The callable will receive the message with the prefix stripped, unlike EditorDebuggerPlugin.Capture.
   --  See the EditorDebuggerPlugin description for an example.
   procedure Register_Message_Capture
     (Self           : Godot.EngineDebugger.EngineDebugger;
      Name           : Godot.StringName;
      Callable_Value : Godot.Callable);

   --  Unregisters the message capture with given Name.
   procedure Unregister_Message_Capture (Self : Godot.EngineDebugger.EngineDebugger; Name : Godot.StringName);

   --  Returns true if a capture with the given name is present otherwise false.
   function Has_Capture (Self : Godot.EngineDebugger.EngineDebugger; Name : Godot.StringName) return Boolean;

   --  Forces a processing loop of debugger events. The purpose of this method is just processing events every
   --  now and then when the script might get too busy, so that bugs like infinite loops can be caught.
   procedure Line_Poll (Self : Godot.EngineDebugger.EngineDebugger);

   --  Sends a message with given Message and Data array.
   procedure Send_Message
     (Self    : Godot.EngineDebugger.EngineDebugger;
      Message : Godot.GString;
      Data    : Godot.GArray);

   --  Starts a debug break in script execution, optionally specifying whether the program can continue based on
   --  Can_Continue and whether the break was due to a breakpoint.
   procedure Debug
     (Self                : Godot.EngineDebugger.EngineDebugger;
      Can_Continue        : Boolean := True;
      Is_Error_Breakpoint : Boolean := False);

   --  Starts a debug break in script execution, optionally specifying whether the program can continue based on
   --  Can_Continue and whether the break was due to a breakpoint.
   procedure Script_Debug
     (Self                : Godot.EngineDebugger.EngineDebugger;
      Language            : Godot.ScriptLanguage.ScriptLanguage'Class;
      Can_Continue        : Boolean := True;
      Is_Error_Breakpoint : Boolean := False);

   --  Sets the current debugging lines that remain.
   procedure Set_Lines_Left (Self : Godot.EngineDebugger.EngineDebugger; Lines : Integer);

   --  Returns the number of lines that remain.
   function Get_Lines_Left (Self : Godot.EngineDebugger.EngineDebugger) return Integer;

   --  Sets the current debugging depth.
   procedure Set_Depth (Self : Godot.EngineDebugger.EngineDebugger; Depth : Integer);

   --  Returns the current debug depth.
   function Get_Depth (Self : Godot.EngineDebugger.EngineDebugger) return Integer;

   --  Returns true if the given Source and Line represent an existing breakpoint.
   function Is_Breakpoint
     (Self   : Godot.EngineDebugger.EngineDebugger;
      Line   : Integer;
      Source : Godot.StringName) return Boolean;

   --  Returns true if the debugger is skipping breakpoints otherwise false.
   function Is_Skipping_Breakpoints (Self : Godot.EngineDebugger.EngineDebugger) return Boolean;

   --  Inserts a new breakpoint with the given Source and Line.
   procedure Insert_Breakpoint
     (Self   : Godot.EngineDebugger.EngineDebugger;
      Line   : Integer;
      Source : Godot.StringName);

   --  Removes a breakpoint with the given Source and Line.
   procedure Remove_Breakpoint
     (Self   : Godot.EngineDebugger.EngineDebugger;
      Line   : Integer;
      Source : Godot.StringName);

   --  Clears all breakpoints.
   procedure Clear_Breakpoints (Self : Godot.EngineDebugger.EngineDebugger);

   --  The methods above, called on the Singleton.
   function Is_Active return Boolean;
   procedure Register_Profiler (Name : Godot.StringName; Profiler : Godot.EngineProfiler.EngineProfiler'Class);
   procedure Unregister_Profiler (Name : Godot.StringName);
   function Is_Profiling (Name : Godot.StringName) return Boolean;
   function Has_Profiler (Name : Godot.StringName) return Boolean;
   procedure Profiler_Add_Frame_Data (Name : Godot.StringName; Data : Godot.GArray);
   procedure Profiler_Enable
     (Name      : Godot.StringName;
      Enable    : Boolean;
      Arguments : Godot.GArray := Godot.Empty);
   procedure Register_Message_Capture (Name : Godot.StringName; Callable_Value : Godot.Callable);
   procedure Unregister_Message_Capture (Name : Godot.StringName);
   function Has_Capture (Name : Godot.StringName) return Boolean;
   procedure Line_Poll;
   procedure Send_Message (Message : Godot.GString; Data : Godot.GArray);
   procedure Debug (Can_Continue : Boolean := True; Is_Error_Breakpoint : Boolean := False);
   procedure Script_Debug
     (Language            : Godot.ScriptLanguage.ScriptLanguage'Class;
      Can_Continue        : Boolean := True;
      Is_Error_Breakpoint : Boolean := False);
   procedure Set_Lines_Left (Lines : Integer);
   function Get_Lines_Left return Integer;
   procedure Set_Depth (Depth : Integer);
   function Get_Depth return Integer;
   function Is_Breakpoint (Line : Integer; Source : Godot.StringName) return Boolean;
   function Is_Skipping_Breakpoints return Boolean;
   procedure Insert_Breakpoint (Line : Integer; Source : Godot.StringName);
   procedure Remove_Breakpoint (Line : Integer; Source : Godot.StringName);
   procedure Clear_Breakpoints;

   --  Make Extended, an Ada type derived from EngineDebugger, a new Godot class named Name. Give the procedures
   --  that override Godot's virtual methods (Ready => My_Ready'Access...); leave out the others. Instantiate at
   --  library level, and call Register when your library initializes at the Scene level (on the main thread).
   --  Runs_In_Editor: run the class's code in the editor too, as GDScript's @tool does.
   generic
      type Extended is new Godot.EngineDebugger.EngineDebugger with private;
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
        (Extended, Name, "EngineDebugger", Runs_In_Editor, Notification, Is_Abstract, Is_Virtual, Icon, Image,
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

end Godot.EngineDebugger;
