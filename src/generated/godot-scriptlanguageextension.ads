--  GENERATED from extension_api.json by tools/generate.py. DO NOT EDIT.
--  Regenerate with: make generate

with Godot.Callables;
with Godot.Global_Scope;
with Godot.Object;
with Godot.ScriptLanguage;
with Godot.Signals;
with System;
limited with Godot.Script;

package Godot.ScriptLanguageExtension is

   type ScriptLanguageExtension is new Godot.ScriptLanguage.ScriptLanguage with null record;

   type LookupResultType is
     (LOOKUP_RESULT_SCRIPT_LOCATION,
      LOOKUP_RESULT_CLASS,
      LOOKUP_RESULT_CLASS_CONSTANT,
      LOOKUP_RESULT_CLASS_PROPERTY,
      LOOKUP_RESULT_CLASS_METHOD,
      LOOKUP_RESULT_CLASS_SIGNAL,
      LOOKUP_RESULT_CLASS_ENUM,
      LOOKUP_RESULT_CLASS_TBD_GLOBALSCOPE,
      LOOKUP_RESULT_CLASS_ANNOTATION,
      LOOKUP_RESULT_LOCAL_CONSTANT,
      LOOKUP_RESULT_LOCAL_VARIABLE,
      LOOKUP_RESULT_MAX);
   for LookupResultType use
     (LOOKUP_RESULT_SCRIPT_LOCATION => 0,
      LOOKUP_RESULT_CLASS => 1,
      LOOKUP_RESULT_CLASS_CONSTANT => 2,
      LOOKUP_RESULT_CLASS_PROPERTY => 3,
      LOOKUP_RESULT_CLASS_METHOD => 4,
      LOOKUP_RESULT_CLASS_SIGNAL => 5,
      LOOKUP_RESULT_CLASS_ENUM => 6,
      LOOKUP_RESULT_CLASS_TBD_GLOBALSCOPE => 7,
      LOOKUP_RESULT_CLASS_ANNOTATION => 8,
      LOOKUP_RESULT_LOCAL_CONSTANT => 9,
      LOOKUP_RESULT_LOCAL_VARIABLE => 10,
      LOOKUP_RESULT_MAX => 11);
   for LookupResultType'Size use 64;

   type CodeCompletionLocation is
     (LOCATION_LOCAL,
      LOCATION_PARENT_MASK,
      LOCATION_OTHER_USER_CODE,
      LOCATION_OTHER);
   for CodeCompletionLocation use
     (LOCATION_LOCAL => 0,
      LOCATION_PARENT_MASK => 256,
      LOCATION_OTHER_USER_CODE => 512,
      LOCATION_OTHER => 1024);
   for CodeCompletionLocation'Size use 64;

   type CodeCompletionKind is
     (CODE_COMPLETION_KIND_CLASS,
      CODE_COMPLETION_KIND_FUNCTION,
      CODE_COMPLETION_KIND_SIGNAL,
      CODE_COMPLETION_KIND_VARIABLE,
      CODE_COMPLETION_KIND_MEMBER,
      CODE_COMPLETION_KIND_ENUM,
      CODE_COMPLETION_KIND_CONSTANT,
      CODE_COMPLETION_KIND_NODE_PATH,
      CODE_COMPLETION_KIND_FILE_PATH,
      CODE_COMPLETION_KIND_PLAIN_TEXT,
      CODE_COMPLETION_KIND_KEYWORD,
      CODE_COMPLETION_KIND_MAX);
   for CodeCompletionKind use
     (CODE_COMPLETION_KIND_CLASS => 0,
      CODE_COMPLETION_KIND_FUNCTION => 1,
      CODE_COMPLETION_KIND_SIGNAL => 2,
      CODE_COMPLETION_KIND_VARIABLE => 3,
      CODE_COMPLETION_KIND_MEMBER => 4,
      CODE_COMPLETION_KIND_ENUM => 5,
      CODE_COMPLETION_KIND_CONSTANT => 6,
      CODE_COMPLETION_KIND_NODE_PATH => 7,
      CODE_COMPLETION_KIND_FILE_PATH => 8,
      CODE_COMPLETION_KIND_PLAIN_TEXT => 9,
      CODE_COMPLETION_KIND_KEYWORD => 10,
      CODE_COMPLETION_KIND_MAX => 11);
   for CodeCompletionKind'Size use 64;

   --  A new ScriptLanguageExtension, like ScriptLanguageExtension.new () in GDScript.
   function Create return ScriptLanguageExtension'Class;

   --  Make Extended, an Ada type derived from ScriptLanguageExtension, a new Godot class named Name. Give the
   --  procedures that override Godot's virtual methods (Ready => My_Ready'Access...); leave out the others.
   --  Instantiate at library level, and call Register when your library initializes at the Scene level (on the
   --  main thread).
   --  Runs_In_Editor: run the class's code in the editor too, as GDScript's @tool does.
   generic
      type Extended is new Godot.ScriptLanguageExtension.ScriptLanguageExtension with private;
      Name : Standard.String;
      Runs_In_Editor : Boolean := False;
      --  Every notification the object receives, as _notification in GDScript: What is one of the
      --  NOTIFICATION_ constants of this class and its ancestors, such as NOTIFICATION_READY.
      Notification : access procedure (Self : in out Extended; What : Integer) := null;
      Get_Name :
        access function
          (Self : in out Extended)
          return Godot.GString := null;
      Init :
        access procedure
          (Self : in out Extended) := null;
      Get_Type :
        access function
          (Self : in out Extended)
          return Godot.GString := null;
      Get_Extension :
        access function
          (Self : in out Extended)
          return Godot.GString := null;
      Finish :
        access procedure
          (Self : in out Extended) := null;
      Get_Reserved_Words :
        access function
          (Self : in out Extended)
          return Godot.PackedStringArray := null;
      Is_Control_Flow_Keyword :
        access function
          (Self    : in out Extended;
           Keyword : Godot.GString)
          return Boolean := null;
      Get_Comment_Delimiters :
        access function
          (Self : in out Extended)
          return Godot.PackedStringArray := null;
      Get_Doc_Comment_Delimiters :
        access function
          (Self : in out Extended)
          return Godot.PackedStringArray := null;
      Get_String_Delimiters :
        access function
          (Self : in out Extended)
          return Godot.PackedStringArray := null;
      Make_Template :
        access function
          (Self            : in out Extended;
           Template        : Godot.GString;
           Class_Name      : Godot.GString;
           Base_Class_Name : Godot.GString)
          return Godot.Script.Script'Class := null;
      Get_Built_In_Templates :
        access function
          (Self   : in out Extended;
           Object : Godot.StringName)
          return Godot.GArray := null;
      Is_Using_Templates :
        access function
          (Self : in out Extended)
          return Boolean := null;
      Validate :
        access function
          (Self                : in out Extended;
           Script              : Godot.GString;
           Path                : Godot.GString;
           Validate_Functions  : Boolean;
           Validate_Errors     : Boolean;
           Validate_Warnings   : Boolean;
           Validate_Safe_Lines : Boolean)
          return Godot.Dictionary := null;
      Validate_Path :
        access function
          (Self : in out Extended;
           Path : Godot.GString)
          return Godot.GString := null;
      Create_Script :
        access function
          (Self : in out Extended)
          return Godot.Object.Object'Class := null;
      Has_Named_Classes :
        access function
          (Self : in out Extended)
          return Boolean := null;
      Get_Recognized_Extensions :
        access function
          (Self : in out Extended)
          return Godot.PackedStringArray := null;
      Supports_Builtin_Mode :
        access function
          (Self : in out Extended)
          return Boolean := null;
      Supports_Documentation :
        access function
          (Self : in out Extended)
          return Boolean := null;
      Can_Inherit_From_File :
        access function
          (Self : in out Extended)
          return Boolean := null;
      Find_Function :
        access function
          (Self           : in out Extended;
           Function_Value : Godot.GString;
           Code           : Godot.GString)
          return Integer := null;
      Make_Function :
        access function
          (Self          : in out Extended;
           Class_Name    : Godot.GString;
           Function_Name : Godot.GString;
           Function_Args : Godot.PackedStringArray)
          return Godot.GString := null;
      Can_Make_Function :
        access function
          (Self : in out Extended)
          return Boolean := null;
      Open_In_External_Editor :
        access function
          (Self         : in out Extended;
           Script_Value : Godot.Script.Script'Class;
           Line         : Integer;
           Column       : Integer)
          return Godot.Global_Scope.Error := null;
      Overrides_External_Editor :
        access function
          (Self : in out Extended)
          return Boolean := null;
      Preferred_File_Name_Casing :
        access function
          (Self : in out Extended)
          return Godot.ScriptLanguage.ScriptNameCasing := null;
      Complete_Code :
        access function
          (Self  : in out Extended;
           Code  : Godot.GString;
           Path  : Godot.GString;
           Owner : Godot.Object.Object'Class)
          return Godot.Dictionary := null;
      Lookup_Code :
        access function
          (Self   : in out Extended;
           Code   : Godot.GString;
           Symbol : Godot.GString;
           Path   : Godot.GString;
           Owner  : Godot.Object.Object'Class)
          return Godot.Dictionary := null;
      Auto_Indent_Code :
        access function
          (Self      : in out Extended;
           Code      : Godot.GString;
           From_Line : Integer;
           To_Line   : Integer)
          return Godot.GString := null;
      Add_Global_Constant :
        access procedure
          (Self  : in out Extended;
           Name  : Godot.StringName;
           Value : Godot.Variant) := null;
      Add_Named_Global_Constant :
        access procedure
          (Self  : in out Extended;
           Name  : Godot.StringName;
           Value : Godot.Variant) := null;
      Remove_Named_Global_Constant :
        access procedure
          (Self : in out Extended;
           Name : Godot.StringName) := null;
      Thread_Enter :
        access procedure
          (Self : in out Extended) := null;
      Thread_Exit :
        access procedure
          (Self : in out Extended) := null;
      Debug_Get_Error :
        access function
          (Self : in out Extended)
          return Godot.GString := null;
      Debug_Get_Stack_Level_Count :
        access function
          (Self : in out Extended)
          return Integer := null;
      Debug_Get_Stack_Level_Line :
        access function
          (Self  : in out Extended;
           Level : Integer)
          return Integer := null;
      Debug_Get_Stack_Level_Function :
        access function
          (Self  : in out Extended;
           Level : Integer)
          return Godot.GString := null;
      Debug_Get_Stack_Level_Source :
        access function
          (Self  : in out Extended;
           Level : Integer)
          return Godot.GString := null;
      Debug_Get_Stack_Level_Locals :
        access function
          (Self         : in out Extended;
           Level        : Integer;
           Max_Subitems : Integer;
           Max_Depth    : Integer)
          return Godot.Dictionary := null;
      Debug_Get_Stack_Level_Members :
        access function
          (Self         : in out Extended;
           Level        : Integer;
           Max_Subitems : Integer;
           Max_Depth    : Integer)
          return Godot.Dictionary := null;
      Debug_Get_Stack_Level_Instance :
        access function
          (Self  : in out Extended;
           Level : Integer)
          return System.Address := null;
      Debug_Get_Globals :
        access function
          (Self         : in out Extended;
           Max_Subitems : Integer;
           Max_Depth    : Integer)
          return Godot.Dictionary := null;
      Debug_Parse_Stack_Level_Expression :
        access function
          (Self         : in out Extended;
           Level        : Integer;
           Expression   : Godot.GString;
           Max_Subitems : Integer;
           Max_Depth    : Integer)
          return Godot.GString := null;
      Debug_Get_Current_Stack_Info :
        access function
          (Self : in out Extended)
          return Godot.GArray := null;
      Reload_All_Scripts :
        access procedure
          (Self : in out Extended) := null;
      Reload_Scripts :
        access procedure
          (Self        : in out Extended;
           Scripts     : Godot.GArray;
           Soft_Reload : Boolean) := null;
      Reload_Tool_Script :
        access procedure
          (Self         : in out Extended;
           Script_Value : Godot.Script.Script'Class;
           Soft_Reload  : Boolean) := null;
      Get_Public_Functions :
        access function
          (Self : in out Extended)
          return Godot.GArray := null;
      Get_Public_Constants :
        access function
          (Self : in out Extended)
          return Godot.Dictionary := null;
      Get_Public_Annotations :
        access function
          (Self : in out Extended)
          return Godot.GArray := null;
      Profiling_Start :
        access procedure
          (Self : in out Extended) := null;
      Profiling_Stop :
        access procedure
          (Self : in out Extended) := null;
      Profiling_Set_Save_Native_Calls :
        access procedure
          (Self   : in out Extended;
           Enable : Boolean) := null;
      Profiling_Get_Accumulated_Data :
        access function
          (Self       : in out Extended;
           Info_Array : System.Address;
           Info_Max   : Integer)
          return Integer := null;
      Profiling_Get_Frame_Data :
        access function
          (Self       : in out Extended;
           Info_Array : System.Address;
           Info_Max   : Integer)
          return Integer := null;
      Frame :
        access procedure
          (Self : in out Extended) := null;
      Handles_Global_Class_Type :
        access function
          (Self       : in out Extended;
           Type_Value : Godot.GString)
          return Boolean := null;
      Get_Global_Class_Name :
        access function
          (Self : in out Extended;
           Path : Godot.GString)
          return Godot.Dictionary := null;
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

      --  Typed methods, properties and signals: Ada values instead of Variants, named once, where you
      --  instantiate. Instantiate at library level, before Register runs (as the package elaborates):
      --  Register adds every one to the class, in the order they were instantiated. Nothing else need name
      --  the instance: with Unreferenced says so, and keeps GNAT from warning that it is not referenced.
      --
      --     function Jump (Self : in out Player; Height : Long_Float) return Boolean;
      --     package Jump_Method is new Player_Class.Function_1
      --       (Long_Float, Boolean, Jump, "jump", "height") with Unreferenced;
      --     function Speed (Self : Player) return Long_Float is (Self.Speed);
      --     procedure Set_Speed (Self : in out Player; Value : Long_Float);
      --     package Speed_Property is new Player_Class.Property
      --       (Long_Float, Speed, Set_Speed, "speed") with Unreferenced;
      --     package Landed is new Player_Class.Signal_1 (Long_Float, "landed", "speed");
      --     ...  Landed.Emit (Self, 3.5);
      --
      --  Each Ada type needs From_Variant, To_Variant and Kind_Of (its Variant_Type), which default to the ones
      --  visible where you instantiate: Godot has them for Boolean, Long_Long_Integer, Long_Float, String,
      --  Variant (any value) and every built-in; instantiate Godot.Object_Values for an engine class.
      --  More than 4 arguments, defaults and static methods take Add_Method and its kin.

      --  The property Property_Name, read by Get and written by Set, as @export does in GDScript; Hint and
      --  Hint_String refine how the editor edits it (PROPERTY_HINT_RANGE with "0,100,1").
      generic
         type Value (<>) is private;
         with function Get (Self : Extended) return Value;
         with procedure Set (Self : in out Extended; Item : Value);
         Property_Name : Standard.String;
         Hint          : Godot.Global_Scope.PropertyHint := Godot.Global_Scope.PROPERTY_HINT_NONE;
         Hint_String   : Standard.String := "";
         Usage         : Godot.Global_Scope.PropertyUsageFlags := Godot.Global_Scope.PROPERTY_USAGE_DEFAULT;
         with function To_Variant (Item : Value) return Godot.Variant is <>;
         with function From_Variant (Item : Godot.Variant) return Value is <>;
         with function Kind_Of (Item : access Value) return Godot.Variant_Type is <>;
      package Property is
      private
         procedure Add_To_Class;
      end Property;

      --  The property Property_Name, read by Get, shown read-only in the inspector, as @export does in GDScript; Hint
      --  and
      --  Hint_String refine how the editor edits it (PROPERTY_HINT_RANGE with "0,100,1").
      generic
         type Value (<>) is private;
         with function Get (Self : Extended) return Value;
         Property_Name : Standard.String;
         Hint          : Godot.Global_Scope.PropertyHint := Godot.Global_Scope.PROPERTY_HINT_NONE;
         Hint_String   : Standard.String := "";
         Usage         : Godot.Global_Scope.PropertyUsageFlags :=
           Godot.Global_Scope."or" (Godot.Global_Scope.PROPERTY_USAGE_EDITOR,
           Godot.Global_Scope.PROPERTY_USAGE_READ_ONLY);
         with function To_Variant (Item : Value) return Godot.Variant is <>;
         with function Kind_Of (Item : access Value) return Godot.Variant_Type is <>;
      package Read_Only_Property is
      private
         procedure Add_To_Class;
      end Read_Only_Property;

      generic
         type Result_Type (<>) is private;
         with function Call (Self : in out Extended) return Result_Type;
         Method_Name : Standard.String;
         with function To_Variant (Item : Result_Type) return Godot.Variant is <>;
         with function Kind_Of (Item : access Result_Type) return Godot.Variant_Type is <>;
      package Function_0 is
      private
         procedure Add_To_Class;
      end Function_0;

      generic
         type Argument_1 (<>) is private;
         type Result_Type (<>) is private;
         with function Call (Self : in out Extended; Item_1 : Argument_1) return Result_Type;
         Method_Name : Standard.String;
         Name_1 : Standard.String := "arg_1";
         with function From_Variant (Item : Godot.Variant) return Argument_1 is <>;
         with function Kind_Of (Item : access Argument_1) return Godot.Variant_Type is <>;
         with function To_Variant (Item : Result_Type) return Godot.Variant is <>;
         with function Kind_Of (Item : access Result_Type) return Godot.Variant_Type is <>;
      package Function_1 is
      private
         procedure Add_To_Class;
      end Function_1;

      generic
         type Argument_1 (<>) is private;
         type Argument_2 (<>) is private;
         type Result_Type (<>) is private;
         with function Call (Self : in out Extended; Item_1 : Argument_1; Item_2 : Argument_2) return Result_Type;
         Method_Name : Standard.String;
         Name_1 : Standard.String := "arg_1";
         Name_2 : Standard.String := "arg_2";
         with function From_Variant (Item : Godot.Variant) return Argument_1 is <>;
         with function Kind_Of (Item : access Argument_1) return Godot.Variant_Type is <>;
         with function From_Variant (Item : Godot.Variant) return Argument_2 is <>;
         with function Kind_Of (Item : access Argument_2) return Godot.Variant_Type is <>;
         with function To_Variant (Item : Result_Type) return Godot.Variant is <>;
         with function Kind_Of (Item : access Result_Type) return Godot.Variant_Type is <>;
      package Function_2 is
      private
         procedure Add_To_Class;
      end Function_2;

      generic
         type Argument_1 (<>) is private;
         type Argument_2 (<>) is private;
         type Argument_3 (<>) is private;
         type Result_Type (<>) is private;
         with function Call
           (Self : in out Extended; Item_1 : Argument_1; Item_2 : Argument_2; Item_3 : Argument_3) return Result_Type;
         Method_Name : Standard.String;
         Name_1 : Standard.String := "arg_1";
         Name_2 : Standard.String := "arg_2";
         Name_3 : Standard.String := "arg_3";
         with function From_Variant (Item : Godot.Variant) return Argument_1 is <>;
         with function Kind_Of (Item : access Argument_1) return Godot.Variant_Type is <>;
         with function From_Variant (Item : Godot.Variant) return Argument_2 is <>;
         with function Kind_Of (Item : access Argument_2) return Godot.Variant_Type is <>;
         with function From_Variant (Item : Godot.Variant) return Argument_3 is <>;
         with function Kind_Of (Item : access Argument_3) return Godot.Variant_Type is <>;
         with function To_Variant (Item : Result_Type) return Godot.Variant is <>;
         with function Kind_Of (Item : access Result_Type) return Godot.Variant_Type is <>;
      package Function_3 is
      private
         procedure Add_To_Class;
      end Function_3;

      generic
         type Argument_1 (<>) is private;
         type Argument_2 (<>) is private;
         type Argument_3 (<>) is private;
         type Argument_4 (<>) is private;
         type Result_Type (<>) is private;
         with function Call
           (Self :
             in out Extended; Item_1 :
             Argument_1; Item_2 : Argument_2; Item_3 : Argument_3; Item_4 : Argument_4) return Result_Type;
         Method_Name : Standard.String;
         Name_1 : Standard.String := "arg_1";
         Name_2 : Standard.String := "arg_2";
         Name_3 : Standard.String := "arg_3";
         Name_4 : Standard.String := "arg_4";
         with function From_Variant (Item : Godot.Variant) return Argument_1 is <>;
         with function Kind_Of (Item : access Argument_1) return Godot.Variant_Type is <>;
         with function From_Variant (Item : Godot.Variant) return Argument_2 is <>;
         with function Kind_Of (Item : access Argument_2) return Godot.Variant_Type is <>;
         with function From_Variant (Item : Godot.Variant) return Argument_3 is <>;
         with function Kind_Of (Item : access Argument_3) return Godot.Variant_Type is <>;
         with function From_Variant (Item : Godot.Variant) return Argument_4 is <>;
         with function Kind_Of (Item : access Argument_4) return Godot.Variant_Type is <>;
         with function To_Variant (Item : Result_Type) return Godot.Variant is <>;
         with function Kind_Of (Item : access Result_Type) return Godot.Variant_Type is <>;
      package Function_4 is
      private
         procedure Add_To_Class;
      end Function_4;

      generic
         with procedure Call (Self : in out Extended);
         Method_Name : Standard.String;
      package Procedure_0 is
      private
         procedure Add_To_Class;
      end Procedure_0;

      generic
         type Argument_1 (<>) is private;
         with procedure Call (Self : in out Extended; Item_1 : Argument_1);
         Method_Name : Standard.String;
         Name_1 : Standard.String := "arg_1";
         with function From_Variant (Item : Godot.Variant) return Argument_1 is <>;
         with function Kind_Of (Item : access Argument_1) return Godot.Variant_Type is <>;
      package Procedure_1 is
      private
         procedure Add_To_Class;
      end Procedure_1;

      generic
         type Argument_1 (<>) is private;
         type Argument_2 (<>) is private;
         with procedure Call (Self : in out Extended; Item_1 : Argument_1; Item_2 : Argument_2);
         Method_Name : Standard.String;
         Name_1 : Standard.String := "arg_1";
         Name_2 : Standard.String := "arg_2";
         with function From_Variant (Item : Godot.Variant) return Argument_1 is <>;
         with function Kind_Of (Item : access Argument_1) return Godot.Variant_Type is <>;
         with function From_Variant (Item : Godot.Variant) return Argument_2 is <>;
         with function Kind_Of (Item : access Argument_2) return Godot.Variant_Type is <>;
      package Procedure_2 is
      private
         procedure Add_To_Class;
      end Procedure_2;

      generic
         type Argument_1 (<>) is private;
         type Argument_2 (<>) is private;
         type Argument_3 (<>) is private;
         with procedure Call (Self : in out Extended; Item_1 : Argument_1; Item_2 : Argument_2; Item_3 : Argument_3);
         Method_Name : Standard.String;
         Name_1 : Standard.String := "arg_1";
         Name_2 : Standard.String := "arg_2";
         Name_3 : Standard.String := "arg_3";
         with function From_Variant (Item : Godot.Variant) return Argument_1 is <>;
         with function Kind_Of (Item : access Argument_1) return Godot.Variant_Type is <>;
         with function From_Variant (Item : Godot.Variant) return Argument_2 is <>;
         with function Kind_Of (Item : access Argument_2) return Godot.Variant_Type is <>;
         with function From_Variant (Item : Godot.Variant) return Argument_3 is <>;
         with function Kind_Of (Item : access Argument_3) return Godot.Variant_Type is <>;
      package Procedure_3 is
      private
         procedure Add_To_Class;
      end Procedure_3;

      generic
         type Argument_1 (<>) is private;
         type Argument_2 (<>) is private;
         type Argument_3 (<>) is private;
         type Argument_4 (<>) is private;
         with procedure Call
           (Self : in out Extended; Item_1 : Argument_1; Item_2 : Argument_2; Item_3 : Argument_3; Item_4 : Argument_4);
         Method_Name : Standard.String;
         Name_1 : Standard.String := "arg_1";
         Name_2 : Standard.String := "arg_2";
         Name_3 : Standard.String := "arg_3";
         Name_4 : Standard.String := "arg_4";
         with function From_Variant (Item : Godot.Variant) return Argument_1 is <>;
         with function Kind_Of (Item : access Argument_1) return Godot.Variant_Type is <>;
         with function From_Variant (Item : Godot.Variant) return Argument_2 is <>;
         with function Kind_Of (Item : access Argument_2) return Godot.Variant_Type is <>;
         with function From_Variant (Item : Godot.Variant) return Argument_3 is <>;
         with function Kind_Of (Item : access Argument_3) return Godot.Variant_Type is <>;
         with function From_Variant (Item : Godot.Variant) return Argument_4 is <>;
         with function Kind_Of (Item : access Argument_4) return Godot.Variant_Type is <>;
      package Procedure_4 is
      private
         procedure Add_To_Class;
      end Procedure_4;

      --  A signal of the class, as the signal keyword in GDScript. Emit raises Godot_Error if Godot
      --  refuses it (connecting and emitting is Godot.Object's Connect and so on).

      generic
         Signal_Name : Standard.String;
      package Signal_0 is
         procedure Emit (Self : Extended);
      private
         procedure Add_To_Class;
      end Signal_0;

      generic
         type Argument_1 (<>) is private;
         Signal_Name : Standard.String;
         Name_1 : Standard.String := "arg_1";
         with function To_Variant (Item : Argument_1) return Godot.Variant is <>;
         with function Kind_Of (Item : access Argument_1) return Godot.Variant_Type is <>;
      package Signal_1 is
         procedure Emit (Self : Extended; Item_1 : Argument_1);
      private
         procedure Add_To_Class;
      end Signal_1;

      generic
         type Argument_1 (<>) is private;
         type Argument_2 (<>) is private;
         Signal_Name : Standard.String;
         Name_1 : Standard.String := "arg_1";
         Name_2 : Standard.String := "arg_2";
         with function To_Variant (Item : Argument_1) return Godot.Variant is <>;
         with function Kind_Of (Item : access Argument_1) return Godot.Variant_Type is <>;
         with function To_Variant (Item : Argument_2) return Godot.Variant is <>;
         with function Kind_Of (Item : access Argument_2) return Godot.Variant_Type is <>;
      package Signal_2 is
         procedure Emit (Self : Extended; Item_1 : Argument_1; Item_2 : Argument_2);
      private
         procedure Add_To_Class;
      end Signal_2;

      generic
         type Argument_1 (<>) is private;
         type Argument_2 (<>) is private;
         type Argument_3 (<>) is private;
         Signal_Name : Standard.String;
         Name_1 : Standard.String := "arg_1";
         Name_2 : Standard.String := "arg_2";
         Name_3 : Standard.String := "arg_3";
         with function To_Variant (Item : Argument_1) return Godot.Variant is <>;
         with function Kind_Of (Item : access Argument_1) return Godot.Variant_Type is <>;
         with function To_Variant (Item : Argument_2) return Godot.Variant is <>;
         with function Kind_Of (Item : access Argument_2) return Godot.Variant_Type is <>;
         with function To_Variant (Item : Argument_3) return Godot.Variant is <>;
         with function Kind_Of (Item : access Argument_3) return Godot.Variant_Type is <>;
      package Signal_3 is
         procedure Emit (Self : Extended; Item_1 : Argument_1; Item_2 : Argument_2; Item_3 : Argument_3);
      private
         procedure Add_To_Class;
      end Signal_3;

      generic
         type Argument_1 (<>) is private;
         type Argument_2 (<>) is private;
         type Argument_3 (<>) is private;
         type Argument_4 (<>) is private;
         Signal_Name : Standard.String;
         Name_1 : Standard.String := "arg_1";
         Name_2 : Standard.String := "arg_2";
         Name_3 : Standard.String := "arg_3";
         Name_4 : Standard.String := "arg_4";
         with function To_Variant (Item : Argument_1) return Godot.Variant is <>;
         with function Kind_Of (Item : access Argument_1) return Godot.Variant_Type is <>;
         with function To_Variant (Item : Argument_2) return Godot.Variant is <>;
         with function Kind_Of (Item : access Argument_2) return Godot.Variant_Type is <>;
         with function To_Variant (Item : Argument_3) return Godot.Variant is <>;
         with function Kind_Of (Item : access Argument_3) return Godot.Variant_Type is <>;
         with function To_Variant (Item : Argument_4) return Godot.Variant is <>;
         with function Kind_Of (Item : access Argument_4) return Godot.Variant_Type is <>;
      package Signal_4 is
         procedure Emit
           (Self : Extended; Item_1 : Argument_1; Item_2 : Argument_2; Item_3 : Argument_3; Item_4 : Argument_4);
      private
         procedure Add_To_Class;
      end Signal_4;
   end Extension;

private

   --  Tell the runtime about this class, as the package elaborates.
   procedure Register;

end Godot.ScriptLanguageExtension;
