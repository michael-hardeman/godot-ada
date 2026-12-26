--  GENERATED from extension_api.json by tools/generate.py. DO NOT EDIT.
--  Regenerate with: make generate

with Godot.PhysicsDirectBodyState3D;
with Godot.RigidBody3D;
with System;

--  Calls from the engine to the Ada procedures overriding the virtual methods of RigidBody3D.
package Godot.Virtuals.RigidBody3D is

   pragma Warnings (Off, "unit*is not referenced");

   generic
      type Extended is new Godot.RigidBody3D.RigidBody3D with private;
      Callback :
        access procedure
          (Self  : in out Extended;
           State : Godot.PhysicsDirectBodyState3D.PhysicsDirectBodyState3D'Class);
   procedure Integrate_Forces (Instance, Arguments, Result : System.Address);

end Godot.Virtuals.RigidBody3D;
