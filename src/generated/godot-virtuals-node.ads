--  GENERATED from extension_api.json by tools/generate.py. DO NOT EDIT.
--  Regenerate with: make generate

with Godot.InputEvent;
with Godot.Node;
with System;

--  Calls from the engine to the Ada procedures overriding the virtual methods of Node.
package Godot.Virtuals.Node is

   pragma Warnings (Off, "unit*is not referenced");

   generic
      type Extended is new Godot.Node.Node with private;
      Callback :
        access procedure
          (Self        : in out Extended;
           Delta_Value : Long_Float);
   procedure Process (Instance, Arguments, Result : System.Address);

   generic
      type Extended is new Godot.Node.Node with private;
      Callback :
        access procedure
          (Self        : in out Extended;
           Delta_Value : Long_Float);
   procedure Physics_Process (Instance, Arguments, Result : System.Address);

   generic
      type Extended is new Godot.Node.Node with private;
      Callback :
        access procedure
          (Self : in out Extended);
   procedure Enter_Tree (Instance, Arguments, Result : System.Address);

   generic
      type Extended is new Godot.Node.Node with private;
      Callback :
        access procedure
          (Self : in out Extended);
   procedure Exit_Tree (Instance, Arguments, Result : System.Address);

   generic
      type Extended is new Godot.Node.Node with private;
      Callback :
        access procedure
          (Self : in out Extended);
   procedure Ready (Instance, Arguments, Result : System.Address);

   generic
      type Extended is new Godot.Node.Node with private;
      Callback :
        access function
          (Self : in out Extended)
          return Godot.PackedStringArray;
   procedure Get_Configuration_Warnings (Instance, Arguments, Result : System.Address);

   generic
      type Extended is new Godot.Node.Node with private;
      Callback :
        access function
          (Self : in out Extended)
          return Godot.PackedStringArray;
   procedure Get_Accessibility_Configuration_Warnings (Instance, Arguments, Result : System.Address);

   generic
      type Extended is new Godot.Node.Node with private;
      Callback :
        access procedure
          (Self  : in out Extended;
           Event : Godot.InputEvent.InputEvent'Class);
   procedure Input (Instance, Arguments, Result : System.Address);

   generic
      type Extended is new Godot.Node.Node with private;
      Callback :
        access procedure
          (Self  : in out Extended;
           Event : Godot.InputEvent.InputEvent'Class);
   procedure Shortcut_Input (Instance, Arguments, Result : System.Address);

   generic
      type Extended is new Godot.Node.Node with private;
      Callback :
        access procedure
          (Self  : in out Extended;
           Event : Godot.InputEvent.InputEvent'Class);
   procedure Unhandled_Input (Instance, Arguments, Result : System.Address);

   generic
      type Extended is new Godot.Node.Node with private;
      Callback :
        access procedure
          (Self  : in out Extended;
           Event : Godot.InputEvent.InputEvent'Class);
   procedure Unhandled_Key_Input (Instance, Arguments, Result : System.Address);

   generic
      type Extended is new Godot.Node.Node with private;
      Callback :
        access function
          (Self : in out Extended)
          return Godot.RID;
   procedure Get_Focused_Accessibility_Element (Instance, Arguments, Result : System.Address);

end Godot.Virtuals.Node;
