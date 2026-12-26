--  GENERATED from extension_api.json by tools/generate.py. DO NOT EDIT.
--  Regenerate with: make generate

with Godot.Runtime;
with System;
with Ada.Unchecked_Deallocation;
with System.Address_To_Access_Conversions;
with Godot.Registry;

package body Godot.RDPipelineSpecializationConstant is

   pragma Warnings (Off, "use clause for type*");
   use type Interfaces.Integer_64;
   use type Interfaces.Unsigned_8;
   pragma Warnings (On, "use clause for type*");

   function Make (Handle : System.Address; Counted : Boolean) return Godot.Wrapper'Class is
   begin
      return Result : Godot.RDPipelineSpecializationConstant.RDPipelineSpecializationConstant do
         Godot.Wrapper (Result).Handle := Handle;
         Godot.Wrapper (Result).Counted := Counted;
      end return;
   end Make;

   function Create return RDPipelineSpecializationConstant'Class is
   begin
      return RDPipelineSpecializationConstant'Class (Runtime.Construct_Object ("RDPipelineSpecializationConstant",
        RDPipelineSpecializationConstant'Tag, Counted => True));
   end Create;

   Set_Value_Bind : Runtime.Method_Cache;

   procedure Set_Value
     (Self  : Godot.RDPipelineSpecializationConstant.RDPipelineSpecializationConstant;
      Value : Godot.Variant) is
   begin
      Runtime.Call (Set_Value_Bind, "RDPipelineSpecializationConstant", "set_value", 1114965689, Godot.Handle (Self),
         [Value.Value.Native'Address], System.Null_Address);
   end Set_Value;

   Get_Value_Bind : Runtime.Method_Cache;

   function Get_Value
     (Self : Godot.RDPipelineSpecializationConstant.RDPipelineSpecializationConstant) return Godot.Variant is
      Result : aliased Godot.Variant;
   begin
      Runtime.Call (Get_Value_Bind, "RDPipelineSpecializationConstant", "get_value", 1214101251, Godot.Handle (Self),
         Runtime.NO_ARGUMENTS, Result.Value.Native'Address);
      return Result;
   end Get_Value;

   Set_Constant_Id_Bind : Runtime.Method_Cache;

   procedure Set_Constant_Id
     (Self        : Godot.RDPipelineSpecializationConstant.RDPipelineSpecializationConstant;
      Constant_Id : Interfaces.Unsigned_32) is
      Constant_Id_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Constant_Id);
   begin
      Runtime.Call (Set_Constant_Id_Bind, "RDPipelineSpecializationConstant", "set_constant_id", 1286410249,
         Godot.Handle (Self), [Constant_Id_Argument'Address], System.Null_Address);
   end Set_Constant_Id;

   Get_Constant_Id_Bind : Runtime.Method_Cache;

   function Get_Constant_Id
     (Self : Godot.RDPipelineSpecializationConstant.RDPipelineSpecializationConstant) return Interfaces.Unsigned_32 is
      Result : aliased Interfaces.Integer_64 := 0;
   begin
      Runtime.Call (Get_Constant_Id_Bind, "RDPipelineSpecializationConstant", "get_constant_id", 3905245786,
         Godot.Handle (Self), Runtime.NO_ARGUMENTS, Result'Address);
      return Interfaces.Unsigned_32 (Result);
   end Get_Constant_Id;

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
         Class := Registry.New_Class (Name, "RDPipelineSpecializationConstant", New_Instance'Unrestricted_Access,
           Free_Instance'Unrestricted_Access, Runs_In_Editor);
         Registry.Register (Class);
      end Register;

      function Get (Item : Godot.Wrapper'Class) return access Extended is
        (Conversions.To_Pointer (Registry.Instance_Of (Godot.Handle (Item), Class)));

   end Extension;

   procedure Register is
   begin
      Runtime.Register_Class ("RDPipelineSpecializationConstant",
        Godot.RDPipelineSpecializationConstant.RDPipelineSpecializationConstant'Tag, Make'Access);
   end Register;

begin
   Register;
end Godot.RDPipelineSpecializationConstant;
