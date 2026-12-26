--  GENERATED from extension_api.json by tools/generate.py. DO NOT EDIT.
--  Regenerate with: make generate

with Godot.RenderingDevice;
with Godot.Runtime;
with System;
with Ada.Unchecked_Deallocation;
with System.Address_To_Access_Conversions;
with Godot.Registry;

package body Godot.RDPipelineDepthStencilState is

   pragma Warnings (Off, "use clause for type*");
   use type Interfaces.Integer_64;
   use type Interfaces.Unsigned_8;
   pragma Warnings (On, "use clause for type*");

   function Make (Handle : System.Address; Counted : Boolean) return Godot.Wrapper'Class is
   begin
      return Result : Godot.RDPipelineDepthStencilState.RDPipelineDepthStencilState do
         Godot.Wrapper (Result).Handle := Handle;
         Godot.Wrapper (Result).Counted := Counted;
      end return;
   end Make;

   function Create return RDPipelineDepthStencilState'Class is
   begin
      return RDPipelineDepthStencilState'Class (Runtime.Construct_Object ("RDPipelineDepthStencilState",
        RDPipelineDepthStencilState'Tag));
   end Create;

   Set_Enable_Depth_Test_Bind : Runtime.Method_Cache;

   procedure Set_Enable_Depth_Test
     (Self     : Godot.RDPipelineDepthStencilState.RDPipelineDepthStencilState;
      P_Member : Boolean) is
      P_Member_Argument : aliased constant Interfaces.Unsigned_8 := Boolean'Pos (P_Member);
   begin
      Runtime.Call (Set_Enable_Depth_Test_Bind, "RDPipelineDepthStencilState", "set_enable_depth_test", 2586408642,
         Runtime.Not_Null (Godot.Handle (Self)), [P_Member_Argument'Address], System.Null_Address);
   end Set_Enable_Depth_Test;

   Get_Enable_Depth_Test_Bind : Runtime.Method_Cache;

   function Get_Enable_Depth_Test
     (Self : Godot.RDPipelineDepthStencilState.RDPipelineDepthStencilState) return Boolean is
      Result : aliased Interfaces.Unsigned_8 := 0;
   begin
      Runtime.Call (Get_Enable_Depth_Test_Bind, "RDPipelineDepthStencilState", "get_enable_depth_test", 36873697,
         Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, Result'Address);
      return Result /= 0;
   end Get_Enable_Depth_Test;

   Set_Enable_Depth_Write_Bind : Runtime.Method_Cache;

   procedure Set_Enable_Depth_Write
     (Self     : Godot.RDPipelineDepthStencilState.RDPipelineDepthStencilState;
      P_Member : Boolean) is
      P_Member_Argument : aliased constant Interfaces.Unsigned_8 := Boolean'Pos (P_Member);
   begin
      Runtime.Call (Set_Enable_Depth_Write_Bind, "RDPipelineDepthStencilState", "set_enable_depth_write", 2586408642,
         Runtime.Not_Null (Godot.Handle (Self)), [P_Member_Argument'Address], System.Null_Address);
   end Set_Enable_Depth_Write;

   Get_Enable_Depth_Write_Bind : Runtime.Method_Cache;

   function Get_Enable_Depth_Write
     (Self : Godot.RDPipelineDepthStencilState.RDPipelineDepthStencilState) return Boolean is
      Result : aliased Interfaces.Unsigned_8 := 0;
   begin
      Runtime.Call (Get_Enable_Depth_Write_Bind, "RDPipelineDepthStencilState", "get_enable_depth_write", 36873697,
         Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, Result'Address);
      return Result /= 0;
   end Get_Enable_Depth_Write;

   Set_Depth_Compare_Operator_Bind : Runtime.Method_Cache;

   procedure Set_Depth_Compare_Operator
     (Self     : Godot.RDPipelineDepthStencilState.RDPipelineDepthStencilState;
      P_Member : Godot.RenderingDevice.CompareOperator) is
      P_Member_Argument : aliased constant Interfaces.Integer_64 :=
        Godot.RenderingDevice.CompareOperator'Enum_Rep (P_Member);
   begin
      Runtime.Call (Set_Depth_Compare_Operator_Bind, "RDPipelineDepthStencilState", "set_depth_compare_operator",
         2573711505, Runtime.Not_Null (Godot.Handle (Self)), [P_Member_Argument'Address], System.Null_Address);
   end Set_Depth_Compare_Operator;

   Get_Depth_Compare_Operator_Bind : Runtime.Method_Cache;

   function Get_Depth_Compare_Operator
     (Self : Godot.RDPipelineDepthStencilState.RDPipelineDepthStencilState)
     return Godot.RenderingDevice.CompareOperator is
      Result : aliased Interfaces.Integer_64 := 0;
   begin
      Runtime.Call (Get_Depth_Compare_Operator_Bind, "RDPipelineDepthStencilState", "get_depth_compare_operator",
         269730778, Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, Result'Address);
      return Godot.RenderingDevice.CompareOperator'Enum_Val (Result);
   end Get_Depth_Compare_Operator;

   Set_Enable_Depth_Range_Bind : Runtime.Method_Cache;

   procedure Set_Enable_Depth_Range
     (Self     : Godot.RDPipelineDepthStencilState.RDPipelineDepthStencilState;
      P_Member : Boolean) is
      P_Member_Argument : aliased constant Interfaces.Unsigned_8 := Boolean'Pos (P_Member);
   begin
      Runtime.Call (Set_Enable_Depth_Range_Bind, "RDPipelineDepthStencilState", "set_enable_depth_range", 2586408642,
         Runtime.Not_Null (Godot.Handle (Self)), [P_Member_Argument'Address], System.Null_Address);
   end Set_Enable_Depth_Range;

   Get_Enable_Depth_Range_Bind : Runtime.Method_Cache;

   function Get_Enable_Depth_Range
     (Self : Godot.RDPipelineDepthStencilState.RDPipelineDepthStencilState) return Boolean is
      Result : aliased Interfaces.Unsigned_8 := 0;
   begin
      Runtime.Call (Get_Enable_Depth_Range_Bind, "RDPipelineDepthStencilState", "get_enable_depth_range", 36873697,
         Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, Result'Address);
      return Result /= 0;
   end Get_Enable_Depth_Range;

   Set_Depth_Range_Min_Bind : Runtime.Method_Cache;

   procedure Set_Depth_Range_Min
     (Self     : Godot.RDPipelineDepthStencilState.RDPipelineDepthStencilState;
      P_Member : Float) is
      P_Member_Argument : aliased constant Long_Float := Long_Float (P_Member);
   begin
      Runtime.Call (Set_Depth_Range_Min_Bind, "RDPipelineDepthStencilState", "set_depth_range_min", 373806689,
         Runtime.Not_Null (Godot.Handle (Self)), [P_Member_Argument'Address], System.Null_Address);
   end Set_Depth_Range_Min;

   Get_Depth_Range_Min_Bind : Runtime.Method_Cache;

   function Get_Depth_Range_Min (Self : Godot.RDPipelineDepthStencilState.RDPipelineDepthStencilState) return Float is
      Result : aliased Long_Float := 0.0;
   begin
      Runtime.Call (Get_Depth_Range_Min_Bind, "RDPipelineDepthStencilState", "get_depth_range_min", 1740695150,
         Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, Result'Address);
      return Float (Result);
   end Get_Depth_Range_Min;

   Set_Depth_Range_Max_Bind : Runtime.Method_Cache;

   procedure Set_Depth_Range_Max
     (Self     : Godot.RDPipelineDepthStencilState.RDPipelineDepthStencilState;
      P_Member : Float) is
      P_Member_Argument : aliased constant Long_Float := Long_Float (P_Member);
   begin
      Runtime.Call (Set_Depth_Range_Max_Bind, "RDPipelineDepthStencilState", "set_depth_range_max", 373806689,
         Runtime.Not_Null (Godot.Handle (Self)), [P_Member_Argument'Address], System.Null_Address);
   end Set_Depth_Range_Max;

   Get_Depth_Range_Max_Bind : Runtime.Method_Cache;

   function Get_Depth_Range_Max (Self : Godot.RDPipelineDepthStencilState.RDPipelineDepthStencilState) return Float is
      Result : aliased Long_Float := 0.0;
   begin
      Runtime.Call (Get_Depth_Range_Max_Bind, "RDPipelineDepthStencilState", "get_depth_range_max", 1740695150,
         Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, Result'Address);
      return Float (Result);
   end Get_Depth_Range_Max;

   Set_Enable_Stencil_Bind : Runtime.Method_Cache;

   procedure Set_Enable_Stencil
     (Self     : Godot.RDPipelineDepthStencilState.RDPipelineDepthStencilState;
      P_Member : Boolean) is
      P_Member_Argument : aliased constant Interfaces.Unsigned_8 := Boolean'Pos (P_Member);
   begin
      Runtime.Call (Set_Enable_Stencil_Bind, "RDPipelineDepthStencilState", "set_enable_stencil", 2586408642,
         Runtime.Not_Null (Godot.Handle (Self)), [P_Member_Argument'Address], System.Null_Address);
   end Set_Enable_Stencil;

   Get_Enable_Stencil_Bind : Runtime.Method_Cache;

   function Get_Enable_Stencil (Self : Godot.RDPipelineDepthStencilState.RDPipelineDepthStencilState) return Boolean is
      Result : aliased Interfaces.Unsigned_8 := 0;
   begin
      Runtime.Call (Get_Enable_Stencil_Bind, "RDPipelineDepthStencilState", "get_enable_stencil", 36873697,
         Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, Result'Address);
      return Result /= 0;
   end Get_Enable_Stencil;

   Set_Front_Op_Fail_Bind : Runtime.Method_Cache;

   procedure Set_Front_Op_Fail
     (Self     : Godot.RDPipelineDepthStencilState.RDPipelineDepthStencilState;
      P_Member : Godot.RenderingDevice.StencilOperation) is
      P_Member_Argument : aliased constant Interfaces.Integer_64 :=
        Godot.RenderingDevice.StencilOperation'Enum_Rep (P_Member);
   begin
      Runtime.Call (Set_Front_Op_Fail_Bind, "RDPipelineDepthStencilState", "set_front_op_fail", 2092799566,
         Runtime.Not_Null (Godot.Handle (Self)), [P_Member_Argument'Address], System.Null_Address);
   end Set_Front_Op_Fail;

   Get_Front_Op_Fail_Bind : Runtime.Method_Cache;

   function Get_Front_Op_Fail
     (Self : Godot.RDPipelineDepthStencilState.RDPipelineDepthStencilState)
     return Godot.RenderingDevice.StencilOperation is
      Result : aliased Interfaces.Integer_64 := 0;
   begin
      Runtime.Call (Get_Front_Op_Fail_Bind, "RDPipelineDepthStencilState", "get_front_op_fail", 1714732389,
         Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, Result'Address);
      return Godot.RenderingDevice.StencilOperation'Enum_Val (Result);
   end Get_Front_Op_Fail;

   Set_Front_Op_Pass_Bind : Runtime.Method_Cache;

   procedure Set_Front_Op_Pass
     (Self     : Godot.RDPipelineDepthStencilState.RDPipelineDepthStencilState;
      P_Member : Godot.RenderingDevice.StencilOperation) is
      P_Member_Argument : aliased constant Interfaces.Integer_64 :=
        Godot.RenderingDevice.StencilOperation'Enum_Rep (P_Member);
   begin
      Runtime.Call (Set_Front_Op_Pass_Bind, "RDPipelineDepthStencilState", "set_front_op_pass", 2092799566,
         Runtime.Not_Null (Godot.Handle (Self)), [P_Member_Argument'Address], System.Null_Address);
   end Set_Front_Op_Pass;

   Get_Front_Op_Pass_Bind : Runtime.Method_Cache;

   function Get_Front_Op_Pass
     (Self : Godot.RDPipelineDepthStencilState.RDPipelineDepthStencilState)
     return Godot.RenderingDevice.StencilOperation is
      Result : aliased Interfaces.Integer_64 := 0;
   begin
      Runtime.Call (Get_Front_Op_Pass_Bind, "RDPipelineDepthStencilState", "get_front_op_pass", 1714732389,
         Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, Result'Address);
      return Godot.RenderingDevice.StencilOperation'Enum_Val (Result);
   end Get_Front_Op_Pass;

   Set_Front_Op_Depth_Fail_Bind : Runtime.Method_Cache;

   procedure Set_Front_Op_Depth_Fail
     (Self     : Godot.RDPipelineDepthStencilState.RDPipelineDepthStencilState;
      P_Member : Godot.RenderingDevice.StencilOperation) is
      P_Member_Argument : aliased constant Interfaces.Integer_64 :=
        Godot.RenderingDevice.StencilOperation'Enum_Rep (P_Member);
   begin
      Runtime.Call (Set_Front_Op_Depth_Fail_Bind, "RDPipelineDepthStencilState", "set_front_op_depth_fail",
         2092799566, Runtime.Not_Null (Godot.Handle (Self)), [P_Member_Argument'Address], System.Null_Address);
   end Set_Front_Op_Depth_Fail;

   Get_Front_Op_Depth_Fail_Bind : Runtime.Method_Cache;

   function Get_Front_Op_Depth_Fail
     (Self : Godot.RDPipelineDepthStencilState.RDPipelineDepthStencilState)
     return Godot.RenderingDevice.StencilOperation is
      Result : aliased Interfaces.Integer_64 := 0;
   begin
      Runtime.Call (Get_Front_Op_Depth_Fail_Bind, "RDPipelineDepthStencilState", "get_front_op_depth_fail",
         1714732389, Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, Result'Address);
      return Godot.RenderingDevice.StencilOperation'Enum_Val (Result);
   end Get_Front_Op_Depth_Fail;

   Set_Front_Op_Compare_Bind : Runtime.Method_Cache;

   procedure Set_Front_Op_Compare
     (Self     : Godot.RDPipelineDepthStencilState.RDPipelineDepthStencilState;
      P_Member : Godot.RenderingDevice.CompareOperator) is
      P_Member_Argument : aliased constant Interfaces.Integer_64 :=
        Godot.RenderingDevice.CompareOperator'Enum_Rep (P_Member);
   begin
      Runtime.Call (Set_Front_Op_Compare_Bind, "RDPipelineDepthStencilState", "set_front_op_compare", 2573711505,
         Runtime.Not_Null (Godot.Handle (Self)), [P_Member_Argument'Address], System.Null_Address);
   end Set_Front_Op_Compare;

   Get_Front_Op_Compare_Bind : Runtime.Method_Cache;

   function Get_Front_Op_Compare
     (Self : Godot.RDPipelineDepthStencilState.RDPipelineDepthStencilState)
     return Godot.RenderingDevice.CompareOperator is
      Result : aliased Interfaces.Integer_64 := 0;
   begin
      Runtime.Call (Get_Front_Op_Compare_Bind, "RDPipelineDepthStencilState", "get_front_op_compare", 269730778,
         Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, Result'Address);
      return Godot.RenderingDevice.CompareOperator'Enum_Val (Result);
   end Get_Front_Op_Compare;

   Set_Front_Op_Compare_Mask_Bind : Runtime.Method_Cache;

   procedure Set_Front_Op_Compare_Mask
     (Self     : Godot.RDPipelineDepthStencilState.RDPipelineDepthStencilState;
      P_Member : Interfaces.Unsigned_32) is
      P_Member_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (P_Member);
   begin
      Runtime.Call (Set_Front_Op_Compare_Mask_Bind, "RDPipelineDepthStencilState", "set_front_op_compare_mask",
         1286410249, Runtime.Not_Null (Godot.Handle (Self)), [P_Member_Argument'Address], System.Null_Address);
   end Set_Front_Op_Compare_Mask;

   Get_Front_Op_Compare_Mask_Bind : Runtime.Method_Cache;

   function Get_Front_Op_Compare_Mask
     (Self : Godot.RDPipelineDepthStencilState.RDPipelineDepthStencilState) return Interfaces.Unsigned_32 is
      Result : aliased Interfaces.Integer_64 := 0;
   begin
      Runtime.Call (Get_Front_Op_Compare_Mask_Bind, "RDPipelineDepthStencilState", "get_front_op_compare_mask",
         3905245786, Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, Result'Address);
      return Interfaces.Unsigned_32 (Result);
   end Get_Front_Op_Compare_Mask;

   Set_Front_Op_Write_Mask_Bind : Runtime.Method_Cache;

   procedure Set_Front_Op_Write_Mask
     (Self     : Godot.RDPipelineDepthStencilState.RDPipelineDepthStencilState;
      P_Member : Interfaces.Unsigned_32) is
      P_Member_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (P_Member);
   begin
      Runtime.Call (Set_Front_Op_Write_Mask_Bind, "RDPipelineDepthStencilState", "set_front_op_write_mask",
         1286410249, Runtime.Not_Null (Godot.Handle (Self)), [P_Member_Argument'Address], System.Null_Address);
   end Set_Front_Op_Write_Mask;

   Get_Front_Op_Write_Mask_Bind : Runtime.Method_Cache;

   function Get_Front_Op_Write_Mask
     (Self : Godot.RDPipelineDepthStencilState.RDPipelineDepthStencilState) return Interfaces.Unsigned_32 is
      Result : aliased Interfaces.Integer_64 := 0;
   begin
      Runtime.Call (Get_Front_Op_Write_Mask_Bind, "RDPipelineDepthStencilState", "get_front_op_write_mask",
         3905245786, Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, Result'Address);
      return Interfaces.Unsigned_32 (Result);
   end Get_Front_Op_Write_Mask;

   Set_Front_Op_Reference_Bind : Runtime.Method_Cache;

   procedure Set_Front_Op_Reference
     (Self     : Godot.RDPipelineDepthStencilState.RDPipelineDepthStencilState;
      P_Member : Interfaces.Unsigned_32) is
      P_Member_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (P_Member);
   begin
      Runtime.Call (Set_Front_Op_Reference_Bind, "RDPipelineDepthStencilState", "set_front_op_reference", 1286410249,
         Runtime.Not_Null (Godot.Handle (Self)), [P_Member_Argument'Address], System.Null_Address);
   end Set_Front_Op_Reference;

   Get_Front_Op_Reference_Bind : Runtime.Method_Cache;

   function Get_Front_Op_Reference
     (Self : Godot.RDPipelineDepthStencilState.RDPipelineDepthStencilState) return Interfaces.Unsigned_32 is
      Result : aliased Interfaces.Integer_64 := 0;
   begin
      Runtime.Call (Get_Front_Op_Reference_Bind, "RDPipelineDepthStencilState", "get_front_op_reference", 3905245786,
         Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, Result'Address);
      return Interfaces.Unsigned_32 (Result);
   end Get_Front_Op_Reference;

   Set_Back_Op_Fail_Bind : Runtime.Method_Cache;

   procedure Set_Back_Op_Fail
     (Self     : Godot.RDPipelineDepthStencilState.RDPipelineDepthStencilState;
      P_Member : Godot.RenderingDevice.StencilOperation) is
      P_Member_Argument : aliased constant Interfaces.Integer_64 :=
        Godot.RenderingDevice.StencilOperation'Enum_Rep (P_Member);
   begin
      Runtime.Call (Set_Back_Op_Fail_Bind, "RDPipelineDepthStencilState", "set_back_op_fail", 2092799566,
         Runtime.Not_Null (Godot.Handle (Self)), [P_Member_Argument'Address], System.Null_Address);
   end Set_Back_Op_Fail;

   Get_Back_Op_Fail_Bind : Runtime.Method_Cache;

   function Get_Back_Op_Fail
     (Self : Godot.RDPipelineDepthStencilState.RDPipelineDepthStencilState)
     return Godot.RenderingDevice.StencilOperation is
      Result : aliased Interfaces.Integer_64 := 0;
   begin
      Runtime.Call (Get_Back_Op_Fail_Bind, "RDPipelineDepthStencilState", "get_back_op_fail", 1714732389,
         Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, Result'Address);
      return Godot.RenderingDevice.StencilOperation'Enum_Val (Result);
   end Get_Back_Op_Fail;

   Set_Back_Op_Pass_Bind : Runtime.Method_Cache;

   procedure Set_Back_Op_Pass
     (Self     : Godot.RDPipelineDepthStencilState.RDPipelineDepthStencilState;
      P_Member : Godot.RenderingDevice.StencilOperation) is
      P_Member_Argument : aliased constant Interfaces.Integer_64 :=
        Godot.RenderingDevice.StencilOperation'Enum_Rep (P_Member);
   begin
      Runtime.Call (Set_Back_Op_Pass_Bind, "RDPipelineDepthStencilState", "set_back_op_pass", 2092799566,
         Runtime.Not_Null (Godot.Handle (Self)), [P_Member_Argument'Address], System.Null_Address);
   end Set_Back_Op_Pass;

   Get_Back_Op_Pass_Bind : Runtime.Method_Cache;

   function Get_Back_Op_Pass
     (Self : Godot.RDPipelineDepthStencilState.RDPipelineDepthStencilState)
     return Godot.RenderingDevice.StencilOperation is
      Result : aliased Interfaces.Integer_64 := 0;
   begin
      Runtime.Call (Get_Back_Op_Pass_Bind, "RDPipelineDepthStencilState", "get_back_op_pass", 1714732389,
         Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, Result'Address);
      return Godot.RenderingDevice.StencilOperation'Enum_Val (Result);
   end Get_Back_Op_Pass;

   Set_Back_Op_Depth_Fail_Bind : Runtime.Method_Cache;

   procedure Set_Back_Op_Depth_Fail
     (Self     : Godot.RDPipelineDepthStencilState.RDPipelineDepthStencilState;
      P_Member : Godot.RenderingDevice.StencilOperation) is
      P_Member_Argument : aliased constant Interfaces.Integer_64 :=
        Godot.RenderingDevice.StencilOperation'Enum_Rep (P_Member);
   begin
      Runtime.Call (Set_Back_Op_Depth_Fail_Bind, "RDPipelineDepthStencilState", "set_back_op_depth_fail", 2092799566,
         Runtime.Not_Null (Godot.Handle (Self)), [P_Member_Argument'Address], System.Null_Address);
   end Set_Back_Op_Depth_Fail;

   Get_Back_Op_Depth_Fail_Bind : Runtime.Method_Cache;

   function Get_Back_Op_Depth_Fail
     (Self : Godot.RDPipelineDepthStencilState.RDPipelineDepthStencilState)
     return Godot.RenderingDevice.StencilOperation is
      Result : aliased Interfaces.Integer_64 := 0;
   begin
      Runtime.Call (Get_Back_Op_Depth_Fail_Bind, "RDPipelineDepthStencilState", "get_back_op_depth_fail", 1714732389,
         Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, Result'Address);
      return Godot.RenderingDevice.StencilOperation'Enum_Val (Result);
   end Get_Back_Op_Depth_Fail;

   Set_Back_Op_Compare_Bind : Runtime.Method_Cache;

   procedure Set_Back_Op_Compare
     (Self     : Godot.RDPipelineDepthStencilState.RDPipelineDepthStencilState;
      P_Member : Godot.RenderingDevice.CompareOperator) is
      P_Member_Argument : aliased constant Interfaces.Integer_64 :=
        Godot.RenderingDevice.CompareOperator'Enum_Rep (P_Member);
   begin
      Runtime.Call (Set_Back_Op_Compare_Bind, "RDPipelineDepthStencilState", "set_back_op_compare", 2573711505,
         Runtime.Not_Null (Godot.Handle (Self)), [P_Member_Argument'Address], System.Null_Address);
   end Set_Back_Op_Compare;

   Get_Back_Op_Compare_Bind : Runtime.Method_Cache;

   function Get_Back_Op_Compare
     (Self : Godot.RDPipelineDepthStencilState.RDPipelineDepthStencilState)
     return Godot.RenderingDevice.CompareOperator is
      Result : aliased Interfaces.Integer_64 := 0;
   begin
      Runtime.Call (Get_Back_Op_Compare_Bind, "RDPipelineDepthStencilState", "get_back_op_compare", 269730778,
         Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, Result'Address);
      return Godot.RenderingDevice.CompareOperator'Enum_Val (Result);
   end Get_Back_Op_Compare;

   Set_Back_Op_Compare_Mask_Bind : Runtime.Method_Cache;

   procedure Set_Back_Op_Compare_Mask
     (Self     : Godot.RDPipelineDepthStencilState.RDPipelineDepthStencilState;
      P_Member : Interfaces.Unsigned_32) is
      P_Member_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (P_Member);
   begin
      Runtime.Call (Set_Back_Op_Compare_Mask_Bind, "RDPipelineDepthStencilState", "set_back_op_compare_mask",
         1286410249, Runtime.Not_Null (Godot.Handle (Self)), [P_Member_Argument'Address], System.Null_Address);
   end Set_Back_Op_Compare_Mask;

   Get_Back_Op_Compare_Mask_Bind : Runtime.Method_Cache;

   function Get_Back_Op_Compare_Mask
     (Self : Godot.RDPipelineDepthStencilState.RDPipelineDepthStencilState) return Interfaces.Unsigned_32 is
      Result : aliased Interfaces.Integer_64 := 0;
   begin
      Runtime.Call (Get_Back_Op_Compare_Mask_Bind, "RDPipelineDepthStencilState", "get_back_op_compare_mask",
         3905245786, Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, Result'Address);
      return Interfaces.Unsigned_32 (Result);
   end Get_Back_Op_Compare_Mask;

   Set_Back_Op_Write_Mask_Bind : Runtime.Method_Cache;

   procedure Set_Back_Op_Write_Mask
     (Self     : Godot.RDPipelineDepthStencilState.RDPipelineDepthStencilState;
      P_Member : Interfaces.Unsigned_32) is
      P_Member_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (P_Member);
   begin
      Runtime.Call (Set_Back_Op_Write_Mask_Bind, "RDPipelineDepthStencilState", "set_back_op_write_mask", 1286410249,
         Runtime.Not_Null (Godot.Handle (Self)), [P_Member_Argument'Address], System.Null_Address);
   end Set_Back_Op_Write_Mask;

   Get_Back_Op_Write_Mask_Bind : Runtime.Method_Cache;

   function Get_Back_Op_Write_Mask
     (Self : Godot.RDPipelineDepthStencilState.RDPipelineDepthStencilState) return Interfaces.Unsigned_32 is
      Result : aliased Interfaces.Integer_64 := 0;
   begin
      Runtime.Call (Get_Back_Op_Write_Mask_Bind, "RDPipelineDepthStencilState", "get_back_op_write_mask", 3905245786,
         Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, Result'Address);
      return Interfaces.Unsigned_32 (Result);
   end Get_Back_Op_Write_Mask;

   Set_Back_Op_Reference_Bind : Runtime.Method_Cache;

   procedure Set_Back_Op_Reference
     (Self     : Godot.RDPipelineDepthStencilState.RDPipelineDepthStencilState;
      P_Member : Interfaces.Unsigned_32) is
      P_Member_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (P_Member);
   begin
      Runtime.Call (Set_Back_Op_Reference_Bind, "RDPipelineDepthStencilState", "set_back_op_reference", 1286410249,
         Runtime.Not_Null (Godot.Handle (Self)), [P_Member_Argument'Address], System.Null_Address);
   end Set_Back_Op_Reference;

   Get_Back_Op_Reference_Bind : Runtime.Method_Cache;

   function Get_Back_Op_Reference
     (Self : Godot.RDPipelineDepthStencilState.RDPipelineDepthStencilState) return Interfaces.Unsigned_32 is
      Result : aliased Interfaces.Integer_64 := 0;
   begin
      Runtime.Call (Get_Back_Op_Reference_Bind, "RDPipelineDepthStencilState", "get_back_op_reference", 3905245786,
         Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, Result'Address);
      return Interfaces.Unsigned_32 (Result);
   end Get_Back_Op_Reference;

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


      procedure Register is
      begin
         Class := Registry.New_Class (Name, "RDPipelineDepthStencilState", New_Instance'Unrestricted_Access,
           Free_Instance'Unrestricted_Access, Runs_In_Editor);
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
      Runtime.Register_Class ("RDPipelineDepthStencilState",
        Godot.RDPipelineDepthStencilState.RDPipelineDepthStencilState'Tag, Make'Access, Counted => True);
   end Register;

begin
   Register;
end Godot.RDPipelineDepthStencilState;
