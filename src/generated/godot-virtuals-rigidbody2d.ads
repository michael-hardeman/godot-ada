--  GENERATED from extension_api.json by tools/generate.py. DO NOT EDIT.
--  Regenerate with: make generate

with Godot.PhysicsDirectBodyState2D;
with Godot.RigidBody2D;
with System;

--  Calls from the engine to the Ada procedures overriding the virtual methods of RigidBody2D.
package Godot.Virtuals.RigidBody2D is

   pragma Warnings (Off, "unit*is not referenced");

   generic
      type Extended is new Godot.RigidBody2D.RigidBody2D with private;
      Callback :
        access procedure
          (Self  : in out Extended;
           State : Godot.PhysicsDirectBodyState2D.PhysicsDirectBodyState2D'Class);
   procedure Integrate_Forces (Instance, Arguments, Result : System.Address);

end Godot.Virtuals.RigidBody2D;
