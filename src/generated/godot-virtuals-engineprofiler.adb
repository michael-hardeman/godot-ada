--  GENERATED from extension_api.json by tools/generate.py. DO NOT EDIT.
--  Regenerate with: make generate

with Interfaces;
with Godot.Registry;
with System.Address_To_Access_Conversions;

package body Godot.Virtuals.EngineProfiler is

   pragma Warnings (Off, "use clause for*");
   use type Interfaces.Integer_64;
   use type Interfaces.Unsigned_8;
   use type System.Address;
   pragma Warnings (On, "use clause for*");
   pragma Warnings (Off, "formal parameter*is not referenced");

   procedure Toggle (Instance, Arguments, Result : System.Address) is
      package Conversions is new System.Address_To_Access_Conversions (Extended);
      Self : Extended renames Conversions.To_Pointer (Instance).all;
      Enable_Value : Interfaces.Unsigned_8 with Import, Address => Registry.Argument (Arguments, 1);
   begin
      if Callback = null then
         return;
      end if;
      Callback (Self, Enable_Value /= 0, Godot.GArray_At (Registry.Argument (Arguments, 2)));
   end Toggle;

   procedure Add_Frame (Instance, Arguments, Result : System.Address) is
      package Conversions is new System.Address_To_Access_Conversions (Extended);
      Self : Extended renames Conversions.To_Pointer (Instance).all;
   begin
      if Callback = null then
         return;
      end if;
      Callback (Self, Godot.GArray_At (Registry.Argument (Arguments, 1)));
   end Add_Frame;

   procedure Tick (Instance, Arguments, Result : System.Address) is
      package Conversions is new System.Address_To_Access_Conversions (Extended);
      Self : Extended renames Conversions.To_Pointer (Instance).all;
      Frame_Time_Value : Long_Float with Import, Address => Registry.Argument (Arguments, 1);
      Process_Time_Value : Long_Float with Import, Address => Registry.Argument (Arguments, 2);
      Physics_Time_Value : Long_Float with Import, Address => Registry.Argument (Arguments, 3);
      Physics_Frame_Time_Value : Long_Float with Import, Address => Registry.Argument (Arguments, 4);
   begin
      if Callback = null then
         return;
      end if;
      Callback (Self, Frame_Time_Value, Process_Time_Value, Physics_Time_Value, Physics_Frame_Time_Value);
   end Tick;

end Godot.Virtuals.EngineProfiler;
