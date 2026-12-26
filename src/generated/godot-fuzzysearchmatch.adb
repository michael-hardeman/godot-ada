--  GENERATED from extension_api.json by tools/generate.py. DO NOT EDIT.
--  Regenerate with: make generate

with Godot.Runtime;
with Interfaces;
with System;
with Ada.Unchecked_Deallocation;
with System.Address_To_Access_Conversions;
with Godot.Registry;

package body Godot.FuzzySearchMatch is

   pragma Warnings (Off, "use clause for type*");
   use type Interfaces.Integer_64;
   use type Interfaces.Unsigned_8;
   pragma Warnings (On, "use clause for type*");

   function Make (Handle : System.Address; Counted : Boolean) return Godot.Wrapper'Class is
   begin
      return Result : Godot.FuzzySearchMatch.FuzzySearchMatch do
         Godot.Wrapper (Result).Handle := Handle;
         Godot.Wrapper (Result).Counted := Counted;
      end return;
   end Make;

   function Create return FuzzySearchMatch'Class is
   begin
      return FuzzySearchMatch'Class (Runtime.Construct_Object ("FuzzySearchMatch", FuzzySearchMatch'Tag,
        Counted => True));
   end Create;

   Set_Target_Bind : Runtime.Method_Cache;

   procedure Set_Target (Self : Godot.FuzzySearchMatch.FuzzySearchMatch; Target : Godot.GString) is
   begin
      Runtime.Call (Set_Target_Bind, "FuzzySearchMatch", "set_target", 83702148, Godot.Handle (Self),
         [Target.Value.Native'Address], System.Null_Address);
   end Set_Target;

   Get_Target_Bind : Runtime.Method_Cache;

   function Get_Target (Self : Godot.FuzzySearchMatch.FuzzySearchMatch) return Godot.GString is
      Result : aliased Godot.GString;
   begin
      Runtime.Call (Get_Target_Bind, "FuzzySearchMatch", "get_target", 201670096, Godot.Handle (Self),
         Runtime.NO_ARGUMENTS, Result.Value.Native'Address);
      return Result;
   end Get_Target;

   Set_Score_Bind : Runtime.Method_Cache;

   procedure Set_Score (Self : Godot.FuzzySearchMatch.FuzzySearchMatch; Score : Integer) is
      Score_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Score);
   begin
      Runtime.Call (Set_Score_Bind, "FuzzySearchMatch", "set_score", 1286410249, Godot.Handle (Self),
         [Score_Argument'Address], System.Null_Address);
   end Set_Score;

   Get_Score_Bind : Runtime.Method_Cache;

   function Get_Score (Self : Godot.FuzzySearchMatch.FuzzySearchMatch) return Integer is
      Result : aliased Interfaces.Integer_64 := 0;
   begin
      Runtime.Call (Get_Score_Bind, "FuzzySearchMatch", "get_score", 3905245786, Godot.Handle (Self),
         Runtime.NO_ARGUMENTS, Result'Address);
      return Integer (Result);
   end Get_Score;

   Set_Original_Index_Bind : Runtime.Method_Cache;

   procedure Set_Original_Index (Self : Godot.FuzzySearchMatch.FuzzySearchMatch; Original_Index : Integer) is
      Original_Index_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Original_Index);
   begin
      Runtime.Call (Set_Original_Index_Bind, "FuzzySearchMatch", "set_original_index", 1286410249,
         Godot.Handle (Self), [Original_Index_Argument'Address], System.Null_Address);
   end Set_Original_Index;

   Get_Original_Index_Bind : Runtime.Method_Cache;

   function Get_Original_Index (Self : Godot.FuzzySearchMatch.FuzzySearchMatch) return Integer is
      Result : aliased Interfaces.Integer_64 := 0;
   begin
      Runtime.Call (Get_Original_Index_Bind, "FuzzySearchMatch", "get_original_index", 3905245786,
         Godot.Handle (Self), Runtime.NO_ARGUMENTS, Result'Address);
      return Integer (Result);
   end Get_Original_Index;

   Get_Matched_Substrings_Bind : Runtime.Method_Cache;

   function Get_Matched_Substrings (Self : Godot.FuzzySearchMatch.FuzzySearchMatch) return Godot.GArray is
      Result : aliased Godot.GArray;
   begin
      Runtime.Call (Get_Matched_Substrings_Bind, "FuzzySearchMatch", "get_matched_substrings", 3995934104,
         Godot.Handle (Self), Runtime.NO_ARGUMENTS, Result.Value.Native'Address);
      return Result;
   end Get_Matched_Substrings;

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
         Class := Registry.New_Class (Name, "FuzzySearchMatch", New_Instance'Unrestricted_Access,
           Free_Instance'Unrestricted_Access, Runs_In_Editor);
         Registry.Register (Class);
      end Register;

      function Get (Item : Godot.Wrapper'Class) return access Extended is
        (Conversions.To_Pointer (Registry.Instance_Of (Godot.Handle (Item), Class)));

   end Extension;

   procedure Register is
   begin
      Runtime.Register_Class ("FuzzySearchMatch", Godot.FuzzySearchMatch.FuzzySearchMatch'Tag, Make'Access);
   end Register;

begin
   Register;
end Godot.FuzzySearchMatch;
