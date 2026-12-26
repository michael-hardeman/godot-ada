--  GENERATED from extension_api.json by tools/generate.py. DO NOT EDIT.
--  Regenerate with: make generate

with Godot.Runtime;
with Godot.Tween;
with Interfaces;
with System;
with Ada.Unchecked_Deallocation;
with System.Address_To_Access_Conversions;
with Godot.Registry;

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
      return MethodTweener'Class (Runtime.Construct_Object ("MethodTweener", MethodTweener'Tag, Counted => True));
   end Create;

   Set_Delay_Bind : Runtime.Method_Cache;

   function Set_Delay
     (Self        : Godot.MethodTweener.MethodTweener;
      Delay_Value : Long_Float) return Godot.MethodTweener.MethodTweener'Class is
      Delay_Value_Argument : aliased constant Long_Float := Delay_Value;
      Result : aliased System.Address := System.Null_Address;
   begin
      Runtime.Call (Set_Delay_Bind, "MethodTweener", "set_delay", 266477812, Godot.Handle (Self),
         [Delay_Value_Argument'Address], Result'Address);
      return Godot.MethodTweener.MethodTweener'Class (Runtime.Wrap (Result, Godot.MethodTweener.MethodTweener'Tag,
         Counted => True, Owned => True));
   end Set_Delay;

   Set_Trans_Bind : Runtime.Method_Cache;

   function Set_Trans
     (Self  : Godot.MethodTweener.MethodTweener;
      Trans : Godot.Tween.TransitionType) return Godot.MethodTweener.MethodTweener'Class is
      Trans_Argument : aliased constant Interfaces.Integer_64 := Godot.Tween.TransitionType'Enum_Rep (Trans);
      Result : aliased System.Address := System.Null_Address;
   begin
      Runtime.Call (Set_Trans_Bind, "MethodTweener", "set_trans", 3740975367, Godot.Handle (Self),
         [Trans_Argument'Address], Result'Address);
      return Godot.MethodTweener.MethodTweener'Class (Runtime.Wrap (Result, Godot.MethodTweener.MethodTweener'Tag,
         Counted => True, Owned => True));
   end Set_Trans;

   Set_Ease_Bind : Runtime.Method_Cache;

   function Set_Ease
     (Self : Godot.MethodTweener.MethodTweener;
      Ease : Godot.Tween.EaseType) return Godot.MethodTweener.MethodTweener'Class is
      Ease_Argument : aliased constant Interfaces.Integer_64 := Godot.Tween.EaseType'Enum_Rep (Ease);
      Result : aliased System.Address := System.Null_Address;
   begin
      Runtime.Call (Set_Ease_Bind, "MethodTweener", "set_ease", 315540545, Godot.Handle (Self),
         [Ease_Argument'Address], Result'Address);
      return Godot.MethodTweener.MethodTweener'Class (Runtime.Wrap (Result, Godot.MethodTweener.MethodTweener'Tag,
         Counted => True, Owned => True));
   end Set_Ease;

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
         Class := Registry.New_Class (Name, "MethodTweener", New_Instance'Unrestricted_Access,
           Free_Instance'Unrestricted_Access, Runs_In_Editor);
         Registry.Register (Class);
      end Register;

      function Get (Item : Godot.Wrapper'Class) return access Extended is
        (Conversions.To_Pointer (Registry.Instance_Of (Godot.Handle (Item), Class)));

   end Extension;

   procedure Register is
   begin
      Runtime.Register_Class ("MethodTweener", Godot.MethodTweener.MethodTweener'Tag, Make'Access);
   end Register;

begin
   Register;
end Godot.MethodTweener;
