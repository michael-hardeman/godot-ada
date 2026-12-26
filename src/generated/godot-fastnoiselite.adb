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

package body Godot.FastNoiseLite is

   pragma Warnings (Off, "use clause for type*");
   use type Interfaces.Integer_64;
   use type Interfaces.Unsigned_8;
   pragma Warnings (On, "use clause for type*");

   function Make (Handle : System.Address; Counted : Boolean) return Godot.Wrapper'Class is
   begin
      return Result : Godot.FastNoiseLite.FastNoiseLite do
         Godot.Wrapper (Result).Handle := Handle;
         Godot.Wrapper (Result).Counted := Counted;
      end return;
   end Make;

   function Create return FastNoiseLite'Class is
   begin
      return FastNoiseLite'Class (Runtime.Construct_Object ("FastNoiseLite", FastNoiseLite'Tag));
   end Create;

   Set_Noise_Type_Bind : Runtime.Method_Cache;

   procedure Set_Noise_Type (Self : Godot.FastNoiseLite.FastNoiseLite; Type_Value : Godot.FastNoiseLite.NoiseType) is
      Type_Value_Argument : aliased constant Interfaces.Integer_64 :=
        Godot.FastNoiseLite.NoiseType'Enum_Rep (Type_Value);
   begin
      Runtime.Call (Set_Noise_Type_Bind, "FastNoiseLite", "set_noise_type", 2624461392,
         Runtime.Not_Null (Godot.Handle (Self)), [Type_Value_Argument'Address], System.Null_Address);
   end Set_Noise_Type;

   Get_Noise_Type_Bind : Runtime.Method_Cache;

   function Get_Noise_Type (Self : Godot.FastNoiseLite.FastNoiseLite) return Godot.FastNoiseLite.NoiseType is
      Result : aliased Interfaces.Integer_64 := 0;
   begin
      Runtime.Call (Get_Noise_Type_Bind, "FastNoiseLite", "get_noise_type", 1458108610,
         Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, Result'Address);
      return Godot.FastNoiseLite.NoiseType'Enum_Val (Result);
   end Get_Noise_Type;

   Set_Seed_Bind : Runtime.Method_Cache;

   procedure Set_Seed (Self : Godot.FastNoiseLite.FastNoiseLite; Seed : Integer) is
      Seed_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Seed);
   begin
      Runtime.Call (Set_Seed_Bind, "FastNoiseLite", "set_seed", 1286410249, Runtime.Not_Null (Godot.Handle (Self)),
         [Seed_Argument'Address], System.Null_Address);
   end Set_Seed;

   Get_Seed_Bind : Runtime.Method_Cache;

   function Get_Seed (Self : Godot.FastNoiseLite.FastNoiseLite) return Integer is
      Result : aliased Interfaces.Integer_64 := 0;
   begin
      Runtime.Call (Get_Seed_Bind, "FastNoiseLite", "get_seed", 3905245786, Runtime.Not_Null (Godot.Handle (Self)),
         Runtime.NO_ARGUMENTS, Result'Address);
      return Integer (Result);
   end Get_Seed;

   Set_Frequency_Bind : Runtime.Method_Cache;

   procedure Set_Frequency (Self : Godot.FastNoiseLite.FastNoiseLite; Freq : Float) is
      Freq_Argument : aliased constant Long_Float := Long_Float (Freq);
   begin
      Runtime.Call (Set_Frequency_Bind, "FastNoiseLite", "set_frequency", 373806689,
         Runtime.Not_Null (Godot.Handle (Self)), [Freq_Argument'Address], System.Null_Address);
   end Set_Frequency;

   Get_Frequency_Bind : Runtime.Method_Cache;

   function Get_Frequency (Self : Godot.FastNoiseLite.FastNoiseLite) return Float is
      Result : aliased Long_Float := 0.0;
   begin
      Runtime.Call (Get_Frequency_Bind, "FastNoiseLite", "get_frequency", 1740695150,
         Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, Result'Address);
      return Float (Result);
   end Get_Frequency;

   Set_Offset_Bind : Runtime.Method_Cache;

   procedure Set_Offset (Self : Godot.FastNoiseLite.FastNoiseLite; Offset : Godot.Vector3) is
      Offset_Argument : aliased constant Godot.Vector3 := Offset;
   begin
      Runtime.Call (Set_Offset_Bind, "FastNoiseLite", "set_offset", 3460891852,
         Runtime.Not_Null (Godot.Handle (Self)), [Offset_Argument'Address], System.Null_Address);
   end Set_Offset;

   Get_Offset_Bind : Runtime.Method_Cache;

   function Get_Offset (Self : Godot.FastNoiseLite.FastNoiseLite) return Godot.Vector3 is
      Result : aliased Godot.Vector3;
   begin
      Runtime.Call (Get_Offset_Bind, "FastNoiseLite", "get_offset", 3360562783,
         Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, Result'Address);
      return Result;
   end Get_Offset;

   Set_Fractal_Type_Bind : Runtime.Method_Cache;

   procedure Set_Fractal_Type
     (Self       : Godot.FastNoiseLite.FastNoiseLite;
      Type_Value : Godot.FastNoiseLite.FractalType) is
      Type_Value_Argument : aliased constant Interfaces.Integer_64 :=
        Godot.FastNoiseLite.FractalType'Enum_Rep (Type_Value);
   begin
      Runtime.Call (Set_Fractal_Type_Bind, "FastNoiseLite", "set_fractal_type", 4132731174,
         Runtime.Not_Null (Godot.Handle (Self)), [Type_Value_Argument'Address], System.Null_Address);
   end Set_Fractal_Type;

   Get_Fractal_Type_Bind : Runtime.Method_Cache;

   function Get_Fractal_Type (Self : Godot.FastNoiseLite.FastNoiseLite) return Godot.FastNoiseLite.FractalType is
      Result : aliased Interfaces.Integer_64 := 0;
   begin
      Runtime.Call (Get_Fractal_Type_Bind, "FastNoiseLite", "get_fractal_type", 1036889279,
         Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, Result'Address);
      return Godot.FastNoiseLite.FractalType'Enum_Val (Result);
   end Get_Fractal_Type;

   Set_Fractal_Octaves_Bind : Runtime.Method_Cache;

   procedure Set_Fractal_Octaves (Self : Godot.FastNoiseLite.FastNoiseLite; Octave_Count : Integer) is
      Octave_Count_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Octave_Count);
   begin
      Runtime.Call (Set_Fractal_Octaves_Bind, "FastNoiseLite", "set_fractal_octaves", 1286410249,
         Runtime.Not_Null (Godot.Handle (Self)), [Octave_Count_Argument'Address], System.Null_Address);
   end Set_Fractal_Octaves;

   Get_Fractal_Octaves_Bind : Runtime.Method_Cache;

   function Get_Fractal_Octaves (Self : Godot.FastNoiseLite.FastNoiseLite) return Integer is
      Result : aliased Interfaces.Integer_64 := 0;
   begin
      Runtime.Call (Get_Fractal_Octaves_Bind, "FastNoiseLite", "get_fractal_octaves", 3905245786,
         Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, Result'Address);
      return Integer (Result);
   end Get_Fractal_Octaves;

   Set_Fractal_Lacunarity_Bind : Runtime.Method_Cache;

   procedure Set_Fractal_Lacunarity (Self : Godot.FastNoiseLite.FastNoiseLite; Lacunarity : Float) is
      Lacunarity_Argument : aliased constant Long_Float := Long_Float (Lacunarity);
   begin
      Runtime.Call (Set_Fractal_Lacunarity_Bind, "FastNoiseLite", "set_fractal_lacunarity", 373806689,
         Runtime.Not_Null (Godot.Handle (Self)), [Lacunarity_Argument'Address], System.Null_Address);
   end Set_Fractal_Lacunarity;

   Get_Fractal_Lacunarity_Bind : Runtime.Method_Cache;

   function Get_Fractal_Lacunarity (Self : Godot.FastNoiseLite.FastNoiseLite) return Float is
      Result : aliased Long_Float := 0.0;
   begin
      Runtime.Call (Get_Fractal_Lacunarity_Bind, "FastNoiseLite", "get_fractal_lacunarity", 1740695150,
         Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, Result'Address);
      return Float (Result);
   end Get_Fractal_Lacunarity;

   Set_Fractal_Gain_Bind : Runtime.Method_Cache;

   procedure Set_Fractal_Gain (Self : Godot.FastNoiseLite.FastNoiseLite; Gain : Float) is
      Gain_Argument : aliased constant Long_Float := Long_Float (Gain);
   begin
      Runtime.Call (Set_Fractal_Gain_Bind, "FastNoiseLite", "set_fractal_gain", 373806689,
         Runtime.Not_Null (Godot.Handle (Self)), [Gain_Argument'Address], System.Null_Address);
   end Set_Fractal_Gain;

   Get_Fractal_Gain_Bind : Runtime.Method_Cache;

   function Get_Fractal_Gain (Self : Godot.FastNoiseLite.FastNoiseLite) return Float is
      Result : aliased Long_Float := 0.0;
   begin
      Runtime.Call (Get_Fractal_Gain_Bind, "FastNoiseLite", "get_fractal_gain", 1740695150,
         Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, Result'Address);
      return Float (Result);
   end Get_Fractal_Gain;

   Set_Fractal_Weighted_Strength_Bind : Runtime.Method_Cache;

   procedure Set_Fractal_Weighted_Strength (Self : Godot.FastNoiseLite.FastNoiseLite; Weighted_Strength : Float) is
      Weighted_Strength_Argument : aliased constant Long_Float := Long_Float (Weighted_Strength);
   begin
      Runtime.Call (Set_Fractal_Weighted_Strength_Bind, "FastNoiseLite", "set_fractal_weighted_strength", 373806689,
         Runtime.Not_Null (Godot.Handle (Self)), [Weighted_Strength_Argument'Address], System.Null_Address);
   end Set_Fractal_Weighted_Strength;

   Get_Fractal_Weighted_Strength_Bind : Runtime.Method_Cache;

   function Get_Fractal_Weighted_Strength (Self : Godot.FastNoiseLite.FastNoiseLite) return Float is
      Result : aliased Long_Float := 0.0;
   begin
      Runtime.Call (Get_Fractal_Weighted_Strength_Bind, "FastNoiseLite", "get_fractal_weighted_strength", 1740695150,
         Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, Result'Address);
      return Float (Result);
   end Get_Fractal_Weighted_Strength;

   Set_Fractal_Ping_Pong_Strength_Bind : Runtime.Method_Cache;

   procedure Set_Fractal_Ping_Pong_Strength (Self : Godot.FastNoiseLite.FastNoiseLite; Ping_Pong_Strength : Float) is
      Ping_Pong_Strength_Argument : aliased constant Long_Float := Long_Float (Ping_Pong_Strength);
   begin
      Runtime.Call (Set_Fractal_Ping_Pong_Strength_Bind, "FastNoiseLite", "set_fractal_ping_pong_strength", 373806689,
         Runtime.Not_Null (Godot.Handle (Self)), [Ping_Pong_Strength_Argument'Address], System.Null_Address);
   end Set_Fractal_Ping_Pong_Strength;

   Get_Fractal_Ping_Pong_Strength_Bind : Runtime.Method_Cache;

   function Get_Fractal_Ping_Pong_Strength (Self : Godot.FastNoiseLite.FastNoiseLite) return Float is
      Result : aliased Long_Float := 0.0;
   begin
      Runtime.Call (Get_Fractal_Ping_Pong_Strength_Bind, "FastNoiseLite", "get_fractal_ping_pong_strength",
         1740695150, Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, Result'Address);
      return Float (Result);
   end Get_Fractal_Ping_Pong_Strength;

   Set_Cellular_Distance_Function_Bind : Runtime.Method_Cache;

   procedure Set_Cellular_Distance_Function
     (Self : Godot.FastNoiseLite.FastNoiseLite;
      Func : Godot.FastNoiseLite.CellularDistanceFunction) is
      Func_Argument : aliased constant Interfaces.Integer_64 :=
        Godot.FastNoiseLite.CellularDistanceFunction'Enum_Rep (Func);
   begin
      Runtime.Call (Set_Cellular_Distance_Function_Bind, "FastNoiseLite", "set_cellular_distance_function",
         1006013267, Runtime.Not_Null (Godot.Handle (Self)), [Func_Argument'Address], System.Null_Address);
   end Set_Cellular_Distance_Function;

   Get_Cellular_Distance_Function_Bind : Runtime.Method_Cache;

   function Get_Cellular_Distance_Function
     (Self : Godot.FastNoiseLite.FastNoiseLite) return Godot.FastNoiseLite.CellularDistanceFunction is
      Result : aliased Interfaces.Integer_64 := 0;
   begin
      Runtime.Call (Get_Cellular_Distance_Function_Bind, "FastNoiseLite", "get_cellular_distance_function",
         2021274088, Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, Result'Address);
      return Godot.FastNoiseLite.CellularDistanceFunction'Enum_Val (Result);
   end Get_Cellular_Distance_Function;

   Set_Cellular_Jitter_Bind : Runtime.Method_Cache;

   procedure Set_Cellular_Jitter (Self : Godot.FastNoiseLite.FastNoiseLite; Jitter : Float) is
      Jitter_Argument : aliased constant Long_Float := Long_Float (Jitter);
   begin
      Runtime.Call (Set_Cellular_Jitter_Bind, "FastNoiseLite", "set_cellular_jitter", 373806689,
         Runtime.Not_Null (Godot.Handle (Self)), [Jitter_Argument'Address], System.Null_Address);
   end Set_Cellular_Jitter;

   Get_Cellular_Jitter_Bind : Runtime.Method_Cache;

   function Get_Cellular_Jitter (Self : Godot.FastNoiseLite.FastNoiseLite) return Float is
      Result : aliased Long_Float := 0.0;
   begin
      Runtime.Call (Get_Cellular_Jitter_Bind, "FastNoiseLite", "get_cellular_jitter", 1740695150,
         Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, Result'Address);
      return Float (Result);
   end Get_Cellular_Jitter;

   Set_Cellular_Return_Type_Bind : Runtime.Method_Cache;

   procedure Set_Cellular_Return_Type
     (Self : Godot.FastNoiseLite.FastNoiseLite;
      Ret  : Godot.FastNoiseLite.CellularReturnType) is
      Ret_Argument : aliased constant Interfaces.Integer_64 := Godot.FastNoiseLite.CellularReturnType'Enum_Rep (Ret);
   begin
      Runtime.Call (Set_Cellular_Return_Type_Bind, "FastNoiseLite", "set_cellular_return_type", 2654169698,
         Runtime.Not_Null (Godot.Handle (Self)), [Ret_Argument'Address], System.Null_Address);
   end Set_Cellular_Return_Type;

   Get_Cellular_Return_Type_Bind : Runtime.Method_Cache;

   function Get_Cellular_Return_Type
     (Self : Godot.FastNoiseLite.FastNoiseLite) return Godot.FastNoiseLite.CellularReturnType is
      Result : aliased Interfaces.Integer_64 := 0;
   begin
      Runtime.Call (Get_Cellular_Return_Type_Bind, "FastNoiseLite", "get_cellular_return_type", 3699796343,
         Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, Result'Address);
      return Godot.FastNoiseLite.CellularReturnType'Enum_Val (Result);
   end Get_Cellular_Return_Type;

   Set_Domain_Warp_Enabled_Bind : Runtime.Method_Cache;

   procedure Set_Domain_Warp_Enabled (Self : Godot.FastNoiseLite.FastNoiseLite; Domain_Warp_Enabled : Boolean) is
      Domain_Warp_Enabled_Argument : aliased constant Interfaces.Unsigned_8 := Boolean'Pos (Domain_Warp_Enabled);
   begin
      Runtime.Call (Set_Domain_Warp_Enabled_Bind, "FastNoiseLite", "set_domain_warp_enabled", 2586408642,
         Runtime.Not_Null (Godot.Handle (Self)), [Domain_Warp_Enabled_Argument'Address], System.Null_Address);
   end Set_Domain_Warp_Enabled;

   Is_Domain_Warp_Enabled_Bind : Runtime.Method_Cache;

   function Is_Domain_Warp_Enabled (Self : Godot.FastNoiseLite.FastNoiseLite) return Boolean is
      Result : aliased Interfaces.Unsigned_8 := 0;
   begin
      Runtime.Call (Is_Domain_Warp_Enabled_Bind, "FastNoiseLite", "is_domain_warp_enabled", 36873697,
         Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, Result'Address);
      return Result /= 0;
   end Is_Domain_Warp_Enabled;

   Set_Domain_Warp_Type_Bind : Runtime.Method_Cache;

   procedure Set_Domain_Warp_Type
     (Self             : Godot.FastNoiseLite.FastNoiseLite;
      Domain_Warp_Type : Godot.FastNoiseLite.DomainWarpType) is
      Domain_Warp_Type_Argument : aliased constant Interfaces.Integer_64 :=
        Godot.FastNoiseLite.DomainWarpType'Enum_Rep (Domain_Warp_Type);
   begin
      Runtime.Call (Set_Domain_Warp_Type_Bind, "FastNoiseLite", "set_domain_warp_type", 3629692980,
         Runtime.Not_Null (Godot.Handle (Self)), [Domain_Warp_Type_Argument'Address], System.Null_Address);
   end Set_Domain_Warp_Type;

   Get_Domain_Warp_Type_Bind : Runtime.Method_Cache;

   function Get_Domain_Warp_Type (Self : Godot.FastNoiseLite.FastNoiseLite) return Godot.FastNoiseLite.DomainWarpType is
      Result : aliased Interfaces.Integer_64 := 0;
   begin
      Runtime.Call (Get_Domain_Warp_Type_Bind, "FastNoiseLite", "get_domain_warp_type", 2980162020,
         Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, Result'Address);
      return Godot.FastNoiseLite.DomainWarpType'Enum_Val (Result);
   end Get_Domain_Warp_Type;

   Set_Domain_Warp_Amplitude_Bind : Runtime.Method_Cache;

   procedure Set_Domain_Warp_Amplitude (Self : Godot.FastNoiseLite.FastNoiseLite; Domain_Warp_Amplitude : Float) is
      Domain_Warp_Amplitude_Argument : aliased constant Long_Float := Long_Float (Domain_Warp_Amplitude);
   begin
      Runtime.Call (Set_Domain_Warp_Amplitude_Bind, "FastNoiseLite", "set_domain_warp_amplitude", 373806689,
         Runtime.Not_Null (Godot.Handle (Self)), [Domain_Warp_Amplitude_Argument'Address], System.Null_Address);
   end Set_Domain_Warp_Amplitude;

   Get_Domain_Warp_Amplitude_Bind : Runtime.Method_Cache;

   function Get_Domain_Warp_Amplitude (Self : Godot.FastNoiseLite.FastNoiseLite) return Float is
      Result : aliased Long_Float := 0.0;
   begin
      Runtime.Call (Get_Domain_Warp_Amplitude_Bind, "FastNoiseLite", "get_domain_warp_amplitude", 1740695150,
         Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, Result'Address);
      return Float (Result);
   end Get_Domain_Warp_Amplitude;

   Set_Domain_Warp_Frequency_Bind : Runtime.Method_Cache;

   procedure Set_Domain_Warp_Frequency (Self : Godot.FastNoiseLite.FastNoiseLite; Domain_Warp_Frequency : Float) is
      Domain_Warp_Frequency_Argument : aliased constant Long_Float := Long_Float (Domain_Warp_Frequency);
   begin
      Runtime.Call (Set_Domain_Warp_Frequency_Bind, "FastNoiseLite", "set_domain_warp_frequency", 373806689,
         Runtime.Not_Null (Godot.Handle (Self)), [Domain_Warp_Frequency_Argument'Address], System.Null_Address);
   end Set_Domain_Warp_Frequency;

   Get_Domain_Warp_Frequency_Bind : Runtime.Method_Cache;

   function Get_Domain_Warp_Frequency (Self : Godot.FastNoiseLite.FastNoiseLite) return Float is
      Result : aliased Long_Float := 0.0;
   begin
      Runtime.Call (Get_Domain_Warp_Frequency_Bind, "FastNoiseLite", "get_domain_warp_frequency", 1740695150,
         Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, Result'Address);
      return Float (Result);
   end Get_Domain_Warp_Frequency;

   Set_Domain_Warp_Fractal_Type_Bind : Runtime.Method_Cache;

   procedure Set_Domain_Warp_Fractal_Type
     (Self                     : Godot.FastNoiseLite.FastNoiseLite;
      Domain_Warp_Fractal_Type : Godot.FastNoiseLite.DomainWarpFractalType) is
      Domain_Warp_Fractal_Type_Argument : aliased constant Interfaces.Integer_64 :=
        Godot.FastNoiseLite.DomainWarpFractalType'Enum_Rep (Domain_Warp_Fractal_Type);
   begin
      Runtime.Call (Set_Domain_Warp_Fractal_Type_Bind, "FastNoiseLite", "set_domain_warp_fractal_type", 3999408287,
         Runtime.Not_Null (Godot.Handle (Self)), [Domain_Warp_Fractal_Type_Argument'Address], System.Null_Address);
   end Set_Domain_Warp_Fractal_Type;

   Get_Domain_Warp_Fractal_Type_Bind : Runtime.Method_Cache;

   function Get_Domain_Warp_Fractal_Type
     (Self : Godot.FastNoiseLite.FastNoiseLite) return Godot.FastNoiseLite.DomainWarpFractalType is
      Result : aliased Interfaces.Integer_64 := 0;
   begin
      Runtime.Call (Get_Domain_Warp_Fractal_Type_Bind, "FastNoiseLite", "get_domain_warp_fractal_type", 407716934,
         Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, Result'Address);
      return Godot.FastNoiseLite.DomainWarpFractalType'Enum_Val (Result);
   end Get_Domain_Warp_Fractal_Type;

   Set_Domain_Warp_Fractal_Octaves_Bind : Runtime.Method_Cache;

   procedure Set_Domain_Warp_Fractal_Octaves
     (Self                     : Godot.FastNoiseLite.FastNoiseLite;
      Domain_Warp_Octave_Count : Integer) is
      Domain_Warp_Octave_Count_Argument : aliased constant Interfaces.Integer_64 :=
        Interfaces.Integer_64 (Domain_Warp_Octave_Count);
   begin
      Runtime.Call (Set_Domain_Warp_Fractal_Octaves_Bind, "FastNoiseLite", "set_domain_warp_fractal_octaves",
         1286410249, Runtime.Not_Null (Godot.Handle (Self)), [Domain_Warp_Octave_Count_Argument'Address],
         System.Null_Address);
   end Set_Domain_Warp_Fractal_Octaves;

   Get_Domain_Warp_Fractal_Octaves_Bind : Runtime.Method_Cache;

   function Get_Domain_Warp_Fractal_Octaves (Self : Godot.FastNoiseLite.FastNoiseLite) return Integer is
      Result : aliased Interfaces.Integer_64 := 0;
   begin
      Runtime.Call (Get_Domain_Warp_Fractal_Octaves_Bind, "FastNoiseLite", "get_domain_warp_fractal_octaves",
         3905245786, Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, Result'Address);
      return Integer (Result);
   end Get_Domain_Warp_Fractal_Octaves;

   Set_Domain_Warp_Fractal_Lacunarity_Bind : Runtime.Method_Cache;

   procedure Set_Domain_Warp_Fractal_Lacunarity
     (Self                   : Godot.FastNoiseLite.FastNoiseLite;
      Domain_Warp_Lacunarity : Float) is
      Domain_Warp_Lacunarity_Argument : aliased constant Long_Float := Long_Float (Domain_Warp_Lacunarity);
   begin
      Runtime.Call (Set_Domain_Warp_Fractal_Lacunarity_Bind, "FastNoiseLite", "set_domain_warp_fractal_lacunarity",
         373806689, Runtime.Not_Null (Godot.Handle (Self)), [Domain_Warp_Lacunarity_Argument'Address],
         System.Null_Address);
   end Set_Domain_Warp_Fractal_Lacunarity;

   Get_Domain_Warp_Fractal_Lacunarity_Bind : Runtime.Method_Cache;

   function Get_Domain_Warp_Fractal_Lacunarity (Self : Godot.FastNoiseLite.FastNoiseLite) return Float is
      Result : aliased Long_Float := 0.0;
   begin
      Runtime.Call (Get_Domain_Warp_Fractal_Lacunarity_Bind, "FastNoiseLite", "get_domain_warp_fractal_lacunarity",
         1740695150, Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, Result'Address);
      return Float (Result);
   end Get_Domain_Warp_Fractal_Lacunarity;

   Set_Domain_Warp_Fractal_Gain_Bind : Runtime.Method_Cache;

   procedure Set_Domain_Warp_Fractal_Gain (Self : Godot.FastNoiseLite.FastNoiseLite; Domain_Warp_Gain : Float) is
      Domain_Warp_Gain_Argument : aliased constant Long_Float := Long_Float (Domain_Warp_Gain);
   begin
      Runtime.Call (Set_Domain_Warp_Fractal_Gain_Bind, "FastNoiseLite", "set_domain_warp_fractal_gain", 373806689,
         Runtime.Not_Null (Godot.Handle (Self)), [Domain_Warp_Gain_Argument'Address], System.Null_Address);
   end Set_Domain_Warp_Fractal_Gain;

   Get_Domain_Warp_Fractal_Gain_Bind : Runtime.Method_Cache;

   function Get_Domain_Warp_Fractal_Gain (Self : Godot.FastNoiseLite.FastNoiseLite) return Float is
      Result : aliased Long_Float := 0.0;
   begin
      Runtime.Call (Get_Domain_Warp_Fractal_Gain_Bind, "FastNoiseLite", "get_domain_warp_fractal_gain", 1740695150,
         Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, Result'Address);
      return Float (Result);
   end Get_Domain_Warp_Fractal_Gain;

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
         Class := Registry.New_Class (Name, "FastNoiseLite", New_Instance'Unrestricted_Access,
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
      Runtime.Register_Class ("FastNoiseLite", Godot.FastNoiseLite.FastNoiseLite'Tag, Make'Access, Counted => True);
   end Register;

begin
   Register;
end Godot.FastNoiseLite;
