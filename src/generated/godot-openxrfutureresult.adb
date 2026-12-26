--  GENERATED from extension_api.json by tools/generate.py. DO NOT EDIT.
--  Regenerate with: make generate

with Godot.Runtime;
with System;

package body Godot.OpenXRFutureResult is

   pragma Warnings (Off, "use clause for type*");
   use type Interfaces.Integer_64;
   use type Interfaces.Unsigned_8;
   pragma Warnings (On, "use clause for type*");

   function Make (Handle : System.Address; Counted : Boolean) return Godot.Wrapper'Class is
   begin
      return Result : Godot.OpenXRFutureResult.OpenXRFutureResult do
         Godot.Wrapper (Result).Handle := Handle;
         Godot.Wrapper (Result).Counted := Counted;
      end return;
   end Make;

   Get_Status_Bind : Runtime.Method_Cache;

   function Get_Status
     (Self : Godot.OpenXRFutureResult.OpenXRFutureResult) return Godot.OpenXRFutureResult.ResultStatus is
      Result : aliased Interfaces.Integer_64 := 0;
   begin
      Runtime.Call (Get_Status_Bind, "OpenXRFutureResult", "get_status", 2023607463,
         Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, Result'Address);
      return Godot.OpenXRFutureResult.ResultStatus'Enum_Val (Result);
   end Get_Status;

   Get_Future_Bind : Runtime.Method_Cache;

   function Get_Future (Self : Godot.OpenXRFutureResult.OpenXRFutureResult) return Interfaces.Unsigned_64 is
      Result : aliased Interfaces.Integer_64 := 0;
   begin
      Runtime.Call (Get_Future_Bind, "OpenXRFutureResult", "get_future", 3905245786,
         Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, Result'Address);
      return Runtime.To_Unsigned_64 (Result);
   end Get_Future;

   Cancel_Future_Bind : Runtime.Method_Cache;

   procedure Cancel_Future (Self : Godot.OpenXRFutureResult.OpenXRFutureResult) is
   begin
      Runtime.Call (Cancel_Future_Bind, "OpenXRFutureResult", "cancel_future", 3218959716,
         Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, System.Null_Address);
   end Cancel_Future;

   Set_Result_Value_Bind : Runtime.Method_Cache;

   procedure Set_Result_Value (Self : Godot.OpenXRFutureResult.OpenXRFutureResult; Result_Value : Godot.Variant) is
   begin
      Runtime.Call (Set_Result_Value_Bind, "OpenXRFutureResult", "set_result_value", 1114965689,
         Runtime.Not_Null (Godot.Handle (Self)), [Result_Value.Value.Native'Address], System.Null_Address);
   end Set_Result_Value;

   Get_Result_Value_Bind : Runtime.Method_Cache;

   function Get_Result_Value (Self : Godot.OpenXRFutureResult.OpenXRFutureResult) return Godot.Variant is
      Result : aliased Godot.Variant;
   begin
      Runtime.Call (Get_Result_Value_Bind, "OpenXRFutureResult", "get_result_value", 1214101251,
         Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, Result.Value.Native'Address);
      return Result;
   end Get_Result_Value;

   package body Extension is


      procedure Register is
      begin
         Shared.Start_Class;
         Shared.Finish_Class;
      end Register;

   end Extension;

   procedure Register is
   begin
      Runtime.Register_Class ("OpenXRFutureResult", Godot.OpenXRFutureResult.OpenXRFutureResult'Tag, Make'Access,
        Counted => True);
   end Register;

begin
   Register;
end Godot.OpenXRFutureResult;
