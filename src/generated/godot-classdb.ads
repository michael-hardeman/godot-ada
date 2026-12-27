--  GENERATED from extension_api.json by tools/generate.py. DO NOT EDIT.
--  Regenerate with: make generate

with Godot.Callables;
with Godot.Classes;
with Godot.Global_Scope;
with Godot.Object;
with Godot.Properties;
with Godot.Signals;

package Godot.ClassDB is

   --  A class information repository.
   --
   --  Provides access to metadata stored for every available engine class.
   --  Note: Script-defined classes with class_name are not part of ClassDB, so they will not return reflection
   --  data such as a method or property list. However, GDExtension-defined classes are part of ClassDB, so they
   --  will return reflection data.
   type ClassDB is new Godot.Object.Object with null record;

   type APIType is
      --  Native Core class type.
     (API_CORE,
      --  Native Editor class type.
      API_EDITOR,
      --  GDExtension class type.
      API_EXTENSION,
      --  GDExtension Editor class type.
      API_EDITOR_EXTENSION,
      --  Unknown class type.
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

   --  Returns the names of all engine classes available.
   --  Note: Script-defined classes with class_name are not included in this list. Use
   --  ProjectSettings.Get_Global_Class_List to get a list of script-defined classes instead.
   function Get_Class_List (Self : Godot.ClassDB.ClassDB) return Godot.PackedStringArray;

   --  Returns the names of all engine classes that directly or indirectly inherit from Class.
   function Get_Inheriters_From_Class
     (Self  : Godot.ClassDB.ClassDB;
      Class : Godot.StringName) return Godot.PackedStringArray;

   --  Returns the parent class of Class.
   function Get_Parent_Class (Self : Godot.ClassDB.ClassDB; Class : Godot.StringName) return Godot.StringName;

   --  Returns whether the specified Class is available or not.
   function Class_Exists (Self : Godot.ClassDB.ClassDB; Class : Godot.StringName) return Boolean;

   --  Returns whether Inherits is an ancestor of Class or not.
   function Is_Parent_Class
     (Self     : Godot.ClassDB.ClassDB;
      Class    : Godot.StringName;
      Inherits : Godot.StringName) return Boolean;

   --  Returns true if objects can be instantiated from the specified Class, otherwise returns false.
   function Can_Instantiate (Self : Godot.ClassDB.ClassDB; Class : Godot.StringName) return Boolean;

   --  Creates an instance of Class.
   function Instantiate (Self : Godot.ClassDB.ClassDB; Class : Godot.StringName) return Godot.Variant;

   --  Returns the API type of the specified Class.
   function Class_Get_Api_Type (Self : Godot.ClassDB.ClassDB; Class : Godot.StringName) return Godot.ClassDB.APIType;

   --  Returns whether Class or its ancestry has a signal called Signal or not.
   function Class_Has_Signal
     (Self   : Godot.ClassDB.ClassDB;
      Class  : Godot.StringName;
      Signal : Godot.StringName) return Boolean;

   --  Returns the Signal data of Class or its ancestry. The returned value is a Dictionary with the following
   --  keys: args, default_args, flags, id, name, return: (class_name, hint, hint_string, name, type, usage).
   function Class_Get_Signal
     (Self   : Godot.ClassDB.ClassDB;
      Class  : Godot.StringName;
      Signal : Godot.StringName) return Godot.Dictionary;

   --  Returns an array with all the signals of Class or its ancestry if No_Inheritance is false. Every element
   --  of the array is a Dictionary as described in Class_Get_Signal.
   --  Godot types: the result is Array[Dictionary].
   function Class_Get_Signal_List
     (Self           : Godot.ClassDB.ClassDB;
      Class          : Godot.StringName;
      No_Inheritance : Boolean := False) return Godot.GArray;

   --  Returns an array with all the properties of Class or its ancestry if No_Inheritance is false.
   --  Godot types: the result is Array[Dictionary].
   function Class_Get_Property_List
     (Self           : Godot.ClassDB.ClassDB;
      Class          : Godot.StringName;
      No_Inheritance : Boolean := False) return Godot.GArray;

   --  Returns the getter method name of Property of Class.
   function Class_Get_Property_Getter
     (Self     : Godot.ClassDB.ClassDB;
      Class    : Godot.StringName;
      Property : Godot.StringName) return Godot.StringName;

   --  Returns the setter method name of Property of Class.
   function Class_Get_Property_Setter
     (Self     : Godot.ClassDB.ClassDB;
      Class    : Godot.StringName;
      Property : Godot.StringName) return Godot.StringName;

   --  Returns the value of Property of Object or its ancestry.
   function Class_Get_Property
     (Self         : Godot.ClassDB.ClassDB;
      Object_Value : Godot.Object.Object'Class;
      Property     : Godot.StringName) return Godot.Variant;

   --  Sets Property value of Object to Value.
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

   --  Returns the default value of Property of Class or its ancestor classes.
   function Class_Get_Property_Default_Value
     (Self     : Godot.ClassDB.ClassDB;
      Class    : Godot.StringName;
      Property : Godot.StringName) return Godot.Variant;

   --  Returns whether Class (or its ancestry if No_Inheritance is false) has a method called Method or not.
   function Class_Has_Method
     (Self           : Godot.ClassDB.ClassDB;
      Class          : Godot.StringName;
      Method         : Godot.StringName;
      No_Inheritance : Boolean := False) return Boolean;

   --  Returns the number of arguments of the method Method of Class or its ancestry if No_Inheritance is false.
   function Class_Get_Method_Argument_Count
     (Self           : Godot.ClassDB.ClassDB;
      Class          : Godot.StringName;
      Method         : Godot.StringName;
      No_Inheritance : Boolean := False) return Integer;

   --  Returns an array with all the methods of Class or its ancestry if No_Inheritance is false. Every element
   --  of the array is a Dictionary with the following keys: args, default_args, flags, id, name, return:
   --  (class_name, hint, hint_string, name, type, usage).
   --  Note: In exported release builds the debug info is not available, so the returned dictionaries will
   --  contain only method names.
   --  Godot types: the result is Array[Dictionary].
   function Class_Get_Method_List
     (Self           : Godot.ClassDB.ClassDB;
      Class          : Godot.StringName;
      No_Inheritance : Boolean := False) return Godot.GArray;

   --  Calls a static method on a class.
   function Class_Call_Static
     (Self      : Godot.ClassDB.ClassDB;
      Class     : Godot.StringName;
      Method    : Godot.StringName;
      Arguments : Godot.Variant_Array := Godot.NO_VARIANTS) return Godot.Variant;

   --  Returns an array with the names all the integer constants of Class or its ancestry.
   function Class_Get_Integer_Constant_List
     (Self           : Godot.ClassDB.ClassDB;
      Class          : Godot.StringName;
      No_Inheritance : Boolean := False) return Godot.PackedStringArray;

   --  Returns whether Class or its ancestry has an integer constant called Name or not.
   function Class_Has_Integer_Constant
     (Self  : Godot.ClassDB.ClassDB;
      Class : Godot.StringName;
      Name  : Godot.StringName) return Boolean;

   --  Returns the value of the integer constant Name of Class or its ancestry. Always returns 0 when the
   --  constant could not be found.
   function Class_Get_Integer_Constant
     (Self  : Godot.ClassDB.ClassDB;
      Class : Godot.StringName;
      Name  : Godot.StringName) return Long_Long_Integer;

   --  Returns whether Class or its ancestry has an enum called Name or not.
   function Class_Has_Enum
     (Self           : Godot.ClassDB.ClassDB;
      Class          : Godot.StringName;
      Name           : Godot.StringName;
      No_Inheritance : Boolean := False) return Boolean;

   --  Returns an array with all the enums of Class or its ancestry.
   function Class_Get_Enum_List
     (Self           : Godot.ClassDB.ClassDB;
      Class          : Godot.StringName;
      No_Inheritance : Boolean := False) return Godot.PackedStringArray;

   --  Returns an array with all the keys in Enum of Class or its ancestry.
   function Class_Get_Enum_Constants
     (Self           : Godot.ClassDB.ClassDB;
      Class          : Godot.StringName;
      Enum           : Godot.StringName;
      No_Inheritance : Boolean := False) return Godot.PackedStringArray;

   --  Returns which enum the integer constant Name of Class or its ancestry belongs to.
   function Class_Get_Integer_Constant_Enum
     (Self           : Godot.ClassDB.ClassDB;
      Class          : Godot.StringName;
      Name           : Godot.StringName;
      No_Inheritance : Boolean := False) return Godot.StringName;

   --  Returns whether Class (or its ancestor classes if No_Inheritance is false) has an enum called Enum that is
   --  a bitfield.
   function Is_Class_Enum_Bitfield
     (Self           : Godot.ClassDB.ClassDB;
      Class          : Godot.StringName;
      Enum           : Godot.StringName;
      No_Inheritance : Boolean := False) return Boolean;

   --  Returns whether this Class is enabled or not.
   function Is_Class_Enabled (Self : Godot.ClassDB.ClassDB; Class : Godot.StringName) return Boolean;

   --  Returns whether this Class is exposed or not.
   --  Godot uses internal and platform specific classes at run time. ClassDB is able to work with those and
   --  lists them like any other class. This method can be used to filter them out if your use-case requires it.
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
        (Extended, Name, "ClassDB", Runs_In_Editor, Notification, Is_Abstract, Is_Virtual, Icon, Image,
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

end Godot.ClassDB;
