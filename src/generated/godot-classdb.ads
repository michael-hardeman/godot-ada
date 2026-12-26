--  GENERATED from extension_api.json by tools/generate.py. DO NOT EDIT.
--  Regenerate with: make generate

with Godot.Callables;
with Godot.Classes;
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

      package Shared is new Godot.Classes (Extended, Name, "ClassDB", Runs_In_Editor, Notification);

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

end Godot.ClassDB;
