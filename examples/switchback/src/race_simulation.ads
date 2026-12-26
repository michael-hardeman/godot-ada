with Interfaces;
with Track_World;

--  A race of six cars over a Track_World: arcade physics on the smooth ground (gravity, grip, drifting, flight
--  over crests, collisions with scenery and each other), CPU drivers that follow the road and sometimes take the
--  shortcut, checkpoint gates in order, laps, places, and a clock the player keeps topping up at each gate.
--  It steps in fixed substeps of 1/120 s whatever the frame rate, so a race goes the same at any rate. No Godot.
package Race_Simulation is

   CARS   : constant := 6;
   PLAYER : constant := 0;

   type Car_Index is range 0 .. CARS - 1;

   type Race is private;
   type Race_Access is access Race;

   --  A race over World (which must outlive it), started with a countdown. The seed sets the CPU drivers' choices.
   function New_Race
     (World : Track_World.World_Access;
      Seed  : Interfaces.Unsigned_32;
      Laps  : Positive)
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

   type Phase is (Countdown, Racing, Finished, Time_Up);

   function Current_Phase (Self : Race) return Phase;
   function Countdown_Left (Self : Race) return Float;
   function Race_Time (Self : Race) return Float;
   function Time_Left (Self : Race) return Float;  --  The player's clock.
   function Laps (Self : Race) return Positive;
   function All_Finished (Self : Race) return Boolean;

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
   function On_Shortcut (Self : Race; Car : Car_Index) return Boolean;

   --  For the self-test: over the race so far, the longest time any car spent in the air, the longest any car
   --  slid well sideways on the road at speed, how many times a car drove the whole shortcut, and how many times a
   --  stuck car was put back.
   function Longest_Flight (Self : Race) return Float;
   function Longest_Drift (Self : Race) return Float;
   function Shortcuts_Taken (Self : Race) return Natural;
   function Rescues (Self : Race) return Natural;

private

   type Car is record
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
      Decided_Lap  : Integer := -1;  --  The lap whose shortcut choice is made,
      Wants_Cut    : Boolean := False;  --  and that choice.
      Stuck_Time   : Float := 0.0;
      Lost_Time    : Float := 0.0;
   end record;

   type Car_Array is array (Car_Index) of Car;

   type Race is record
      World       : Track_World.World_Access;
      Cars        : Car_Array;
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
      Rescues     : Natural := 0;
   end record;

end Race_Simulation;
