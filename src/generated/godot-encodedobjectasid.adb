--  GENERATED from extension_api.json by tools/generate.py. DO NOT EDIT.
--  Regenerate with: make generate

with Godot.Runtime;
with System;

package body Godot.EncodedObjectAsID is

   pragma Warnings (Off, "use clause for type*");
   use type Interfaces.Integer_64;
   use type Interfaces.Unsigned_8;
   pragma Warnings (On, "use clause for type*");

   function Make (Handle : System.Address; Counted : Boolean) return Godot.Wrapper'Class is
   begin
      return Result : Godot.EncodedObjectAsID.EncodedObjectAsID do
         Godot.Wrapper (Result).Handle := Handle;
         Godot.Wrapper (Result).Counted := Counted;
      end return;
   end Make;

   function Create return EncodedObjectAsID'Class is
   begin
      return EncodedObjectAsID'Class (Runtime.Construct_Object ("EncodedObjectAsID", EncodedObjectAsID'Tag));
   end Create;

   Set_Object_Id_Bind : Runtime.Method_Cache;

   procedure Set_Object_Id (Self : Godot.EncodedObjectAsID.EncodedObjectAsID; Id : Interfaces.Unsigned_64) is
      Id_Argument : aliased constant Interfaces.Integer_64 := Runtime.To_Integer_64 (Id);
   begin
      Runtime.Call (Set_Object_Id_Bind, "EncodedObjectAsID", "set_object_id", 1286410249,
         Runtime.Not_Null (Godot.Handle (Self)), [Id_Argument'Address], System.Null_Address);
   end Set_Object_Id;

   Get_Object_Id_Bind : Runtime.Method_Cache;

   function Get_Object_Id (Self : Godot.EncodedObjectAsID.EncodedObjectAsID) return Interfaces.Unsigned_64 is
      Result : aliased Interfaces.Integer_64 := 0;
   begin
      Runtime.Call (Get_Object_Id_Bind, "EncodedObjectAsID", "get_object_id", 3905245786,
         Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, Result'Address);
      return Runtime.To_Unsigned_64 (Result);
   end Get_Object_Id;

   package body Extension is


      procedure Register is
      begin
         Shared.Start_Class;
         Shared.Finish_Class;
      end Register;

   end Extension;

   procedure Register is
   begin
      Runtime.Register_Class ("EncodedObjectAsID", Godot.EncodedObjectAsID.EncodedObjectAsID'Tag, Make'Access,
        Counted => True);
   end Register;

begin
   Register;
end Godot.EncodedObjectAsID;
