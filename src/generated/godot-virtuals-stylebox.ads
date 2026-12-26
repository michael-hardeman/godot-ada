--  GENERATED from extension_api.json by tools/generate.py. DO NOT EDIT.
--  Regenerate with: make generate

with Godot.StyleBox;
with System;

--  Calls from the engine to the Ada procedures overriding the virtual methods of StyleBox.
package Godot.Virtuals.StyleBox is

   pragma Warnings (Off, "unit*is not referenced");

   generic
      type Extended is new Godot.StyleBox.StyleBox with private;
      Callback :
        access procedure
          (Self           : in out Extended;
           To_Canvas_Item : Godot.RID;
           Rect           : Godot.Rect2);
   procedure Draw (Instance, Arguments, Result : System.Address);

   generic
      type Extended is new Godot.StyleBox.StyleBox with private;
      Callback :
        access function
          (Self : in out Extended;
           Rect : Godot.Rect2)
          return Godot.Rect2;
   procedure Get_Draw_Rect (Instance, Arguments, Result : System.Address);

   generic
      type Extended is new Godot.StyleBox.StyleBox with private;
      Callback :
        access function
          (Self : in out Extended)
          return Godot.Vector2;
   procedure Get_Minimum_Size (Instance, Arguments, Result : System.Address);

   generic
      type Extended is new Godot.StyleBox.StyleBox with private;
      Callback :
        access function
          (Self  : in out Extended;
           Point : Godot.Vector2;
           Rect  : Godot.Rect2)
          return Boolean;
   procedure Test_Mask (Instance, Arguments, Result : System.Address);

end Godot.Virtuals.StyleBox;
