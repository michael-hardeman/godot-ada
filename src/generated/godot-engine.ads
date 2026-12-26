--  GENERATED from extension_api.json by tools/generate.py. DO NOT EDIT.
--  Regenerate with: make generate

with Godot.Callables;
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

      procedure Register;

      --  Add a signal to the class, as the signal keyword in GDScript. Call after Register.
      procedure Add_Signal
        (Signal    : Standard.String;
         Arguments : Godot.Signals.Argument_List := Godot.Signals.NO_ARGUMENTS);

      type Method is access procedure (Self : in out Extended; Arguments : Godot.Variant_Array);

      --  A Callable running Call on Self, for Connect and anything else taking a Callable. It is tied to
      --  Self: when Self's engine object is freed, Godot disconnects it from every signal.
      function To_Callable (Self : Extended; Call : not null Method) return Godot.Callable;

      --  Add Call as the method Method_Name of the class, for GDScript, Object.Call, signals connected in the
      --  editor and AnimationPlayer method tracks. Arguments name and type its arguments (TYPE_NIL: any
      --  Variant); Godot refuses a call with another number of arguments, or with one it cannot convert to
      --  the declared type. Defaults are the values of the last Defaults'Length arguments when a call leaves
      --  them out, as in GDScript's func jump (height := 2.0). Call after Register.
      procedure Add_Method
        (Method_Name : Standard.String;
         Call        : not null Method;
         Arguments   : Godot.Signals.Argument_List := Godot.Signals.NO_ARGUMENTS;
         Defaults    : Godot.Variant_Array := Godot.NO_VARIANTS);

      type Function_Method is access procedure
        (Self : in out Extended; Arguments : Godot.Variant_Array; Result : in out Godot.Variant);

      --  The same for a method giving a value of type Result (TYPE_NIL: any Variant), which Call sets.
      procedure Add_Method
        (Method_Name : Standard.String;
         Call        : not null Function_Method;
         Arguments   : Godot.Signals.Argument_List := Godot.Signals.NO_ARGUMENTS;
         Result      : Godot.Variant_Type := Godot.TYPE_NIL;
         Defaults    : Godot.Variant_Array := Godot.NO_VARIANTS);

      --  Static methods, as static func in GDScript: called on the class (AdaPlayer.make ()), with no object.
      procedure Add_Static_Method
        (Method_Name : Standard.String;
         Call        : not null Godot.Callables.Procedure_Access;
         Arguments   : Godot.Signals.Argument_List := Godot.Signals.NO_ARGUMENTS;
         Defaults    : Godot.Variant_Array := Godot.NO_VARIANTS);

      procedure Add_Static_Method
        (Method_Name : Standard.String;
         Call        : not null Godot.Callables.Function_Access;
         Arguments   : Godot.Signals.Argument_List := Godot.Signals.NO_ARGUMENTS;
         Result      : Godot.Variant_Type := Godot.TYPE_NIL;
         Defaults    : Godot.Variant_Array := Godot.NO_VARIANTS);

      type Getter is access function (Self : Extended) return Godot.Variant;
      type Setter is access procedure (Self : in out Extended; Value : Godot.Variant);

      --  Add the property Property of type Kind, read by Get and written by Set (null: read-only), as
      --  @export does in GDScript. It is registered with the methods get_<Property> and set_<Property>. The
      --  inspector shows it and scenes save it, as Usage says; Hint and Hint_String refine how the editor
      --  edits it (PROPERTY_HINT_RANGE with "0,100,1" for @export_range (0, 100, 1)). Call after Register.
      procedure Add_Property
        (Property    : Standard.String;
         Kind        : Godot.Variant_Type;
         Get         : not null Getter;
         Set         : Setter := null;
         Hint        : Godot.Global_Scope.PropertyHint := Godot.Global_Scope.PROPERTY_HINT_NONE;
         Hint_String : Standard.String := "";
         Usage       : Godot.Global_Scope.PropertyUsageFlags := Godot.Global_Scope.PROPERTY_USAGE_DEFAULT);

      --  The Ada object of Item, or null if Item is not an instance of this class. It lives as long as the
      --  engine object: use it only while a wrapper such as Item keeps that alive, and not once another
      --  thread may have freed the object.
      function Get (Item : Godot.Wrapper'Class) return access Extended;

      --  Typed forms of Add_Property and Add_Method, for Ada values instead of Variants. A Value, Argument_N
      --  or Result_Type needs To_Variant and From_Variant, which default to the ones visible where you
      --  instantiate (Godot has them for Boolean, Long_Long_Integer, Long_Float, String, Wrapper'Class and
      --  the built-ins); Kind, Kind_N and Result_Kind are their Variant_Type. Instantiate at library level:
      --
      --     function Speed (Self : Player) return Long_Float is (Self.Speed);
      --     procedure Set_Speed (Self : in out Player; Value : Long_Float);
      --     package Speed_Property is new Player_Class.Typed_Property
      --       (Long_Float, TYPE_FLOAT, Speed, Set_Speed);
      --     function Jump (Self : in out Player; Height : Long_Float) return Boolean;
      --     package Jump_Method is new Player_Class.Function_1
      --       (Long_Float, TYPE_FLOAT, Boolean, TYPE_BOOL, Jump);
      --     ...  after Register: Speed_Property.Add ("speed"); Jump_Method.Add ("jump", "height");
      --
      --  More arguments, defaults and static methods take the Variant forms.
      generic
         type Value (<>) is private;
         Kind : Godot.Variant_Type;
         with function Get (Self : Extended) return Value;
         with procedure Set (Self : in out Extended; Item : Value);
         with function To_Variant (Item : Value) return Godot.Variant is <>;
         with function From_Variant (Item : Godot.Variant) return Value is <>;
      package Typed_Property is
         procedure Add
           (Property    : Standard.String;
            Hint        : Godot.Global_Scope.PropertyHint := Godot.Global_Scope.PROPERTY_HINT_NONE;
            Hint_String : Standard.String := "";
            Usage       : Godot.Global_Scope.PropertyUsageFlags := Godot.Global_Scope.PROPERTY_USAGE_DEFAULT);
      end Typed_Property;

      generic
         type Result_Type (<>) is private;
         Result_Kind : Godot.Variant_Type;
         with function Call (Self : in out Extended) return Result_Type;
         with function To_Variant (Item : Result_Type) return Godot.Variant is <>;
      package Function_0 is
         procedure Add (Method_Name : Standard.String);
      end Function_0;

      generic
         type Argument_1 (<>) is private;
         Kind_1 : Godot.Variant_Type;
         type Result_Type (<>) is private;
         Result_Kind : Godot.Variant_Type;
         with function Call (Self : in out Extended; Item_1 : Argument_1) return Result_Type;
         with function From_Variant (Item : Godot.Variant) return Argument_1 is <>;
         with function To_Variant (Item : Result_Type) return Godot.Variant is <>;
      package Function_1 is
         procedure Add (Method_Name : Standard.String; Name_1 : Standard.String := "arg_1");
      end Function_1;

      generic
         type Argument_1 (<>) is private;
         Kind_1 : Godot.Variant_Type;
         type Argument_2 (<>) is private;
         Kind_2 : Godot.Variant_Type;
         type Result_Type (<>) is private;
         Result_Kind : Godot.Variant_Type;
         with function Call (Self : in out Extended; Item_1 : Argument_1; Item_2 : Argument_2) return Result_Type;
         with function From_Variant (Item : Godot.Variant) return Argument_1 is <>;
         with function From_Variant (Item : Godot.Variant) return Argument_2 is <>;
         with function To_Variant (Item : Result_Type) return Godot.Variant is <>;
      package Function_2 is
         procedure Add (Method_Name : Standard.String; Name_1 : Standard.String := "arg_1"; Name_2 : Standard.String :=
           "arg_2");
      end Function_2;

      generic
         with procedure Call (Self : in out Extended);
      package Procedure_0 is
         procedure Add (Method_Name : Standard.String);
      end Procedure_0;

      generic
         type Argument_1 (<>) is private;
         Kind_1 : Godot.Variant_Type;
         with procedure Call (Self : in out Extended; Item_1 : Argument_1);
         with function From_Variant (Item : Godot.Variant) return Argument_1 is <>;
      package Procedure_1 is
         procedure Add (Method_Name : Standard.String; Name_1 : Standard.String := "arg_1");
      end Procedure_1;

      generic
         type Argument_1 (<>) is private;
         Kind_1 : Godot.Variant_Type;
         type Argument_2 (<>) is private;
         Kind_2 : Godot.Variant_Type;
         with procedure Call (Self : in out Extended; Item_1 : Argument_1; Item_2 : Argument_2);
         with function From_Variant (Item : Godot.Variant) return Argument_1 is <>;
         with function From_Variant (Item : Godot.Variant) return Argument_2 is <>;
      package Procedure_2 is
         procedure Add (Method_Name : Standard.String; Name_1 : Standard.String := "arg_1"; Name_2 : Standard.String :=
           "arg_2");
      end Procedure_2;

   end Extension;

private

   --  Tell the runtime about this class, as the package elaborates.
   procedure Register;

end Godot.Engine;
