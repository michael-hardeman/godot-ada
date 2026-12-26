--  GENERATED from extension_api.json by tools/generate.py. DO NOT EDIT.
--  Regenerate with: make generate

with Godot.Global_Scope;
with Godot.Object;
with Godot.Script;
with Godot.ScriptExtension;
with Godot.ScriptLanguage;
with System;

--  Calls from the engine to the Ada procedures overriding the virtual methods of ScriptExtension.
package Godot.Virtuals.ScriptExtension is

   pragma Warnings (Off, "unit*is not referenced");

   generic
      type Extended is new Godot.ScriptExtension.ScriptExtension with private;
      Callback :
        access function
          (Self : in out Extended)
          return Boolean;
   procedure Editor_Can_Reload_From_File (Instance, Arguments, Result : System.Address);

   generic
      type Extended is new Godot.ScriptExtension.ScriptExtension with private;
      Callback :
        access procedure
          (Self        : in out Extended;
           Placeholder : System.Address);
   procedure Placeholder_Erased (Instance, Arguments, Result : System.Address);

   generic
      type Extended is new Godot.ScriptExtension.ScriptExtension with private;
      Callback :
        access function
          (Self : in out Extended)
          return Boolean;
   procedure Can_Instantiate (Instance, Arguments, Result : System.Address);

   generic
      type Extended is new Godot.ScriptExtension.ScriptExtension with private;
      Callback :
        access function
          (Self : in out Extended)
          return Godot.Script.Script'Class;
   procedure Get_Base_Script (Instance, Arguments, Result : System.Address);

   generic
      type Extended is new Godot.ScriptExtension.ScriptExtension with private;
      Callback :
        access function
          (Self : in out Extended)
          return Godot.StringName;
   procedure Get_Global_Name (Instance, Arguments, Result : System.Address);

   generic
      type Extended is new Godot.ScriptExtension.ScriptExtension with private;
      Callback :
        access function
          (Self         : in out Extended;
           Script_Value : Godot.Script.Script'Class)
          return Boolean;
   procedure Inherits_Script (Instance, Arguments, Result : System.Address);

   generic
      type Extended is new Godot.ScriptExtension.ScriptExtension with private;
      Callback :
        access function
          (Self : in out Extended)
          return Godot.StringName;
   procedure Get_Instance_Base_Type (Instance, Arguments, Result : System.Address);

   generic
      type Extended is new Godot.ScriptExtension.ScriptExtension with private;
      Callback :
        access function
          (Self       : in out Extended;
           For_Object : Godot.Object.Object'Class)
          return System.Address;
   procedure Instance_Create (Instance, Arguments, Result : System.Address);

   generic
      type Extended is new Godot.ScriptExtension.ScriptExtension with private;
      Callback :
        access function
          (Self       : in out Extended;
           For_Object : Godot.Object.Object'Class)
          return System.Address;
   procedure Placeholder_Instance_Create (Instance, Arguments, Result : System.Address);

   generic
      type Extended is new Godot.ScriptExtension.ScriptExtension with private;
      Callback :
        access function
          (Self : in out Extended)
          return Boolean;
   procedure Has_Source_Code (Instance, Arguments, Result : System.Address);

   generic
      type Extended is new Godot.ScriptExtension.ScriptExtension with private;
      Callback :
        access function
          (Self : in out Extended)
          return Godot.GString;
   procedure Get_Source_Code (Instance, Arguments, Result : System.Address);

   generic
      type Extended is new Godot.ScriptExtension.ScriptExtension with private;
      Callback :
        access procedure
          (Self : in out Extended;
           Code : Godot.GString);
   procedure Set_Source_Code (Instance, Arguments, Result : System.Address);

   generic
      type Extended is new Godot.ScriptExtension.ScriptExtension with private;
      Callback :
        access function
          (Self       : in out Extended;
           Keep_State : Boolean)
          return Godot.Global_Scope.Error;
   procedure Reload (Instance, Arguments, Result : System.Address);

   generic
      type Extended is new Godot.ScriptExtension.ScriptExtension with private;
      Callback :
        access function
          (Self : in out Extended)
          return Godot.StringName;
   procedure Get_Doc_Class_Name (Instance, Arguments, Result : System.Address);

   generic
      type Extended is new Godot.ScriptExtension.ScriptExtension with private;
      Callback :
        access function
          (Self : in out Extended)
          return Godot.GArray;
   procedure Get_Documentation (Instance, Arguments, Result : System.Address);

   generic
      type Extended is new Godot.ScriptExtension.ScriptExtension with private;
      Callback :
        access function
          (Self : in out Extended)
          return Godot.GString;
   procedure Get_Class_Icon_Path (Instance, Arguments, Result : System.Address);

   generic
      type Extended is new Godot.ScriptExtension.ScriptExtension with private;
      Callback :
        access function
          (Self   : in out Extended;
           Method : Godot.StringName)
          return Boolean;
   procedure Has_Method (Instance, Arguments, Result : System.Address);

   generic
      type Extended is new Godot.ScriptExtension.ScriptExtension with private;
      Callback :
        access function
          (Self   : in out Extended;
           Method : Godot.StringName)
          return Boolean;
   procedure Has_Static_Method (Instance, Arguments, Result : System.Address);

   generic
      type Extended is new Godot.ScriptExtension.ScriptExtension with private;
      Callback :
        access function
          (Self   : in out Extended;
           Method : Godot.StringName)
          return Godot.Variant;
   procedure Get_Script_Method_Argument_Count (Instance, Arguments, Result : System.Address);

   generic
      type Extended is new Godot.ScriptExtension.ScriptExtension with private;
      Callback :
        access function
          (Self   : in out Extended;
           Method : Godot.StringName)
          return Godot.Dictionary;
   procedure Get_Method_Info (Instance, Arguments, Result : System.Address);

   generic
      type Extended is new Godot.ScriptExtension.ScriptExtension with private;
      Callback :
        access function
          (Self : in out Extended)
          return Boolean;
   procedure Is_Tool (Instance, Arguments, Result : System.Address);

   generic
      type Extended is new Godot.ScriptExtension.ScriptExtension with private;
      Callback :
        access function
          (Self : in out Extended)
          return Boolean;
   procedure Is_Valid (Instance, Arguments, Result : System.Address);

   generic
      type Extended is new Godot.ScriptExtension.ScriptExtension with private;
      Callback :
        access function
          (Self : in out Extended)
          return Boolean;
   procedure Is_Abstract (Instance, Arguments, Result : System.Address);

   generic
      type Extended is new Godot.ScriptExtension.ScriptExtension with private;
      Callback :
        access function
          (Self : in out Extended)
          return Godot.ScriptLanguage.ScriptLanguage'Class;
   procedure Get_Language (Instance, Arguments, Result : System.Address);

   generic
      type Extended is new Godot.ScriptExtension.ScriptExtension with private;
      Callback :
        access function
          (Self   : in out Extended;
           Signal : Godot.StringName)
          return Boolean;
   procedure Has_Script_Signal (Instance, Arguments, Result : System.Address);

   generic
      type Extended is new Godot.ScriptExtension.ScriptExtension with private;
      Callback :
        access function
          (Self : in out Extended)
          return Godot.GArray;
   procedure Get_Script_Signal_List (Instance, Arguments, Result : System.Address);

   generic
      type Extended is new Godot.ScriptExtension.ScriptExtension with private;
      Callback :
        access function
          (Self     : in out Extended;
           Property : Godot.StringName)
          return Boolean;
   procedure Has_Property_Default_Value (Instance, Arguments, Result : System.Address);

   generic
      type Extended is new Godot.ScriptExtension.ScriptExtension with private;
      Callback :
        access function
          (Self     : in out Extended;
           Property : Godot.StringName)
          return Godot.Variant;
   procedure Get_Property_Default_Value (Instance, Arguments, Result : System.Address);

   generic
      type Extended is new Godot.ScriptExtension.ScriptExtension with private;
      Callback :
        access procedure
          (Self : in out Extended);
   procedure Update_Exports (Instance, Arguments, Result : System.Address);

   generic
      type Extended is new Godot.ScriptExtension.ScriptExtension with private;
      Callback :
        access function
          (Self : in out Extended)
          return Godot.GArray;
   procedure Get_Script_Method_List (Instance, Arguments, Result : System.Address);

   generic
      type Extended is new Godot.ScriptExtension.ScriptExtension with private;
      Callback :
        access function
          (Self : in out Extended)
          return Godot.GArray;
   procedure Get_Script_Property_List (Instance, Arguments, Result : System.Address);

   generic
      type Extended is new Godot.ScriptExtension.ScriptExtension with private;
      Callback :
        access function
          (Self   : in out Extended;
           Member : Godot.StringName)
          return Integer;
   procedure Get_Member_Line (Instance, Arguments, Result : System.Address);

   generic
      type Extended is new Godot.ScriptExtension.ScriptExtension with private;
      Callback :
        access function
          (Self : in out Extended)
          return Godot.Dictionary;
   procedure Get_Constants (Instance, Arguments, Result : System.Address);

   generic
      type Extended is new Godot.ScriptExtension.ScriptExtension with private;
      Callback :
        access function
          (Self : in out Extended)
          return Godot.GArray;
   procedure Get_Members (Instance, Arguments, Result : System.Address);

   generic
      type Extended is new Godot.ScriptExtension.ScriptExtension with private;
      Callback :
        access function
          (Self : in out Extended)
          return Boolean;
   procedure Is_Placeholder_Fallback_Enabled (Instance, Arguments, Result : System.Address);

   generic
      type Extended is new Godot.ScriptExtension.ScriptExtension with private;
      Callback :
        access function
          (Self : in out Extended)
          return Godot.Variant;
   procedure Get_Rpc_Config (Instance, Arguments, Result : System.Address);

   generic
      type Extended is new Godot.ScriptExtension.ScriptExtension with private;
      Callback :
        access function
          (Self         : in out Extended;
           Object_Value : Godot.Object.Object'Class)
          return Boolean;
   procedure Instance_Has (Instance, Arguments, Result : System.Address);

end Godot.Virtuals.ScriptExtension;
