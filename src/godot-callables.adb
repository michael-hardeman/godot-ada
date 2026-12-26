with Ada.Unchecked_Conversion;
with Ada.Unchecked_Deallocation;
with Interfaces;
with System;
with Godot.Registry;
with Godot.Runtime;
with Godot.Thin;

package body Godot.Callables is

   use type System.Address;

   type Handler_Access is access Handler'Class;
   pragma No_Strict_Aliasing (Handler_Access);

   function To_Handler is new Ada.Unchecked_Conversion (System.Address, Handler_Access);
   function To_Address is new Ada.Unchecked_Conversion (Handler_Access, System.Address);
   procedure Deallocate is new Ada.Unchecked_Deallocation (Handler'Class, Handler_Access);

   procedure Call_Handler
     (Data      : System.Address;
      Arguments : access constant Thin.GDExtensionConstVariantPtr;
      Count     : Thin.GDExtensionInt;
      Result    : Thin.GDExtensionVariantPtr;
      Error     : access Thin.GDExtensionCallError)
     with Convention => C;

   procedure Call_Handler
     (Data      : System.Address;
      Arguments : access constant Thin.GDExtensionConstVariantPtr;
      Count     : Thin.GDExtensionInt;
      Result    : Thin.GDExtensionVariantPtr;
      Error     : access Thin.GDExtensionCallError)
   is
      Values : Variant_Array (1 .. Natural (Count));
      Value  : Variant := NIL;
   begin
      Error.all := (error => Thin.GDEXTENSION_CALL_OK, argument => 0, expected => 0);
      for Index in Values'Range loop
         Values (Index) := Variant_At (Registry.Argument (Arguments.all'Address, Index));
      end loop;
      To_Handler (Data).Call (Values, Value);
      Store (System.Address (Result), Value);
   exception
      when Failure : others =>
         Runtime.Report (Failure);
   end Call_Handler;

   procedure Free_Handler (Data : System.Address) with Convention => C;

   procedure Free_Handler (Data : System.Address) is
      Item : Handler_Access := To_Handler (Data);
   begin
      Deallocate (Item);
   exception
      when Failure : others =>
         Runtime.Report (Failure);
   end Free_Handler;

   Callable_Kind : Runtime.Lifetime (Thin.GDEXTENSION_VARIANT_TYPE_CALLABLE, Copy_Index => 1, Words => 2);

   function Make (Handler : Callables.Handler'Class; Object_Id : Interfaces.Unsigned_64) return Callable is
      Raw  : aliased Runtime.Address_Array (1 .. 2) := [others => System.Null_Address];
      Info : aliased Thin.GDExtensionCallableCustomInfo2 :=
        (callable_userdata       => To_Address (new Callables.Handler'Class'(Handler)),
         token                   => System.Address (Runtime.Library),
         object_id               => Object_Id,
         call_func               => Call_Handler'Access,
         is_valid_func           => null,
         free_func               => Free_Handler'Access,
         hash_func               => null,
         equal_func              => null,
         less_than_func          => null,
         to_string_func          => null,
         get_argument_count_func => null);
   begin
      Thin.callable_custom_create2 (Thin.GDExtensionUninitializedTypePtr (Raw'Address), Info'Access);
      return Result : constant Callable := Callable_At (Raw'Address) do
         Runtime.Destroy (Callable_Kind, Raw'Address);
      end return;
   end Make;

   function To_Callable (Handler : Callables.Handler'Class) return Callable is (Make (Handler, 0));

   function To_Callable (Handler : Callables.Handler'Class; Target : Wrapper'Class) return Callable is
     (Make (Handler, Thin.object_get_instance_id (Thin.GDExtensionConstObjectPtr (Godot.Handle (Target)))));

   type Procedure_Handler is new Handler with record
      Run : Procedure_Access;
   end record;

   overriding procedure Call (Self : in out Procedure_Handler; Arguments : Variant_Array; Result : in out Variant);

   overriding procedure Call (Self : in out Procedure_Handler; Arguments : Variant_Array; Result : in out Variant) is
      pragma Unreferenced (Result);
   begin
      Self.Run (Arguments);
   end Call;

   function To_Callable (Call : not null Procedure_Access) return Callable is
     (To_Callable (Procedure_Handler'(Run => Call)));

end Godot.Callables;
