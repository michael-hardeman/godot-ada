--  GENERATED from extension_api.json by tools/generate.py. DO NOT EDIT.
--  Regenerate with: make generate

with Godot.EditorContextMenuPlugin;
with System;

--  Calls from the engine to the Ada procedures overriding the virtual methods of EditorContextMenuPlugin.
package Godot.Virtuals.EditorContextMenuPlugin is

   pragma Warnings (Off, "unit*is not referenced");

   generic
      type Extended is new Godot.EditorContextMenuPlugin.EditorContextMenuPlugin with private;
      Callback :
        access procedure
          (Self : in out Extended;
           Data : Godot.Dictionary);
   procedure Get_Menu_Options (Instance, Arguments, Result : System.Address);

   generic
      type Extended is new Godot.EditorContextMenuPlugin.EditorContextMenuPlugin with private;
      Callback :
        access procedure
          (Self  : in out Extended;
           Paths : Godot.PackedStringArray);
   procedure Popup_Menu (Instance, Arguments, Result : System.Address);

end Godot.Virtuals.EditorContextMenuPlugin;
