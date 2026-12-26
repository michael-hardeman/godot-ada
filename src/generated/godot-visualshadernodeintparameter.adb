--  GENERATED from extension_api.json by tools/generate.py. DO NOT EDIT.
--  Regenerate with: make generate

with Godot.Runtime;
with Godot.Virtuals;
with Interfaces;
with System;
with Godot.Virtuals.Resource;

package body Godot.VisualShaderNodeIntParameter is

   pragma Warnings (Off, "use clause for type*");
   use type Interfaces.Integer_64;
   use type Interfaces.Unsigned_8;
   pragma Warnings (On, "use clause for type*");

   function Make (Handle : System.Address; Counted : Boolean) return Godot.Wrapper'Class is
   begin
      return Result : Godot.VisualShaderNodeIntParameter.VisualShaderNodeIntParameter do
         Godot.Wrapper (Result).Handle := Handle;
         Godot.Wrapper (Result).Counted := Counted;
      end return;
   end Make;

   function Create return VisualShaderNodeIntParameter'Class is
   begin
      return VisualShaderNodeIntParameter'Class (Runtime.Construct_Object ("VisualShaderNodeIntParameter",
        VisualShaderNodeIntParameter'Tag));
   end Create;

   Set_Hint_Bind : Runtime.Method_Cache;

   procedure Set_Hint
     (Self       : Godot.VisualShaderNodeIntParameter.VisualShaderNodeIntParameter;
      Hint_Value : Godot.VisualShaderNodeIntParameter.Hint) is
      Hint_Value_Argument : aliased constant Interfaces.Integer_64 :=
        Godot.VisualShaderNodeIntParameter.Hint'Enum_Rep (Hint_Value);
   begin
      Runtime.Call (Set_Hint_Bind, "VisualShaderNodeIntParameter", "set_hint", 2540512075,
         Runtime.Not_Null (Godot.Handle (Self)), [Hint_Value_Argument'Address], System.Null_Address);
   end Set_Hint;

   Get_Hint_Bind : Runtime.Method_Cache;

   function Get_Hint
     (Self : Godot.VisualShaderNodeIntParameter.VisualShaderNodeIntParameter)
     return Godot.VisualShaderNodeIntParameter.Hint is
      Result : aliased Interfaces.Integer_64 := 0;
   begin
      Runtime.Call (Get_Hint_Bind, "VisualShaderNodeIntParameter", "get_hint", 4250814924,
         Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, Result'Address);
      return Godot.VisualShaderNodeIntParameter.Hint'Enum_Val (Result);
   end Get_Hint;

   Set_Min_Bind : Runtime.Method_Cache;

   procedure Set_Min (Self : Godot.VisualShaderNodeIntParameter.VisualShaderNodeIntParameter; Value : Integer) is
      Value_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Value);
   begin
      Runtime.Call (Set_Min_Bind, "VisualShaderNodeIntParameter", "set_min", 1286410249,
         Runtime.Not_Null (Godot.Handle (Self)), [Value_Argument'Address], System.Null_Address);
   end Set_Min;

   Get_Min_Bind : Runtime.Method_Cache;

   function Get_Min (Self : Godot.VisualShaderNodeIntParameter.VisualShaderNodeIntParameter) return Integer is
      Result : aliased Interfaces.Integer_64 := 0;
   begin
      Runtime.Call (Get_Min_Bind, "VisualShaderNodeIntParameter", "get_min", 3905245786,
         Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, Result'Address);
      return Integer (Result);
   end Get_Min;

   Set_Max_Bind : Runtime.Method_Cache;

   procedure Set_Max (Self : Godot.VisualShaderNodeIntParameter.VisualShaderNodeIntParameter; Value : Integer) is
      Value_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Value);
   begin
      Runtime.Call (Set_Max_Bind, "VisualShaderNodeIntParameter", "set_max", 1286410249,
         Runtime.Not_Null (Godot.Handle (Self)), [Value_Argument'Address], System.Null_Address);
   end Set_Max;

   Get_Max_Bind : Runtime.Method_Cache;

   function Get_Max (Self : Godot.VisualShaderNodeIntParameter.VisualShaderNodeIntParameter) return Integer is
      Result : aliased Interfaces.Integer_64 := 0;
   begin
      Runtime.Call (Get_Max_Bind, "VisualShaderNodeIntParameter", "get_max", 3905245786,
         Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, Result'Address);
      return Integer (Result);
   end Get_Max;

   Set_Step_Bind : Runtime.Method_Cache;

   procedure Set_Step (Self : Godot.VisualShaderNodeIntParameter.VisualShaderNodeIntParameter; Value : Integer) is
      Value_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Value);
   begin
      Runtime.Call (Set_Step_Bind, "VisualShaderNodeIntParameter", "set_step", 1286410249,
         Runtime.Not_Null (Godot.Handle (Self)), [Value_Argument'Address], System.Null_Address);
   end Set_Step;

   Get_Step_Bind : Runtime.Method_Cache;

   function Get_Step (Self : Godot.VisualShaderNodeIntParameter.VisualShaderNodeIntParameter) return Integer is
      Result : aliased Interfaces.Integer_64 := 0;
   begin
      Runtime.Call (Get_Step_Bind, "VisualShaderNodeIntParameter", "get_step", 3905245786,
         Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, Result'Address);
      return Integer (Result);
   end Get_Step;

   Set_Enum_Names_Bind : Runtime.Method_Cache;

   procedure Set_Enum_Names
     (Self  : Godot.VisualShaderNodeIntParameter.VisualShaderNodeIntParameter;
      Names : Godot.PackedStringArray) is
   begin
      Runtime.Call (Set_Enum_Names_Bind, "VisualShaderNodeIntParameter", "set_enum_names", 4015028928,
         Runtime.Not_Null (Godot.Handle (Self)), [Names.Value.Native'Address], System.Null_Address);
   end Set_Enum_Names;

   Get_Enum_Names_Bind : Runtime.Method_Cache;

   function Get_Enum_Names
     (Self : Godot.VisualShaderNodeIntParameter.VisualShaderNodeIntParameter) return Godot.PackedStringArray is
      Result : aliased Godot.PackedStringArray;
   begin
      Runtime.Call (Get_Enum_Names_Bind, "VisualShaderNodeIntParameter", "get_enum_names", 1139954409,
         Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, Result.Value.Native'Address);
      return Result;
   end Get_Enum_Names;

   Set_Default_Value_Enabled_Bind : Runtime.Method_Cache;

   procedure Set_Default_Value_Enabled
     (Self    : Godot.VisualShaderNodeIntParameter.VisualShaderNodeIntParameter;
      Enabled : Boolean) is
      Enabled_Argument : aliased constant Interfaces.Unsigned_8 := Boolean'Pos (Enabled);
   begin
      Runtime.Call (Set_Default_Value_Enabled_Bind, "VisualShaderNodeIntParameter", "set_default_value_enabled",
         2586408642, Runtime.Not_Null (Godot.Handle (Self)), [Enabled_Argument'Address], System.Null_Address);
   end Set_Default_Value_Enabled;

   Is_Default_Value_Enabled_Bind : Runtime.Method_Cache;

   function Is_Default_Value_Enabled
     (Self : Godot.VisualShaderNodeIntParameter.VisualShaderNodeIntParameter) return Boolean is
      Result : aliased Interfaces.Unsigned_8 := 0;
   begin
      Runtime.Call (Is_Default_Value_Enabled_Bind, "VisualShaderNodeIntParameter", "is_default_value_enabled",
         36873697, Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, Result'Address);
      return Result /= 0;
   end Is_Default_Value_Enabled;

   Set_Default_Value_Bind : Runtime.Method_Cache;

   procedure Set_Default_Value
     (Self  : Godot.VisualShaderNodeIntParameter.VisualShaderNodeIntParameter;
      Value : Integer) is
      Value_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Value);
   begin
      Runtime.Call (Set_Default_Value_Bind, "VisualShaderNodeIntParameter", "set_default_value", 1286410249,
         Runtime.Not_Null (Godot.Handle (Self)), [Value_Argument'Address], System.Null_Address);
   end Set_Default_Value;

   Get_Default_Value_Bind : Runtime.Method_Cache;

   function Get_Default_Value (Self : Godot.VisualShaderNodeIntParameter.VisualShaderNodeIntParameter) return Integer is
      Result : aliased Interfaces.Integer_64 := 0;
   begin
      Runtime.Call (Get_Default_Value_Bind, "VisualShaderNodeIntParameter", "get_default_value", 3905245786,
         Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, Result'Address);
      return Integer (Result);
   end Get_Default_Value;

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
      Runtime.Register_Class ("VisualShaderNodeIntParameter",
        Godot.VisualShaderNodeIntParameter.VisualShaderNodeIntParameter'Tag, Make'Access, Counted => True);
   end Register;

begin
   Register;
end Godot.VisualShaderNodeIntParameter;
