--  GENERATED from extension_api.json by tools/generate.py. DO NOT EDIT.
--  Regenerate with: make generate

with System;
with Godot.Object;
with Godot.Runtime;

package body Godot.Global_Scope is

   pragma Warnings (Off, "use clause for type*");
   use type Interfaces.Integer_64;
   use type Interfaces.Unsigned_8;
   pragma Warnings (On, "use clause for type*");

   procedure Print (Text : Standard.String) is
   begin
      Print (Godot.Variant_Array'[1 => Godot.To_Variant (Text)]);
   end Print;

   procedure Push_Error (Text : Standard.String) is
   begin
      Push_Error (Godot.Variant_Array'[1 => Godot.To_Variant (Text)]);
   end Push_Error;

   procedure Push_Warning (Text : Standard.String) is
   begin
      Push_Warning (Godot.Variant_Array'[1 => Godot.To_Variant (Text)]);
   end Push_Warning;

   Sin_Function : Runtime.Utility_Cache;

   function Sin (Angle_Rad : Long_Float) return Long_Float is
      Angle_Rad_Argument : aliased constant Long_Float := Angle_Rad;
      Result : aliased Long_Float := 0.0;
   begin
      Runtime.Call_Utility (Sin_Function, "sin", 2140049587, [Angle_Rad_Argument'Address], Result'Address);
      return Result;
   end Sin;

   Cos_Function : Runtime.Utility_Cache;

   function Cos (Angle_Rad : Long_Float) return Long_Float is
      Angle_Rad_Argument : aliased constant Long_Float := Angle_Rad;
      Result : aliased Long_Float := 0.0;
   begin
      Runtime.Call_Utility (Cos_Function, "cos", 2140049587, [Angle_Rad_Argument'Address], Result'Address);
      return Result;
   end Cos;

   Tan_Function : Runtime.Utility_Cache;

   function Tan (Angle_Rad : Long_Float) return Long_Float is
      Angle_Rad_Argument : aliased constant Long_Float := Angle_Rad;
      Result : aliased Long_Float := 0.0;
   begin
      Runtime.Call_Utility (Tan_Function, "tan", 2140049587, [Angle_Rad_Argument'Address], Result'Address);
      return Result;
   end Tan;

   Sinh_Function : Runtime.Utility_Cache;

   function Sinh (X : Long_Float) return Long_Float is
      X_Argument : aliased constant Long_Float := X;
      Result : aliased Long_Float := 0.0;
   begin
      Runtime.Call_Utility (Sinh_Function, "sinh", 2140049587, [X_Argument'Address], Result'Address);
      return Result;
   end Sinh;

   Cosh_Function : Runtime.Utility_Cache;

   function Cosh (X : Long_Float) return Long_Float is
      X_Argument : aliased constant Long_Float := X;
      Result : aliased Long_Float := 0.0;
   begin
      Runtime.Call_Utility (Cosh_Function, "cosh", 2140049587, [X_Argument'Address], Result'Address);
      return Result;
   end Cosh;

   Tanh_Function : Runtime.Utility_Cache;

   function Tanh (X : Long_Float) return Long_Float is
      X_Argument : aliased constant Long_Float := X;
      Result : aliased Long_Float := 0.0;
   begin
      Runtime.Call_Utility (Tanh_Function, "tanh", 2140049587, [X_Argument'Address], Result'Address);
      return Result;
   end Tanh;

   Asin_Function : Runtime.Utility_Cache;

   function Asin (X : Long_Float) return Long_Float is
      X_Argument : aliased constant Long_Float := X;
      Result : aliased Long_Float := 0.0;
   begin
      Runtime.Call_Utility (Asin_Function, "asin", 2140049587, [X_Argument'Address], Result'Address);
      return Result;
   end Asin;

   Acos_Function : Runtime.Utility_Cache;

   function Acos (X : Long_Float) return Long_Float is
      X_Argument : aliased constant Long_Float := X;
      Result : aliased Long_Float := 0.0;
   begin
      Runtime.Call_Utility (Acos_Function, "acos", 2140049587, [X_Argument'Address], Result'Address);
      return Result;
   end Acos;

   Atan_Function : Runtime.Utility_Cache;

   function Atan (X : Long_Float) return Long_Float is
      X_Argument : aliased constant Long_Float := X;
      Result : aliased Long_Float := 0.0;
   begin
      Runtime.Call_Utility (Atan_Function, "atan", 2140049587, [X_Argument'Address], Result'Address);
      return Result;
   end Atan;

   Atan_2_Function : Runtime.Utility_Cache;

   function Atan_2 (Y : Long_Float; X : Long_Float) return Long_Float is
      Y_Argument : aliased constant Long_Float := Y;
      X_Argument : aliased constant Long_Float := X;
      Result : aliased Long_Float := 0.0;
   begin
      Runtime.Call_Utility (Atan_2_Function, "atan2", 92296394, [Y_Argument'Address, X_Argument'Address],
         Result'Address);
      return Result;
   end Atan_2;

   Asinh_Function : Runtime.Utility_Cache;

   function Asinh (X : Long_Float) return Long_Float is
      X_Argument : aliased constant Long_Float := X;
      Result : aliased Long_Float := 0.0;
   begin
      Runtime.Call_Utility (Asinh_Function, "asinh", 2140049587, [X_Argument'Address], Result'Address);
      return Result;
   end Asinh;

   Acosh_Function : Runtime.Utility_Cache;

   function Acosh (X : Long_Float) return Long_Float is
      X_Argument : aliased constant Long_Float := X;
      Result : aliased Long_Float := 0.0;
   begin
      Runtime.Call_Utility (Acosh_Function, "acosh", 2140049587, [X_Argument'Address], Result'Address);
      return Result;
   end Acosh;

   Atanh_Function : Runtime.Utility_Cache;

   function Atanh (X : Long_Float) return Long_Float is
      X_Argument : aliased constant Long_Float := X;
      Result : aliased Long_Float := 0.0;
   begin
      Runtime.Call_Utility (Atanh_Function, "atanh", 2140049587, [X_Argument'Address], Result'Address);
      return Result;
   end Atanh;

   Sqrt_Function : Runtime.Utility_Cache;

   function Sqrt (X : Long_Float) return Long_Float is
      X_Argument : aliased constant Long_Float := X;
      Result : aliased Long_Float := 0.0;
   begin
      Runtime.Call_Utility (Sqrt_Function, "sqrt", 2140049587, [X_Argument'Address], Result'Address);
      return Result;
   end Sqrt;

   Fmod_Function : Runtime.Utility_Cache;

   function Fmod (X : Long_Float; Y : Long_Float) return Long_Float is
      X_Argument : aliased constant Long_Float := X;
      Y_Argument : aliased constant Long_Float := Y;
      Result : aliased Long_Float := 0.0;
   begin
      Runtime.Call_Utility (Fmod_Function, "fmod", 92296394, [X_Argument'Address, Y_Argument'Address], Result'Address);
      return Result;
   end Fmod;

   Fposmod_Function : Runtime.Utility_Cache;

   function Fposmod (X : Long_Float; Y : Long_Float) return Long_Float is
      X_Argument : aliased constant Long_Float := X;
      Y_Argument : aliased constant Long_Float := Y;
      Result : aliased Long_Float := 0.0;
   begin
      Runtime.Call_Utility (Fposmod_Function, "fposmod", 92296394, [X_Argument'Address, Y_Argument'Address],
         Result'Address);
      return Result;
   end Fposmod;

   Posmod_Function : Runtime.Utility_Cache;

   function Posmod (X : Long_Long_Integer; Y : Long_Long_Integer) return Long_Long_Integer is
      X_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (X);
      Y_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Y);
      Result : aliased Interfaces.Integer_64 := 0;
   begin
      Runtime.Call_Utility (Posmod_Function, "posmod", 3133453818, [X_Argument'Address, Y_Argument'Address],
         Result'Address);
      return Long_Long_Integer (Result);
   end Posmod;

   Floor_Function : Runtime.Utility_Cache;

   function Floor (X : Godot.Variant) return Godot.Variant is
      Result : aliased Godot.Variant;
   begin
      Runtime.Call_Utility (Floor_Function, "floor", 4776452, [X.Value.Native'Address], Result.Value.Native'Address);
      return Result;
   end Floor;

   Floorf_Function : Runtime.Utility_Cache;

   function Floorf (X : Long_Float) return Long_Float is
      X_Argument : aliased constant Long_Float := X;
      Result : aliased Long_Float := 0.0;
   begin
      Runtime.Call_Utility (Floorf_Function, "floorf", 2140049587, [X_Argument'Address], Result'Address);
      return Result;
   end Floorf;

   Floori_Function : Runtime.Utility_Cache;

   function Floori (X : Long_Float) return Long_Long_Integer is
      X_Argument : aliased constant Long_Float := X;
      Result : aliased Interfaces.Integer_64 := 0;
   begin
      Runtime.Call_Utility (Floori_Function, "floori", 2780425386, [X_Argument'Address], Result'Address);
      return Long_Long_Integer (Result);
   end Floori;

   Ceil_Function : Runtime.Utility_Cache;

   function Ceil (X : Godot.Variant) return Godot.Variant is
      Result : aliased Godot.Variant;
   begin
      Runtime.Call_Utility (Ceil_Function, "ceil", 4776452, [X.Value.Native'Address], Result.Value.Native'Address);
      return Result;
   end Ceil;

   Ceilf_Function : Runtime.Utility_Cache;

   function Ceilf (X : Long_Float) return Long_Float is
      X_Argument : aliased constant Long_Float := X;
      Result : aliased Long_Float := 0.0;
   begin
      Runtime.Call_Utility (Ceilf_Function, "ceilf", 2140049587, [X_Argument'Address], Result'Address);
      return Result;
   end Ceilf;

   Ceili_Function : Runtime.Utility_Cache;

   function Ceili (X : Long_Float) return Long_Long_Integer is
      X_Argument : aliased constant Long_Float := X;
      Result : aliased Interfaces.Integer_64 := 0;
   begin
      Runtime.Call_Utility (Ceili_Function, "ceili", 2780425386, [X_Argument'Address], Result'Address);
      return Long_Long_Integer (Result);
   end Ceili;

   Round_Function : Runtime.Utility_Cache;

   function Round (X : Godot.Variant) return Godot.Variant is
      Result : aliased Godot.Variant;
   begin
      Runtime.Call_Utility (Round_Function, "round", 4776452, [X.Value.Native'Address], Result.Value.Native'Address);
      return Result;
   end Round;

   Roundf_Function : Runtime.Utility_Cache;

   function Roundf (X : Long_Float) return Long_Float is
      X_Argument : aliased constant Long_Float := X;
      Result : aliased Long_Float := 0.0;
   begin
      Runtime.Call_Utility (Roundf_Function, "roundf", 2140049587, [X_Argument'Address], Result'Address);
      return Result;
   end Roundf;

   Roundi_Function : Runtime.Utility_Cache;

   function Roundi (X : Long_Float) return Long_Long_Integer is
      X_Argument : aliased constant Long_Float := X;
      Result : aliased Interfaces.Integer_64 := 0;
   begin
      Runtime.Call_Utility (Roundi_Function, "roundi", 2780425386, [X_Argument'Address], Result'Address);
      return Long_Long_Integer (Result);
   end Roundi;

   Abs_Value_Function : Runtime.Utility_Cache;

   function Abs_Value (X : Godot.Variant) return Godot.Variant is
      Result : aliased Godot.Variant;
   begin
      Runtime.Call_Utility (Abs_Value_Function, "abs", 4776452, [X.Value.Native'Address], Result.Value.Native'Address);
      return Result;
   end Abs_Value;

   Absf_Function : Runtime.Utility_Cache;

   function Absf (X : Long_Float) return Long_Float is
      X_Argument : aliased constant Long_Float := X;
      Result : aliased Long_Float := 0.0;
   begin
      Runtime.Call_Utility (Absf_Function, "absf", 2140049587, [X_Argument'Address], Result'Address);
      return Result;
   end Absf;

   Absi_Function : Runtime.Utility_Cache;

   function Absi (X : Long_Long_Integer) return Long_Long_Integer is
      X_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (X);
      Result : aliased Interfaces.Integer_64 := 0;
   begin
      Runtime.Call_Utility (Absi_Function, "absi", 2157319888, [X_Argument'Address], Result'Address);
      return Long_Long_Integer (Result);
   end Absi;

   Sign_Function : Runtime.Utility_Cache;

   function Sign (X : Godot.Variant) return Godot.Variant is
      Result : aliased Godot.Variant;
   begin
      Runtime.Call_Utility (Sign_Function, "sign", 4776452, [X.Value.Native'Address], Result.Value.Native'Address);
      return Result;
   end Sign;

   Signf_Function : Runtime.Utility_Cache;

   function Signf (X : Long_Float) return Long_Float is
      X_Argument : aliased constant Long_Float := X;
      Result : aliased Long_Float := 0.0;
   begin
      Runtime.Call_Utility (Signf_Function, "signf", 2140049587, [X_Argument'Address], Result'Address);
      return Result;
   end Signf;

   Signi_Function : Runtime.Utility_Cache;

   function Signi (X : Long_Long_Integer) return Long_Long_Integer is
      X_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (X);
      Result : aliased Interfaces.Integer_64 := 0;
   begin
      Runtime.Call_Utility (Signi_Function, "signi", 2157319888, [X_Argument'Address], Result'Address);
      return Long_Long_Integer (Result);
   end Signi;

   Snapped_Function : Runtime.Utility_Cache;

   function Snapped (X : Godot.Variant; Step : Godot.Variant) return Godot.Variant is
      Result : aliased Godot.Variant;
   begin
      Runtime.Call_Utility (Snapped_Function, "snapped", 459914704, [X.Value.Native'Address,
         Step.Value.Native'Address], Result.Value.Native'Address);
      return Result;
   end Snapped;

   Snappedf_Function : Runtime.Utility_Cache;

   function Snappedf (X : Long_Float; Step : Long_Float) return Long_Float is
      X_Argument : aliased constant Long_Float := X;
      Step_Argument : aliased constant Long_Float := Step;
      Result : aliased Long_Float := 0.0;
   begin
      Runtime.Call_Utility (Snappedf_Function, "snappedf", 92296394, [X_Argument'Address, Step_Argument'Address],
         Result'Address);
      return Result;
   end Snappedf;

   Snappedi_Function : Runtime.Utility_Cache;

   function Snappedi (X : Long_Float; Step : Long_Long_Integer) return Long_Long_Integer is
      X_Argument : aliased constant Long_Float := X;
      Step_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Step);
      Result : aliased Interfaces.Integer_64 := 0;
   begin
      Runtime.Call_Utility (Snappedi_Function, "snappedi", 3570758393, [X_Argument'Address, Step_Argument'Address],
         Result'Address);
      return Long_Long_Integer (Result);
   end Snappedi;

   Pow_Function : Runtime.Utility_Cache;

   function Pow (Base : Long_Float; Exp : Long_Float) return Long_Float is
      Base_Argument : aliased constant Long_Float := Base;
      Exp_Argument : aliased constant Long_Float := Exp;
      Result : aliased Long_Float := 0.0;
   begin
      Runtime.Call_Utility (Pow_Function, "pow", 92296394, [Base_Argument'Address, Exp_Argument'Address],
         Result'Address);
      return Result;
   end Pow;

   Log_Function : Runtime.Utility_Cache;

   function Log (X : Long_Float) return Long_Float is
      X_Argument : aliased constant Long_Float := X;
      Result : aliased Long_Float := 0.0;
   begin
      Runtime.Call_Utility (Log_Function, "log", 2140049587, [X_Argument'Address], Result'Address);
      return Result;
   end Log;

   Exp_Function : Runtime.Utility_Cache;

   function Exp (X : Long_Float) return Long_Float is
      X_Argument : aliased constant Long_Float := X;
      Result : aliased Long_Float := 0.0;
   begin
      Runtime.Call_Utility (Exp_Function, "exp", 2140049587, [X_Argument'Address], Result'Address);
      return Result;
   end Exp;

   Is_Nan_Function : Runtime.Utility_Cache;

   function Is_Nan (X : Long_Float) return Boolean is
      X_Argument : aliased constant Long_Float := X;
      Result : aliased Interfaces.Unsigned_8 := 0;
   begin
      Runtime.Call_Utility (Is_Nan_Function, "is_nan", 3569215213, [X_Argument'Address], Result'Address);
      return Result /= 0;
   end Is_Nan;

   Is_Inf_Function : Runtime.Utility_Cache;

   function Is_Inf (X : Long_Float) return Boolean is
      X_Argument : aliased constant Long_Float := X;
      Result : aliased Interfaces.Unsigned_8 := 0;
   begin
      Runtime.Call_Utility (Is_Inf_Function, "is_inf", 3569215213, [X_Argument'Address], Result'Address);
      return Result /= 0;
   end Is_Inf;

   Is_Equal_Approx_Function : Runtime.Utility_Cache;

   function Is_Equal_Approx (A : Long_Float; B : Long_Float) return Boolean is
      A_Argument : aliased constant Long_Float := A;
      B_Argument : aliased constant Long_Float := B;
      Result : aliased Interfaces.Unsigned_8 := 0;
   begin
      Runtime.Call_Utility (Is_Equal_Approx_Function, "is_equal_approx", 1400789633, [A_Argument'Address,
         B_Argument'Address], Result'Address);
      return Result /= 0;
   end Is_Equal_Approx;

   Is_Zero_Approx_Function : Runtime.Utility_Cache;

   function Is_Zero_Approx (X : Long_Float) return Boolean is
      X_Argument : aliased constant Long_Float := X;
      Result : aliased Interfaces.Unsigned_8 := 0;
   begin
      Runtime.Call_Utility (Is_Zero_Approx_Function, "is_zero_approx", 3569215213, [X_Argument'Address],
         Result'Address);
      return Result /= 0;
   end Is_Zero_Approx;

   Is_Finite_Function : Runtime.Utility_Cache;

   function Is_Finite (X : Long_Float) return Boolean is
      X_Argument : aliased constant Long_Float := X;
      Result : aliased Interfaces.Unsigned_8 := 0;
   begin
      Runtime.Call_Utility (Is_Finite_Function, "is_finite", 3569215213, [X_Argument'Address], Result'Address);
      return Result /= 0;
   end Is_Finite;

   Ease_Function : Runtime.Utility_Cache;

   function Ease (X : Long_Float; Curve : Long_Float) return Long_Float is
      X_Argument : aliased constant Long_Float := X;
      Curve_Argument : aliased constant Long_Float := Curve;
      Result : aliased Long_Float := 0.0;
   begin
      Runtime.Call_Utility (Ease_Function, "ease", 92296394, [X_Argument'Address, Curve_Argument'Address],
         Result'Address);
      return Result;
   end Ease;

   Step_Decimals_Function : Runtime.Utility_Cache;

   function Step_Decimals (X : Long_Float) return Long_Long_Integer is
      X_Argument : aliased constant Long_Float := X;
      Result : aliased Interfaces.Integer_64 := 0;
   begin
      Runtime.Call_Utility (Step_Decimals_Function, "step_decimals", 2780425386, [X_Argument'Address], Result'Address);
      return Long_Long_Integer (Result);
   end Step_Decimals;

   Lerp_Function : Runtime.Utility_Cache;

   function Lerp
     (From   : Godot.Variant;
      To     : Godot.Variant;
      Weight : Godot.Variant) return Godot.Variant is
      Result : aliased Godot.Variant;
   begin
      Runtime.Call_Utility (Lerp_Function, "lerp", 3389874542, [From.Value.Native'Address, To.Value.Native'Address,
         Weight.Value.Native'Address], Result.Value.Native'Address);
      return Result;
   end Lerp;

   Lerpf_Function : Runtime.Utility_Cache;

   function Lerpf
     (From   : Long_Float;
      To     : Long_Float;
      Weight : Long_Float) return Long_Float is
      From_Argument : aliased constant Long_Float := From;
      To_Argument : aliased constant Long_Float := To;
      Weight_Argument : aliased constant Long_Float := Weight;
      Result : aliased Long_Float := 0.0;
   begin
      Runtime.Call_Utility (Lerpf_Function, "lerpf", 998901048, [From_Argument'Address, To_Argument'Address,
         Weight_Argument'Address], Result'Address);
      return Result;
   end Lerpf;

   Cubic_Interpolate_Function : Runtime.Utility_Cache;

   function Cubic_Interpolate
     (From   : Long_Float;
      To     : Long_Float;
      Pre    : Long_Float;
      Post   : Long_Float;
      Weight : Long_Float) return Long_Float is
      From_Argument : aliased constant Long_Float := From;
      To_Argument : aliased constant Long_Float := To;
      Pre_Argument : aliased constant Long_Float := Pre;
      Post_Argument : aliased constant Long_Float := Post;
      Weight_Argument : aliased constant Long_Float := Weight;
      Result : aliased Long_Float := 0.0;
   begin
      Runtime.Call_Utility (Cubic_Interpolate_Function, "cubic_interpolate", 1090965791, [From_Argument'Address,
         To_Argument'Address, Pre_Argument'Address, Post_Argument'Address, Weight_Argument'Address], Result'Address);
      return Result;
   end Cubic_Interpolate;

   Cubic_Interpolate_Angle_Function : Runtime.Utility_Cache;

   function Cubic_Interpolate_Angle
     (From   : Long_Float;
      To     : Long_Float;
      Pre    : Long_Float;
      Post   : Long_Float;
      Weight : Long_Float) return Long_Float is
      From_Argument : aliased constant Long_Float := From;
      To_Argument : aliased constant Long_Float := To;
      Pre_Argument : aliased constant Long_Float := Pre;
      Post_Argument : aliased constant Long_Float := Post;
      Weight_Argument : aliased constant Long_Float := Weight;
      Result : aliased Long_Float := 0.0;
   begin
      Runtime.Call_Utility (Cubic_Interpolate_Angle_Function, "cubic_interpolate_angle", 1090965791,
         [From_Argument'Address, To_Argument'Address, Pre_Argument'Address, Post_Argument'Address,
         Weight_Argument'Address], Result'Address);
      return Result;
   end Cubic_Interpolate_Angle;

   Cubic_Interpolate_In_Time_Function : Runtime.Utility_Cache;

   function Cubic_Interpolate_In_Time
     (From   : Long_Float;
      To     : Long_Float;
      Pre    : Long_Float;
      Post   : Long_Float;
      Weight : Long_Float;
      To_T   : Long_Float;
      Pre_T  : Long_Float;
      Post_T : Long_Float) return Long_Float is
      From_Argument : aliased constant Long_Float := From;
      To_Argument : aliased constant Long_Float := To;
      Pre_Argument : aliased constant Long_Float := Pre;
      Post_Argument : aliased constant Long_Float := Post;
      Weight_Argument : aliased constant Long_Float := Weight;
      To_T_Argument : aliased constant Long_Float := To_T;
      Pre_T_Argument : aliased constant Long_Float := Pre_T;
      Post_T_Argument : aliased constant Long_Float := Post_T;
      Result : aliased Long_Float := 0.0;
   begin
      Runtime.Call_Utility (Cubic_Interpolate_In_Time_Function, "cubic_interpolate_in_time", 388121036,
         [From_Argument'Address, To_Argument'Address, Pre_Argument'Address, Post_Argument'Address,
         Weight_Argument'Address, To_T_Argument'Address, Pre_T_Argument'Address, Post_T_Argument'Address],
         Result'Address);
      return Result;
   end Cubic_Interpolate_In_Time;

   Cubic_Interpolate_Angle_In_Time_Function : Runtime.Utility_Cache;

   function Cubic_Interpolate_Angle_In_Time
     (From   : Long_Float;
      To     : Long_Float;
      Pre    : Long_Float;
      Post   : Long_Float;
      Weight : Long_Float;
      To_T   : Long_Float;
      Pre_T  : Long_Float;
      Post_T : Long_Float) return Long_Float is
      From_Argument : aliased constant Long_Float := From;
      To_Argument : aliased constant Long_Float := To;
      Pre_Argument : aliased constant Long_Float := Pre;
      Post_Argument : aliased constant Long_Float := Post;
      Weight_Argument : aliased constant Long_Float := Weight;
      To_T_Argument : aliased constant Long_Float := To_T;
      Pre_T_Argument : aliased constant Long_Float := Pre_T;
      Post_T_Argument : aliased constant Long_Float := Post_T;
      Result : aliased Long_Float := 0.0;
   begin
      Runtime.Call_Utility (Cubic_Interpolate_Angle_In_Time_Function, "cubic_interpolate_angle_in_time", 388121036,
         [From_Argument'Address, To_Argument'Address, Pre_Argument'Address, Post_Argument'Address,
         Weight_Argument'Address, To_T_Argument'Address, Pre_T_Argument'Address, Post_T_Argument'Address],
         Result'Address);
      return Result;
   end Cubic_Interpolate_Angle_In_Time;

   Bezier_Interpolate_Function : Runtime.Utility_Cache;

   function Bezier_Interpolate
     (Start     : Long_Float;
      Control_1 : Long_Float;
      Control_2 : Long_Float;
      End_Value : Long_Float;
      T         : Long_Float) return Long_Float is
      Start_Argument : aliased constant Long_Float := Start;
      Control_1_Argument : aliased constant Long_Float := Control_1;
      Control_2_Argument : aliased constant Long_Float := Control_2;
      End_Value_Argument : aliased constant Long_Float := End_Value;
      T_Argument : aliased constant Long_Float := T;
      Result : aliased Long_Float := 0.0;
   begin
      Runtime.Call_Utility (Bezier_Interpolate_Function, "bezier_interpolate", 1090965791, [Start_Argument'Address,
         Control_1_Argument'Address, Control_2_Argument'Address, End_Value_Argument'Address, T_Argument'Address],
         Result'Address);
      return Result;
   end Bezier_Interpolate;

   Bezier_Derivative_Function : Runtime.Utility_Cache;

   function Bezier_Derivative
     (Start     : Long_Float;
      Control_1 : Long_Float;
      Control_2 : Long_Float;
      End_Value : Long_Float;
      T         : Long_Float) return Long_Float is
      Start_Argument : aliased constant Long_Float := Start;
      Control_1_Argument : aliased constant Long_Float := Control_1;
      Control_2_Argument : aliased constant Long_Float := Control_2;
      End_Value_Argument : aliased constant Long_Float := End_Value;
      T_Argument : aliased constant Long_Float := T;
      Result : aliased Long_Float := 0.0;
   begin
      Runtime.Call_Utility (Bezier_Derivative_Function, "bezier_derivative", 1090965791, [Start_Argument'Address,
         Control_1_Argument'Address, Control_2_Argument'Address, End_Value_Argument'Address, T_Argument'Address],
         Result'Address);
      return Result;
   end Bezier_Derivative;

   Angle_Difference_Function : Runtime.Utility_Cache;

   function Angle_Difference (From : Long_Float; To : Long_Float) return Long_Float is
      From_Argument : aliased constant Long_Float := From;
      To_Argument : aliased constant Long_Float := To;
      Result : aliased Long_Float := 0.0;
   begin
      Runtime.Call_Utility (Angle_Difference_Function, "angle_difference", 92296394, [From_Argument'Address,
         To_Argument'Address], Result'Address);
      return Result;
   end Angle_Difference;

   Lerp_Angle_Function : Runtime.Utility_Cache;

   function Lerp_Angle
     (From   : Long_Float;
      To     : Long_Float;
      Weight : Long_Float) return Long_Float is
      From_Argument : aliased constant Long_Float := From;
      To_Argument : aliased constant Long_Float := To;
      Weight_Argument : aliased constant Long_Float := Weight;
      Result : aliased Long_Float := 0.0;
   begin
      Runtime.Call_Utility (Lerp_Angle_Function, "lerp_angle", 998901048, [From_Argument'Address, To_Argument'Address,
         Weight_Argument'Address], Result'Address);
      return Result;
   end Lerp_Angle;

   Inverse_Lerp_Function : Runtime.Utility_Cache;

   function Inverse_Lerp
     (From   : Long_Float;
      To     : Long_Float;
      Weight : Long_Float) return Long_Float is
      From_Argument : aliased constant Long_Float := From;
      To_Argument : aliased constant Long_Float := To;
      Weight_Argument : aliased constant Long_Float := Weight;
      Result : aliased Long_Float := 0.0;
   begin
      Runtime.Call_Utility (Inverse_Lerp_Function, "inverse_lerp", 998901048, [From_Argument'Address,
         To_Argument'Address, Weight_Argument'Address], Result'Address);
      return Result;
   end Inverse_Lerp;

   Remap_Function : Runtime.Utility_Cache;

   function Remap
     (Value  : Long_Float;
      Istart : Long_Float;
      Istop  : Long_Float;
      Ostart : Long_Float;
      Ostop  : Long_Float) return Long_Float is
      Value_Argument : aliased constant Long_Float := Value;
      Istart_Argument : aliased constant Long_Float := Istart;
      Istop_Argument : aliased constant Long_Float := Istop;
      Ostart_Argument : aliased constant Long_Float := Ostart;
      Ostop_Argument : aliased constant Long_Float := Ostop;
      Result : aliased Long_Float := 0.0;
   begin
      Runtime.Call_Utility (Remap_Function, "remap", 1090965791, [Value_Argument'Address, Istart_Argument'Address,
         Istop_Argument'Address, Ostart_Argument'Address, Ostop_Argument'Address], Result'Address);
      return Result;
   end Remap;

   Smoothstep_Function : Runtime.Utility_Cache;

   function Smoothstep
     (From : Long_Float;
      To   : Long_Float;
      X    : Long_Float) return Long_Float is
      From_Argument : aliased constant Long_Float := From;
      To_Argument : aliased constant Long_Float := To;
      X_Argument : aliased constant Long_Float := X;
      Result : aliased Long_Float := 0.0;
   begin
      Runtime.Call_Utility (Smoothstep_Function, "smoothstep", 998901048, [From_Argument'Address, To_Argument'Address,
         X_Argument'Address], Result'Address);
      return Result;
   end Smoothstep;

   Move_Toward_Function : Runtime.Utility_Cache;

   function Move_Toward
     (From        : Long_Float;
      To          : Long_Float;
      Delta_Value : Long_Float) return Long_Float is
      From_Argument : aliased constant Long_Float := From;
      To_Argument : aliased constant Long_Float := To;
      Delta_Value_Argument : aliased constant Long_Float := Delta_Value;
      Result : aliased Long_Float := 0.0;
   begin
      Runtime.Call_Utility (Move_Toward_Function, "move_toward", 998901048, [From_Argument'Address,
         To_Argument'Address, Delta_Value_Argument'Address], Result'Address);
      return Result;
   end Move_Toward;

   Rotate_Toward_Function : Runtime.Utility_Cache;

   function Rotate_Toward
     (From        : Long_Float;
      To          : Long_Float;
      Delta_Value : Long_Float) return Long_Float is
      From_Argument : aliased constant Long_Float := From;
      To_Argument : aliased constant Long_Float := To;
      Delta_Value_Argument : aliased constant Long_Float := Delta_Value;
      Result : aliased Long_Float := 0.0;
   begin
      Runtime.Call_Utility (Rotate_Toward_Function, "rotate_toward", 998901048, [From_Argument'Address,
         To_Argument'Address, Delta_Value_Argument'Address], Result'Address);
      return Result;
   end Rotate_Toward;

   Deg_To_Rad_Function : Runtime.Utility_Cache;

   function Deg_To_Rad (Deg : Long_Float) return Long_Float is
      Deg_Argument : aliased constant Long_Float := Deg;
      Result : aliased Long_Float := 0.0;
   begin
      Runtime.Call_Utility (Deg_To_Rad_Function, "deg_to_rad", 2140049587, [Deg_Argument'Address], Result'Address);
      return Result;
   end Deg_To_Rad;

   Rad_To_Deg_Function : Runtime.Utility_Cache;

   function Rad_To_Deg (Rad : Long_Float) return Long_Float is
      Rad_Argument : aliased constant Long_Float := Rad;
      Result : aliased Long_Float := 0.0;
   begin
      Runtime.Call_Utility (Rad_To_Deg_Function, "rad_to_deg", 2140049587, [Rad_Argument'Address], Result'Address);
      return Result;
   end Rad_To_Deg;

   Linear_To_Db_Function : Runtime.Utility_Cache;

   function Linear_To_Db (Lin : Long_Float) return Long_Float is
      Lin_Argument : aliased constant Long_Float := Lin;
      Result : aliased Long_Float := 0.0;
   begin
      Runtime.Call_Utility (Linear_To_Db_Function, "linear_to_db", 2140049587, [Lin_Argument'Address], Result'Address);
      return Result;
   end Linear_To_Db;

   Db_To_Linear_Function : Runtime.Utility_Cache;

   function Db_To_Linear (Db : Long_Float) return Long_Float is
      Db_Argument : aliased constant Long_Float := Db;
      Result : aliased Long_Float := 0.0;
   begin
      Runtime.Call_Utility (Db_To_Linear_Function, "db_to_linear", 2140049587, [Db_Argument'Address], Result'Address);
      return Result;
   end Db_To_Linear;

   Wrap_Function : Runtime.Utility_Cache;

   function Wrap
     (Value : Godot.Variant;
      Min   : Godot.Variant;
      Max   : Godot.Variant) return Godot.Variant is
      Result : aliased Godot.Variant;
   begin
      Runtime.Call_Utility (Wrap_Function, "wrap", 3389874542, [Value.Value.Native'Address, Min.Value.Native'Address,
         Max.Value.Native'Address], Result.Value.Native'Address);
      return Result;
   end Wrap;

   Wrapi_Function : Runtime.Utility_Cache;

   function Wrapi
     (Value : Long_Long_Integer;
      Min   : Long_Long_Integer;
      Max   : Long_Long_Integer) return Long_Long_Integer is
      Value_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Value);
      Min_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Min);
      Max_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Max);
      Result : aliased Interfaces.Integer_64 := 0;
   begin
      Runtime.Call_Utility (Wrapi_Function, "wrapi", 650295447, [Value_Argument'Address, Min_Argument'Address,
         Max_Argument'Address], Result'Address);
      return Long_Long_Integer (Result);
   end Wrapi;

   Wrapf_Function : Runtime.Utility_Cache;

   function Wrapf
     (Value : Long_Float;
      Min   : Long_Float;
      Max   : Long_Float) return Long_Float is
      Value_Argument : aliased constant Long_Float := Value;
      Min_Argument : aliased constant Long_Float := Min;
      Max_Argument : aliased constant Long_Float := Max;
      Result : aliased Long_Float := 0.0;
   begin
      Runtime.Call_Utility (Wrapf_Function, "wrapf", 998901048, [Value_Argument'Address, Min_Argument'Address,
         Max_Argument'Address], Result'Address);
      return Result;
   end Wrapf;

   Max_Function : Runtime.Utility_Cache;

   function Max (Arguments : Godot.Variant_Array) return Godot.Variant is
      Result : aliased Godot.Variant;
   begin
      Runtime.Call_Utility (Max_Function, "max", 3896050336, Godot.Addresses (Arguments), Result.Value.Native'Address);
      return Result;
   end Max;

   Maxi_Function : Runtime.Utility_Cache;

   function Maxi (A : Long_Long_Integer; B : Long_Long_Integer) return Long_Long_Integer is
      A_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (A);
      B_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (B);
      Result : aliased Interfaces.Integer_64 := 0;
   begin
      Runtime.Call_Utility (Maxi_Function, "maxi", 3133453818, [A_Argument'Address, B_Argument'Address],
         Result'Address);
      return Long_Long_Integer (Result);
   end Maxi;

   Maxf_Function : Runtime.Utility_Cache;

   function Maxf (A : Long_Float; B : Long_Float) return Long_Float is
      A_Argument : aliased constant Long_Float := A;
      B_Argument : aliased constant Long_Float := B;
      Result : aliased Long_Float := 0.0;
   begin
      Runtime.Call_Utility (Maxf_Function, "maxf", 92296394, [A_Argument'Address, B_Argument'Address], Result'Address);
      return Result;
   end Maxf;

   Min_Function : Runtime.Utility_Cache;

   function Min (Arguments : Godot.Variant_Array) return Godot.Variant is
      Result : aliased Godot.Variant;
   begin
      Runtime.Call_Utility (Min_Function, "min", 3896050336, Godot.Addresses (Arguments), Result.Value.Native'Address);
      return Result;
   end Min;

   Mini_Function : Runtime.Utility_Cache;

   function Mini (A : Long_Long_Integer; B : Long_Long_Integer) return Long_Long_Integer is
      A_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (A);
      B_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (B);
      Result : aliased Interfaces.Integer_64 := 0;
   begin
      Runtime.Call_Utility (Mini_Function, "mini", 3133453818, [A_Argument'Address, B_Argument'Address],
         Result'Address);
      return Long_Long_Integer (Result);
   end Mini;

   Minf_Function : Runtime.Utility_Cache;

   function Minf (A : Long_Float; B : Long_Float) return Long_Float is
      A_Argument : aliased constant Long_Float := A;
      B_Argument : aliased constant Long_Float := B;
      Result : aliased Long_Float := 0.0;
   begin
      Runtime.Call_Utility (Minf_Function, "minf", 92296394, [A_Argument'Address, B_Argument'Address], Result'Address);
      return Result;
   end Minf;

   Clamp_Function : Runtime.Utility_Cache;

   function Clamp
     (Value : Godot.Variant;
      Min   : Godot.Variant;
      Max   : Godot.Variant) return Godot.Variant is
      Result : aliased Godot.Variant;
   begin
      Runtime.Call_Utility (Clamp_Function, "clamp", 3389874542, [Value.Value.Native'Address,
         Min.Value.Native'Address, Max.Value.Native'Address], Result.Value.Native'Address);
      return Result;
   end Clamp;

   Clampi_Function : Runtime.Utility_Cache;

   function Clampi
     (Value : Long_Long_Integer;
      Min   : Long_Long_Integer;
      Max   : Long_Long_Integer) return Long_Long_Integer is
      Value_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Value);
      Min_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Min);
      Max_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Max);
      Result : aliased Interfaces.Integer_64 := 0;
   begin
      Runtime.Call_Utility (Clampi_Function, "clampi", 650295447, [Value_Argument'Address, Min_Argument'Address,
         Max_Argument'Address], Result'Address);
      return Long_Long_Integer (Result);
   end Clampi;

   Clampf_Function : Runtime.Utility_Cache;

   function Clampf
     (Value : Long_Float;
      Min   : Long_Float;
      Max   : Long_Float) return Long_Float is
      Value_Argument : aliased constant Long_Float := Value;
      Min_Argument : aliased constant Long_Float := Min;
      Max_Argument : aliased constant Long_Float := Max;
      Result : aliased Long_Float := 0.0;
   begin
      Runtime.Call_Utility (Clampf_Function, "clampf", 998901048, [Value_Argument'Address, Min_Argument'Address,
         Max_Argument'Address], Result'Address);
      return Result;
   end Clampf;

   Nearest_Po_2_Function : Runtime.Utility_Cache;

   function Nearest_Po_2 (Value : Long_Long_Integer) return Long_Long_Integer is
      Value_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Value);
      Result : aliased Interfaces.Integer_64 := 0;
   begin
      Runtime.Call_Utility (Nearest_Po_2_Function, "nearest_po2", 2157319888, [Value_Argument'Address], Result'Address);
      return Long_Long_Integer (Result);
   end Nearest_Po_2;

   Pingpong_Function : Runtime.Utility_Cache;

   function Pingpong (Value : Long_Float; Length : Long_Float) return Long_Float is
      Value_Argument : aliased constant Long_Float := Value;
      Length_Argument : aliased constant Long_Float := Length;
      Result : aliased Long_Float := 0.0;
   begin
      Runtime.Call_Utility (Pingpong_Function, "pingpong", 92296394, [Value_Argument'Address,
         Length_Argument'Address], Result'Address);
      return Result;
   end Pingpong;

   Randomize_Function : Runtime.Utility_Cache;

   procedure Randomize is
   begin
      Runtime.Call_Utility (Randomize_Function, "randomize", 1691721052, Runtime.NO_ARGUMENTS, System.Null_Address);
   end Randomize;

   Randi_Function : Runtime.Utility_Cache;

   function Randi return Long_Long_Integer is
      Result : aliased Interfaces.Integer_64 := 0;
   begin
      Runtime.Call_Utility (Randi_Function, "randi", 701202648, Runtime.NO_ARGUMENTS, Result'Address);
      return Long_Long_Integer (Result);
   end Randi;

   Randf_Function : Runtime.Utility_Cache;

   function Randf return Long_Float is
      Result : aliased Long_Float := 0.0;
   begin
      Runtime.Call_Utility (Randf_Function, "randf", 2086227845, Runtime.NO_ARGUMENTS, Result'Address);
      return Result;
   end Randf;

   Randi_Range_Function : Runtime.Utility_Cache;

   function Randi_Range (From : Long_Long_Integer; To : Long_Long_Integer) return Long_Long_Integer is
      From_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (From);
      To_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (To);
      Result : aliased Interfaces.Integer_64 := 0;
   begin
      Runtime.Call_Utility (Randi_Range_Function, "randi_range", 3133453818, [From_Argument'Address,
         To_Argument'Address], Result'Address);
      return Long_Long_Integer (Result);
   end Randi_Range;

   Randf_Range_Function : Runtime.Utility_Cache;

   function Randf_Range (From : Long_Float; To : Long_Float) return Long_Float is
      From_Argument : aliased constant Long_Float := From;
      To_Argument : aliased constant Long_Float := To;
      Result : aliased Long_Float := 0.0;
   begin
      Runtime.Call_Utility (Randf_Range_Function, "randf_range", 92296394, [From_Argument'Address,
         To_Argument'Address], Result'Address);
      return Result;
   end Randf_Range;

   Randfn_Function : Runtime.Utility_Cache;

   function Randfn (Mean : Long_Float; Deviation : Long_Float) return Long_Float is
      Mean_Argument : aliased constant Long_Float := Mean;
      Deviation_Argument : aliased constant Long_Float := Deviation;
      Result : aliased Long_Float := 0.0;
   begin
      Runtime.Call_Utility (Randfn_Function, "randfn", 92296394, [Mean_Argument'Address, Deviation_Argument'Address],
         Result'Address);
      return Result;
   end Randfn;

   Seed_Function : Runtime.Utility_Cache;

   procedure Seed (Base : Long_Long_Integer) is
      Base_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Base);
   begin
      Runtime.Call_Utility (Seed_Function, "seed", 382931173, [Base_Argument'Address], System.Null_Address);
   end Seed;

   Rand_From_Seed_Function : Runtime.Utility_Cache;

   function Rand_From_Seed (Seed : Long_Long_Integer) return Godot.PackedInt64Array is
      Seed_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Seed);
      Result : aliased Godot.PackedInt64Array;
   begin
      Runtime.Call_Utility (Rand_From_Seed_Function, "rand_from_seed", 1391063685, [Seed_Argument'Address],
         Result.Value.Native'Address);
      return Result;
   end Rand_From_Seed;

   Weakref_Function : Runtime.Utility_Cache;

   function Weakref (Obj : Godot.Variant) return Godot.Variant is
      Result : aliased Godot.Variant;
   begin
      Runtime.Call_Utility (Weakref_Function, "weakref", 4776452, [Obj.Value.Native'Address],
         Result.Value.Native'Address);
      return Result;
   end Weakref;

   Typeof_Function : Runtime.Utility_Cache;

   function Typeof (Variable : Godot.Variant) return Long_Long_Integer is
      Result : aliased Interfaces.Integer_64 := 0;
   begin
      Runtime.Call_Utility (Typeof_Function, "typeof", 326422594, [Variable.Value.Native'Address], Result'Address);
      return Long_Long_Integer (Result);
   end Typeof;

   Type_Convert_Function : Runtime.Utility_Cache;

   function Type_Convert (Variant_Value : Godot.Variant; Type_Value : Long_Long_Integer) return Godot.Variant is
      Type_Value_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Type_Value);
      Result : aliased Godot.Variant;
   begin
      Runtime.Call_Utility (Type_Convert_Function, "type_convert", 2453062746, [Variant_Value.Value.Native'Address,
         Type_Value_Argument'Address], Result.Value.Native'Address);
      return Result;
   end Type_Convert;

   Str_Function : Runtime.Utility_Cache;

   function Str (Arguments : Godot.Variant_Array) return Godot.GString is
      Result : aliased Godot.GString;
   begin
      Runtime.Call_Utility (Str_Function, "str", 32569176, Godot.Addresses (Arguments), Result.Value.Native'Address);
      return Result;
   end Str;

   Error_String_Function : Runtime.Utility_Cache;

   function Error_String (Error : Long_Long_Integer) return Godot.GString is
      Error_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Error);
      Result : aliased Godot.GString;
   begin
      Runtime.Call_Utility (Error_String_Function, "error_string", 942708242, [Error_Argument'Address],
         Result.Value.Native'Address);
      return Result;
   end Error_String;

   Type_String_Function : Runtime.Utility_Cache;

   function Type_String (Type_Value : Long_Long_Integer) return Godot.GString is
      Type_Value_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Type_Value);
      Result : aliased Godot.GString;
   begin
      Runtime.Call_Utility (Type_String_Function, "type_string", 942708242, [Type_Value_Argument'Address],
         Result.Value.Native'Address);
      return Result;
   end Type_String;

   Print_Function : Runtime.Utility_Cache;

   procedure Print (Arguments : Godot.Variant_Array) is
   begin
      Runtime.Call_Utility (Print_Function, "print", 2648703342, Godot.Addresses (Arguments), System.Null_Address);
   end Print;

   Print_Rich_Function : Runtime.Utility_Cache;

   procedure Print_Rich (Arguments : Godot.Variant_Array) is
   begin
      Runtime.Call_Utility (Print_Rich_Function, "print_rich", 2648703342, Godot.Addresses (Arguments),
         System.Null_Address);
   end Print_Rich;

   Printerr_Function : Runtime.Utility_Cache;

   procedure Printerr (Arguments : Godot.Variant_Array) is
   begin
      Runtime.Call_Utility (Printerr_Function, "printerr", 2648703342, Godot.Addresses (Arguments),
         System.Null_Address);
   end Printerr;

   Printt_Function : Runtime.Utility_Cache;

   procedure Printt (Arguments : Godot.Variant_Array) is
   begin
      Runtime.Call_Utility (Printt_Function, "printt", 2648703342, Godot.Addresses (Arguments), System.Null_Address);
   end Printt;

   Prints_Function : Runtime.Utility_Cache;

   procedure Prints (Arguments : Godot.Variant_Array) is
   begin
      Runtime.Call_Utility (Prints_Function, "prints", 2648703342, Godot.Addresses (Arguments), System.Null_Address);
   end Prints;

   Printraw_Function : Runtime.Utility_Cache;

   procedure Printraw (Arguments : Godot.Variant_Array) is
   begin
      Runtime.Call_Utility (Printraw_Function, "printraw", 2648703342, Godot.Addresses (Arguments),
         System.Null_Address);
   end Printraw;

   Print_Verbose_Function : Runtime.Utility_Cache;

   procedure Print_Verbose (Arguments : Godot.Variant_Array) is
   begin
      Runtime.Call_Utility (Print_Verbose_Function, "print_verbose", 2648703342, Godot.Addresses (Arguments),
         System.Null_Address);
   end Print_Verbose;

   Push_Error_Function : Runtime.Utility_Cache;

   procedure Push_Error (Arguments : Godot.Variant_Array) is
   begin
      Runtime.Call_Utility (Push_Error_Function, "push_error", 2648703342, Godot.Addresses (Arguments),
         System.Null_Address);
   end Push_Error;

   Push_Warning_Function : Runtime.Utility_Cache;

   procedure Push_Warning (Arguments : Godot.Variant_Array) is
   begin
      Runtime.Call_Utility (Push_Warning_Function, "push_warning", 2648703342, Godot.Addresses (Arguments),
         System.Null_Address);
   end Push_Warning;

   Var_To_Str_Function : Runtime.Utility_Cache;

   function Var_To_Str (Variable : Godot.Variant) return Godot.GString is
      Result : aliased Godot.GString;
   begin
      Runtime.Call_Utility (Var_To_Str_Function, "var_to_str", 866625479, [Variable.Value.Native'Address],
         Result.Value.Native'Address);
      return Result;
   end Var_To_Str;

   Str_To_Var_Function : Runtime.Utility_Cache;

   function Str_To_Var (String : Godot.GString) return Godot.Variant is
      Result : aliased Godot.Variant;
   begin
      Runtime.Call_Utility (Str_To_Var_Function, "str_to_var", 1891498491, [String.Value.Native'Address],
         Result.Value.Native'Address);
      return Result;
   end Str_To_Var;

   Var_To_Bytes_Function : Runtime.Utility_Cache;

   function Var_To_Bytes (Variable : Godot.Variant) return Godot.PackedByteArray is
      Result : aliased Godot.PackedByteArray;
   begin
      Runtime.Call_Utility (Var_To_Bytes_Function, "var_to_bytes", 2947269930, [Variable.Value.Native'Address],
         Result.Value.Native'Address);
      return Result;
   end Var_To_Bytes;

   Bytes_To_Var_Function : Runtime.Utility_Cache;

   function Bytes_To_Var (Bytes : Godot.PackedByteArray) return Godot.Variant is
      Result : aliased Godot.Variant;
   begin
      Runtime.Call_Utility (Bytes_To_Var_Function, "bytes_to_var", 4249819452, [Bytes.Value.Native'Address],
         Result.Value.Native'Address);
      return Result;
   end Bytes_To_Var;

   Var_To_Bytes_With_Objects_Function : Runtime.Utility_Cache;

   function Var_To_Bytes_With_Objects (Variable : Godot.Variant) return Godot.PackedByteArray is
      Result : aliased Godot.PackedByteArray;
   begin
      Runtime.Call_Utility (Var_To_Bytes_With_Objects_Function, "var_to_bytes_with_objects", 2947269930,
         [Variable.Value.Native'Address], Result.Value.Native'Address);
      return Result;
   end Var_To_Bytes_With_Objects;

   Bytes_To_Var_With_Objects_Function : Runtime.Utility_Cache;

   function Bytes_To_Var_With_Objects (Bytes : Godot.PackedByteArray) return Godot.Variant is
      Result : aliased Godot.Variant;
   begin
      Runtime.Call_Utility (Bytes_To_Var_With_Objects_Function, "bytes_to_var_with_objects", 4249819452,
         [Bytes.Value.Native'Address], Result.Value.Native'Address);
      return Result;
   end Bytes_To_Var_With_Objects;

   Hash_Function : Runtime.Utility_Cache;

   function Hash (Variable : Godot.Variant) return Long_Long_Integer is
      Result : aliased Interfaces.Integer_64 := 0;
   begin
      Runtime.Call_Utility (Hash_Function, "hash", 326422594, [Variable.Value.Native'Address], Result'Address);
      return Long_Long_Integer (Result);
   end Hash;

   Instance_From_Id_Function : Runtime.Utility_Cache;

   function Instance_From_Id (Instance_Id : Long_Long_Integer) return Godot.Wrapper'Class is
      Instance_Id_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Instance_Id);
      Result : aliased System.Address := System.Null_Address;
   begin
      Runtime.Call_Utility (Instance_From_Id_Function, "instance_from_id", 1156694636, [Instance_Id_Argument'Address],
         Result'Address);
      return Runtime.Wrap (Result, Godot.Object.Object'Tag, Counted => False, Owned => True);
   end Instance_From_Id;

   Is_Instance_Id_Valid_Function : Runtime.Utility_Cache;

   function Is_Instance_Id_Valid (Id : Long_Long_Integer) return Boolean is
      Id_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Id);
      Result : aliased Interfaces.Unsigned_8 := 0;
   begin
      Runtime.Call_Utility (Is_Instance_Id_Valid_Function, "is_instance_id_valid", 2232439758, [Id_Argument'Address],
         Result'Address);
      return Result /= 0;
   end Is_Instance_Id_Valid;

   Is_Instance_Valid_Function : Runtime.Utility_Cache;

   function Is_Instance_Valid (Instance : Godot.Variant) return Boolean is
      Result : aliased Interfaces.Unsigned_8 := 0;
   begin
      Runtime.Call_Utility (Is_Instance_Valid_Function, "is_instance_valid", 996128841,
         [Instance.Value.Native'Address], Result'Address);
      return Result /= 0;
   end Is_Instance_Valid;

   Rid_Allocate_Id_Function : Runtime.Utility_Cache;

   function Rid_Allocate_Id return Long_Long_Integer is
      Result : aliased Interfaces.Integer_64 := 0;
   begin
      Runtime.Call_Utility (Rid_Allocate_Id_Function, "rid_allocate_id", 701202648, Runtime.NO_ARGUMENTS,
         Result'Address);
      return Long_Long_Integer (Result);
   end Rid_Allocate_Id;

   Rid_From_Int_64_Function : Runtime.Utility_Cache;

   function Rid_From_Int_64 (Base : Long_Long_Integer) return Godot.RID is
      Base_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Base);
      Result : aliased Godot.RID;
   begin
      Runtime.Call_Utility (Rid_From_Int_64_Function, "rid_from_int64", 3426892196, [Base_Argument'Address],
         Result'Address);
      return Result;
   end Rid_From_Int_64;

   Is_Same_Function : Runtime.Utility_Cache;

   function Is_Same (A : Godot.Variant; B : Godot.Variant) return Boolean is
      Result : aliased Interfaces.Unsigned_8 := 0;
   begin
      Runtime.Call_Utility (Is_Same_Function, "is_same", 1409423524, [A.Value.Native'Address, B.Value.Native'Address],
         Result'Address);
      return Result /= 0;
   end Is_Same;

end Godot.Global_Scope;
