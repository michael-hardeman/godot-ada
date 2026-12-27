--  GENERATED from extension_api.json by tools/generate.py. DO NOT EDIT.
--  Regenerate with: make generate

with Godot.Callables;
with Godot.Classes;
with Godot.Global_Scope;
with Godot.Object;
with Godot.Properties;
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
      --  The option is local to the location of the code completion query - e.g. a local variable. Subsequent
      --  value of location represent options from the outer class, the exact value represent how far they are
      --  (in terms of inner classes).
     (LOCATION_LOCAL,
      --  The option is from the containing class or a parent class, relative to the location of the code
      --  completion query. Perform a bitwise OR with the class depth (e.g. 0 for the local class, 1 for the
      --  parent, 2 for the grandparent, etc.) to store the depth of an option in the class or a parent class.
      LOCATION_PARENT_MASK,
      --  The option is from user code which is not local and not in a derived class (e.g. Autoload
      --  Singletons).
      LOCATION_OTHER_USER_CODE,
      --  The option is from other engine code, not covered by the other enum constants - e.g. built-in
      --  classes.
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
      --  Returns the line where the function is defined in the code, or -1 if the function is not present.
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
      --  Returns the source associated with a given debug stack position.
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
      --  Reloads all Scripts from disk and the specifics of how that happens is ScriptLanguageExtension
      --  specific.
      --  Soft_Reload is always true.
      Reload_Scripts :
        access procedure
          (Self        : in out Extended;
           Scripts     : Godot.GArray;
           Soft_Reload : Boolean) := null;
      --  Reloads the given Script from disk and the specifics of how that happens is ScriptLanguageExtension
      --  specific.
      --  Soft_Reload is always true.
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

      package Shared is new Godot.Classes
        (Extended, Name, "ScriptLanguageExtension", Runs_In_Editor, Notification, Is_Abstract, Is_Virtual, Icon, Image,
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

end Godot.ScriptLanguageExtension;
