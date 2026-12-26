--  GENERATED from extension_api.json by tools/generate.py. DO NOT EDIT.
--  Regenerate with: make generate

with Godot.JavaClass;
with Godot.Runtime;
with Interfaces;
with System;
with Ada.Unchecked_Deallocation;
with System.Address_To_Access_Conversions;
with Godot.Registry;

package body Godot.JavaObject is

   pragma Warnings (Off, "use clause for type*");
   use type Interfaces.Integer_64;
   use type Interfaces.Unsigned_8;
   pragma Warnings (On, "use clause for type*");

   function Make (Handle : System.Address; Counted : Boolean) return Godot.Wrapper'Class is
   begin
      return Result : Godot.JavaObject.JavaObject do
         Godot.Wrapper (Result).Handle := Handle;
         Godot.Wrapper (Result).Counted := Counted;
      end return;
   end Make;

   function Create return JavaObject'Class is
   begin
      return JavaObject'Class (Runtime.Construct_Object ("JavaObject", JavaObject'Tag, Counted => True));
   end Create;

   Get_Java_Class_Bind : Runtime.Method_Cache;

   function Get_Java_Class (Self : Godot.JavaObject.JavaObject) return Godot.JavaClass.JavaClass'Class is
      Result : aliased System.Address := System.Null_Address;
   begin
      Runtime.Call (Get_Java_Class_Bind, "JavaObject", "get_java_class", 541536347, Godot.Handle (Self),
         Runtime.NO_ARGUMENTS, Result'Address);
      return Godot.JavaClass.JavaClass'Class (Runtime.Wrap (Result, Godot.JavaClass.JavaClass'Tag, Counted => True,
         Owned => True));
   end Get_Java_Class;

   Has_Java_Method_Bind : Runtime.Method_Cache;

   function Has_Java_Method (Self : Godot.JavaObject.JavaObject; Method : Godot.StringName) return Boolean is
      Result : aliased Interfaces.Unsigned_8 := 0;
   begin
      Runtime.Call (Has_Java_Method_Bind, "JavaObject", "has_java_method", 2619796661, Godot.Handle (Self),
         [Method.Value.Native'Address], Result'Address);
      return Result /= 0;
   end Has_Java_Method;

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
         Class := Registry.New_Class (Name, "JavaObject", New_Instance'Unrestricted_Access,
           Free_Instance'Unrestricted_Access, Runs_In_Editor);
         Registry.Register (Class);
      end Register;

      function Get (Item : Godot.Wrapper'Class) return access Extended is
        (Conversions.To_Pointer (Registry.Instance_Of (Godot.Handle (Item), Class)));

   end Extension;

   procedure Register is
   begin
      Runtime.Register_Class ("JavaObject", Godot.JavaObject.JavaObject'Tag, Make'Access);
   end Register;

begin
   Register;
end Godot.JavaObject;
