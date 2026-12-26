--  GENERATED from extension_api.json by tools/generate.py. DO NOT EDIT.
--  Regenerate with: make generate

with Godot.Registry;
with System.Address_To_Access_Conversions;

package body Godot.Virtuals.EditorContextMenuPlugin is

   pragma Warnings (Off, "use clause for*");
   use type System.Address;
   pragma Warnings (On, "use clause for*");
   pragma Warnings (Off, "formal parameter*is not referenced");

   procedure Get_Menu_Options (Instance, Arguments, Result : System.Address) is
      package Conversions is new System.Address_To_Access_Conversions (Extended);
      Self : Extended renames Conversions.To_Pointer (Instance).all;
   begin
      if Callback = null then
         return;
      end if;
      Callback (Self, Godot.Dictionary_At (Registry.Argument (Arguments, 1)));
   end Get_Menu_Options;

   procedure Popup_Menu (Instance, Arguments, Result : System.Address) is
      package Conversions is new System.Address_To_Access_Conversions (Extended);
      Self : Extended renames Conversions.To_Pointer (Instance).all;
   begin
      if Callback = null then
         return;
      end if;
      Callback (Self, Godot.PackedStringArray_At (Registry.Argument (Arguments, 1)));
   end Popup_Menu;

end Godot.Virtuals.EditorContextMenuPlugin;
