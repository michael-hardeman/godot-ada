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

package body Godot.VisualShaderNodeFloatParameter is

   pragma Warnings (Off, "use clause for type*");
   use type Interfaces.Integer_64;
   use type Interfaces.Unsigned_8;
   pragma Warnings (On, "use clause for type*");

   function Make (Handle : System.Address; Counted : Boolean) return Godot.Wrapper'Class is
   begin
      return Result : Godot.VisualShaderNodeFloatParameter.VisualShaderNodeFloatParameter do
         Godot.Wrapper (Result).Handle := Handle;
         Godot.Wrapper (Result).Counted := Counted;
      end return;
   end Make;

   function Create return VisualShaderNodeFloatParameter'Class is
   begin
      return VisualShaderNodeFloatParameter'Class (Runtime.Construct_Object ("VisualShaderNodeFloatParameter",
        VisualShaderNodeFloatParameter'Tag, Counted => True));
   end Create;

   Set_Hint_Bind : Runtime.Method_Cache;

   procedure Set_Hint
     (Self       : Godot.VisualShaderNodeFloatParameter.VisualShaderNodeFloatParameter;
      Hint_Value : Godot.VisualShaderNodeFloatParameter.Hint) is
      Hint_Value_Argument : aliased constant Interfaces.Integer_64 :=
        Godot.VisualShaderNodeFloatParameter.Hint'Enum_Rep (Hint_Value);
   begin
      Runtime.Call (Set_Hint_Bind, "VisualShaderNodeFloatParameter", "set_hint", 3712586466, Godot.Handle (Self),
         [Hint_Value_Argument'Address], System.Null_Address);
   end Set_Hint;

   Get_Hint_Bind : Runtime.Method_Cache;

   function Get_Hint
     (Self : Godot.VisualShaderNodeFloatParameter.VisualShaderNodeFloatParameter)
     return Godot.VisualShaderNodeFloatParameter.Hint is
      Result : aliased Interfaces.Integer_64 := 0;
   begin
      Runtime.Call (Get_Hint_Bind, "VisualShaderNodeFloatParameter", "get_hint", 3042240429, Godot.Handle (Self),
         Runtime.NO_ARGUMENTS, Result'Address);
      return Godot.VisualShaderNodeFloatParameter.Hint'Enum_Val (Result);
   end Get_Hint;

   Set_Min_Bind : Runtime.Method_Cache;

   procedure Set_Min (Self : Godot.VisualShaderNodeFloatParameter.VisualShaderNodeFloatParameter; Value : Float) is
      Value_Argument : aliased constant Long_Float := Long_Float (Value);
   begin
      Runtime.Call (Set_Min_Bind, "VisualShaderNodeFloatParameter", "set_min", 373806689, Godot.Handle (Self),
         [Value_Argument'Address], System.Null_Address);
   end Set_Min;

   Get_Min_Bind : Runtime.Method_Cache;

   function Get_Min (Self : Godot.VisualShaderNodeFloatParameter.VisualShaderNodeFloatParameter) return Float is
      Result : aliased Long_Float := 0.0;
   begin
      Runtime.Call (Get_Min_Bind, "VisualShaderNodeFloatParameter", "get_min", 1740695150, Godot.Handle (Self),
         Runtime.NO_ARGUMENTS, Result'Address);
      return Float (Result);
   end Get_Min;

   Set_Max_Bind : Runtime.Method_Cache;

   procedure Set_Max (Self : Godot.VisualShaderNodeFloatParameter.VisualShaderNodeFloatParameter; Value : Float) is
      Value_Argument : aliased constant Long_Float := Long_Float (Value);
   begin
      Runtime.Call (Set_Max_Bind, "VisualShaderNodeFloatParameter", "set_max", 373806689, Godot.Handle (Self),
         [Value_Argument'Address], System.Null_Address);
   end Set_Max;

   Get_Max_Bind : Runtime.Method_Cache;

   function Get_Max (Self : Godot.VisualShaderNodeFloatParameter.VisualShaderNodeFloatParameter) return Float is
      Result : aliased Long_Float := 0.0;
   begin
      Runtime.Call (Get_Max_Bind, "VisualShaderNodeFloatParameter", "get_max", 1740695150, Godot.Handle (Self),
         Runtime.NO_ARGUMENTS, Result'Address);
      return Float (Result);
   end Get_Max;

   Set_Step_Bind : Runtime.Method_Cache;

   procedure Set_Step (Self : Godot.VisualShaderNodeFloatParameter.VisualShaderNodeFloatParameter; Value : Float) is
      Value_Argument : aliased constant Long_Float := Long_Float (Value);
   begin
      Runtime.Call (Set_Step_Bind, "VisualShaderNodeFloatParameter", "set_step", 373806689, Godot.Handle (Self),
         [Value_Argument'Address], System.Null_Address);
   end Set_Step;

   Get_Step_Bind : Runtime.Method_Cache;

   function Get_Step (Self : Godot.VisualShaderNodeFloatParameter.VisualShaderNodeFloatParameter) return Float is
      Result : aliased Long_Float := 0.0;
   begin
      Runtime.Call (Get_Step_Bind, "VisualShaderNodeFloatParameter", "get_step", 1740695150, Godot.Handle (Self),
         Runtime.NO_ARGUMENTS, Result'Address);
      return Float (Result);
   end Get_Step;

   Set_Default_Value_Enabled_Bind : Runtime.Method_Cache;

   procedure Set_Default_Value_Enabled
     (Self    : Godot.VisualShaderNodeFloatParameter.VisualShaderNodeFloatParameter;
      Enabled : Boolean) is
      Enabled_Argument : aliased constant Interfaces.Unsigned_8 := Boolean'Pos (Enabled);
   begin
      Runtime.Call (Set_Default_Value_Enabled_Bind, "VisualShaderNodeFloatParameter", "set_default_value_enabled",
         2586408642, Godot.Handle (Self), [Enabled_Argument'Address], System.Null_Address);
   end Set_Default_Value_Enabled;

   Is_Default_Value_Enabled_Bind : Runtime.Method_Cache;

   function Is_Default_Value_Enabled
     (Self : Godot.VisualShaderNodeFloatParameter.VisualShaderNodeFloatParameter) return Boolean is
      Result : aliased Interfaces.Unsigned_8 := 0;
   begin
      Runtime.Call (Is_Default_Value_Enabled_Bind, "VisualShaderNodeFloatParameter", "is_default_value_enabled",
         36873697, Godot.Handle (Self), Runtime.NO_ARGUMENTS, Result'Address);
      return Result /= 0;
   end Is_Default_Value_Enabled;

   Set_Default_Value_Bind : Runtime.Method_Cache;

   procedure Set_Default_Value
     (Self  : Godot.VisualShaderNodeFloatParameter.VisualShaderNodeFloatParameter;
      Value : Float) is
      Value_Argument : aliased constant Long_Float := Long_Float (Value);
   begin
      Runtime.Call (Set_Default_Value_Bind, "VisualShaderNodeFloatParameter", "set_default_value", 373806689,
         Godot.Handle (Self), [Value_Argument'Address], System.Null_Address);
   end Set_Default_Value;

   Get_Default_Value_Bind : Runtime.Method_Cache;

   function Get_Default_Value
     (Self : Godot.VisualShaderNodeFloatParameter.VisualShaderNodeFloatParameter) return Float is
      Result : aliased Long_Float := 0.0;
   begin
      Runtime.Call (Get_Default_Value_Bind, "VisualShaderNodeFloatParameter", "get_default_value", 1740695150,
         Godot.Handle (Self), Runtime.NO_ARGUMENTS, Result'Address);
      return Float (Result);
   end Get_Default_Value;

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
         Class := Registry.New_Class (Name, "VisualShaderNodeFloatParameter", New_Instance'Unrestricted_Access,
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
      Runtime.Register_Class ("VisualShaderNodeFloatParameter",
        Godot.VisualShaderNodeFloatParameter.VisualShaderNodeFloatParameter'Tag, Make'Access);
   end Register;

begin
   Register;
end Godot.VisualShaderNodeFloatParameter;
