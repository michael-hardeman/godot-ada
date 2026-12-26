--  GENERATED from extension_api.json by tools/generate.py. DO NOT EDIT.
--  Regenerate with: make generate

with Godot.GraphNode;
with System;

--  Calls from the engine to the Ada procedures overriding the virtual methods of GraphNode.
package Godot.Virtuals.GraphNode is

   pragma Warnings (Off, "unit*is not referenced");

   generic
      type Extended is new Godot.GraphNode.GraphNode with private;
      Callback :
        access procedure
          (Self        : in out Extended;
           Slot_Index  : Integer;
           Position    : Godot.Vector2i;
           Left        : Boolean;
           Color_Value : Godot.Color);
   procedure Draw_Port (Instance, Arguments, Result : System.Address);

end Godot.Virtuals.GraphNode;
