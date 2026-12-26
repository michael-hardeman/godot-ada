--  GENERATED from extension_api.json by tools/generate.py. DO NOT EDIT.
--  Regenerate with: make generate

with Godot.Runtime;
with System;
with Ada.Unchecked_Deallocation;
with System.Address_To_Access_Conversions;
with Godot.Registry;

package body Godot.RandomNumberGenerator is

   pragma Warnings (Off, "use clause for type*");
   use type Interfaces.Integer_64;
   use type Interfaces.Unsigned_8;
   pragma Warnings (On, "use clause for type*");

   function Make (Handle : System.Address; Counted : Boolean) return Godot.Wrapper'Class is
   begin
      return Result : Godot.RandomNumberGenerator.RandomNumberGenerator do
         Godot.Wrapper (Result).Handle := Handle;
         Godot.Wrapper (Result).Counted := Counted;
      end return;
   end Make;

   function Create return RandomNumberGenerator'Class is
   begin
      return RandomNumberGenerator'Class (Runtime.Construct_Object ("RandomNumberGenerator", RandomNumberGenerator'Tag,
        Counted => True));
   end Create;

   Set_Seed_Bind : Runtime.Method_Cache;

   procedure Set_Seed (Self : Godot.RandomNumberGenerator.RandomNumberGenerator; Seed : Interfaces.Unsigned_64) is
      Seed_Argument : aliased constant Interfaces.Integer_64 := Runtime.To_Integer_64 (Seed);
   begin
      Runtime.Call (Set_Seed_Bind, "RandomNumberGenerator", "set_seed", 1286410249, Godot.Handle (Self),
         [Seed_Argument'Address], System.Null_Address);
   end Set_Seed;

   Get_Seed_Bind : Runtime.Method_Cache;

   function Get_Seed (Self : Godot.RandomNumberGenerator.RandomNumberGenerator) return Interfaces.Unsigned_64 is
      Result : aliased Interfaces.Integer_64 := 0;
   begin
      Runtime.Call (Get_Seed_Bind, "RandomNumberGenerator", "get_seed", 2455072627, Godot.Handle (Self),
         Runtime.NO_ARGUMENTS, Result'Address);
      return Runtime.To_Unsigned_64 (Result);
   end Get_Seed;

   Set_State_Bind : Runtime.Method_Cache;

   procedure Set_State (Self : Godot.RandomNumberGenerator.RandomNumberGenerator; State : Interfaces.Unsigned_64) is
      State_Argument : aliased constant Interfaces.Integer_64 := Runtime.To_Integer_64 (State);
   begin
      Runtime.Call (Set_State_Bind, "RandomNumberGenerator", "set_state", 1286410249, Godot.Handle (Self),
         [State_Argument'Address], System.Null_Address);
   end Set_State;

   Get_State_Bind : Runtime.Method_Cache;

   function Get_State (Self : Godot.RandomNumberGenerator.RandomNumberGenerator) return Interfaces.Unsigned_64 is
      Result : aliased Interfaces.Integer_64 := 0;
   begin
      Runtime.Call (Get_State_Bind, "RandomNumberGenerator", "get_state", 3905245786, Godot.Handle (Self),
         Runtime.NO_ARGUMENTS, Result'Address);
      return Runtime.To_Unsigned_64 (Result);
   end Get_State;

   Randi_Bind : Runtime.Method_Cache;

   function Randi (Self : Godot.RandomNumberGenerator.RandomNumberGenerator) return Interfaces.Unsigned_32 is
      Result : aliased Interfaces.Integer_64 := 0;
   begin
      Runtime.Call (Randi_Bind, "RandomNumberGenerator", "randi", 2455072627, Godot.Handle (Self),
         Runtime.NO_ARGUMENTS, Result'Address);
      return Interfaces.Unsigned_32 (Result);
   end Randi;

   Randf_Bind : Runtime.Method_Cache;

   function Randf (Self : Godot.RandomNumberGenerator.RandomNumberGenerator) return Float is
      Result : aliased Long_Float := 0.0;
   begin
      Runtime.Call (Randf_Bind, "RandomNumberGenerator", "randf", 191475506, Godot.Handle (Self),
         Runtime.NO_ARGUMENTS, Result'Address);
      return Float (Result);
   end Randf;

   Randfn_Bind : Runtime.Method_Cache;

   function Randfn
     (Self      : Godot.RandomNumberGenerator.RandomNumberGenerator;
      Mean      : Float := 0.0;
      Deviation : Float := 1.0) return Float is
      Mean_Argument : aliased constant Long_Float := Long_Float (Mean);
      Deviation_Argument : aliased constant Long_Float := Long_Float (Deviation);
      Result : aliased Long_Float := 0.0;
   begin
      Runtime.Call (Randfn_Bind, "RandomNumberGenerator", "randfn", 837325100, Godot.Handle (Self),
         [Mean_Argument'Address, Deviation_Argument'Address], Result'Address);
      return Float (Result);
   end Randfn;

   Randf_Range_Bind : Runtime.Method_Cache;

   function Randf_Range
     (Self : Godot.RandomNumberGenerator.RandomNumberGenerator;
      From : Float;
      To   : Float) return Float is
      From_Argument : aliased constant Long_Float := Long_Float (From);
      To_Argument : aliased constant Long_Float := Long_Float (To);
      Result : aliased Long_Float := 0.0;
   begin
      Runtime.Call (Randf_Range_Bind, "RandomNumberGenerator", "randf_range", 4269894367, Godot.Handle (Self),
         [From_Argument'Address, To_Argument'Address], Result'Address);
      return Float (Result);
   end Randf_Range;

   Randi_Range_Bind : Runtime.Method_Cache;

   function Randi_Range
     (Self : Godot.RandomNumberGenerator.RandomNumberGenerator;
      From : Integer;
      To   : Integer) return Integer is
      From_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (From);
      To_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (To);
      Result : aliased Interfaces.Integer_64 := 0;
   begin
      Runtime.Call (Randi_Range_Bind, "RandomNumberGenerator", "randi_range", 50157827, Godot.Handle (Self),
         [From_Argument'Address, To_Argument'Address], Result'Address);
      return Integer (Result);
   end Randi_Range;

   Rand_Weighted_Bind : Runtime.Method_Cache;

   function Rand_Weighted
     (Self    : Godot.RandomNumberGenerator.RandomNumberGenerator;
      Weights : Godot.PackedFloat32Array) return Long_Long_Integer is
      Result : aliased Interfaces.Integer_64 := 0;
   begin
      Runtime.Call (Rand_Weighted_Bind, "RandomNumberGenerator", "rand_weighted", 4189642986, Godot.Handle (Self),
         [Weights.Value.Native'Address], Result'Address);
      return Long_Long_Integer (Result);
   end Rand_Weighted;

   Randomize_Bind : Runtime.Method_Cache;

   procedure Randomize (Self : Godot.RandomNumberGenerator.RandomNumberGenerator) is
   begin
      Runtime.Call (Randomize_Bind, "RandomNumberGenerator", "randomize", 3218959716, Godot.Handle (Self),
         Runtime.NO_ARGUMENTS, System.Null_Address);
   end Randomize;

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
         Class := Registry.New_Class (Name, "RandomNumberGenerator", New_Instance'Unrestricted_Access,
           Free_Instance'Unrestricted_Access, Runs_In_Editor);
         Registry.Register (Class);
      end Register;

      function Get (Item : Godot.Wrapper'Class) return access Extended is
        (Conversions.To_Pointer (Registry.Instance_Of (Godot.Handle (Item), Class)));

   end Extension;

   procedure Register is
   begin
      Runtime.Register_Class ("RandomNumberGenerator", Godot.RandomNumberGenerator.RandomNumberGenerator'Tag,
        Make'Access);
   end Register;

begin
   Register;
end Godot.RandomNumberGenerator;
