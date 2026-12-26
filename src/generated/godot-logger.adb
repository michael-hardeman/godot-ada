--  GENERATED from extension_api.json by tools/generate.py. DO NOT EDIT.
--  Regenerate with: make generate

with Godot.Runtime;
with Godot.Virtuals;
with Interfaces;
with System;
with Ada.Unchecked_Deallocation;
with System.Address_To_Access_Conversions;
with Godot.Registry;
with Godot.Virtuals.Logger;

package body Godot.Logger is

   pragma Warnings (Off, "use clause for type*");
   use type Interfaces.Integer_64;
   use type Interfaces.Unsigned_8;
   pragma Warnings (On, "use clause for type*");

   function Make (Handle : System.Address; Counted : Boolean) return Godot.Wrapper'Class is
   begin
      return Result : Godot.Logger.Logger do
         Godot.Wrapper (Result).Handle := Handle;
         Godot.Wrapper (Result).Counted := Counted;
      end return;
   end Make;

   function Create return Logger'Class is
   begin
      return Logger'Class (Runtime.Construct_Object ("Logger", Logger'Tag, Counted => True));
   end Create;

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

      pragma Warnings (Off, "*is not modified, could be declared constant");
      Log_Error_Callback :
        access procedure
          (Self              : in out Extended;
           Function_Value    : Godot.GString;
           File              : Godot.GString;
           Line              : Integer;
           Code              : Godot.GString;
           Rationale         : Godot.GString;
           Editor_Notify     : Boolean;
           Error_Type        : Integer;
           Script_Backtraces : Godot.GArray) := Log_Error;
      procedure Log_Error_Thunk
        is new Godot.Virtuals.Logger.Log_Error
          (Extended, Log_Error_Callback);
      Log_Message_Callback :
        access procedure
          (Self    : in out Extended;
           Message : Godot.GString;
           Error   : Boolean) := Log_Message;
      procedure Log_Message_Thunk
        is new Godot.Virtuals.Logger.Log_Message
          (Extended, Log_Message_Callback);
      pragma Warnings (On, "*is not modified, could be declared constant");

      procedure Register is
      begin
         Class := Registry.New_Class (Name, "Logger", New_Instance'Unrestricted_Access,
           Free_Instance'Unrestricted_Access, Runs_In_Editor);
         if Log_Error /= null then
            Registry.Add_Virtual (Class, "_log_error", Log_Error_Thunk'Unrestricted_Access);
         end if;
         if Log_Message /= null then
            Registry.Add_Virtual (Class, "_log_message", Log_Message_Thunk'Unrestricted_Access);
         end if;
         Registry.Register (Class);
      end Register;

      function Get (Item : Godot.Wrapper'Class) return access Extended is
        (Conversions.To_Pointer (Registry.Instance_Of (Godot.Handle (Item), Class)));

   end Extension;

   procedure Register is
   begin
      Runtime.Register_Class ("Logger", Godot.Logger.Logger'Tag, Make'Access);
   end Register;

begin
   Register;
end Godot.Logger;
