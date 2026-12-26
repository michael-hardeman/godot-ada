--  GENERATED from extension_api.json by tools/generate.py. DO NOT EDIT.
--  Regenerate with: make generate

with Godot.Runtime;
with Godot.ScriptLanguage;
with Godot.Virtuals;
with Interfaces;
with Ada.Unchecked_Deallocation;
with System.Address_To_Access_Conversions;
with Godot.Registry;
with Godot.Virtuals.Resource;
with Godot.Virtuals.ScriptExtension;

package body Godot.ScriptExtension is

   pragma Warnings (Off, "use clause for type*");
   use type Interfaces.Integer_64;
   use type Interfaces.Unsigned_8;
   pragma Warnings (On, "use clause for type*");

   function Make (Handle : System.Address; Counted : Boolean) return Godot.Wrapper'Class is
   begin
      return Result : Godot.ScriptExtension.ScriptExtension do
         Godot.Wrapper (Result).Handle := Handle;
         Godot.Wrapper (Result).Counted := Counted;
      end return;
   end Make;

   function Create return ScriptExtension'Class is
   begin
      return ScriptExtension'Class (Runtime.Construct_Object ("ScriptExtension", ScriptExtension'Tag, Counted => True));
   end Create;

   package body Extension is

      package Conversions is new System.Address_To_Access_Conversions (Extended);
      procedure Deallocate is new Ada.Unchecked_Deallocation (Extended, Conversions.Object_Pointer);

      Class : Registry.Class_Access;

      function New_Instance (Object : System.Address) return System.Address is
         Instance : constant Conversions.Object_Pointer := new Extended;
      begin
         Godot.Wrapper (Instance.all).Handle := Object;
         return Conversions.To_Address (Instance);
      end New_Instance;

      procedure Free_Instance (Instance : System.Address) is
         Pointer : Conversions.Object_Pointer := Conversions.To_Pointer (Instance);
      begin
         Godot.Wrapper (Pointer.all).Handle := System.Null_Address;
         Deallocate (Pointer);
      end Free_Instance;

      pragma Warnings (Off, "*is not modified, could be declared constant");
      Editor_Can_Reload_From_File_Callback :
        access function
          (Self : in out Extended)
          return Boolean := Editor_Can_Reload_From_File;
      procedure Editor_Can_Reload_From_File_Thunk
        is new Godot.Virtuals.ScriptExtension.Editor_Can_Reload_From_File
          (Extended, Editor_Can_Reload_From_File_Callback);
      Placeholder_Erased_Callback :
        access procedure
          (Self        : in out Extended;
           Placeholder : System.Address) := Placeholder_Erased;
      procedure Placeholder_Erased_Thunk
        is new Godot.Virtuals.ScriptExtension.Placeholder_Erased
          (Extended, Placeholder_Erased_Callback);
      Can_Instantiate_Callback :
        access function
          (Self : in out Extended)
          return Boolean := Can_Instantiate;
      procedure Can_Instantiate_Thunk
        is new Godot.Virtuals.ScriptExtension.Can_Instantiate
          (Extended, Can_Instantiate_Callback);
      Get_Base_Script_Callback :
        access function
          (Self : in out Extended)
          return Godot.Script.Script'Class := Get_Base_Script;
      procedure Get_Base_Script_Thunk
        is new Godot.Virtuals.ScriptExtension.Get_Base_Script
          (Extended, Get_Base_Script_Callback);
      Get_Global_Name_Callback :
        access function
          (Self : in out Extended)
          return Godot.StringName := Get_Global_Name;
      procedure Get_Global_Name_Thunk
        is new Godot.Virtuals.ScriptExtension.Get_Global_Name
          (Extended, Get_Global_Name_Callback);
      Inherits_Script_Callback :
        access function
          (Self         : in out Extended;
           Script_Value : Godot.Script.Script'Class)
          return Boolean := Inherits_Script;
      procedure Inherits_Script_Thunk
        is new Godot.Virtuals.ScriptExtension.Inherits_Script
          (Extended, Inherits_Script_Callback);
      Get_Instance_Base_Type_Callback :
        access function
          (Self : in out Extended)
          return Godot.StringName := Get_Instance_Base_Type;
      procedure Get_Instance_Base_Type_Thunk
        is new Godot.Virtuals.ScriptExtension.Get_Instance_Base_Type
          (Extended, Get_Instance_Base_Type_Callback);
      Instance_Create_Callback :
        access function
          (Self       : in out Extended;
           For_Object : Godot.Object.Object'Class)
          return System.Address := Instance_Create;
      procedure Instance_Create_Thunk
        is new Godot.Virtuals.ScriptExtension.Instance_Create
          (Extended, Instance_Create_Callback);
      Placeholder_Instance_Create_Callback :
        access function
          (Self       : in out Extended;
           For_Object : Godot.Object.Object'Class)
          return System.Address := Placeholder_Instance_Create;
      procedure Placeholder_Instance_Create_Thunk
        is new Godot.Virtuals.ScriptExtension.Placeholder_Instance_Create
          (Extended, Placeholder_Instance_Create_Callback);
      Has_Source_Code_Callback :
        access function
          (Self : in out Extended)
          return Boolean := Has_Source_Code;
      procedure Has_Source_Code_Thunk
        is new Godot.Virtuals.ScriptExtension.Has_Source_Code
          (Extended, Has_Source_Code_Callback);
      Get_Source_Code_Callback :
        access function
          (Self : in out Extended)
          return Godot.GString := Get_Source_Code;
      procedure Get_Source_Code_Thunk
        is new Godot.Virtuals.ScriptExtension.Get_Source_Code
          (Extended, Get_Source_Code_Callback);
      Set_Source_Code_Callback :
        access procedure
          (Self : in out Extended;
           Code : Godot.GString) := Set_Source_Code;
      procedure Set_Source_Code_Thunk
        is new Godot.Virtuals.ScriptExtension.Set_Source_Code
          (Extended, Set_Source_Code_Callback);
      Reload_Callback :
        access function
          (Self       : in out Extended;
           Keep_State : Boolean)
          return Godot.Global_Scope.Error := Reload;
      procedure Reload_Thunk
        is new Godot.Virtuals.ScriptExtension.Reload
          (Extended, Reload_Callback);
      Get_Doc_Class_Name_Callback :
        access function
          (Self : in out Extended)
          return Godot.StringName := Get_Doc_Class_Name;
      procedure Get_Doc_Class_Name_Thunk
        is new Godot.Virtuals.ScriptExtension.Get_Doc_Class_Name
          (Extended, Get_Doc_Class_Name_Callback);
      Get_Documentation_Callback :
        access function
          (Self : in out Extended)
          return Godot.GArray := Get_Documentation;
      procedure Get_Documentation_Thunk
        is new Godot.Virtuals.ScriptExtension.Get_Documentation
          (Extended, Get_Documentation_Callback);
      Get_Class_Icon_Path_Callback :
        access function
          (Self : in out Extended)
          return Godot.GString := Get_Class_Icon_Path;
      procedure Get_Class_Icon_Path_Thunk
        is new Godot.Virtuals.ScriptExtension.Get_Class_Icon_Path
          (Extended, Get_Class_Icon_Path_Callback);
      Has_Method_Callback :
        access function
          (Self   : in out Extended;
           Method : Godot.StringName)
          return Boolean := Has_Method;
      procedure Has_Method_Thunk
        is new Godot.Virtuals.ScriptExtension.Has_Method
          (Extended, Has_Method_Callback);
      Has_Static_Method_Callback :
        access function
          (Self   : in out Extended;
           Method : Godot.StringName)
          return Boolean := Has_Static_Method;
      procedure Has_Static_Method_Thunk
        is new Godot.Virtuals.ScriptExtension.Has_Static_Method
          (Extended, Has_Static_Method_Callback);
      Get_Script_Method_Argument_Count_Callback :
        access function
          (Self   : in out Extended;
           Method : Godot.StringName)
          return Godot.Variant := Get_Script_Method_Argument_Count;
      procedure Get_Script_Method_Argument_Count_Thunk
        is new Godot.Virtuals.ScriptExtension.Get_Script_Method_Argument_Count
          (Extended, Get_Script_Method_Argument_Count_Callback);
      Get_Method_Info_Callback :
        access function
          (Self   : in out Extended;
           Method : Godot.StringName)
          return Godot.Dictionary := Get_Method_Info;
      procedure Get_Method_Info_Thunk
        is new Godot.Virtuals.ScriptExtension.Get_Method_Info
          (Extended, Get_Method_Info_Callback);
      Is_Tool_Callback :
        access function
          (Self : in out Extended)
          return Boolean := Is_Tool;
      procedure Is_Tool_Thunk
        is new Godot.Virtuals.ScriptExtension.Is_Tool
          (Extended, Is_Tool_Callback);
      Is_Valid_Callback :
        access function
          (Self : in out Extended)
          return Boolean := Is_Valid;
      procedure Is_Valid_Thunk
        is new Godot.Virtuals.ScriptExtension.Is_Valid
          (Extended, Is_Valid_Callback);
      Is_Abstract_Callback :
        access function
          (Self : in out Extended)
          return Boolean := Is_Abstract;
      procedure Is_Abstract_Thunk
        is new Godot.Virtuals.ScriptExtension.Is_Abstract
          (Extended, Is_Abstract_Callback);
      Get_Language_Callback :
        access function
          (Self : in out Extended)
          return Godot.ScriptLanguage.ScriptLanguage'Class := Get_Language;
      procedure Get_Language_Thunk
        is new Godot.Virtuals.ScriptExtension.Get_Language
          (Extended, Get_Language_Callback);
      Has_Script_Signal_Callback :
        access function
          (Self   : in out Extended;
           Signal : Godot.StringName)
          return Boolean := Has_Script_Signal;
      procedure Has_Script_Signal_Thunk
        is new Godot.Virtuals.ScriptExtension.Has_Script_Signal
          (Extended, Has_Script_Signal_Callback);
      Get_Script_Signal_List_Callback :
        access function
          (Self : in out Extended)
          return Godot.GArray := Get_Script_Signal_List;
      procedure Get_Script_Signal_List_Thunk
        is new Godot.Virtuals.ScriptExtension.Get_Script_Signal_List
          (Extended, Get_Script_Signal_List_Callback);
      Has_Property_Default_Value_Callback :
        access function
          (Self     : in out Extended;
           Property : Godot.StringName)
          return Boolean := Has_Property_Default_Value;
      procedure Has_Property_Default_Value_Thunk
        is new Godot.Virtuals.ScriptExtension.Has_Property_Default_Value
          (Extended, Has_Property_Default_Value_Callback);
      Get_Property_Default_Value_Callback :
        access function
          (Self     : in out Extended;
           Property : Godot.StringName)
          return Godot.Variant := Get_Property_Default_Value;
      procedure Get_Property_Default_Value_Thunk
        is new Godot.Virtuals.ScriptExtension.Get_Property_Default_Value
          (Extended, Get_Property_Default_Value_Callback);
      Update_Exports_Callback :
        access procedure
          (Self : in out Extended) := Update_Exports;
      procedure Update_Exports_Thunk
        is new Godot.Virtuals.ScriptExtension.Update_Exports
          (Extended, Update_Exports_Callback);
      Get_Script_Method_List_Callback :
        access function
          (Self : in out Extended)
          return Godot.GArray := Get_Script_Method_List;
      procedure Get_Script_Method_List_Thunk
        is new Godot.Virtuals.ScriptExtension.Get_Script_Method_List
          (Extended, Get_Script_Method_List_Callback);
      Get_Script_Property_List_Callback :
        access function
          (Self : in out Extended)
          return Godot.GArray := Get_Script_Property_List;
      procedure Get_Script_Property_List_Thunk
        is new Godot.Virtuals.ScriptExtension.Get_Script_Property_List
          (Extended, Get_Script_Property_List_Callback);
      Get_Member_Line_Callback :
        access function
          (Self   : in out Extended;
           Member : Godot.StringName)
          return Integer := Get_Member_Line;
      procedure Get_Member_Line_Thunk
        is new Godot.Virtuals.ScriptExtension.Get_Member_Line
          (Extended, Get_Member_Line_Callback);
      Get_Constants_Callback :
        access function
          (Self : in out Extended)
          return Godot.Dictionary := Get_Constants;
      procedure Get_Constants_Thunk
        is new Godot.Virtuals.ScriptExtension.Get_Constants
          (Extended, Get_Constants_Callback);
      Get_Members_Callback :
        access function
          (Self : in out Extended)
          return Godot.GArray := Get_Members;
      procedure Get_Members_Thunk
        is new Godot.Virtuals.ScriptExtension.Get_Members
          (Extended, Get_Members_Callback);
      Is_Placeholder_Fallback_Enabled_Callback :
        access function
          (Self : in out Extended)
          return Boolean := Is_Placeholder_Fallback_Enabled;
      procedure Is_Placeholder_Fallback_Enabled_Thunk
        is new Godot.Virtuals.ScriptExtension.Is_Placeholder_Fallback_Enabled
          (Extended, Is_Placeholder_Fallback_Enabled_Callback);
      Get_Rpc_Config_Callback :
        access function
          (Self : in out Extended)
          return Godot.Variant := Get_Rpc_Config;
      procedure Get_Rpc_Config_Thunk
        is new Godot.Virtuals.ScriptExtension.Get_Rpc_Config
          (Extended, Get_Rpc_Config_Callback);
      Instance_Has_Callback :
        access function
          (Self         : in out Extended;
           Object_Value : Godot.Object.Object'Class)
          return Boolean := Instance_Has;
      procedure Instance_Has_Thunk
        is new Godot.Virtuals.ScriptExtension.Instance_Has
          (Extended, Instance_Has_Callback);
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
         Class := Registry.New_Class (Name, "ScriptExtension", New_Instance'Unrestricted_Access,
           Free_Instance'Unrestricted_Access, Runs_In_Editor);
         if Editor_Can_Reload_From_File /= null then
            Registry.Add_Virtual (Class, "_editor_can_reload_from_file",
              Editor_Can_Reload_From_File_Thunk'Unrestricted_Access);
         end if;
         if Placeholder_Erased /= null then
            Registry.Add_Virtual (Class, "_placeholder_erased", Placeholder_Erased_Thunk'Unrestricted_Access);
         end if;
         if Can_Instantiate /= null then
            Registry.Add_Virtual (Class, "_can_instantiate", Can_Instantiate_Thunk'Unrestricted_Access);
         end if;
         if Get_Base_Script /= null then
            Registry.Add_Virtual (Class, "_get_base_script", Get_Base_Script_Thunk'Unrestricted_Access);
         end if;
         if Get_Global_Name /= null then
            Registry.Add_Virtual (Class, "_get_global_name", Get_Global_Name_Thunk'Unrestricted_Access);
         end if;
         if Inherits_Script /= null then
            Registry.Add_Virtual (Class, "_inherits_script", Inherits_Script_Thunk'Unrestricted_Access);
         end if;
         if Get_Instance_Base_Type /= null then
            Registry.Add_Virtual (Class, "_get_instance_base_type", Get_Instance_Base_Type_Thunk'Unrestricted_Access);
         end if;
         if Instance_Create /= null then
            Registry.Add_Virtual (Class, "_instance_create", Instance_Create_Thunk'Unrestricted_Access);
         end if;
         if Placeholder_Instance_Create /= null then
            Registry.Add_Virtual (Class, "_placeholder_instance_create",
              Placeholder_Instance_Create_Thunk'Unrestricted_Access);
         end if;
         if Has_Source_Code /= null then
            Registry.Add_Virtual (Class, "_has_source_code", Has_Source_Code_Thunk'Unrestricted_Access);
         end if;
         if Get_Source_Code /= null then
            Registry.Add_Virtual (Class, "_get_source_code", Get_Source_Code_Thunk'Unrestricted_Access);
         end if;
         if Set_Source_Code /= null then
            Registry.Add_Virtual (Class, "_set_source_code", Set_Source_Code_Thunk'Unrestricted_Access);
         end if;
         if Reload /= null then
            Registry.Add_Virtual (Class, "_reload", Reload_Thunk'Unrestricted_Access);
         end if;
         if Get_Doc_Class_Name /= null then
            Registry.Add_Virtual (Class, "_get_doc_class_name", Get_Doc_Class_Name_Thunk'Unrestricted_Access);
         end if;
         if Get_Documentation /= null then
            Registry.Add_Virtual (Class, "_get_documentation", Get_Documentation_Thunk'Unrestricted_Access);
         end if;
         if Get_Class_Icon_Path /= null then
            Registry.Add_Virtual (Class, "_get_class_icon_path", Get_Class_Icon_Path_Thunk'Unrestricted_Access);
         end if;
         if Has_Method /= null then
            Registry.Add_Virtual (Class, "_has_method", Has_Method_Thunk'Unrestricted_Access);
         end if;
         if Has_Static_Method /= null then
            Registry.Add_Virtual (Class, "_has_static_method", Has_Static_Method_Thunk'Unrestricted_Access);
         end if;
         if Get_Script_Method_Argument_Count /= null then
            Registry.Add_Virtual (Class, "_get_script_method_argument_count",
              Get_Script_Method_Argument_Count_Thunk'Unrestricted_Access);
         end if;
         if Get_Method_Info /= null then
            Registry.Add_Virtual (Class, "_get_method_info", Get_Method_Info_Thunk'Unrestricted_Access);
         end if;
         if Is_Tool /= null then
            Registry.Add_Virtual (Class, "_is_tool", Is_Tool_Thunk'Unrestricted_Access);
         end if;
         if Is_Valid /= null then
            Registry.Add_Virtual (Class, "_is_valid", Is_Valid_Thunk'Unrestricted_Access);
         end if;
         if Is_Abstract /= null then
            Registry.Add_Virtual (Class, "_is_abstract", Is_Abstract_Thunk'Unrestricted_Access);
         end if;
         if Get_Language /= null then
            Registry.Add_Virtual (Class, "_get_language", Get_Language_Thunk'Unrestricted_Access);
         end if;
         if Has_Script_Signal /= null then
            Registry.Add_Virtual (Class, "_has_script_signal", Has_Script_Signal_Thunk'Unrestricted_Access);
         end if;
         if Get_Script_Signal_List /= null then
            Registry.Add_Virtual (Class, "_get_script_signal_list", Get_Script_Signal_List_Thunk'Unrestricted_Access);
         end if;
         if Has_Property_Default_Value /= null then
            Registry.Add_Virtual (Class, "_has_property_default_value",
              Has_Property_Default_Value_Thunk'Unrestricted_Access);
         end if;
         if Get_Property_Default_Value /= null then
            Registry.Add_Virtual (Class, "_get_property_default_value",
              Get_Property_Default_Value_Thunk'Unrestricted_Access);
         end if;
         if Update_Exports /= null then
            Registry.Add_Virtual (Class, "_update_exports", Update_Exports_Thunk'Unrestricted_Access);
         end if;
         if Get_Script_Method_List /= null then
            Registry.Add_Virtual (Class, "_get_script_method_list", Get_Script_Method_List_Thunk'Unrestricted_Access);
         end if;
         if Get_Script_Property_List /= null then
            Registry.Add_Virtual (Class, "_get_script_property_list",
              Get_Script_Property_List_Thunk'Unrestricted_Access);
         end if;
         if Get_Member_Line /= null then
            Registry.Add_Virtual (Class, "_get_member_line", Get_Member_Line_Thunk'Unrestricted_Access);
         end if;
         if Get_Constants /= null then
            Registry.Add_Virtual (Class, "_get_constants", Get_Constants_Thunk'Unrestricted_Access);
         end if;
         if Get_Members /= null then
            Registry.Add_Virtual (Class, "_get_members", Get_Members_Thunk'Unrestricted_Access);
         end if;
         if Is_Placeholder_Fallback_Enabled /= null then
            Registry.Add_Virtual (Class, "_is_placeholder_fallback_enabled",
              Is_Placeholder_Fallback_Enabled_Thunk'Unrestricted_Access);
         end if;
         if Get_Rpc_Config /= null then
            Registry.Add_Virtual (Class, "_get_rpc_config", Get_Rpc_Config_Thunk'Unrestricted_Access);
         end if;
         if Instance_Has /= null then
            Registry.Add_Virtual (Class, "_instance_has", Instance_Has_Thunk'Unrestricted_Access);
         end if;
         if Setup_Local_To_Scene /= null then
            Registry.Add_Virtual (Class, "_setup_local_to_scene", Setup_Local_To_Scene_Thunk'Unrestricted_Access);
         end if;
         if Get_Rid /= null then
            Registry.Add_Virtual (Class, "_get_rid", Get_Rid_Thunk'Unrestricted_Access);
         end if;
         if Reset_State /= null then
            Registry.Add_Virtual (Class, "_reset_state", Reset_State_Thunk'Unrestricted_Access);
         end if;
         if Set_Path_Cache /= null then
            Registry.Add_Virtual (Class, "_set_path_cache", Set_Path_Cache_Thunk'Unrestricted_Access);
         end if;
         Registry.Register (Class);
      end Register;

      function Get (Item : Godot.Wrapper'Class) return access Extended is
        (Conversions.To_Pointer (Registry.Instance_Of (Godot.Handle (Item), Class)));

   end Extension;

   procedure Register is
   begin
      Runtime.Register_Class ("ScriptExtension", Godot.ScriptExtension.ScriptExtension'Tag, Make'Access);
   end Register;

begin
   Register;
end Godot.ScriptExtension;
