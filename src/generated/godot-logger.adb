--  GENERATED from extension_api.json by tools/generate.py. DO NOT EDIT.
--  Regenerate with: make generate

with Godot.Runtime;
with Godot.Virtuals;
with Interfaces;
with System;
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
      return Logger'Class (Runtime.Construct_Object ("Logger", Logger'Tag));
   end Create;

   package body Extension is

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
         Shared.Start_Class;
         if Log_Error /= null then
            Shared.Add_Virtual ("_log_error", Log_Error_Thunk'Unrestricted_Access);
         end if;
         if Log_Message /= null then
            Shared.Add_Virtual ("_log_message", Log_Message_Thunk'Unrestricted_Access);
         end if;
         Shared.Finish_Class;
      end Register;

   end Extension;

   procedure Register is
   begin
      Runtime.Register_Class ("Logger", Godot.Logger.Logger'Tag, Make'Access, Counted => True);
   end Register;

begin
   Register;
end Godot.Logger;
