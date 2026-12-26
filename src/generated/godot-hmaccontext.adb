--  GENERATED from extension_api.json by tools/generate.py. DO NOT EDIT.
--  Regenerate with: make generate

with Godot.HashingContext;
with Godot.Runtime;
with Interfaces;
with System;

package body Godot.HMACContext is

   pragma Warnings (Off, "use clause for type*");
   use type Interfaces.Integer_64;
   use type Interfaces.Unsigned_8;
   pragma Warnings (On, "use clause for type*");

   function Make (Handle : System.Address; Counted : Boolean) return Godot.Wrapper'Class is
   begin
      return Result : Godot.HMACContext.HMACContext do
         Godot.Wrapper (Result).Handle := Handle;
         Godot.Wrapper (Result).Counted := Counted;
      end return;
   end Make;

   function Create return HMACContext'Class is
   begin
      return HMACContext'Class (Runtime.Construct_Object ("HMACContext", HMACContext'Tag));
   end Create;

   Start_Bind : Runtime.Method_Cache;

   function Start
     (Self      : Godot.HMACContext.HMACContext;
      Hash_Type : Godot.HashingContext.HashType;
      Key       : Godot.PackedByteArray) return Godot.Global_Scope.Error is
      Hash_Type_Argument : aliased constant Interfaces.Integer_64 := Godot.HashingContext.HashType'Enum_Rep (Hash_Type);
      Result : aliased Interfaces.Integer_64 := 0;
   begin
      Runtime.Call (Start_Bind, "HMACContext", "start", 3537364598, Runtime.Not_Null (Godot.Handle (Self)),
         [Hash_Type_Argument'Address, Key.Value.Native'Address], Result'Address);
      return Godot.Global_Scope.Error'Enum_Val (Result);
   end Start;

   procedure Start
     (Self      : Godot.HMACContext.HMACContext;
      Hash_Type : Godot.HashingContext.HashType;
      Key       : Godot.PackedByteArray) is
      Status_Of_Call : constant Godot.Global_Scope.Error := Start (Self => Self, Hash_Type => Hash_Type, Key => Key);
   begin
      if Godot.Global_Scope."/=" (Status_Of_Call, Godot.Global_Scope.OK) then
         raise Godot_Error with "HMACContext.start: " & Status_Of_Call'Image;
      end if;
   end Start;

   Update_Bind : Runtime.Method_Cache;

   function Update
     (Self : Godot.HMACContext.HMACContext;
      Data : Godot.PackedByteArray) return Godot.Global_Scope.Error is
      Result : aliased Interfaces.Integer_64 := 0;
   begin
      Runtime.Call (Update_Bind, "HMACContext", "update", 680677267, Runtime.Not_Null (Godot.Handle (Self)),
         [Data.Value.Native'Address], Result'Address);
      return Godot.Global_Scope.Error'Enum_Val (Result);
   end Update;

   procedure Update (Self : Godot.HMACContext.HMACContext; Data : Godot.PackedByteArray) is
      Status_Of_Call : constant Godot.Global_Scope.Error := Update (Self => Self, Data => Data);
   begin
      if Godot.Global_Scope."/=" (Status_Of_Call, Godot.Global_Scope.OK) then
         raise Godot_Error with "HMACContext.update: " & Status_Of_Call'Image;
      end if;
   end Update;

   Finish_Bind : Runtime.Method_Cache;

   function Finish (Self : Godot.HMACContext.HMACContext) return Godot.PackedByteArray is
      Result : aliased Godot.PackedByteArray;
   begin
      Runtime.Call (Finish_Bind, "HMACContext", "finish", 2115431945, Runtime.Not_Null (Godot.Handle (Self)),
         Runtime.NO_ARGUMENTS, Result.Value.Native'Address);
      return Result;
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
      Runtime.Register_Class ("HMACContext", Godot.HMACContext.HMACContext'Tag, Make'Access, Counted => True);
   end Register;

begin
   Register;
end Godot.HMACContext;
