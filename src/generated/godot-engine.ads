--  GENERATED from extension_api.json by tools/generate.py. DO NOT EDIT.
--  Regenerate with: make generate

with Godot.Callables;
with Godot.Classes;
with Godot.Global_Scope;
with Godot.Object;
with Godot.Signals;
with Interfaces;
limited with Godot.MainLoop;
limited with Godot.ScriptLanguage;

package Godot.Engine is

   type Engine is new Godot.Object.Object with null record;

   --  The engine's one instance of this class.
   function Singleton return Engine;

   --  A new Engine, like Engine.new () in GDScript.
   function Create return Engine'Class;

   procedure Set_Physics_Ticks_Per_Second (Self : Godot.Engine.Engine; Physics_Ticks_Per_Second : Integer);

   function Get_Physics_Ticks_Per_Second (Self : Godot.Engine.Engine) return Integer;

   procedure Set_Max_Physics_Steps_Per_Frame (Self : Godot.Engine.Engine; Max_Physics_Steps : Integer);

   function Get_Max_Physics_Steps_Per_Frame (Self : Godot.Engine.Engine) return Integer;

   procedure Set_Physics_Jitter_Fix (Self : Godot.Engine.Engine; Physics_Jitter_Fix : Long_Float);

   function Get_Physics_Jitter_Fix (Self : Godot.Engine.Engine) return Long_Float;

   function Get_Physics_Interpolation_Fraction (Self : Godot.Engine.Engine) return Long_Float;

   procedure Set_Max_Fps (Self : Godot.Engine.Engine; Max_Fps : Integer);

   function Get_Max_Fps (Self : Godot.Engine.Engine) return Integer;

   procedure Set_Time_Scale (Self : Godot.Engine.Engine; Time_Scale : Long_Float);

   function Get_Time_Scale (Self : Godot.Engine.Engine) return Long_Float;

   function Get_Frames_Drawn (Self : Godot.Engine.Engine) return Integer;

   function Get_Frames_Per_Second (Self : Godot.Engine.Engine) return Long_Float;

   function Get_Physics_Frames (Self : Godot.Engine.Engine) return Interfaces.Unsigned_64;

   function Get_Process_Frames (Self : Godot.Engine.Engine) return Interfaces.Unsigned_64;

   function Get_Main_Loop (Self : Godot.Engine.Engine) return Godot.MainLoop.MainLoop'Class;

   function Get_Version_Info (Self : Godot.Engine.Engine) return Godot.Dictionary;

   function Get_Author_Info (Self : Godot.Engine.Engine) return Godot.Dictionary;

   --  Godot types: the result is Array[Dictionary].
   function Get_Copyright_Info (Self : Godot.Engine.Engine) return Godot.GArray;

   function Get_Donor_Info (Self : Godot.Engine.Engine) return Godot.Dictionary;

   function Get_License_Info (Self : Godot.Engine.Engine) return Godot.Dictionary;

   function Get_License_Text (Self : Godot.Engine.Engine) return Godot.GString;

   function Get_Architecture_Name (Self : Godot.Engine.Engine) return Godot.GString;

   function Is_In_Physics_Frame (Self : Godot.Engine.Engine) return Boolean;

   function Has_Singleton (Self : Godot.Engine.Engine; Name : Godot.StringName) return Boolean;

   function Get_Singleton (Self : Godot.Engine.Engine; Name : Godot.StringName) return Godot.Object.Object'Class;

   procedure Register_Singleton
     (Self     : Godot.Engine.Engine;
      Name     : Godot.StringName;
      Instance : Godot.Object.Object'Class);

   procedure Unregister_Singleton (Self : Godot.Engine.Engine; Name : Godot.StringName);

   function Get_Singleton_List (Self : Godot.Engine.Engine) return Godot.PackedStringArray;

   function Register_Script_Language
     (Self     : Godot.Engine.Engine;
      Language : Godot.ScriptLanguage.ScriptLanguage'Class) return Godot.Global_Scope.Error;

   --  Register_Script_Language, raising Godot_Error unless the result is OK.
   procedure Register_Script_Language
     (Self     : Godot.Engine.Engine;
      Language : Godot.ScriptLanguage.ScriptLanguage'Class);

   function Unregister_Script_Language
     (Self     : Godot.Engine.Engine;
      Language : Godot.ScriptLanguage.ScriptLanguage'Class) return Godot.Global_Scope.Error;

   --  Unregister_Script_Language, raising Godot_Error unless the result is OK.
   procedure Unregister_Script_Language
     (Self     : Godot.Engine.Engine;
      Language : Godot.ScriptLanguage.ScriptLanguage'Class);

   function Get_Script_Language_Count (Self : Godot.Engine.Engine) return Integer;

   function Get_Script_Language
     (Self  : Godot.Engine.Engine;
      Index : Integer) return Godot.ScriptLanguage.ScriptLanguage'Class;

   --  Godot types: the result is Array[ScriptBacktrace].
   function Capture_Script_Backtraces
     (Self              : Godot.Engine.Engine;
      Include_Variables : Boolean := False) return Godot.GArray;

   function Is_Editor_Hint (Self : Godot.Engine.Engine) return Boolean;

   function Is_Embedded_In_Editor (Self : Godot.Engine.Engine) return Boolean;

   function Get_Write_Movie_Path (Self : Godot.Engine.Engine) return Godot.GString;

   procedure Set_Print_To_Stdout (Self : Godot.Engine.Engine; Enabled : Boolean);

   function Is_Printing_To_Stdout (Self : Godot.Engine.Engine) return Boolean;

   procedure Set_Print_Error_Messages (Self : Godot.Engine.Engine; Enabled : Boolean);

   function Is_Printing_Error_Messages (Self : Godot.Engine.Engine) return Boolean;

   --  The methods above, called on the Singleton.
   procedure Set_Physics_Ticks_Per_Second (Physics_Ticks_Per_Second : Integer);
   function Get_Physics_Ticks_Per_Second return Integer;
   procedure Set_Max_Physics_Steps_Per_Frame (Max_Physics_Steps : Integer);
   function Get_Max_Physics_Steps_Per_Frame return Integer;
   procedure Set_Physics_Jitter_Fix (Physics_Jitter_Fix : Long_Float);
   function Get_Physics_Jitter_Fix return Long_Float;
   function Get_Physics_Interpolation_Fraction return Long_Float;
   procedure Set_Max_Fps (Max_Fps : Integer);
   function Get_Max_Fps return Integer;
   procedure Set_Time_Scale (Time_Scale : Long_Float);
   function Get_Time_Scale return Long_Float;
   function Get_Frames_Drawn return Integer;
   function Get_Frames_Per_Second return Long_Float;
   function Get_Physics_Frames return Interfaces.Unsigned_64;
   function Get_Process_Frames return Interfaces.Unsigned_64;
   function Get_Main_Loop return Godot.MainLoop.MainLoop'Class;
   function Get_Version_Info return Godot.Dictionary;
   function Get_Author_Info return Godot.Dictionary;
   function Get_Copyright_Info return Godot.GArray;
   function Get_Donor_Info return Godot.Dictionary;
   function Get_License_Info return Godot.Dictionary;
   function Get_License_Text return Godot.GString;
   function Get_Architecture_Name return Godot.GString;
   function Is_In_Physics_Frame return Boolean;
   function Has_Singleton (Name : Godot.StringName) return Boolean;
   function Get_Singleton (Name : Godot.StringName) return Godot.Object.Object'Class;
   procedure Register_Singleton (Name : Godot.StringName; Instance : Godot.Object.Object'Class);
   procedure Unregister_Singleton (Name : Godot.StringName);
   function Get_Singleton_List return Godot.PackedStringArray;
   function Register_Script_Language
     (Language : Godot.ScriptLanguage.ScriptLanguage'Class) return Godot.Global_Scope.Error;
   procedure Register_Script_Language (Language : Godot.ScriptLanguage.ScriptLanguage'Class);
   function Unregister_Script_Language
     (Language : Godot.ScriptLanguage.ScriptLanguage'Class) return Godot.Global_Scope.Error;
   procedure Unregister_Script_Language (Language : Godot.ScriptLanguage.ScriptLanguage'Class);
   function Get_Script_Language_Count return Integer;
   function Get_Script_Language (Index : Integer) return Godot.ScriptLanguage.ScriptLanguage'Class;
   function Capture_Script_Backtraces (Include_Variables : Boolean := False) return Godot.GArray;
   function Is_Editor_Hint return Boolean;
   function Is_Embedded_In_Editor return Boolean;
   function Get_Write_Movie_Path return Godot.GString;
   procedure Set_Print_To_Stdout (Enabled : Boolean);
   function Is_Printing_To_Stdout return Boolean;
   procedure Set_Print_Error_Messages (Enabled : Boolean);
   function Is_Printing_Error_Messages return Boolean;

   --  Make Extended, an Ada type derived from Engine, a new Godot class named Name. Give the procedures that
   --  override Godot's virtual methods (Ready => My_Ready'Access...); leave out the others. Instantiate at
   --  library level, and call Register when your library initializes at the Scene level (on the main thread).
   --  Runs_In_Editor: run the class's code in the editor too, as GDScript's @tool does.
   generic
      type Extended is new Godot.Engine.Engine with private;
      Name : Standard.String;
      Runs_In_Editor : Boolean := False;
      --  Every notification the object receives, as _notification in GDScript: What is one of the
      --  NOTIFICATION_ constants of this class and its ancestors, such as NOTIFICATION_READY.
      Notification : access procedure (Self : in out Extended; What : Integer) := null;
   package Extension is

      package Shared is new Godot.Classes (Extended, Name, "Engine", Runs_In_Editor, Notification);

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

end Godot.Engine;
