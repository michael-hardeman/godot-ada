--  GENERATED from extension_api.json by tools/generate.py. DO NOT EDIT.
--  Regenerate with: make generate

with Godot.PhysicsServer3DRenderingServerHandler;
with System;

--  Calls from the engine to the Ada procedures overriding the virtual methods of PhysicsServer3DRenderingServerHandler.
package Godot.Virtuals.PhysicsServer3DRenderingServerHandler is

   pragma Warnings (Off, "unit*is not referenced");

   generic
      type Extended is new Godot.PhysicsServer3DRenderingServerHandler.PhysicsServer3DRenderingServerHandler
        with private;
      Callback :
        access procedure
          (Self      : in out Extended;
           Vertex_Id : Integer;
           Vertex    : Godot.Vector3);
   procedure Set_Vertex (Instance, Arguments, Result : System.Address);

   generic
      type Extended is new Godot.PhysicsServer3DRenderingServerHandler.PhysicsServer3DRenderingServerHandler
        with private;
      Callback :
        access procedure
          (Self      : in out Extended;
           Vertex_Id : Integer;
           Normal    : Godot.Vector3);
   procedure Set_Normal (Instance, Arguments, Result : System.Address);

   generic
      type Extended is new Godot.PhysicsServer3DRenderingServerHandler.PhysicsServer3DRenderingServerHandler
        with private;
      Callback :
        access procedure
          (Self       : in out Extended;
           Aabb_Value : Godot.AABB);
   procedure Set_Aabb (Instance, Arguments, Result : System.Address);

end Godot.Virtuals.PhysicsServer3DRenderingServerHandler;
