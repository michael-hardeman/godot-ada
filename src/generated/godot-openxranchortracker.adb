--  GENERATED from extension_api.json by tools/generate.py. DO NOT EDIT.
--  Regenerate with: make generate

with Godot.Runtime;
with Interfaces;
with System;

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
      return OpenXRAnchorTracker'Class (Runtime.Construct_Object ("OpenXRAnchorTracker", OpenXRAnchorTracker'Tag));
   end Create;

   Has_Uuid_Bind : Runtime.Method_Cache;

   function Has_Uuid (Self : Godot.OpenXRAnchorTracker.OpenXRAnchorTracker) return Boolean is
      Result : aliased Interfaces.Unsigned_8 := 0;
   begin
      Runtime.Call (Has_Uuid_Bind, "OpenXRAnchorTracker", "has_uuid", 36873697,
         Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, Result'Address);
      return Result /= 0;
   end Has_Uuid;

   Set_Uuid_Bind : Runtime.Method_Cache;

   procedure Set_Uuid (Self : Godot.OpenXRAnchorTracker.OpenXRAnchorTracker; Uuid : Godot.GString) is
   begin
      Runtime.Call (Set_Uuid_Bind, "OpenXRAnchorTracker", "set_uuid", 83702148,
         Runtime.Not_Null (Godot.Handle (Self)), [Uuid.Value.Native'Address], System.Null_Address);
   end Set_Uuid;

   Get_Uuid_Bind : Runtime.Method_Cache;

   function Get_Uuid (Self : Godot.OpenXRAnchorTracker.OpenXRAnchorTracker) return Godot.GString is
      Result : aliased Godot.GString;
   begin
      Runtime.Call (Get_Uuid_Bind, "OpenXRAnchorTracker", "get_uuid", 201670096,
         Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, Result.Value.Native'Address);
      return Result;
   end Get_Uuid;

   package body Extension is


      procedure Register is
      begin
         Shared.Start_Class;
         Shared.Finish_Class;
      end Register;

   end Extension;

   procedure Register is
   begin
      Runtime.Register_Class ("OpenXRAnchorTracker", Godot.OpenXRAnchorTracker.OpenXRAnchorTracker'Tag, Make'Access,
        Counted => True);
   end Register;

begin
   Register;
end Godot.OpenXRAnchorTracker;
