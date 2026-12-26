--  GENERATED from extension_api.json by tools/generate.py. DO NOT EDIT.
--  Regenerate with: make generate

with Godot.Runtime;
with Godot.Shader;
with Godot.Virtuals;
with Godot.VisualShader;
with Interfaces;
with System;
with Godot.Virtuals.Resource;
with Godot.Virtuals.VisualShaderNodeCustom;

package body Godot.VisualShaderNodeCustom is

   pragma Warnings (Off, "use clause for type*");
   use type Interfaces.Integer_64;
   use type Interfaces.Unsigned_8;
   pragma Warnings (On, "use clause for type*");

   function Make (Handle : System.Address; Counted : Boolean) return Godot.Wrapper'Class is
   begin
      return Result : Godot.VisualShaderNodeCustom.VisualShaderNodeCustom do
         Godot.Wrapper (Result).Handle := Handle;
         Godot.Wrapper (Result).Counted := Counted;
      end return;
   end Make;

   function Create return VisualShaderNodeCustom'Class is
   begin
      return VisualShaderNodeCustom'Class (Runtime.Construct_Object ("VisualShaderNodeCustom",
        VisualShaderNodeCustom'Tag));
   end Create;

   Get_Option_Index_Bind : Runtime.Method_Cache;

   function Get_Option_Index
     (Self   : Godot.VisualShaderNodeCustom.VisualShaderNodeCustom;
      Option : Integer) return Integer is
      Option_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Option);
      Result : aliased Interfaces.Integer_64 := 0;
   begin
      Runtime.Call (Get_Option_Index_Bind, "VisualShaderNodeCustom", "get_option_index", 923996154,
         Runtime.Not_Null (Godot.Handle (Self)), [Option_Argument'Address], Result'Address);
      return Integer (Result);
   end Get_Option_Index;

   package body Extension is

      pragma Warnings (Off, "*is not modified, could be declared constant");
      Get_Name_Callback :
        access function
          (Self : in out Extended)
          return Godot.GString := Get_Name;
      procedure Get_Name_Thunk
        is new Godot.Virtuals.VisualShaderNodeCustom.Get_Name
          (Extended, Get_Name_Callback);
      Get_Description_Callback :
        access function
          (Self : in out Extended)
          return Godot.GString := Get_Description;
      procedure Get_Description_Thunk
        is new Godot.Virtuals.VisualShaderNodeCustom.Get_Description
          (Extended, Get_Description_Callback);
      Get_Category_Callback :
        access function
          (Self : in out Extended)
          return Godot.GString := Get_Category;
      procedure Get_Category_Thunk
        is new Godot.Virtuals.VisualShaderNodeCustom.Get_Category
          (Extended, Get_Category_Callback);
      Get_Return_Icon_Type_Callback :
        access function
          (Self : in out Extended)
          return Godot.VisualShaderNode.PortType := Get_Return_Icon_Type;
      procedure Get_Return_Icon_Type_Thunk
        is new Godot.Virtuals.VisualShaderNodeCustom.Get_Return_Icon_Type
          (Extended, Get_Return_Icon_Type_Callback);
      Get_Input_Port_Count_Callback :
        access function
          (Self : in out Extended)
          return Integer := Get_Input_Port_Count;
      procedure Get_Input_Port_Count_Thunk
        is new Godot.Virtuals.VisualShaderNodeCustom.Get_Input_Port_Count
          (Extended, Get_Input_Port_Count_Callback);
      Get_Input_Port_Type_Callback :
        access function
          (Self : in out Extended;
           Port : Integer)
          return Godot.VisualShaderNode.PortType := Get_Input_Port_Type;
      procedure Get_Input_Port_Type_Thunk
        is new Godot.Virtuals.VisualShaderNodeCustom.Get_Input_Port_Type
          (Extended, Get_Input_Port_Type_Callback);
      Get_Input_Port_Name_Callback :
        access function
          (Self : in out Extended;
           Port : Integer)
          return Godot.GString := Get_Input_Port_Name;
      procedure Get_Input_Port_Name_Thunk
        is new Godot.Virtuals.VisualShaderNodeCustom.Get_Input_Port_Name
          (Extended, Get_Input_Port_Name_Callback);
      Get_Input_Port_Default_Value_Callback :
        access function
          (Self : in out Extended;
           Port : Integer)
          return Godot.Variant := Get_Input_Port_Default_Value;
      procedure Get_Input_Port_Default_Value_Thunk
        is new Godot.Virtuals.VisualShaderNodeCustom.Get_Input_Port_Default_Value
          (Extended, Get_Input_Port_Default_Value_Callback);
      Get_Default_Input_Port_Callback :
        access function
          (Self       : in out Extended;
           Type_Value : Godot.VisualShaderNode.PortType)
          return Integer := Get_Default_Input_Port;
      procedure Get_Default_Input_Port_Thunk
        is new Godot.Virtuals.VisualShaderNodeCustom.Get_Default_Input_Port
          (Extended, Get_Default_Input_Port_Callback);
      Get_Output_Port_Count_Callback :
        access function
          (Self : in out Extended)
          return Integer := Get_Output_Port_Count;
      procedure Get_Output_Port_Count_Thunk
        is new Godot.Virtuals.VisualShaderNodeCustom.Get_Output_Port_Count
          (Extended, Get_Output_Port_Count_Callback);
      Get_Output_Port_Type_Callback :
        access function
          (Self : in out Extended;
           Port : Integer)
          return Godot.VisualShaderNode.PortType := Get_Output_Port_Type;
      procedure Get_Output_Port_Type_Thunk
        is new Godot.Virtuals.VisualShaderNodeCustom.Get_Output_Port_Type
          (Extended, Get_Output_Port_Type_Callback);
      Get_Output_Port_Name_Callback :
        access function
          (Self : in out Extended;
           Port : Integer)
          return Godot.GString := Get_Output_Port_Name;
      procedure Get_Output_Port_Name_Thunk
        is new Godot.Virtuals.VisualShaderNodeCustom.Get_Output_Port_Name
          (Extended, Get_Output_Port_Name_Callback);
      Get_Property_Count_Callback :
        access function
          (Self : in out Extended)
          return Integer := Get_Property_Count;
      procedure Get_Property_Count_Thunk
        is new Godot.Virtuals.VisualShaderNodeCustom.Get_Property_Count
          (Extended, Get_Property_Count_Callback);
      Get_Property_Name_Callback :
        access function
          (Self  : in out Extended;
           Index : Integer)
          return Godot.GString := Get_Property_Name;
      procedure Get_Property_Name_Thunk
        is new Godot.Virtuals.VisualShaderNodeCustom.Get_Property_Name
          (Extended, Get_Property_Name_Callback);
      Get_Property_Default_Index_Callback :
        access function
          (Self  : in out Extended;
           Index : Integer)
          return Integer := Get_Property_Default_Index;
      procedure Get_Property_Default_Index_Thunk
        is new Godot.Virtuals.VisualShaderNodeCustom.Get_Property_Default_Index
          (Extended, Get_Property_Default_Index_Callback);
      Get_Property_Options_Callback :
        access function
          (Self  : in out Extended;
           Index : Integer)
          return Godot.PackedStringArray := Get_Property_Options;
      procedure Get_Property_Options_Thunk
        is new Godot.Virtuals.VisualShaderNodeCustom.Get_Property_Options
          (Extended, Get_Property_Options_Callback);
      Get_Code_Callback :
        access function
          (Self        : in out Extended;
           Input_Vars  : Godot.GArray;
           Output_Vars : Godot.GArray;
           Mode_Value  : Godot.Shader.Mode;
           Type_Value  : Godot.VisualShader.Type_Kind)
          return Godot.GString := Get_Code;
      procedure Get_Code_Thunk
        is new Godot.Virtuals.VisualShaderNodeCustom.Get_Code
          (Extended, Get_Code_Callback);
      Get_Func_Code_Callback :
        access function
          (Self       : in out Extended;
           Mode_Value : Godot.Shader.Mode;
           Type_Value : Godot.VisualShader.Type_Kind)
          return Godot.GString := Get_Func_Code;
      procedure Get_Func_Code_Thunk
        is new Godot.Virtuals.VisualShaderNodeCustom.Get_Func_Code
          (Extended, Get_Func_Code_Callback);
      Get_Global_Code_Callback :
        access function
          (Self       : in out Extended;
           Mode_Value : Godot.Shader.Mode)
          return Godot.GString := Get_Global_Code;
      procedure Get_Global_Code_Thunk
        is new Godot.Virtuals.VisualShaderNodeCustom.Get_Global_Code
          (Extended, Get_Global_Code_Callback);
      Is_Highend_Callback :
        access function
          (Self : in out Extended)
          return Boolean := Is_Highend;
      procedure Is_Highend_Thunk
        is new Godot.Virtuals.VisualShaderNodeCustom.Is_Highend
          (Extended, Is_Highend_Callback);
      Is_Available_Callback :
        access function
          (Self       : in out Extended;
           Mode_Value : Godot.Shader.Mode;
           Type_Value : Godot.VisualShader.Type_Kind)
          return Boolean := Is_Available;
      procedure Is_Available_Thunk
        is new Godot.Virtuals.VisualShaderNodeCustom.Is_Available
          (Extended, Is_Available_Callback);
      Setup_Local_To_Scene_Callback :
        access procedure
          (Self : in out Extended) := Setup_Local_To_Scene;
      procedure Setup_Local_To_Scene_Thunk
        is new Godot.Virtuals.Resource.Setup_Local_To_Scene
          (Extended, Setup_Local_To_Scene_Callback);
      Get_Rid_Callback :
        access function
          (Self : in out Extended)
          return Godot.RID := Get_Rid;
      procedure Get_Rid_Thunk
        is new Godot.Virtuals.Resource.Get_Rid
          (Extended, Get_Rid_Callback);
      Reset_State_Callback :
        access procedure
          (Self : in out Extended) := Reset_State;
      procedure Reset_State_Thunk
        is new Godot.Virtuals.Resource.Reset_State
          (Extended, Reset_State_Callback);
      Set_Path_Cache_Callback :
        access procedure
          (Self : in out Extended;
           Path : Godot.GString) := Set_Path_Cache;
      procedure Set_Path_Cache_Thunk
        is new Godot.Virtuals.Resource.Set_Path_Cache
          (Extended, Set_Path_Cache_Callback);
      pragma Warnings (On, "*is not modified, could be declared constant");

      procedure Register is
      begin
         Shared.Start_Class;
         if Get_Name /= null then
            Shared.Add_Virtual ("_get_name", Get_Name_Thunk'Unrestricted_Access);
         end if;
         if Get_Description /= null then
            Shared.Add_Virtual ("_get_description", Get_Description_Thunk'Unrestricted_Access);
         end if;
         if Get_Category /= null then
            Shared.Add_Virtual ("_get_category", Get_Category_Thunk'Unrestricted_Access);
         end if;
         if Get_Return_Icon_Type /= null then
            Shared.Add_Virtual ("_get_return_icon_type", Get_Return_Icon_Type_Thunk'Unrestricted_Access);
         end if;
         if Get_Input_Port_Count /= null then
            Shared.Add_Virtual ("_get_input_port_count", Get_Input_Port_Count_Thunk'Unrestricted_Access);
         end if;
         if Get_Input_Port_Type /= null then
            Shared.Add_Virtual ("_get_input_port_type", Get_Input_Port_Type_Thunk'Unrestricted_Access);
         end if;
         if Get_Input_Port_Name /= null then
            Shared.Add_Virtual ("_get_input_port_name", Get_Input_Port_Name_Thunk'Unrestricted_Access);
         end if;
         if Get_Input_Port_Default_Value /= null then
            Shared.Add_Virtual ("_get_input_port_default_value",
              Get_Input_Port_Default_Value_Thunk'Unrestricted_Access);
         end if;
         if Get_Default_Input_Port /= null then
            Shared.Add_Virtual ("_get_default_input_port", Get_Default_Input_Port_Thunk'Unrestricted_Access);
         end if;
         if Get_Output_Port_Count /= null then
            Shared.Add_Virtual ("_get_output_port_count", Get_Output_Port_Count_Thunk'Unrestricted_Access);
         end if;
         if Get_Output_Port_Type /= null then
            Shared.Add_Virtual ("_get_output_port_type", Get_Output_Port_Type_Thunk'Unrestricted_Access);
         end if;
         if Get_Output_Port_Name /= null then
            Shared.Add_Virtual ("_get_output_port_name", Get_Output_Port_Name_Thunk'Unrestricted_Access);
         end if;
         if Get_Property_Count /= null then
            Shared.Add_Virtual ("_get_property_count", Get_Property_Count_Thunk'Unrestricted_Access);
         end if;
         if Get_Property_Name /= null then
            Shared.Add_Virtual ("_get_property_name", Get_Property_Name_Thunk'Unrestricted_Access);
         end if;
         if Get_Property_Default_Index /= null then
            Shared.Add_Virtual ("_get_property_default_index", Get_Property_Default_Index_Thunk'Unrestricted_Access);
         end if;
         if Get_Property_Options /= null then
            Shared.Add_Virtual ("_get_property_options", Get_Property_Options_Thunk'Unrestricted_Access);
         end if;
         if Get_Code /= null then
            Shared.Add_Virtual ("_get_code", Get_Code_Thunk'Unrestricted_Access);
         end if;
         if Get_Func_Code /= null then
            Shared.Add_Virtual ("_get_func_code", Get_Func_Code_Thunk'Unrestricted_Access);
         end if;
         if Get_Global_Code /= null then
            Shared.Add_Virtual ("_get_global_code", Get_Global_Code_Thunk'Unrestricted_Access);
         end if;
         if Is_Highend /= null then
            Shared.Add_Virtual ("_is_highend", Is_Highend_Thunk'Unrestricted_Access);
         end if;
         if Is_Available /= null then
            Shared.Add_Virtual ("_is_available", Is_Available_Thunk'Unrestricted_Access);
         end if;
         if Setup_Local_To_Scene /= null then
            Shared.Add_Virtual ("_setup_local_to_scene", Setup_Local_To_Scene_Thunk'Unrestricted_Access);
         end if;
         if Get_Rid /= null then
            Shared.Add_Virtual ("_get_rid", Get_Rid_Thunk'Unrestricted_Access);
         end if;
         if Reset_State /= null then
            Shared.Add_Virtual ("_reset_state", Reset_State_Thunk'Unrestricted_Access);
         end if;
         if Set_Path_Cache /= null then
            Shared.Add_Virtual ("_set_path_cache", Set_Path_Cache_Thunk'Unrestricted_Access);
         end if;
         Shared.Finish_Class;
      end Register;

   end Extension;

   procedure Register is
   begin
      Runtime.Register_Class ("VisualShaderNodeCustom", Godot.VisualShaderNodeCustom.VisualShaderNodeCustom'Tag,
        Make'Access, Counted => True);
   end Register;

begin
   Register;
end Godot.VisualShaderNodeCustom;
