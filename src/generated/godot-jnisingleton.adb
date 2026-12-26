--  GENERATED from extension_api.json by tools/generate.py. DO NOT EDIT.
--  Regenerate with: make generate

with Godot.Runtime;
with Interfaces;
with System;

package body Godot.JNISingleton is

   pragma Warnings (Off, "use clause for type*");
   use type Interfaces.Integer_64;
   use type Interfaces.Unsigned_8;
   pragma Warnings (On, "use clause for type*");

   function Make (Handle : System.Address; Counted : Boolean) return Godot.Wrapper'Class is
   begin
      return Result : Godot.JNISingleton.JNISingleton do
         Godot.Wrapper (Result).Handle := Handle;
         Godot.Wrapper (Result).Counted := Counted;
      end return;
   end Make;

   function Create return JNISingleton'Class is
   begin
      return JNISingleton'Class (Runtime.Construct_Object ("JNISingleton", JNISingleton'Tag));
   end Create;

   Has_Java_Method_Bind : Runtime.Method_Cache;

   function Has_Java_Method (Self : Godot.JNISingleton.JNISingleton; Method : Godot.StringName) return Boolean is
      Result : aliased Interfaces.Unsigned_8 := 0;
   begin
      Runtime.Call (Has_Java_Method_Bind, "JNISingleton", "has_java_method", 2619796661,
         Runtime.Not_Null (Godot.Handle (Self)), [Method.Value.Native'Address], Result'Address);
      return Result /= 0;
   end Has_Java_Method;

   package body Extension is


      procedure Register is
      begin
         Shared.Start_Class;
         Shared.Finish_Class;
      end Register;

   end Extension;

   procedure Register is
   begin
      Runtime.Register_Class ("JNISingleton", Godot.JNISingleton.JNISingleton'Tag, Make'Access, Counted => False);
   end Register;

begin
   Register;
end Godot.JNISingleton;
