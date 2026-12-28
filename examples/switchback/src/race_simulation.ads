with Interfaces;
with Loose_Bodies;
with Track_World;

--  A race of six cars over a Track_World: arcade physics on the smooth ground (gravity, grip, drifting, flight
--  over crests, collisions with scenery, each other and things to knock about), CPU drivers that follow the road and
--  sometimes take a shortcut, checkpoint gates in order, laps, places, and a clock the player keeps topping up at each
--  gate. It steps in fixed substeps of 1/120 s whatever the frame rate, so a race goes the same at any rate. No Godot.
package Race_Simulation is

   CARS   : constant := 6;
   PLAYER : constant := 0;

   type Car_Index is range 0 .. CARS - 1;

   type Race is private;
   type Race_Access is access Race;

   --  The cars to choose from, each with its own strengths, as multiples of a balanced car (the Sedan's): the
   --  engine's pull (acceleration), the speed it pulls to, the brakes, the tyres' grip (how fast a slide dies
   --  away, and how hard it can corner), and how quickly it turns in.
   type Model is (Hatchback, Sedan, Racer, Future, SUV, Van);

   type Stats is record
      Engine    : Float;
      Top_Speed : Float;
      Brakes    : Float;
      Grip      : Float;
      Steering  : Float;
   end record;

   STATS_OF : constant array (Model) of Stats :=
     [Hatchback => (Engine => 1.35, Top_Speed => 0.86, Brakes => 1.05, Grip => 1.15, Steering => 1.2),
      Sedan     => (Engine => 1.0, Top_Speed => 1.0, Brakes => 1.0, Grip => 1.0, Steering => 1.0),
      Racer     => (Engine => 1.05, Top_Speed => 1.13, Brakes => 0.8, Grip => 1.1, Steering => 0.95),
      Future    => (Engine => 1.2, Top_Speed => 1.15, Brakes => 0.9, Grip => 0.85, Steering => 1.05),
      SUV       => (Engine => 0.85, Top_Speed => 0.97, Brakes => 1.45, Grip => 0.9, Steering => 0.8),
      Van       => (Engine => 0.9, Top_Speed => 0.93, Brakes => 1.15, Grip => 0.95, Steering => 0.9)];

   --  Cars race only against their own class: A is the fastest, C the slowest.
   type Class is (Class_A, Class_B, Class_C);

   CLASS_OF : constant array (Model) of Class :=
     [Racer | Future => Class_A, Hatchback | Sedan => Class_B, SUV | Van => Class_C];

   --  The CPU drivers are the same five in every race, some a little better than others: car 5, on pole, is the best,
   --  and car 1 the worst. Each has its car's engine, top speed and grip multiplied by this, too little to see on the
   --  road, but enough that they mostly finish in that order.
   TALENT : constant array (Car_Index) of Float := [0 => 1.0, 1 => 0.98, 2 => 0.99, 3 => 1.0, 4 => 1.01, 5 => 1.02];

   --  The speed a car of Model settles at, flat out on the road, in metres a second.
   function Cruise_Speed (Of_Model : Model) return Float;

   --  A race over World (which must outlive it), started with a countdown, the player in a car of model Driven. The
   --  seed sets the CPU drivers' lines, pace and choices; the grid
   --  takes turns through the models of Driven's class, starting with Driven.
   function New_Race
     (World  : Track_World.World_Access;
      Seed   : Interfaces.Unsigned_32;
      Laps   : Positive;
      Driven : Model := Sedan)
      return Race_Access;
   procedure Free (Item : in out Race_Access);

   --  The player's driving: Throttle from -1 (brake, then reverse) to 1, Steer from -1 (left) to 1 (right), and
   --  the handbrake, which lets the back step out into a drift.
   procedure Set_Controls (Self : in out Race; Throttle, Steer : Float; Handbrake : Boolean);
   --  Let a CPU driver drive the player's car.
   procedure Set_Autopilot (Self : in out Race; On : Boolean);

   procedure Step (Self : in out Race; Dt : Float);

   --  Put a car back on the road nearest it, facing the way of the race, stopped.
   procedure Reset_Car (Self : in out Race; Car : Car_Index);
   --  Put a car at (X, Z) on the ground, facing Heading (radians, 0 is +Z, turning left as it grows), stopped.
   procedure Place_Car (Self : in out Race; Car : Car_Index; X, Z, Heading : Float);
   --  Car at rest in the air at Position, to fall from there: for tests.
   procedure Drop_Car (Self : in out Race; Car : Car_Index; Position : Track_World.Vec3);

   type Phase is (Countdown, Racing, Finished, Time_Up);

   function Current_Phase (Self : Race) return Phase;
   function Countdown_Left (Self : Race) return Float;
   function Race_Time (Self : Race) return Float;
   function Time_Left (Self : Race) return Float;  --  The player's clock.
   function Laps (Self : Race) return Positive;
   function All_Finished (Self : Race) return Boolean;

   function Model_Of (Self : Race; Car : Car_Index) return Model;
   function Position (Self : Race; Car : Car_Index) return Track_World.Vec3;
   function Heading (Self : Race; Car : Car_Index) return Float;
   --  The car's body axes: Forward and Up follow the ground under it, and ease level in the air.
   function Forward (Self : Race; Car : Car_Index) return Track_World.Vec3;
   function Up (Self : Race; Car : Car_Index) return Track_World.Vec3;
   function Speed (Self : Race; Car : Car_Index) return Float;  --  Metres a second.
   function Steer_Angle (Self : Race; Car : Car_Index) return Float;
   function Wheel_Turn (Self : Race; Car : Car_Index) return Float;  --  Radians the wheels have rolled.
   function Drift (Self : Race; Car : Car_Index) return Float;  --  How sideways it slides, 0 to 1.
   function Airborne (Self : Race; Car : Car_Index) return Boolean;
   function Gates_Passed (Self : Race; Car : Car_Index) return Natural;  --  In order, since the start.
   function Next_Gate (Self : Race; Car : Car_Index) return Natural;
   function Lap (Self : Race; Car : Car_Index) return Positive;  --  The lap it is on.
   function Place (Self : Race; Car : Car_Index) return Positive;
   function Finished (Self : Race; Car : Car_Index) return Boolean;
   function Finish_Time (Self : Race; Car : Car_Index) return Float;
   function Wrong_Way (Self : Race; Car : Car_Index) return Boolean;
   function Odometer (Self : Race; Car : Car_Index) return Float;  --  Metres driven.
   function On_Shortcut (Self : Race; Car : Car_Index) return Boolean;  --  On either detour.

   --  The things to knock about, numbered from 0 as the world's (Track_World.Get_Loose), back in place each race.
   function Loose_Item (Self : Race; Number : Natural) return Loose_Bodies.Loose_Body;
   --  Whether it moved since this was last asked.
   procedure Take_Moved (Self : in out Race; Number : Natural; Moved : out Boolean);

   --  For the self-test: over the race so far, the longest time any car spent in the air, the longest any car
   --  slid well sideways on the road at speed, how many times a CPU driver took the dirt shortcut and the
   --  underpass, and how many times a stuck car was put back.
   function Longest_Flight (Self : Race) return Float;
   function Longest_Drift (Self : Race) return Float;
   function Shortcuts_Taken (Self : Race) return Natural;
   function Underpasses_Taken (Self : Race) return Natural;
   function Rescues (Self : Race) return Natural;
   --  How many times a car landed past the downtown jump's gap, and how many times one came down in it.
   function Jumps_Made (Self : Race) return Natural;
   function Jumps_Missed (Self : Race) return Natural;
   --  How many times a car came by the middle of the bridge on its deck (or above it), on the underpass's road
   --  under it, and anywhere else, such as fallen through the deck.
   function Bridge_Over (Self : Race) return Natural;
   function Bridge_Under (Self : Race) return Natural;
   function Bridge_Strays (Self : Race) return Natural;

private

   type Detour_Laps is array (Track_World.Detour) of Integer;
   type Detour_Choices is array (Track_World.Detour) of Boolean;

   type Car is record
      Kind         : Model := Sedan;
      Stats        : Race_Simulation.Stats := STATS_OF (Sedan);
      Cruise       : Float := 41.0;
      Draft        : Boolean := False;  --  In another car's slipstream.
      Position     : Track_World.Vec3;
      Velocity     : Track_World.Vec3;
      Heading      : Float := 0.0;
      Up           : Track_World.Vec3 := (0.0, 1.0, 0.0);
      Grounded     : Boolean := True;
      Air_Time     : Float := 0.0;
      Throttle     : Float := 0.0;
      Steer        : Float := 0.0;
      Handbrake    : Boolean := False;
      Wheel_Turn   : Float := 0.0;
      Drift        : Float := 0.0;
      Slide_Time   : Float := 0.0;
      Odometer     : Float := 0.0;
      --  Progress.
      Gates_Passed : Natural := 0;
      Prev_Side    : Float := -1.0;
      Finished     : Boolean := False;
      Finish_Time  : Float := 0.0;
      Place        : Positive := 1;
      Main_Index   : Natural := 0;  --  Nearest main-road sample.
      --  The driver, for CPU cars and the autopilot.
      Path         : Track_World.Path_Kind := Track_World.Main;
      Path_Index   : Natural := 0;
      Skill        : Float := 0.9;
      Shortcut_Odds : Float := 0.5;
      Decided_Lap  : Detour_Laps := [others => -1];  --  The lap whose choice of each detour is made,
      Wants_Cut    : Detour_Choices := [others => False];  --  and that choice.
      Stuck_Time   : Float := 0.0;
      Lost_Time    : Float := 0.0;
      --  The driver's line: where across the road it likes to be (-1 right edge to 1 left edge), how much it
      --  cuts to the inside of a bend, a slow weave, and how hard it pushes (later lifting, closer passing).
      Lane         : Float := 0.0;
      Apex         : Float := 0.5;
      Weave_Phase  : Float := 0.0;
      Weave_Rate   : Float := 0.01;
      Aggression   : Float := 0.5;
      Offset       : Float := 0.0;  --  Metres left of the road's middle it steers for, eased.
      At_Bridge    : Boolean := False;  --  By the middle of the bridge.
   end record;

   type Car_Array is array (Car_Index) of Car;

   type Loose_Access is access Loose_Bodies.Body_Array;

   type Race is record
      World       : Track_World.World_Access;
      Cars        : Car_Array;
      Loose       : Loose_Access;
      Seed        : Interfaces.Unsigned_32 := 1;
      Laps        : Positive := 3;
      Phase       : Race_Simulation.Phase := Countdown;
      Countdown   : Float := 3.0;
      Clock       : Float := 0.0;
      Time_Left   : Float := 0.0;
      Pending     : Float := 0.0;
      Autopilot   : Boolean := False;
      Finishers   : Natural := 0;
      Flight      : Float := 0.0;
      Widest      : Float := 0.0;
      Shortcuts   : Natural := 0;
      Unders      : Natural := 0;
      Jumps       : Natural := 0;
      Misses      : Natural := 0;
      Over        : Natural := 0;
      Under       : Natural := 0;
      Strays      : Natural := 0;
      Rescues     : Natural := 0;
   end record;

end Race_Simulation;
