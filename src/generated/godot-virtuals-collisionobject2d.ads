--  GENERATED from extension_api.json by tools/generate.py. DO NOT EDIT.
--  Regenerate with: make generate

with Godot.CollisionObject2D;
with Godot.InputEvent;
with Godot.Viewport;
with System;

--  Calls from the engine to the Ada procedures overriding the virtual methods of CollisionObject2D.
package Godot.Virtuals.CollisionObject2D is

   pragma Warnings (Off, "unit*is not referenced");

   generic
      type Extended is new Godot.CollisionObject2D.CollisionObject2D with private;
      Callback :
        access procedure
          (Self           : in out Extended;
           Viewport_Value : Godot.Viewport.Viewport'Class;
           Event          : Godot.InputEvent.InputEvent'Class;
           Shape_Idx      : Integer);
   procedure Input_Event (Instance, Arguments, Result : System.Address);

   generic
      type Extended is new Godot.CollisionObject2D.CollisionObject2D with private;
      Callback :
        access procedure
          (Self : in out Extended);
   procedure Mouse_Enter (Instance, Arguments, Result : System.Address);

   generic
      type Extended is new Godot.CollisionObject2D.CollisionObject2D with private;
      Callback :
        access procedure
          (Self : in out Extended);
   procedure Mouse_Exit (Instance, Arguments, Result : System.Address);

   generic
      type Extended is new Godot.CollisionObject2D.CollisionObject2D with private;
      Callback :
        access procedure
          (Self      : in out Extended;
           Shape_Idx : Integer);
   procedure Mouse_Shape_Enter (Instance, Arguments, Result : System.Address);

   generic
      type Extended is new Godot.CollisionObject2D.CollisionObject2D with private;
      Callback :
        access procedure
          (Self      : in out Extended;
           Shape_Idx : Integer);
   procedure Mouse_Shape_Exit (Instance, Arguments, Result : System.Address);

end Godot.Virtuals.CollisionObject2D;
