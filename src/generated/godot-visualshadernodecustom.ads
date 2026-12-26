--  GENERATED from extension_api.json by tools/generate.py. DO NOT EDIT.
--  Regenerate with: make generate

with Godot.VisualShaderNode;
limited with Godot.Shader;
limited with Godot.VisualShader;

package Godot.VisualShaderNodeCustom is

   type VisualShaderNodeCustom is new Godot.VisualShaderNode.VisualShaderNode with null record;

   --  A new VisualShaderNodeCustom, like VisualShaderNodeCustom.new () in GDScript.
   function Create return VisualShaderNodeCustom'Class;

   function Get_Option_Index
     (Self   : Godot.VisualShaderNodeCustom.VisualShaderNodeCustom;
      Option : Integer) return Integer;

   --  Make Extended, an Ada type derived from VisualShaderNodeCustom, a new Godot class named Name. Give the
   --  procedures that override Godot's virtual methods (Ready => My_Ready'Access...); leave out the others.
   --  Instantiate at library level, and call Register when your library initializes at the Scene level.
   --  Runs_In_Editor: run the class's code in the editor too, as GDScript's @tool does.
   generic
      type Extended is new Godot.VisualShaderNodeCustom.VisualShaderNodeCustom with private;
      Name : Standard.String;
      Runs_In_Editor : Boolean := False;
      Get_Name :
        access function
          (Self : in out Extended)
          return Godot.GString := null;
      Get_Description :
        access function
          (Self : in out Extended)
          return Godot.GString := null;
      Get_Category :
        access function
          (Self : in out Extended)
          return Godot.GString := null;
      Get_Return_Icon_Type :
        access function
          (Self : in out Extended)
          return Godot.VisualShaderNode.PortType := null;
      Get_Input_Port_Count :
        access function
          (Self : in out Extended)
          return Integer := null;
      Get_Input_Port_Type :
        access function
          (Self : in out Extended;
           Port : Integer)
          return Godot.VisualShaderNode.PortType := null;
      Get_Input_Port_Name :
        access function
          (Self : in out Extended;
           Port : Integer)
          return Godot.GString := null;
      Get_Input_Port_Default_Value :
        access function
          (Self : in out Extended;
           Port : Integer)
          return Godot.Variant := null;
      Get_Default_Input_Port :
        access function
          (Self       : in out Extended;
           Type_Value : Godot.VisualShaderNode.PortType)
          return Integer := null;
      Get_Output_Port_Count :
        access function
          (Self : in out Extended)
          return Integer := null;
      Get_Output_Port_Type :
        access function
          (Self : in out Extended;
           Port : Integer)
          return Godot.VisualShaderNode.PortType := null;
      Get_Output_Port_Name :
        access function
          (Self : in out Extended;
           Port : Integer)
          return Godot.GString := null;
      Get_Property_Count :
        access function
          (Self : in out Extended)
          return Integer := null;
      Get_Property_Name :
        access function
          (Self  : in out Extended;
           Index : Integer)
          return Godot.GString := null;
      Get_Property_Default_Index :
        access function
          (Self  : in out Extended;
           Index : Integer)
          return Integer := null;
      Get_Property_Options :
        access function
          (Self  : in out Extended;
           Index : Integer)
          return Godot.PackedStringArray := null;
      Get_Code :
        access function
          (Self        : in out Extended;
           Input_Vars  : Godot.GArray;
           Output_Vars : Godot.GArray;
           Mode_Value  : Godot.Shader.Mode;
           Type_Value  : Godot.VisualShader.Type_Kind)
          return Godot.GString := null;
      Get_Func_Code :
        access function
          (Self       : in out Extended;
           Mode_Value : Godot.Shader.Mode;
           Type_Value : Godot.VisualShader.Type_Kind)
          return Godot.GString := null;
      Get_Global_Code :
        access function
          (Self       : in out Extended;
           Mode_Value : Godot.Shader.Mode)
          return Godot.GString := null;
      Is_Highend :
        access function
          (Self : in out Extended)
          return Boolean := null;
      Is_Available :
        access function
          (Self       : in out Extended;
           Mode_Value : Godot.Shader.Mode;
           Type_Value : Godot.VisualShader.Type_Kind)
          return Boolean := null;
      Setup_Local_To_Scene :
        access procedure
          (Self : in out Extended) := null;
      Get_Rid :
        access function
          (Self : in out Extended)
          return Godot.RID := null;
      Reset_State :
        access procedure
          (Self : in out Extended) := null;
      Set_Path_Cache :
        access procedure
          (Self : in out Extended;
           Path : Godot.GString) := null;
   package Extension is

      procedure Register;

      --  The Ada object of Item, or null if Item is not an instance of this class.
      function Get (Item : Godot.Wrapper'Class) return access Extended;

   end Extension;

private

   --  Tell the runtime about this class, as the package elaborates.
   procedure Register;

end Godot.VisualShaderNodeCustom;
