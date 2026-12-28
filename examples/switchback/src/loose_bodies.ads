with Track_World;

--  The things on the course a car can knock about: cones, cardboard boxes and tyres, as small rigid bodies. They
--  stand still, at no cost, until something hits them; then they fly, tumble and roll over the ground (or off the
--  bridge), knock each other over, and come to rest where they end up. A car hardly feels a cone, and a wall of
--  boxes a little.
package Loose_Bodies is

   subtype Vec3 is Track_World.Vec3;

   type Loose_Body is record
      Kind     : Track_World.Loose_Kind := Track_World.Cone;
      Position : Vec3;  --  Its centre of mass.
      Velocity : Vec3;
      Spin     : Vec3;  --  Radians a second about each of the world's axes.
      Right    : Vec3 := (1.0, 0.0, 0.0);  --  The model's +X, +Y and +Z.
      Up       : Vec3 := (0.0, 1.0, 0.0);
      Forward  : Vec3 := (0.0, 0.0, 1.0);
      Awake    : Boolean := False;
      Moved    : Boolean := True;  --  Since the scene last looked.
      Calm     : Float := 0.0;     --  How long it has hardly moved, seconds.
   end record;

   type Body_Array is array (Natural range <>) of Loose_Body;

   --  At rest where the world stands it.
   function Placed (Item : Track_World.Loose) return Loose_Body;

   --  One step of every body awake.
   procedure Step (World : Track_World.World; Bodies : in out Body_Array; Dt : Float);

   --  Knock the bodies a car touches out of its way. The car's Position is on the ground under it, and its three axes
   --  are unit vectors; each hit takes a little of its Velocity.
   procedure Hit
     (Bodies             : in out Body_Array;
      Position           : Vec3;
      Right, Up, Forward : Vec3;
      Velocity           : in out Vec3);

end Loose_Bodies;
