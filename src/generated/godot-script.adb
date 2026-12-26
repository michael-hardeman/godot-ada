--  GENERATED from extension_api.json by tools/generate.py. DO NOT EDIT.
--  Regenerate with: make generate

with Godot.Runtime;
with Godot.Virtuals;
with Interfaces;
with System;
with Ada.Unchecked_Deallocation;
with System.Address_To_Access_Conversions;
with Godot.Registry;
with Godot.Virtuals.Resource;

package body Godot.Script is

   pragma Warnings (Off, "use clause for type*");
   use type Interfaces.Integer_64;
   use type Interfaces.Unsigned_8;
   pragma Warnings (On, "use clause for type*");

   function Make (Handle : System.Address; Counted : Boolean) return Godot.Wrapper'Class is
   begin
      return Result : Godot.Script.Script do
         Godot.Wrapper (Result).Handle := Handle;
         Godot.Wrapper (Result).Counted := Counted;
      end return;
   end Make;

   Can_Instantiate_Bind : Runtime.Method_Cache;

   function Can_Instantiate (Self : Godot.Script.Script) return Boolean is
      Result : aliased Interfaces.Unsigned_8 := 0;
   begin
      Runtime.Call (Can_Instantiate_Bind, "Script", "can_instantiate", 36873697, Godot.Handle (Self),
         Runtime.NO_ARGUMENTS, Result'Address);
      return Result /= 0;
   end Can_Instantiate;

   Has_Source_Code_Bind : Runtime.Method_Cache;

   function Has_Source_Code (Self : Godot.Script.Script) return Boolean is
      Result : aliased Interfaces.Unsigned_8 := 0;
   begin
      Runtime.Call (Has_Source_Code_Bind, "Script", "has_source_code", 36873697, Godot.Handle (Self),
         Runtime.NO_ARGUMENTS, Result'Address);
      return Result /= 0;
   end Has_Source_Code;

   Get_Source_Code_Bind : Runtime.Method_Cache;

   function Get_Source_Code (Self : Godot.Script.Script) return Godot.GString is
      Result : aliased Godot.GString;
   begin
      Runtime.Call (Get_Source_Code_Bind, "Script", "get_source_code", 201670096, Godot.Handle (Self),
         Runtime.NO_ARGUMENTS, Result.Value.Native'Address);
      return Result;
   end Get_Source_Code;

   Set_Source_Code_Bind : Runtime.Method_Cache;

   procedure Set_Source_Code (Self : Godot.Script.Script; Source : Godot.GString) is
   begin
      Runtime.Call (Set_Source_Code_Bind, "Script", "set_source_code", 83702148, Godot.Handle (Self),
         [Source.Value.Native'Address], System.Null_Address);
   end Set_Source_Code;

   Reload_Bind : Runtime.Method_Cache;

   function Reload (Self : Godot.Script.Script; Keep_State : Boolean := False) return Godot.Global_Scope.Error is
      Keep_State_Argument : aliased constant Interfaces.Unsigned_8 := Boolean'Pos (Keep_State);
      Result : aliased Interfaces.Integer_64 := 0;
   begin
      Runtime.Call (Reload_Bind, "Script", "reload", 1633102583, Godot.Handle (Self), [Keep_State_Argument'Address],
         Result'Address);
      return Godot.Global_Scope.Error'Enum_Val (Result);
   end Reload;

   Get_Base_Script_Bind : Runtime.Method_Cache;

   function Get_Base_Script (Self : Godot.Script.Script) return Godot.Script.Script'Class is
      Result : aliased System.Address := System.Null_Address;
   begin
      Runtime.Call (Get_Base_Script_Bind, "Script", "get_base_script", 278624046, Godot.Handle (Self),
         Runtime.NO_ARGUMENTS, Result'Address);
      return Godot.Script.Script'Class (Runtime.Wrap (Result, Godot.Script.Script'Tag, Counted => True, Owned => True));
   end Get_Base_Script;

   Get_Instance_Base_Type_Bind : Runtime.Method_Cache;

   function Get_Instance_Base_Type (Self : Godot.Script.Script) return Godot.StringName is
      Result : aliased Godot.StringName;
   begin
      Runtime.Call (Get_Instance_Base_Type_Bind, "Script", "get_instance_base_type", 2002593661, Godot.Handle (Self),
         Runtime.NO_ARGUMENTS, Result.Value.Native'Address);
      return Result;
   end Get_Instance_Base_Type;

   Get_Global_Name_Bind : Runtime.Method_Cache;

   function Get_Global_Name (Self : Godot.Script.Script) return Godot.StringName is
      Result : aliased Godot.StringName;
   begin
      Runtime.Call (Get_Global_Name_Bind, "Script", "get_global_name", 2002593661, Godot.Handle (Self),
         Runtime.NO_ARGUMENTS, Result.Value.Native'Address);
      return Result;
   end Get_Global_Name;

   Has_Script_Method_Bind : Runtime.Method_Cache;

   function Has_Script_Method (Self : Godot.Script.Script; Method_Name : Godot.StringName) return Boolean is
      Result : aliased Interfaces.Unsigned_8 := 0;
   begin
      Runtime.Call (Has_Script_Method_Bind, "Script", "has_script_method", 2619796661, Godot.Handle (Self),
         [Method_Name.Value.Native'Address], Result'Address);
      return Result /= 0;
   end Has_Script_Method;

   Has_Script_Signal_Bind : Runtime.Method_Cache;

   function Has_Script_Signal (Self : Godot.Script.Script; Signal_Name : Godot.StringName) return Boolean is
      Result : aliased Interfaces.Unsigned_8 := 0;
   begin
      Runtime.Call (Has_Script_Signal_Bind, "Script", "has_script_signal", 2619796661, Godot.Handle (Self),
         [Signal_Name.Value.Native'Address], Result'Address);
      return Result /= 0;
   end Has_Script_Signal;

   Get_Script_Property_List_Bind : Runtime.Method_Cache;

   function Get_Script_Property_List (Self : Godot.Script.Script) return Godot.GArray is
      Result : aliased Godot.GArray;
   begin
      Runtime.Call (Get_Script_Property_List_Bind, "Script", "get_script_property_list", 2915620761,
         Godot.Handle (Self), Runtime.NO_ARGUMENTS, Result.Value.Native'Address);
      return Result;
   end Get_Script_Property_List;

   Get_Script_Method_List_Bind : Runtime.Method_Cache;

   function Get_Script_Method_List (Self : Godot.Script.Script) return Godot.GArray is
      Result : aliased Godot.GArray;
   begin
      Runtime.Call (Get_Script_Method_List_Bind, "Script", "get_script_method_list", 2915620761, Godot.Handle (Self),
         Runtime.NO_ARGUMENTS, Result.Value.Native'Address);
      return Result;
   end Get_Script_Method_List;

   Get_Script_Signal_List_Bind : Runtime.Method_Cache;

   function Get_Script_Signal_List (Self : Godot.Script.Script) return Godot.GArray is
      Result : aliased Godot.GArray;
   begin
      Runtime.Call (Get_Script_Signal_List_Bind, "Script", "get_script_signal_list", 2915620761, Godot.Handle (Self),
         Runtime.NO_ARGUMENTS, Result.Value.Native'Address);
      return Result;
   end Get_Script_Signal_List;

   Get_Script_Constant_Map_Bind : Runtime.Method_Cache;

   function Get_Script_Constant_Map (Self : Godot.Script.Script) return Godot.Dictionary is
      Result : aliased Godot.Dictionary;
   begin
      Runtime.Call (Get_Script_Constant_Map_Bind, "Script", "get_script_constant_map", 2382534195,
         Godot.Handle (Self), Runtime.NO_ARGUMENTS, Result.Value.Native'Address);
      return Result;
   end Get_Script_Constant_Map;

   Get_Property_Default_Value_Bind : Runtime.Method_Cache;

   function Get_Property_Default_Value (Self : Godot.Script.Script; Property : Godot.StringName) return Godot.Variant is
      Result : aliased Godot.Variant;
   begin
      Runtime.Call (Get_Property_Default_Value_Bind, "Script", "get_property_default_value", 2138907829,
         Godot.Handle (Self), [Property.Value.Native'Address], Result.Value.Native'Address);
      return Result;
   end Get_Property_Default_Value;

   Is_Tool_Bind : Runtime.Method_Cache;

   function Is_Tool (Self : Godot.Script.Script) return Boolean is
      Result : aliased Interfaces.Unsigned_8 := 0;
   begin
      Runtime.Call (Is_Tool_Bind, "Script", "is_tool", 36873697, Godot.Handle (Self), Runtime.NO_ARGUMENTS,
         Result'Address);
      return Result /= 0;
   end Is_Tool;

   Is_Abstract_Bind : Runtime.Method_Cache;

   function Is_Abstract (Self : Godot.Script.Script) return Boolean is
      Result : aliased Interfaces.Unsigned_8 := 0;
   begin
      Runtime.Call (Is_Abstract_Bind, "Script", "is_abstract", 36873697, Godot.Handle (Self), Runtime.NO_ARGUMENTS,
         Result'Address);
      return Result /= 0;
   end Is_Abstract;

   Get_Rpc_Config_Bind : Runtime.Method_Cache;

   function Get_Rpc_Config (Self : Godot.Script.Script) return Godot.Variant is
      Result : aliased Godot.Variant;
   begin
      Runtime.Call (Get_Rpc_Config_Bind, "Script", "get_rpc_config", 1214101251, Godot.Handle (Self),
         Runtime.NO_ARGUMENTS, Result.Value.Native'Address);
      return Result;
   end Get_Rpc_Config;

   Instance_Has_Bind : Runtime.Method_Cache;

   function Instance_Has (Self : Godot.Script.Script; Base_Object : Godot.Object.Object'Class) return Boolean is
      Base_Object_Argument : aliased constant System.Address := Godot.Handle (Base_Object);
      Result : aliased Interfaces.Unsigned_8 := 0;
   begin
      Runtime.Call (Instance_Has_Bind, "Script", "instance_has", 397768994, Godot.Handle (Self),
         [Base_Object_Argument'Address], Result'Address);
      return Result /= 0;
   end Instance_Has;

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
         Class := Registry.New_Class (Name, "Script", New_Instance'Unrestricted_Access,
           Free_Instance'Unrestricted_Access, Runs_In_Editor);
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
      Runtime.Register_Class ("Script", Godot.Script.Script'Tag, Make'Access);
   end Register;

begin
   Register;
end Godot.Script;
