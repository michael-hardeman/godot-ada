with Ada.Numerics.Elementary_Functions;
with Ada.Unchecked_Deallocation;

package body Race_Simulation is

   use Ada.Numerics.Elementary_Functions;
   use Track_World;

   Pi : constant := Ada.Numerics.Pi;

   TICK     : constant := 1.0 / 120.0;
   GRAVITY     : constant := 16.0;   --  Heavier than Earth's: arcade cars come down quick.
   TOP_SPEED   : constant := 52.0;   --  The engine's pull falls to nothing here; drag stops it near 41 m/s.
   ENGINE      : constant := 15.0;
   BRAKES      : constant := 28.0;
   REVERSE_TOP : constant := 10.0;
   ROLLING     : constant := 0.05;
   AERO        : constant := 0.0006;
   GRASS_DRAG  : constant := 0.9;
   STEER_RATE  : constant := 2.3;
   ROAD_GRIP        : constant := 8.0;    --  How fast sideways sliding dies away, per second.
   SLIDE_GRIP  : constant := 1.0;    --  ... with the handbrake on.
   AIR_STEER   : constant := 0.8;
   CAR_RADIUS  : constant := 1.7;
   START_CLOCK : constant := 8.0;
   GATE_PACE   : constant := 21.0;   --  Each gate adds the time to reach the next at this many metres a second.

   function "+" (A, B : Vec3) return Vec3 is ((A.X + B.X, A.Y + B.Y, A.Z + B.Z));
   function "-" (A, B : Vec3) return Vec3 is ((A.X - B.X, A.Y - B.Y, A.Z - B.Z));
   function "*" (S : Float; A : Vec3) return Vec3 is ((S * A.X, S * A.Y, S * A.Z));
   function Dot (A, B : Vec3) return Float is (A.X * B.X + A.Y * B.Y + A.Z * B.Z);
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
      C.Position := (X, Height (Self.World.all, X, Z), Z);
      C.Velocity := (0.0, 0.0, 0.0);
      C.Heading := Heading;
      C.Up := Normal (Self.World.all, X, Z);
      C.Grounded := True;
      C.Air_Time := 0.0;
      C.Stuck_Time := 0.0;
      C.Lost_Time := 0.0;
      C.Main_Index := Nearest (Self.World.all, Main, X, Z, C.Main_Index, 0);
      C.Path := Main;
      C.Path_Index := C.Main_Index;
      C.Prev_Side := Gate_Side (Self, C);
   end Put_On_Road;

   procedure Reset_Car (Self : in out Race; Car : Car_Index) is
      C : Race_Simulation.Car renames Self.Cars (Car);
      I : constant Natural := Nearest (Self.World.all, Main, C.Position.X, C.Position.Z, 0, 0);
      P : constant Vec3 := Point (Self.World.all, Main, I);
   begin
      C.Main_Index := I;
      Put_On_Road (Self, Car, P.X, P.Z, Heading_Of (Tangent (Self.World.all, Main, I)));
   end Reset_Car;

   procedure Place_Car (Self : in out Race; Car : Car_Index; X, Z, Heading : Float) is
   begin
      Put_On_Road (Self, Car, X, Z, Heading);
   end Place_Car;

   --  The point K samples ahead of Index on Path; past the shortcut's end, on along the main road.
   function Ahead (Self : Race; Path : Path_Kind; Index : Natural; K : Natural) return Vec3 is
      W : World renames Self.World.all;
   begin
      if Path = Main then
         return Point (W, Main, (Index + K) mod Samples (W, Main));
      elsif Index + K < Samples (W, Shortcut) then
         return Point (W, Shortcut, Index + K);
      else
         return Point (W, Main, (Branch_To (W) + Index + K - (Samples (W, Shortcut) - 1)) mod Samples (W, Main));
      end if;
   end Ahead;

   --  A CPU driver: aim at a point ahead on its road, slow for the bends, pull the handbrake through the
   --  sharp ones, and take the shortcut on the laps it chooses to.
   procedure Drive (Self : in out Race; Index : Car_Index) is
      W     : World renames Self.World.all;
      C     : Car renames Self.Cars (Index);
      V     : constant Float := Length (C.Velocity);
      Lap   : constant Positive := Lap_Of (Self, C);
   begin
      C.Path_Index := Nearest (W, C.Path, C.Position.X, C.Position.Z, C.Path_Index, 8);
      if C.Path = Main then
         if C.Decided_Lap /= Lap and then C.Path_Index + 40 >= Branch_From (W) and then C.Path_Index < Branch_From (W)
         then
            C.Decided_Lap := Lap;
            C.Wants_Cut := Next (Self.Seed) < C.Shortcut_Odds;
         end if;
         if C.Wants_Cut and then C.Decided_Lap = Lap and then C.Path_Index + 1 >= Branch_From (W)
           and then C.Path_Index <= Branch_From (W) + 2
         then
            C.Path := Shortcut;
            C.Path_Index := 0;
            C.Wants_Cut := False;
         end if;
      elsif C.Path_Index + 2 >= Samples (W, Shortcut) then
         C.Path := Main;
         C.Path_Index := Nearest (W, Main, C.Position.X, C.Position.Z, Branch_To (W), 10);
         Self.Shortcuts := Self.Shortcuts + 1;
      end if;

      declare
         Spacing_M : constant Float := Spacing (W, C.Path);
         Look      : constant Natural := Natural ((7.0 + 0.5 * V) / Spacing_M);
         Target    : constant Vec3 := Ahead (Self, C.Path, C.Path_Index, Look);
         Error     : constant Float := Wrap (Heading_Of (Target - C.Position) - C.Heading);
         Near_A    : constant Vec3 := Ahead (Self, C.Path, C.Path_Index, 2);
         Near_B    : constant Vec3 := Ahead (Self, C.Path, C.Path_Index, 6);
         Far_A     : constant Vec3 := Ahead (Self, C.Path, C.Path_Index, Look + 6);
         Far_B     : constant Vec3 := Ahead (Self, C.Path, C.Path_Index, Look + 12);
         Bend      : constant Float := abs Wrap (Heading_Of (Far_B - Far_A) - Heading_Of (Near_B - Near_A));
         Lead      : constant Float := Progress (Self, C) - Progress (Self, Self.Cars (PLAYER));
         Pace      : constant Float :=
           (if Index = PLAYER then C.Skill else C.Skill * (1.0 - Clamp (Lead / 2_500.0, -0.06, 0.08)));
         Wanted    : constant Float := 41.0 * Pace * (1.0 - 0.55 * Clamp (Bend / 1.3, 0.0, 1.0));
      begin
         C.Steer := Clamp (-2.4 * Error, -1.0, 1.0);
         C.Throttle := (if V < Wanted then 1.0 elsif V > Wanted + 5.0 then -0.7 else 0.1);
         C.Handbrake := abs Error > 0.5 and then V > 20.0;
      end;
   end Drive;

   --  Bump off scenery and other cars: push apart, and lose the speed into each other.
   procedure Collide (Self : in out Race; Index : Car_Index) is
      W : World renames Self.World.all;
      C : Car renames Self.Cars (Index);
   begin
      for K in 0 .. Props (W) - 1 loop
         declare
            P : constant Prop := Get_Prop (W, K);
         begin
            if P.Radius > 0.0 and then abs (P.Position.X - C.Position.X) < P.Radius + CAR_RADIUS
              and then abs (P.Position.Z - C.Position.Z) < P.Radius + CAR_RADIUS and then C.Position.Y < P.Top
            then
               declare
                  D    : constant Vec3 := (C.Position.X - P.Position.X, 0.0, C.Position.Z - P.Position.Z);
                  Dist : constant Float := Length (D);
                  N    : constant Vec3 := Unit (D, (1.0, 0.0, 0.0));
                  Into : constant Float := Dot (C.Velocity, N);
               begin
                  if Dist < P.Radius + CAR_RADIUS then
                     C.Position := C.Position + (P.Radius + CAR_RADIUS - Dist) * N;
                     if Into < 0.0 then
                        C.Velocity := C.Velocity - 1.4 * Into * N;
                        C.Velocity := 0.7 * C.Velocity;
                     end if;
                  end if;
               end;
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
            N       : constant Vec3 := Normal (W, C.Position.X, C.Position.Z);
            F       : constant Vec3 := Along_Ground (C.Heading, N);
            S       : constant Vec3 := Unit ((F.Z * N.Y - F.Y * N.Z, F.X * N.Z - F.Z * N.X, F.Y * N.X - F.X * N.Y));
            Edge    : constant Float := Road_Edge (W, C.Position.X, C.Position.Z);
            On_Road : constant Boolean := Edge < 0.5;
            Dirt    : constant Boolean := On_Road and then Nearest_Road (W, C.Position.X, C.Position.Z) = Shortcut;
            Top     : constant Float := (if not On_Road then 0.6 elsif Dirt then 0.93 else 1.0) * TOP_SPEED;
            Forward : constant Float := Dot (C.Velocity, F);
            Side    : constant Float := Dot (C.Velocity, S);
            Speed   : constant Float := Length (C.Velocity);
            Push    : Float := 0.0;
            Grip    : Float := (if not On_Road then 4.5 elsif Dirt then 5.5 else ROAD_GRIP);
            Turn    : Float;
         begin
            --  Engine and brakes along the car.
            if C.Throttle > 0.0 then
               Push := (if Forward < -0.5 then BRAKES * C.Throttle
                        else ENGINE * C.Throttle * Float'Max (0.0, 1.0 - Forward / Top));
            elsif C.Throttle < 0.0 then
               Push := (if Forward > 0.5 then BRAKES * C.Throttle
                        else 0.5 * ENGINE * C.Throttle * Float'Max (0.0, 1.0 + Forward / REVERSE_TOP));
            end if;
            C.Velocity := C.Velocity + (Push * Dt) * F;
            C.Velocity := (1.0 - (ROLLING + AERO * Speed + (if On_Road then 0.0 else GRASS_DRAG)) * Dt) * C.Velocity;

            --  Grip kills the slide; the handbrake and a hard turn at speed let it run.
            if C.Handbrake then
               Grip := SLIDE_GRIP;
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

            Turn := STEER_RATE * Clamp (abs Forward / 6.0, 0.0, 1.0) / (1.0 + abs Forward / 30.0)
              * (if C.Handbrake then 1.5 else 1.0);
            C.Heading := C.Heading - C.Steer * Turn * Dt * (if Forward >= 0.0 then 1.0 else -1.0);

            C.Velocity.Y := C.Velocity.Y - GRAVITY * Dt;
            C.Position := C.Position + Dt * C.Velocity;
            C.Up := Unit (C.Up + (1.0 - Exp (-12.0 * Dt)) * (N - C.Up), N);
         end;
         declare
            Ground : constant Float := Height (W, C.Position.X, C.Position.Z);
         begin
            if C.Position.Y > Ground then
               --  The ground fell away faster than gravity could follow: flying.
               C.Grounded := False;
               C.Air_Time := 0.0;
            else
               C.Position.Y := Ground;
               declare
                  N    : constant Vec3 := Normal (W, C.Position.X, C.Position.Z);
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
            Ground : constant Float := Height (W, C.Position.X, C.Position.Z);
         begin
            if C.Position.Y <= Ground then
               declare
                  N    : constant Vec3 := Normal (W, C.Position.X, C.Position.Z);
                  Into : constant Float := Dot (C.Velocity, N);
               begin
                  C.Position.Y := Ground;
                  if Into < 0.0 then
                     C.Velocity := C.Velocity - Into * N;
                     if Into < -14.0 then
                        C.Velocity := 0.8 * C.Velocity;  --  A hard landing.
                     end if;
                  end if;
               end;
               C.Grounded := True;
               Self.Flight := Float'Max (Self.Flight, C.Air_Time);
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
      for Index in Car_Index loop
         declare
            C : Car renames Self.Cars (Index);
         begin
            C.Main_Index := Nearest (Self.World.all, Main, C.Position.X, C.Position.Z, C.Main_Index, 8);
            if Index /= PLAYER or else Self.Autopilot or else Self.Phase /= Racing then
               Drive (Self, Index);
               if Index = PLAYER and then Self.Phase = Time_Up then
                  C.Throttle := 0.0;  --  Out of time: the car rolls to a stop.
               end if;
               if Index /= PLAYER or else Self.Autopilot then
                  Watch (Self, Index, TICK);
               end if;
            end if;
            Move (Self, Index, TICK);
         end;
      end loop;
      for Index in Car_Index loop
         Collide (Self, Index);
      end loop;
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

   function New_Race
     (World : Track_World.World_Access;
      Seed  : Interfaces.Unsigned_32;
      Laps  : Positive)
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
            C.Skill := (if Index = PLAYER then 0.97 else 0.86 + 0.025 * Float (Index) + 0.02 * Next (Self.Seed));
            C.Shortcut_Odds := (if Index = PLAYER then 1.0 else 0.25 + 0.5 * Next (Self.Seed));
            Put_On_Road (Self.all, Index, P.X + Off * T.Z, P.Z - Off * T.X, Heading_Of (T));
         end;
      end loop;
      Rank (Self.all);
      return Self;
   end New_Race;

   procedure Free (Item : in out Race_Access) is
      procedure Release is new Ada.Unchecked_Deallocation (Race, Race_Access);
   begin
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
     (Nearest_Road (Self.World.all, Self.Cars (Car).Position.X, Self.Cars (Car).Position.Z) = Shortcut
      and then Road_Edge (Self.World.all, Self.Cars (Car).Position.X, Self.Cars (Car).Position.Z) < 0.5);

   function Wrong_Way (Self : Race; Car : Car_Index) return Boolean is
      C : Race_Simulation.Car renames Self.Cars (Car);
      T : constant Vec3 := Tangent (Self.World.all, Main, C.Main_Index);
   begin
      return C.Grounded and then Length (C.Velocity) > 4.0 and then not On_Shortcut (Self, Car)
        and then Dot (Unit (C.Velocity), T) < -0.5;
   end Wrong_Way;

   function Longest_Flight (Self : Race) return Float is (Self.Flight);
   function Longest_Drift (Self : Race) return Float is (Self.Widest);
   function Shortcuts_Taken (Self : Race) return Natural is (Self.Shortcuts);
   function Rescues (Self : Race) return Natural is (Self.Rescues);

end Race_Simulation;
