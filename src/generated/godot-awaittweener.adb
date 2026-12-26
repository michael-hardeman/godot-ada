--  GENERATED from extension_api.json by tools/generate.py. DO NOT EDIT.
--  Regenerate with: make generate

with Godot.Runtime;
with Interfaces;
with System;
with Ada.Unchecked_Deallocation;
with System.Address_To_Access_Conversions;
with Godot.Registry;

package body Godot.AwaitTweener is

   pragma Warnings (Off, "use clause for type*");
   use type Interfaces.Integer_64;
   use type Interfaces.Unsigned_8;
   pragma Warnings (On, "use clause for type*");

   function Make (Handle : System.Address; Counted : Boolean) return Godot.Wrapper'Class is
   begin
      return Result : Godot.AwaitTweener.AwaitTweener do
         Godot.Wrapper (Result).Handle := Handle;
         Godot.Wrapper (Result).Counted := Counted;
      end return;
   end Make;

   function Create return AwaitTweener'Class is
   begin
      return AwaitTweener'Class (Runtime.Construct_Object ("AwaitTweener", AwaitTweener'Tag, Counted => True));
   end Create;

   Set_Timeout_Bind : Runtime.Method_Cache;

   function Set_Timeout
     (Self    : Godot.AwaitTweener.AwaitTweener;
      Timeout : Long_Float) return Godot.AwaitTweener.AwaitTweener'Class is
      Timeout_Argument : aliased constant Long_Float := Timeout;
      Result : aliased System.Address := System.Null_Address;
   begin
      Runtime.Call (Set_Timeout_Bind, "AwaitTweener", "set_timeout", 3123469156, Godot.Handle (Self),
         [Timeout_Argument'Address], Result'Address);
      return Godot.AwaitTweener.AwaitTweener'Class (Runtime.Wrap (Result, Godot.AwaitTweener.AwaitTweener'Tag,
         Counted => True, Owned => True));
   end Set_Timeout;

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
         Class := Registry.New_Class (Name, "AwaitTweener", New_Instance'Unrestricted_Access,
           Free_Instance'Unrestricted_Access, Runs_In_Editor);
         Registry.Register (Class);
      end Register;

      function Get (Item : Godot.Wrapper'Class) return access Extended is
        (Conversions.To_Pointer (Registry.Instance_Of (Godot.Handle (Item), Class)));

   end Extension;

   procedure Register is
   begin
      Runtime.Register_Class ("AwaitTweener", Godot.AwaitTweener.AwaitTweener'Tag, Make'Access);
   end Register;

begin
   Register;
end Godot.AwaitTweener;
