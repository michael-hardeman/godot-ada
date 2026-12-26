--  GENERATED from extension_api.json by tools/generate.py. DO NOT EDIT.
--  Regenerate with: make generate

with Godot.Runtime;
with Interfaces;
with System;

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
      return AwaitTweener'Class (Runtime.Construct_Object ("AwaitTweener", AwaitTweener'Tag));
   end Create;

   Set_Timeout_Bind : Runtime.Method_Cache;

   function Set_Timeout
     (Self    : Godot.AwaitTweener.AwaitTweener;
      Timeout : Long_Float) return Godot.AwaitTweener.AwaitTweener'Class is
      Timeout_Argument : aliased constant Long_Float := Timeout;
      Result : aliased System.Address := System.Null_Address;
   begin
      Runtime.Call (Set_Timeout_Bind, "AwaitTweener", "set_timeout", 3123469156,
         Runtime.Not_Null (Godot.Handle (Self)), [Timeout_Argument'Address], Result'Address);
      return Godot.AwaitTweener.AwaitTweener'Class (Runtime.Wrap (Result, Godot.AwaitTweener.AwaitTweener'Tag,
         Owned => True));
   end Set_Timeout;

   package body Extension is


      procedure Register is
      begin
         Shared.Start_Class;
         Shared.Finish_Class;
      end Register;

   end Extension;

   procedure Register is
   begin
      Runtime.Register_Class ("AwaitTweener", Godot.AwaitTweener.AwaitTweener'Tag, Make'Access, Counted => True);
   end Register;

begin
   Register;
end Godot.AwaitTweener;
