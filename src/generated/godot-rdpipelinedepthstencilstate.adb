--  GENERATED from extension_api.json by tools/generate.py. DO NOT EDIT.
--  Regenerate with: make generate

with Godot.RenderingDevice;
with Godot.Runtime;
with System;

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


      procedure Register is
      begin
         Shared.Start_Class;
         Shared.Finish_Class;
      end Register;

   end Extension;

   procedure Register is
   begin
      Runtime.Register_Class ("RDPipelineDepthStencilState",
        Godot.RDPipelineDepthStencilState.RDPipelineDepthStencilState'Tag, Make'Access, Counted => True);
   end Register;

begin
   Register;
end Godot.RDPipelineDepthStencilState;
