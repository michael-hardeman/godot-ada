--  GENERATED from extension_api.json by tools/generate.py. DO NOT EDIT.
--  Regenerate with: make generate

with Godot.Camera3D;
with Godot.CollisionObject3D;
with Godot.InputEvent;
with System;

--  Calls from the engine to the Ada procedures overriding the virtual methods of CollisionObject3D.
package Godot.Virtuals.CollisionObject3D is

   pragma Warnings (Off, "unit*is not referenced");

   generic
      type Extended is new Godot.CollisionObject3D.CollisionObject3D with private;
      Callback :
        access procedure
          (Self           : in out Extended;
           Camera         : Godot.Camera3D.Camera3D'Class;
           Event          : Godot.InputEvent.InputEvent'Class;
           Event_Position : Godot.Vector3;
           Normal         : Godot.Vector3;
           Shape_Idx      : Integer);
   procedure Input_Event (Instance, Arguments, Result : System.Address);

   generic
      type Extended is new Godot.CollisionObject3D.CollisionObject3D with private;
      Callback :
        access procedure
          (Self : in out Extended);
   procedure Mouse_Enter (Instance, Arguments, Result : System.Address);

   generic
      type Extended is new Godot.CollisionObject3D.CollisionObject3D with private;
      Callback :
        access procedure
          (Self : in out Extended);
   procedure Mouse_Exit (Instance, Arguments, Result : System.Address);

end Godot.Virtuals.CollisionObject3D;
