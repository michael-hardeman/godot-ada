--  GENERATED from extension_api.json by tools/generate.py. DO NOT EDIT.
--  Regenerate with: make generate

with Godot.RenderingDevice;
with Godot.Runtime;
with System;
with Ada.Unchecked_Deallocation;
with System.Address_To_Access_Conversions;
with Godot.Registry;

package body Godot.RDPipelineRasterizationState is

   pragma Warnings (Off, "use clause for type*");
   use type Interfaces.Integer_64;
   use type Interfaces.Unsigned_8;
   pragma Warnings (On, "use clause for type*");

   function Make (Handle : System.Address; Counted : Boolean) return Godot.Wrapper'Class is
   begin
      return Result : Godot.RDPipelineRasterizationState.RDPipelineRasterizationState do
         Godot.Wrapper (Result).Handle := Handle;
         Godot.Wrapper (Result).Counted := Counted;
      end return;
   end Make;

   function Create return RDPipelineRasterizationState'Class is
   begin
      return RDPipelineRasterizationState'Class (Runtime.Construct_Object ("RDPipelineRasterizationState",
        RDPipelineRasterizationState'Tag, Counted => True));
   end Create;

   Set_Enable_Depth_Clamp_Bind : Runtime.Method_Cache;

   procedure Set_Enable_Depth_Clamp
     (Self     : Godot.RDPipelineRasterizationState.RDPipelineRasterizationState;
      P_Member : Boolean) is
      P_Member_Argument : aliased constant Interfaces.Unsigned_8 := Boolean'Pos (P_Member);
   begin
      Runtime.Call (Set_Enable_Depth_Clamp_Bind, "RDPipelineRasterizationState", "set_enable_depth_clamp", 2586408642,
         Godot.Handle (Self), [P_Member_Argument'Address], System.Null_Address);
   end Set_Enable_Depth_Clamp;

   Get_Enable_Depth_Clamp_Bind : Runtime.Method_Cache;

   function Get_Enable_Depth_Clamp
     (Self : Godot.RDPipelineRasterizationState.RDPipelineRasterizationState) return Boolean is
      Result : aliased Interfaces.Unsigned_8 := 0;
   begin
      Runtime.Call (Get_Enable_Depth_Clamp_Bind, "RDPipelineRasterizationState", "get_enable_depth_clamp", 36873697,
         Godot.Handle (Self), Runtime.NO_ARGUMENTS, Result'Address);
      return Result /= 0;
   end Get_Enable_Depth_Clamp;

   Set_Discard_Primitives_Bind : Runtime.Method_Cache;

   procedure Set_Discard_Primitives
     (Self     : Godot.RDPipelineRasterizationState.RDPipelineRasterizationState;
      P_Member : Boolean) is
      P_Member_Argument : aliased constant Interfaces.Unsigned_8 := Boolean'Pos (P_Member);
   begin
      Runtime.Call (Set_Discard_Primitives_Bind, "RDPipelineRasterizationState", "set_discard_primitives", 2586408642,
         Godot.Handle (Self), [P_Member_Argument'Address], System.Null_Address);
   end Set_Discard_Primitives;

   Get_Discard_Primitives_Bind : Runtime.Method_Cache;

   function Get_Discard_Primitives
     (Self : Godot.RDPipelineRasterizationState.RDPipelineRasterizationState) return Boolean is
      Result : aliased Interfaces.Unsigned_8 := 0;
   begin
      Runtime.Call (Get_Discard_Primitives_Bind, "RDPipelineRasterizationState", "get_discard_primitives", 36873697,
         Godot.Handle (Self), Runtime.NO_ARGUMENTS, Result'Address);
      return Result /= 0;
   end Get_Discard_Primitives;

   Set_Wireframe_Bind : Runtime.Method_Cache;

   procedure Set_Wireframe
     (Self     : Godot.RDPipelineRasterizationState.RDPipelineRasterizationState;
      P_Member : Boolean) is
      P_Member_Argument : aliased constant Interfaces.Unsigned_8 := Boolean'Pos (P_Member);
   begin
      Runtime.Call (Set_Wireframe_Bind, "RDPipelineRasterizationState", "set_wireframe", 2586408642,
         Godot.Handle (Self), [P_Member_Argument'Address], System.Null_Address);
   end Set_Wireframe;

   Get_Wireframe_Bind : Runtime.Method_Cache;

   function Get_Wireframe (Self : Godot.RDPipelineRasterizationState.RDPipelineRasterizationState) return Boolean is
      Result : aliased Interfaces.Unsigned_8 := 0;
   begin
      Runtime.Call (Get_Wireframe_Bind, "RDPipelineRasterizationState", "get_wireframe", 36873697,
         Godot.Handle (Self), Runtime.NO_ARGUMENTS, Result'Address);
      return Result /= 0;
   end Get_Wireframe;

   Set_Cull_Mode_Bind : Runtime.Method_Cache;

   procedure Set_Cull_Mode
     (Self     : Godot.RDPipelineRasterizationState.RDPipelineRasterizationState;
      P_Member : Godot.RenderingDevice.PolygonCullMode) is
      P_Member_Argument : aliased constant Interfaces.Integer_64 :=
        Godot.RenderingDevice.PolygonCullMode'Enum_Rep (P_Member);
   begin
      Runtime.Call (Set_Cull_Mode_Bind, "RDPipelineRasterizationState", "set_cull_mode", 2662586502,
         Godot.Handle (Self), [P_Member_Argument'Address], System.Null_Address);
   end Set_Cull_Mode;

   Get_Cull_Mode_Bind : Runtime.Method_Cache;

   function Get_Cull_Mode
     (Self : Godot.RDPipelineRasterizationState.RDPipelineRasterizationState)
     return Godot.RenderingDevice.PolygonCullMode is
      Result : aliased Interfaces.Integer_64 := 0;
   begin
      Runtime.Call (Get_Cull_Mode_Bind, "RDPipelineRasterizationState", "get_cull_mode", 2192484313,
         Godot.Handle (Self), Runtime.NO_ARGUMENTS, Result'Address);
      return Godot.RenderingDevice.PolygonCullMode'Enum_Val (Result);
   end Get_Cull_Mode;

   Set_Front_Face_Bind : Runtime.Method_Cache;

   procedure Set_Front_Face
     (Self     : Godot.RDPipelineRasterizationState.RDPipelineRasterizationState;
      P_Member : Godot.RenderingDevice.PolygonFrontFace) is
      P_Member_Argument : aliased constant Interfaces.Integer_64 :=
        Godot.RenderingDevice.PolygonFrontFace'Enum_Rep (P_Member);
   begin
      Runtime.Call (Set_Front_Face_Bind, "RDPipelineRasterizationState", "set_front_face", 2637251213,
         Godot.Handle (Self), [P_Member_Argument'Address], System.Null_Address);
   end Set_Front_Face;

   Get_Front_Face_Bind : Runtime.Method_Cache;

   function Get_Front_Face
     (Self : Godot.RDPipelineRasterizationState.RDPipelineRasterizationState)
     return Godot.RenderingDevice.PolygonFrontFace is
      Result : aliased Interfaces.Integer_64 := 0;
   begin
      Runtime.Call (Get_Front_Face_Bind, "RDPipelineRasterizationState", "get_front_face", 708793786,
         Godot.Handle (Self), Runtime.NO_ARGUMENTS, Result'Address);
      return Godot.RenderingDevice.PolygonFrontFace'Enum_Val (Result);
   end Get_Front_Face;

   Set_Depth_Bias_Enabled_Bind : Runtime.Method_Cache;

   procedure Set_Depth_Bias_Enabled
     (Self     : Godot.RDPipelineRasterizationState.RDPipelineRasterizationState;
      P_Member : Boolean) is
      P_Member_Argument : aliased constant Interfaces.Unsigned_8 := Boolean'Pos (P_Member);
   begin
      Runtime.Call (Set_Depth_Bias_Enabled_Bind, "RDPipelineRasterizationState", "set_depth_bias_enabled", 2586408642,
         Godot.Handle (Self), [P_Member_Argument'Address], System.Null_Address);
   end Set_Depth_Bias_Enabled;

   Get_Depth_Bias_Enabled_Bind : Runtime.Method_Cache;

   function Get_Depth_Bias_Enabled
     (Self : Godot.RDPipelineRasterizationState.RDPipelineRasterizationState) return Boolean is
      Result : aliased Interfaces.Unsigned_8 := 0;
   begin
      Runtime.Call (Get_Depth_Bias_Enabled_Bind, "RDPipelineRasterizationState", "get_depth_bias_enabled", 36873697,
         Godot.Handle (Self), Runtime.NO_ARGUMENTS, Result'Address);
      return Result /= 0;
   end Get_Depth_Bias_Enabled;

   Set_Depth_Bias_Constant_Factor_Bind : Runtime.Method_Cache;

   procedure Set_Depth_Bias_Constant_Factor
     (Self     : Godot.RDPipelineRasterizationState.RDPipelineRasterizationState;
      P_Member : Float) is
      P_Member_Argument : aliased constant Long_Float := Long_Float (P_Member);
   begin
      Runtime.Call (Set_Depth_Bias_Constant_Factor_Bind, "RDPipelineRasterizationState",
         "set_depth_bias_constant_factor", 373806689, Godot.Handle (Self), [P_Member_Argument'Address],
         System.Null_Address);
   end Set_Depth_Bias_Constant_Factor;

   Get_Depth_Bias_Constant_Factor_Bind : Runtime.Method_Cache;

   function Get_Depth_Bias_Constant_Factor
     (Self : Godot.RDPipelineRasterizationState.RDPipelineRasterizationState) return Float is
      Result : aliased Long_Float := 0.0;
   begin
      Runtime.Call (Get_Depth_Bias_Constant_Factor_Bind, "RDPipelineRasterizationState",
         "get_depth_bias_constant_factor", 1740695150, Godot.Handle (Self), Runtime.NO_ARGUMENTS, Result'Address);
      return Float (Result);
   end Get_Depth_Bias_Constant_Factor;

   Set_Depth_Bias_Clamp_Bind : Runtime.Method_Cache;

   procedure Set_Depth_Bias_Clamp
     (Self     : Godot.RDPipelineRasterizationState.RDPipelineRasterizationState;
      P_Member : Float) is
      P_Member_Argument : aliased constant Long_Float := Long_Float (P_Member);
   begin
      Runtime.Call (Set_Depth_Bias_Clamp_Bind, "RDPipelineRasterizationState", "set_depth_bias_clamp", 373806689,
         Godot.Handle (Self), [P_Member_Argument'Address], System.Null_Address);
   end Set_Depth_Bias_Clamp;

   Get_Depth_Bias_Clamp_Bind : Runtime.Method_Cache;

   function Get_Depth_Bias_Clamp
     (Self : Godot.RDPipelineRasterizationState.RDPipelineRasterizationState) return Float is
      Result : aliased Long_Float := 0.0;
   begin
      Runtime.Call (Get_Depth_Bias_Clamp_Bind, "RDPipelineRasterizationState", "get_depth_bias_clamp", 1740695150,
         Godot.Handle (Self), Runtime.NO_ARGUMENTS, Result'Address);
      return Float (Result);
   end Get_Depth_Bias_Clamp;

   Set_Depth_Bias_Slope_Factor_Bind : Runtime.Method_Cache;

   procedure Set_Depth_Bias_Slope_Factor
     (Self     : Godot.RDPipelineRasterizationState.RDPipelineRasterizationState;
      P_Member : Float) is
      P_Member_Argument : aliased constant Long_Float := Long_Float (P_Member);
   begin
      Runtime.Call (Set_Depth_Bias_Slope_Factor_Bind, "RDPipelineRasterizationState", "set_depth_bias_slope_factor",
         373806689, Godot.Handle (Self), [P_Member_Argument'Address], System.Null_Address);
   end Set_Depth_Bias_Slope_Factor;

   Get_Depth_Bias_Slope_Factor_Bind : Runtime.Method_Cache;

   function Get_Depth_Bias_Slope_Factor
     (Self : Godot.RDPipelineRasterizationState.RDPipelineRasterizationState) return Float is
      Result : aliased Long_Float := 0.0;
   begin
      Runtime.Call (Get_Depth_Bias_Slope_Factor_Bind, "RDPipelineRasterizationState", "get_depth_bias_slope_factor",
         1740695150, Godot.Handle (Self), Runtime.NO_ARGUMENTS, Result'Address);
      return Float (Result);
   end Get_Depth_Bias_Slope_Factor;

   Set_Line_Width_Bind : Runtime.Method_Cache;

   procedure Set_Line_Width
     (Self     : Godot.RDPipelineRasterizationState.RDPipelineRasterizationState;
      P_Member : Float) is
      P_Member_Argument : aliased constant Long_Float := Long_Float (P_Member);
   begin
      Runtime.Call (Set_Line_Width_Bind, "RDPipelineRasterizationState", "set_line_width", 373806689,
         Godot.Handle (Self), [P_Member_Argument'Address], System.Null_Address);
   end Set_Line_Width;

   Get_Line_Width_Bind : Runtime.Method_Cache;

   function Get_Line_Width (Self : Godot.RDPipelineRasterizationState.RDPipelineRasterizationState) return Float is
      Result : aliased Long_Float := 0.0;
   begin
      Runtime.Call (Get_Line_Width_Bind, "RDPipelineRasterizationState", "get_line_width", 1740695150,
         Godot.Handle (Self), Runtime.NO_ARGUMENTS, Result'Address);
      return Float (Result);
   end Get_Line_Width;

   Set_Patch_Control_Points_Bind : Runtime.Method_Cache;

   procedure Set_Patch_Control_Points
     (Self     : Godot.RDPipelineRasterizationState.RDPipelineRasterizationState;
      P_Member : Interfaces.Unsigned_32) is
      P_Member_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (P_Member);
   begin
      Runtime.Call (Set_Patch_Control_Points_Bind, "RDPipelineRasterizationState", "set_patch_control_points",
         1286410249, Godot.Handle (Self), [P_Member_Argument'Address], System.Null_Address);
   end Set_Patch_Control_Points;

   Get_Patch_Control_Points_Bind : Runtime.Method_Cache;

   function Get_Patch_Control_Points
     (Self : Godot.RDPipelineRasterizationState.RDPipelineRasterizationState) return Interfaces.Unsigned_32 is
      Result : aliased Interfaces.Integer_64 := 0;
   begin
      Runtime.Call (Get_Patch_Control_Points_Bind, "RDPipelineRasterizationState", "get_patch_control_points",
         3905245786, Godot.Handle (Self), Runtime.NO_ARGUMENTS, Result'Address);
      return Interfaces.Unsigned_32 (Result);
   end Get_Patch_Control_Points;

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


      procedure Register is
      begin
         Class := Registry.New_Class (Name, "RDPipelineRasterizationState", New_Instance'Unrestricted_Access,
           Free_Instance'Unrestricted_Access, Runs_In_Editor);
         Registry.Register (Class);
      end Register;

      function Get (Item : Godot.Wrapper'Class) return access Extended is
        (Conversions.To_Pointer (Registry.Instance_Of (Godot.Handle (Item), Class)));

   end Extension;

   procedure Register is
   begin
      Runtime.Register_Class ("RDPipelineRasterizationState",
        Godot.RDPipelineRasterizationState.RDPipelineRasterizationState'Tag, Make'Access);
   end Register;

begin
   Register;
end Godot.RDPipelineRasterizationState;
