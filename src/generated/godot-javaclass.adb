--  GENERATED from extension_api.json by tools/generate.py. DO NOT EDIT.
--  Regenerate with: make generate

with Godot.Runtime;
with Interfaces;
with System;

package body Godot.JavaClass is

   pragma Warnings (Off, "use clause for type*");
   use type Interfaces.Integer_64;
   use type Interfaces.Unsigned_8;
   pragma Warnings (On, "use clause for type*");

   function Make (Handle : System.Address; Counted : Boolean) return Godot.Wrapper'Class is
   begin
      return Result : Godot.JavaClass.JavaClass do
         Godot.Wrapper (Result).Handle := Handle;
         Godot.Wrapper (Result).Counted := Counted;
      end return;
   end Make;

   function Create return JavaClass'Class is
   begin
      return JavaClass'Class (Runtime.Construct_Object ("JavaClass", JavaClass'Tag));
   end Create;

   Get_Java_Class_Name_Bind : Runtime.Method_Cache;

   function Get_Java_Class_Name (Self : Godot.JavaClass.JavaClass) return Godot.GString is
      Result : aliased Godot.GString;
   begin
      Runtime.Call (Get_Java_Class_Name_Bind, "JavaClass", "get_java_class_name", 201670096,
         Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, Result.Value.Native'Address);
      return Result;
   end Get_Java_Class_Name;

   Get_Java_Method_List_Bind : Runtime.Method_Cache;

   function Get_Java_Method_List (Self : Godot.JavaClass.JavaClass) return Godot.GArray is
      Result : aliased Godot.GArray;
   begin
      Runtime.Call (Get_Java_Method_List_Bind, "JavaClass", "get_java_method_list", 3995934104,
         Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, Result.Value.Native'Address);
      return Result;
   end Get_Java_Method_List;

   Get_Java_Parent_Class_Bind : Runtime.Method_Cache;

   function Get_Java_Parent_Class (Self : Godot.JavaClass.JavaClass) return Godot.JavaClass.JavaClass'Class is
      Result : aliased System.Address := System.Null_Address;
   begin
      Runtime.Call (Get_Java_Parent_Class_Bind, "JavaClass", "get_java_parent_class", 541536347,
         Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, Result'Address);
      return Godot.JavaClass.JavaClass'Class (Runtime.Wrap (Result, Godot.JavaClass.JavaClass'Tag, Owned => True));
   end Get_Java_Parent_Class;

   Has_Java_Method_Bind : Runtime.Method_Cache;

   function Has_Java_Method (Self : Godot.JavaClass.JavaClass; Method : Godot.StringName) return Boolean is
      Result : aliased Interfaces.Unsigned_8 := 0;
   begin
      Runtime.Call (Has_Java_Method_Bind, "JavaClass", "has_java_method", 2619796661,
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
      Runtime.Register_Class ("JavaClass", Godot.JavaClass.JavaClass'Tag, Make'Access, Counted => True);
   end Register;

begin
   Register;
end Godot.JavaClass;
