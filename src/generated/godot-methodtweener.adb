--  GENERATED from extension_api.json by tools/generate.py. DO NOT EDIT.
--  Regenerate with: make generate

with Godot.Runtime;
with Godot.Tween;
with Interfaces;
with System;

package body Godot.MethodTweener is

   pragma Warnings (Off, "use clause for type*");
   use type Interfaces.Integer_64;
   use type Interfaces.Unsigned_8;
   pragma Warnings (On, "use clause for type*");

   function Make (Handle : System.Address; Counted : Boolean) return Godot.Wrapper'Class is
   begin
      return Result : Godot.MethodTweener.MethodTweener do
         Godot.Wrapper (Result).Handle := Handle;
         Godot.Wrapper (Result).Counted := Counted;
      end return;
   end Make;

   function Create return MethodTweener'Class is
   begin
      return MethodTweener'Class (Runtime.Construct_Object ("MethodTweener", MethodTweener'Tag));
   end Create;

   Set_Delay_Bind : Runtime.Method_Cache;

   function Set_Delay
     (Self        : Godot.MethodTweener.MethodTweener;
      Delay_Value : Long_Float) return Godot.MethodTweener.MethodTweener'Class is
      Delay_Value_Argument : aliased constant Long_Float := Delay_Value;
      Result : aliased System.Address := System.Null_Address;
   begin
      Runtime.Call (Set_Delay_Bind, "MethodTweener", "set_delay", 266477812, Runtime.Not_Null (Godot.Handle (Self)),
         [Delay_Value_Argument'Address], Result'Address);
      return Godot.MethodTweener.MethodTweener'Class (Runtime.Wrap (Result, Godot.MethodTweener.MethodTweener'Tag,
         Owned => True));
   end Set_Delay;

   Set_Trans_Bind : Runtime.Method_Cache;

   function Set_Trans
     (Self  : Godot.MethodTweener.MethodTweener;
      Trans : Godot.Tween.TransitionType) return Godot.MethodTweener.MethodTweener'Class is
      Trans_Argument : aliased constant Interfaces.Integer_64 := Godot.Tween.TransitionType'Enum_Rep (Trans);
      Result : aliased System.Address := System.Null_Address;
   begin
      Runtime.Call (Set_Trans_Bind, "MethodTweener", "set_trans", 3740975367, Runtime.Not_Null (Godot.Handle (Self)),
         [Trans_Argument'Address], Result'Address);
      return Godot.MethodTweener.MethodTweener'Class (Runtime.Wrap (Result, Godot.MethodTweener.MethodTweener'Tag,
         Owned => True));
   end Set_Trans;

   Set_Ease_Bind : Runtime.Method_Cache;

   function Set_Ease
     (Self : Godot.MethodTweener.MethodTweener;
      Ease : Godot.Tween.EaseType) return Godot.MethodTweener.MethodTweener'Class is
      Ease_Argument : aliased constant Interfaces.Integer_64 := Godot.Tween.EaseType'Enum_Rep (Ease);
      Result : aliased System.Address := System.Null_Address;
   begin
      Runtime.Call (Set_Ease_Bind, "MethodTweener", "set_ease", 315540545, Runtime.Not_Null (Godot.Handle (Self)),
         [Ease_Argument'Address], Result'Address);
      return Godot.MethodTweener.MethodTweener'Class (Runtime.Wrap (Result, Godot.MethodTweener.MethodTweener'Tag,
         Owned => True));
   end Set_Ease;

   package body Extension is


      procedure Register is
      begin
         Shared.Start_Class;
         Shared.Finish_Class;
      end Register;

   end Extension;

   procedure Register is
   begin
      Runtime.Register_Class ("MethodTweener", Godot.MethodTweener.MethodTweener'Tag, Make'Access, Counted => True);
   end Register;

begin
   Register;
end Godot.MethodTweener;
