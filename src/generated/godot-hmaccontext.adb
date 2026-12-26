--  GENERATED from extension_api.json by tools/generate.py. DO NOT EDIT.
--  Regenerate with: make generate

with Godot.HashingContext;
with Godot.Runtime;
with Interfaces;
with System;
with Ada.Unchecked_Deallocation;
with System.Address_To_Access_Conversions;
with Godot.Registry;

package body Godot.HMACContext is

   pragma Warnings (Off, "use clause for type*");
   use type Interfaces.Integer_64;
   use type Interfaces.Unsigned_8;
   pragma Warnings (On, "use clause for type*");

   function Make (Handle : System.Address; Counted : Boolean) return Godot.Wrapper'Class is
   begin
      return Result : Godot.HMACContext.HMACContext do
         Godot.Wrapper (Result).Handle := Handle;
         Godot.Wrapper (Result).Counted := Counted;
      end return;
   end Make;

   function Create return HMACContext'Class is
   begin
      return HMACContext'Class (Runtime.Construct_Object ("HMACContext", HMACContext'Tag, Counted => True));
   end Create;

   Start_Bind : Runtime.Method_Cache;

   function Start
     (Self      : Godot.HMACContext.HMACContext;
      Hash_Type : Godot.HashingContext.HashType;
      Key       : Godot.PackedByteArray) return Godot.Global_Scope.Error is
      Hash_Type_Argument : aliased constant Interfaces.Integer_64 := Godot.HashingContext.HashType'Enum_Rep (Hash_Type);
      Result : aliased Interfaces.Integer_64 := 0;
   begin
      Runtime.Call (Start_Bind, "HMACContext", "start", 3537364598, Godot.Handle (Self), [Hash_Type_Argument'Address,
         Key.Value.Native'Address], Result'Address);
      return Godot.Global_Scope.Error'Enum_Val (Result);
   end Start;

   Update_Bind : Runtime.Method_Cache;

   function Update
     (Self : Godot.HMACContext.HMACContext;
      Data : Godot.PackedByteArray) return Godot.Global_Scope.Error is
      Result : aliased Interfaces.Integer_64 := 0;
   begin
      Runtime.Call (Update_Bind, "HMACContext", "update", 680677267, Godot.Handle (Self), [Data.Value.Native'Address],
         Result'Address);
      return Godot.Global_Scope.Error'Enum_Val (Result);
   end Update;

   Finish_Bind : Runtime.Method_Cache;

   function Finish (Self : Godot.HMACContext.HMACContext) return Godot.PackedByteArray is
      Result : aliased Godot.PackedByteArray;
   begin
      Runtime.Call (Finish_Bind, "HMACContext", "finish", 2115431945, Godot.Handle (Self), Runtime.NO_ARGUMENTS,
         Result.Value.Native'Address);
      return Result;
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
         Class := Registry.New_Class (Name, "HMACContext", New_Instance'Unrestricted_Access,
           Free_Instance'Unrestricted_Access, Runs_In_Editor);
         Registry.Register (Class);
      end Register;

      function Get (Item : Godot.Wrapper'Class) return access Extended is
        (Conversions.To_Pointer (Registry.Instance_Of (Godot.Handle (Item), Class)));

   end Extension;

   procedure Register is
   begin
      Runtime.Register_Class ("HMACContext", Godot.HMACContext.HMACContext'Tag, Make'Access);
   end Register;

begin
   Register;
end Godot.HMACContext;
