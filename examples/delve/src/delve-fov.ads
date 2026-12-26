with Delve.Geometry; use Delve.Geometry;

--  Field of view by symmetric shadowcasting (Albert Ford, albertford.com/shadowcasting): if you can see a floor cell,
--  whoever stands there can see you.
package Delve.FOV is

   --  Call See for every cell visible from Origin within Radius, Origin included; See may get a cell more than once.
   procedure Compute
     (Origin : Point;
      Radius : Natural;
      Opaque : not null access function (P : Point) return Boolean;
      See    : not null access procedure (P : Point));

end Delve.FOV;
