--  GENERATED from extension_api.json by tools/generate.py. DO NOT EDIT.
--  Regenerate with: make generate

with Godot.AStar2D;
with System;

--  Calls from the engine to the Ada procedures overriding the virtual methods of AStar2D.
package Godot.Virtuals.AStar2D is

   pragma Warnings (Off, "unit*is not referenced");

   generic
      type Extended is new Godot.AStar2D.AStar2D with private;
      Callback :
        access function
          (Self        : in out Extended;
           From_Id     : Long_Long_Integer;
           Neighbor_Id : Long_Long_Integer)
          return Boolean;
   procedure Filter_Neighbor (Instance, Arguments, Result : System.Address);

   generic
      type Extended is new Godot.AStar2D.AStar2D with private;
      Callback :
        access function
          (Self    : in out Extended;
           From_Id : Long_Long_Integer;
           End_Id  : Long_Long_Integer)
          return Float;
   procedure Estimate_Cost (Instance, Arguments, Result : System.Address);

   generic
      type Extended is new Godot.AStar2D.AStar2D with private;
      Callback :
        access function
          (Self    : in out Extended;
           From_Id : Long_Long_Integer;
           To_Id   : Long_Long_Integer)
          return Float;
   procedure Compute_Cost (Instance, Arguments, Result : System.Address);

end Godot.Virtuals.AStar2D;
