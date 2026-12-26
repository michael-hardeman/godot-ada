--  GENERATED from extension_api.json by tools/generate.py. DO NOT EDIT.
--  Regenerate with: make generate

with Godot.Shader;
with Godot.VisualShader;
with Godot.VisualShaderNode;
with Godot.VisualShaderNodeCustom;
with System;

--  Calls from the engine to the Ada procedures overriding the virtual methods of VisualShaderNodeCustom.
package Godot.Virtuals.VisualShaderNodeCustom is

   pragma Warnings (Off, "unit*is not referenced");

   generic
      type Extended is new Godot.VisualShaderNodeCustom.VisualShaderNodeCustom with private;
      Callback :
        access function
          (Self : in out Extended)
          return Godot.GString;
   procedure Get_Name (Instance, Arguments, Result : System.Address);

   generic
      type Extended is new Godot.VisualShaderNodeCustom.VisualShaderNodeCustom with private;
      Callback :
        access function
          (Self : in out Extended)
          return Godot.GString;
   procedure Get_Description (Instance, Arguments, Result : System.Address);

   generic
      type Extended is new Godot.VisualShaderNodeCustom.VisualShaderNodeCustom with private;
      Callback :
        access function
          (Self : in out Extended)
          return Godot.GString;
   procedure Get_Category (Instance, Arguments, Result : System.Address);

   generic
      type Extended is new Godot.VisualShaderNodeCustom.VisualShaderNodeCustom with private;
      Callback :
        access function
          (Self : in out Extended)
          return Godot.VisualShaderNode.PortType;
   procedure Get_Return_Icon_Type (Instance, Arguments, Result : System.Address);

   generic
      type Extended is new Godot.VisualShaderNodeCustom.VisualShaderNodeCustom with private;
      Callback :
        access function
          (Self : in out Extended)
          return Integer;
   procedure Get_Input_Port_Count (Instance, Arguments, Result : System.Address);

   generic
      type Extended is new Godot.VisualShaderNodeCustom.VisualShaderNodeCustom with private;
      Callback :
        access function
          (Self : in out Extended;
           Port : Integer)
          return Godot.VisualShaderNode.PortType;
   procedure Get_Input_Port_Type (Instance, Arguments, Result : System.Address);

   generic
      type Extended is new Godot.VisualShaderNodeCustom.VisualShaderNodeCustom with private;
      Callback :
        access function
          (Self : in out Extended;
           Port : Integer)
          return Godot.GString;
   procedure Get_Input_Port_Name (Instance, Arguments, Result : System.Address);

   generic
      type Extended is new Godot.VisualShaderNodeCustom.VisualShaderNodeCustom with private;
      Callback :
        access function
          (Self : in out Extended;
           Port : Integer)
          return Godot.Variant;
   procedure Get_Input_Port_Default_Value (Instance, Arguments, Result : System.Address);

   generic
      type Extended is new Godot.VisualShaderNodeCustom.VisualShaderNodeCustom with private;
      Callback :
        access function
          (Self       : in out Extended;
           Type_Value : Godot.VisualShaderNode.PortType)
          return Integer;
   procedure Get_Default_Input_Port (Instance, Arguments, Result : System.Address);

   generic
      type Extended is new Godot.VisualShaderNodeCustom.VisualShaderNodeCustom with private;
      Callback :
        access function
          (Self : in out Extended)
          return Integer;
   procedure Get_Output_Port_Count (Instance, Arguments, Result : System.Address);

   generic
      type Extended is new Godot.VisualShaderNodeCustom.VisualShaderNodeCustom with private;
      Callback :
        access function
          (Self : in out Extended;
           Port : Integer)
          return Godot.VisualShaderNode.PortType;
   procedure Get_Output_Port_Type (Instance, Arguments, Result : System.Address);

   generic
      type Extended is new Godot.VisualShaderNodeCustom.VisualShaderNodeCustom with private;
      Callback :
        access function
          (Self : in out Extended;
           Port : Integer)
          return Godot.GString;
   procedure Get_Output_Port_Name (Instance, Arguments, Result : System.Address);

   generic
      type Extended is new Godot.VisualShaderNodeCustom.VisualShaderNodeCustom with private;
      Callback :
        access function
          (Self : in out Extended)
          return Integer;
   procedure Get_Property_Count (Instance, Arguments, Result : System.Address);

   generic
      type Extended is new Godot.VisualShaderNodeCustom.VisualShaderNodeCustom with private;
      Callback :
        access function
          (Self  : in out Extended;
           Index : Integer)
          return Godot.GString;
   procedure Get_Property_Name (Instance, Arguments, Result : System.Address);

   generic
      type Extended is new Godot.VisualShaderNodeCustom.VisualShaderNodeCustom with private;
      Callback :
        access function
          (Self  : in out Extended;
           Index : Integer)
          return Integer;
   procedure Get_Property_Default_Index (Instance, Arguments, Result : System.Address);

   generic
      type Extended is new Godot.VisualShaderNodeCustom.VisualShaderNodeCustom with private;
      Callback :
        access function
          (Self  : in out Extended;
           Index : Integer)
          return Godot.PackedStringArray;
   procedure Get_Property_Options (Instance, Arguments, Result : System.Address);

   generic
      type Extended is new Godot.VisualShaderNodeCustom.VisualShaderNodeCustom with private;
      Callback :
        access function
          (Self        : in out Extended;
           Input_Vars  : Godot.GArray;
           Output_Vars : Godot.GArray;
           Mode_Value  : Godot.Shader.Mode;
           Type_Value  : Godot.VisualShader.Type_Kind)
          return Godot.GString;
   procedure Get_Code (Instance, Arguments, Result : System.Address);

   generic
      type Extended is new Godot.VisualShaderNodeCustom.VisualShaderNodeCustom with private;
      Callback :
        access function
          (Self       : in out Extended;
           Mode_Value : Godot.Shader.Mode;
           Type_Value : Godot.VisualShader.Type_Kind)
          return Godot.GString;
   procedure Get_Func_Code (Instance, Arguments, Result : System.Address);

   generic
      type Extended is new Godot.VisualShaderNodeCustom.VisualShaderNodeCustom with private;
      Callback :
        access function
          (Self       : in out Extended;
           Mode_Value : Godot.Shader.Mode)
          return Godot.GString;
   procedure Get_Global_Code (Instance, Arguments, Result : System.Address);

   generic
      type Extended is new Godot.VisualShaderNodeCustom.VisualShaderNodeCustom with private;
      Callback :
        access function
          (Self : in out Extended)
          return Boolean;
   procedure Is_Highend (Instance, Arguments, Result : System.Address);

   generic
      type Extended is new Godot.VisualShaderNodeCustom.VisualShaderNodeCustom with private;
      Callback :
        access function
          (Self       : in out Extended;
           Mode_Value : Godot.Shader.Mode;
           Type_Value : Godot.VisualShader.Type_Kind)
          return Boolean;
   procedure Is_Available (Instance, Arguments, Result : System.Address);

end Godot.Virtuals.VisualShaderNodeCustom;
