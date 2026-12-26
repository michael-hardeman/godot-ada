--  GENERATED from extension_api.json by tools/generate.py. DO NOT EDIT.
--  Regenerate with: make generate

with Interfaces;
with Godot.Registry;
with Godot.Runtime;
with System.Address_To_Access_Conversions;

package body Godot.Virtuals.ScriptLanguageExtension is

   pragma Warnings (Off, "use clause for*");
   use type Interfaces.Integer_64;
   use type Interfaces.Unsigned_8;
   use type System.Address;
   pragma Warnings (On, "use clause for*");
   pragma Warnings (Off, "formal parameter*is not referenced");

   procedure Get_Name (Instance, Arguments, Result : System.Address) is
      package Conversions is new System.Address_To_Access_Conversions (Extended);
      Self : Extended renames Conversions.To_Pointer (Instance).all;
   begin
      if Callback = null then
         return;
      end if;
      Godot.Store (Result, Callback (Self));
   end Get_Name;

   procedure Init (Instance, Arguments, Result : System.Address) is
      package Conversions is new System.Address_To_Access_Conversions (Extended);
      Self : Extended renames Conversions.To_Pointer (Instance).all;
   begin
      if Callback = null then
         return;
      end if;
      Callback (Self);
   end Init;

   procedure Get_Type (Instance, Arguments, Result : System.Address) is
      package Conversions is new System.Address_To_Access_Conversions (Extended);
      Self : Extended renames Conversions.To_Pointer (Instance).all;
   begin
      if Callback = null then
         return;
      end if;
      Godot.Store (Result, Callback (Self));
   end Get_Type;

   procedure Get_Extension (Instance, Arguments, Result : System.Address) is
      package Conversions is new System.Address_To_Access_Conversions (Extended);
      Self : Extended renames Conversions.To_Pointer (Instance).all;
   begin
      if Callback = null then
         return;
      end if;
      Godot.Store (Result, Callback (Self));
   end Get_Extension;

   procedure Finish (Instance, Arguments, Result : System.Address) is
      package Conversions is new System.Address_To_Access_Conversions (Extended);
      Self : Extended renames Conversions.To_Pointer (Instance).all;
   begin
      if Callback = null then
         return;
      end if;
      Callback (Self);
   end Finish;

   procedure Get_Reserved_Words (Instance, Arguments, Result : System.Address) is
      package Conversions is new System.Address_To_Access_Conversions (Extended);
      Self : Extended renames Conversions.To_Pointer (Instance).all;
   begin
      if Callback = null then
         return;
      end if;
      Godot.Store (Result, Callback (Self));
   end Get_Reserved_Words;

   procedure Is_Control_Flow_Keyword (Instance, Arguments, Result : System.Address) is
      package Conversions is new System.Address_To_Access_Conversions (Extended);
      Self : Extended renames Conversions.To_Pointer (Instance).all;
   begin
      if Callback = null then
         return;
      end if;
      declare
         Stored : Interfaces.Unsigned_8 with Import, Address => Result;
         Value  : constant Boolean := Callback (Self, Godot.GString_At (Registry.Argument (Arguments, 1)));
      begin
         Stored := Boolean'Pos (Value);
      end;
   end Is_Control_Flow_Keyword;

   procedure Get_Comment_Delimiters (Instance, Arguments, Result : System.Address) is
      package Conversions is new System.Address_To_Access_Conversions (Extended);
      Self : Extended renames Conversions.To_Pointer (Instance).all;
   begin
      if Callback = null then
         return;
      end if;
      Godot.Store (Result, Callback (Self));
   end Get_Comment_Delimiters;

   procedure Get_Doc_Comment_Delimiters (Instance, Arguments, Result : System.Address) is
      package Conversions is new System.Address_To_Access_Conversions (Extended);
      Self : Extended renames Conversions.To_Pointer (Instance).all;
   begin
      if Callback = null then
         return;
      end if;
      Godot.Store (Result, Callback (Self));
   end Get_Doc_Comment_Delimiters;

   procedure Get_String_Delimiters (Instance, Arguments, Result : System.Address) is
      package Conversions is new System.Address_To_Access_Conversions (Extended);
      Self : Extended renames Conversions.To_Pointer (Instance).all;
   begin
      if Callback = null then
         return;
      end if;
      Godot.Store (Result, Callback (Self));
   end Get_String_Delimiters;

   procedure Make_Template (Instance, Arguments, Result : System.Address) is
      package Conversions is new System.Address_To_Access_Conversions (Extended);
      Self : Extended renames Conversions.To_Pointer (Instance).all;
   begin
      if Callback = null then
         return;
      end if;
      declare
         Stored : System.Address with Import, Address => Result;
         Value  : constant Godot.Script.Script'Class := Callback (Self, Godot.GString_At (Registry.Argument (Arguments,
           1)), Godot.GString_At (Registry.Argument (Arguments, 2)), Godot.GString_At (Registry.Argument (Arguments,
           3)));
      begin
         Stored := Godot.Handle (Value);
         if Stored /= System.Null_Address then
            Runtime.Reference (Stored);  --  The engine takes this reference.
         end if;
      end;
   end Make_Template;

   procedure Get_Built_In_Templates (Instance, Arguments, Result : System.Address) is
      package Conversions is new System.Address_To_Access_Conversions (Extended);
      Self : Extended renames Conversions.To_Pointer (Instance).all;
   begin
      if Callback = null then
         return;
      end if;
      Godot.Store (Result, Callback (Self, Godot.StringName_At (Registry.Argument (Arguments, 1))));
   end Get_Built_In_Templates;

   procedure Is_Using_Templates (Instance, Arguments, Result : System.Address) is
      package Conversions is new System.Address_To_Access_Conversions (Extended);
      Self : Extended renames Conversions.To_Pointer (Instance).all;
   begin
      if Callback = null then
         return;
      end if;
      declare
         Stored : Interfaces.Unsigned_8 with Import, Address => Result;
         Value  : constant Boolean := Callback (Self);
      begin
         Stored := Boolean'Pos (Value);
      end;
   end Is_Using_Templates;

   procedure Validate (Instance, Arguments, Result : System.Address) is
      package Conversions is new System.Address_To_Access_Conversions (Extended);
      Self : Extended renames Conversions.To_Pointer (Instance).all;
      Validate_Functions_Value : Interfaces.Unsigned_8 with Import, Address => Registry.Argument (Arguments, 3);
      Validate_Errors_Value : Interfaces.Unsigned_8 with Import, Address => Registry.Argument (Arguments, 4);
      Validate_Warnings_Value : Interfaces.Unsigned_8 with Import, Address => Registry.Argument (Arguments, 5);
      Validate_Safe_Lines_Value : Interfaces.Unsigned_8 with Import, Address => Registry.Argument (Arguments, 6);
   begin
      if Callback = null then
         return;
      end if;
      Godot.Store (Result, Callback (Self, Godot.GString_At (Registry.Argument (Arguments, 1)),
        Godot.GString_At (Registry.Argument (Arguments, 2)), Validate_Functions_Value /= 0, Validate_Errors_Value /= 0,
        Validate_Warnings_Value /= 0, Validate_Safe_Lines_Value /= 0));
   end Validate;

   procedure Validate_Path (Instance, Arguments, Result : System.Address) is
      package Conversions is new System.Address_To_Access_Conversions (Extended);
      Self : Extended renames Conversions.To_Pointer (Instance).all;
   begin
      if Callback = null then
         return;
      end if;
      Godot.Store (Result, Callback (Self, Godot.GString_At (Registry.Argument (Arguments, 1))));
   end Validate_Path;

   procedure Create_Script (Instance, Arguments, Result : System.Address) is
      package Conversions is new System.Address_To_Access_Conversions (Extended);
      Self : Extended renames Conversions.To_Pointer (Instance).all;
   begin
      if Callback = null then
         return;
      end if;
      declare
         Stored : System.Address with Import, Address => Result;
         Value  : constant Godot.Object.Object'Class := Callback (Self);
      begin
         Stored := Godot.Handle (Value);
      end;
   end Create_Script;

   procedure Has_Named_Classes (Instance, Arguments, Result : System.Address) is
      package Conversions is new System.Address_To_Access_Conversions (Extended);
      Self : Extended renames Conversions.To_Pointer (Instance).all;
   begin
      if Callback = null then
         return;
      end if;
      declare
         Stored : Interfaces.Unsigned_8 with Import, Address => Result;
         Value  : constant Boolean := Callback (Self);
      begin
         Stored := Boolean'Pos (Value);
      end;
   end Has_Named_Classes;

   procedure Get_Recognized_Extensions (Instance, Arguments, Result : System.Address) is
      package Conversions is new System.Address_To_Access_Conversions (Extended);
      Self : Extended renames Conversions.To_Pointer (Instance).all;
   begin
      if Callback = null then
         return;
      end if;
      Godot.Store (Result, Callback (Self));
   end Get_Recognized_Extensions;

   procedure Supports_Builtin_Mode (Instance, Arguments, Result : System.Address) is
      package Conversions is new System.Address_To_Access_Conversions (Extended);
      Self : Extended renames Conversions.To_Pointer (Instance).all;
   begin
      if Callback = null then
         return;
      end if;
      declare
         Stored : Interfaces.Unsigned_8 with Import, Address => Result;
         Value  : constant Boolean := Callback (Self);
      begin
         Stored := Boolean'Pos (Value);
      end;
   end Supports_Builtin_Mode;

   procedure Supports_Documentation (Instance, Arguments, Result : System.Address) is
      package Conversions is new System.Address_To_Access_Conversions (Extended);
      Self : Extended renames Conversions.To_Pointer (Instance).all;
   begin
      if Callback = null then
         return;
      end if;
      declare
         Stored : Interfaces.Unsigned_8 with Import, Address => Result;
         Value  : constant Boolean := Callback (Self);
      begin
         Stored := Boolean'Pos (Value);
      end;
   end Supports_Documentation;

   procedure Can_Inherit_From_File (Instance, Arguments, Result : System.Address) is
      package Conversions is new System.Address_To_Access_Conversions (Extended);
      Self : Extended renames Conversions.To_Pointer (Instance).all;
   begin
      if Callback = null then
         return;
      end if;
      declare
         Stored : Interfaces.Unsigned_8 with Import, Address => Result;
         Value  : constant Boolean := Callback (Self);
      begin
         Stored := Boolean'Pos (Value);
      end;
   end Can_Inherit_From_File;

   procedure Find_Function (Instance, Arguments, Result : System.Address) is
      package Conversions is new System.Address_To_Access_Conversions (Extended);
      Self : Extended renames Conversions.To_Pointer (Instance).all;
   begin
      if Callback = null then
         return;
      end if;
      declare
         Stored : Interfaces.Integer_64 with Import, Address => Result;
         Value  : constant Integer := Callback (Self, Godot.GString_At (Registry.Argument (Arguments, 1)),
           Godot.GString_At (Registry.Argument (Arguments, 2)));
      begin
         Stored := Interfaces.Integer_64 (Value);
      end;
   end Find_Function;

   procedure Make_Function (Instance, Arguments, Result : System.Address) is
      package Conversions is new System.Address_To_Access_Conversions (Extended);
      Self : Extended renames Conversions.To_Pointer (Instance).all;
   begin
      if Callback = null then
         return;
      end if;
      Godot.Store (Result, Callback (Self, Godot.GString_At (Registry.Argument (Arguments, 1)),
        Godot.GString_At (Registry.Argument (Arguments, 2)), Godot.PackedStringArray_At (Registry.Argument (Arguments,
        3))));
   end Make_Function;

   procedure Can_Make_Function (Instance, Arguments, Result : System.Address) is
      package Conversions is new System.Address_To_Access_Conversions (Extended);
      Self : Extended renames Conversions.To_Pointer (Instance).all;
   begin
      if Callback = null then
         return;
      end if;
      declare
         Stored : Interfaces.Unsigned_8 with Import, Address => Result;
         Value  : constant Boolean := Callback (Self);
      begin
         Stored := Boolean'Pos (Value);
      end;
   end Can_Make_Function;

   procedure Open_In_External_Editor (Instance, Arguments, Result : System.Address) is
      package Conversions is new System.Address_To_Access_Conversions (Extended);
      Self : Extended renames Conversions.To_Pointer (Instance).all;
      Script_Value_Value : System.Address with Import, Address => Registry.Argument (Arguments, 1);
      Line_Value : Interfaces.Integer_64 with Import, Address => Registry.Argument (Arguments, 2);
      Column_Value : Interfaces.Integer_64 with Import, Address => Registry.Argument (Arguments, 3);
   begin
      if Callback = null then
         return;
      end if;
      declare
         Stored : Interfaces.Integer_64 with Import, Address => Result;
         Value  : constant Godot.Global_Scope.Error := Callback (Self,
           Godot.Script.Script'Class (Runtime.Wrap (Script_Value_Value, Godot.Script.Script'Tag, Counted => True,
           Owned => False)), Integer (Line_Value), Integer (Column_Value));
      begin
         Stored := Godot.Global_Scope.Error'Enum_Rep (Value);
      end;
   end Open_In_External_Editor;

   procedure Overrides_External_Editor (Instance, Arguments, Result : System.Address) is
      package Conversions is new System.Address_To_Access_Conversions (Extended);
      Self : Extended renames Conversions.To_Pointer (Instance).all;
   begin
      if Callback = null then
         return;
      end if;
      declare
         Stored : Interfaces.Unsigned_8 with Import, Address => Result;
         Value  : constant Boolean := Callback (Self);
      begin
         Stored := Boolean'Pos (Value);
      end;
   end Overrides_External_Editor;

   procedure Preferred_File_Name_Casing (Instance, Arguments, Result : System.Address) is
      package Conversions is new System.Address_To_Access_Conversions (Extended);
      Self : Extended renames Conversions.To_Pointer (Instance).all;
   begin
      if Callback = null then
         return;
      end if;
      declare
         Stored : Interfaces.Integer_64 with Import, Address => Result;
         Value  : constant Godot.ScriptLanguage.ScriptNameCasing := Callback (Self);
      begin
         Stored := Godot.ScriptLanguage.ScriptNameCasing'Enum_Rep (Value);
      end;
   end Preferred_File_Name_Casing;

   procedure Complete_Code (Instance, Arguments, Result : System.Address) is
      package Conversions is new System.Address_To_Access_Conversions (Extended);
      Self : Extended renames Conversions.To_Pointer (Instance).all;
      Owner_Value : System.Address with Import, Address => Registry.Argument (Arguments, 3);
   begin
      if Callback = null then
         return;
      end if;
      Godot.Store (Result, Callback (Self, Godot.GString_At (Registry.Argument (Arguments, 1)),
        Godot.GString_At (Registry.Argument (Arguments, 2)), Godot.Object.Object'Class (Runtime.Wrap (Owner_Value,
        Godot.Object.Object'Tag, Counted => False, Owned => False))));
   end Complete_Code;

   procedure Lookup_Code (Instance, Arguments, Result : System.Address) is
      package Conversions is new System.Address_To_Access_Conversions (Extended);
      Self : Extended renames Conversions.To_Pointer (Instance).all;
      Owner_Value : System.Address with Import, Address => Registry.Argument (Arguments, 4);
   begin
      if Callback = null then
         return;
      end if;
      Godot.Store (Result, Callback (Self, Godot.GString_At (Registry.Argument (Arguments, 1)),
        Godot.GString_At (Registry.Argument (Arguments, 2)), Godot.GString_At (Registry.Argument (Arguments, 3)),
        Godot.Object.Object'Class (Runtime.Wrap (Owner_Value, Godot.Object.Object'Tag, Counted => False,
        Owned => False))));
   end Lookup_Code;

   procedure Auto_Indent_Code (Instance, Arguments, Result : System.Address) is
      package Conversions is new System.Address_To_Access_Conversions (Extended);
      Self : Extended renames Conversions.To_Pointer (Instance).all;
      From_Line_Value : Interfaces.Integer_64 with Import, Address => Registry.Argument (Arguments, 2);
      To_Line_Value : Interfaces.Integer_64 with Import, Address => Registry.Argument (Arguments, 3);
   begin
      if Callback = null then
         return;
      end if;
      Godot.Store (Result, Callback (Self, Godot.GString_At (Registry.Argument (Arguments, 1)),
        Integer (From_Line_Value), Integer (To_Line_Value)));
   end Auto_Indent_Code;

   procedure Add_Global_Constant (Instance, Arguments, Result : System.Address) is
      package Conversions is new System.Address_To_Access_Conversions (Extended);
      Self : Extended renames Conversions.To_Pointer (Instance).all;
   begin
      if Callback = null then
         return;
      end if;
      Callback (Self, Godot.StringName_At (Registry.Argument (Arguments, 1)),
        Godot.Variant_At (Registry.Argument (Arguments, 2)));
   end Add_Global_Constant;

   procedure Add_Named_Global_Constant (Instance, Arguments, Result : System.Address) is
      package Conversions is new System.Address_To_Access_Conversions (Extended);
      Self : Extended renames Conversions.To_Pointer (Instance).all;
   begin
      if Callback = null then
         return;
      end if;
      Callback (Self, Godot.StringName_At (Registry.Argument (Arguments, 1)),
        Godot.Variant_At (Registry.Argument (Arguments, 2)));
   end Add_Named_Global_Constant;

   procedure Remove_Named_Global_Constant (Instance, Arguments, Result : System.Address) is
      package Conversions is new System.Address_To_Access_Conversions (Extended);
      Self : Extended renames Conversions.To_Pointer (Instance).all;
   begin
      if Callback = null then
         return;
      end if;
      Callback (Self, Godot.StringName_At (Registry.Argument (Arguments, 1)));
   end Remove_Named_Global_Constant;

   procedure Thread_Enter (Instance, Arguments, Result : System.Address) is
      package Conversions is new System.Address_To_Access_Conversions (Extended);
      Self : Extended renames Conversions.To_Pointer (Instance).all;
   begin
      if Callback = null then
         return;
      end if;
      Callback (Self);
   end Thread_Enter;

   procedure Thread_Exit (Instance, Arguments, Result : System.Address) is
      package Conversions is new System.Address_To_Access_Conversions (Extended);
      Self : Extended renames Conversions.To_Pointer (Instance).all;
   begin
      if Callback = null then
         return;
      end if;
      Callback (Self);
   end Thread_Exit;

   procedure Debug_Get_Error (Instance, Arguments, Result : System.Address) is
      package Conversions is new System.Address_To_Access_Conversions (Extended);
      Self : Extended renames Conversions.To_Pointer (Instance).all;
   begin
      if Callback = null then
         return;
      end if;
      Godot.Store (Result, Callback (Self));
   end Debug_Get_Error;

   procedure Debug_Get_Stack_Level_Count (Instance, Arguments, Result : System.Address) is
      package Conversions is new System.Address_To_Access_Conversions (Extended);
      Self : Extended renames Conversions.To_Pointer (Instance).all;
   begin
      if Callback = null then
         return;
      end if;
      declare
         Stored : Interfaces.Integer_64 with Import, Address => Result;
         Value  : constant Integer := Callback (Self);
      begin
         Stored := Interfaces.Integer_64 (Value);
      end;
   end Debug_Get_Stack_Level_Count;

   procedure Debug_Get_Stack_Level_Line (Instance, Arguments, Result : System.Address) is
      package Conversions is new System.Address_To_Access_Conversions (Extended);
      Self : Extended renames Conversions.To_Pointer (Instance).all;
      Level_Value : Interfaces.Integer_64 with Import, Address => Registry.Argument (Arguments, 1);
   begin
      if Callback = null then
         return;
      end if;
      declare
         Stored : Interfaces.Integer_64 with Import, Address => Result;
         Value  : constant Integer := Callback (Self, Integer (Level_Value));
      begin
         Stored := Interfaces.Integer_64 (Value);
      end;
   end Debug_Get_Stack_Level_Line;

   procedure Debug_Get_Stack_Level_Function (Instance, Arguments, Result : System.Address) is
      package Conversions is new System.Address_To_Access_Conversions (Extended);
      Self : Extended renames Conversions.To_Pointer (Instance).all;
      Level_Value : Interfaces.Integer_64 with Import, Address => Registry.Argument (Arguments, 1);
   begin
      if Callback = null then
         return;
      end if;
      Godot.Store (Result, Callback (Self, Integer (Level_Value)));
   end Debug_Get_Stack_Level_Function;

   procedure Debug_Get_Stack_Level_Source (Instance, Arguments, Result : System.Address) is
      package Conversions is new System.Address_To_Access_Conversions (Extended);
      Self : Extended renames Conversions.To_Pointer (Instance).all;
      Level_Value : Interfaces.Integer_64 with Import, Address => Registry.Argument (Arguments, 1);
   begin
      if Callback = null then
         return;
      end if;
      Godot.Store (Result, Callback (Self, Integer (Level_Value)));
   end Debug_Get_Stack_Level_Source;

   procedure Debug_Get_Stack_Level_Locals (Instance, Arguments, Result : System.Address) is
      package Conversions is new System.Address_To_Access_Conversions (Extended);
      Self : Extended renames Conversions.To_Pointer (Instance).all;
      Level_Value : Interfaces.Integer_64 with Import, Address => Registry.Argument (Arguments, 1);
      Max_Subitems_Value : Interfaces.Integer_64 with Import, Address => Registry.Argument (Arguments, 2);
      Max_Depth_Value : Interfaces.Integer_64 with Import, Address => Registry.Argument (Arguments, 3);
   begin
      if Callback = null then
         return;
      end if;
      Godot.Store (Result, Callback (Self, Integer (Level_Value), Integer (Max_Subitems_Value),
        Integer (Max_Depth_Value)));
   end Debug_Get_Stack_Level_Locals;

   procedure Debug_Get_Stack_Level_Members (Instance, Arguments, Result : System.Address) is
      package Conversions is new System.Address_To_Access_Conversions (Extended);
      Self : Extended renames Conversions.To_Pointer (Instance).all;
      Level_Value : Interfaces.Integer_64 with Import, Address => Registry.Argument (Arguments, 1);
      Max_Subitems_Value : Interfaces.Integer_64 with Import, Address => Registry.Argument (Arguments, 2);
      Max_Depth_Value : Interfaces.Integer_64 with Import, Address => Registry.Argument (Arguments, 3);
   begin
      if Callback = null then
         return;
      end if;
      Godot.Store (Result, Callback (Self, Integer (Level_Value), Integer (Max_Subitems_Value),
        Integer (Max_Depth_Value)));
   end Debug_Get_Stack_Level_Members;

   procedure Debug_Get_Stack_Level_Instance (Instance, Arguments, Result : System.Address) is
      package Conversions is new System.Address_To_Access_Conversions (Extended);
      Self : Extended renames Conversions.To_Pointer (Instance).all;
      Level_Value : Interfaces.Integer_64 with Import, Address => Registry.Argument (Arguments, 1);
   begin
      if Callback = null then
         return;
      end if;
      declare
         Stored : System.Address with Import, Address => Result;
         Value  : constant System.Address := Callback (Self, Integer (Level_Value));
      begin
         Stored := Value;
      end;
   end Debug_Get_Stack_Level_Instance;

   procedure Debug_Get_Globals (Instance, Arguments, Result : System.Address) is
      package Conversions is new System.Address_To_Access_Conversions (Extended);
      Self : Extended renames Conversions.To_Pointer (Instance).all;
      Max_Subitems_Value : Interfaces.Integer_64 with Import, Address => Registry.Argument (Arguments, 1);
      Max_Depth_Value : Interfaces.Integer_64 with Import, Address => Registry.Argument (Arguments, 2);
   begin
      if Callback = null then
         return;
      end if;
      Godot.Store (Result, Callback (Self, Integer (Max_Subitems_Value), Integer (Max_Depth_Value)));
   end Debug_Get_Globals;

   procedure Debug_Parse_Stack_Level_Expression (Instance, Arguments, Result : System.Address) is
      package Conversions is new System.Address_To_Access_Conversions (Extended);
      Self : Extended renames Conversions.To_Pointer (Instance).all;
      Level_Value : Interfaces.Integer_64 with Import, Address => Registry.Argument (Arguments, 1);
      Max_Subitems_Value : Interfaces.Integer_64 with Import, Address => Registry.Argument (Arguments, 3);
      Max_Depth_Value : Interfaces.Integer_64 with Import, Address => Registry.Argument (Arguments, 4);
   begin
      if Callback = null then
         return;
      end if;
      Godot.Store (Result, Callback (Self, Integer (Level_Value), Godot.GString_At (Registry.Argument (Arguments, 2)),
        Integer (Max_Subitems_Value), Integer (Max_Depth_Value)));
   end Debug_Parse_Stack_Level_Expression;

   procedure Debug_Get_Current_Stack_Info (Instance, Arguments, Result : System.Address) is
      package Conversions is new System.Address_To_Access_Conversions (Extended);
      Self : Extended renames Conversions.To_Pointer (Instance).all;
   begin
      if Callback = null then
         return;
      end if;
      Godot.Store (Result, Callback (Self));
   end Debug_Get_Current_Stack_Info;

   procedure Reload_All_Scripts (Instance, Arguments, Result : System.Address) is
      package Conversions is new System.Address_To_Access_Conversions (Extended);
      Self : Extended renames Conversions.To_Pointer (Instance).all;
   begin
      if Callback = null then
         return;
      end if;
      Callback (Self);
   end Reload_All_Scripts;

   procedure Reload_Scripts (Instance, Arguments, Result : System.Address) is
      package Conversions is new System.Address_To_Access_Conversions (Extended);
      Self : Extended renames Conversions.To_Pointer (Instance).all;
      Soft_Reload_Value : Interfaces.Unsigned_8 with Import, Address => Registry.Argument (Arguments, 2);
   begin
      if Callback = null then
         return;
      end if;
      Callback (Self, Godot.GArray_At (Registry.Argument (Arguments, 1)), Soft_Reload_Value /= 0);
   end Reload_Scripts;

   procedure Reload_Tool_Script (Instance, Arguments, Result : System.Address) is
      package Conversions is new System.Address_To_Access_Conversions (Extended);
      Self : Extended renames Conversions.To_Pointer (Instance).all;
      Script_Value_Value : System.Address with Import, Address => Registry.Argument (Arguments, 1);
      Soft_Reload_Value : Interfaces.Unsigned_8 with Import, Address => Registry.Argument (Arguments, 2);
   begin
      if Callback = null then
         return;
      end if;
      Callback (Self, Godot.Script.Script'Class (Runtime.Wrap (Script_Value_Value, Godot.Script.Script'Tag,
        Counted => True, Owned => False)), Soft_Reload_Value /= 0);
   end Reload_Tool_Script;

   procedure Get_Public_Functions (Instance, Arguments, Result : System.Address) is
      package Conversions is new System.Address_To_Access_Conversions (Extended);
      Self : Extended renames Conversions.To_Pointer (Instance).all;
   begin
      if Callback = null then
         return;
      end if;
      Godot.Store (Result, Callback (Self));
   end Get_Public_Functions;

   procedure Get_Public_Constants (Instance, Arguments, Result : System.Address) is
      package Conversions is new System.Address_To_Access_Conversions (Extended);
      Self : Extended renames Conversions.To_Pointer (Instance).all;
   begin
      if Callback = null then
         return;
      end if;
      Godot.Store (Result, Callback (Self));
   end Get_Public_Constants;

   procedure Get_Public_Annotations (Instance, Arguments, Result : System.Address) is
      package Conversions is new System.Address_To_Access_Conversions (Extended);
      Self : Extended renames Conversions.To_Pointer (Instance).all;
   begin
      if Callback = null then
         return;
      end if;
      Godot.Store (Result, Callback (Self));
   end Get_Public_Annotations;

   procedure Profiling_Start (Instance, Arguments, Result : System.Address) is
      package Conversions is new System.Address_To_Access_Conversions (Extended);
      Self : Extended renames Conversions.To_Pointer (Instance).all;
   begin
      if Callback = null then
         return;
      end if;
      Callback (Self);
   end Profiling_Start;

   procedure Profiling_Stop (Instance, Arguments, Result : System.Address) is
      package Conversions is new System.Address_To_Access_Conversions (Extended);
      Self : Extended renames Conversions.To_Pointer (Instance).all;
   begin
      if Callback = null then
         return;
      end if;
      Callback (Self);
   end Profiling_Stop;

   procedure Profiling_Set_Save_Native_Calls (Instance, Arguments, Result : System.Address) is
      package Conversions is new System.Address_To_Access_Conversions (Extended);
      Self : Extended renames Conversions.To_Pointer (Instance).all;
      Enable_Value : Interfaces.Unsigned_8 with Import, Address => Registry.Argument (Arguments, 1);
   begin
      if Callback = null then
         return;
      end if;
      Callback (Self, Enable_Value /= 0);
   end Profiling_Set_Save_Native_Calls;

   procedure Profiling_Get_Accumulated_Data (Instance, Arguments, Result : System.Address) is
      package Conversions is new System.Address_To_Access_Conversions (Extended);
      Self : Extended renames Conversions.To_Pointer (Instance).all;
      Info_Array_Value : System.Address with Import, Address => Registry.Argument (Arguments, 1);
      Info_Max_Value : Interfaces.Integer_64 with Import, Address => Registry.Argument (Arguments, 2);
   begin
      if Callback = null then
         return;
      end if;
      declare
         Stored : Interfaces.Integer_64 with Import, Address => Result;
         Value  : constant Integer := Callback (Self, Info_Array_Value, Integer (Info_Max_Value));
      begin
         Stored := Interfaces.Integer_64 (Value);
      end;
   end Profiling_Get_Accumulated_Data;

   procedure Profiling_Get_Frame_Data (Instance, Arguments, Result : System.Address) is
      package Conversions is new System.Address_To_Access_Conversions (Extended);
      Self : Extended renames Conversions.To_Pointer (Instance).all;
      Info_Array_Value : System.Address with Import, Address => Registry.Argument (Arguments, 1);
      Info_Max_Value : Interfaces.Integer_64 with Import, Address => Registry.Argument (Arguments, 2);
   begin
      if Callback = null then
         return;
      end if;
      declare
         Stored : Interfaces.Integer_64 with Import, Address => Result;
         Value  : constant Integer := Callback (Self, Info_Array_Value, Integer (Info_Max_Value));
      begin
         Stored := Interfaces.Integer_64 (Value);
      end;
   end Profiling_Get_Frame_Data;

   procedure Frame (Instance, Arguments, Result : System.Address) is
      package Conversions is new System.Address_To_Access_Conversions (Extended);
      Self : Extended renames Conversions.To_Pointer (Instance).all;
   begin
      if Callback = null then
         return;
      end if;
      Callback (Self);
   end Frame;

   procedure Handles_Global_Class_Type (Instance, Arguments, Result : System.Address) is
      package Conversions is new System.Address_To_Access_Conversions (Extended);
      Self : Extended renames Conversions.To_Pointer (Instance).all;
   begin
      if Callback = null then
         return;
      end if;
      declare
         Stored : Interfaces.Unsigned_8 with Import, Address => Result;
         Value  : constant Boolean := Callback (Self, Godot.GString_At (Registry.Argument (Arguments, 1)));
      begin
         Stored := Boolean'Pos (Value);
      end;
   end Handles_Global_Class_Type;

   procedure Get_Global_Class_Name (Instance, Arguments, Result : System.Address) is
      package Conversions is new System.Address_To_Access_Conversions (Extended);
      Self : Extended renames Conversions.To_Pointer (Instance).all;
   begin
      if Callback = null then
         return;
      end if;
      Godot.Store (Result, Callback (Self, Godot.GString_At (Registry.Argument (Arguments, 1))));
   end Get_Global_Class_Name;

end Godot.Virtuals.ScriptLanguageExtension;
