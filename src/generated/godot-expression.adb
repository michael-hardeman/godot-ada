--  GENERATED from extension_api.json by tools/generate.py. DO NOT EDIT.
--  Regenerate with: make generate

with Godot.Runtime;
with Interfaces;
with System;
with Ada.Unchecked_Deallocation;
with System.Address_To_Access_Conversions;
with Godot.Registry;

package body Godot.Expression is

   pragma Warnings (Off, "use clause for type*");
   use type Interfaces.Integer_64;
   use type Interfaces.Unsigned_8;
   pragma Warnings (On, "use clause for type*");

   function Make (Handle : System.Address; Counted : Boolean) return Godot.Wrapper'Class is
   begin
      return Result : Godot.Expression.Expression do
         Godot.Wrapper (Result).Handle := Handle;
         Godot.Wrapper (Result).Counted := Counted;
      end return;
   end Make;

   function Create return Expression'Class is
   begin
      return Expression'Class (Runtime.Construct_Object ("Expression", Expression'Tag, Counted => True));
   end Create;

   Parse_Bind : Runtime.Method_Cache;

   function Parse
     (Self             : Godot.Expression.Expression;
      Expression_Value : Godot.GString;
      Input_Names      : Godot.PackedStringArray := Godot.Empty) return Godot.Global_Scope.Error is
      Result : aliased Interfaces.Integer_64 := 0;
   begin
      Runtime.Call (Parse_Bind, "Expression", "parse", 3069722906, Godot.Handle (Self),
         [Expression_Value.Value.Native'Address, Input_Names.Value.Native'Address], Result'Address);
      return Godot.Global_Scope.Error'Enum_Val (Result);
   end Parse;

   Execute_Bind : Runtime.Method_Cache;

   function Execute
     (Self             : Godot.Expression.Expression;
      Inputs           : Godot.GArray := Godot.Empty;
      Base_Instance    : Godot.Object.Object'Class;
      Show_Error       : Boolean := True;
      Const_Calls_Only : Boolean := False) return Godot.Variant is
      Base_Instance_Argument : aliased constant System.Address := Godot.Handle (Base_Instance);
      Show_Error_Argument : aliased constant Interfaces.Unsigned_8 := Boolean'Pos (Show_Error);
      Const_Calls_Only_Argument : aliased constant Interfaces.Unsigned_8 := Boolean'Pos (Const_Calls_Only);
      Result : aliased Godot.Variant;
   begin
      Runtime.Call (Execute_Bind, "Expression", "execute", 3712471238, Godot.Handle (Self),
         [Inputs.Value.Native'Address, Base_Instance_Argument'Address, Show_Error_Argument'Address,
         Const_Calls_Only_Argument'Address], Result.Value.Native'Address);
      return Result;
   end Execute;

   Has_Execute_Failed_Bind : Runtime.Method_Cache;

   function Has_Execute_Failed (Self : Godot.Expression.Expression) return Boolean is
      Result : aliased Interfaces.Unsigned_8 := 0;
   begin
      Runtime.Call (Has_Execute_Failed_Bind, "Expression", "has_execute_failed", 36873697, Godot.Handle (Self),
         Runtime.NO_ARGUMENTS, Result'Address);
      return Result /= 0;
   end Has_Execute_Failed;

   Get_Error_Text_Bind : Runtime.Method_Cache;

   function Get_Error_Text (Self : Godot.Expression.Expression) return Godot.GString is
      Result : aliased Godot.GString;
   begin
      Runtime.Call (Get_Error_Text_Bind, "Expression", "get_error_text", 201670096, Godot.Handle (Self),
         Runtime.NO_ARGUMENTS, Result.Value.Native'Address);
      return Result;
   end Get_Error_Text;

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
         Class := Registry.New_Class (Name, "Expression", New_Instance'Unrestricted_Access,
           Free_Instance'Unrestricted_Access, Runs_In_Editor);
         Registry.Register (Class);
      end Register;

      function Get (Item : Godot.Wrapper'Class) return access Extended is
        (Conversions.To_Pointer (Registry.Instance_Of (Godot.Handle (Item), Class)));

   end Extension;

   procedure Register is
   begin
      Runtime.Register_Class ("Expression", Godot.Expression.Expression'Tag, Make'Access);
   end Register;

begin
   Register;
end Godot.Expression;
