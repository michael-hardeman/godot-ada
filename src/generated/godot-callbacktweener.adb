--  GENERATED from extension_api.json by tools/generate.py. DO NOT EDIT.
--  Regenerate with: make generate

with Godot.Runtime;
with Interfaces;
with System;

package body Godot.CallbackTweener is

   pragma Warnings (Off, "use clause for type*");
   use type Interfaces.Integer_64;
   use type Interfaces.Unsigned_8;
   pragma Warnings (On, "use clause for type*");

   function Make (Handle : System.Address; Counted : Boolean) return Godot.Wrapper'Class is
   begin
      return Result : Godot.CallbackTweener.CallbackTweener do
         Godot.Wrapper (Result).Handle := Handle;
         Godot.Wrapper (Result).Counted := Counted;
      end return;
   end Make;

   function Create return CallbackTweener'Class is
   begin
      return CallbackTweener'Class (Runtime.Construct_Object ("CallbackTweener", CallbackTweener'Tag));
   end Create;

   Set_Delay_Bind : Runtime.Method_Cache;

   function Set_Delay
     (Self        : Godot.CallbackTweener.CallbackTweener;
      Delay_Value : Long_Float) return Godot.CallbackTweener.CallbackTweener'Class is
      Delay_Value_Argument : aliased constant Long_Float := Delay_Value;
      Result : aliased System.Address := System.Null_Address;
   begin
      Runtime.Call (Set_Delay_Bind, "CallbackTweener", "set_delay", 3008182292,
         Runtime.Not_Null (Godot.Handle (Self)), [Delay_Value_Argument'Address], Result'Address);
      return Godot.CallbackTweener.CallbackTweener'Class (Runtime.Wrap (Result,
         Godot.CallbackTweener.CallbackTweener'Tag, Owned => True));
   end Set_Delay;

   package body Extension is


      procedure Register is
      begin
         Shared.Start_Class;
         Shared.Finish_Class;
      end Register;

   end Extension;

   procedure Register is
   begin
      Runtime.Register_Class ("CallbackTweener", Godot.CallbackTweener.CallbackTweener'Tag, Make'Access,
        Counted => True);
   end Register;

begin
   Register;
end Godot.CallbackTweener;
