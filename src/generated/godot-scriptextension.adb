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
      return ScriptExtension'Class (Runtime.Construct_Object ("ScriptExtension", ScriptExtension'Tag));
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
      Runtime.Register_Class ("ScriptExtension", Godot.ScriptExtension.ScriptExtension'Tag, Make'Access,
        Counted => True);
   end Register;

begin
   Register;
end Godot.ScriptExtension;
