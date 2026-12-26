--  GENERATED from extension_api.json by tools/generate.py. DO NOT EDIT.
--  Regenerate with: make generate

with Godot.Runtime;
with Godot.Tween;
with Interfaces;
with System;

package body Godot.PropertyTweener is

   pragma Warnings (Off, "use clause for type*");
   use type Interfaces.Integer_64;
   use type Interfaces.Unsigned_8;
   pragma Warnings (On, "use clause for type*");

   function Make (Handle : System.Address; Counted : Boolean) return Godot.Wrapper'Class is
   begin
      return Result : Godot.PropertyTweener.PropertyTweener do
         Godot.Wrapper (Result).Handle := Handle;
         Godot.Wrapper (Result).Counted := Counted;
      end return;
   end Make;

   function Create return PropertyTweener'Class is
   begin
      return PropertyTweener'Class (Runtime.Construct_Object ("PropertyTweener", PropertyTweener'Tag));
   end Create;

   From_Bind : Runtime.Method_Cache;

   function From
     (Self  : Godot.PropertyTweener.PropertyTweener;
      Value : Godot.Variant) return Godot.PropertyTweener.PropertyTweener'Class is
      Result : aliased System.Address := System.Null_Address;
   begin
      Runtime.Call (From_Bind, "PropertyTweener", "from", 4190193059, Runtime.Not_Null (Godot.Handle (Self)),
         [Value.Value.Native'Address], Result'Address);
      return Godot.PropertyTweener.PropertyTweener'Class (Runtime.Wrap (Result,
         Godot.PropertyTweener.PropertyTweener'Tag, Owned => True));
   end From;

   From_Current_Bind : Runtime.Method_Cache;

   function From_Current
     (Self : Godot.PropertyTweener.PropertyTweener) return Godot.PropertyTweener.PropertyTweener'Class is
      Result : aliased System.Address := System.Null_Address;
   begin
      Runtime.Call (From_Current_Bind, "PropertyTweener", "from_current", 4279177709,
         Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, Result'Address);
      return Godot.PropertyTweener.PropertyTweener'Class (Runtime.Wrap (Result,
         Godot.PropertyTweener.PropertyTweener'Tag, Owned => True));
   end From_Current;

   As_Relative_Bind : Runtime.Method_Cache;

   function As_Relative
     (Self : Godot.PropertyTweener.PropertyTweener) return Godot.PropertyTweener.PropertyTweener'Class is
      Result : aliased System.Address := System.Null_Address;
   begin
      Runtime.Call (As_Relative_Bind, "PropertyTweener", "as_relative", 4279177709,
         Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, Result'Address);
      return Godot.PropertyTweener.PropertyTweener'Class (Runtime.Wrap (Result,
         Godot.PropertyTweener.PropertyTweener'Tag, Owned => True));
   end As_Relative;

   Set_Trans_Bind : Runtime.Method_Cache;

   function Set_Trans
     (Self  : Godot.PropertyTweener.PropertyTweener;
      Trans : Godot.Tween.TransitionType) return Godot.PropertyTweener.PropertyTweener'Class is
      Trans_Argument : aliased constant Interfaces.Integer_64 := Godot.Tween.TransitionType'Enum_Rep (Trans);
      Result : aliased System.Address := System.Null_Address;
   begin
      Runtime.Call (Set_Trans_Bind, "PropertyTweener", "set_trans", 1899107404,
         Runtime.Not_Null (Godot.Handle (Self)), [Trans_Argument'Address], Result'Address);
      return Godot.PropertyTweener.PropertyTweener'Class (Runtime.Wrap (Result,
         Godot.PropertyTweener.PropertyTweener'Tag, Owned => True));
   end Set_Trans;

   Set_Ease_Bind : Runtime.Method_Cache;

   function Set_Ease
     (Self : Godot.PropertyTweener.PropertyTweener;
      Ease : Godot.Tween.EaseType) return Godot.PropertyTweener.PropertyTweener'Class is
      Ease_Argument : aliased constant Interfaces.Integer_64 := Godot.Tween.EaseType'Enum_Rep (Ease);
      Result : aliased System.Address := System.Null_Address;
   begin
      Runtime.Call (Set_Ease_Bind, "PropertyTweener", "set_ease", 1080455622, Runtime.Not_Null (Godot.Handle (Self)),
         [Ease_Argument'Address], Result'Address);
      return Godot.PropertyTweener.PropertyTweener'Class (Runtime.Wrap (Result,
         Godot.PropertyTweener.PropertyTweener'Tag, Owned => True));
   end Set_Ease;

   Set_Custom_Interpolator_Bind : Runtime.Method_Cache;

   function Set_Custom_Interpolator
     (Self                : Godot.PropertyTweener.PropertyTweener;
      Interpolator_Method : Godot.Callable) return Godot.PropertyTweener.PropertyTweener'Class is
      Result : aliased System.Address := System.Null_Address;
   begin
      Runtime.Call (Set_Custom_Interpolator_Bind, "PropertyTweener", "set_custom_interpolator", 3174170268,
         Runtime.Not_Null (Godot.Handle (Self)), [Interpolator_Method.Value.Native'Address], Result'Address);
      return Godot.PropertyTweener.PropertyTweener'Class (Runtime.Wrap (Result,
         Godot.PropertyTweener.PropertyTweener'Tag, Owned => True));
   end Set_Custom_Interpolator;

   Set_Delay_Bind : Runtime.Method_Cache;

   function Set_Delay
     (Self        : Godot.PropertyTweener.PropertyTweener;
      Delay_Value : Long_Float) return Godot.PropertyTweener.PropertyTweener'Class is
      Delay_Value_Argument : aliased constant Long_Float := Delay_Value;
      Result : aliased System.Address := System.Null_Address;
   begin
      Runtime.Call (Set_Delay_Bind, "PropertyTweener", "set_delay", 2171559331,
         Runtime.Not_Null (Godot.Handle (Self)), [Delay_Value_Argument'Address], Result'Address);
      return Godot.PropertyTweener.PropertyTweener'Class (Runtime.Wrap (Result,
         Godot.PropertyTweener.PropertyTweener'Tag, Owned => True));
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
      Runtime.Register_Class ("PropertyTweener", Godot.PropertyTweener.PropertyTweener'Tag, Make'Access,
        Counted => True);
   end Register;

begin
   Register;
end Godot.PropertyTweener;
