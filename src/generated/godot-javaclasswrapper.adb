--  GENERATED from extension_api.json by tools/generate.py. DO NOT EDIT.
--  Regenerate with: make generate

with Godot.JavaClass;
with Godot.JavaObject;
with Godot.Runtime;
with Interfaces;
with System;
with Ada.Unchecked_Deallocation;
with System.Address_To_Access_Conversions;
with Godot.Registry;

package body Godot.JavaClassWrapper is

   pragma Warnings (Off, "use clause for type*");
   use type Interfaces.Integer_64;
   use type Interfaces.Unsigned_8;
   pragma Warnings (On, "use clause for type*");

   function Make (Handle : System.Address; Counted : Boolean) return Godot.Wrapper'Class is
   begin
      return Result : Godot.JavaClassWrapper.JavaClassWrapper do
         Godot.Wrapper (Result).Handle := Handle;
         Godot.Wrapper (Result).Counted := Counted;
      end return;
   end Make;

   Singleton_Object : Runtime.Singleton_Cache;

   function Singleton return JavaClassWrapper is
   begin
      return JavaClassWrapper (Runtime.Wrap (Runtime.Singleton (Singleton_Object, "JavaClassWrapper"),
        JavaClassWrapper'Tag, Counted => False, Owned => False));
   end Singleton;

   function Create return JavaClassWrapper'Class is
   begin
      return JavaClassWrapper'Class (Runtime.Construct_Object ("JavaClassWrapper", JavaClassWrapper'Tag,
        Counted => False));
   end Create;

   Wrap_Bind : Runtime.Method_Cache;

   function Wrap
     (Self : Godot.JavaClassWrapper.JavaClassWrapper;
      Name : Godot.GString) return Godot.JavaClass.JavaClass'Class is
      Result : aliased System.Address := System.Null_Address;
   begin
      Runtime.Call (Wrap_Bind, "JavaClassWrapper", "wrap", 1124367868, Godot.Handle (Self),
         [Name.Value.Native'Address], Result'Address);
      return Godot.JavaClass.JavaClass'Class (Runtime.Wrap (Result, Godot.JavaClass.JavaClass'Tag, Counted => True,
         Owned => True));
   end Wrap;

   Get_Exception_Bind : Runtime.Method_Cache;

   function Get_Exception (Self : Godot.JavaClassWrapper.JavaClassWrapper) return Godot.JavaObject.JavaObject'Class is
      Result : aliased System.Address := System.Null_Address;
   begin
      Runtime.Call (Get_Exception_Bind, "JavaClassWrapper", "get_exception", 3277089691, Godot.Handle (Self),
         Runtime.NO_ARGUMENTS, Result'Address);
      return Godot.JavaObject.JavaObject'Class (Runtime.Wrap (Result, Godot.JavaObject.JavaObject'Tag,
         Counted => True, Owned => True));
   end Get_Exception;

   Create_Sam_Callback_Bind : Runtime.Method_Cache;

   function Create_Sam_Callback
     (Self           : Godot.JavaClassWrapper.JavaClassWrapper;
      Sam_Interface  : Godot.GString;
      Callable_Value : Godot.Callable) return Godot.JavaObject.JavaObject'Class is
      Result : aliased System.Address := System.Null_Address;
   begin
      Runtime.Call (Create_Sam_Callback_Bind, "JavaClassWrapper", "create_sam_callback", 2479014754,
         Godot.Handle (Self), [Sam_Interface.Value.Native'Address, Callable_Value.Value.Native'Address],
         Result'Address);
      return Godot.JavaObject.JavaObject'Class (Runtime.Wrap (Result, Godot.JavaObject.JavaObject'Tag,
         Counted => True, Owned => True));
   end Create_Sam_Callback;

   Create_Proxy_Bind : Runtime.Method_Cache;

   function Create_Proxy
     (Self         : Godot.JavaClassWrapper.JavaClassWrapper;
      Object_Value : Godot.Object.Object'Class;
      Interfaces   : Godot.PackedStringArray) return Godot.JavaObject.JavaObject'Class is
      Object_Value_Argument : aliased constant System.Address := Godot.Handle (Object_Value);
      Result : aliased System.Address := System.Null_Address;
   begin
      Runtime.Call (Create_Proxy_Bind, "JavaClassWrapper", "create_proxy", 2694931752, Godot.Handle (Self),
         [Object_Value_Argument'Address, Interfaces.Value.Native'Address], Result'Address);
      return Godot.JavaObject.JavaObject'Class (Runtime.Wrap (Result, Godot.JavaObject.JavaObject'Tag,
         Counted => True, Owned => True));
   end Create_Proxy;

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
         Class := Registry.New_Class (Name, "JavaClassWrapper", New_Instance'Unrestricted_Access,
           Free_Instance'Unrestricted_Access, Runs_In_Editor);
         Registry.Register (Class);
      end Register;

      function Get (Item : Godot.Wrapper'Class) return access Extended is
        (Conversions.To_Pointer (Registry.Instance_Of (Godot.Handle (Item), Class)));

   end Extension;

   procedure Register is
   begin
      Runtime.Register_Class ("JavaClassWrapper", Godot.JavaClassWrapper.JavaClassWrapper'Tag, Make'Access);
   end Register;

begin
   Register;
end Godot.JavaClassWrapper;
