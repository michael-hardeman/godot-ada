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

package body Godot.VisualShaderNodeDerivativeFunc is

   pragma Warnings (Off, "use clause for type*");
   use type Interfaces.Integer_64;
   use type Interfaces.Unsigned_8;
   pragma Warnings (On, "use clause for type*");

   function Make (Handle : System.Address; Counted : Boolean) return Godot.Wrapper'Class is
   begin
      return Result : Godot.VisualShaderNodeDerivativeFunc.VisualShaderNodeDerivativeFunc do
         Godot.Wrapper (Result).Handle := Handle;
         Godot.Wrapper (Result).Counted := Counted;
      end return;
   end Make;

   function Create return VisualShaderNodeDerivativeFunc'Class is
   begin
      return VisualShaderNodeDerivativeFunc'Class (Runtime.Construct_Object ("VisualShaderNodeDerivativeFunc",
        VisualShaderNodeDerivativeFunc'Tag, Counted => True));
   end Create;

   Set_Op_Type_Bind : Runtime.Method_Cache;

   procedure Set_Op_Type
     (Self       : Godot.VisualShaderNodeDerivativeFunc.VisualShaderNodeDerivativeFunc;
      Type_Value : Godot.VisualShaderNodeDerivativeFunc.OpType) is
      Type_Value_Argument : aliased constant Interfaces.Integer_64 :=
        Godot.VisualShaderNodeDerivativeFunc.OpType'Enum_Rep (Type_Value);
   begin
      Runtime.Call (Set_Op_Type_Bind, "VisualShaderNodeDerivativeFunc", "set_op_type", 377800221, Godot.Handle (Self),
         [Type_Value_Argument'Address], System.Null_Address);
   end Set_Op_Type;

   Get_Op_Type_Bind : Runtime.Method_Cache;

   function Get_Op_Type
     (Self : Godot.VisualShaderNodeDerivativeFunc.VisualShaderNodeDerivativeFunc)
     return Godot.VisualShaderNodeDerivativeFunc.OpType is
      Result : aliased Interfaces.Integer_64 := 0;
   begin
      Runtime.Call (Get_Op_Type_Bind, "VisualShaderNodeDerivativeFunc", "get_op_type", 3997800514,
         Godot.Handle (Self), Runtime.NO_ARGUMENTS, Result'Address);
      return Godot.VisualShaderNodeDerivativeFunc.OpType'Enum_Val (Result);
   end Get_Op_Type;

   Set_Function_Bind : Runtime.Method_Cache;

   procedure Set_Function
     (Self : Godot.VisualShaderNodeDerivativeFunc.VisualShaderNodeDerivativeFunc;
      Func : Godot.VisualShaderNodeDerivativeFunc.Function_Kind) is
      Func_Argument : aliased constant Interfaces.Integer_64 :=
        Godot.VisualShaderNodeDerivativeFunc.Function_Kind'Enum_Rep (Func);
   begin
      Runtime.Call (Set_Function_Bind, "VisualShaderNodeDerivativeFunc", "set_function", 1944704156,
         Godot.Handle (Self), [Func_Argument'Address], System.Null_Address);
   end Set_Function;

   Get_Function_Bind : Runtime.Method_Cache;

   function Get_Function
     (Self : Godot.VisualShaderNodeDerivativeFunc.VisualShaderNodeDerivativeFunc)
     return Godot.VisualShaderNodeDerivativeFunc.Function_Kind is
      Result : aliased Interfaces.Integer_64 := 0;
   begin
      Runtime.Call (Get_Function_Bind, "VisualShaderNodeDerivativeFunc", "get_function", 2389093396,
         Godot.Handle (Self), Runtime.NO_ARGUMENTS, Result'Address);
      return Godot.VisualShaderNodeDerivativeFunc.Function_Kind'Enum_Val (Result);
   end Get_Function;

   Set_Precision_Bind : Runtime.Method_Cache;

   procedure Set_Precision
     (Self            : Godot.VisualShaderNodeDerivativeFunc.VisualShaderNodeDerivativeFunc;
      Precision_Value : Godot.VisualShaderNodeDerivativeFunc.Precision) is
      Precision_Value_Argument : aliased constant Interfaces.Integer_64 :=
        Godot.VisualShaderNodeDerivativeFunc.Precision'Enum_Rep (Precision_Value);
   begin
      Runtime.Call (Set_Precision_Bind, "VisualShaderNodeDerivativeFunc", "set_precision", 797270566,
         Godot.Handle (Self), [Precision_Value_Argument'Address], System.Null_Address);
   end Set_Precision;

   Get_Precision_Bind : Runtime.Method_Cache;

   function Get_Precision
     (Self : Godot.VisualShaderNodeDerivativeFunc.VisualShaderNodeDerivativeFunc)
     return Godot.VisualShaderNodeDerivativeFunc.Precision is
      Result : aliased Interfaces.Integer_64 := 0;
   begin
      Runtime.Call (Get_Precision_Bind, "VisualShaderNodeDerivativeFunc", "get_precision", 3822547323,
         Godot.Handle (Self), Runtime.NO_ARGUMENTS, Result'Address);
      return Godot.VisualShaderNodeDerivativeFunc.Precision'Enum_Val (Result);
   end Get_Precision;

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
         Class := Registry.New_Class (Name, "VisualShaderNodeDerivativeFunc", New_Instance'Unrestricted_Access,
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
      Runtime.Register_Class ("VisualShaderNodeDerivativeFunc",
        Godot.VisualShaderNodeDerivativeFunc.VisualShaderNodeDerivativeFunc'Tag, Make'Access);
   end Register;

begin
   Register;
end Godot.VisualShaderNodeDerivativeFunc;
