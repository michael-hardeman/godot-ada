with Ada.Numerics.Elementary_Functions;

package body Loose_Bodies is

   use Ada.Numerics.Elementary_Functions;
   use Track_World;

   GRAVITY     : constant := 16.0;  --  As the cars'.
   FRICTION    : constant := 0.6;
   AIR_DRAG    : constant := 0.15;
   SPIN_DRAG   : constant := 0.8;
   MAX_SPIN    : constant := 25.0;
   PASSES      : constant := 3;     --  Over a body's contact points, each step.
   CALM_SPEED  : constant := 0.5;   --  Slower than this, and turning slower than CALM_SPIN, for CALM_TIME, it sleeps.
   CALM_SPIN   : constant := 0.8;
   CALM_TIME   : constant := 0.4;
   CAR_HALF_X  : constant := 1.25;  --  The box a car hits things with.
   CAR_HALF_Z  : constant := 2.3;
   CAR_TOP     : constant := 1.9;
   BUMPER      : constant := 0.35;  --  The height it hits them at.

   type Point_List is array (Positive range <>) of Vec3;

   --  The points it touches the ground with, from its centre of mass.
   CONE_POINTS : constant Point_List :=
     [(-0.45, -0.4, -0.45), (0.45, -0.4, -0.45), (-0.45, -0.4, 0.45), (0.45, -0.4, 0.45), (0.0, 0.79, 0.0)];
   BOX_POINTS  : constant Point_List :=
     [for K in 1 .. 8 =>
        ((if K mod 2 = 0 then 0.64 else -0.64), (if (K - 1) / 2 mod 2 = 0 then -0.64 else 0.64),
         (if K <= 4 then -0.64 else 0.64))];
   TYRE_POINTS : constant Point_List :=
     [for K in 1 .. 16 =>
        ((if K <= 8 then -0.35 else 0.35), 0.6 * Sin (Float (K mod 8) * Ada.Numerics.Pi / 4.0),
         0.6 * Cos (Float (K mod 8) * Ada.Numerics.Pi / 4.0))];

   type Traits is record
      Radius : Float;  --  As a ball, to cars;
      Pair   : Float;  --  and to each other, small enough that a stack at rest barely touches.
      Gyre   : Float;  --  The square of its radius of gyration.
      Bounce : Float;
      Weight : Float;  --  Against a car's.
   end record;

   TRAITS_OF : constant array (Loose_Kind) of Traits :=
     [Cone => (Radius => 0.45, Pair => 0.45, Gyre => 0.15, Bounce => 0.35, Weight => 0.004),
      Box  => (Radius => 0.60, Pair => 0.65, Gyre => 0.28, Bounce => 0.20, Weight => 0.012),
      Tyre => (Radius => 0.55, Pair => 0.36, Gyre => 0.20, Bounce => 0.60, Weight => 0.015)];

   function "+" (A, B : Vec3) return Vec3 is ((A.X + B.X, A.Y + B.Y, A.Z + B.Z));
   function "-" (A, B : Vec3) return Vec3 is ((A.X - B.X, A.Y - B.Y, A.Z - B.Z));
   function "*" (S : Float; A : Vec3) return Vec3 is ((S * A.X, S * A.Y, S * A.Z));
   function Dot (A, B : Vec3) return Float is (A.X * B.X + A.Y * B.Y + A.Z * B.Z);
   function Cross (A, B : Vec3) return Vec3 is
     ((A.Y * B.Z - A.Z * B.Y, A.Z * B.X - A.X * B.Z, A.X * B.Y - A.Y * B.X));
   function Length (A : Vec3) return Float is (Sqrt (Dot (A, A)));
   function Clamp (X, Low, High : Float) return Float is (Float'Max (Low, Float'Min (High, X)));

   function Unit (A, Fallback : Vec3) return Vec3 is
      L : constant Float := Length (A);
   begin
      return (if L < 1.0E-6 then Fallback else (1.0 / L) * A);
   end Unit;

   function Placed (Item : Loose) return Loose_Body is
      Ahead : constant Vec3 := (Sin (Item.Yaw), 0.0, Cos (Item.Yaw));
      Side  : constant Vec3 := (Cos (Item.Yaw), 0.0, -Sin (Item.Yaw));
   begin
      return (Kind     => Item.Kind,
              Position => Item.Position,
              --  A tyre lies on its side: its axle, the model's X, points up.
              Right    => (if Item.Kind = Tyre then (0.0, 1.0, 0.0) else Side),
              Up       => (if Item.Kind = Tyre then (-1.0) * Side else (0.0, 1.0, 0.0)),
              Forward  => Ahead,
              others   => <>);
   end Placed;

   procedure Wake (B : in out Loose_Body) is
   begin
      B.Awake := True;
      B.Calm := 0.0;
   end Wake;

   --  Change the velocity at Arm from its centre by Change along Along, as a push there would.
   procedure Push (B : in out Loose_Body; Arm, Along : Vec3; Change : Float) is
   begin
      B.Velocity := B.Velocity + Change * Along;
      B.Spin := B.Spin + (Change / TRAITS_OF (B.Kind).Gyre) * Cross (Arm, Along);
   end Push;

   --  How much a push there moves the point pushed, for each unit it moves the centre.
   function Give (B : Loose_Body; Arm, Along : Vec3) return Float is
      Turn : constant Vec3 := Cross (Arm, Along);
   begin
      return 1.0 + Dot (Turn, Turn) / TRAITS_OF (B.Kind).Gyre;
   end Give;

   --  Hold a body's points out of the ground, bouncing and rubbing.
   procedure Touch_Ground (World : Track_World.World; B : in out Loose_Body; Points : Point_List) is
      Floor : constant Vec3 :=
        (B.Position.X, Ground (World, B.Position.X, B.Position.Z, B.Position.Y), B.Position.Z);
      N     : Vec3;
      Deep  : Float := 0.0;
   begin
      if B.Position.Y - Floor.Y > 2.5 then
         return;
      end if;
      N := Ground_Normal (World, B.Position.X, B.Position.Z, B.Position.Y);
      for Pass in 1 .. PASSES loop
         for P of Points loop
            declare
               Arm   : constant Vec3 := P.X * B.Right + P.Y * B.Up + P.Z * B.Forward;
               Depth : constant Float := Dot (Floor - (B.Position + Arm), N);
            begin
               if Depth > 0.0 then
                  Deep := Float'Max (Deep, Depth);
                  declare
                     V      : constant Vec3 := B.Velocity + Cross (B.Spin, Arm);
                     Into   : constant Float := Dot (V, N);
                     Bounce : constant Float := (if Into < -1.5 then TRAITS_OF (B.Kind).Bounce else 0.0);
                     Slide  : constant Vec3 := V - Into * N;
                     Along  : constant Vec3 := Unit (Slide, (0.0, 0.0, 0.0));
                     Lift   : Float;
                  begin
                     if Into < 0.0 then
                        Lift := -(1.0 + Bounce) * Into / Give (B, Arm, N);
                        Push (B, Arm, N, Lift);
                        Push (B, Arm, Along, -Float'Min (FRICTION * Lift, Length (Slide) / Give (B, Arm, Along)));
                     end if;
                  end;
               end if;
            end;
         end loop;
      end loop;
      B.Position := B.Position + Deep * N;
   end Touch_Ground;

   procedure Move (World : Track_World.World; B : in out Loose_Body; Dt : Float) is
      Rate : constant Float := Length (B.Spin);
   begin
      if Rate > MAX_SPIN then
         B.Spin := (MAX_SPIN / Rate) * B.Spin;
      end if;
      B.Velocity := (1.0 - AIR_DRAG * Dt) * B.Velocity - (0.0, GRAVITY * Dt, 0.0);
      B.Spin := (1.0 - SPIN_DRAG * Dt) * B.Spin;
      B.Position := B.Position + Dt * B.Velocity;
      B.Position.X := Clamp (B.Position.X, -HALF + 4.0, HALF - 4.0);
      B.Position.Z := Clamp (B.Position.Z, -HALF + 4.0, HALF - 4.0);
      --  Turn two axes, and square them up again.
      B.Up := Unit (B.Up + Dt * Cross (B.Spin, B.Up), (0.0, 1.0, 0.0));
      B.Forward := B.Forward + Dt * Cross (B.Spin, B.Forward);
      B.Forward := Unit (B.Forward - Dot (B.Forward, B.Up) * B.Up, B.Forward);
      B.Right := Cross (B.Up, B.Forward);
      case B.Kind is
         when Cone => Touch_Ground (World, B, CONE_POINTS);
         when Box  => Touch_Ground (World, B, BOX_POINTS);
         when Tyre => Touch_Ground (World, B, TYRE_POINTS);
      end case;
      B.Moved := True;
      B.Calm := (if Length (B.Velocity) < CALM_SPEED and then Length (B.Spin) < CALM_SPIN then B.Calm + Dt else 0.0);
      if B.Calm > CALM_TIME then
         B.Awake := False;
         B.Velocity := (0.0, 0.0, 0.0);
         B.Spin := (0.0, 0.0, 0.0);
      end if;
   end Move;

   --  Two bodies, as balls, push each other apart. A fast one wakes one asleep; to a slow one it is as good as fixed.
   procedure Bump (A, B : in out Loose_Body) is
      D     : constant Vec3 := B.Position - A.Position;
      Reach : constant Float := TRAITS_OF (A.Kind).Pair + TRAITS_OF (B.Kind).Pair;
   begin
      if abs D.X >= Reach or else abs D.Y >= Reach or else abs D.Z >= Reach or else Dot (D, D) >= Reach ** 2 then
         return;
      end if;
      declare
         Apart   : constant Float := Length (D);
         N       : constant Vec3 := Unit (D, (0.0, 1.0, 0.0));
         Closing : constant Float := Dot (A.Velocity - B.Velocity, N);
         Share_A : Float;
         Share_B : Float;
      begin
         if not A.Awake and then Length (B.Velocity) > 1.0 then
            Wake (A);
         elsif not B.Awake and then Length (A.Velocity) > 1.0 then
            Wake (B);
         end if;
         Share_A := (if not B.Awake then 1.0 elsif A.Awake then 0.5 else 0.0);
         Share_B := 1.0 - Share_A;
         --  Eased apart, so a stack that wakes does not burst.
         A.Position := A.Position - (0.2 * Share_A * (Reach - Apart)) * N;
         B.Position := B.Position + (0.2 * Share_B * (Reach - Apart)) * N;
         if Closing > 0.0 then
            A.Velocity := A.Velocity - (1.2 * Share_A * Closing) * N;
            B.Velocity := B.Velocity + (1.2 * Share_B * Closing) * N;
         end if;
      end;
   end Bump;

   --  Whether Upper stands on Lower, squarely or half over it as in a wall: it falls when Lower goes.
   function Rests_On (Upper, Lower : Loose_Body) return Boolean is
      D : constant Vec3 := Upper.Position - Lower.Position;
   begin
      return D.Y in 0.3 .. 1.6 and then D.X ** 2 + D.Z ** 2 < 1.0;
   end Rests_On;

   procedure Step (World : Track_World.World; Bodies : in out Body_Array; Dt : Float) is
   begin
      for I in Bodies'Range loop
         if Bodies (I).Awake then
            Move (World, Bodies (I), Dt);
            for J in Bodies'Range loop
               --  Each pair once: of two awake, the lower number does it.
               if J /= I and then (J > I or else not Bodies (J).Awake) then
                  if not Bodies (J).Awake and then Rests_On (Bodies (J), Bodies (I)) then
                     Wake (Bodies (J));
                  end if;
                  Bump (Bodies (I), Bodies (J));
               end if;
            end loop;
         end if;
      end loop;
   end Step;

   procedure Hit
     (Bodies             : in out Body_Array;
      Position           : Vec3;
      Right, Up, Forward : Vec3;
      Velocity           : in out Vec3) is
   begin
      for B of Bodies loop
         declare
            T : Traits renames TRAITS_OF (B.Kind);
            D : constant Vec3 := B.Position - Position;
         begin
            if abs D.X < 4.0 and then abs D.Z < 4.0 and then abs D.Y < 4.0 then
               declare
                  X     : constant Float := Dot (D, Right);
                  Y     : constant Float := Dot (D, Up);
                  Z     : constant Float := Dot (D, Forward);
                  EX    : constant Float := Clamp (X, -CAR_HALF_X, CAR_HALF_X);
                  EY    : constant Float := Clamp (Y, 0.0, CAR_TOP);
                  EZ    : constant Float := Clamp (Z, -CAR_HALF_Z, CAR_HALF_Z);
                  Out_V : constant Vec3 := (X - EX) * Right + (Y - EY) * Up + (Z - EZ) * Forward;
                  Away  : constant Float := Length (Out_V);
                  N     : Vec3;
                  Depth : Float;
                  Into  : Float;
               begin
                  if Away < T.Radius then
                     if Away > 1.0E-4 then
                        N := (1.0 / Away) * Out_V;
                        Depth := T.Radius - Away;
                     elsif CAR_HALF_X - abs X < CAR_HALF_Z - abs Z then
                        N := (if X < 0.0 then -1.0 else 1.0) * Right;
                        Depth := CAR_HALF_X - abs X + T.Radius;
                     else
                        N := (if Z < 0.0 then -1.0 else 1.0) * Forward;
                        Depth := CAR_HALF_Z - abs Z + T.Radius;
                     end if;
                     B.Position := B.Position + Depth * N;
                     B.Moved := True;
                     Into := Dot (Velocity - B.Velocity, N);
                     if Into > 0.0 then
                        Wake (B);
                        --  Low down, on the side the car is: it goes up as well as away, turning over backwards.
                        Push (B, (BUMPER - Y) * Up - T.Radius * N, N, (1.0 + T.Bounce) * Into);
                        B.Velocity := B.Velocity + (0.3 * Into) * Up;
                        Velocity := Velocity - (T.Weight * (1.0 + T.Bounce) * Into) * N;
                     end if;
                  end if;
               end;
            end if;
         end;
      end loop;
   end Hit;

end Loose_Bodies;
