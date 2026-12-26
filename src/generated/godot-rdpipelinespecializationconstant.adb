--  GENERATED from extension_api.json by tools/generate.py. DO NOT EDIT.
--  Regenerate with: make generate

with Godot.Runtime;
with System;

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
        RDPipelineSpecializationConstant'Tag));
   end Create;

   Set_Value_Bind : Runtime.Method_Cache;

   procedure Set_Value
     (Self  : Godot.RDPipelineSpecializationConstant.RDPipelineSpecializationConstant;
      Value : Godot.Variant) is
   begin
      Runtime.Call (Set_Value_Bind, "RDPipelineSpecializationConstant", "set_value", 1114965689,
         Runtime.Not_Null (Godot.Handle (Self)), [Value.Value.Native'Address], System.Null_Address);
   end Set_Value;

   Get_Value_Bind : Runtime.Method_Cache;

   function Get_Value
     (Self : Godot.RDPipelineSpecializationConstant.RDPipelineSpecializationConstant) return Godot.Variant is
      Result : aliased Godot.Variant;
   begin
      Runtime.Call (Get_Value_Bind, "RDPipelineSpecializationConstant", "get_value", 1214101251,
         Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, Result.Value.Native'Address);
      return Result;
   end Get_Value;

   Set_Constant_Id_Bind : Runtime.Method_Cache;

   procedure Set_Constant_Id
     (Self        : Godot.RDPipelineSpecializationConstant.RDPipelineSpecializationConstant;
      Constant_Id : Interfaces.Unsigned_32) is
      Constant_Id_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Constant_Id);
   begin
      Runtime.Call (Set_Constant_Id_Bind, "RDPipelineSpecializationConstant", "set_constant_id", 1286410249,
         Runtime.Not_Null (Godot.Handle (Self)), [Constant_Id_Argument'Address], System.Null_Address);
   end Set_Constant_Id;

   Get_Constant_Id_Bind : Runtime.Method_Cache;

   function Get_Constant_Id
     (Self : Godot.RDPipelineSpecializationConstant.RDPipelineSpecializationConstant) return Interfaces.Unsigned_32 is
      Result : aliased Interfaces.Integer_64 := 0;
   begin
      Runtime.Call (Get_Constant_Id_Bind, "RDPipelineSpecializationConstant", "get_constant_id", 3905245786,
         Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, Result'Address);
      return Interfaces.Unsigned_32 (Result);
   end Get_Constant_Id;

   package body Extension is


      procedure Register is
      begin
         Shared.Start_Class;
         Shared.Finish_Class;
      end Register;

   end Extension;

   procedure Register is
   begin
      Runtime.Register_Class ("RDPipelineSpecializationConstant",
        Godot.RDPipelineSpecializationConstant.RDPipelineSpecializationConstant'Tag, Make'Access, Counted => True);
   end Register;

begin
   Register;
end Godot.RDPipelineSpecializationConstant;
