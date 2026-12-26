--  GENERATED from extension_api.json by tools/generate.py. DO NOT EDIT.
--  Regenerate with: make generate

with Godot.Runtime;
with Interfaces;
with System;
with Ada.Unchecked_Deallocation;
with System.Address_To_Access_Conversions;
with Godot.Registry;

package body Godot.AESContext is

   pragma Warnings (Off, "use clause for type*");
   use type Interfaces.Integer_64;
   use type Interfaces.Unsigned_8;
   pragma Warnings (On, "use clause for type*");

   function Make (Handle : System.Address; Counted : Boolean) return Godot.Wrapper'Class is
   begin
      return Result : Godot.AESContext.AESContext do
         Godot.Wrapper (Result).Handle := Handle;
         Godot.Wrapper (Result).Counted := Counted;
      end return;
   end Make;

   function Create return AESContext'Class is
   begin
      return AESContext'Class (Runtime.Construct_Object ("AESContext", AESContext'Tag, Counted => True));
   end Create;

   Start_Bind : Runtime.Method_Cache;

   function Start
     (Self       : Godot.AESContext.AESContext;
      Mode_Value : Godot.AESContext.Mode;
      Key        : Godot.PackedByteArray;
      Iv         : Godot.PackedByteArray := Godot.Empty) return Godot.Global_Scope.Error is
      Mode_Value_Argument : aliased constant Interfaces.Integer_64 := Godot.AESContext.Mode'Enum_Rep (Mode_Value);
      Result : aliased Interfaces.Integer_64 := 0;
   begin
      Runtime.Call (Start_Bind, "AESContext", "start", 3122411423, Godot.Handle (Self), [Mode_Value_Argument'Address,
         Key.Value.Native'Address, Iv.Value.Native'Address], Result'Address);
      return Godot.Global_Scope.Error'Enum_Val (Result);
   end Start;

   Update_Bind : Runtime.Method_Cache;

   function Update (Self : Godot.AESContext.AESContext; Src : Godot.PackedByteArray) return Godot.PackedByteArray is
      Result : aliased Godot.PackedByteArray;
   begin
      Runtime.Call (Update_Bind, "AESContext", "update", 527836100, Godot.Handle (Self), [Src.Value.Native'Address],
         Result.Value.Native'Address);
      return Result;
   end Update;

   Get_Iv_State_Bind : Runtime.Method_Cache;

   function Get_Iv_State (Self : Godot.AESContext.AESContext) return Godot.PackedByteArray is
      Result : aliased Godot.PackedByteArray;
   begin
      Runtime.Call (Get_Iv_State_Bind, "AESContext", "get_iv_state", 2115431945, Godot.Handle (Self),
         Runtime.NO_ARGUMENTS, Result.Value.Native'Address);
      return Result;
   end Get_Iv_State;

   Finish_Bind : Runtime.Method_Cache;

   procedure Finish (Self : Godot.AESContext.AESContext) is
   begin
      Runtime.Call (Finish_Bind, "AESContext", "finish", 3218959716, Godot.Handle (Self), Runtime.NO_ARGUMENTS,
         System.Null_Address);
   end Finish;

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
         Class := Registry.New_Class (Name, "AESContext", New_Instance'Unrestricted_Access,
           Free_Instance'Unrestricted_Access, Runs_In_Editor);
         Registry.Register (Class);
      end Register;

      function Get (Item : Godot.Wrapper'Class) return access Extended is
        (Conversions.To_Pointer (Registry.Instance_Of (Godot.Handle (Item), Class)));

   end Extension;

   procedure Register is
   begin
      Runtime.Register_Class ("AESContext", Godot.AESContext.AESContext'Tag, Make'Access);
   end Register;

begin
   Register;
end Godot.AESContext;
