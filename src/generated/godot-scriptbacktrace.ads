--  GENERATED from extension_api.json by tools/generate.py. DO NOT EDIT.
--  Regenerate with: make generate

with Godot.Callables;
with Godot.Classes;
with Godot.Global_Scope;
with Godot.Properties;
with Godot.RefCounted;
with Godot.Signals;

package Godot.ScriptBacktrace is

   --  A captured backtrace of a specific script language.
   --
   --  ScriptBacktrace holds an already captured backtrace of a specific script language, such as GDScript or C#,
   --  which are captured using Engine.Capture_Script_Backtraces.
   --  See ProjectSettings.debug/settings/gdscript/always_track_call_stacks and
   --  ProjectSettings.debug/settings/gdscript/always_track_local_variables for ways of controlling the contents
   --  of this class.
   type ScriptBacktrace is new Godot.RefCounted.RefCounted with null record;

   --  A new ScriptBacktrace, like ScriptBacktrace.new () in GDScript.
   function Create return ScriptBacktrace'Class;

   --  Returns the name of the script language that this backtrace was captured from.
   function Get_Language_Name (Self : Godot.ScriptBacktrace.ScriptBacktrace) return Godot.GString;

   --  Returns true if the backtrace has no stack frames.
   function Is_Empty (Self : Godot.ScriptBacktrace.ScriptBacktrace) return Boolean;

   --  Returns the number of stack frames in the backtrace.
   function Get_Frame_Count (Self : Godot.ScriptBacktrace.ScriptBacktrace) return Integer;

   --  Returns the name of the function called at the stack frame at the specified index.
   function Get_Frame_Function (Self : Godot.ScriptBacktrace.ScriptBacktrace; Index : Integer) return Godot.GString;

   --  Returns the file name of the call site represented by the stack frame at the specified index.
   function Get_Frame_File (Self : Godot.ScriptBacktrace.ScriptBacktrace; Index : Integer) return Godot.GString;

   --  Returns the line number of the call site represented by the stack frame at the specified index.
   function Get_Frame_Line (Self : Godot.ScriptBacktrace.ScriptBacktrace; Index : Integer) return Integer;

   --  Returns the number of global variables (e.g. autoload singletons) in the backtrace.
   --  Note: This will be non-zero only if the include_variables parameter was true when capturing the backtrace
   --  with Engine.Capture_Script_Backtraces.
   function Get_Global_Variable_Count (Self : Godot.ScriptBacktrace.ScriptBacktrace) return Integer;

   --  Returns the name of the global variable at the specified index.
   function Get_Global_Variable_Name
     (Self           : Godot.ScriptBacktrace.ScriptBacktrace;
      Variable_Index : Integer) return Godot.GString;

   --  Returns the value of the global variable at the specified index.
   --  Warning: With GDScript backtraces, the returned Variant will be the variable's actual value, including any
   --  object references. This means that storing the returned Variant will prevent any such object from being
   --  deallocated, so it's generally recommended not to do so.
   function Get_Global_Variable_Value
     (Self           : Godot.ScriptBacktrace.ScriptBacktrace;
      Variable_Index : Integer) return Godot.Variant;

   --  Returns the number of local variables in the stack frame at the specified index.
   --  Note: This will be non-zero only if the include_variables parameter was true when capturing the backtrace
   --  with Engine.Capture_Script_Backtraces.
   function Get_Local_Variable_Count
     (Self        : Godot.ScriptBacktrace.ScriptBacktrace;
      Frame_Index : Integer) return Integer;

   --  Returns the name of the local variable at the specified Variable_Index in the stack frame at the specified
   --  Frame_Index.
   function Get_Local_Variable_Name
     (Self           : Godot.ScriptBacktrace.ScriptBacktrace;
      Frame_Index    : Integer;
      Variable_Index : Integer) return Godot.GString;

   --  Returns the value of the local variable at the specified Variable_Index in the stack frame at the
   --  specified Frame_Index.
   --  Warning: With GDScript backtraces, the returned Variant will be the variable's actual value, including any
   --  object references. This means that storing the returned Variant will prevent any such object from being
   --  deallocated, so it's generally recommended not to do so.
   function Get_Local_Variable_Value
     (Self           : Godot.ScriptBacktrace.ScriptBacktrace;
      Frame_Index    : Integer;
      Variable_Index : Integer) return Godot.Variant;

   --  Returns the number of member variables in the stack frame at the specified index.
   --  Note: This will be non-zero only if the include_variables parameter was true when capturing the backtrace
   --  with Engine.Capture_Script_Backtraces.
   function Get_Member_Variable_Count
     (Self        : Godot.ScriptBacktrace.ScriptBacktrace;
      Frame_Index : Integer) return Integer;

   --  Returns the name of the member variable at the specified Variable_Index in the stack frame at the
   --  specified Frame_Index.
   function Get_Member_Variable_Name
     (Self           : Godot.ScriptBacktrace.ScriptBacktrace;
      Frame_Index    : Integer;
      Variable_Index : Integer) return Godot.GString;

   --  Returns the value of the member variable at the specified Variable_Index in the stack frame at the
   --  specified Frame_Index.
   --  Warning: With GDScript backtraces, the returned Variant will be the variable's actual value, including any
   --  object references. This means that storing the returned Variant will prevent any such object from being
   --  deallocated, so it's generally recommended not to do so.
   function Get_Member_Variable_Value
     (Self           : Godot.ScriptBacktrace.ScriptBacktrace;
      Frame_Index    : Integer;
      Variable_Index : Integer) return Godot.Variant;

   --  Converts the backtrace to a String, where the entire string will be indented by Indent_All number of
   --  spaces, and the individual stack frames will be additionally indented by Indent_Frames number of spaces.
   --  Note: Calling Object.To_String on a ScriptBacktrace will produce the same output as calling Format with
   --  all parameters left at their default values.
   function Format
     (Self          : Godot.ScriptBacktrace.ScriptBacktrace;
      Indent_All    : Integer := 0;
      Indent_Frames : Integer := 4) return Godot.GString;

   --  Make Extended, an Ada type derived from ScriptBacktrace, a new Godot class named Name. Give the procedures
   --  that override Godot's virtual methods (Ready => My_Ready'Access...); leave out the others. Instantiate at
   --  library level, and call Register when your library initializes at the Scene level (on the main thread).
   --  Runs_In_Editor: run the class's code in the editor too, as GDScript's @tool does.
   generic
      type Extended is new Godot.ScriptBacktrace.ScriptBacktrace with private;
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
        (Extended, Name, "ScriptBacktrace", Runs_In_Editor, Notification, Is_Abstract, Is_Virtual, Icon, Image,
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

end Godot.ScriptBacktrace;
