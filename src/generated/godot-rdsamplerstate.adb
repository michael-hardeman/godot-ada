--  GENERATED from extension_api.json by tools/generate.py. DO NOT EDIT.
--  Regenerate with: make generate

with Godot.RenderingDevice;
with Godot.Runtime;
with Interfaces;
with System;
with Ada.Unchecked_Deallocation;
with System.Address_To_Access_Conversions;
with Godot.Registry;

package body Godot.RDSamplerState is

   pragma Warnings (Off, "use clause for type*");
   use type Interfaces.Integer_64;
   use type Interfaces.Unsigned_8;
   pragma Warnings (On, "use clause for type*");

   function Make (Handle : System.Address; Counted : Boolean) return Godot.Wrapper'Class is
   begin
      return Result : Godot.RDSamplerState.RDSamplerState do
         Godot.Wrapper (Result).Handle := Handle;
         Godot.Wrapper (Result).Counted := Counted;
      end return;
   end Make;

   function Create return RDSamplerState'Class is
   begin
      return RDSamplerState'Class (Runtime.Construct_Object ("RDSamplerState", RDSamplerState'Tag, Counted => True));
   end Create;

   Set_Mag_Filter_Bind : Runtime.Method_Cache;

   procedure Set_Mag_Filter
     (Self     : Godot.RDSamplerState.RDSamplerState;
      P_Member : Godot.RenderingDevice.SamplerFilter) is
      P_Member_Argument : aliased constant Interfaces.Integer_64 :=
        Godot.RenderingDevice.SamplerFilter'Enum_Rep (P_Member);
   begin
      Runtime.Call (Set_Mag_Filter_Bind, "RDSamplerState", "set_mag_filter", 1493420382, Godot.Handle (Self),
         [P_Member_Argument'Address], System.Null_Address);
   end Set_Mag_Filter;

   Get_Mag_Filter_Bind : Runtime.Method_Cache;

   function Get_Mag_Filter (Self : Godot.RDSamplerState.RDSamplerState) return Godot.RenderingDevice.SamplerFilter is
      Result : aliased Interfaces.Integer_64 := 0;
   begin
      Runtime.Call (Get_Mag_Filter_Bind, "RDSamplerState", "get_mag_filter", 2209202801, Godot.Handle (Self),
         Runtime.NO_ARGUMENTS, Result'Address);
      return Godot.RenderingDevice.SamplerFilter'Enum_Val (Result);
   end Get_Mag_Filter;

   Set_Min_Filter_Bind : Runtime.Method_Cache;

   procedure Set_Min_Filter
     (Self     : Godot.RDSamplerState.RDSamplerState;
      P_Member : Godot.RenderingDevice.SamplerFilter) is
      P_Member_Argument : aliased constant Interfaces.Integer_64 :=
        Godot.RenderingDevice.SamplerFilter'Enum_Rep (P_Member);
   begin
      Runtime.Call (Set_Min_Filter_Bind, "RDSamplerState", "set_min_filter", 1493420382, Godot.Handle (Self),
         [P_Member_Argument'Address], System.Null_Address);
   end Set_Min_Filter;

   Get_Min_Filter_Bind : Runtime.Method_Cache;

   function Get_Min_Filter (Self : Godot.RDSamplerState.RDSamplerState) return Godot.RenderingDevice.SamplerFilter is
      Result : aliased Interfaces.Integer_64 := 0;
   begin
      Runtime.Call (Get_Min_Filter_Bind, "RDSamplerState", "get_min_filter", 2209202801, Godot.Handle (Self),
         Runtime.NO_ARGUMENTS, Result'Address);
      return Godot.RenderingDevice.SamplerFilter'Enum_Val (Result);
   end Get_Min_Filter;

   Set_Mip_Filter_Bind : Runtime.Method_Cache;

   procedure Set_Mip_Filter
     (Self     : Godot.RDSamplerState.RDSamplerState;
      P_Member : Godot.RenderingDevice.SamplerFilter) is
      P_Member_Argument : aliased constant Interfaces.Integer_64 :=
        Godot.RenderingDevice.SamplerFilter'Enum_Rep (P_Member);
   begin
      Runtime.Call (Set_Mip_Filter_Bind, "RDSamplerState", "set_mip_filter", 1493420382, Godot.Handle (Self),
         [P_Member_Argument'Address], System.Null_Address);
   end Set_Mip_Filter;

   Get_Mip_Filter_Bind : Runtime.Method_Cache;

   function Get_Mip_Filter (Self : Godot.RDSamplerState.RDSamplerState) return Godot.RenderingDevice.SamplerFilter is
      Result : aliased Interfaces.Integer_64 := 0;
   begin
      Runtime.Call (Get_Mip_Filter_Bind, "RDSamplerState", "get_mip_filter", 2209202801, Godot.Handle (Self),
         Runtime.NO_ARGUMENTS, Result'Address);
      return Godot.RenderingDevice.SamplerFilter'Enum_Val (Result);
   end Get_Mip_Filter;

   Set_Repeat_U_Bind : Runtime.Method_Cache;

   procedure Set_Repeat_U
     (Self     : Godot.RDSamplerState.RDSamplerState;
      P_Member : Godot.RenderingDevice.SamplerRepeatMode) is
      P_Member_Argument : aliased constant Interfaces.Integer_64 :=
        Godot.RenderingDevice.SamplerRepeatMode'Enum_Rep (P_Member);
   begin
      Runtime.Call (Set_Repeat_U_Bind, "RDSamplerState", "set_repeat_u", 246127626, Godot.Handle (Self),
         [P_Member_Argument'Address], System.Null_Address);
   end Set_Repeat_U;

   Get_Repeat_U_Bind : Runtime.Method_Cache;

   function Get_Repeat_U (Self : Godot.RDSamplerState.RDSamplerState) return Godot.RenderingDevice.SamplerRepeatMode is
      Result : aliased Interfaces.Integer_64 := 0;
   begin
      Runtime.Call (Get_Repeat_U_Bind, "RDSamplerState", "get_repeat_u", 3227895872, Godot.Handle (Self),
         Runtime.NO_ARGUMENTS, Result'Address);
      return Godot.RenderingDevice.SamplerRepeatMode'Enum_Val (Result);
   end Get_Repeat_U;

   Set_Repeat_V_Bind : Runtime.Method_Cache;

   procedure Set_Repeat_V
     (Self     : Godot.RDSamplerState.RDSamplerState;
      P_Member : Godot.RenderingDevice.SamplerRepeatMode) is
      P_Member_Argument : aliased constant Interfaces.Integer_64 :=
        Godot.RenderingDevice.SamplerRepeatMode'Enum_Rep (P_Member);
   begin
      Runtime.Call (Set_Repeat_V_Bind, "RDSamplerState", "set_repeat_v", 246127626, Godot.Handle (Self),
         [P_Member_Argument'Address], System.Null_Address);
   end Set_Repeat_V;

   Get_Repeat_V_Bind : Runtime.Method_Cache;

   function Get_Repeat_V (Self : Godot.RDSamplerState.RDSamplerState) return Godot.RenderingDevice.SamplerRepeatMode is
      Result : aliased Interfaces.Integer_64 := 0;
   begin
      Runtime.Call (Get_Repeat_V_Bind, "RDSamplerState", "get_repeat_v", 3227895872, Godot.Handle (Self),
         Runtime.NO_ARGUMENTS, Result'Address);
      return Godot.RenderingDevice.SamplerRepeatMode'Enum_Val (Result);
   end Get_Repeat_V;

   Set_Repeat_W_Bind : Runtime.Method_Cache;

   procedure Set_Repeat_W
     (Self     : Godot.RDSamplerState.RDSamplerState;
      P_Member : Godot.RenderingDevice.SamplerRepeatMode) is
      P_Member_Argument : aliased constant Interfaces.Integer_64 :=
        Godot.RenderingDevice.SamplerRepeatMode'Enum_Rep (P_Member);
   begin
      Runtime.Call (Set_Repeat_W_Bind, "RDSamplerState", "set_repeat_w", 246127626, Godot.Handle (Self),
         [P_Member_Argument'Address], System.Null_Address);
   end Set_Repeat_W;

   Get_Repeat_W_Bind : Runtime.Method_Cache;

   function Get_Repeat_W (Self : Godot.RDSamplerState.RDSamplerState) return Godot.RenderingDevice.SamplerRepeatMode is
      Result : aliased Interfaces.Integer_64 := 0;
   begin
      Runtime.Call (Get_Repeat_W_Bind, "RDSamplerState", "get_repeat_w", 3227895872, Godot.Handle (Self),
         Runtime.NO_ARGUMENTS, Result'Address);
      return Godot.RenderingDevice.SamplerRepeatMode'Enum_Val (Result);
   end Get_Repeat_W;

   Set_Lod_Bias_Bind : Runtime.Method_Cache;

   procedure Set_Lod_Bias (Self : Godot.RDSamplerState.RDSamplerState; P_Member : Float) is
      P_Member_Argument : aliased constant Long_Float := Long_Float (P_Member);
   begin
      Runtime.Call (Set_Lod_Bias_Bind, "RDSamplerState", "set_lod_bias", 373806689, Godot.Handle (Self),
         [P_Member_Argument'Address], System.Null_Address);
   end Set_Lod_Bias;

   Get_Lod_Bias_Bind : Runtime.Method_Cache;

   function Get_Lod_Bias (Self : Godot.RDSamplerState.RDSamplerState) return Float is
      Result : aliased Long_Float := 0.0;
   begin
      Runtime.Call (Get_Lod_Bias_Bind, "RDSamplerState", "get_lod_bias", 1740695150, Godot.Handle (Self),
         Runtime.NO_ARGUMENTS, Result'Address);
      return Float (Result);
   end Get_Lod_Bias;

   Set_Use_Anisotropy_Bind : Runtime.Method_Cache;

   procedure Set_Use_Anisotropy (Self : Godot.RDSamplerState.RDSamplerState; P_Member : Boolean) is
      P_Member_Argument : aliased constant Interfaces.Unsigned_8 := Boolean'Pos (P_Member);
   begin
      Runtime.Call (Set_Use_Anisotropy_Bind, "RDSamplerState", "set_use_anisotropy", 2586408642, Godot.Handle (Self),
         [P_Member_Argument'Address], System.Null_Address);
   end Set_Use_Anisotropy;

   Get_Use_Anisotropy_Bind : Runtime.Method_Cache;

   function Get_Use_Anisotropy (Self : Godot.RDSamplerState.RDSamplerState) return Boolean is
      Result : aliased Interfaces.Unsigned_8 := 0;
   begin
      Runtime.Call (Get_Use_Anisotropy_Bind, "RDSamplerState", "get_use_anisotropy", 36873697, Godot.Handle (Self),
         Runtime.NO_ARGUMENTS, Result'Address);
      return Result /= 0;
   end Get_Use_Anisotropy;

   Set_Anisotropy_Max_Bind : Runtime.Method_Cache;

   procedure Set_Anisotropy_Max (Self : Godot.RDSamplerState.RDSamplerState; P_Member : Float) is
      P_Member_Argument : aliased constant Long_Float := Long_Float (P_Member);
   begin
      Runtime.Call (Set_Anisotropy_Max_Bind, "RDSamplerState", "set_anisotropy_max", 373806689, Godot.Handle (Self),
         [P_Member_Argument'Address], System.Null_Address);
   end Set_Anisotropy_Max;

   Get_Anisotropy_Max_Bind : Runtime.Method_Cache;

   function Get_Anisotropy_Max (Self : Godot.RDSamplerState.RDSamplerState) return Float is
      Result : aliased Long_Float := 0.0;
   begin
      Runtime.Call (Get_Anisotropy_Max_Bind, "RDSamplerState", "get_anisotropy_max", 1740695150, Godot.Handle (Self),
         Runtime.NO_ARGUMENTS, Result'Address);
      return Float (Result);
   end Get_Anisotropy_Max;

   Set_Enable_Compare_Bind : Runtime.Method_Cache;

   procedure Set_Enable_Compare (Self : Godot.RDSamplerState.RDSamplerState; P_Member : Boolean) is
      P_Member_Argument : aliased constant Interfaces.Unsigned_8 := Boolean'Pos (P_Member);
   begin
      Runtime.Call (Set_Enable_Compare_Bind, "RDSamplerState", "set_enable_compare", 2586408642, Godot.Handle (Self),
         [P_Member_Argument'Address], System.Null_Address);
   end Set_Enable_Compare;

   Get_Enable_Compare_Bind : Runtime.Method_Cache;

   function Get_Enable_Compare (Self : Godot.RDSamplerState.RDSamplerState) return Boolean is
      Result : aliased Interfaces.Unsigned_8 := 0;
   begin
      Runtime.Call (Get_Enable_Compare_Bind, "RDSamplerState", "get_enable_compare", 36873697, Godot.Handle (Self),
         Runtime.NO_ARGUMENTS, Result'Address);
      return Result /= 0;
   end Get_Enable_Compare;

   Set_Compare_Op_Bind : Runtime.Method_Cache;

   procedure Set_Compare_Op
     (Self     : Godot.RDSamplerState.RDSamplerState;
      P_Member : Godot.RenderingDevice.CompareOperator) is
      P_Member_Argument : aliased constant Interfaces.Integer_64 :=
        Godot.RenderingDevice.CompareOperator'Enum_Rep (P_Member);
   begin
      Runtime.Call (Set_Compare_Op_Bind, "RDSamplerState", "set_compare_op", 2573711505, Godot.Handle (Self),
         [P_Member_Argument'Address], System.Null_Address);
   end Set_Compare_Op;

   Get_Compare_Op_Bind : Runtime.Method_Cache;

   function Get_Compare_Op (Self : Godot.RDSamplerState.RDSamplerState) return Godot.RenderingDevice.CompareOperator is
      Result : aliased Interfaces.Integer_64 := 0;
   begin
      Runtime.Call (Get_Compare_Op_Bind, "RDSamplerState", "get_compare_op", 269730778, Godot.Handle (Self),
         Runtime.NO_ARGUMENTS, Result'Address);
      return Godot.RenderingDevice.CompareOperator'Enum_Val (Result);
   end Get_Compare_Op;

   Set_Min_Lod_Bind : Runtime.Method_Cache;

   procedure Set_Min_Lod (Self : Godot.RDSamplerState.RDSamplerState; P_Member : Float) is
      P_Member_Argument : aliased constant Long_Float := Long_Float (P_Member);
   begin
      Runtime.Call (Set_Min_Lod_Bind, "RDSamplerState", "set_min_lod", 373806689, Godot.Handle (Self),
         [P_Member_Argument'Address], System.Null_Address);
   end Set_Min_Lod;

   Get_Min_Lod_Bind : Runtime.Method_Cache;

   function Get_Min_Lod (Self : Godot.RDSamplerState.RDSamplerState) return Float is
      Result : aliased Long_Float := 0.0;
   begin
      Runtime.Call (Get_Min_Lod_Bind, "RDSamplerState", "get_min_lod", 1740695150, Godot.Handle (Self),
         Runtime.NO_ARGUMENTS, Result'Address);
      return Float (Result);
   end Get_Min_Lod;

   Set_Max_Lod_Bind : Runtime.Method_Cache;

   procedure Set_Max_Lod (Self : Godot.RDSamplerState.RDSamplerState; P_Member : Float) is
      P_Member_Argument : aliased constant Long_Float := Long_Float (P_Member);
   begin
      Runtime.Call (Set_Max_Lod_Bind, "RDSamplerState", "set_max_lod", 373806689, Godot.Handle (Self),
         [P_Member_Argument'Address], System.Null_Address);
   end Set_Max_Lod;

   Get_Max_Lod_Bind : Runtime.Method_Cache;

   function Get_Max_Lod (Self : Godot.RDSamplerState.RDSamplerState) return Float is
      Result : aliased Long_Float := 0.0;
   begin
      Runtime.Call (Get_Max_Lod_Bind, "RDSamplerState", "get_max_lod", 1740695150, Godot.Handle (Self),
         Runtime.NO_ARGUMENTS, Result'Address);
      return Float (Result);
   end Get_Max_Lod;

   Set_Border_Color_Bind : Runtime.Method_Cache;

   procedure Set_Border_Color
     (Self     : Godot.RDSamplerState.RDSamplerState;
      P_Member : Godot.RenderingDevice.SamplerBorderColor) is
      P_Member_Argument : aliased constant Interfaces.Integer_64 :=
        Godot.RenderingDevice.SamplerBorderColor'Enum_Rep (P_Member);
   begin
      Runtime.Call (Set_Border_Color_Bind, "RDSamplerState", "set_border_color", 1115869595, Godot.Handle (Self),
         [P_Member_Argument'Address], System.Null_Address);
   end Set_Border_Color;

   Get_Border_Color_Bind : Runtime.Method_Cache;

   function Get_Border_Color
     (Self : Godot.RDSamplerState.RDSamplerState) return Godot.RenderingDevice.SamplerBorderColor is
      Result : aliased Interfaces.Integer_64 := 0;
   begin
      Runtime.Call (Get_Border_Color_Bind, "RDSamplerState", "get_border_color", 3514246478, Godot.Handle (Self),
         Runtime.NO_ARGUMENTS, Result'Address);
      return Godot.RenderingDevice.SamplerBorderColor'Enum_Val (Result);
   end Get_Border_Color;

   Set_Unnormalized_Uvw_Bind : Runtime.Method_Cache;

   procedure Set_Unnormalized_Uvw (Self : Godot.RDSamplerState.RDSamplerState; P_Member : Boolean) is
      P_Member_Argument : aliased constant Interfaces.Unsigned_8 := Boolean'Pos (P_Member);
   begin
      Runtime.Call (Set_Unnormalized_Uvw_Bind, "RDSamplerState", "set_unnormalized_uvw", 2586408642,
         Godot.Handle (Self), [P_Member_Argument'Address], System.Null_Address);
   end Set_Unnormalized_Uvw;

   Get_Unnormalized_Uvw_Bind : Runtime.Method_Cache;

   function Get_Unnormalized_Uvw (Self : Godot.RDSamplerState.RDSamplerState) return Boolean is
      Result : aliased Interfaces.Unsigned_8 := 0;
   begin
      Runtime.Call (Get_Unnormalized_Uvw_Bind, "RDSamplerState", "get_unnormalized_uvw", 36873697,
         Godot.Handle (Self), Runtime.NO_ARGUMENTS, Result'Address);
      return Result /= 0;
   end Get_Unnormalized_Uvw;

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
         Class := Registry.New_Class (Name, "RDSamplerState", New_Instance'Unrestricted_Access,
           Free_Instance'Unrestricted_Access, Runs_In_Editor);
         Registry.Register (Class);
      end Register;

      function Get (Item : Godot.Wrapper'Class) return access Extended is
        (Conversions.To_Pointer (Registry.Instance_Of (Godot.Handle (Item), Class)));

   end Extension;

   procedure Register is
   begin
      Runtime.Register_Class ("RDSamplerState", Godot.RDSamplerState.RDSamplerState'Tag, Make'Access);
   end Register;

begin
   Register;
end Godot.RDSamplerState;
