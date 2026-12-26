--  GENERATED from extension_api.json by tools/generate.py. DO NOT EDIT.
--  Regenerate with: make generate

with Interfaces;
with Godot.Registry;
with System.Address_To_Access_Conversions;

package body Godot.Virtuals.GraphNode is

   pragma Warnings (Off, "use clause for*");
   use type Interfaces.Integer_64;
   use type Interfaces.Unsigned_8;
   use type System.Address;
   pragma Warnings (On, "use clause for*");
   pragma Warnings (Off, "formal parameter*is not referenced");

   procedure Draw_Port (Instance, Arguments, Result : System.Address) is
      package Conversions is new System.Address_To_Access_Conversions (Extended);
      Self : Extended renames Conversions.To_Pointer (Instance).all;
      Slot_Index_Value : Interfaces.Integer_64 with Import, Address => Registry.Argument (Arguments, 1);
      Position_Value : Godot.Vector2i with Import, Address => Registry.Argument (Arguments, 2);
      Left_Value : Interfaces.Unsigned_8 with Import, Address => Registry.Argument (Arguments, 3);
      Color_Value_Value : Godot.Color with Import, Address => Registry.Argument (Arguments, 4);
   begin
      if Callback = null then
         return;
      end if;
      Callback (Self, Integer (Slot_Index_Value), Position_Value, Left_Value /= 0, Color_Value_Value);
   end Draw_Port;

end Godot.Virtuals.GraphNode;
