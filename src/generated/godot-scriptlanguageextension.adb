--  GENERATED from extension_api.json by tools/generate.py. DO NOT EDIT.
--  Regenerate with: make generate

with Godot.Runtime;
with Godot.Script;
with Godot.Virtuals;
with Interfaces;
with Ada.Unchecked_Deallocation;
with System.Address_To_Access_Conversions;
with Godot.Registry;
with Godot.Virtuals.ScriptLanguageExtension;

package body Godot.ScriptLanguageExtension is

   pragma Warnings (Off, "use clause for type*");
   use type Interfaces.Integer_64;
   use type Interfaces.Unsigned_8;
   pragma Warnings (On, "use clause for type*");

   function Make (Handle : System.Address; Counted : Boolean) return Godot.Wrapper'Class is
   begin
      return Result : Godot.ScriptLanguageExtension.ScriptLanguageExtension do
         Godot.Wrapper (Result).Handle := Handle;
         Godot.Wrapper (Result).Counted := Counted;
      end return;
   end Make;

   function Create return ScriptLanguageExtension'Class is
   begin
      return ScriptLanguageExtension'Class (Runtime.Construct_Object ("ScriptLanguageExtension",
        ScriptLanguageExtension'Tag));
   end Create;

   package body Extension is

      package Conversions is new System.Address_To_Access_Conversions (Extended);
      procedure Deallocate is new Ada.Unchecked_Deallocation (Extended, Conversions.Object_Pointer);

      Class : Registry.Class_Access;

      --  The typed generics' registrations, run by Register; or at once, for one instantiated after it.
      type Registration is access procedure;
      type Queued;
      type Queued_Access is access Queued;
      type Queued is record
         Run  : Registration;
         Next : Queued_Access;
      end record;
      First_Queued, Last_Queued : Queued_Access;

      procedure Enqueue (Run : Registration) is
         Item : constant Queued_Access := new Queued'(Run => Run, Next => null);
      begin
         if Last_Queued = null then
            First_Queued := Item;
         else
            Last_Queued.Next := Item;
         end if;
         Last_Queued := Item;
         if Registry."/=" (Class, null) then
            Run.all;
         end if;
      end Enqueue;

      procedure Run_Queued is
         Item : Queued_Access := First_Queued;
      begin
         while Item /= null loop
            Item.Run.all;
            Item := Item.Next;
         end loop;
      end Run_Queued;

      function New_Instance (Object : System.Address) return System.Address is
         Instance : constant Conversions.Object_Pointer := new Extended;
      begin
         Godot.Wrapper (Instance.all).Handle := Object;
         return Conversions.To_Address (Instance);
      end New_Instance;

      pragma Warnings (Off, "*is not modified, could be declared constant");
      Notification_Callback : access procedure (Self : in out Extended; What : Integer) := Notification;
      pragma Warnings (On, "*is not modified, could be declared constant");

      procedure Notify (Instance : System.Address; What : Integer) is
      begin
         Notification_Callback (Conversions.To_Pointer (Instance).all, What);
      end Notify;

      procedure Free_Instance (Instance : System.Address) is
         Pointer : Conversions.Object_Pointer := Conversions.To_Pointer (Instance);
      begin
         Godot.Wrapper (Pointer.all).Handle := System.Null_Address;
         Deallocate (Pointer);
      end Free_Instance;

      pragma Warnings (Off, "*is not modified, could be declared constant");
      Get_Name_Callback :
        access function
          (Self : in out Extended)
          return Godot.GString := Get_Name;
      procedure Get_Name_Thunk
        is new Godot.Virtuals.ScriptLanguageExtension.Get_Name
          (Extended, Get_Name_Callback);
      Init_Callback :
        access procedure
          (Self : in out Extended) := Init;
      procedure Init_Thunk
        is new Godot.Virtuals.ScriptLanguageExtension.Init
          (Extended, Init_Callback);
      Get_Type_Callback :
        access function
          (Self : in out Extended)
          return Godot.GString := Get_Type;
      procedure Get_Type_Thunk
        is new Godot.Virtuals.ScriptLanguageExtension.Get_Type
          (Extended, Get_Type_Callback);
      Get_Extension_Callback :
        access function
          (Self : in out Extended)
          return Godot.GString := Get_Extension;
      procedure Get_Extension_Thunk
        is new Godot.Virtuals.ScriptLanguageExtension.Get_Extension
          (Extended, Get_Extension_Callback);
      Finish_Callback :
        access procedure
          (Self : in out Extended) := Finish;
      procedure Finish_Thunk
        is new Godot.Virtuals.ScriptLanguageExtension.Finish
          (Extended, Finish_Callback);
      Get_Reserved_Words_Callback :
        access function
          (Self : in out Extended)
          return Godot.PackedStringArray := Get_Reserved_Words;
      procedure Get_Reserved_Words_Thunk
        is new Godot.Virtuals.ScriptLanguageExtension.Get_Reserved_Words
          (Extended, Get_Reserved_Words_Callback);
      Is_Control_Flow_Keyword_Callback :
        access function
          (Self    : in out Extended;
           Keyword : Godot.GString)
          return Boolean := Is_Control_Flow_Keyword;
      procedure Is_Control_Flow_Keyword_Thunk
        is new Godot.Virtuals.ScriptLanguageExtension.Is_Control_Flow_Keyword
          (Extended, Is_Control_Flow_Keyword_Callback);
      Get_Comment_Delimiters_Callback :
        access function
          (Self : in out Extended)
          return Godot.PackedStringArray := Get_Comment_Delimiters;
      procedure Get_Comment_Delimiters_Thunk
        is new Godot.Virtuals.ScriptLanguageExtension.Get_Comment_Delimiters
          (Extended, Get_Comment_Delimiters_Callback);
      Get_Doc_Comment_Delimiters_Callback :
        access function
          (Self : in out Extended)
          return Godot.PackedStringArray := Get_Doc_Comment_Delimiters;
      procedure Get_Doc_Comment_Delimiters_Thunk
        is new Godot.Virtuals.ScriptLanguageExtension.Get_Doc_Comment_Delimiters
          (Extended, Get_Doc_Comment_Delimiters_Callback);
      Get_String_Delimiters_Callback :
        access function
          (Self : in out Extended)
          return Godot.PackedStringArray := Get_String_Delimiters;
      procedure Get_String_Delimiters_Thunk
        is new Godot.Virtuals.ScriptLanguageExtension.Get_String_Delimiters
          (Extended, Get_String_Delimiters_Callback);
      Make_Template_Callback :
        access function
          (Self            : in out Extended;
           Template        : Godot.GString;
           Class_Name      : Godot.GString;
           Base_Class_Name : Godot.GString)
          return Godot.Script.Script'Class := Make_Template;
      procedure Make_Template_Thunk
        is new Godot.Virtuals.ScriptLanguageExtension.Make_Template
          (Extended, Make_Template_Callback);
      Get_Built_In_Templates_Callback :
        access function
          (Self   : in out Extended;
           Object : Godot.StringName)
          return Godot.GArray := Get_Built_In_Templates;
      procedure Get_Built_In_Templates_Thunk
        is new Godot.Virtuals.ScriptLanguageExtension.Get_Built_In_Templates
          (Extended, Get_Built_In_Templates_Callback);
      Is_Using_Templates_Callback :
        access function
          (Self : in out Extended)
          return Boolean := Is_Using_Templates;
      procedure Is_Using_Templates_Thunk
        is new Godot.Virtuals.ScriptLanguageExtension.Is_Using_Templates
          (Extended, Is_Using_Templates_Callback);
      Validate_Callback :
        access function
          (Self                : in out Extended;
           Script              : Godot.GString;
           Path                : Godot.GString;
           Validate_Functions  : Boolean;
           Validate_Errors     : Boolean;
           Validate_Warnings   : Boolean;
           Validate_Safe_Lines : Boolean)
          return Godot.Dictionary := Validate;
      procedure Validate_Thunk
        is new Godot.Virtuals.ScriptLanguageExtension.Validate
          (Extended, Validate_Callback);
      Validate_Path_Callback :
        access function
          (Self : in out Extended;
           Path : Godot.GString)
          return Godot.GString := Validate_Path;
      procedure Validate_Path_Thunk
        is new Godot.Virtuals.ScriptLanguageExtension.Validate_Path
          (Extended, Validate_Path_Callback);
      Create_Script_Callback :
        access function
          (Self : in out Extended)
          return Godot.Object.Object'Class := Create_Script;
      procedure Create_Script_Thunk
        is new Godot.Virtuals.ScriptLanguageExtension.Create_Script
          (Extended, Create_Script_Callback);
      Has_Named_Classes_Callback :
        access function
          (Self : in out Extended)
          return Boolean := Has_Named_Classes;
      procedure Has_Named_Classes_Thunk
        is new Godot.Virtuals.ScriptLanguageExtension.Has_Named_Classes
          (Extended, Has_Named_Classes_Callback);
      Get_Recognized_Extensions_Callback :
        access function
          (Self : in out Extended)
          return Godot.PackedStringArray := Get_Recognized_Extensions;
      procedure Get_Recognized_Extensions_Thunk
        is new Godot.Virtuals.ScriptLanguageExtension.Get_Recognized_Extensions
          (Extended, Get_Recognized_Extensions_Callback);
      Supports_Builtin_Mode_Callback :
        access function
          (Self : in out Extended)
          return Boolean := Supports_Builtin_Mode;
      procedure Supports_Builtin_Mode_Thunk
        is new Godot.Virtuals.ScriptLanguageExtension.Supports_Builtin_Mode
          (Extended, Supports_Builtin_Mode_Callback);
      Supports_Documentation_Callback :
        access function
          (Self : in out Extended)
          return Boolean := Supports_Documentation;
      procedure Supports_Documentation_Thunk
        is new Godot.Virtuals.ScriptLanguageExtension.Supports_Documentation
          (Extended, Supports_Documentation_Callback);
      Can_Inherit_From_File_Callback :
        access function
          (Self : in out Extended)
          return Boolean := Can_Inherit_From_File;
      procedure Can_Inherit_From_File_Thunk
        is new Godot.Virtuals.ScriptLanguageExtension.Can_Inherit_From_File
          (Extended, Can_Inherit_From_File_Callback);
      Find_Function_Callback :
        access function
          (Self           : in out Extended;
           Function_Value : Godot.GString;
           Code           : Godot.GString)
          return Integer := Find_Function;
      procedure Find_Function_Thunk
        is new Godot.Virtuals.ScriptLanguageExtension.Find_Function
          (Extended, Find_Function_Callback);
      Make_Function_Callback :
        access function
          (Self          : in out Extended;
           Class_Name    : Godot.GString;
           Function_Name : Godot.GString;
           Function_Args : Godot.PackedStringArray)
          return Godot.GString := Make_Function;
      procedure Make_Function_Thunk
        is new Godot.Virtuals.ScriptLanguageExtension.Make_Function
          (Extended, Make_Function_Callback);
      Can_Make_Function_Callback :
        access function
          (Self : in out Extended)
          return Boolean := Can_Make_Function;
      procedure Can_Make_Function_Thunk
        is new Godot.Virtuals.ScriptLanguageExtension.Can_Make_Function
          (Extended, Can_Make_Function_Callback);
      Open_In_External_Editor_Callback :
        access function
          (Self         : in out Extended;
           Script_Value : Godot.Script.Script'Class;
           Line         : Integer;
           Column       : Integer)
          return Godot.Global_Scope.Error := Open_In_External_Editor;
      procedure Open_In_External_Editor_Thunk
        is new Godot.Virtuals.ScriptLanguageExtension.Open_In_External_Editor
          (Extended, Open_In_External_Editor_Callback);
      Overrides_External_Editor_Callback :
        access function
          (Self : in out Extended)
          return Boolean := Overrides_External_Editor;
      procedure Overrides_External_Editor_Thunk
        is new Godot.Virtuals.ScriptLanguageExtension.Overrides_External_Editor
          (Extended, Overrides_External_Editor_Callback);
      Preferred_File_Name_Casing_Callback :
        access function
          (Self : in out Extended)
          return Godot.ScriptLanguage.ScriptNameCasing := Preferred_File_Name_Casing;
      procedure Preferred_File_Name_Casing_Thunk
        is new Godot.Virtuals.ScriptLanguageExtension.Preferred_File_Name_Casing
          (Extended, Preferred_File_Name_Casing_Callback);
      Complete_Code_Callback :
        access function
          (Self  : in out Extended;
           Code  : Godot.GString;
           Path  : Godot.GString;
           Owner : Godot.Object.Object'Class)
          return Godot.Dictionary := Complete_Code;
      procedure Complete_Code_Thunk
        is new Godot.Virtuals.ScriptLanguageExtension.Complete_Code
          (Extended, Complete_Code_Callback);
      Lookup_Code_Callback :
        access function
          (Self   : in out Extended;
           Code   : Godot.GString;
           Symbol : Godot.GString;
           Path   : Godot.GString;
           Owner  : Godot.Object.Object'Class)
          return Godot.Dictionary := Lookup_Code;
      procedure Lookup_Code_Thunk
        is new Godot.Virtuals.ScriptLanguageExtension.Lookup_Code
          (Extended, Lookup_Code_Callback);
      Auto_Indent_Code_Callback :
        access function
          (Self      : in out Extended;
           Code      : Godot.GString;
           From_Line : Integer;
           To_Line   : Integer)
          return Godot.GString := Auto_Indent_Code;
      procedure Auto_Indent_Code_Thunk
        is new Godot.Virtuals.ScriptLanguageExtension.Auto_Indent_Code
          (Extended, Auto_Indent_Code_Callback);
      Add_Global_Constant_Callback :
        access procedure
          (Self  : in out Extended;
           Name  : Godot.StringName;
           Value : Godot.Variant) := Add_Global_Constant;
      procedure Add_Global_Constant_Thunk
        is new Godot.Virtuals.ScriptLanguageExtension.Add_Global_Constant
          (Extended, Add_Global_Constant_Callback);
      Add_Named_Global_Constant_Callback :
        access procedure
          (Self  : in out Extended;
           Name  : Godot.StringName;
           Value : Godot.Variant) := Add_Named_Global_Constant;
      procedure Add_Named_Global_Constant_Thunk
        is new Godot.Virtuals.ScriptLanguageExtension.Add_Named_Global_Constant
          (Extended, Add_Named_Global_Constant_Callback);
      Remove_Named_Global_Constant_Callback :
        access procedure
          (Self : in out Extended;
           Name : Godot.StringName) := Remove_Named_Global_Constant;
      procedure Remove_Named_Global_Constant_Thunk
        is new Godot.Virtuals.ScriptLanguageExtension.Remove_Named_Global_Constant
          (Extended, Remove_Named_Global_Constant_Callback);
      Thread_Enter_Callback :
        access procedure
          (Self : in out Extended) := Thread_Enter;
      procedure Thread_Enter_Thunk
        is new Godot.Virtuals.ScriptLanguageExtension.Thread_Enter
          (Extended, Thread_Enter_Callback);
      Thread_Exit_Callback :
        access procedure
          (Self : in out Extended) := Thread_Exit;
      procedure Thread_Exit_Thunk
        is new Godot.Virtuals.ScriptLanguageExtension.Thread_Exit
          (Extended, Thread_Exit_Callback);
      Debug_Get_Error_Callback :
        access function
          (Self : in out Extended)
          return Godot.GString := Debug_Get_Error;
      procedure Debug_Get_Error_Thunk
        is new Godot.Virtuals.ScriptLanguageExtension.Debug_Get_Error
          (Extended, Debug_Get_Error_Callback);
      Debug_Get_Stack_Level_Count_Callback :
        access function
          (Self : in out Extended)
          return Integer := Debug_Get_Stack_Level_Count;
      procedure Debug_Get_Stack_Level_Count_Thunk
        is new Godot.Virtuals.ScriptLanguageExtension.Debug_Get_Stack_Level_Count
          (Extended, Debug_Get_Stack_Level_Count_Callback);
      Debug_Get_Stack_Level_Line_Callback :
        access function
          (Self  : in out Extended;
           Level : Integer)
          return Integer := Debug_Get_Stack_Level_Line;
      procedure Debug_Get_Stack_Level_Line_Thunk
        is new Godot.Virtuals.ScriptLanguageExtension.Debug_Get_Stack_Level_Line
          (Extended, Debug_Get_Stack_Level_Line_Callback);
      Debug_Get_Stack_Level_Function_Callback :
        access function
          (Self  : in out Extended;
           Level : Integer)
          return Godot.GString := Debug_Get_Stack_Level_Function;
      procedure Debug_Get_Stack_Level_Function_Thunk
        is new Godot.Virtuals.ScriptLanguageExtension.Debug_Get_Stack_Level_Function
          (Extended, Debug_Get_Stack_Level_Function_Callback);
      Debug_Get_Stack_Level_Source_Callback :
        access function
          (Self  : in out Extended;
           Level : Integer)
          return Godot.GString := Debug_Get_Stack_Level_Source;
      procedure Debug_Get_Stack_Level_Source_Thunk
        is new Godot.Virtuals.ScriptLanguageExtension.Debug_Get_Stack_Level_Source
          (Extended, Debug_Get_Stack_Level_Source_Callback);
      Debug_Get_Stack_Level_Locals_Callback :
        access function
          (Self         : in out Extended;
           Level        : Integer;
           Max_Subitems : Integer;
           Max_Depth    : Integer)
          return Godot.Dictionary := Debug_Get_Stack_Level_Locals;
      procedure Debug_Get_Stack_Level_Locals_Thunk
        is new Godot.Virtuals.ScriptLanguageExtension.Debug_Get_Stack_Level_Locals
          (Extended, Debug_Get_Stack_Level_Locals_Callback);
      Debug_Get_Stack_Level_Members_Callback :
        access function
          (Self         : in out Extended;
           Level        : Integer;
           Max_Subitems : Integer;
           Max_Depth    : Integer)
          return Godot.Dictionary := Debug_Get_Stack_Level_Members;
      procedure Debug_Get_Stack_Level_Members_Thunk
        is new Godot.Virtuals.ScriptLanguageExtension.Debug_Get_Stack_Level_Members
          (Extended, Debug_Get_Stack_Level_Members_Callback);
      Debug_Get_Stack_Level_Instance_Callback :
        access function
          (Self  : in out Extended;
           Level : Integer)
          return System.Address := Debug_Get_Stack_Level_Instance;
      procedure Debug_Get_Stack_Level_Instance_Thunk
        is new Godot.Virtuals.ScriptLanguageExtension.Debug_Get_Stack_Level_Instance
          (Extended, Debug_Get_Stack_Level_Instance_Callback);
      Debug_Get_Globals_Callback :
        access function
          (Self         : in out Extended;
           Max_Subitems : Integer;
           Max_Depth    : Integer)
          return Godot.Dictionary := Debug_Get_Globals;
      procedure Debug_Get_Globals_Thunk
        is new Godot.Virtuals.ScriptLanguageExtension.Debug_Get_Globals
          (Extended, Debug_Get_Globals_Callback);
      Debug_Parse_Stack_Level_Expression_Callback :
        access function
          (Self         : in out Extended;
           Level        : Integer;
           Expression   : Godot.GString;
           Max_Subitems : Integer;
           Max_Depth    : Integer)
          return Godot.GString := Debug_Parse_Stack_Level_Expression;
      procedure Debug_Parse_Stack_Level_Expression_Thunk
        is new Godot.Virtuals.ScriptLanguageExtension.Debug_Parse_Stack_Level_Expression
          (Extended, Debug_Parse_Stack_Level_Expression_Callback);
      Debug_Get_Current_Stack_Info_Callback :
        access function
          (Self : in out Extended)
          return Godot.GArray := Debug_Get_Current_Stack_Info;
      procedure Debug_Get_Current_Stack_Info_Thunk
        is new Godot.Virtuals.ScriptLanguageExtension.Debug_Get_Current_Stack_Info
          (Extended, Debug_Get_Current_Stack_Info_Callback);
      Reload_All_Scripts_Callback :
        access procedure
          (Self : in out Extended) := Reload_All_Scripts;
      procedure Reload_All_Scripts_Thunk
        is new Godot.Virtuals.ScriptLanguageExtension.Reload_All_Scripts
          (Extended, Reload_All_Scripts_Callback);
      Reload_Scripts_Callback :
        access procedure
          (Self        : in out Extended;
           Scripts     : Godot.GArray;
           Soft_Reload : Boolean) := Reload_Scripts;
      procedure Reload_Scripts_Thunk
        is new Godot.Virtuals.ScriptLanguageExtension.Reload_Scripts
          (Extended, Reload_Scripts_Callback);
      Reload_Tool_Script_Callback :
        access procedure
          (Self         : in out Extended;
           Script_Value : Godot.Script.Script'Class;
           Soft_Reload  : Boolean) := Reload_Tool_Script;
      procedure Reload_Tool_Script_Thunk
        is new Godot.Virtuals.ScriptLanguageExtension.Reload_Tool_Script
          (Extended, Reload_Tool_Script_Callback);
      Get_Public_Functions_Callback :
        access function
          (Self : in out Extended)
          return Godot.GArray := Get_Public_Functions;
      procedure Get_Public_Functions_Thunk
        is new Godot.Virtuals.ScriptLanguageExtension.Get_Public_Functions
          (Extended, Get_Public_Functions_Callback);
      Get_Public_Constants_Callback :
        access function
          (Self : in out Extended)
          return Godot.Dictionary := Get_Public_Constants;
      procedure Get_Public_Constants_Thunk
        is new Godot.Virtuals.ScriptLanguageExtension.Get_Public_Constants
          (Extended, Get_Public_Constants_Callback);
      Get_Public_Annotations_Callback :
        access function
          (Self : in out Extended)
          return Godot.GArray := Get_Public_Annotations;
      procedure Get_Public_Annotations_Thunk
        is new Godot.Virtuals.ScriptLanguageExtension.Get_Public_Annotations
          (Extended, Get_Public_Annotations_Callback);
      Profiling_Start_Callback :
        access procedure
          (Self : in out Extended) := Profiling_Start;
      procedure Profiling_Start_Thunk
        is new Godot.Virtuals.ScriptLanguageExtension.Profiling_Start
          (Extended, Profiling_Start_Callback);
      Profiling_Stop_Callback :
        access procedure
          (Self : in out Extended) := Profiling_Stop;
      procedure Profiling_Stop_Thunk
        is new Godot.Virtuals.ScriptLanguageExtension.Profiling_Stop
          (Extended, Profiling_Stop_Callback);
      Profiling_Set_Save_Native_Calls_Callback :
        access procedure
          (Self   : in out Extended;
           Enable : Boolean) := Profiling_Set_Save_Native_Calls;
      procedure Profiling_Set_Save_Native_Calls_Thunk
        is new Godot.Virtuals.ScriptLanguageExtension.Profiling_Set_Save_Native_Calls
          (Extended, Profiling_Set_Save_Native_Calls_Callback);
      Profiling_Get_Accumulated_Data_Callback :
        access function
          (Self       : in out Extended;
           Info_Array : System.Address;
           Info_Max   : Integer)
          return Integer := Profiling_Get_Accumulated_Data;
      procedure Profiling_Get_Accumulated_Data_Thunk
        is new Godot.Virtuals.ScriptLanguageExtension.Profiling_Get_Accumulated_Data
          (Extended, Profiling_Get_Accumulated_Data_Callback);
      Profiling_Get_Frame_Data_Callback :
        access function
          (Self       : in out Extended;
           Info_Array : System.Address;
           Info_Max   : Integer)
          return Integer := Profiling_Get_Frame_Data;
      procedure Profiling_Get_Frame_Data_Thunk
        is new Godot.Virtuals.ScriptLanguageExtension.Profiling_Get_Frame_Data
          (Extended, Profiling_Get_Frame_Data_Callback);
      Frame_Callback :
        access procedure
          (Self : in out Extended) := Frame;
      procedure Frame_Thunk
        is new Godot.Virtuals.ScriptLanguageExtension.Frame
          (Extended, Frame_Callback);
      Handles_Global_Class_Type_Callback :
        access function
          (Self       : in out Extended;
           Type_Value : Godot.GString)
          return Boolean := Handles_Global_Class_Type;
      procedure Handles_Global_Class_Type_Thunk
        is new Godot.Virtuals.ScriptLanguageExtension.Handles_Global_Class_Type
          (Extended, Handles_Global_Class_Type_Callback);
      Get_Global_Class_Name_Callback :
        access function
          (Self : in out Extended;
           Path : Godot.GString)
          return Godot.Dictionary := Get_Global_Class_Name;
      procedure Get_Global_Class_Name_Thunk
        is new Godot.Virtuals.ScriptLanguageExtension.Get_Global_Class_Name
          (Extended, Get_Global_Class_Name_Callback);
      pragma Warnings (On, "*is not modified, could be declared constant");

      procedure Register is
      begin
         Class := Registry.New_Class (Name, "ScriptLanguageExtension", New_Instance'Unrestricted_Access,
           Free_Instance'Unrestricted_Access, Runs_In_Editor);
         if Get_Name /= null then
            Registry.Add_Virtual (Class, "_get_name", Get_Name_Thunk'Unrestricted_Access);
         end if;
         if Init /= null then
            Registry.Add_Virtual (Class, "_init", Init_Thunk'Unrestricted_Access);
         end if;
         if Get_Type /= null then
            Registry.Add_Virtual (Class, "_get_type", Get_Type_Thunk'Unrestricted_Access);
         end if;
         if Get_Extension /= null then
            Registry.Add_Virtual (Class, "_get_extension", Get_Extension_Thunk'Unrestricted_Access);
         end if;
         if Finish /= null then
            Registry.Add_Virtual (Class, "_finish", Finish_Thunk'Unrestricted_Access);
         end if;
         if Get_Reserved_Words /= null then
            Registry.Add_Virtual (Class, "_get_reserved_words", Get_Reserved_Words_Thunk'Unrestricted_Access);
         end if;
         if Is_Control_Flow_Keyword /= null then
            Registry.Add_Virtual (Class, "_is_control_flow_keyword", Is_Control_Flow_Keyword_Thunk'Unrestricted_Access);
         end if;
         if Get_Comment_Delimiters /= null then
            Registry.Add_Virtual (Class, "_get_comment_delimiters", Get_Comment_Delimiters_Thunk'Unrestricted_Access);
         end if;
         if Get_Doc_Comment_Delimiters /= null then
            Registry.Add_Virtual (Class, "_get_doc_comment_delimiters",
              Get_Doc_Comment_Delimiters_Thunk'Unrestricted_Access);
         end if;
         if Get_String_Delimiters /= null then
            Registry.Add_Virtual (Class, "_get_string_delimiters", Get_String_Delimiters_Thunk'Unrestricted_Access);
         end if;
         if Make_Template /= null then
            Registry.Add_Virtual (Class, "_make_template", Make_Template_Thunk'Unrestricted_Access);
         end if;
         if Get_Built_In_Templates /= null then
            Registry.Add_Virtual (Class, "_get_built_in_templates", Get_Built_In_Templates_Thunk'Unrestricted_Access);
         end if;
         if Is_Using_Templates /= null then
            Registry.Add_Virtual (Class, "_is_using_templates", Is_Using_Templates_Thunk'Unrestricted_Access);
         end if;
         if Validate /= null then
            Registry.Add_Virtual (Class, "_validate", Validate_Thunk'Unrestricted_Access);
         end if;
         if Validate_Path /= null then
            Registry.Add_Virtual (Class, "_validate_path", Validate_Path_Thunk'Unrestricted_Access);
         end if;
         if Create_Script /= null then
            Registry.Add_Virtual (Class, "_create_script", Create_Script_Thunk'Unrestricted_Access);
         end if;
         if Has_Named_Classes /= null then
            Registry.Add_Virtual (Class, "_has_named_classes", Has_Named_Classes_Thunk'Unrestricted_Access);
         end if;
         if Get_Recognized_Extensions /= null then
            Registry.Add_Virtual (Class, "_get_recognized_extensions",
              Get_Recognized_Extensions_Thunk'Unrestricted_Access);
         end if;
         if Supports_Builtin_Mode /= null then
            Registry.Add_Virtual (Class, "_supports_builtin_mode", Supports_Builtin_Mode_Thunk'Unrestricted_Access);
         end if;
         if Supports_Documentation /= null then
            Registry.Add_Virtual (Class, "_supports_documentation", Supports_Documentation_Thunk'Unrestricted_Access);
         end if;
         if Can_Inherit_From_File /= null then
            Registry.Add_Virtual (Class, "_can_inherit_from_file", Can_Inherit_From_File_Thunk'Unrestricted_Access);
         end if;
         if Find_Function /= null then
            Registry.Add_Virtual (Class, "_find_function", Find_Function_Thunk'Unrestricted_Access);
         end if;
         if Make_Function /= null then
            Registry.Add_Virtual (Class, "_make_function", Make_Function_Thunk'Unrestricted_Access);
         end if;
         if Can_Make_Function /= null then
            Registry.Add_Virtual (Class, "_can_make_function", Can_Make_Function_Thunk'Unrestricted_Access);
         end if;
         if Open_In_External_Editor /= null then
            Registry.Add_Virtual (Class, "_open_in_external_editor", Open_In_External_Editor_Thunk'Unrestricted_Access);
         end if;
         if Overrides_External_Editor /= null then
            Registry.Add_Virtual (Class, "_overrides_external_editor",
              Overrides_External_Editor_Thunk'Unrestricted_Access);
         end if;
         if Preferred_File_Name_Casing /= null then
            Registry.Add_Virtual (Class, "_preferred_file_name_casing",
              Preferred_File_Name_Casing_Thunk'Unrestricted_Access);
         end if;
         if Complete_Code /= null then
            Registry.Add_Virtual (Class, "_complete_code", Complete_Code_Thunk'Unrestricted_Access);
         end if;
         if Lookup_Code /= null then
            Registry.Add_Virtual (Class, "_lookup_code", Lookup_Code_Thunk'Unrestricted_Access);
         end if;
         if Auto_Indent_Code /= null then
            Registry.Add_Virtual (Class, "_auto_indent_code", Auto_Indent_Code_Thunk'Unrestricted_Access);
         end if;
         if Add_Global_Constant /= null then
            Registry.Add_Virtual (Class, "_add_global_constant", Add_Global_Constant_Thunk'Unrestricted_Access);
         end if;
         if Add_Named_Global_Constant /= null then
            Registry.Add_Virtual (Class, "_add_named_global_constant",
              Add_Named_Global_Constant_Thunk'Unrestricted_Access);
         end if;
         if Remove_Named_Global_Constant /= null then
            Registry.Add_Virtual (Class, "_remove_named_global_constant",
              Remove_Named_Global_Constant_Thunk'Unrestricted_Access);
         end if;
         if Thread_Enter /= null then
            Registry.Add_Virtual (Class, "_thread_enter", Thread_Enter_Thunk'Unrestricted_Access);
         end if;
         if Thread_Exit /= null then
            Registry.Add_Virtual (Class, "_thread_exit", Thread_Exit_Thunk'Unrestricted_Access);
         end if;
         if Debug_Get_Error /= null then
            Registry.Add_Virtual (Class, "_debug_get_error", Debug_Get_Error_Thunk'Unrestricted_Access);
         end if;
         if Debug_Get_Stack_Level_Count /= null then
            Registry.Add_Virtual (Class, "_debug_get_stack_level_count",
              Debug_Get_Stack_Level_Count_Thunk'Unrestricted_Access);
         end if;
         if Debug_Get_Stack_Level_Line /= null then
            Registry.Add_Virtual (Class, "_debug_get_stack_level_line",
              Debug_Get_Stack_Level_Line_Thunk'Unrestricted_Access);
         end if;
         if Debug_Get_Stack_Level_Function /= null then
            Registry.Add_Virtual (Class, "_debug_get_stack_level_function",
              Debug_Get_Stack_Level_Function_Thunk'Unrestricted_Access);
         end if;
         if Debug_Get_Stack_Level_Source /= null then
            Registry.Add_Virtual (Class, "_debug_get_stack_level_source",
              Debug_Get_Stack_Level_Source_Thunk'Unrestricted_Access);
         end if;
         if Debug_Get_Stack_Level_Locals /= null then
            Registry.Add_Virtual (Class, "_debug_get_stack_level_locals",
              Debug_Get_Stack_Level_Locals_Thunk'Unrestricted_Access);
         end if;
         if Debug_Get_Stack_Level_Members /= null then
            Registry.Add_Virtual (Class, "_debug_get_stack_level_members",
              Debug_Get_Stack_Level_Members_Thunk'Unrestricted_Access);
         end if;
         if Debug_Get_Stack_Level_Instance /= null then
            Registry.Add_Virtual (Class, "_debug_get_stack_level_instance",
              Debug_Get_Stack_Level_Instance_Thunk'Unrestricted_Access);
         end if;
         if Debug_Get_Globals /= null then
            Registry.Add_Virtual (Class, "_debug_get_globals", Debug_Get_Globals_Thunk'Unrestricted_Access);
         end if;
         if Debug_Parse_Stack_Level_Expression /= null then
            Registry.Add_Virtual (Class, "_debug_parse_stack_level_expression",
              Debug_Parse_Stack_Level_Expression_Thunk'Unrestricted_Access);
         end if;
         if Debug_Get_Current_Stack_Info /= null then
            Registry.Add_Virtual (Class, "_debug_get_current_stack_info",
              Debug_Get_Current_Stack_Info_Thunk'Unrestricted_Access);
         end if;
         if Reload_All_Scripts /= null then
            Registry.Add_Virtual (Class, "_reload_all_scripts", Reload_All_Scripts_Thunk'Unrestricted_Access);
         end if;
         if Reload_Scripts /= null then
            Registry.Add_Virtual (Class, "_reload_scripts", Reload_Scripts_Thunk'Unrestricted_Access);
         end if;
         if Reload_Tool_Script /= null then
            Registry.Add_Virtual (Class, "_reload_tool_script", Reload_Tool_Script_Thunk'Unrestricted_Access);
         end if;
         if Get_Public_Functions /= null then
            Registry.Add_Virtual (Class, "_get_public_functions", Get_Public_Functions_Thunk'Unrestricted_Access);
         end if;
         if Get_Public_Constants /= null then
            Registry.Add_Virtual (Class, "_get_public_constants", Get_Public_Constants_Thunk'Unrestricted_Access);
         end if;
         if Get_Public_Annotations /= null then
            Registry.Add_Virtual (Class, "_get_public_annotations", Get_Public_Annotations_Thunk'Unrestricted_Access);
         end if;
         if Profiling_Start /= null then
            Registry.Add_Virtual (Class, "_profiling_start", Profiling_Start_Thunk'Unrestricted_Access);
         end if;
         if Profiling_Stop /= null then
            Registry.Add_Virtual (Class, "_profiling_stop", Profiling_Stop_Thunk'Unrestricted_Access);
         end if;
         if Profiling_Set_Save_Native_Calls /= null then
            Registry.Add_Virtual (Class, "_profiling_set_save_native_calls",
              Profiling_Set_Save_Native_Calls_Thunk'Unrestricted_Access);
         end if;
         if Profiling_Get_Accumulated_Data /= null then
            Registry.Add_Virtual (Class, "_profiling_get_accumulated_data",
              Profiling_Get_Accumulated_Data_Thunk'Unrestricted_Access);
         end if;
         if Profiling_Get_Frame_Data /= null then
            Registry.Add_Virtual (Class, "_profiling_get_frame_data",
              Profiling_Get_Frame_Data_Thunk'Unrestricted_Access);
         end if;
         if Frame /= null then
            Registry.Add_Virtual (Class, "_frame", Frame_Thunk'Unrestricted_Access);
         end if;
         if Handles_Global_Class_Type /= null then
            Registry.Add_Virtual (Class, "_handles_global_class_type",
              Handles_Global_Class_Type_Thunk'Unrestricted_Access);
         end if;
         if Get_Global_Class_Name /= null then
            Registry.Add_Virtual (Class, "_get_global_class_name", Get_Global_Class_Name_Thunk'Unrestricted_Access);
         end if;
         if Notification /= null then
            Registry.Set_Notification (Class, Notify'Unrestricted_Access);
         end if;
         Registry.Register (Class);
         Run_Queued;
      end Register;

      procedure Add_Signal
        (Signal    : Standard.String;
         Arguments : Godot.Signals.Argument_List := Godot.Signals.NO_ARGUMENTS) is
      begin
         Registry.Add_Signal (Class, Signal, Arguments);
      end Add_Signal;

      type Method_Handler is new Godot.Callables.Handler with record
         Object : System.Address;
         Run    : Method;
      end record;

      overriding procedure Call
        (Self : in out Method_Handler; Arguments : Godot.Variant_Array; Result : in out Godot.Variant);

      overriding procedure Call
        (Self : in out Method_Handler; Arguments : Godot.Variant_Array; Result : in out Godot.Variant)
      is
         pragma Unreferenced (Result);
         Instance : constant System.Address := Registry.Instance_Of (Self.Object, Class);
      begin
         if System."=" (Instance, System.Null_Address) then
            raise Godot.Godot_Error with Name & ": the object of this Callable is gone";
         end if;
         Self.Run (Conversions.To_Pointer (Instance).all, Arguments);
      end Call;

      type Procedure_Binding is new Registry.Method_Binding with record
         Call : Method;
      end record;

      overriding procedure Invoke
        (Self      : Procedure_Binding;
         Instance  : System.Address;
         Arguments : Godot.Variant_Array;
         Result    : in out Godot.Variant);

      overriding procedure Invoke
        (Self      : Procedure_Binding;
         Instance  : System.Address;
         Arguments : Godot.Variant_Array;
         Result    : in out Godot.Variant)
      is
         pragma Unreferenced (Result);
      begin
         Self.Call (Conversions.To_Pointer (Instance).all, Arguments);
      end Invoke;

      type Function_Binding is new Registry.Method_Binding with record
         Call : Function_Method;
      end record;

      overriding procedure Invoke
        (Self      : Function_Binding;
         Instance  : System.Address;
         Arguments : Godot.Variant_Array;
         Result    : in out Godot.Variant);

      overriding procedure Invoke
        (Self      : Function_Binding;
         Instance  : System.Address;
         Arguments : Godot.Variant_Array;
         Result    : in out Godot.Variant) is
      begin
         Self.Call (Conversions.To_Pointer (Instance).all, Arguments, Result);
      end Invoke;

      type Getter_Binding is new Registry.Method_Binding with record
         Get : Getter;
      end record;

      overriding procedure Invoke
        (Self      : Getter_Binding;
         Instance  : System.Address;
         Arguments : Godot.Variant_Array;
         Result    : in out Godot.Variant);

      overriding procedure Invoke
        (Self      : Getter_Binding;
         Instance  : System.Address;
         Arguments : Godot.Variant_Array;
         Result    : in out Godot.Variant)
      is
         pragma Unreferenced (Arguments);
      begin
         Result := Self.Get (Conversions.To_Pointer (Instance).all);
      end Invoke;

      type Setter_Binding is new Registry.Method_Binding with record
         Set : Setter;
      end record;

      overriding procedure Invoke
        (Self      : Setter_Binding;
         Instance  : System.Address;
         Arguments : Godot.Variant_Array;
         Result    : in out Godot.Variant);

      overriding procedure Invoke
        (Self      : Setter_Binding;
         Instance  : System.Address;
         Arguments : Godot.Variant_Array;
         Result    : in out Godot.Variant)
      is
         pragma Unreferenced (Result);
      begin
         Self.Set (Conversions.To_Pointer (Instance).all, Arguments (Arguments'First));
      end Invoke;

      procedure Add_Method
        (Method_Name : Standard.String;
         Call        : not null Method;
         Arguments   : Godot.Signals.Argument_List := Godot.Signals.NO_ARGUMENTS;
         Defaults    : Godot.Variant_Array := Godot.NO_VARIANTS) is
      begin
         Registry.Add_Method
           (Class, Method_Name, new Procedure_Binding'(Call => Call), Arguments, Returns => False,
            Result => Godot.TYPE_NIL, Defaults => Defaults);
      end Add_Method;

      procedure Add_Method
        (Method_Name : Standard.String;
         Call        : not null Function_Method;
         Arguments   : Godot.Signals.Argument_List := Godot.Signals.NO_ARGUMENTS;
         Result      : Godot.Variant_Type := Godot.TYPE_NIL;
         Defaults    : Godot.Variant_Array := Godot.NO_VARIANTS) is
      begin
         Registry.Add_Method
           (Class, Method_Name, new Function_Binding'(Call => Call), Arguments, Returns => True,
            Result => Result, Defaults => Defaults);
      end Add_Method;

      procedure Add_Static_Method
        (Method_Name : Standard.String;
         Call        : not null Godot.Callables.Procedure_Access;
         Arguments   : Godot.Signals.Argument_List := Godot.Signals.NO_ARGUMENTS;
         Defaults    : Godot.Variant_Array := Godot.NO_VARIANTS) is
      begin
         Registry.Add_Static_Method (Class, Method_Name, Call, Arguments, Defaults);
      end Add_Static_Method;

      procedure Add_Static_Method
        (Method_Name : Standard.String;
         Call        : not null Godot.Callables.Function_Access;
         Arguments   : Godot.Signals.Argument_List := Godot.Signals.NO_ARGUMENTS;
         Result      : Godot.Variant_Type := Godot.TYPE_NIL;
         Defaults    : Godot.Variant_Array := Godot.NO_VARIANTS) is
      begin
         Registry.Add_Static_Method (Class, Method_Name, Call, Arguments, Result, Defaults);
      end Add_Static_Method;

      procedure Add_Property
        (Property    : Standard.String;
         Kind        : Godot.Variant_Type;
         Get         : not null Getter;
         Set         : Setter := null;
         Hint        : Godot.Global_Scope.PropertyHint := Godot.Global_Scope.PROPERTY_HINT_NONE;
         Hint_String : Standard.String := "";
         Usage       : Godot.Global_Scope.PropertyUsageFlags := Godot.Global_Scope.PROPERTY_USAGE_DEFAULT) is
      begin
         Registry.Add_Method
           (Class, "get_" & Property, new Getter_Binding'(Get => Get), Godot.Signals.NO_ARGUMENTS,
            Returns => True, Result => Kind);
         if Set /= null then
            Registry.Add_Method
              (Class, "set_" & Property, new Setter_Binding'(Set => Set), [("value", Kind)],
               Returns => False, Result => Godot.TYPE_NIL);
         end if;
         Registry.Add_Property
           (Class, Property, Kind, Interfaces.Unsigned_32 (Godot.Global_Scope.PropertyHint'Enum_Rep (Hint)),
            Hint_String, Interfaces.Unsigned_32 (Usage), (if Set = null then "" else "set_" & Property),
            "get_" & Property);
      end Add_Property;

      function To_Callable (Self : Extended; Call : not null Method) return Godot.Callable is
        (Godot.Callables.To_Callable
           (Method_Handler'(Object => Godot.Handle (Self), Run => Call), Target => Self));

      function Get (Item : Godot.Wrapper'Class) return access Extended is
        (Conversions.To_Pointer (Registry.Instance_Of (Godot.Handle (Item), Class)));

      package body Property is

         type Pointer_1 is access all Value;

         function Get_Thunk (Self : Extended) return Godot.Variant is (To_Variant (Get (Self)));

         procedure Set_Thunk (Self : in out Extended; Item : Godot.Variant) is
         begin
            Set (Self, From_Variant (Item));
         end Set_Thunk;

         procedure Add_To_Class is
         begin
            Add_Property
              (Property_Name, Kind_Of (Pointer_1'(null)), Get_Thunk'Unrestricted_Access,
               Set_Thunk'Unrestricted_Access, Hint, Hint_String, Usage);
         end Add_To_Class;

      begin
         Enqueue (Add_To_Class'Unrestricted_Access);
      end Property;

      package body Read_Only_Property is

         type Pointer_1 is access all Value;

         function Get_Thunk (Self : Extended) return Godot.Variant is (To_Variant (Get (Self)));

         procedure Add_To_Class is
         begin
            Add_Property
              (Property_Name, Kind_Of (Pointer_1'(null)), Get_Thunk'Unrestricted_Access,
               null, Hint, Hint_String, Usage);
         end Add_To_Class;

      begin
         Enqueue (Add_To_Class'Unrestricted_Access);
      end Read_Only_Property;

      package body Function_0 is

         type Pointer_0 is access all Result_Type;

         procedure Thunk
           (Self : in out Extended; Arguments : Godot.Variant_Array; Value : in out Godot.Variant) is
            pragma Unreferenced (Arguments);
         begin
            Value := To_Variant (Result_Type'(Call (Self)));
         end Thunk;

         procedure Add_To_Class is
         begin
            Add_Method (Method_Name, Thunk'Unrestricted_Access, Godot.Signals.NO_ARGUMENTS,
              Result => Kind_Of (Pointer_0'(null)));
         end Add_To_Class;

      begin
         Enqueue (Add_To_Class'Unrestricted_Access);
      end Function_0;

      package body Function_1 is

         type Pointer_1 is access all Argument_1;
         type Pointer_0 is access all Result_Type;

         procedure Thunk
           (Self : in out Extended; Arguments : Godot.Variant_Array; Value : in out Godot.Variant) is
         begin
            Value := To_Variant (Result_Type'(Call (Self, From_Variant (Arguments (Arguments'First + 0)))));
         end Thunk;

         procedure Add_To_Class is
         begin
            Add_Method (Method_Name, Thunk'Unrestricted_Access, [(+Name_1, Kind_Of (Pointer_1'(null)))],
              Result => Kind_Of (Pointer_0'(null)));
         end Add_To_Class;

      begin
         Enqueue (Add_To_Class'Unrestricted_Access);
      end Function_1;

      package body Function_2 is

         type Pointer_1 is access all Argument_1;
         type Pointer_2 is access all Argument_2;
         type Pointer_0 is access all Result_Type;

         procedure Thunk
           (Self : in out Extended; Arguments : Godot.Variant_Array; Value : in out Godot.Variant) is
         begin
            Value := To_Variant (Result_Type'(Call (Self, From_Variant (Arguments (Arguments'First + 0)),
              From_Variant (Arguments (Arguments'First + 1)))));
         end Thunk;

         procedure Add_To_Class is
         begin
            Add_Method (Method_Name, Thunk'Unrestricted_Access, [(+Name_1, Kind_Of (Pointer_1'(null))), (+Name_2,
              Kind_Of (Pointer_2'(null)))], Result => Kind_Of (Pointer_0'(null)));
         end Add_To_Class;

      begin
         Enqueue (Add_To_Class'Unrestricted_Access);
      end Function_2;

      package body Function_3 is

         type Pointer_1 is access all Argument_1;
         type Pointer_2 is access all Argument_2;
         type Pointer_3 is access all Argument_3;
         type Pointer_0 is access all Result_Type;

         procedure Thunk
           (Self : in out Extended; Arguments : Godot.Variant_Array; Value : in out Godot.Variant) is
         begin
            Value := To_Variant (Result_Type'(Call (Self, From_Variant (Arguments (Arguments'First + 0)),
              From_Variant (Arguments (Arguments'First + 1)), From_Variant (Arguments (Arguments'First + 2)))));
         end Thunk;

         procedure Add_To_Class is
         begin
            Add_Method (Method_Name, Thunk'Unrestricted_Access, [(+Name_1, Kind_Of (Pointer_1'(null))), (+Name_2,
              Kind_Of (Pointer_2'(null))), (+Name_3, Kind_Of (Pointer_3'(null)))],
              Result => Kind_Of (Pointer_0'(null)));
         end Add_To_Class;

      begin
         Enqueue (Add_To_Class'Unrestricted_Access);
      end Function_3;

      package body Function_4 is

         type Pointer_1 is access all Argument_1;
         type Pointer_2 is access all Argument_2;
         type Pointer_3 is access all Argument_3;
         type Pointer_4 is access all Argument_4;
         type Pointer_0 is access all Result_Type;

         procedure Thunk
           (Self : in out Extended; Arguments : Godot.Variant_Array; Value : in out Godot.Variant) is
         begin
            Value := To_Variant (Result_Type'(Call (Self, From_Variant (Arguments (Arguments'First + 0)),
              From_Variant (Arguments (Arguments'First + 1)), From_Variant (Arguments (Arguments'First + 2)),
              From_Variant (Arguments (Arguments'First + 3)))));
         end Thunk;

         procedure Add_To_Class is
         begin
            Add_Method (Method_Name, Thunk'Unrestricted_Access, [(+Name_1, Kind_Of (Pointer_1'(null))), (+Name_2,
              Kind_Of (Pointer_2'(null))), (+Name_3, Kind_Of (Pointer_3'(null))), (+Name_4,
              Kind_Of (Pointer_4'(null)))], Result => Kind_Of (Pointer_0'(null)));
         end Add_To_Class;

      begin
         Enqueue (Add_To_Class'Unrestricted_Access);
      end Function_4;

      package body Procedure_0 is

         procedure Thunk (Self : in out Extended; Arguments : Godot.Variant_Array) is
            pragma Unreferenced (Arguments);
         begin
            Call (Self);
         end Thunk;

         procedure Add_To_Class is
         begin
            Add_Method (Method_Name, Thunk'Unrestricted_Access, Godot.Signals.NO_ARGUMENTS);
         end Add_To_Class;

      begin
         Enqueue (Add_To_Class'Unrestricted_Access);
      end Procedure_0;

      package body Procedure_1 is

         type Pointer_1 is access all Argument_1;

         procedure Thunk (Self : in out Extended; Arguments : Godot.Variant_Array) is
         begin
            Call (Self, From_Variant (Arguments (Arguments'First + 0)));
         end Thunk;

         procedure Add_To_Class is
         begin
            Add_Method (Method_Name, Thunk'Unrestricted_Access, [(+Name_1, Kind_Of (Pointer_1'(null)))]);
         end Add_To_Class;

      begin
         Enqueue (Add_To_Class'Unrestricted_Access);
      end Procedure_1;

      package body Procedure_2 is

         type Pointer_1 is access all Argument_1;
         type Pointer_2 is access all Argument_2;

         procedure Thunk (Self : in out Extended; Arguments : Godot.Variant_Array) is
         begin
            Call (Self, From_Variant (Arguments (Arguments'First + 0)), From_Variant (Arguments (Arguments'First + 1)));
         end Thunk;

         procedure Add_To_Class is
         begin
            Add_Method (Method_Name, Thunk'Unrestricted_Access, [(+Name_1, Kind_Of (Pointer_1'(null))), (+Name_2,
              Kind_Of (Pointer_2'(null)))]);
         end Add_To_Class;

      begin
         Enqueue (Add_To_Class'Unrestricted_Access);
      end Procedure_2;

      package body Procedure_3 is

         type Pointer_1 is access all Argument_1;
         type Pointer_2 is access all Argument_2;
         type Pointer_3 is access all Argument_3;

         procedure Thunk (Self : in out Extended; Arguments : Godot.Variant_Array) is
         begin
            Call (Self, From_Variant (Arguments (Arguments'First + 0)), From_Variant (Arguments (Arguments'First + 1)),
              From_Variant (Arguments (Arguments'First + 2)));
         end Thunk;

         procedure Add_To_Class is
         begin
            Add_Method (Method_Name, Thunk'Unrestricted_Access, [(+Name_1, Kind_Of (Pointer_1'(null))), (+Name_2,
              Kind_Of (Pointer_2'(null))), (+Name_3, Kind_Of (Pointer_3'(null)))]);
         end Add_To_Class;

      begin
         Enqueue (Add_To_Class'Unrestricted_Access);
      end Procedure_3;

      package body Procedure_4 is

         type Pointer_1 is access all Argument_1;
         type Pointer_2 is access all Argument_2;
         type Pointer_3 is access all Argument_3;
         type Pointer_4 is access all Argument_4;

         procedure Thunk (Self : in out Extended; Arguments : Godot.Variant_Array) is
         begin
            Call (Self, From_Variant (Arguments (Arguments'First + 0)), From_Variant (Arguments (Arguments'First + 1)),
              From_Variant (Arguments (Arguments'First + 2)), From_Variant (Arguments (Arguments'First + 3)));
         end Thunk;

         procedure Add_To_Class is
         begin
            Add_Method (Method_Name, Thunk'Unrestricted_Access, [(+Name_1, Kind_Of (Pointer_1'(null))), (+Name_2,
              Kind_Of (Pointer_2'(null))), (+Name_3, Kind_Of (Pointer_3'(null))), (+Name_4,
              Kind_Of (Pointer_4'(null)))]);
         end Add_To_Class;

      begin
         Enqueue (Add_To_Class'Unrestricted_Access);
      end Procedure_4;

      package body Signal_0 is

         procedure Emit (Self : Extended) is
         begin
            Self.Emit_Signal (Godot.StringName'(Godot."+" (Signal_Name)));
         end Emit;

         procedure Add_To_Class is
         begin
            Add_Signal (Signal_Name, Godot.Signals.NO_ARGUMENTS);
         end Add_To_Class;

      begin
         Enqueue (Add_To_Class'Unrestricted_Access);
      end Signal_0;

      package body Signal_1 is

         type Pointer_1 is access all Argument_1;

         procedure Emit (Self : Extended; Item_1 : Argument_1) is
         begin
            Self.Emit_Signal (Godot.StringName'(Godot."+" (Signal_Name)), [To_Variant (Item_1)]);
         end Emit;

         procedure Add_To_Class is
         begin
            Add_Signal (Signal_Name, [(+Name_1, Kind_Of (Pointer_1'(null)))]);
         end Add_To_Class;

      begin
         Enqueue (Add_To_Class'Unrestricted_Access);
      end Signal_1;

      package body Signal_2 is

         type Pointer_1 is access all Argument_1;
         type Pointer_2 is access all Argument_2;

         procedure Emit (Self : Extended; Item_1 : Argument_1; Item_2 : Argument_2) is
         begin
            Self.Emit_Signal (Godot.StringName'(Godot."+" (Signal_Name)), [To_Variant (Item_1), To_Variant (Item_2)]);
         end Emit;

         procedure Add_To_Class is
         begin
            Add_Signal (Signal_Name, [(+Name_1, Kind_Of (Pointer_1'(null))), (+Name_2, Kind_Of (Pointer_2'(null)))]);
         end Add_To_Class;

      begin
         Enqueue (Add_To_Class'Unrestricted_Access);
      end Signal_2;

      package body Signal_3 is

         type Pointer_1 is access all Argument_1;
         type Pointer_2 is access all Argument_2;
         type Pointer_3 is access all Argument_3;

         procedure Emit (Self : Extended; Item_1 : Argument_1; Item_2 : Argument_2; Item_3 : Argument_3) is
         begin
            Self.Emit_Signal (Godot.StringName'(Godot."+" (Signal_Name)), [To_Variant (Item_1), To_Variant (Item_2),
              To_Variant (Item_3)]);
         end Emit;

         procedure Add_To_Class is
         begin
            Add_Signal (Signal_Name, [(+Name_1, Kind_Of (Pointer_1'(null))), (+Name_2, Kind_Of (Pointer_2'(null))),
              (+Name_3, Kind_Of (Pointer_3'(null)))]);
         end Add_To_Class;

      begin
         Enqueue (Add_To_Class'Unrestricted_Access);
      end Signal_3;

      package body Signal_4 is

         type Pointer_1 is access all Argument_1;
         type Pointer_2 is access all Argument_2;
         type Pointer_3 is access all Argument_3;
         type Pointer_4 is access all Argument_4;

         procedure Emit
           (Self : Extended; Item_1 : Argument_1; Item_2 : Argument_2; Item_3 : Argument_3; Item_4 : Argument_4) is
         begin
            Self.Emit_Signal (Godot.StringName'(Godot."+" (Signal_Name)), [To_Variant (Item_1), To_Variant (Item_2),
              To_Variant (Item_3), To_Variant (Item_4)]);
         end Emit;

         procedure Add_To_Class is
         begin
            Add_Signal (Signal_Name, [(+Name_1, Kind_Of (Pointer_1'(null))), (+Name_2, Kind_Of (Pointer_2'(null))),
              (+Name_3, Kind_Of (Pointer_3'(null))), (+Name_4, Kind_Of (Pointer_4'(null)))]);
         end Add_To_Class;

      begin
         Enqueue (Add_To_Class'Unrestricted_Access);
      end Signal_4;

   end Extension;

   procedure Register is
   begin
      Runtime.Register_Class ("ScriptLanguageExtension", Godot.ScriptLanguageExtension.ScriptLanguageExtension'Tag,
        Make'Access, Counted => False);
   end Register;

begin
   Register;
end Godot.ScriptLanguageExtension;
