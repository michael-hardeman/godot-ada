--  GENERATED from extension_api.json by tools/generate.py. DO NOT EDIT.
--  Regenerate with: make generate

with Godot.Global_Scope;
with Godot.Object;
with Godot.Script;
with Godot.ScriptLanguage;
with Godot.ScriptLanguageExtension;
with System;

--  Calls from the engine to the Ada procedures overriding the virtual methods of ScriptLanguageExtension.
package Godot.Virtuals.ScriptLanguageExtension is

   pragma Warnings (Off, "unit*is not referenced");

   generic
      type Extended is new Godot.ScriptLanguageExtension.ScriptLanguageExtension with private;
      Callback :
        access function
          (Self : in out Extended)
          return Godot.GString;
   procedure Get_Name (Instance, Arguments, Result : System.Address);

   generic
      type Extended is new Godot.ScriptLanguageExtension.ScriptLanguageExtension with private;
      Callback :
        access procedure
          (Self : in out Extended);
   procedure Init (Instance, Arguments, Result : System.Address);

   generic
      type Extended is new Godot.ScriptLanguageExtension.ScriptLanguageExtension with private;
      Callback :
        access function
          (Self : in out Extended)
          return Godot.GString;
   procedure Get_Type (Instance, Arguments, Result : System.Address);

   generic
      type Extended is new Godot.ScriptLanguageExtension.ScriptLanguageExtension with private;
      Callback :
        access function
          (Self : in out Extended)
          return Godot.GString;
   procedure Get_Extension (Instance, Arguments, Result : System.Address);

   generic
      type Extended is new Godot.ScriptLanguageExtension.ScriptLanguageExtension with private;
      Callback :
        access procedure
          (Self : in out Extended);
   procedure Finish (Instance, Arguments, Result : System.Address);

   generic
      type Extended is new Godot.ScriptLanguageExtension.ScriptLanguageExtension with private;
      Callback :
        access function
          (Self : in out Extended)
          return Godot.PackedStringArray;
   procedure Get_Reserved_Words (Instance, Arguments, Result : System.Address);

   generic
      type Extended is new Godot.ScriptLanguageExtension.ScriptLanguageExtension with private;
      Callback :
        access function
          (Self    : in out Extended;
           Keyword : Godot.GString)
          return Boolean;
   procedure Is_Control_Flow_Keyword (Instance, Arguments, Result : System.Address);

   generic
      type Extended is new Godot.ScriptLanguageExtension.ScriptLanguageExtension with private;
      Callback :
        access function
          (Self : in out Extended)
          return Godot.PackedStringArray;
   procedure Get_Comment_Delimiters (Instance, Arguments, Result : System.Address);

   generic
      type Extended is new Godot.ScriptLanguageExtension.ScriptLanguageExtension with private;
      Callback :
        access function
          (Self : in out Extended)
          return Godot.PackedStringArray;
   procedure Get_Doc_Comment_Delimiters (Instance, Arguments, Result : System.Address);

   generic
      type Extended is new Godot.ScriptLanguageExtension.ScriptLanguageExtension with private;
      Callback :
        access function
          (Self : in out Extended)
          return Godot.PackedStringArray;
   procedure Get_String_Delimiters (Instance, Arguments, Result : System.Address);

   generic
      type Extended is new Godot.ScriptLanguageExtension.ScriptLanguageExtension with private;
      Callback :
        access function
          (Self            : in out Extended;
           Template        : Godot.GString;
           Class_Name      : Godot.GString;
           Base_Class_Name : Godot.GString)
          return Godot.Script.Script'Class;
   procedure Make_Template (Instance, Arguments, Result : System.Address);

   generic
      type Extended is new Godot.ScriptLanguageExtension.ScriptLanguageExtension with private;
      Callback :
        access function
          (Self   : in out Extended;
           Object : Godot.StringName)
          return Godot.GArray;
   procedure Get_Built_In_Templates (Instance, Arguments, Result : System.Address);

   generic
      type Extended is new Godot.ScriptLanguageExtension.ScriptLanguageExtension with private;
      Callback :
        access function
          (Self : in out Extended)
          return Boolean;
   procedure Is_Using_Templates (Instance, Arguments, Result : System.Address);

   generic
      type Extended is new Godot.ScriptLanguageExtension.ScriptLanguageExtension with private;
      Callback :
        access function
          (Self                : in out Extended;
           Script              : Godot.GString;
           Path                : Godot.GString;
           Validate_Functions  : Boolean;
           Validate_Errors     : Boolean;
           Validate_Warnings   : Boolean;
           Validate_Safe_Lines : Boolean)
          return Godot.Dictionary;
   procedure Validate (Instance, Arguments, Result : System.Address);

   generic
      type Extended is new Godot.ScriptLanguageExtension.ScriptLanguageExtension with private;
      Callback :
        access function
          (Self : in out Extended;
           Path : Godot.GString)
          return Godot.GString;
   procedure Validate_Path (Instance, Arguments, Result : System.Address);

   generic
      type Extended is new Godot.ScriptLanguageExtension.ScriptLanguageExtension with private;
      Callback :
        access function
          (Self : in out Extended)
          return Godot.Object.Object'Class;
   procedure Create_Script (Instance, Arguments, Result : System.Address);

   generic
      type Extended is new Godot.ScriptLanguageExtension.ScriptLanguageExtension with private;
      Callback :
        access function
          (Self : in out Extended)
          return Boolean;
   procedure Has_Named_Classes (Instance, Arguments, Result : System.Address);

   generic
      type Extended is new Godot.ScriptLanguageExtension.ScriptLanguageExtension with private;
      Callback :
        access function
          (Self : in out Extended)
          return Godot.PackedStringArray;
   procedure Get_Recognized_Extensions (Instance, Arguments, Result : System.Address);

   generic
      type Extended is new Godot.ScriptLanguageExtension.ScriptLanguageExtension with private;
      Callback :
        access function
          (Self : in out Extended)
          return Boolean;
   procedure Supports_Builtin_Mode (Instance, Arguments, Result : System.Address);

   generic
      type Extended is new Godot.ScriptLanguageExtension.ScriptLanguageExtension with private;
      Callback :
        access function
          (Self : in out Extended)
          return Boolean;
   procedure Supports_Documentation (Instance, Arguments, Result : System.Address);

   generic
      type Extended is new Godot.ScriptLanguageExtension.ScriptLanguageExtension with private;
      Callback :
        access function
          (Self : in out Extended)
          return Boolean;
   procedure Can_Inherit_From_File (Instance, Arguments, Result : System.Address);

   generic
      type Extended is new Godot.ScriptLanguageExtension.ScriptLanguageExtension with private;
      Callback :
        access function
          (Self           : in out Extended;
           Function_Value : Godot.GString;
           Code           : Godot.GString)
          return Integer;
   procedure Find_Function (Instance, Arguments, Result : System.Address);

   generic
      type Extended is new Godot.ScriptLanguageExtension.ScriptLanguageExtension with private;
      Callback :
        access function
          (Self          : in out Extended;
           Class_Name    : Godot.GString;
           Function_Name : Godot.GString;
           Function_Args : Godot.PackedStringArray)
          return Godot.GString;
   procedure Make_Function (Instance, Arguments, Result : System.Address);

   generic
      type Extended is new Godot.ScriptLanguageExtension.ScriptLanguageExtension with private;
      Callback :
        access function
          (Self : in out Extended)
          return Boolean;
   procedure Can_Make_Function (Instance, Arguments, Result : System.Address);

   generic
      type Extended is new Godot.ScriptLanguageExtension.ScriptLanguageExtension with private;
      Callback :
        access function
          (Self         : in out Extended;
           Script_Value : Godot.Script.Script'Class;
           Line         : Integer;
           Column       : Integer)
          return Godot.Global_Scope.Error;
   procedure Open_In_External_Editor (Instance, Arguments, Result : System.Address);

   generic
      type Extended is new Godot.ScriptLanguageExtension.ScriptLanguageExtension with private;
      Callback :
        access function
          (Self : in out Extended)
          return Boolean;
   procedure Overrides_External_Editor (Instance, Arguments, Result : System.Address);

   generic
      type Extended is new Godot.ScriptLanguageExtension.ScriptLanguageExtension with private;
      Callback :
        access function
          (Self : in out Extended)
          return Godot.ScriptLanguage.ScriptNameCasing;
   procedure Preferred_File_Name_Casing (Instance, Arguments, Result : System.Address);

   generic
      type Extended is new Godot.ScriptLanguageExtension.ScriptLanguageExtension with private;
      Callback :
        access function
          (Self  : in out Extended;
           Code  : Godot.GString;
           Path  : Godot.GString;
           Owner : Godot.Object.Object'Class)
          return Godot.Dictionary;
   procedure Complete_Code (Instance, Arguments, Result : System.Address);

   generic
      type Extended is new Godot.ScriptLanguageExtension.ScriptLanguageExtension with private;
      Callback :
        access function
          (Self   : in out Extended;
           Code   : Godot.GString;
           Symbol : Godot.GString;
           Path   : Godot.GString;
           Owner  : Godot.Object.Object'Class)
          return Godot.Dictionary;
   procedure Lookup_Code (Instance, Arguments, Result : System.Address);

   generic
      type Extended is new Godot.ScriptLanguageExtension.ScriptLanguageExtension with private;
      Callback :
        access function
          (Self      : in out Extended;
           Code      : Godot.GString;
           From_Line : Integer;
           To_Line   : Integer)
          return Godot.GString;
   procedure Auto_Indent_Code (Instance, Arguments, Result : System.Address);

   generic
      type Extended is new Godot.ScriptLanguageExtension.ScriptLanguageExtension with private;
      Callback :
        access procedure
          (Self  : in out Extended;
           Name  : Godot.StringName;
           Value : Godot.Variant);
   procedure Add_Global_Constant (Instance, Arguments, Result : System.Address);

   generic
      type Extended is new Godot.ScriptLanguageExtension.ScriptLanguageExtension with private;
      Callback :
        access procedure
          (Self  : in out Extended;
           Name  : Godot.StringName;
           Value : Godot.Variant);
   procedure Add_Named_Global_Constant (Instance, Arguments, Result : System.Address);

   generic
      type Extended is new Godot.ScriptLanguageExtension.ScriptLanguageExtension with private;
      Callback :
        access procedure
          (Self : in out Extended;
           Name : Godot.StringName);
   procedure Remove_Named_Global_Constant (Instance, Arguments, Result : System.Address);

   generic
      type Extended is new Godot.ScriptLanguageExtension.ScriptLanguageExtension with private;
      Callback :
        access procedure
          (Self : in out Extended);
   procedure Thread_Enter (Instance, Arguments, Result : System.Address);

   generic
      type Extended is new Godot.ScriptLanguageExtension.ScriptLanguageExtension with private;
      Callback :
        access procedure
          (Self : in out Extended);
   procedure Thread_Exit (Instance, Arguments, Result : System.Address);

   generic
      type Extended is new Godot.ScriptLanguageExtension.ScriptLanguageExtension with private;
      Callback :
        access function
          (Self : in out Extended)
          return Godot.GString;
   procedure Debug_Get_Error (Instance, Arguments, Result : System.Address);

   generic
      type Extended is new Godot.ScriptLanguageExtension.ScriptLanguageExtension with private;
      Callback :
        access function
          (Self : in out Extended)
          return Integer;
   procedure Debug_Get_Stack_Level_Count (Instance, Arguments, Result : System.Address);

   generic
      type Extended is new Godot.ScriptLanguageExtension.ScriptLanguageExtension with private;
      Callback :
        access function
          (Self  : in out Extended;
           Level : Integer)
          return Integer;
   procedure Debug_Get_Stack_Level_Line (Instance, Arguments, Result : System.Address);

   generic
      type Extended is new Godot.ScriptLanguageExtension.ScriptLanguageExtension with private;
      Callback :
        access function
          (Self  : in out Extended;
           Level : Integer)
          return Godot.GString;
   procedure Debug_Get_Stack_Level_Function (Instance, Arguments, Result : System.Address);

   generic
      type Extended is new Godot.ScriptLanguageExtension.ScriptLanguageExtension with private;
      Callback :
        access function
          (Self  : in out Extended;
           Level : Integer)
          return Godot.GString;
   procedure Debug_Get_Stack_Level_Source (Instance, Arguments, Result : System.Address);

   generic
      type Extended is new Godot.ScriptLanguageExtension.ScriptLanguageExtension with private;
      Callback :
        access function
          (Self         : in out Extended;
           Level        : Integer;
           Max_Subitems : Integer;
           Max_Depth    : Integer)
          return Godot.Dictionary;
   procedure Debug_Get_Stack_Level_Locals (Instance, Arguments, Result : System.Address);

   generic
      type Extended is new Godot.ScriptLanguageExtension.ScriptLanguageExtension with private;
      Callback :
        access function
          (Self         : in out Extended;
           Level        : Integer;
           Max_Subitems : Integer;
           Max_Depth    : Integer)
          return Godot.Dictionary;
   procedure Debug_Get_Stack_Level_Members (Instance, Arguments, Result : System.Address);

   generic
      type Extended is new Godot.ScriptLanguageExtension.ScriptLanguageExtension with private;
      Callback :
        access function
          (Self  : in out Extended;
           Level : Integer)
          return System.Address;
   procedure Debug_Get_Stack_Level_Instance (Instance, Arguments, Result : System.Address);

   generic
      type Extended is new Godot.ScriptLanguageExtension.ScriptLanguageExtension with private;
      Callback :
        access function
          (Self         : in out Extended;
           Max_Subitems : Integer;
           Max_Depth    : Integer)
          return Godot.Dictionary;
   procedure Debug_Get_Globals (Instance, Arguments, Result : System.Address);

   generic
      type Extended is new Godot.ScriptLanguageExtension.ScriptLanguageExtension with private;
      Callback :
        access function
          (Self         : in out Extended;
           Level        : Integer;
           Expression   : Godot.GString;
           Max_Subitems : Integer;
           Max_Depth    : Integer)
          return Godot.GString;
   procedure Debug_Parse_Stack_Level_Expression (Instance, Arguments, Result : System.Address);

   generic
      type Extended is new Godot.ScriptLanguageExtension.ScriptLanguageExtension with private;
      Callback :
        access function
          (Self : in out Extended)
          return Godot.GArray;
   procedure Debug_Get_Current_Stack_Info (Instance, Arguments, Result : System.Address);

   generic
      type Extended is new Godot.ScriptLanguageExtension.ScriptLanguageExtension with private;
      Callback :
        access procedure
          (Self : in out Extended);
   procedure Reload_All_Scripts (Instance, Arguments, Result : System.Address);

   generic
      type Extended is new Godot.ScriptLanguageExtension.ScriptLanguageExtension with private;
      Callback :
        access procedure
          (Self        : in out Extended;
           Scripts     : Godot.GArray;
           Soft_Reload : Boolean);
   procedure Reload_Scripts (Instance, Arguments, Result : System.Address);

   generic
      type Extended is new Godot.ScriptLanguageExtension.ScriptLanguageExtension with private;
      Callback :
        access procedure
          (Self         : in out Extended;
           Script_Value : Godot.Script.Script'Class;
           Soft_Reload  : Boolean);
   procedure Reload_Tool_Script (Instance, Arguments, Result : System.Address);

   generic
      type Extended is new Godot.ScriptLanguageExtension.ScriptLanguageExtension with private;
      Callback :
        access function
          (Self : in out Extended)
          return Godot.GArray;
   procedure Get_Public_Functions (Instance, Arguments, Result : System.Address);

   generic
      type Extended is new Godot.ScriptLanguageExtension.ScriptLanguageExtension with private;
      Callback :
        access function
          (Self : in out Extended)
          return Godot.Dictionary;
   procedure Get_Public_Constants (Instance, Arguments, Result : System.Address);

   generic
      type Extended is new Godot.ScriptLanguageExtension.ScriptLanguageExtension with private;
      Callback :
        access function
          (Self : in out Extended)
          return Godot.GArray;
   procedure Get_Public_Annotations (Instance, Arguments, Result : System.Address);

   generic
      type Extended is new Godot.ScriptLanguageExtension.ScriptLanguageExtension with private;
      Callback :
        access procedure
          (Self : in out Extended);
   procedure Profiling_Start (Instance, Arguments, Result : System.Address);

   generic
      type Extended is new Godot.ScriptLanguageExtension.ScriptLanguageExtension with private;
      Callback :
        access procedure
          (Self : in out Extended);
   procedure Profiling_Stop (Instance, Arguments, Result : System.Address);

   generic
      type Extended is new Godot.ScriptLanguageExtension.ScriptLanguageExtension with private;
      Callback :
        access procedure
          (Self   : in out Extended;
           Enable : Boolean);
   procedure Profiling_Set_Save_Native_Calls (Instance, Arguments, Result : System.Address);

   generic
      type Extended is new Godot.ScriptLanguageExtension.ScriptLanguageExtension with private;
      Callback :
        access function
          (Self       : in out Extended;
           Info_Array : System.Address;
           Info_Max   : Integer)
          return Integer;
   procedure Profiling_Get_Accumulated_Data (Instance, Arguments, Result : System.Address);

   generic
      type Extended is new Godot.ScriptLanguageExtension.ScriptLanguageExtension with private;
      Callback :
        access function
          (Self       : in out Extended;
           Info_Array : System.Address;
           Info_Max   : Integer)
          return Integer;
   procedure Profiling_Get_Frame_Data (Instance, Arguments, Result : System.Address);

   generic
      type Extended is new Godot.ScriptLanguageExtension.ScriptLanguageExtension with private;
      Callback :
        access procedure
          (Self : in out Extended);
   procedure Frame (Instance, Arguments, Result : System.Address);

   generic
      type Extended is new Godot.ScriptLanguageExtension.ScriptLanguageExtension with private;
      Callback :
        access function
          (Self       : in out Extended;
           Type_Value : Godot.GString)
          return Boolean;
   procedure Handles_Global_Class_Type (Instance, Arguments, Result : System.Address);

   generic
      type Extended is new Godot.ScriptLanguageExtension.ScriptLanguageExtension with private;
      Callback :
        access function
          (Self : in out Extended;
           Path : Godot.GString)
          return Godot.Dictionary;
   procedure Get_Global_Class_Name (Instance, Arguments, Result : System.Address);

end Godot.Virtuals.ScriptLanguageExtension;
