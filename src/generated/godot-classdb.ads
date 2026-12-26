--  GENERATED from extension_api.json by tools/generate.py. DO NOT EDIT.
--  Regenerate with: make generate

with Godot.Callables;
with Godot.Global_Scope;
with Godot.Object;
with Godot.Signals;

package Godot.ClassDB is

   type ClassDB is new Godot.Object.Object with null record;

   type APIType is
     (API_CORE,
      API_EDITOR,
      API_EXTENSION,
      API_EDITOR_EXTENSION,
      API_NONE);
   for APIType use
     (API_CORE => 0,
      API_EDITOR => 1,
      API_EXTENSION => 2,
      API_EDITOR_EXTENSION => 3,
      API_NONE => 4);
   for APIType'Size use 64;

   --  The engine's one instance of this class.
   function Singleton return ClassDB;

   --  A new ClassDB, like ClassDB.new () in GDScript.
   function Create return ClassDB'Class;

   function Get_Class_List (Self : Godot.ClassDB.ClassDB) return Godot.PackedStringArray;

   function Get_Inheriters_From_Class
     (Self  : Godot.ClassDB.ClassDB;
      Class : Godot.StringName) return Godot.PackedStringArray;

   function Get_Parent_Class (Self : Godot.ClassDB.ClassDB; Class : Godot.StringName) return Godot.StringName;

   function Class_Exists (Self : Godot.ClassDB.ClassDB; Class : Godot.StringName) return Boolean;

   function Is_Parent_Class
     (Self     : Godot.ClassDB.ClassDB;
      Class    : Godot.StringName;
      Inherits : Godot.StringName) return Boolean;

   function Can_Instantiate (Self : Godot.ClassDB.ClassDB; Class : Godot.StringName) return Boolean;

   function Instantiate (Self : Godot.ClassDB.ClassDB; Class : Godot.StringName) return Godot.Variant;

   function Class_Get_Api_Type (Self : Godot.ClassDB.ClassDB; Class : Godot.StringName) return Godot.ClassDB.APIType;

   function Class_Has_Signal
     (Self   : Godot.ClassDB.ClassDB;
      Class  : Godot.StringName;
      Signal : Godot.StringName) return Boolean;

   function Class_Get_Signal
     (Self   : Godot.ClassDB.ClassDB;
      Class  : Godot.StringName;
      Signal : Godot.StringName) return Godot.Dictionary;

   --  Godot types: the result is Array[Dictionary].
   function Class_Get_Signal_List
     (Self           : Godot.ClassDB.ClassDB;
      Class          : Godot.StringName;
      No_Inheritance : Boolean := False) return Godot.GArray;

   --  Godot types: the result is Array[Dictionary].
   function Class_Get_Property_List
     (Self           : Godot.ClassDB.ClassDB;
      Class          : Godot.StringName;
      No_Inheritance : Boolean := False) return Godot.GArray;

   function Class_Get_Property_Getter
     (Self     : Godot.ClassDB.ClassDB;
      Class    : Godot.StringName;
      Property : Godot.StringName) return Godot.StringName;

   function Class_Get_Property_Setter
     (Self     : Godot.ClassDB.ClassDB;
      Class    : Godot.StringName;
      Property : Godot.StringName) return Godot.StringName;

   function Class_Get_Property
     (Self         : Godot.ClassDB.ClassDB;
      Object_Value : Godot.Object.Object'Class;
      Property     : Godot.StringName) return Godot.Variant;

   function Class_Set_Property
     (Self         : Godot.ClassDB.ClassDB;
      Object_Value : Godot.Object.Object'Class;
      Property     : Godot.StringName;
      Value        : Godot.Variant) return Godot.Global_Scope.Error;

   --  Class_Set_Property, raising Godot_Error unless the result is OK.
   procedure Class_Set_Property
     (Self         : Godot.ClassDB.ClassDB;
      Object_Value : Godot.Object.Object'Class;
      Property     : Godot.StringName;
      Value        : Godot.Variant);

   function Class_Get_Property_Default_Value
     (Self     : Godot.ClassDB.ClassDB;
      Class    : Godot.StringName;
      Property : Godot.StringName) return Godot.Variant;

   function Class_Has_Method
     (Self           : Godot.ClassDB.ClassDB;
      Class          : Godot.StringName;
      Method         : Godot.StringName;
      No_Inheritance : Boolean := False) return Boolean;

   function Class_Get_Method_Argument_Count
     (Self           : Godot.ClassDB.ClassDB;
      Class          : Godot.StringName;
      Method         : Godot.StringName;
      No_Inheritance : Boolean := False) return Integer;

   --  Godot types: the result is Array[Dictionary].
   function Class_Get_Method_List
     (Self           : Godot.ClassDB.ClassDB;
      Class          : Godot.StringName;
      No_Inheritance : Boolean := False) return Godot.GArray;

   function Class_Call_Static
     (Self      : Godot.ClassDB.ClassDB;
      Class     : Godot.StringName;
      Method    : Godot.StringName;
      Arguments : Godot.Variant_Array := Godot.NO_VARIANTS) return Godot.Variant;

   function Class_Get_Integer_Constant_List
     (Self           : Godot.ClassDB.ClassDB;
      Class          : Godot.StringName;
      No_Inheritance : Boolean := False) return Godot.PackedStringArray;

   function Class_Has_Integer_Constant
     (Self  : Godot.ClassDB.ClassDB;
      Class : Godot.StringName;
      Name  : Godot.StringName) return Boolean;

   function Class_Get_Integer_Constant
     (Self  : Godot.ClassDB.ClassDB;
      Class : Godot.StringName;
      Name  : Godot.StringName) return Long_Long_Integer;

   function Class_Has_Enum
     (Self           : Godot.ClassDB.ClassDB;
      Class          : Godot.StringName;
      Name           : Godot.StringName;
      No_Inheritance : Boolean := False) return Boolean;

   function Class_Get_Enum_List
     (Self           : Godot.ClassDB.ClassDB;
      Class          : Godot.StringName;
      No_Inheritance : Boolean := False) return Godot.PackedStringArray;

   function Class_Get_Enum_Constants
     (Self           : Godot.ClassDB.ClassDB;
      Class          : Godot.StringName;
      Enum           : Godot.StringName;
      No_Inheritance : Boolean := False) return Godot.PackedStringArray;

   function Class_Get_Integer_Constant_Enum
     (Self           : Godot.ClassDB.ClassDB;
      Class          : Godot.StringName;
      Name           : Godot.StringName;
      No_Inheritance : Boolean := False) return Godot.StringName;

   function Is_Class_Enum_Bitfield
     (Self           : Godot.ClassDB.ClassDB;
      Class          : Godot.StringName;
      Enum           : Godot.StringName;
      No_Inheritance : Boolean := False) return Boolean;

   function Is_Class_Enabled (Self : Godot.ClassDB.ClassDB; Class : Godot.StringName) return Boolean;

   function Is_Class_Exposed (Self : Godot.ClassDB.ClassDB; Class : Godot.StringName) return Boolean;

   --  The methods above, called on the Singleton.
   function Get_Class_List return Godot.PackedStringArray;
   function Get_Inheriters_From_Class (Class : Godot.StringName) return Godot.PackedStringArray;
   function Get_Parent_Class (Class : Godot.StringName) return Godot.StringName;
   function Class_Exists (Class : Godot.StringName) return Boolean;
   function Is_Parent_Class (Class : Godot.StringName; Inherits : Godot.StringName) return Boolean;
   function Can_Instantiate (Class : Godot.StringName) return Boolean;
   function Instantiate (Class : Godot.StringName) return Godot.Variant;
   function Class_Get_Api_Type (Class : Godot.StringName) return Godot.ClassDB.APIType;
   function Class_Has_Signal (Class : Godot.StringName; Signal : Godot.StringName) return Boolean;
   function Class_Get_Signal (Class : Godot.StringName; Signal : Godot.StringName) return Godot.Dictionary;
   function Class_Get_Signal_List (Class : Godot.StringName; No_Inheritance : Boolean := False) return Godot.GArray;
   function Class_Get_Property_List (Class : Godot.StringName; No_Inheritance : Boolean := False) return Godot.GArray;
   function Class_Get_Property_Getter (Class : Godot.StringName; Property : Godot.StringName) return Godot.StringName;
   function Class_Get_Property_Setter (Class : Godot.StringName; Property : Godot.StringName) return Godot.StringName;
   function Class_Get_Property
     (Object_Value : Godot.Object.Object'Class;
      Property     : Godot.StringName) return Godot.Variant;
   function Class_Set_Property
     (Object_Value : Godot.Object.Object'Class;
      Property     : Godot.StringName;
      Value        : Godot.Variant) return Godot.Global_Scope.Error;
   procedure Class_Set_Property
     (Object_Value : Godot.Object.Object'Class;
      Property     : Godot.StringName;
      Value        : Godot.Variant);
   function Class_Get_Property_Default_Value
     (Class    : Godot.StringName;
      Property : Godot.StringName) return Godot.Variant;
   function Class_Has_Method
     (Class          : Godot.StringName;
      Method         : Godot.StringName;
      No_Inheritance : Boolean := False) return Boolean;
   function Class_Get_Method_Argument_Count
     (Class          : Godot.StringName;
      Method         : Godot.StringName;
      No_Inheritance : Boolean := False) return Integer;
   function Class_Get_Method_List (Class : Godot.StringName; No_Inheritance : Boolean := False) return Godot.GArray;
   function Class_Call_Static
     (Class     : Godot.StringName;
      Method    : Godot.StringName;
      Arguments : Godot.Variant_Array := Godot.NO_VARIANTS) return Godot.Variant;
   function Class_Get_Integer_Constant_List
     (Class          : Godot.StringName;
      No_Inheritance : Boolean := False) return Godot.PackedStringArray;
   function Class_Has_Integer_Constant (Class : Godot.StringName; Name : Godot.StringName) return Boolean;
   function Class_Get_Integer_Constant (Class : Godot.StringName; Name : Godot.StringName) return Long_Long_Integer;
   function Class_Has_Enum
     (Class          : Godot.StringName;
      Name           : Godot.StringName;
      No_Inheritance : Boolean := False) return Boolean;
   function Class_Get_Enum_List
     (Class          : Godot.StringName;
      No_Inheritance : Boolean := False) return Godot.PackedStringArray;
   function Class_Get_Enum_Constants
     (Class          : Godot.StringName;
      Enum           : Godot.StringName;
      No_Inheritance : Boolean := False) return Godot.PackedStringArray;
   function Class_Get_Integer_Constant_Enum
     (Class          : Godot.StringName;
      Name           : Godot.StringName;
      No_Inheritance : Boolean := False) return Godot.StringName;
   function Is_Class_Enum_Bitfield
     (Class          : Godot.StringName;
      Enum           : Godot.StringName;
      No_Inheritance : Boolean := False) return Boolean;
   function Is_Class_Enabled (Class : Godot.StringName) return Boolean;
   function Is_Class_Exposed (Class : Godot.StringName) return Boolean;

   --  Make Extended, an Ada type derived from ClassDB, a new Godot class named Name. Give the procedures that
   --  override Godot's virtual methods (Ready => My_Ready'Access...); leave out the others. Instantiate at
   --  library level, and call Register when your library initializes at the Scene level (on the main thread).
   --  Runs_In_Editor: run the class's code in the editor too, as GDScript's @tool does.
   generic
      type Extended is new Godot.ClassDB.ClassDB with private;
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

end Godot.ClassDB;
