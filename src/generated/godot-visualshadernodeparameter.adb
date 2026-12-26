--  GENERATED from extension_api.json by tools/generate.py. DO NOT EDIT.
--  Regenerate with: make generate

with Godot.Runtime;
with Godot.Virtuals;
with Interfaces;
with System;
with Godot.Virtuals.Resource;

package body Godot.VisualShaderNodeParameter is

   pragma Warnings (Off, "use clause for type*");
   use type Interfaces.Integer_64;
   use type Interfaces.Unsigned_8;
   pragma Warnings (On, "use clause for type*");

   function Make (Handle : System.Address; Counted : Boolean) return Godot.Wrapper'Class is
   begin
      return Result : Godot.VisualShaderNodeParameter.VisualShaderNodeParameter do
         Godot.Wrapper (Result).Handle := Handle;
         Godot.Wrapper (Result).Counted := Counted;
      end return;
   end Make;

   Set_Parameter_Name_Bind : Runtime.Method_Cache;

   procedure Set_Parameter_Name
     (Self : Godot.VisualShaderNodeParameter.VisualShaderNodeParameter;
      Name : Godot.GString) is
   begin
      Runtime.Call (Set_Parameter_Name_Bind, "VisualShaderNodeParameter", "set_parameter_name", 83702148,
         Runtime.Not_Null (Godot.Handle (Self)), [Name.Value.Native'Address], System.Null_Address);
   end Set_Parameter_Name;

   Get_Parameter_Name_Bind : Runtime.Method_Cache;

   function Get_Parameter_Name
     (Self : Godot.VisualShaderNodeParameter.VisualShaderNodeParameter) return Godot.GString is
      Result : aliased Godot.GString;
   begin
      Runtime.Call (Get_Parameter_Name_Bind, "VisualShaderNodeParameter", "get_parameter_name", 201670096,
         Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, Result.Value.Native'Address);
      return Result;
   end Get_Parameter_Name;

   Set_Qualifier_Bind : Runtime.Method_Cache;

   procedure Set_Qualifier
     (Self            : Godot.VisualShaderNodeParameter.VisualShaderNodeParameter;
      Qualifier_Value : Godot.VisualShaderNodeParameter.Qualifier) is
      Qualifier_Value_Argument : aliased constant Interfaces.Integer_64 :=
        Godot.VisualShaderNodeParameter.Qualifier'Enum_Rep (Qualifier_Value);
   begin
      Runtime.Call (Set_Qualifier_Bind, "VisualShaderNodeParameter", "set_qualifier", 1276489447,
         Runtime.Not_Null (Godot.Handle (Self)), [Qualifier_Value_Argument'Address], System.Null_Address);
   end Set_Qualifier;

   Get_Qualifier_Bind : Runtime.Method_Cache;

   function Get_Qualifier
     (Self : Godot.VisualShaderNodeParameter.VisualShaderNodeParameter)
     return Godot.VisualShaderNodeParameter.Qualifier is
      Result : aliased Interfaces.Integer_64 := 0;
   begin
      Runtime.Call (Get_Qualifier_Bind, "VisualShaderNodeParameter", "get_qualifier", 3558406205,
         Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, Result'Address);
      return Godot.VisualShaderNodeParameter.Qualifier'Enum_Val (Result);
   end Get_Qualifier;

   Set_Instance_Index_Bind : Runtime.Method_Cache;

   procedure Set_Instance_Index
     (Self           : Godot.VisualShaderNodeParameter.VisualShaderNodeParameter;
      Instance_Index : Integer) is
      Instance_Index_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Instance_Index);
   begin
      Runtime.Call (Set_Instance_Index_Bind, "VisualShaderNodeParameter", "set_instance_index", 1286410249,
         Runtime.Not_Null (Godot.Handle (Self)), [Instance_Index_Argument'Address], System.Null_Address);
   end Set_Instance_Index;

   Get_Instance_Index_Bind : Runtime.Method_Cache;

   function Get_Instance_Index (Self : Godot.VisualShaderNodeParameter.VisualShaderNodeParameter) return Integer is
      Result : aliased Interfaces.Integer_64 := 0;
   begin
      Runtime.Call (Get_Instance_Index_Bind, "VisualShaderNodeParameter", "get_instance_index", 3905245786,
         Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, Result'Address);
      return Integer (Result);
   end Get_Instance_Index;

   package body Extension is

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
         Shared.Start_Class;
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
      Runtime.Register_Class ("VisualShaderNodeParameter",
        Godot.VisualShaderNodeParameter.VisualShaderNodeParameter'Tag, Make'Access, Counted => True);
   end Register;

begin
   Register;
end Godot.VisualShaderNodeParameter;
