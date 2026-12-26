--  GENERATED from extension_api.json by tools/generate.py. DO NOT EDIT.
--  Regenerate with: make generate

with Godot.Control;
with Godot.InputEvent;
with Godot.Node;
with Godot.Object;
with System;

--  Calls from the engine to the Ada procedures overriding the virtual methods of Control.
package Godot.Virtuals.Control is

   pragma Warnings (Off, "unit*is not referenced");

   generic
      type Extended is new Godot.Control.Control with private;
      Callback :
        access function
          (Self  : in out Extended;
           Point : Godot.Vector2)
          return Boolean;
   procedure Has_Point (Instance, Arguments, Result : System.Address);

   generic
      type Extended is new Godot.Control.Control with private;
      Callback :
        access function
          (Self : in out Extended;
           Args : Godot.GArray;
           Text : Godot.GString)
          return Godot.GArray;
   procedure Structured_Text_Parser (Instance, Arguments, Result : System.Address);

   generic
      type Extended is new Godot.Control.Control with private;
      Callback :
        access function
          (Self : in out Extended)
          return Godot.Vector2;
   procedure Get_Maximum_Size (Instance, Arguments, Result : System.Address);

   generic
      type Extended is new Godot.Control.Control with private;
      Callback :
        access function
          (Self : in out Extended)
          return Godot.Vector2;
   procedure Get_Minimum_Size (Instance, Arguments, Result : System.Address);

   generic
      type Extended is new Godot.Control.Control with private;
      Callback :
        access function
          (Self        : in out Extended;
           At_Position : Godot.Vector2)
          return Godot.GString;
   procedure Get_Tooltip (Instance, Arguments, Result : System.Address);

   generic
      type Extended is new Godot.Control.Control with private;
      Callback :
        access function
          (Self        : in out Extended;
           At_Position : Godot.Vector2)
          return Godot.Node.AutoTranslateMode;
   procedure Get_Tooltip_Auto_Translate_Mode_At (Instance, Arguments, Result : System.Address);

   generic
      type Extended is new Godot.Control.Control with private;
      Callback :
        access function
          (Self        : in out Extended;
           At_Position : Godot.Vector2)
          return Godot.Variant;
   procedure Get_Drag_Data (Instance, Arguments, Result : System.Address);

   generic
      type Extended is new Godot.Control.Control with private;
      Callback :
        access function
          (Self        : in out Extended;
           At_Position : Godot.Vector2;
           Data        : Godot.Variant)
          return Boolean;
   procedure Can_Drop_Data (Instance, Arguments, Result : System.Address);

   generic
      type Extended is new Godot.Control.Control with private;
      Callback :
        access procedure
          (Self        : in out Extended;
           At_Position : Godot.Vector2;
           Data        : Godot.Variant);
   procedure Drop_Data (Instance, Arguments, Result : System.Address);

   generic
      type Extended is new Godot.Control.Control with private;
      Callback :
        access function
          (Self     : in out Extended;
           For_Text : Godot.GString)
          return Godot.Object.Object'Class;
   procedure Make_Custom_Tooltip (Instance, Arguments, Result : System.Address);

   generic
      type Extended is new Godot.Control.Control with private;
      Callback :
        access function
          (Self        : in out Extended;
           At_Position : Godot.Vector2)
          return Integer;
   procedure Get_Cursor_Shape (Instance, Arguments, Result : System.Address);

   generic
      type Extended is new Godot.Control.Control with private;
      Callback :
        access function
          (Self : in out Extended)
          return Godot.GString;
   procedure Accessibility_Get_Contextual_Info (Instance, Arguments, Result : System.Address);

   generic
      type Extended is new Godot.Control.Control with private;
      Callback :
        access function
          (Self       : in out Extended;
           Node_Value : Godot.Node.Node'Class)
          return Godot.GString;
   procedure Get_Accessibility_Container_Name (Instance, Arguments, Result : System.Address);

   generic
      type Extended is new Godot.Control.Control with private;
      Callback :
        access procedure
          (Self  : in out Extended;
           Event : Godot.InputEvent.InputEvent'Class);
   procedure Gui_Input (Instance, Arguments, Result : System.Address);

end Godot.Virtuals.Control;
