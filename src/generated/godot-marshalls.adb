--  GENERATED from extension_api.json by tools/generate.py. DO NOT EDIT.
--  Regenerate with: make generate

with Godot.Runtime;
with Interfaces;
with System;
with Ada.Unchecked_Deallocation;
with System.Address_To_Access_Conversions;
with Godot.Registry;

package body Godot.Marshalls is

   pragma Warnings (Off, "use clause for type*");
   use type Interfaces.Integer_64;
   use type Interfaces.Unsigned_8;
   pragma Warnings (On, "use clause for type*");

   function Make (Handle : System.Address; Counted : Boolean) return Godot.Wrapper'Class is
   begin
      return Result : Godot.Marshalls.Marshalls do
         Godot.Wrapper (Result).Handle := Handle;
         Godot.Wrapper (Result).Counted := Counted;
      end return;
   end Make;

   Singleton_Object : Runtime.Singleton_Cache;

   function Singleton return Marshalls is
   begin
      return Marshalls (Runtime.Wrap (Runtime.Singleton (Singleton_Object, "Marshalls"), Marshalls'Tag,
        Counted => False, Owned => False));
   end Singleton;

   function Create return Marshalls'Class is
   begin
      return Marshalls'Class (Runtime.Construct_Object ("Marshalls", Marshalls'Tag, Counted => False));
   end Create;

   Variant_To_Base_64_Bind : Runtime.Method_Cache;

   function Variant_To_Base_64
     (Self          : Godot.Marshalls.Marshalls;
      Variant_Value : Godot.Variant;
      Full_Objects  : Boolean := False) return Godot.GString is
      Full_Objects_Argument : aliased constant Interfaces.Unsigned_8 := Boolean'Pos (Full_Objects);
      Result : aliased Godot.GString;
   begin
      Runtime.Call (Variant_To_Base_64_Bind, "Marshalls", "variant_to_base64", 3876248563, Godot.Handle (Self),
         [Variant_Value.Value.Native'Address, Full_Objects_Argument'Address], Result.Value.Native'Address);
      return Result;
   end Variant_To_Base_64;

   Base_64_To_Variant_Bind : Runtime.Method_Cache;

   function Base_64_To_Variant
     (Self          : Godot.Marshalls.Marshalls;
      Base_64_Str   : Godot.GString;
      Allow_Objects : Boolean := False) return Godot.Variant is
      Allow_Objects_Argument : aliased constant Interfaces.Unsigned_8 := Boolean'Pos (Allow_Objects);
      Result : aliased Godot.Variant;
   begin
      Runtime.Call (Base_64_To_Variant_Bind, "Marshalls", "base64_to_variant", 218087648, Godot.Handle (Self),
         [Base_64_Str.Value.Native'Address, Allow_Objects_Argument'Address], Result.Value.Native'Address);
      return Result;
   end Base_64_To_Variant;

   Raw_To_Base_64_Bind : Runtime.Method_Cache;

   function Raw_To_Base_64
     (Self        : Godot.Marshalls.Marshalls;
      Array_Value : Godot.PackedByteArray) return Godot.GString is
      Result : aliased Godot.GString;
   begin
      Runtime.Call (Raw_To_Base_64_Bind, "Marshalls", "raw_to_base64", 3999417757, Godot.Handle (Self),
         [Array_Value.Value.Native'Address], Result.Value.Native'Address);
      return Result;
   end Raw_To_Base_64;

   Base_64_To_Raw_Bind : Runtime.Method_Cache;

   function Base_64_To_Raw
     (Self        : Godot.Marshalls.Marshalls;
      Base_64_Str : Godot.GString) return Godot.PackedByteArray is
      Result : aliased Godot.PackedByteArray;
   begin
      Runtime.Call (Base_64_To_Raw_Bind, "Marshalls", "base64_to_raw", 659035735, Godot.Handle (Self),
         [Base_64_Str.Value.Native'Address], Result.Value.Native'Address);
      return Result;
   end Base_64_To_Raw;

   Utf_8_To_Base_64_Bind : Runtime.Method_Cache;

   function Utf_8_To_Base_64 (Self : Godot.Marshalls.Marshalls; Utf_8_Str : Godot.GString) return Godot.GString is
      Result : aliased Godot.GString;
   begin
      Runtime.Call (Utf_8_To_Base_64_Bind, "Marshalls", "utf8_to_base64", 1703090593, Godot.Handle (Self),
         [Utf_8_Str.Value.Native'Address], Result.Value.Native'Address);
      return Result;
   end Utf_8_To_Base_64;

   Base_64_To_Utf_8_Bind : Runtime.Method_Cache;

   function Base_64_To_Utf_8 (Self : Godot.Marshalls.Marshalls; Base_64_Str : Godot.GString) return Godot.GString is
      Result : aliased Godot.GString;
   begin
      Runtime.Call (Base_64_To_Utf_8_Bind, "Marshalls", "base64_to_utf8", 1703090593, Godot.Handle (Self),
         [Base_64_Str.Value.Native'Address], Result.Value.Native'Address);
      return Result;
   end Base_64_To_Utf_8;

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
         Class := Registry.New_Class (Name, "Marshalls", New_Instance'Unrestricted_Access,
           Free_Instance'Unrestricted_Access, Runs_In_Editor);
         Registry.Register (Class);
      end Register;

      function Get (Item : Godot.Wrapper'Class) return access Extended is
        (Conversions.To_Pointer (Registry.Instance_Of (Godot.Handle (Item), Class)));

   end Extension;

   procedure Register is
   begin
      Runtime.Register_Class ("Marshalls", Godot.Marshalls.Marshalls'Tag, Make'Access);
   end Register;

begin
   Register;
end Godot.Marshalls;
