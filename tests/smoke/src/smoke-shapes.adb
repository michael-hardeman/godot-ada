with Godot;

package body Smoke.Shapes is

   use Godot;

   --  sides () -> int, which scripts extending the class inherit.
   function Sides (Self : in out Shape) return Long_Long_Integer is
      pragma Unreferenced (Self);
   begin
      return 4;
   end Sides;

   package Sides_Method is new Shape_Class.Function_0 (Long_Long_Integer, Sides, "sides") with Unreferenced;

   procedure Register is
   begin
      Shape_Class.Register;
      Base_Class.Register;
   end Register;

end Smoke.Shapes;
