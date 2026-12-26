--  GENERATED from extension_api.json by tools/generate.py. DO NOT EDIT.
--  Regenerate with: make generate

with Interfaces;
with Godot.Registry;
with Godot.Runtime;
with System.Address_To_Access_Conversions;

package body Godot.Virtuals.EditorResourceTooltipPlugin is

   pragma Warnings (Off, "use clause for*");
   use type Interfaces.Integer_64;
   use type Interfaces.Unsigned_8;
   use type System.Address;
   pragma Warnings (On, "use clause for*");
   pragma Warnings (Off, "formal parameter*is not referenced");

   procedure Handles (Instance, Arguments, Result : System.Address) is
      package Conversions is new System.Address_To_Access_Conversions (Extended);
      Self : Extended renames Conversions.To_Pointer (Instance).all;
   begin
      if Callback = null then
         return;
      end if;
      declare
         Stored : Interfaces.Unsigned_8 with Import, Address => Result;
         Value  : constant Boolean := Callback (Self, Godot.GString_At (Registry.Argument (Arguments, 1)));
      begin
         Stored := Boolean'Pos (Value);
      end;
   end Handles;

   procedure Make_Tooltip_For_Path (Instance, Arguments, Result : System.Address) is
      package Conversions is new System.Address_To_Access_Conversions (Extended);
      Self : Extended renames Conversions.To_Pointer (Instance).all;
      Base_Value : System.Address with Import, Address => Registry.Argument (Arguments, 3);
   begin
      if Callback = null then
         return;
      end if;
      declare
         Stored : System.Address with Import, Address => Result;
         Value  : constant Godot.Control.Control'Class := Callback (Self,
           Godot.GString_At (Registry.Argument (Arguments, 1)), Godot.Dictionary_At (Registry.Argument (Arguments, 2)),
           Godot.Control.Control'Class (Runtime.Wrap (Base_Value, Godot.Control.Control'Tag, Counted => False,
           Owned => False)));
      begin
         Stored := Godot.Handle (Value);
      end;
   end Make_Tooltip_For_Path;

end Godot.Virtuals.EditorResourceTooltipPlugin;
