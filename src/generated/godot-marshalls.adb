--  GENERATED from extension_api.json by tools/generate.py. DO NOT EDIT.
--  Regenerate with: make generate

with Godot.Runtime;
with Interfaces;
with System;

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
        Owned => False));
   end Singleton;

   function Create return Marshalls'Class is
   begin
      return Marshalls'Class (Runtime.Construct_Object ("Marshalls", Marshalls'Tag));
   end Create;

   Variant_To_Base_64_Bind : Runtime.Method_Cache;

   function Variant_To_Base_64
     (Self          : Godot.Marshalls.Marshalls;
      Variant_Value : Godot.Variant;
      Full_Objects  : Boolean := False) return Godot.GString is
      Full_Objects_Argument : aliased constant Interfaces.Unsigned_8 := Boolean'Pos (Full_Objects);
      Result : aliased Godot.GString;
   begin
      Runtime.Call (Variant_To_Base_64_Bind, "Marshalls", "variant_to_base64", 3876248563,
         Runtime.Not_Null (Godot.Handle (Self)), [Variant_Value.Value.Native'Address, Full_Objects_Argument'Address],
         Result.Value.Native'Address);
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
      Runtime.Call (Base_64_To_Variant_Bind, "Marshalls", "base64_to_variant", 218087648,
         Runtime.Not_Null (Godot.Handle (Self)), [Base_64_Str.Value.Native'Address, Allow_Objects_Argument'Address],
         Result.Value.Native'Address);
      return Result;
   end Base_64_To_Variant;

   Raw_To_Base_64_Bind : Runtime.Method_Cache;

   function Raw_To_Base_64
     (Self        : Godot.Marshalls.Marshalls;
      Array_Value : Godot.PackedByteArray) return Godot.GString is
      Result : aliased Godot.GString;
   begin
      Runtime.Call (Raw_To_Base_64_Bind, "Marshalls", "raw_to_base64", 3999417757,
         Runtime.Not_Null (Godot.Handle (Self)), [Array_Value.Value.Native'Address], Result.Value.Native'Address);
      return Result;
   end Raw_To_Base_64;

   Base_64_To_Raw_Bind : Runtime.Method_Cache;

   function Base_64_To_Raw
     (Self        : Godot.Marshalls.Marshalls;
      Base_64_Str : Godot.GString) return Godot.PackedByteArray is
      Result : aliased Godot.PackedByteArray;
   begin
      Runtime.Call (Base_64_To_Raw_Bind, "Marshalls", "base64_to_raw", 659035735,
         Runtime.Not_Null (Godot.Handle (Self)), [Base_64_Str.Value.Native'Address], Result.Value.Native'Address);
      return Result;
   end Base_64_To_Raw;

   Utf_8_To_Base_64_Bind : Runtime.Method_Cache;

   function Utf_8_To_Base_64 (Self : Godot.Marshalls.Marshalls; Utf_8_Str : Godot.GString) return Godot.GString is
      Result : aliased Godot.GString;
   begin
      Runtime.Call (Utf_8_To_Base_64_Bind, "Marshalls", "utf8_to_base64", 1703090593,
         Runtime.Not_Null (Godot.Handle (Self)), [Utf_8_Str.Value.Native'Address], Result.Value.Native'Address);
      return Result;
   end Utf_8_To_Base_64;

   Base_64_To_Utf_8_Bind : Runtime.Method_Cache;

   function Base_64_To_Utf_8 (Self : Godot.Marshalls.Marshalls; Base_64_Str : Godot.GString) return Godot.GString is
      Result : aliased Godot.GString;
   begin
      Runtime.Call (Base_64_To_Utf_8_Bind, "Marshalls", "base64_to_utf8", 1703090593,
         Runtime.Not_Null (Godot.Handle (Self)), [Base_64_Str.Value.Native'Address], Result.Value.Native'Address);
      return Result;
   end Base_64_To_Utf_8;

   function Variant_To_Base_64 (Variant_Value : Godot.Variant; Full_Objects : Boolean := False) return Godot.GString is
   begin
      return Variant_To_Base_64 (Singleton, Variant_Value => Variant_Value, Full_Objects => Full_Objects);
   end Variant_To_Base_64;

   function Base_64_To_Variant (Base_64_Str : Godot.GString; Allow_Objects : Boolean := False) return Godot.Variant is
   begin
      return Base_64_To_Variant (Singleton, Base_64_Str => Base_64_Str, Allow_Objects => Allow_Objects);
   end Base_64_To_Variant;

   function Raw_To_Base_64 (Array_Value : Godot.PackedByteArray) return Godot.GString is
   begin
      return Raw_To_Base_64 (Singleton, Array_Value => Array_Value);
   end Raw_To_Base_64;

   function Base_64_To_Raw (Base_64_Str : Godot.GString) return Godot.PackedByteArray is
   begin
      return Base_64_To_Raw (Singleton, Base_64_Str => Base_64_Str);
   end Base_64_To_Raw;

   function Utf_8_To_Base_64 (Utf_8_Str : Godot.GString) return Godot.GString is
   begin
      return Utf_8_To_Base_64 (Singleton, Utf_8_Str => Utf_8_Str);
   end Utf_8_To_Base_64;

   function Base_64_To_Utf_8 (Base_64_Str : Godot.GString) return Godot.GString is
   begin
      return Base_64_To_Utf_8 (Singleton, Base_64_Str => Base_64_Str);
   end Base_64_To_Utf_8;

   package body Extension is


      procedure Register is
      begin
         Shared.Start_Class;
         Shared.Finish_Class;
      end Register;

   end Extension;

   procedure Register is
   begin
      Runtime.Register_Class ("Marshalls", Godot.Marshalls.Marshalls'Tag, Make'Access, Counted => False);
   end Register;

begin
   Register;
end Godot.Marshalls;
