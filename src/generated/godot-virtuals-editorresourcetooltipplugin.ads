--  GENERATED from extension_api.json by tools/generate.py. DO NOT EDIT.
--  Regenerate with: make generate

with Godot.Control;
with Godot.EditorResourceTooltipPlugin;
with System;

--  Calls from the engine to the Ada procedures overriding the virtual methods of EditorResourceTooltipPlugin.
package Godot.Virtuals.EditorResourceTooltipPlugin is

   pragma Warnings (Off, "unit*is not referenced");

   generic
      type Extended is new Godot.EditorResourceTooltipPlugin.EditorResourceTooltipPlugin with private;
      Callback :
        access function
          (Self       : in out Extended;
           Type_Value : Godot.GString)
          return Boolean;
   procedure Handles (Instance, Arguments, Result : System.Address);

   generic
      type Extended is new Godot.EditorResourceTooltipPlugin.EditorResourceTooltipPlugin with private;
      Callback :
        access function
          (Self     : in out Extended;
           Path     : Godot.GString;
           Metadata : Godot.Dictionary;
           Base     : Godot.Control.Control'Class)
          return Godot.Control.Control'Class;
   procedure Make_Tooltip_For_Path (Instance, Arguments, Result : System.Address);

end Godot.Virtuals.EditorResourceTooltipPlugin;
