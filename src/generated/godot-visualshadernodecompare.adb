--  GENERATED from extension_api.json by tools/generate.py. DO NOT EDIT.
--  Regenerate with: make generate

with Godot.Runtime;
with Godot.Virtuals;
with Interfaces;
with System;
with Godot.Virtuals.Resource;

package body Godot.VisualShaderNodeCompare is

   pragma Warnings (Off, "use clause for type*");
   use type Interfaces.Integer_64;
   use type Interfaces.Unsigned_8;
   pragma Warnings (On, "use clause for type*");

   function Make (Handle : System.Address; Counted : Boolean) return Godot.Wrapper'Class is
   begin
      return Result : Godot.VisualShaderNodeCompare.VisualShaderNodeCompare do
         Godot.Wrapper (Result).Handle := Handle;
         Godot.Wrapper (Result).Counted := Counted;
      end return;
   end Make;

   function Create return VisualShaderNodeCompare'Class is
   begin
      return VisualShaderNodeCompare'Class (Runtime.Construct_Object ("VisualShaderNodeCompare",
        VisualShaderNodeCompare'Tag));
   end Create;

   Set_Comparison_Type_Bind : Runtime.Method_Cache;

   procedure Set_Comparison_Type
     (Self       : Godot.VisualShaderNodeCompare.VisualShaderNodeCompare;
      Type_Value : Godot.VisualShaderNodeCompare.ComparisonType) is
      Type_Value_Argument : aliased constant Interfaces.Integer_64 :=
        Godot.VisualShaderNodeCompare.ComparisonType'Enum_Rep (Type_Value);
   begin
      Runtime.Call (Set_Comparison_Type_Bind, "VisualShaderNodeCompare", "set_comparison_type", 516558320,
         Runtime.Not_Null (Godot.Handle (Self)), [Type_Value_Argument'Address], System.Null_Address);
   end Set_Comparison_Type;

   Get_Comparison_Type_Bind : Runtime.Method_Cache;

   function Get_Comparison_Type
     (Self : Godot.VisualShaderNodeCompare.VisualShaderNodeCompare)
     return Godot.VisualShaderNodeCompare.ComparisonType is
      Result : aliased Interfaces.Integer_64 := 0;
   begin
      Runtime.Call (Get_Comparison_Type_Bind, "VisualShaderNodeCompare", "get_comparison_type", 3495315961,
         Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, Result'Address);
      return Godot.VisualShaderNodeCompare.ComparisonType'Enum_Val (Result);
   end Get_Comparison_Type;

   Set_Function_Bind : Runtime.Method_Cache;

   procedure Set_Function
     (Self : Godot.VisualShaderNodeCompare.VisualShaderNodeCompare;
      Func : Godot.VisualShaderNodeCompare.Function_Kind) is
      Func_Argument : aliased constant Interfaces.Integer_64 :=
        Godot.VisualShaderNodeCompare.Function_Kind'Enum_Rep (Func);
   begin
      Runtime.Call (Set_Function_Bind, "VisualShaderNodeCompare", "set_function", 2370951349,
         Runtime.Not_Null (Godot.Handle (Self)), [Func_Argument'Address], System.Null_Address);
   end Set_Function;

   Get_Function_Bind : Runtime.Method_Cache;

   function Get_Function
     (Self : Godot.VisualShaderNodeCompare.VisualShaderNodeCompare)
     return Godot.VisualShaderNodeCompare.Function_Kind is
      Result : aliased Interfaces.Integer_64 := 0;
   begin
      Runtime.Call (Get_Function_Bind, "VisualShaderNodeCompare", "get_function", 4089164265,
         Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, Result'Address);
      return Godot.VisualShaderNodeCompare.Function_Kind'Enum_Val (Result);
   end Get_Function;

   Set_Condition_Bind : Runtime.Method_Cache;

   procedure Set_Condition
     (Self            : Godot.VisualShaderNodeCompare.VisualShaderNodeCompare;
      Condition_Value : Godot.VisualShaderNodeCompare.Condition) is
      Condition_Value_Argument : aliased constant Interfaces.Integer_64 :=
        Godot.VisualShaderNodeCompare.Condition'Enum_Rep (Condition_Value);
   begin
      Runtime.Call (Set_Condition_Bind, "VisualShaderNodeCompare", "set_condition", 918742392,
         Runtime.Not_Null (Godot.Handle (Self)), [Condition_Value_Argument'Address], System.Null_Address);
   end Set_Condition;

   Get_Condition_Bind : Runtime.Method_Cache;

   function Get_Condition
     (Self : Godot.VisualShaderNodeCompare.VisualShaderNodeCompare) return Godot.VisualShaderNodeCompare.Condition is
      Result : aliased Interfaces.Integer_64 := 0;
   begin
      Runtime.Call (Get_Condition_Bind, "VisualShaderNodeCompare", "get_condition", 3281078941,
         Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, Result'Address);
      return Godot.VisualShaderNodeCompare.Condition'Enum_Val (Result);
   end Get_Condition;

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
      Runtime.Register_Class ("VisualShaderNodeCompare", Godot.VisualShaderNodeCompare.VisualShaderNodeCompare'Tag,
        Make'Access, Counted => True);
   end Register;

begin
   Register;
end Godot.VisualShaderNodeCompare;
