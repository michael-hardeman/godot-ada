--  GENERATED from extension_api.json by tools/generate.py. DO NOT EDIT.
--  Regenerate with: make generate

with System.Address_To_Access_Conversions;

package body Godot.Virtuals.CanvasItem is

   pragma Warnings (Off, "use clause for*");
   use type System.Address;
   pragma Warnings (On, "use clause for*");
   pragma Warnings (Off, "formal parameter*is not referenced");

   procedure Draw (Instance, Arguments, Result : System.Address) is
      package Conversions is new System.Address_To_Access_Conversions (Extended);
      Self : Extended renames Conversions.To_Pointer (Instance).all;
   begin
      if Callback = null then
         return;
      end if;
      Callback (Self);
   end Draw;

end Godot.Virtuals.CanvasItem;
