with Ada.Numerics.Elementary_Functions;
with Ada.Real_Time;
with Godot.Global_Scope;
with Godot.Object;
with Interfaces;
with Loose_Bodies;

package body Switchback.Race is

   use Godot;
   use Race_Simulation;
   use Track_World;

   subtype Vec3 is Track_World.Vec3;

   function To_Vector3 (Item : Vec3) return Vector3 is ((Item.X, Item.Y, Item.Z));

   function Cross (A, B : Vec3) return Vec3 is
     ((A.Y * B.Z - A.Z * B.Y, A.Z * B.X - A.X * B.Z, A.X * B.Y - A.Y * B.X));

   --  A transform whose local +X, +Y and +Z axes are Right, Up and Forward. Godot stores a Basis by rows, so
   --  each axis is spread down a column.
   function Transform (Right, Up, Forward, Origin : Vec3; Scale : Float := 1.0) return Transform3D is
     ((Basis  => (Row_X => (Scale * Right.X, Scale * Up.X, Scale * Forward.X),
                  Row_Y => (Scale * Right.Y, Scale * Up.Y, Scale * Forward.Y),
                  Row_Z => (Scale * Right.Z, Scale * Up.Z, Scale * Forward.Z)),
       Origin => To_Vector3 (Origin)));

   --  Upright, turned Yaw about Y (0 faces +Z).
   function Upright (Yaw : Float; Origin : Vec3; Scale : Float) return Transform3D is
      use Ada.Numerics.Elementary_Functions;
   begin
      return Transform ((Cos (Yaw), 0.0, -Sin (Yaw)), (0.0, 1.0, 0.0), (Sin (Yaw), 0.0, Cos (Yaw)), Origin, Scale);
   end Upright;

   procedure Ensure (Self : in out Race) is
   begin
      if Self.World = null then
         Self.World := New_World;
      end if;
      if Self.Game = null then
         Self.Game := New_Race (Self.World, 1, 3);
      end if;
   end Ensure;

   procedure Ready (Self : in out Race) is
   begin
      Ensure (Self);
   end Ready;

   procedure Notification (Self : in out Race; What : Integer) is
   begin
      if What = Object.NOTIFICATION_PREDELETE then
         Free (Self.Game);
         Free (Self.World);
      end if;
   end Notification;

   package Checkpoint_Signal is new Race_Class.Signal_2
     (Long_Long_Integer, Long_Float, "checkpoint", "gate", "time_left");
   package Lap_Signal is new Race_Class.Signal_1 (Long_Long_Integer, "lap_started", "lap");
   package Finished_Signal is new Race_Class.Signal_2 (Long_Long_Integer, Long_Float, "finished", "place", "time");
   package Time_Up_Signal is new Race_Class.Signal_0 ("time_up");

   --  Step Dt seconds and tell GDScript what the player did.
   procedure Advance (Self : in out Race; Dt : Long_Float) is
      use Ada.Real_Time;
      Start : constant Time := Clock;
   begin
      Ensure (Self);
      Step (Self.Game.all, Float (Dt));
      Self.Step_Usec := Long_Long_Integer (To_Duration (Clock - Start) * 1_000_000);
      declare
         Passed : constant Natural := Gates_Passed (Self.Game.all, PLAYER);
      begin
         if Passed > Self.Last_Gate then
            Self.Last_Gate := Passed;
            if Finished (Self.Game.all, PLAYER) then
               Finished_Signal.Emit (Self, Long_Long_Integer (Place (Self.Game.all, PLAYER)),
                                     Long_Float (Finish_Time (Self.Game.all, PLAYER)));
            else
               Checkpoint_Signal.Emit (Self, Long_Long_Integer ((Passed - 1) mod GATES),
                                       Long_Float (Time_Left (Self.Game.all)));
               if (Passed - 1) mod GATES = 0 then
                  Lap_Signal.Emit (Self, Long_Long_Integer (Lap (Self.Game.all, PLAYER)));
               end if;
            end if;
         end if;
      end;
      if Current_Phase (Self.Game.all) = Time_Up and then not Self.Was_Over then
         Self.Was_Over := True;
         Time_Up_Signal.Emit (Self);
      end if;
   end Advance;

   procedure Physics_Process (Self : in out Race; Delta_Value : Long_Float) is
   begin
      Advance (Self, Delta_Value);
   end Physics_Process;

   ---------------------------------------------------------------------------------------------------------------
   --  The race

   function Model_Of (Number : Long_Long_Integer) return Model is
     (Model'Val (Long_Long_Integer'Max (0, Long_Long_Integer'Min (Model'Pos (Model'Last), Number))));

   --  new_race (seed: int, laps: int, car: int): the player drives model number Car (see model_stats).
   procedure New_Race_Method (Self : in out Race; Seed, Laps, Car : Long_Long_Integer) is
   begin
      Ensure (Self);
      Free (Self.Game);
      Self.Game := New_Race (Self.World, Interfaces.Unsigned_32 (Seed mod 2 ** 32),
                             Positive (Long_Long_Integer'Max (1, Long_Long_Integer'Min (99, Laps))), Model_Of (Car));
      Self.Last_Gate := 0;
      Self.Was_Over := False;
   end New_Race_Method;

   package New_Race_Binding is new Race_Class.Procedure_3
     (Long_Long_Integer, Long_Long_Integer, Long_Long_Integer, New_Race_Method, "new_race", "seed", "laps", "car")
     with Unreferenced;

   --  model_stats (model: int) -> Dictionary: a car to choose, as multiples of the balanced Sedan's: engine,
   --  top_speed, brakes, grip, steering; cruise, the speed it settles at flat out (m/s); and class (int), 0 for A, 1
   --  for B, 2 for C. Models count from 0: hatchback, sedan, racer, future, SUV, van; models is how many.
   function Model_Stats (Self : in out Race; Number : Long_Long_Integer) return Dictionary is
      pragma Unreferenced (Self);
      Of_Model : constant Model := Model_Of (Number);
      St       : constant Stats := STATS_OF (Of_Model);
      Result   : Dictionary;

      procedure Put (Key : String; Value : Variant) is
         Added : constant Boolean := Set (Result, To_Variant (Key), Value);
      begin
         pragma Assert (Added);
      end Put;

      procedure Put (Key : String; Value : Float) is
      begin
         Put (Key, To_Variant (Long_Float (Value)));
      end Put;
   begin
      Put ("engine", St.Engine);
      Put ("top_speed", St.Top_Speed);
      Put ("brakes", St.Brakes);
      Put ("grip", St.Grip);
      Put ("steering", St.Steering);
      Put ("cruise", Cruise_Speed (Of_Model));
      Put ("class", To_Variant (Long_Long_Integer (Class'Pos (CLASS_OF (Of_Model)))));
      return Result;
   end Model_Stats;

   package Model_Stats_Binding is new Race_Class.Function_1
     (Long_Long_Integer, Dictionary, Model_Stats, "model_stats", "model") with Unreferenced;

   --  set_controls (throttle: float, steer: float, handbrake: bool)
   procedure Controls (Self : in out Race; Throttle, Steer : Long_Float; Handbrake : Boolean) is
   begin
      Ensure (Self);
      Set_Controls (Self.Game.all, Float (Throttle), Float (Steer), Handbrake);
   end Controls;

   package Controls_Binding is new Race_Class.Procedure_3
     (Long_Float, Long_Float, Boolean, Controls, "set_controls", "throttle", "steer", "handbrake") with Unreferenced;

   --  set_autopilot (on: bool)
   procedure Autopilot (Self : in out Race; On : Boolean) is
   begin
      Ensure (Self);
      Set_Autopilot (Self.Game.all, On);
   end Autopilot;

   package Autopilot_Binding is new Race_Class.Procedure_1 (Boolean, Autopilot, "set_autopilot", "on")
     with Unreferenced;

   --  step_race (dt: float): a step by hand, for the self-test, which races faster than real time.
   package Step_Binding is new Race_Class.Procedure_1 (Long_Float, Advance, "step_race", "dt") with Unreferenced;

   --  reset_player (): back on the road, after a spin into the trees.
   procedure Reset_Player (Self : in out Race) is
   begin
      Ensure (Self);
      Reset_Car (Self.Game.all, PLAYER);
   end Reset_Player;

   package Reset_Binding is new Race_Class.Procedure_0 (Reset_Player, "reset_player") with Unreferenced;

   function Car_Of (Number : Long_Long_Integer) return Car_Index is
     (Car_Index (Long_Long_Integer'Max (0, Long_Long_Integer'Min (CARS - 1, Number))));

   --  place_car (car: int, x: float, z: float, heading: float)
   procedure Place (Self : in out Race; Car : Long_Long_Integer; X, Z, Heading : Long_Float) is
   begin
      Ensure (Self);
      Place_Car (Self.Game.all, Car_Of (Car), Float (X), Float (Z), Float (Heading));
   end Place;

   package Place_Binding is new Race_Class.Procedure_4
     (Long_Long_Integer, Long_Float, Long_Float, Long_Float, Place, "place_car", "car", "x", "z", "heading")
     with Unreferenced;

   --  drop_car (car: int, position: Vector3): at rest in the air there, to fall; for tests.
   procedure Drop (Self : in out Race; Car : Long_Long_Integer; Position : Vector3) is
   begin
      Ensure (Self);
      Drop_Car (Self.Game.all, Car_Of (Car), (Position.X, Position.Y, Position.Z));
   end Drop;

   package Drop_Binding is new Race_Class.Procedure_2 (Long_Long_Integer, Vector3, Drop, "drop_car", "car", "position")
     with Unreferenced;

   ---------------------------------------------------------------------------------------------------------------
   --  The cars

   --  car_transform (car: int) -> Transform3D: the body on the ground, the model's +Z forward.
   function Car_Transform (Self : in out Race; Car : Long_Long_Integer) return Transform3D is
      C       : constant Car_Index := Car_Of (Car);
      Up      : Vec3;
      Forward : Vec3;
   begin
      Ensure (Self);
      Up := Race_Simulation.Up (Self.Game.all, C);
      Forward := Race_Simulation.Forward (Self.Game.all, C);
      return Transform (Cross (Up, Forward), Up, Forward, Position (Self.Game.all, C));
   end Car_Transform;

   package Car_Transform_Binding is new Race_Class.Function_1
     (Long_Long_Integer, Transform3D, Car_Transform, "car_transform", "car") with Unreferenced;

   function To_Long (X : Float) return Long_Float is (Long_Float (X));
   function To_Long (X : Natural) return Long_Long_Integer is (Long_Long_Integer (X));

   --  car_state (car: int) -> Dictionary: all the scene and the HUD show of a car, in one call rather than one
   --  each: transform (Transform3D), position (Vector3), speed, steer, wheel_turn, drift, heading, finish_time,
   --  odometer (float), place, lap, gates, model (int), airborne, finished (bool).
   function Car_State (Self : in out Race; Car : Long_Long_Integer) return Dictionary is
      C      : constant Car_Index := Car_Of (Car);
      Result : Dictionary;

      procedure Put (Key : String; Value : Variant) is
         Added : constant Boolean := Set (Result, To_Variant (Key), Value);
      begin
         pragma Assert (Added);
      end Put;

      function Long (X : Float) return Variant is (To_Variant (To_Long (X)));
      function Long (X : Natural) return Variant is (To_Variant (To_Long (X)));
   begin
      Put ("transform", To_Variant (Car_Transform (Self, Car)));
      declare
         Game : Race_Simulation.Race renames Self.Game.all;
      begin
         Put ("position", To_Variant (To_Vector3 (Position (Game, C))));
         Put ("speed", Long (Speed (Game, C)));
         Put ("steer", Long (Steer_Angle (Game, C)));
         Put ("wheel_turn", Long (Wheel_Turn (Game, C)));
         Put ("drift", Long (Drift (Game, C)));
         Put ("heading", Long (Heading (Game, C)));
         Put ("finish_time", Long (Finish_Time (Game, C)));
         Put ("odometer", Long (Odometer (Game, C)));
         Put ("place", Long (Natural (Place (Game, C))));
         Put ("lap", Long (Natural (Lap (Game, C))));
         Put ("gates", Long (Gates_Passed (Game, C)));
         Put ("airborne", To_Variant (Airborne (Game, C)));
         Put ("finished", To_Variant (Finished (Game, C)));
         Put ("model", Long (Model'Pos (Model_Of (Game, C))));
      end;
      return Result;
   end Car_State;

   package Car_State_Binding is new Race_Class.Function_1
     (Long_Long_Integer, Dictionary, Car_State, "car_state", "car") with Unreferenced;

   ---------------------------------------------------------------------------------------------------------------
   --  The world

   --  ground_height (x: float, z: float) -> float
   function Ground (Self : in out Race; X, Z : Long_Float) return Long_Float is
   begin
      Ensure (Self);
      return Long_Float (Height (Self.World.all, Float (X), Float (Z)));
   end Ground;

   package Ground_Binding is new Race_Class.Function_2
     (Long_Float, Long_Float, Long_Float, Ground, "ground_height", "x", "z") with Unreferenced;

   --  mesh_arrays (which: int) -> Array: the terrain (0) or the roads (1) as the arrays of an ArrayMesh surface,
   --  for ArrayMesh.add_surface_from_arrays: vertices, normals, colours and indices at Mesh.ARRAY_VERTEX (0),
   --  ARRAY_NORMAL (1), ARRAY_COLOR (3) and ARRAY_INDEX (12) of ARRAY_MAX (13), filled in place.
   function Mesh_Arrays (Self : in out Race; Which : Long_Long_Integer) return GArray is
      Vertices : PackedVector3Array;
      Normals  : PackedVector3Array;
      Colors   : PackedColorArray;
      Indices  : PackedInt32Array;
      Result   : GArray;
      Count    : Natural;
      Order    : Natural;
   begin
      Ensure (Self);
      Count := (if Which = 0 then TERRAIN_VERTICES else Road_Vertices (Self.World.all));
      Order := (if Which = 0 then TERRAIN_INDICES else Road_Indices (Self.World.all));
      Resize (Vertices, Long_Long_Integer (Count));
      Resize (Normals, Long_Long_Integer (Count));
      Resize (Colors, Long_Long_Integer (Count));
      Resize (Indices, Long_Long_Integer (Order));
      declare
         Vertex_View : Vec3_Array (0 .. Count - 1) with Import, Address => Data (Vertices);
         Normal_View : Vec3_Array (0 .. Count - 1) with Import, Address => Data (Normals);
         Color_View  : Color_Array (0 .. Count - 1) with Import, Address => Data (Colors);
         Index_View  : Index_Array (0 .. Order - 1) with Import, Address => Data (Indices);
      begin
         if Which = 0 then
            Fill_Terrain (Self.World.all, Vertex_View, Normal_View, Color_View, Index_View);
         else
            Fill_Road (Self.World.all, Vertex_View, Normal_View, Color_View, Index_View);
         end if;
      end;
      for Slot in 0 .. 12 loop
         Append (Result, (case Slot is
                             when 0 => To_Variant (Vertices),
                             when 1 => To_Variant (Normals),
                             when 3 => To_Variant (Colors),
                             when 12 => To_Variant (Indices),
                             when others => NIL));
      end loop;
      return Result;
   end Mesh_Arrays;

   package Mesh_Binding is new Race_Class.Function_1
     (Long_Long_Integer, GArray, Mesh_Arrays, "mesh_arrays", "which") with Unreferenced;

   --  road_outline (which: int) -> PackedVector2Array: the main road (0), the dirt shortcut (1) or the underpass (2)
   --  seen from above, (x, z).
   function Outline (Self : in out Race; Which : Long_Long_Integer) return PackedVector2Array is
      Path   : Path_Kind;
      Result : PackedVector2Array;
   begin
      Ensure (Self);
      Path := Path_Kind'Val (Long_Long_Integer'Max (0, Long_Long_Integer'Min (2, Which)));
      Resize (Result, Long_Long_Integer (Samples (Self.World.all, Path)));
      declare
         type Vector2_Array is array (Natural range <>) of Vector2;
         View : Vector2_Array (0 .. Samples (Self.World.all, Path) - 1) with Import, Address => Data (Result);
      begin
         for I in View'Range loop
            View (I) := (Point (Self.World.all, Path, I).X, Point (Self.World.all, Path, I).Z);
         end loop;
      end;
      return Result;
   end Outline;

   package Outline_Binding is new Race_Class.Function_1
     (Long_Long_Integer, PackedVector2Array, Outline, "road_outline", "which") with Unreferenced;

   --  The scenery. prop_kind (i) -> int is a Track_World.Prop_Kind in order: tree, pine, rock, house, shop,
   --  windmill, water tower.
   function Prop_Count (Self : in out Race) return Long_Long_Integer is
   begin
      Ensure (Self);
      return Long_Long_Integer (Props (Self.World.all));
   end Prop_Count;

   function Prop_Of (Self : in out Race; Number : Long_Long_Integer) return Prop is
   begin
      Ensure (Self);
      declare
         Last : constant Long_Long_Integer := Long_Long_Integer (Props (Self.World.all)) - 1;
      begin
         return Get_Prop (Self.World.all, Natural (Long_Long_Integer'Max (0, Long_Long_Integer'Min (Last, Number))));
      end;
   end Prop_Of;

   function Prop_Kind_Of (Self : in out Race; Number : Long_Long_Integer) return Long_Long_Integer is
     (Long_Long_Integer (Prop_Kind'Pos (Prop_Of (Self, Number).Kind)));
   function Prop_Variant_Of (Self : in out Race; Number : Long_Long_Integer) return Long_Long_Integer is
     (Long_Long_Integer (Prop_Of (Self, Number).Variant));

   function Prop_Transform (Self : in out Race; Number : Long_Long_Integer) return Transform3D is
      P : constant Prop := Prop_Of (Self, Number);
   begin
      return Upright (P.Yaw, P.Position, P.Scale);
   end Prop_Transform;

   package Prop_Count_Binding is new Race_Class.Function_0 (Long_Long_Integer, Prop_Count, "prop_count")
     with Unreferenced;
   package Prop_Kind_Binding is new Race_Class.Function_1
     (Long_Long_Integer, Long_Long_Integer, Prop_Kind_Of, "prop_kind", "prop") with Unreferenced;
   package Prop_Variant_Binding is new Race_Class.Function_1
     (Long_Long_Integer, Long_Long_Integer, Prop_Variant_Of, "prop_variant", "prop") with Unreferenced;
   package Prop_Transform_Binding is new Race_Class.Function_1
     (Long_Long_Integer, Transform3D, Prop_Transform, "prop_transform", "prop") with Unreferenced;

   --  The things to knock about. loose_kind (i) -> int is a Track_World.Loose_Kind in order: cone, box, tyre.
   function Loose_Count (Self : in out Race) return Long_Long_Integer is
   begin
      Ensure (Self);
      return Long_Long_Integer (Track_World.Loose_Count (Self.World.all));
   end Loose_Count;

   function Loose_Of (Self : in out Race; Number : Long_Long_Integer) return Loose_Bodies.Loose_Body is
      Last : constant Long_Long_Integer := Loose_Count (Self) - 1;
   begin
      return Loose_Item (Self.Game.all, Natural (Long_Long_Integer'Max (0, Long_Long_Integer'Min (Last, Number))));
   end Loose_Of;

   function Loose_Kind_Of (Self : in out Race; Number : Long_Long_Integer) return Long_Long_Integer is
     (Long_Long_Integer (Loose_Kind'Pos (Loose_Of (Self, Number).Kind)));

   function Loose_Transform (Self : in out Race; Number : Long_Long_Integer) return Transform3D is
      B    : constant Loose_Bodies.Loose_Body := Loose_Of (Self, Number);
      Down : constant Float := LOOSE_CENTRE (B.Kind);
   begin
      return Transform
        (B.Right, B.Up, B.Forward,
         (B.Position.X - Down * B.Up.X, B.Position.Y - Down * B.Up.Y, B.Position.Z - Down * B.Up.Z),
         LOOSE_SCALE (B.Kind));
   end Loose_Transform;

   --  moved_loose () -> PackedInt32Array: the numbers of those that moved since the last call (all, in a new race).
   function Moved_Loose (Self : in out Race) return PackedInt32Array is
      Count  : constant Natural := Natural (Loose_Count (Self));
      Found  : Index_Array (0 .. Count - 1);
      Total  : Natural := 0;
      Moved  : Boolean;
      Result : PackedInt32Array;
   begin
      for I in 0 .. Count - 1 loop
         Take_Moved (Self.Game.all, I, Moved);
         if Moved then
            Found (Total) := Interfaces.Integer_32 (I);
            Total := Total + 1;
         end if;
      end loop;
      Resize (Result, Long_Long_Integer (Total));
      if Total > 0 then
         declare
            View : Index_Array (0 .. Total - 1) with Import, Address => Data (Result);
         begin
            View := Found (0 .. Total - 1);
         end;
      end if;
      return Result;
   end Moved_Loose;

   package Loose_Count_Binding is new Race_Class.Function_0 (Long_Long_Integer, Loose_Count, "loose_count")
     with Unreferenced;
   package Loose_Kind_Binding is new Race_Class.Function_1
     (Long_Long_Integer, Long_Long_Integer, Loose_Kind_Of, "loose_kind", "item") with Unreferenced;
   package Loose_Transform_Binding is new Race_Class.Function_1
     (Long_Long_Integer, Transform3D, Loose_Transform, "loose_transform", "item") with Unreferenced;
   package Moved_Loose_Binding is new Race_Class.Function_0 (PackedInt32Array, Moved_Loose, "moved_loose")
     with Unreferenced;

   --  gate_transform (gate: int) -> Transform3D: on the road at the gate, +Z the way of the race.
   function Gate_Transform (Self : in out Race; Number : Long_Long_Integer) return Transform3D is
      use Ada.Numerics.Elementary_Functions;
      I : Natural;
      T : Vec3;
   begin
      Ensure (Self);
      I := Gate (Self.World.all, Natural (Number mod GATES));
      T := Tangent (Self.World.all, Main, I);
      return Upright (Arctan (T.X, T.Z), Point (Self.World.all, Main, I), 1.0);
   end Gate_Transform;

   package Gate_Transform_Binding is new Race_Class.Function_1
     (Long_Long_Integer, Transform3D, Gate_Transform, "gate_transform", "gate") with Unreferenced;

   ---------------------------------------------------------------------------------------------------------------
   --  Properties, for the HUD and the self-test. Each is safe before Ready: the editor reads them to learn defaults.

   package Phases is new Race_Class.Enumeration (Race_Simulation.Phase, "Phase");

   function Phase_Of (Self : Race) return Race_Simulation.Phase is
     (if Self.Game = null then Countdown else Current_Phase (Self.Game.all));

   package Phase_Property is new Race_Class.Read_Only_Property
     (Race_Simulation.Phase, Phase_Of, "phase", Global_Scope.PROPERTY_HINT_ENUM, Phases.Hint_String,
      To_Variant => Phases.To_Variant, Kind_Of => Phases.Kind_Of) with Unreferenced;

   function Countdown_Of (Self : Race) return Long_Float is
     (if Self.Game = null then 0.0 else To_Long (Countdown_Left (Self.Game.all)));
   function Race_Time_Of (Self : Race) return Long_Float is
     (if Self.Game = null then 0.0 else To_Long (Race_Time (Self.Game.all)));
   function Time_Left_Of (Self : Race) return Long_Float is
     (if Self.Game = null then 0.0 else To_Long (Time_Left (Self.Game.all)));
   function Laps_Of (Self : Race) return Long_Long_Integer is
     (if Self.Game = null then 0 else To_Long (Natural (Laps (Self.Game.all))));
   function Next_Gate_Of (Self : Race) return Long_Long_Integer is
     (if Self.Game = null then 0 else To_Long (Next_Gate (Self.Game.all, PLAYER)));
   function Wrong_Way_Of (Self : Race) return Boolean is
     (Self.Game /= null and then Wrong_Way (Self.Game.all, PLAYER));
   function All_Finished_Of (Self : Race) return Boolean is
     (Self.Game /= null and then All_Finished (Self.Game.all));
   function Flight_Of (Self : Race) return Long_Float is
     (if Self.Game = null then 0.0 else To_Long (Longest_Flight (Self.Game.all)));
   function Drift_Time_Of (Self : Race) return Long_Float is
     (if Self.Game = null then 0.0 else To_Long (Longest_Drift (Self.Game.all)));
   function Shortcuts_Of (Self : Race) return Long_Long_Integer is
     (if Self.Game = null then 0 else To_Long (Shortcuts_Taken (Self.Game.all)));
   function Underpasses_Of (Self : Race) return Long_Long_Integer is
     (if Self.Game = null then 0 else To_Long (Underpasses_Taken (Self.Game.all)));
   function Jumps_Made_Of (Self : Race) return Long_Long_Integer is
     (if Self.Game = null then 0 else To_Long (Jumps_Made (Self.Game.all)));
   function Jumps_Missed_Of (Self : Race) return Long_Long_Integer is
     (if Self.Game = null then 0 else To_Long (Jumps_Missed (Self.Game.all)));
   function Bridge_Over_Of (Self : Race) return Long_Long_Integer is
     (if Self.Game = null then 0 else To_Long (Bridge_Over (Self.Game.all)));
   function Bridge_Under_Of (Self : Race) return Long_Long_Integer is
     (if Self.Game = null then 0 else To_Long (Bridge_Under (Self.Game.all)));
   function Bridge_Strays_Of (Self : Race) return Long_Long_Integer is
     (if Self.Game = null then 0 else To_Long (Bridge_Strays (Self.Game.all)));
   function Rescues_Of (Self : Race) return Long_Long_Integer is
     (if Self.Game = null then 0 else To_Long (Rescues (Self.Game.all)));
   function Step_Usec_Of (Self : Race) return Long_Long_Integer is (Self.Step_Usec);
   function Cars_Of (Self : Race) return Long_Long_Integer is
      pragma Unreferenced (Self);
   begin
      return CARS;
   end Cars_Of;

   function Models_Of (Self : Race) return Long_Long_Integer is
      pragma Unreferenced (Self);
   begin
      return Model'Pos (Model'Last) + 1;
   end Models_Of;

   function Gates_Of (Self : Race) return Long_Long_Integer is
      pragma Unreferenced (Self);
   begin
      return GATES;
   end Gates_Of;

   function Map_Size_Of (Self : Race) return Long_Float is
      pragma Unreferenced (Self);
   begin
      return 2.0 * HALF;
   end Map_Size_Of;


   procedure Register is
   begin
      Race_Class.Register;
      Race_Class.Floats.Read_Only ("countdown", Countdown_Of'Access);
      Race_Class.Floats.Read_Only ("race_time", Race_Time_Of'Access);
      Race_Class.Floats.Read_Only ("time_left", Time_Left_Of'Access);
      Race_Class.Integers.Read_Only ("laps", Laps_Of'Access);
      Race_Class.Integers.Read_Only ("next_gate", Next_Gate_Of'Access);
      Race_Class.Booleans.Read_Only ("wrong_way", Wrong_Way_Of'Access);
      Race_Class.Booleans.Read_Only ("all_finished", All_Finished_Of'Access);
      Race_Class.Floats.Read_Only ("longest_flight", Flight_Of'Access);
      Race_Class.Floats.Read_Only ("longest_drift", Drift_Time_Of'Access);
      Race_Class.Integers.Read_Only ("shortcuts_taken", Shortcuts_Of'Access);
      Race_Class.Integers.Read_Only ("underpasses_taken", Underpasses_Of'Access);
      Race_Class.Integers.Read_Only ("jumps_made", Jumps_Made_Of'Access);
      Race_Class.Integers.Read_Only ("jumps_missed", Jumps_Missed_Of'Access);
      Race_Class.Integers.Read_Only ("bridge_over", Bridge_Over_Of'Access);
      Race_Class.Integers.Read_Only ("bridge_under", Bridge_Under_Of'Access);
      Race_Class.Integers.Read_Only ("bridge_strays", Bridge_Strays_Of'Access);
      Race_Class.Integers.Read_Only ("rescues", Rescues_Of'Access);
      Race_Class.Integers.Read_Only ("step_usec", Step_Usec_Of'Access);
      Race_Class.Integers.Read_Only ("cars", Cars_Of'Access);
      Race_Class.Integers.Read_Only ("models", Models_Of'Access);
      Race_Class.Integers.Read_Only ("gates", Gates_Of'Access);
      Race_Class.Floats.Read_Only ("map_size", Map_Size_Of'Access);
   end Register;

end Switchback.Race;
