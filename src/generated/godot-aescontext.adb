--  GENERATED from extension_api.json by tools/generate.py. DO NOT EDIT.
--  Regenerate with: make generate

with Godot.Runtime;
with Interfaces;
with System;

package body Godot.AESContext is

   pragma Warnings (Off, "use clause for type*");
   use type Interfaces.Integer_64;
   use type Interfaces.Unsigned_8;
   pragma Warnings (On, "use clause for type*");

   function Make (Handle : System.Address; Counted : Boolean) return Godot.Wrapper'Class is
   begin
      return Result : Godot.AESContext.AESContext do
         Godot.Wrapper (Result).Handle := Handle;
         Godot.Wrapper (Result).Counted := Counted;
      end return;
   end Make;

   function Create return AESContext'Class is
   begin
      return AESContext'Class (Runtime.Construct_Object ("AESContext", AESContext'Tag));
   end Create;

   Start_Bind : Runtime.Method_Cache;

   function Start
     (Self       : Godot.AESContext.AESContext;
      Mode_Value : Godot.AESContext.Mode;
      Key        : Godot.PackedByteArray;
      Iv         : Godot.PackedByteArray := Godot.Empty) return Godot.Global_Scope.Error is
      Mode_Value_Argument : aliased constant Interfaces.Integer_64 := Godot.AESContext.Mode'Enum_Rep (Mode_Value);
      Result : aliased Interfaces.Integer_64 := 0;
   begin
      Runtime.Call (Start_Bind, "AESContext", "start", 3122411423, Runtime.Not_Null (Godot.Handle (Self)),
         [Mode_Value_Argument'Address, Key.Value.Native'Address, Iv.Value.Native'Address], Result'Address);
      return Godot.Global_Scope.Error'Enum_Val (Result);
   end Start;

   procedure Start
     (Self       : Godot.AESContext.AESContext;
      Mode_Value : Godot.AESContext.Mode;
      Key        : Godot.PackedByteArray;
      Iv         : Godot.PackedByteArray := Godot.Empty) is
      Status_Of_Call : constant Godot.Global_Scope.Error := Start (Self => Self, Mode_Value => Mode_Value, Key => Key,
        Iv => Iv);
   begin
      if Godot.Global_Scope."/=" (Status_Of_Call, Godot.Global_Scope.OK) then
         raise Godot_Error with "AESContext.start: " & Status_Of_Call'Image;
      end if;
   end Start;

   Update_Bind : Runtime.Method_Cache;

   function Update (Self : Godot.AESContext.AESContext; Src : Godot.PackedByteArray) return Godot.PackedByteArray is
      Result : aliased Godot.PackedByteArray;
   begin
      Runtime.Call (Update_Bind, "AESContext", "update", 527836100, Runtime.Not_Null (Godot.Handle (Self)),
         [Src.Value.Native'Address], Result.Value.Native'Address);
      return Result;
   end Update;

   Get_Iv_State_Bind : Runtime.Method_Cache;

   function Get_Iv_State (Self : Godot.AESContext.AESContext) return Godot.PackedByteArray is
      Result : aliased Godot.PackedByteArray;
   begin
      Runtime.Call (Get_Iv_State_Bind, "AESContext", "get_iv_state", 2115431945,
         Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, Result.Value.Native'Address);
      return Result;
   end Get_Iv_State;

   Finish_Bind : Runtime.Method_Cache;

   procedure Finish (Self : Godot.AESContext.AESContext) is
   begin
      Runtime.Call (Finish_Bind, "AESContext", "finish", 3218959716, Runtime.Not_Null (Godot.Handle (Self)),
         Runtime.NO_ARGUMENTS, System.Null_Address);
   end Finish;

   package body Extension is


      procedure Register is
      begin
         Shared.Start_Class;
         Shared.Finish_Class;
      end Register;

   end Extension;

   procedure Register is
   begin
      Runtime.Register_Class ("AESContext", Godot.AESContext.AESContext'Tag, Make'Access, Counted => True);
   end Register;

begin
   Register;
end Godot.AESContext;
