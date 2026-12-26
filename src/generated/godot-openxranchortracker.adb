--  GENERATED from extension_api.json by tools/generate.py. DO NOT EDIT.
--  Regenerate with: make generate

with Godot.Runtime;
with Interfaces;
with System;
with Ada.Unchecked_Deallocation;
with System.Address_To_Access_Conversions;
with Godot.Registry;

package body Godot.OpenXRAnchorTracker is

   pragma Warnings (Off, "use clause for type*");
   use type Interfaces.Integer_64;
   use type Interfaces.Unsigned_8;
   pragma Warnings (On, "use clause for type*");

   function Make (Handle : System.Address; Counted : Boolean) return Godot.Wrapper'Class is
   begin
      return Result : Godot.OpenXRAnchorTracker.OpenXRAnchorTracker do
         Godot.Wrapper (Result).Handle := Handle;
         Godot.Wrapper (Result).Counted := Counted;
      end return;
   end Make;

   function Create return OpenXRAnchorTracker'Class is
   begin
      return OpenXRAnchorTracker'Class (Runtime.Construct_Object ("OpenXRAnchorTracker", OpenXRAnchorTracker'Tag,
        Counted => True));
   end Create;

   Has_Uuid_Bind : Runtime.Method_Cache;

   function Has_Uuid (Self : Godot.OpenXRAnchorTracker.OpenXRAnchorTracker) return Boolean is
      Result : aliased Interfaces.Unsigned_8 := 0;
   begin
      Runtime.Call (Has_Uuid_Bind, "OpenXRAnchorTracker", "has_uuid", 36873697, Godot.Handle (Self),
         Runtime.NO_ARGUMENTS, Result'Address);
      return Result /= 0;
   end Has_Uuid;

   Set_Uuid_Bind : Runtime.Method_Cache;

   procedure Set_Uuid (Self : Godot.OpenXRAnchorTracker.OpenXRAnchorTracker; Uuid : Godot.GString) is
   begin
      Runtime.Call (Set_Uuid_Bind, "OpenXRAnchorTracker", "set_uuid", 83702148, Godot.Handle (Self),
         [Uuid.Value.Native'Address], System.Null_Address);
   end Set_Uuid;

   Get_Uuid_Bind : Runtime.Method_Cache;

   function Get_Uuid (Self : Godot.OpenXRAnchorTracker.OpenXRAnchorTracker) return Godot.GString is
      Result : aliased Godot.GString;
   begin
      Runtime.Call (Get_Uuid_Bind, "OpenXRAnchorTracker", "get_uuid", 201670096, Godot.Handle (Self),
         Runtime.NO_ARGUMENTS, Result.Value.Native'Address);
      return Result;
   end Get_Uuid;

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
         Class := Registry.New_Class (Name, "OpenXRAnchorTracker", New_Instance'Unrestricted_Access,
           Free_Instance'Unrestricted_Access, Runs_In_Editor);
         Registry.Register (Class);
      end Register;

      function Get (Item : Godot.Wrapper'Class) return access Extended is
        (Conversions.To_Pointer (Registry.Instance_Of (Godot.Handle (Item), Class)));

   end Extension;

   procedure Register is
   begin
      Runtime.Register_Class ("OpenXRAnchorTracker", Godot.OpenXRAnchorTracker.OpenXRAnchorTracker'Tag, Make'Access);
   end Register;

begin
   Register;
end Godot.OpenXRAnchorTracker;
