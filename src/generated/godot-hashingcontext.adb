--  GENERATED from extension_api.json by tools/generate.py. DO NOT EDIT.
--  Regenerate with: make generate

with Godot.Runtime;
with Interfaces;
with System;

package body Godot.HashingContext is

   pragma Warnings (Off, "use clause for type*");
   use type Interfaces.Integer_64;
   use type Interfaces.Unsigned_8;
   pragma Warnings (On, "use clause for type*");

   function Make (Handle : System.Address; Counted : Boolean) return Godot.Wrapper'Class is
   begin
      return Result : Godot.HashingContext.HashingContext do
         Godot.Wrapper (Result).Handle := Handle;
         Godot.Wrapper (Result).Counted := Counted;
      end return;
   end Make;

   function Create return HashingContext'Class is
   begin
      return HashingContext'Class (Runtime.Construct_Object ("HashingContext", HashingContext'Tag));
   end Create;

   Start_Bind : Runtime.Method_Cache;

   function Start
     (Self       : Godot.HashingContext.HashingContext;
      Type_Value : Godot.HashingContext.HashType) return Godot.Global_Scope.Error is
      Type_Value_Argument : aliased constant Interfaces.Integer_64 :=
        Godot.HashingContext.HashType'Enum_Rep (Type_Value);
      Result : aliased Interfaces.Integer_64 := 0;
   begin
      Runtime.Call (Start_Bind, "HashingContext", "start", 3940338335, Runtime.Not_Null (Godot.Handle (Self)),
         [Type_Value_Argument'Address], Result'Address);
      return Godot.Global_Scope.Error'Enum_Val (Result);
   end Start;

   procedure Start (Self : Godot.HashingContext.HashingContext; Type_Value : Godot.HashingContext.HashType) is
      Status_Of_Call : constant Godot.Global_Scope.Error := Start (Self => Self, Type_Value => Type_Value);
   begin
      if Godot.Global_Scope."/=" (Status_Of_Call, Godot.Global_Scope.OK) then
         raise Godot_Error with "HashingContext.start: " & Status_Of_Call'Image;
      end if;
   end Start;

   Update_Bind : Runtime.Method_Cache;

   function Update
     (Self  : Godot.HashingContext.HashingContext;
      Chunk : Godot.PackedByteArray) return Godot.Global_Scope.Error is
      Result : aliased Interfaces.Integer_64 := 0;
   begin
      Runtime.Call (Update_Bind, "HashingContext", "update", 680677267, Runtime.Not_Null (Godot.Handle (Self)),
         [Chunk.Value.Native'Address], Result'Address);
      return Godot.Global_Scope.Error'Enum_Val (Result);
   end Update;

   procedure Update (Self : Godot.HashingContext.HashingContext; Chunk : Godot.PackedByteArray) is
      Status_Of_Call : constant Godot.Global_Scope.Error := Update (Self => Self, Chunk => Chunk);
   begin
      if Godot.Global_Scope."/=" (Status_Of_Call, Godot.Global_Scope.OK) then
         raise Godot_Error with "HashingContext.update: " & Status_Of_Call'Image;
      end if;
   end Update;

   Finish_Bind : Runtime.Method_Cache;

   function Finish (Self : Godot.HashingContext.HashingContext) return Godot.PackedByteArray is
      Result : aliased Godot.PackedByteArray;
   begin
      Runtime.Call (Finish_Bind, "HashingContext", "finish", 2115431945, Runtime.Not_Null (Godot.Handle (Self)),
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
      Runtime.Register_Class ("HashingContext", Godot.HashingContext.HashingContext'Tag, Make'Access, Counted => True);
   end Register;

begin
   Register;
end Godot.HashingContext;
