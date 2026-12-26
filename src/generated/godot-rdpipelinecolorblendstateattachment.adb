--  GENERATED from extension_api.json by tools/generate.py. DO NOT EDIT.
--  Regenerate with: make generate

with Godot.RenderingDevice;
with Godot.Runtime;
with Interfaces;
with System;

package body Godot.RDPipelineColorBlendStateAttachment is

   pragma Warnings (Off, "use clause for type*");
   use type Interfaces.Integer_64;
   use type Interfaces.Unsigned_8;
   pragma Warnings (On, "use clause for type*");

   function Make (Handle : System.Address; Counted : Boolean) return Godot.Wrapper'Class is
   begin
      return Result : Godot.RDPipelineColorBlendStateAttachment.RDPipelineColorBlendStateAttachment do
         Godot.Wrapper (Result).Handle := Handle;
         Godot.Wrapper (Result).Counted := Counted;
      end return;
   end Make;

   function Create return RDPipelineColorBlendStateAttachment'Class is
   begin
      return RDPipelineColorBlendStateAttachment'Class (Runtime.Construct_Object
        ("RDPipelineColorBlendStateAttachment", RDPipelineColorBlendStateAttachment'Tag));
   end Create;

   Set_As_Mix_Bind : Runtime.Method_Cache;

   procedure Set_As_Mix (Self : Godot.RDPipelineColorBlendStateAttachment.RDPipelineColorBlendStateAttachment) is
   begin
      Runtime.Call (Set_As_Mix_Bind, "RDPipelineColorBlendStateAttachment", "set_as_mix", 3218959716,
         Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, System.Null_Address);
   end Set_As_Mix;

   Set_Enable_Blend_Bind : Runtime.Method_Cache;

   procedure Set_Enable_Blend
     (Self     : Godot.RDPipelineColorBlendStateAttachment.RDPipelineColorBlendStateAttachment;
      P_Member : Boolean) is
      P_Member_Argument : aliased constant Interfaces.Unsigned_8 := Boolean'Pos (P_Member);
   begin
      Runtime.Call (Set_Enable_Blend_Bind, "RDPipelineColorBlendStateAttachment", "set_enable_blend", 2586408642,
         Runtime.Not_Null (Godot.Handle (Self)), [P_Member_Argument'Address], System.Null_Address);
   end Set_Enable_Blend;

   Get_Enable_Blend_Bind : Runtime.Method_Cache;

   function Get_Enable_Blend
     (Self : Godot.RDPipelineColorBlendStateAttachment.RDPipelineColorBlendStateAttachment) return Boolean is
      Result : aliased Interfaces.Unsigned_8 := 0;
   begin
      Runtime.Call (Get_Enable_Blend_Bind, "RDPipelineColorBlendStateAttachment", "get_enable_blend", 36873697,
         Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, Result'Address);
      return Result /= 0;
   end Get_Enable_Blend;

   Set_Src_Color_Blend_Factor_Bind : Runtime.Method_Cache;

   procedure Set_Src_Color_Blend_Factor
     (Self     : Godot.RDPipelineColorBlendStateAttachment.RDPipelineColorBlendStateAttachment;
      P_Member : Godot.RenderingDevice.BlendFactor) is
      P_Member_Argument : aliased constant Interfaces.Integer_64 :=
        Godot.RenderingDevice.BlendFactor'Enum_Rep (P_Member);
   begin
      Runtime.Call (Set_Src_Color_Blend_Factor_Bind, "RDPipelineColorBlendStateAttachment",
         "set_src_color_blend_factor", 2251019273, Runtime.Not_Null (Godot.Handle (Self)),
         [P_Member_Argument'Address], System.Null_Address);
   end Set_Src_Color_Blend_Factor;

   Get_Src_Color_Blend_Factor_Bind : Runtime.Method_Cache;

   function Get_Src_Color_Blend_Factor
     (Self : Godot.RDPipelineColorBlendStateAttachment.RDPipelineColorBlendStateAttachment)
     return Godot.RenderingDevice.BlendFactor is
      Result : aliased Interfaces.Integer_64 := 0;
   begin
      Runtime.Call (Get_Src_Color_Blend_Factor_Bind, "RDPipelineColorBlendStateAttachment",
         "get_src_color_blend_factor", 3691288359, Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS,
         Result'Address);
      return Godot.RenderingDevice.BlendFactor'Enum_Val (Result);
   end Get_Src_Color_Blend_Factor;

   Set_Dst_Color_Blend_Factor_Bind : Runtime.Method_Cache;

   procedure Set_Dst_Color_Blend_Factor
     (Self     : Godot.RDPipelineColorBlendStateAttachment.RDPipelineColorBlendStateAttachment;
      P_Member : Godot.RenderingDevice.BlendFactor) is
      P_Member_Argument : aliased constant Interfaces.Integer_64 :=
        Godot.RenderingDevice.BlendFactor'Enum_Rep (P_Member);
   begin
      Runtime.Call (Set_Dst_Color_Blend_Factor_Bind, "RDPipelineColorBlendStateAttachment",
         "set_dst_color_blend_factor", 2251019273, Runtime.Not_Null (Godot.Handle (Self)),
         [P_Member_Argument'Address], System.Null_Address);
   end Set_Dst_Color_Blend_Factor;

   Get_Dst_Color_Blend_Factor_Bind : Runtime.Method_Cache;

   function Get_Dst_Color_Blend_Factor
     (Self : Godot.RDPipelineColorBlendStateAttachment.RDPipelineColorBlendStateAttachment)
     return Godot.RenderingDevice.BlendFactor is
      Result : aliased Interfaces.Integer_64 := 0;
   begin
      Runtime.Call (Get_Dst_Color_Blend_Factor_Bind, "RDPipelineColorBlendStateAttachment",
         "get_dst_color_blend_factor", 3691288359, Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS,
         Result'Address);
      return Godot.RenderingDevice.BlendFactor'Enum_Val (Result);
   end Get_Dst_Color_Blend_Factor;

   Set_Color_Blend_Op_Bind : Runtime.Method_Cache;

   procedure Set_Color_Blend_Op
     (Self     : Godot.RDPipelineColorBlendStateAttachment.RDPipelineColorBlendStateAttachment;
      P_Member : Godot.RenderingDevice.BlendOperation) is
      P_Member_Argument : aliased constant Interfaces.Integer_64 :=
        Godot.RenderingDevice.BlendOperation'Enum_Rep (P_Member);
   begin
      Runtime.Call (Set_Color_Blend_Op_Bind, "RDPipelineColorBlendStateAttachment", "set_color_blend_op", 3073022720,
         Runtime.Not_Null (Godot.Handle (Self)), [P_Member_Argument'Address], System.Null_Address);
   end Set_Color_Blend_Op;

   Get_Color_Blend_Op_Bind : Runtime.Method_Cache;

   function Get_Color_Blend_Op
     (Self : Godot.RDPipelineColorBlendStateAttachment.RDPipelineColorBlendStateAttachment)
     return Godot.RenderingDevice.BlendOperation is
      Result : aliased Interfaces.Integer_64 := 0;
   begin
      Runtime.Call (Get_Color_Blend_Op_Bind, "RDPipelineColorBlendStateAttachment", "get_color_blend_op", 1385093561,
         Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, Result'Address);
      return Godot.RenderingDevice.BlendOperation'Enum_Val (Result);
   end Get_Color_Blend_Op;

   Set_Src_Alpha_Blend_Factor_Bind : Runtime.Method_Cache;

   procedure Set_Src_Alpha_Blend_Factor
     (Self     : Godot.RDPipelineColorBlendStateAttachment.RDPipelineColorBlendStateAttachment;
      P_Member : Godot.RenderingDevice.BlendFactor) is
      P_Member_Argument : aliased constant Interfaces.Integer_64 :=
        Godot.RenderingDevice.BlendFactor'Enum_Rep (P_Member);
   begin
      Runtime.Call (Set_Src_Alpha_Blend_Factor_Bind, "RDPipelineColorBlendStateAttachment",
         "set_src_alpha_blend_factor", 2251019273, Runtime.Not_Null (Godot.Handle (Self)),
         [P_Member_Argument'Address], System.Null_Address);
   end Set_Src_Alpha_Blend_Factor;

   Get_Src_Alpha_Blend_Factor_Bind : Runtime.Method_Cache;

   function Get_Src_Alpha_Blend_Factor
     (Self : Godot.RDPipelineColorBlendStateAttachment.RDPipelineColorBlendStateAttachment)
     return Godot.RenderingDevice.BlendFactor is
      Result : aliased Interfaces.Integer_64 := 0;
   begin
      Runtime.Call (Get_Src_Alpha_Blend_Factor_Bind, "RDPipelineColorBlendStateAttachment",
         "get_src_alpha_blend_factor", 3691288359, Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS,
         Result'Address);
      return Godot.RenderingDevice.BlendFactor'Enum_Val (Result);
   end Get_Src_Alpha_Blend_Factor;

   Set_Dst_Alpha_Blend_Factor_Bind : Runtime.Method_Cache;

   procedure Set_Dst_Alpha_Blend_Factor
     (Self     : Godot.RDPipelineColorBlendStateAttachment.RDPipelineColorBlendStateAttachment;
      P_Member : Godot.RenderingDevice.BlendFactor) is
      P_Member_Argument : aliased constant Interfaces.Integer_64 :=
        Godot.RenderingDevice.BlendFactor'Enum_Rep (P_Member);
   begin
      Runtime.Call (Set_Dst_Alpha_Blend_Factor_Bind, "RDPipelineColorBlendStateAttachment",
         "set_dst_alpha_blend_factor", 2251019273, Runtime.Not_Null (Godot.Handle (Self)),
         [P_Member_Argument'Address], System.Null_Address);
   end Set_Dst_Alpha_Blend_Factor;

   Get_Dst_Alpha_Blend_Factor_Bind : Runtime.Method_Cache;

   function Get_Dst_Alpha_Blend_Factor
     (Self : Godot.RDPipelineColorBlendStateAttachment.RDPipelineColorBlendStateAttachment)
     return Godot.RenderingDevice.BlendFactor is
      Result : aliased Interfaces.Integer_64 := 0;
   begin
      Runtime.Call (Get_Dst_Alpha_Blend_Factor_Bind, "RDPipelineColorBlendStateAttachment",
         "get_dst_alpha_blend_factor", 3691288359, Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS,
         Result'Address);
      return Godot.RenderingDevice.BlendFactor'Enum_Val (Result);
   end Get_Dst_Alpha_Blend_Factor;

   Set_Alpha_Blend_Op_Bind : Runtime.Method_Cache;

   procedure Set_Alpha_Blend_Op
     (Self     : Godot.RDPipelineColorBlendStateAttachment.RDPipelineColorBlendStateAttachment;
      P_Member : Godot.RenderingDevice.BlendOperation) is
      P_Member_Argument : aliased constant Interfaces.Integer_64 :=
        Godot.RenderingDevice.BlendOperation'Enum_Rep (P_Member);
   begin
      Runtime.Call (Set_Alpha_Blend_Op_Bind, "RDPipelineColorBlendStateAttachment", "set_alpha_blend_op", 3073022720,
         Runtime.Not_Null (Godot.Handle (Self)), [P_Member_Argument'Address], System.Null_Address);
   end Set_Alpha_Blend_Op;

   Get_Alpha_Blend_Op_Bind : Runtime.Method_Cache;

   function Get_Alpha_Blend_Op
     (Self : Godot.RDPipelineColorBlendStateAttachment.RDPipelineColorBlendStateAttachment)
     return Godot.RenderingDevice.BlendOperation is
      Result : aliased Interfaces.Integer_64 := 0;
   begin
      Runtime.Call (Get_Alpha_Blend_Op_Bind, "RDPipelineColorBlendStateAttachment", "get_alpha_blend_op", 1385093561,
         Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, Result'Address);
      return Godot.RenderingDevice.BlendOperation'Enum_Val (Result);
   end Get_Alpha_Blend_Op;

   Set_Write_R_Bind : Runtime.Method_Cache;

   procedure Set_Write_R
     (Self     : Godot.RDPipelineColorBlendStateAttachment.RDPipelineColorBlendStateAttachment;
      P_Member : Boolean) is
      P_Member_Argument : aliased constant Interfaces.Unsigned_8 := Boolean'Pos (P_Member);
   begin
      Runtime.Call (Set_Write_R_Bind, "RDPipelineColorBlendStateAttachment", "set_write_r", 2586408642,
         Runtime.Not_Null (Godot.Handle (Self)), [P_Member_Argument'Address], System.Null_Address);
   end Set_Write_R;

   Get_Write_R_Bind : Runtime.Method_Cache;

   function Get_Write_R
     (Self : Godot.RDPipelineColorBlendStateAttachment.RDPipelineColorBlendStateAttachment) return Boolean is
      Result : aliased Interfaces.Unsigned_8 := 0;
   begin
      Runtime.Call (Get_Write_R_Bind, "RDPipelineColorBlendStateAttachment", "get_write_r", 36873697,
         Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, Result'Address);
      return Result /= 0;
   end Get_Write_R;

   Set_Write_G_Bind : Runtime.Method_Cache;

   procedure Set_Write_G
     (Self     : Godot.RDPipelineColorBlendStateAttachment.RDPipelineColorBlendStateAttachment;
      P_Member : Boolean) is
      P_Member_Argument : aliased constant Interfaces.Unsigned_8 := Boolean'Pos (P_Member);
   begin
      Runtime.Call (Set_Write_G_Bind, "RDPipelineColorBlendStateAttachment", "set_write_g", 2586408642,
         Runtime.Not_Null (Godot.Handle (Self)), [P_Member_Argument'Address], System.Null_Address);
   end Set_Write_G;

   Get_Write_G_Bind : Runtime.Method_Cache;

   function Get_Write_G
     (Self : Godot.RDPipelineColorBlendStateAttachment.RDPipelineColorBlendStateAttachment) return Boolean is
      Result : aliased Interfaces.Unsigned_8 := 0;
   begin
      Runtime.Call (Get_Write_G_Bind, "RDPipelineColorBlendStateAttachment", "get_write_g", 36873697,
         Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, Result'Address);
      return Result /= 0;
   end Get_Write_G;

   Set_Write_B_Bind : Runtime.Method_Cache;

   procedure Set_Write_B
     (Self     : Godot.RDPipelineColorBlendStateAttachment.RDPipelineColorBlendStateAttachment;
      P_Member : Boolean) is
      P_Member_Argument : aliased constant Interfaces.Unsigned_8 := Boolean'Pos (P_Member);
   begin
      Runtime.Call (Set_Write_B_Bind, "RDPipelineColorBlendStateAttachment", "set_write_b", 2586408642,
         Runtime.Not_Null (Godot.Handle (Self)), [P_Member_Argument'Address], System.Null_Address);
   end Set_Write_B;

   Get_Write_B_Bind : Runtime.Method_Cache;

   function Get_Write_B
     (Self : Godot.RDPipelineColorBlendStateAttachment.RDPipelineColorBlendStateAttachment) return Boolean is
      Result : aliased Interfaces.Unsigned_8 := 0;
   begin
      Runtime.Call (Get_Write_B_Bind, "RDPipelineColorBlendStateAttachment", "get_write_b", 36873697,
         Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, Result'Address);
      return Result /= 0;
   end Get_Write_B;

   Set_Write_A_Bind : Runtime.Method_Cache;

   procedure Set_Write_A
     (Self     : Godot.RDPipelineColorBlendStateAttachment.RDPipelineColorBlendStateAttachment;
      P_Member : Boolean) is
      P_Member_Argument : aliased constant Interfaces.Unsigned_8 := Boolean'Pos (P_Member);
   begin
      Runtime.Call (Set_Write_A_Bind, "RDPipelineColorBlendStateAttachment", "set_write_a", 2586408642,
         Runtime.Not_Null (Godot.Handle (Self)), [P_Member_Argument'Address], System.Null_Address);
   end Set_Write_A;

   Get_Write_A_Bind : Runtime.Method_Cache;

   function Get_Write_A
     (Self : Godot.RDPipelineColorBlendStateAttachment.RDPipelineColorBlendStateAttachment) return Boolean is
      Result : aliased Interfaces.Unsigned_8 := 0;
   begin
      Runtime.Call (Get_Write_A_Bind, "RDPipelineColorBlendStateAttachment", "get_write_a", 36873697,
         Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, Result'Address);
      return Result /= 0;
   end Get_Write_A;

   package body Extension is


      procedure Register is
      begin
         Shared.Start_Class;
         Shared.Finish_Class;
      end Register;

   end Extension;

   procedure Register is
   begin
      Runtime.Register_Class ("RDPipelineColorBlendStateAttachment",
        Godot.RDPipelineColorBlendStateAttachment.RDPipelineColorBlendStateAttachment'Tag, Make'Access,
        Counted => True);
   end Register;

begin
   Register;
end Godot.RDPipelineColorBlendStateAttachment;
