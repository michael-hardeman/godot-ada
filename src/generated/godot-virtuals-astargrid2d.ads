--  GENERATED from extension_api.json by tools/generate.py. DO NOT EDIT.
--  Regenerate with: make generate

with Godot.AStarGrid2D;
with System;

--  Calls from the engine to the Ada procedures overriding the virtual methods of AStarGrid2D.
package Godot.Virtuals.AStarGrid2D is

   pragma Warnings (Off, "unit*is not referenced");

   generic
      type Extended is new Godot.AStarGrid2D.AStarGrid2D with private;
      Callback :
        access function
          (Self    : in out Extended;
           From_Id : Godot.Vector2i;
           End_Id  : Godot.Vector2i)
          return Float;
   procedure Estimate_Cost (Instance, Arguments, Result : System.Address);

   generic
      type Extended is new Godot.AStarGrid2D.AStarGrid2D with private;
      Callback :
        access function
          (Self    : in out Extended;
           From_Id : Godot.Vector2i;
           To_Id   : Godot.Vector2i)
          return Float;
   procedure Compute_Cost (Instance, Arguments, Result : System.Address);

end Godot.Virtuals.AStarGrid2D;
