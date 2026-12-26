--  GENERATED from extension_api.json by tools/generate.py. DO NOT EDIT.
--  Regenerate with: make generate

with Godot.Runtime;
with Interfaces;
with System;

package body Godot.JSONRPC is

   pragma Warnings (Off, "use clause for type*");
   use type Interfaces.Integer_64;
   use type Interfaces.Unsigned_8;
   pragma Warnings (On, "use clause for type*");

   function Make (Handle : System.Address; Counted : Boolean) return Godot.Wrapper'Class is
   begin
      return Result : Godot.JSONRPC.JSONRPC do
         Godot.Wrapper (Result).Handle := Handle;
         Godot.Wrapper (Result).Counted := Counted;
      end return;
   end Make;

   function Create return JSONRPC'Class is
   begin
      return JSONRPC'Class (Runtime.Construct_Object ("JSONRPC", JSONRPC'Tag));
   end Create;

   Set_Method_Bind : Runtime.Method_Cache;

   procedure Set_Method
     (Self     : Godot.JSONRPC.JSONRPC;
      Name     : Godot.GString;
      Callback : Godot.Callable) is
   begin
      Runtime.Call (Set_Method_Bind, "JSONRPC", "set_method", 2137474292, Runtime.Not_Null (Godot.Handle (Self)),
         [Name.Value.Native'Address, Callback.Value.Native'Address], System.Null_Address);
   end Set_Method;

   Process_Action_Bind : Runtime.Method_Cache;

   function Process_Action
     (Self    : Godot.JSONRPC.JSONRPC;
      Action  : Godot.Variant;
      Recurse : Boolean := False) return Godot.Variant is
      Recurse_Argument : aliased constant Interfaces.Unsigned_8 := Boolean'Pos (Recurse);
      Result : aliased Godot.Variant;
   begin
      Runtime.Call (Process_Action_Bind, "JSONRPC", "process_action", 2963479484,
         Runtime.Not_Null (Godot.Handle (Self)), [Action.Value.Native'Address, Recurse_Argument'Address],
         Result.Value.Native'Address);
      return Result;
   end Process_Action;

   Process_String_Bind : Runtime.Method_Cache;

   function Process_String (Self : Godot.JSONRPC.JSONRPC; Action : Godot.GString) return Godot.GString is
      Result : aliased Godot.GString;
   begin
      Runtime.Call (Process_String_Bind, "JSONRPC", "process_string", 1703090593,
         Runtime.Not_Null (Godot.Handle (Self)), [Action.Value.Native'Address], Result.Value.Native'Address);
      return Result;
   end Process_String;

   Make_Request_Bind : Runtime.Method_Cache;

   function Make_Request
     (Self   : Godot.JSONRPC.JSONRPC;
      Method : Godot.GString;
      Params : Godot.Variant;
      Id     : Godot.Variant) return Godot.Dictionary is
      Result : aliased Godot.Dictionary;
   begin
      Runtime.Call (Make_Request_Bind, "JSONRPC", "make_request", 3423508980, Runtime.Not_Null (Godot.Handle (Self)),
         [Method.Value.Native'Address, Params.Value.Native'Address, Id.Value.Native'Address],
         Result.Value.Native'Address);
      return Result;
   end Make_Request;

   Make_Response_Bind : Runtime.Method_Cache;

   function Make_Response
     (Self         : Godot.JSONRPC.JSONRPC;
      Result_Value : Godot.Variant;
      Id           : Godot.Variant) return Godot.Dictionary is
      Result : aliased Godot.Dictionary;
   begin
      Runtime.Call (Make_Response_Bind, "JSONRPC", "make_response", 5053918, Runtime.Not_Null (Godot.Handle (Self)),
         [Result_Value.Value.Native'Address, Id.Value.Native'Address], Result.Value.Native'Address);
      return Result;
   end Make_Response;

   Make_Notification_Bind : Runtime.Method_Cache;

   function Make_Notification
     (Self   : Godot.JSONRPC.JSONRPC;
      Method : Godot.GString;
      Params : Godot.Variant) return Godot.Dictionary is
      Result : aliased Godot.Dictionary;
   begin
      Runtime.Call (Make_Notification_Bind, "JSONRPC", "make_notification", 2949127017,
         Runtime.Not_Null (Godot.Handle (Self)), [Method.Value.Native'Address, Params.Value.Native'Address],
         Result.Value.Native'Address);
      return Result;
   end Make_Notification;

   Make_Response_Error_Bind : Runtime.Method_Cache;

   function Make_Response_Error
     (Self    : Godot.JSONRPC.JSONRPC;
      Code    : Integer;
      Message : Godot.GString;
      Id      : Godot.Variant := Godot.NIL) return Godot.Dictionary is
      Code_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Code);
      Result : aliased Godot.Dictionary;
   begin
      Runtime.Call (Make_Response_Error_Bind, "JSONRPC", "make_response_error", 928596297,
         Runtime.Not_Null (Godot.Handle (Self)), [Code_Argument'Address, Message.Value.Native'Address,
         Id.Value.Native'Address], Result.Value.Native'Address);
      return Result;
   end Make_Response_Error;

   package body Extension is


      procedure Register is
      begin
         Shared.Start_Class;
         Shared.Finish_Class;
      end Register;

   end Extension;

   procedure Register is
   begin
      Runtime.Register_Class ("JSONRPC", Godot.JSONRPC.JSONRPC'Tag, Make'Access, Counted => False);
   end Register;

begin
   Register;
end Godot.JSONRPC;
