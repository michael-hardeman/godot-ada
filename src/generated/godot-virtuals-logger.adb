--  GENERATED from extension_api.json by tools/generate.py. DO NOT EDIT.
--  Regenerate with: make generate

with Interfaces;
with Godot.Registry;
with System.Address_To_Access_Conversions;

package body Godot.Virtuals.Logger is

   pragma Warnings (Off, "use clause for*");
   use type Interfaces.Integer_64;
   use type Interfaces.Unsigned_8;
   use type System.Address;
   pragma Warnings (On, "use clause for*");
   pragma Warnings (Off, "formal parameter*is not referenced");

   procedure Log_Error (Instance, Arguments, Result : System.Address) is
      package Conversions is new System.Address_To_Access_Conversions (Extended);
      Self : Extended renames Conversions.To_Pointer (Instance).all;
      Line_Value : Interfaces.Integer_64 with Import, Address => Registry.Argument (Arguments, 3);
      Editor_Notify_Value : Interfaces.Unsigned_8 with Import, Address => Registry.Argument (Arguments, 6);
      Error_Type_Value : Interfaces.Integer_64 with Import, Address => Registry.Argument (Arguments, 7);
   begin
      if Callback = null then
         return;
      end if;
      Callback (Self, Godot.GString_At (Registry.Argument (Arguments, 1)),
        Godot.GString_At (Registry.Argument (Arguments, 2)), Integer (Line_Value),
        Godot.GString_At (Registry.Argument (Arguments, 4)), Godot.GString_At (Registry.Argument (Arguments, 5)),
        Editor_Notify_Value /= 0, Integer (Error_Type_Value), Godot.GArray_At (Registry.Argument (Arguments, 8)));
   end Log_Error;

   procedure Log_Message (Instance, Arguments, Result : System.Address) is
      package Conversions is new System.Address_To_Access_Conversions (Extended);
      Self : Extended renames Conversions.To_Pointer (Instance).all;
      Error_Value : Interfaces.Unsigned_8 with Import, Address => Registry.Argument (Arguments, 2);
   begin
      if Callback = null then
         return;
      end if;
      Callback (Self, Godot.GString_At (Registry.Argument (Arguments, 1)), Error_Value /= 0);
   end Log_Message;

end Godot.Virtuals.Logger;
