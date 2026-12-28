with Ada.Numerics.Elementary_Functions;
with Ada.Unchecked_Deallocation;

package body Race_Simulation is

   use Ada.Numerics.Elementary_Functions;
   use Track_World;

   Pi : constant := Ada.Numerics.Pi;

   TICK        : constant := 1.0 / 120.0;
   GRAVITY     : constant := 16.0;   --  Heavier than Earth's: arcade cars come down quick.
   TOP_SPEED   : constant := 52.0;   --  The engine's pull falls to nothing here; drag stops it near 41 m/s.
   ENGINE      : constant := 15.0;
   BRAKES      : constant := 28.0;
   REVERSE_TOP : constant := 10.0;
   ROLLING     : constant := 0.05;
   AERO        : constant := 0.0006;
   GRASS_DRAG  : constant := 0.9;
   STEER_RATE  : constant := 2.3;
   ROAD_GRIP   : constant := 8.0;    --  How fast sideways sliding dies away, per second.
   SLIDE_GRIP  : constant := 1.0;    --  ... with the handbrake on.
   AIR_STEER   : constant := 0.8;
   CAR_RADIUS  : constant := 1.7;
   START_CLOCK : constant := 8.0;
   GATE_PACE   : constant := 21.0;   --  Each gate adds the time to reach the next at this many metres a second.
   CORNER_GRIP : constant := 30.0;   --  The sideways pull, m/s², a CPU driver dares in a bend, times its car's grip:
                                     --  about what a player holds round the road's middle.
   BRAKE_USE   : constant := 0.85;   --  How much of its brakes a CPU driver counts on to slow for a bend.
   LINE_USE    : constant := 0.6;    --  How much of the road's width a CPU driver's line straightens a bend by.
   CREST_USE   : constant := 0.7;    --  How much of gravity a CPU driver counts on to hold it down over a crest.
   JUMP_PACE   : constant := 26.0;   --  The least speed, m/s, a CPU driver takes the loop's jump at.
   CREST_PACE  : constant := 33.0;   --  The most it takes the crest before the underpass at, keeping to the road.

   function "+" (A, B : Vec3) return Vec3 is ((A.X + B.X, A.Y + B.Y, A.Z + B.Z));
   function "-" (A, B : Vec3) return Vec3 is ((A.X - B.X, A.Y - B.Y, A.Z - B.Z));
   function "*" (S : Float; A : Vec3) return Vec3 is ((S * A.X, S * A.Y, S * A.Z));
   function Dot (A, B : Vec3) return Float is (A.X * B.X + A.Y * B.Y + A.Z * B.Z);
   function Cross (A, B : Vec3) return Vec3 is
     ((A.Y * B.Z - A.Z * B.Y, A.Z * B.X - A.X * B.Z, A.X * B.Y - A.Y * B.X));
   function Length (A : Vec3) return Float is (Sqrt (Dot (A, A)));
   function Flat_Distance (A, B : Vec3) return Float is (Sqrt ((A.X - B.X) ** 2 + (A.Z - B.Z) ** 2));
   function Clamp (X, Low, High : Float) return Float is (Float'Max (Low, Float'Min (High, X)));

   function Unit (A : Vec3; Fallback : Vec3 := (0.0, 0.0, 1.0)) return Vec3 is
      L : constant Float := Length (A);
   begin
      return (if L < 1.0E-6 then Fallback else (1.0 / L) * A);
   end Unit;

   function Wrap (Angle : Float) return Float is
      A : Float := Angle;
   begin
      while A > Pi loop
         A := A - 2.0 * Pi;
      end loop;
      while A < -Pi loop
         A := A + 2.0 * Pi;
      end loop;
      return A;
   end Wrap;

   function Facing (Heading : Float) return Vec3 is ((Sin (Heading), 0.0, Cos (Heading)));
   function Heading_Of (Direction : Vec3) return Float is (Arctan (Direction.X, Direction.Z));

   --  Heading's direction laid along the ground whose normal is N.
   function Along_Ground (Heading : Float; N : Vec3) return Vec3 is
      F : constant Vec3 := Facing (Heading);
   begin
      return Unit (F - Dot (F, N) * N);
   end Along_Ground;

   function Next (Seed : in out Interfaces.Unsigned_32) return Float is
      use Interfaces;
   begin
      Seed := Seed xor Shift_Left (Seed, 13);
      Seed := Seed xor Shift_Right (Seed, 17);
      Seed := Seed xor Shift_Left (Seed, 5);
      return Float (Seed mod 16_777_216) / 16_777_216.0;
   end Next;

   --  Where the engine's pull along the road meets rolling and air drag.
   function Cruise_Speed (Of_Model : Model) return Float is
      St   : constant Stats := STATS_OF (Of_Model);
      Low  : Float := 0.0;
      High : Float := TOP_SPEED * St.Top_Speed;
   begin
      for Step in 1 .. 40 loop
         declare
            V : constant Float := (Low + High) / 2.0;
         begin
            if ENGINE * St.Engine * (1.0 - V / (TOP_SPEED * St.Top_Speed)) > (ROLLING + AERO * V) * V then
               Low := V;
            else
               High := V;
            end if;
         end;
      end loop;
      return Low;
   end Cruise_Speed;

   ---------------------------------------------------------------------------------------------------------------
   --  Progress

   function Gate_Point (Self : Race; Number : Natural) return Vec3 is
     (Point (Self.World.all, Main, Gate (Self.World.all, Number mod GATES)));

   --  Which side of its next gate the car is: negative before it, positive past it.
   function Gate_Side (Self : Race; C : Car) return Float is
      G : constant Natural := C.Gates_Passed mod GATES;
      T : constant Vec3 := Tangent (Self.World.all, Main, Gate (Self.World.all, G));
      D : constant Vec3 := C.Position - Gate_Point (Self, G);
   begin
      return D.X * T.X + D.Z * T.Z;
   end Gate_Side;

   --  The time from gate Number to the next at GATE_PACE, by the main road.
   function Gate_Bonus (Self : Race; Number : Natural) return Float is
      From  : constant Natural := Gate (Self.World.all, Number mod GATES);
      To    : constant Natural := Gate (Self.World.all, (Number + 1) mod GATES);
      Count : constant Natural := Samples (Self.World.all, Main);
   begin
      return Float ((To - From + Count) mod Count) * Spacing (Self.World.all, Main) / GATE_PACE;
   end Gate_Bonus;

   --  Metres of race done, near enough to rank cars and to pace the CPU drivers.
   function Progress (Self : Race; C : Car) return Float is
     (Float (C.Gates_Passed) * Length (Self.World.all, Main) / Float (GATES)
      - Flat_Distance (C.Position, Gate_Point (Self, C.Gates_Passed)));

   function Lap_Of (Self : Race; C : Car) return Positive is
     (Positive'Min (Self.Laps, (if C.Gates_Passed = 0 then 0 else (C.Gates_Passed - 1) / GATES) + 1));

   procedure Pass_Gates (Self : in out Race; Index : Car_Index) is
      C    : Car renames Self.Cars (Index);
      Side : constant Float := Gate_Side (Self, C);
      Near : constant Boolean :=
        Flat_Distance (C.Position, Gate_Point (Self, C.Gates_Passed)) < Width (Main) / 2.0 + 4.0;
   begin
      if not C.Finished and then C.Prev_Side < 0.0 and then Side >= 0.0 and then Near then
         if Index = PLAYER and then Self.Phase = Racing then
            Self.Time_Left := Self.Time_Left + Gate_Bonus (Self, C.Gates_Passed);
         end if;
         C.Gates_Passed := C.Gates_Passed + 1;
         if C.Gates_Passed = Self.Laps * GATES + 1 then
            C.Finished := True;
            C.Finish_Time := Self.Clock;
            Self.Finishers := Self.Finishers + 1;
            C.Place := Self.Finishers;
            if Index = PLAYER and then Self.Phase = Racing then
               Self.Phase := Finished;
            end if;
         end if;
         C.Prev_Side := Gate_Side (Self, C);
      else
         C.Prev_Side := Side;
      end if;
   end Pass_Gates;

   procedure Rank (Self : in out Race) is
   begin
      for A in Car_Index loop
         if not Self.Cars (A).Finished then
            declare
               Place : Positive := Self.Finishers + 1;
            begin
               for B in Car_Index loop
                  if B /= A and then not Self.Cars (B).Finished
                    and then (Progress (Self, Self.Cars (B)) > Progress (Self, Self.Cars (A))
                              or else (Progress (Self, Self.Cars (B)) = Progress (Self, Self.Cars (A)) and then B < A))
                  then
                     Place := Place + 1;
                  end if;
               end loop;
               Self.Cars (A).Place := Place;
            end;
         end if;
      end loop;
   end Rank;

   ---------------------------------------------------------------------------------------------------------------
   --  Driving

   procedure Put_On_Road (Self : in out Race; Index : Car_Index; X, Z, Heading : Float) is
      C : Car renames Self.Cars (Index);
   begin
      C.Main_Index := Nearest (Self.World.all, Main, X, Z, C.Main_Index, 0);
      declare
         Road_Y : constant Float := Point (Self.World.all, Main, C.Main_Index).Y + 1.0;
      begin
         C.Position := (X, Ground (Self.World.all, X, Z, Road_Y), Z);
         C.Up := Ground_Normal (Self.World.all, X, Z, Road_Y);
      end;
      C.Velocity := (0.0, 0.0, 0.0);
      C.Heading := Heading;
      C.Grounded := True;
      C.Air_Time := 0.0;
      C.Stuck_Time := 0.0;
      C.Lost_Time := 0.0;
      C.Path := Main;
      C.Path_Index := C.Main_Index;
      C.Prev_Side := Gate_Side (Self, C);
   end Put_On_Road;

   procedure Reset_Car (Self : in out Race; Car : Car_Index) is
      C : Race_Simulation.Car renames Self.Cars (Car);
      I : constant Natural := C.Main_Index;
      P : constant Vec3 := Point (Self.World.all, Main, I);
   begin
      C.Main_Index := I;
      Put_On_Road (Self, Car, P.X, P.Z, Heading_Of (Tangent (Self.World.all, Main, I)));
   end Reset_Car;

   procedure Place_Car (Self : in out Race; Car : Car_Index; X, Z, Heading : Float) is
   begin
      Put_On_Road (Self, Car, X, Z, Heading);
   end Place_Car;

   procedure Drop_Car (Self : in out Race; Car : Car_Index; Position : Vec3) is
   begin
      Put_On_Road (Self, Car, Position.X, Position.Z, Self.Cars (Car).Heading);
      Self.Cars (Car).Position := Position;
      Self.Cars (Car).Grounded := False;
   end Drop_Car;

   --  The point K samples ahead of Index on Path; past a detour's end, on along the main road.
   function Ahead (Self : Race; Path : Path_Kind; Index : Natural; K : Natural) return Vec3 is
      W : World renames Self.World.all;
   begin
      if Path = Main then
         return Point (W, Main, (Index + K) mod Samples (W, Main));
      elsif Index + K < Samples (W, Path) then
         return Point (W, Path, Index + K);
      else
         return Point (W, Main, (Branch_To (W, Path) + Index + K - (Samples (W, Path) - 1)) mod Samples (W, Main));
      end if;
   end Ahead;

   --  Steer and work the pedals for the road ahead, along Planned once To_Fork samples on (Main: the car's own path).
   procedure Steer_For (Self : in out Race; Index : Car_Index; V : Float; Planned : Path_Kind; To_Fork : Natural);

   --  A CPU driver: aim at a point ahead on its road, slow for the bends, pull the handbrake through the
   --  sharp ones, and take a detour on the laps it chooses to.
   procedure Drive (Self : in out Race; Index : Car_Index) is
      W     : World renames Self.World.all;
      C     : Car renames Self.Cars (Index);
      V     : constant Float := Length (C.Velocity);
      Lap   : constant Positive := Lap_Of (Self, C);
   begin
      --  On the main road, where Substep tracks it: that follows a car that fell off the jump onto the other stretch.
      C.Path_Index :=
        (if C.Path = Main then C.Main_Index else Nearest (W, C.Path, C.Position.X, C.Position.Z, C.Path_Index, 8));
      if C.Path = Main then
         for P in Detour loop
            declare
               Fork : constant Natural := Branch_From (W, P);
            begin
               if C.Decided_Lap (P) /= Lap and then C.Path_Index + 40 >= Fork and then C.Path_Index < Fork then
                  C.Decided_Lap (P) := Lap;
                  C.Wants_Cut (P) := Next (Self.Seed) < C.Shortcut_Odds;
               end if;
               if C.Wants_Cut (P) and then C.Decided_Lap (P) = Lap and then C.Path_Index + 1 >= Fork
                 and then C.Path_Index <= Fork + 2
               then
                  C.Path := P;
                  C.Path_Index := 0;
                  C.Wants_Cut (P) := False;
               end if;
            end;
         end loop;
      elsif C.Path_Index + 2 >= Samples (W, C.Path) then
         if C.Path = Shortcut then
            Self.Shortcuts := Self.Shortcuts + 1;
         else
            Self.Unders := Self.Unders + 1;
         end if;
         C.Path_Index := Nearest (W, Main, C.Position.X, C.Position.Z, Branch_To (W, C.Path), 10);
         C.Path := Main;
      end if;

      declare
         --  Within 40 samples of a fork it has chosen to take, it reads the road ahead down the detour.
         Planned   : Path_Kind := Main;
         To_Fork   : Natural := 0;
      begin
         if C.Path = Main then
            for P in Detour loop
               if C.Wants_Cut (P) and then C.Decided_Lap (P) = Lap and then C.Path_Index <= Branch_From (W, P)
                 and then C.Path_Index + 40 >= Branch_From (W, P)
               then
                  Planned := P;
                  To_Fork := Branch_From (W, P) - C.Path_Index;
               end if;
            end loop;
         end if;
         Steer_For (Self, Index, V, Planned, To_Fork);
      end;
   end Drive;

   --  The point K samples ahead of the car: down Planned once past its fork, To_Fork samples on.
   function Ahead_Of (Self : Race; C : Car; Planned : Path_Kind; To_Fork, K : Natural) return Vec3 is
     (if Planned = Main or else K < To_Fork then Ahead (Self, C.Path, C.Path_Index, K)
      else Ahead (Self, Planned, 0, K - To_Fork));

   --  How far B lies off the line from A to C, seen from above.
   function Sagitta (A, B, C : Vec3) return Float is
      Chord : constant Float := Flat_Distance (A, C);
   begin
      return (if Chord < 1.0E-3 then 0.0
              else abs ((C.X - A.X) * (B.Z - A.Z) - (B.X - A.X) * (C.Z - A.Z)) / Chord);
   end Sagitta;

   --  The fastest the car can go now and still take every bend in the next 100 m: in each, what its grip holds on
   --  the straightest line the road's width allows, plus what its brakes can shed before it. The line: over
   --  chords of 20, 40 and 70 m, the road's bow less the width a car can move across, gives the radius.
   --  A car in the air has no grip at all, so on the main road it also takes a crest that a bend follows slowly
   --  enough to stay down.
   function Bend_Limit (Self : Race; C : Car; Planned : Path_Kind; To_Fork : Natural; Pace : Float) return Float is
      Step   : constant Float := Spacing (Self.World.all, C.Path);
      Grip   : constant Float := CORNER_GRIP * C.Stats.Grip * Pace * (0.9 + 0.15 * C.Aggression);
      Brake  : constant Float := 2.0 * BRAKES * C.Stats.Brakes * BRAKE_USE;
      Across : constant Float := LINE_USE * (Width (C.Path) - 2.0 * CAR_RADIUS);
      Limit  : Float := Float'Last;
      type Spans is array (Positive range <>) of Positive;

      --  The fastest over the crest K samples ahead, if a bend follows it: where following the road down takes
      --  CREST_USE of gravity.
      function Crest_Limit (K : Natural) return Float is
         Half  : constant := 4;
         A     : constant Vec3 := Ahead_Of (Self, C, Planned, To_Fork, K);
         B     : constant Vec3 := Ahead_Of (Self, C, Planned, To_Fork, K + Half);
         E     : constant Vec3 := Ahead_Of (Self, C, Planned, To_Fork, K + 2 * Half);
         Rise  : constant Float := B.Y - (A.Y + E.Y) / 2.0;
         Chord : constant Float := 2.0 * Float (Half) * Step;
         Out_A : constant Vec3 := Ahead_Of (Self, C, Planned, To_Fork, K + 5 * Half);
         Out_B : constant Vec3 := Ahead_Of (Self, C, Planned, To_Fork, K + 6 * Half);
      begin
         if Rise < 0.1 or else abs Wrap (Heading_Of (Out_B - Out_A) - Heading_Of (B - A)) < 0.4 then
            return Float'Last;
         end if;
         return Sqrt (CREST_USE * GRAVITY * Chord ** 2 / (8.0 * Rise) + Brake * Float (K) * Step);
      end Crest_Limit;
   begin
      for K in 0 .. Natural (100.0 / Step) loop
         if C.Path = Main and then Planned = Main then
            Limit := Float'Min (Limit, Crest_Limit (K));
         end if;
         for Half of Spans'[4, 8, 14] loop
            declare
               Chord : constant Float := 2.0 * Float (Half) * Step;
               Bow   : constant Float :=
                 Sagitta (Ahead_Of (Self, C, Planned, To_Fork, K), Ahead_Of (Self, C, Planned, To_Fork, K + Half),
                          Ahead_Of (Self, C, Planned, To_Fork, K + 2 * Half));
               R     : constant Float := Chord ** 2 / (8.0 * Float'Max (0.05, Bow - Across));
            begin
               Limit := Float'Min (Limit, Sqrt (Grip * R + Brake * Float (K + Half) * Step));
            end;
         end loop;
      end loop;
      return Limit;
   end Bend_Limit;

   procedure Steer_For (Self : in out Race; Index : Car_Index; V : Float; Planned : Path_Kind; To_Fork : Natural) is
      W : World renames Self.World.all;
      C : Car renames Self.Cars (Index);
   begin
      declare
         Spacing_M : constant Float := Spacing (W, C.Path);
         St        : Stats renames C.Stats;
         Look      : constant Natural := Natural ((7.0 + 0.5 * V) / Spacing_M);
         --  Bends are seen as far ahead as the car needs to slow for them: good brakes look less far, so brake
         --  later.
         Braking   : constant Natural :=
           Natural'Min (30, Natural (V * V / (2.0 * BRAKES * St.Brakes) * 0.35 / Spacing_M));
         Near_A    : constant Vec3 := Ahead_Of (Self, C, Planned, To_Fork, 2);
         Near_B    : constant Vec3 := Ahead_Of (Self, C, Planned, To_Fork, 6);
         Far_A     : constant Vec3 := Ahead_Of (Self, C, Planned, To_Fork, Look + 6 + Braking);
         Far_B     : constant Vec3 := Ahead_Of (Self, C, Planned, To_Fork, Look + 12 + Braking);
         Turning   : constant Float := Wrap (Heading_Of (Far_B - Far_A) - Heading_Of (Near_B - Near_A));
         --  The line: the driver's lane, cut to the inside of the bend ahead (left is positive, and a bend to
         --  the left turns the heading up), and a slow weave.
         Half      : constant Float := Width (C.Path) / 2.0 - CAR_RADIUS - 0.3;
         Line      : Float :=
           Half * (C.Lane + C.Apex * Clamp (Turning / 0.7, -1.0, 1.0)
                   + 0.18 * Sin (C.Weave_Phase + C.Weave_Rate * C.Odometer));
         Lead      : constant Float := Progress (Self, C) - Progress (Self, Self.Cars (PLAYER));
         Pace      : constant Float :=
           (if Index = PLAYER then C.Skill else C.Skill * (1.0 - Clamp (Lead / 3_000.0, -0.08, 0.04)));
         Wanted    : Float := Float'Min (C.Cruise * Pace, Bend_Limit (Self, C, Planned, To_Fork, Pace));
         Left      : constant Vec3 := (Cos (C.Heading), 0.0, -Sin (C.Heading));
         --  From 40 m before the jump's lip to its landing: straight down the middle, flat out.
         At_Jump   : constant Boolean :=
           C.Path = Main and then C.Path_Index + 16 >= Jump_Lip (W) and then C.Path_Index <= Jump_Landing (W);
      begin
         --  Over the jump: straight, fast enough to clear the gap, and slow enough to come down before the bend
         --  after the landing.
         if At_Jump then
            Line := 0.0;
            Wanted := Clamp (Wanted, JUMP_PACE, JUMP_PACE + 6.0);
         end if;
         --  Staying on the main road over the crest the underpass is jumped to from: to the right, inside the
         --  bend after it and away from the gully on the left, and slow enough to come down before the bend.
         if C.Path = Main
           and then C.Path_Index + 16 >= Branch_From (W, Underpass)
           and then C.Path_Index <= Branch_From (W, Underpass) + 24
         then
            Line := -0.5 * Half;
            Wanted := Float'Min (Wanted, CREST_PACE);
         end if;
         --  A car close ahead: pull out to pass on the side with more room, and keep the foot in.
         for Other in Car_Index loop
            if Other /= Index and then not At_Jump then
               declare
                  D       : constant Vec3 := Self.Cars (Other).Position - C.Position;
                  Along   : constant Float := Dot (D, Facing (C.Heading));
                  Lateral : constant Float := Dot (D, Left);
               begin
                  if Along > 0.0 and then Along < 9.0 + 0.3 * V and then abs Lateral < 3.6 then
                     Line := C.Offset + (if Lateral > 0.0 then -4.5 else 4.5);
                     Wanted := Wanted * (1.0 + 0.04 * C.Aggression);
                  end if;
               end;
            end if;
         end loop;
         Line := Clamp (Line, -Half, Half);
         C.Offset := C.Offset + Clamp (Line - C.Offset, -6.0 * TICK, 6.0 * TICK);
         declare
            Point_A : constant Vec3 := Ahead_Of (Self, C, Planned, To_Fork, Look);
            Point_B : constant Vec3 := Ahead_Of (Self, C, Planned, To_Fork, Look + 1);
            Road    : constant Vec3 := Unit ((Point_B.X - Point_A.X, 0.0, Point_B.Z - Point_A.Z));
            Target  : constant Vec3 := Point_A + C.Offset * Vec3'(Road.Z, 0.0, -Road.X);
            Error   : constant Float := Wrap (Heading_Of (Target - C.Position) - C.Heading);
         begin
            C.Steer := Clamp (-2.4 * Error / St.Steering, -1.0, 1.0);
            C.Throttle := (if V < Wanted then 1.0 elsif V > Wanted + 1.0 + 1.5 * C.Aggression then -1.0 else 0.15);
            C.Handbrake := abs Error > 0.5 and then V > 20.0 and then not At_Jump;
         end;
      end;
   end Steer_For;

   --  Bump off scenery and other cars: push apart, and lose the speed into each other.
   procedure Collide (Self : in out Race; Index : Car_Index) is
      W : World renames Self.World.all;
      C : Car renames Self.Cars (Index);

      --  Out of a prop by Depth along N, bouncing off it.
      procedure Push (N : Vec3; Depth : Float) is
         Into : constant Float := Dot (C.Velocity, N);
      begin
         C.Position := C.Position + Depth * N;
         if Into < 0.0 then
            C.Velocity := C.Velocity - 1.4 * Into * N;
            C.Velocity := 0.7 * C.Velocity;
         end if;
      end Push;

      --  A building's walls, below its roof: a car above the roof's edge lands on it instead.
      procedure Hit_Walls (P : Prop) is
         LX, LZ, X0, X1, Z0, Z1 : Float;
      begin
         To_Local (P, C.Position.X, C.Position.Z, LX, LZ);
         Footprint (P, X0, X1, Z0, Z1);
         declare
            EX     : constant Float := Clamp (LX, X0, X1);
            EZ     : constant Float := Clamp (LZ, Z0, Z1);
            Out_X  : constant Float := LX - EX;
            Out_Z  : constant Float := LZ - EZ;
            Away   : constant Float := Sqrt (Out_X * Out_X + Out_Z * Out_Z);
            --  Inside the box: out through the nearest wall.
            Face   : constant Float := Float'Min (Float'Min (LX - X0, X1 - LX), Float'Min (LZ - Z0, Z1 - LZ));
            NX, NZ : Float;
            Depth  : Float;
         begin
            if C.Position.Y < Roof (P, EX, EZ) - 1.0 and then Away < CAR_RADIUS then
               if Away > 1.0E-4 then
                  NX := Out_X / Away;
                  NZ := Out_Z / Away;
                  Depth := CAR_RADIUS - Away;
               else
                  NX := (if Face = LX - X0 then -1.0 elsif Face = X1 - LX then 1.0 else 0.0);
                  NZ := (if NX /= 0.0 then 0.0 elsif Face = LZ - Z0 then -1.0 else 1.0);
                  Depth := Face + CAR_RADIUS;
               end if;
               Push ((NX * Cos (P.Yaw) + NZ * Sin (P.Yaw), 0.0, NZ * Cos (P.Yaw) - NX * Sin (P.Yaw)), Depth);
            end if;
         end;
      end Hit_Walls;
   begin
      for K in 0 .. Props (W) - 1 loop
         declare
            P : constant Prop := Get_Prop (W, K);
         begin
            if P.Radius > 0.0 and then abs (P.Position.X - C.Position.X) < P.Radius + CAR_RADIUS
              and then abs (P.Position.Z - C.Position.Z) < P.Radius + CAR_RADIUS and then C.Position.Y < P.Top
            then
               if Is_Building (P) then
                  Hit_Walls (P);
               else
                  declare
                     D    : constant Vec3 := (C.Position.X - P.Position.X, 0.0, C.Position.Z - P.Position.Z);
                     Dist : constant Float := Length (D);
                  begin
                     if Dist < P.Radius + CAR_RADIUS then
                        Push (Unit (D, (1.0, 0.0, 0.0)), P.Radius + CAR_RADIUS - Dist);
                     end if;
                  end;
               end if;
            end if;
         end;
      end loop;
      for Other in Car_Index loop
         declare
            O    : Car renames Self.Cars (Other);
            D    : constant Vec3 := C.Position - O.Position;
            Dist : constant Float := Length (D);
         begin
            if Other > Index and then Dist < 2.0 * CAR_RADIUS and then Dist > 1.0E-3 then
               declare
                  N    : constant Vec3 := (1.0 / Dist) * D;
                  Push : constant Float := (2.0 * CAR_RADIUS - Dist) / 2.0;
                  Rel  : constant Float := Dot (C.Velocity - O.Velocity, N);
               begin
                  C.Position := C.Position + Push * N;
                  O.Position := O.Position - Push * N;
                  if Rel < 0.0 then
                     C.Velocity := C.Velocity - 0.65 * Rel * N;
                     O.Velocity := O.Velocity + 0.65 * Rel * N;
                  end if;
               end;
            end if;
         end;
      end loop;
   end Collide;

   --  One substep of a car's physics.
   procedure Move (Self : in out Race; Index : Car_Index; Dt : Float) is
      W : World renames Self.World.all;
      C : Car renames Self.Cars (Index);
   begin
      if C.Grounded then
         declare
            N       : constant Vec3 := Ground_Normal (W, C.Position.X, C.Position.Z, C.Position.Y);
            F       : constant Vec3 := Along_Ground (C.Heading, N);
            S       : constant Vec3 := Unit ((F.Z * N.Y - F.Y * N.Z, F.X * N.Z - F.Z * N.X, F.Y * N.X - F.X * N.Y));
            Edge    : constant Float := Road_Edge (W, C.Position.X, C.Position.Z);
            On_Road : constant Boolean := Edge < 0.5;
            Dirt    : constant Boolean := On_Road and then Nearest_Road (W, C.Position.X, C.Position.Z) = Shortcut;
            St      : Stats renames C.Stats;
            Top     : constant Float :=
              (if not On_Road then 0.6 elsif Dirt then 0.93 else 1.0) * TOP_SPEED * St.Top_Speed;
            Pull    : constant Float := ENGINE * St.Engine * (if C.Draft then 1.08 else 1.0);
            Forward : constant Float := Dot (C.Velocity, F);
            Side    : constant Float := Dot (C.Velocity, S);
            Speed   : constant Float := Length (C.Velocity);
            Push    : Float := 0.0;
            Grip    : Float := St.Grip * (if not On_Road then 4.5 elsif Dirt then 5.5 else ROAD_GRIP);
            Turn    : Float;
         begin
            --  Engine and brakes along the car.
            if C.Throttle > 0.0 then
               Push := (if Forward < -0.5 then BRAKES * St.Brakes * C.Throttle
                        else Pull * C.Throttle * Float'Max (0.0, 1.0 - Forward / Top));
            elsif C.Throttle < 0.0 then
               Push := (if Forward > 0.5 then BRAKES * St.Brakes * C.Throttle
                        else 0.5 * Pull * C.Throttle * Float'Max (0.0, 1.0 + Forward / REVERSE_TOP));
            end if;
            C.Velocity := C.Velocity + (Push * Dt) * F;
            C.Velocity := (1.0 - (ROLLING + AERO * Speed + (if On_Road then 0.0 else GRASS_DRAG)) * Dt) * C.Velocity;

            --  Grip kills the slide; the handbrake and a hard turn at speed let it run.
            if C.Handbrake then
               Grip := SLIDE_GRIP * St.Grip;
            else
               Grip := Grip * (1.0 - 0.35 * abs C.Steer * Clamp (Speed / TOP_SPEED, 0.0, 1.0));
            end if;
            C.Velocity := C.Velocity + (Side * (Exp (-Grip * Dt) - 1.0)) * S;
            --  A slide scrubs off speed.
            C.Velocity := C.Velocity - (0.25 * abs Side * Dt * (if Forward >= 0.0 then 1.0 else -1.0)) * F;
            C.Drift := Clamp (abs Side / Float'Max (Speed, 4.0) * 1.6, 0.0, 1.0);
            C.Slide_Time := (if C.Drift > 0.35 and then Speed > 15.0 and then On_Road then C.Slide_Time + Dt else 0.0);
            Self.Widest := Float'Max (Self.Widest, C.Slide_Time);
            if C.Handbrake then
               C.Velocity := (1.0 - 0.6 * Dt) * C.Velocity;
            end if;

            Turn := STEER_RATE * St.Steering * Clamp (abs Forward / 6.0, 0.0, 1.0) / (1.0 + abs Forward / 30.0)
              * (if C.Handbrake then 1.5 else 1.0);
            C.Heading := C.Heading - C.Steer * Turn * Dt * (if Forward >= 0.0 then 1.0 else -1.0);

            C.Velocity.Y := C.Velocity.Y - GRAVITY * Dt;
            C.Position := C.Position + Dt * C.Velocity;
            C.Up := Unit (C.Up + (1.0 - Exp (-12.0 * Dt)) * (N - C.Up), N);
         end;
         declare
            Below : constant Float := Ground (W, C.Position.X, C.Position.Z, C.Position.Y);
         begin
            if C.Position.Y > Below then
               --  The ground fell away faster than gravity could follow: flying.
               C.Grounded := False;
               C.Air_Time := 0.0;
            else
               C.Position.Y := Below;
               declare
                  N    : constant Vec3 := Ground_Normal (W, C.Position.X, C.Position.Z, C.Position.Y);
                  Into : constant Float := Dot (C.Velocity, N);
               begin
                  if Into < 0.0 then
                     C.Velocity := C.Velocity - Into * N;
                  end if;
               end;
            end if;
         end;
      else
         C.Velocity.Y := C.Velocity.Y - GRAVITY * Dt;
         C.Heading := C.Heading - C.Steer * AIR_STEER * Dt;
         C.Position := C.Position + Dt * C.Velocity;
         C.Air_Time := C.Air_Time + Dt;
         C.Up := Unit (C.Up + (1.0 - Exp (-1.5 * Dt)) * ((0.0, 1.0, 0.0) - C.Up), (0.0, 1.0, 0.0));
         C.Drift := 0.0;
         declare
            Below : constant Float := Ground (W, C.Position.X, C.Position.Z, C.Position.Y);
         begin
            if C.Position.Y <= Below then
               declare
                  N    : constant Vec3 := Ground_Normal (W, C.Position.X, C.Position.Z, C.Position.Y);
                  Into : constant Float := Dot (C.Velocity, N);
               begin
                  C.Position.Y := Below;
                  if Into < 0.0 then
                     C.Velocity := C.Velocity - Into * N;
                     if Into < -14.0 then
                        C.Velocity := 0.8 * C.Velocity;  --  A hard landing.
                     end if;
                  end if;
               end;
               C.Grounded := True;
               Self.Flight := Float'Max (Self.Flight, C.Air_Time);
               if C.Main_Index in Jump_Lip (W) .. Jump_Landing (W) - 1 then
                  --  Down in the gap, on the earlier stretch: it drives the loop again.
                  Self.Misses := Self.Misses + 1;
                  C.Main_Index := Jump_Under (W);
               elsif C.Main_Index in Jump_Landing (W) .. Jump_Landing (W) + 24 and then C.Air_Time > 0.4 then
                  Self.Jumps := Self.Jumps + 1;
               end if;
            end if;
         end;
      end if;

      --  The mountains at the rim hold cars in, and this keeps them on the map regardless.
      if abs C.Position.X > HALF - 6.0 or else abs C.Position.Z > HALF - 6.0 then
         C.Position.X := Clamp (C.Position.X, -HALF + 6.0, HALF - 6.0);
         C.Position.Z := Clamp (C.Position.Z, -HALF + 6.0, HALF - 6.0);
         C.Velocity := 0.3 * C.Velocity;
      end if;

      declare
         Forward : constant Float := Dot (C.Velocity, Facing (C.Heading));
      begin
         C.Wheel_Turn := C.Wheel_Turn + Forward / 0.5 * Dt;
         C.Odometer := C.Odometer + Length (C.Velocity) * Dt;
      end;
   end Move;

   --  Put a CPU car that has stopped, or wandered far from the road, back on it.
   procedure Watch (Self : in out Race; Index : Car_Index; Dt : Float) is
      C : Car renames Self.Cars (Index);
   begin
      C.Stuck_Time := (if Length (C.Velocity) < 4.0 then C.Stuck_Time + Dt else 0.0);
      C.Lost_Time := (if Road_Edge (Self.World.all, C.Position.X, C.Position.Z) > 25.0 then C.Lost_Time + Dt else 0.0);
      if C.Stuck_Time > 3.0 or else C.Lost_Time > 4.0 then
         Reset_Car (Self, Index);
         Self.Rescues := Self.Rescues + 1;
      end if;
   end Watch;

   --  A car 4 to 22 m straight behind another, on the ground, rides its slipstream.
   procedure Find_Drafts (Self : in out Race) is
   begin
      for Index in Car_Index loop
         declare
            C : Car renames Self.Cars (Index);
         begin
            C.Draft := False;
            for Other in Car_Index loop
               if Other /= Index and then C.Grounded then
                  declare
                     D     : constant Vec3 := Self.Cars (Other).Position - C.Position;
                     Along : constant Float := Dot (D, Facing (C.Heading));
                  begin
                     if Along > 4.0 and then Along < 22.0
                       and then abs Dot (D, (Cos (C.Heading), 0.0, -Sin (C.Heading))) < 2.0
                     then
                        C.Draft := True;
                     end if;
                  end;
               end if;
            end loop;
         end;
      end loop;
   end Find_Drafts;

   procedure Substep (Self : in out Race) is
   begin
      case Self.Phase is
         when Countdown =>
            Self.Countdown := Self.Countdown - TICK;
            if Self.Countdown <= 0.0 then
               Self.Countdown := 0.0;
               Self.Phase := Racing;
            end if;
            return;
         when Racing =>
            Self.Time_Left := Self.Time_Left - TICK;
            if Self.Time_Left <= 0.0 then
               Self.Time_Left := 0.0;
               Self.Phase := Time_Up;
            end if;
         when Finished | Time_Up =>
            null;
      end case;
      Self.Clock := Self.Clock + TICK;
      Find_Drafts (Self);
      for Index in Car_Index loop
         declare
            C : Car renames Self.Cars (Index);
         begin
            C.Main_Index := Nearest (Self.World.all, Main, C.Position.X, C.Position.Z, C.Main_Index, 8);
            --  A detour can skip far more of the main road than the window: off it, search all of it.
            if Flat_Distance (C.Position, Point (Self.World.all, Main, C.Main_Index)) > Width (Main) then
               C.Main_Index := Nearest (Self.World.all, Main, C.Position.X, C.Position.Z, C.Main_Index, 0);
            end if;
            declare
               B    : constant Vec3 := Under_Bridge (Self.World.all);
               Near : constant Boolean := Flat_Distance (C.Position, B) < Width (Main) / 2.0;
            begin
               if Near and then not C.At_Bridge then
                  if C.Position.Y > B.Y + 5.5 then
                     Self.Over := Self.Over + 1;
                  elsif C.Position.Y < B.Y + 1.5 then
                     Self.Under := Self.Under + 1;
                  else
                     Self.Strays := Self.Strays + 1;
                  end if;
               end if;
               C.At_Bridge := Near;
            end;
            if Index /= PLAYER or else Self.Autopilot or else Self.Phase /= Racing then
               Drive (Self, Index);
               if Index = PLAYER and then Self.Phase = Time_Up then
                  C.Throttle := 0.0;  --  Out of time: the car rolls to a stop.
               end if;
               if Index /= PLAYER or else (Self.Autopilot and then Self.Phase /= Time_Up) then
                  Watch (Self, Index, TICK);
               end if;
            end if;
            Move (Self, Index, TICK);
         end;
      end loop;
      for Index in Car_Index loop
         Collide (Self, Index);
      end loop;
      for C of Self.Cars loop
         declare
            Ahead : constant Vec3 := Along_Ground (C.Heading, C.Up);
         begin
            Loose_Bodies.Hit (Self.Loose.all, C.Position, Cross (C.Up, Ahead), C.Up, Ahead, C.Velocity);
         end;
      end loop;
      Loose_Bodies.Step (Self.World.all, Self.Loose.all, TICK);
      for Index in Car_Index loop
         Pass_Gates (Self, Index);
      end loop;
      Rank (Self);
   end Substep;

   procedure Step (Self : in out Race; Dt : Float) is
   begin
      Self.Pending := Float'Min (Self.Pending + Dt, 0.25);
      while Self.Pending >= TICK loop
         Substep (Self);
         Self.Pending := Self.Pending - TICK;
      end loop;
   end Step;

   ---------------------------------------------------------------------------------------------------------------

   --  The next model in the same class, after the last the first again.
   function Next_In_Class (After : Model) return Model is
      Result : Model := After;
   begin
      loop
         Result := (if Result = Model'Last then Model'First else Model'Succ (Result));
         exit when CLASS_OF (Result) = CLASS_OF (After);
      end loop;
      return Result;
   end Next_In_Class;

   function New_Race
     (World  : Track_World.World_Access;
      Seed   : Interfaces.Unsigned_32;
      Laps   : Positive;
      Driven : Model := Sedan)
      return Race_Access
   is
      use type Interfaces.Unsigned_32;
      Self  : constant Race_Access := new Race;
      Count : constant Natural := Samples (World.all, Main);
   begin
      Self.World := World;
      Self.Seed := (if Seed = 0 then 1 else Seed);
      Self.Laps := Laps;
      Self.Time_Left := START_CLOCK;
      Self.Loose := new Loose_Bodies.Body_Array'
        ([for I in 0 .. Loose_Count (World.all) - 1 => Loose_Bodies.Placed (Get_Loose (World.all, I))]);
      --  Two by two behind the line, the player at the back.
      for Index in Car_Index loop
         declare
            Slot : constant Natural := CARS - 1 - Natural (Index);
            I    : constant Natural := Count - 3 - (Slot / 2) * 4;
            P    : constant Vec3 := Point (World.all, Main, I);
            T    : constant Vec3 := Tangent (World.all, Main, I);
            Off  : constant Float := (if Slot mod 2 = 0 then 3.2 else -3.2);
            C    : Car renames Self.Cars (Index);
         begin
            C.Main_Index := I;
            C.Kind := (if Index = PLAYER then Driven else Next_In_Class (Self.Cars (Index - 1).Kind));
            C.Stats := STATS_OF (C.Kind);
            C.Stats.Engine := C.Stats.Engine * TALENT (Index);
            C.Stats.Top_Speed := C.Stats.Top_Speed * TALENT (Index);
            C.Stats.Grip := C.Stats.Grip * TALENT (Index);
            C.Cruise := Cruise_Speed (C.Kind) * TALENT (Index);
            C.Skill := (if Index = PLAYER then 0.97 else 0.955 + 0.006 * Float (Index) + 0.01 * Next (Self.Seed));
            C.Shortcut_Odds := (if Index = PLAYER then 1.0 else 0.55 + 0.4 * Next (Self.Seed));
            C.Lane := (if Index = PLAYER then 0.0 else 0.7 * Next (Self.Seed) - 0.35);
            C.Apex := 0.25 + 0.55 * Next (Self.Seed);
            C.Weave_Phase := 2.0 * Pi * Next (Self.Seed);
            C.Weave_Rate := 0.004 + 0.012 * Next (Self.Seed);
            C.Aggression := (if Index = PLAYER then 0.5 else 0.3 + 0.7 * Next (Self.Seed));
            Put_On_Road (Self.all, Index, P.X + Off * T.Z, P.Z - Off * T.X, Heading_Of (T));
         end;
      end loop;
      Rank (Self.all);
      return Self;
   end New_Race;

   procedure Free (Item : in out Race_Access) is
      procedure Release is new Ada.Unchecked_Deallocation (Race, Race_Access);
      procedure Release is new Ada.Unchecked_Deallocation (Loose_Bodies.Body_Array, Loose_Access);
   begin
      if Item /= null then
         Release (Item.Loose);
      end if;
      Release (Item);
   end Free;

   procedure Set_Controls (Self : in out Race; Throttle, Steer : Float; Handbrake : Boolean) is
      C : Car renames Self.Cars (PLAYER);
   begin
      if not Self.Autopilot and then Self.Phase = Racing then
         C.Throttle := Clamp (Throttle, -1.0, 1.0);
         C.Steer := Clamp (Steer, -1.0, 1.0);
         C.Handbrake := Handbrake;
      end if;
   end Set_Controls;

   procedure Set_Autopilot (Self : in out Race; On : Boolean) is
   begin
      Self.Autopilot := On;
      if On then
         Self.Cars (PLAYER).Path_Index := Self.Cars (PLAYER).Main_Index;
         Self.Cars (PLAYER).Path := Main;
      end if;
   end Set_Autopilot;

   function Current_Phase (Self : Race) return Phase is (Self.Phase);
   function Countdown_Left (Self : Race) return Float is (Self.Countdown);
   function Race_Time (Self : Race) return Float is (Self.Clock);
   function Time_Left (Self : Race) return Float is (Self.Time_Left);
   function Laps (Self : Race) return Positive is (Self.Laps);
   function All_Finished (Self : Race) return Boolean is (Self.Finishers = CARS);

   function Model_Of (Self : Race; Car : Car_Index) return Model is (Self.Cars (Car).Kind);
   function Position (Self : Race; Car : Car_Index) return Vec3 is (Self.Cars (Car).Position);
   function Heading (Self : Race; Car : Car_Index) return Float is (Self.Cars (Car).Heading);
   function Up (Self : Race; Car : Car_Index) return Vec3 is (Self.Cars (Car).Up);
   function Forward (Self : Race; Car : Car_Index) return Vec3 is
     (Along_Ground (Self.Cars (Car).Heading, Self.Cars (Car).Up));
   function Speed (Self : Race; Car : Car_Index) return Float is (Length (Self.Cars (Car).Velocity));
   function Steer_Angle (Self : Race; Car : Car_Index) return Float is (-0.45 * Self.Cars (Car).Steer);
   function Wheel_Turn (Self : Race; Car : Car_Index) return Float is (Self.Cars (Car).Wheel_Turn);
   function Drift (Self : Race; Car : Car_Index) return Float is (Self.Cars (Car).Drift);
   function Airborne (Self : Race; Car : Car_Index) return Boolean is (not Self.Cars (Car).Grounded);
   function Gates_Passed (Self : Race; Car : Car_Index) return Natural is (Self.Cars (Car).Gates_Passed);
   function Next_Gate (Self : Race; Car : Car_Index) return Natural is (Self.Cars (Car).Gates_Passed mod GATES);
   function Lap (Self : Race; Car : Car_Index) return Positive is (Lap_Of (Self, Self.Cars (Car)));
   function Place (Self : Race; Car : Car_Index) return Positive is (Self.Cars (Car).Place);
   function Finished (Self : Race; Car : Car_Index) return Boolean is (Self.Cars (Car).Finished);
   function Finish_Time (Self : Race; Car : Car_Index) return Float is (Self.Cars (Car).Finish_Time);
   function Odometer (Self : Race; Car : Car_Index) return Float is (Self.Cars (Car).Odometer);
   function On_Shortcut (Self : Race; Car : Car_Index) return Boolean is
     (Nearest_Road (Self.World.all, Self.Cars (Car).Position.X, Self.Cars (Car).Position.Z) /= Main
      and then Road_Edge (Self.World.all, Self.Cars (Car).Position.X, Self.Cars (Car).Position.Z) < 0.5);

   function Wrong_Way (Self : Race; Car : Car_Index) return Boolean is
      C : Race_Simulation.Car renames Self.Cars (Car);
      T : constant Vec3 := Tangent (Self.World.all, Main, C.Main_Index);
   begin
      --  Only on the main road: beside a detour, the main road nearest may be a stretch run the other way.
      return C.Grounded and then Length (C.Velocity) > 4.0 and then not On_Shortcut (Self, Car)
        and then Flat_Distance (C.Position, Point (Self.World.all, Main, C.Main_Index)) < Width (Main)
        and then Dot (Unit (C.Velocity), T) < -0.5;
   end Wrong_Way;

   function Loose_Item (Self : Race; Number : Natural) return Loose_Bodies.Loose_Body is (Self.Loose (Number));

   procedure Take_Moved (Self : in out Race; Number : Natural; Moved : out Boolean) is
   begin
      Moved := Self.Loose (Number).Moved;
      Self.Loose (Number).Moved := False;
   end Take_Moved;

   function Longest_Flight (Self : Race) return Float is (Self.Flight);
   function Longest_Drift (Self : Race) return Float is (Self.Widest);
   function Shortcuts_Taken (Self : Race) return Natural is (Self.Shortcuts);
   function Underpasses_Taken (Self : Race) return Natural is (Self.Unders);
   function Jumps_Made (Self : Race) return Natural is (Self.Jumps);
   function Jumps_Missed (Self : Race) return Natural is (Self.Misses);
   function Bridge_Over (Self : Race) return Natural is (Self.Over);
   function Bridge_Under (Self : Race) return Natural is (Self.Under);
   function Bridge_Strays (Self : Race) return Natural is (Self.Strays);
   function Rescues (Self : Race) return Natural is (Self.Rescues);

end Race_Simulation;
