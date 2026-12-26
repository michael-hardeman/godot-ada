--  GENERATED from extension_api.json by tools/generate.py. DO NOT EDIT.
--  Regenerate with: make generate

with Godot.Runtime;
with System;
with Ada.Unchecked_Deallocation;
with System.Address_To_Access_Conversions;
with Godot.Registry;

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
      return EncodedObjectAsID'Class (Runtime.Construct_Object ("EncodedObjectAsID", EncodedObjectAsID'Tag,
        Counted => True));
   end Create;

   Set_Object_Id_Bind : Runtime.Method_Cache;

   procedure Set_Object_Id (Self : Godot.EncodedObjectAsID.EncodedObjectAsID; Id : Interfaces.Unsigned_64) is
      Id_Argument : aliased constant Interfaces.Integer_64 := Runtime.To_Integer_64 (Id);
   begin
      Runtime.Call (Set_Object_Id_Bind, "EncodedObjectAsID", "set_object_id", 1286410249, Godot.Handle (Self),
         [Id_Argument'Address], System.Null_Address);
   end Set_Object_Id;

   Get_Object_Id_Bind : Runtime.Method_Cache;

   function Get_Object_Id (Self : Godot.EncodedObjectAsID.EncodedObjectAsID) return Interfaces.Unsigned_64 is
      Result : aliased Interfaces.Integer_64 := 0;
   begin
      Runtime.Call (Get_Object_Id_Bind, "EncodedObjectAsID", "get_object_id", 3905245786, Godot.Handle (Self),
         Runtime.NO_ARGUMENTS, Result'Address);
      return Runtime.To_Unsigned_64 (Result);
   end Get_Object_Id;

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
         Class := Registry.New_Class (Name, "EncodedObjectAsID", New_Instance'Unrestricted_Access,
           Free_Instance'Unrestricted_Access, Runs_In_Editor);
         Registry.Register (Class);
      end Register;

      function Get (Item : Godot.Wrapper'Class) return access Extended is
        (Conversions.To_Pointer (Registry.Instance_Of (Godot.Handle (Item), Class)));

   end Extension;

   procedure Register is
   begin
      Runtime.Register_Class ("EncodedObjectAsID", Godot.EncodedObjectAsID.EncodedObjectAsID'Tag, Make'Access);
   end Register;

begin
   Register;
end Godot.EncodedObjectAsID;
