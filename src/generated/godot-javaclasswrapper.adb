--  GENERATED from extension_api.json by tools/generate.py. DO NOT EDIT.
--  Regenerate with: make generate

with Godot.JavaClass;
with Godot.JavaObject;
with Godot.Runtime;
with Interfaces;
with System;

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
        JavaClassWrapper'Tag, Owned => False));
   end Singleton;

   function Create return JavaClassWrapper'Class is
   begin
      return JavaClassWrapper'Class (Runtime.Construct_Object ("JavaClassWrapper", JavaClassWrapper'Tag));
   end Create;

   Wrap_Bind : Runtime.Method_Cache;

   function Wrap
     (Self : Godot.JavaClassWrapper.JavaClassWrapper;
      Name : Godot.GString) return Godot.JavaClass.JavaClass'Class is
      Result : aliased System.Address := System.Null_Address;
   begin
      Runtime.Call (Wrap_Bind, "JavaClassWrapper", "wrap", 1124367868, Runtime.Not_Null (Godot.Handle (Self)),
         [Name.Value.Native'Address], Result'Address);
      return Godot.JavaClass.JavaClass'Class (Runtime.Wrap (Result, Godot.JavaClass.JavaClass'Tag, Owned => True));
   end Wrap;

   Get_Exception_Bind : Runtime.Method_Cache;

   function Get_Exception (Self : Godot.JavaClassWrapper.JavaClassWrapper) return Godot.JavaObject.JavaObject'Class is
      Result : aliased System.Address := System.Null_Address;
   begin
      Runtime.Call (Get_Exception_Bind, "JavaClassWrapper", "get_exception", 3277089691,
         Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, Result'Address);
      return Godot.JavaObject.JavaObject'Class (Runtime.Wrap (Result, Godot.JavaObject.JavaObject'Tag, Owned => True));
   end Get_Exception;

   Create_Sam_Callback_Bind : Runtime.Method_Cache;

   function Create_Sam_Callback
     (Self           : Godot.JavaClassWrapper.JavaClassWrapper;
      Sam_Interface  : Godot.GString;
      Callable_Value : Godot.Callable) return Godot.JavaObject.JavaObject'Class is
      Result : aliased System.Address := System.Null_Address;
   begin
      Runtime.Call (Create_Sam_Callback_Bind, "JavaClassWrapper", "create_sam_callback", 2479014754,
         Runtime.Not_Null (Godot.Handle (Self)), [Sam_Interface.Value.Native'Address,
         Callable_Value.Value.Native'Address], Result'Address);
      return Godot.JavaObject.JavaObject'Class (Runtime.Wrap (Result, Godot.JavaObject.JavaObject'Tag, Owned => True));
   end Create_Sam_Callback;

   Create_Proxy_Bind : Runtime.Method_Cache;

   function Create_Proxy
     (Self         : Godot.JavaClassWrapper.JavaClassWrapper;
      Object_Value : Godot.Object.Object'Class;
      Interfaces   : Godot.PackedStringArray) return Godot.JavaObject.JavaObject'Class is
      Object_Value_Argument : aliased constant System.Address := Godot.Handle (Object_Value);
      Result : aliased System.Address := System.Null_Address;
   begin
      Runtime.Call (Create_Proxy_Bind, "JavaClassWrapper", "create_proxy", 2694931752,
         Runtime.Not_Null (Godot.Handle (Self)), [Object_Value_Argument'Address, Interfaces.Value.Native'Address],
         Result'Address);
      return Godot.JavaObject.JavaObject'Class (Runtime.Wrap (Result, Godot.JavaObject.JavaObject'Tag, Owned => True));
   end Create_Proxy;

   function Wrap (Name : Godot.GString) return Godot.JavaClass.JavaClass'Class is
   begin
      return Wrap (Singleton, Name => Name);
   end Wrap;

   function Get_Exception return Godot.JavaObject.JavaObject'Class is
   begin
      return Get_Exception (Singleton);
   end Get_Exception;

   function Create_Sam_Callback
     (Sam_Interface  : Godot.GString;
      Callable_Value : Godot.Callable) return Godot.JavaObject.JavaObject'Class is
   begin
      return Create_Sam_Callback (Singleton, Sam_Interface => Sam_Interface, Callable_Value => Callable_Value);
   end Create_Sam_Callback;

   function Create_Proxy
     (Object_Value : Godot.Object.Object'Class;
      Interfaces   : Godot.PackedStringArray) return Godot.JavaObject.JavaObject'Class is
   begin
      return Create_Proxy (Singleton, Object_Value => Object_Value, Interfaces => Interfaces);
   end Create_Proxy;

   package body Extension is


      procedure Register is
      begin
         Shared.Start_Class;
         Shared.Finish_Class;
      end Register;

   end Extension;

   procedure Register is
   begin
      Runtime.Register_Class ("JavaClassWrapper", Godot.JavaClassWrapper.JavaClassWrapper'Tag, Make'Access,
        Counted => False);
   end Register;

begin
   Register;
end Godot.JavaClassWrapper;
