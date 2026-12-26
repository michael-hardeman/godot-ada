with Ada.Numerics.Elementary_Functions;
with Ada.Real_Time;
with Godot.Global_Scope;
with Godot.Object;
with Interfaces;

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
     ((Basis  => (X => (Scale * Right.X, Scale * Up.X, Scale * Forward.X),
                  Y => (Scale * Right.Y, Scale * Up.Y, Scale * Forward.Y),
                  Z => (Scale * Right.Z, Scale * Up.Z, Scale * Forward.Z)),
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

   --  new_race (seed: int, laps: int)
   procedure New_Race_Method (Self : in out Race; Seed, Laps : Long_Long_Integer) is
   begin
      Ensure (Self);
      Free (Self.Game);
      Self.Game := New_Race (Self.World, Interfaces.Unsigned_32 (Seed mod 2 ** 32),
                             Positive (Long_Long_Integer'Max (1, Long_Long_Integer'Min (99, Laps))));
      Self.Last_Gate := 0;
      Self.Was_Over := False;
   end New_Race_Method;

   package New_Race_Binding is new Race_Class.Procedure_2
     (Long_Long_Integer, Long_Long_Integer, New_Race_Method, "new_race", "seed", "laps") with Unreferenced;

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

   generic
      type Result is private;
      with function Query (Self : Race_Simulation.Race; Car : Car_Index) return Result;
   function Car_Query (Self : in out Race; Car : Long_Long_Integer) return Result;

   function Car_Query (Self : in out Race; Car : Long_Long_Integer) return Result is
   begin
      Ensure (Self);
      return Query (Self.Game.all, Car_Of (Car));
   end Car_Query;

   function To_Long (X : Float) return Long_Float is (Long_Float (X));
   function To_Long (X : Natural) return Long_Long_Integer is (Long_Long_Integer (X));

   function Speed_Of (Self : Race_Simulation.Race; C : Car_Index) return Long_Float is (To_Long (Speed (Self, C)));
   function Steer_Of (Self : Race_Simulation.Race; C : Car_Index) return Long_Float is
     (To_Long (Steer_Angle (Self, C)));
   function Wheel_Of (Self : Race_Simulation.Race; C : Car_Index) return Long_Float is
     (To_Long (Wheel_Turn (Self, C)));
   function Drift_Of (Self : Race_Simulation.Race; C : Car_Index) return Long_Float is (To_Long (Drift (Self, C)));
   function Heading_Of (Self : Race_Simulation.Race; C : Car_Index) return Long_Float is
     (To_Long (Heading (Self, C)));
   function Finish_Of (Self : Race_Simulation.Race; C : Car_Index) return Long_Float is
     (To_Long (Finish_Time (Self, C)));
   function Odometer_Of (Self : Race_Simulation.Race; C : Car_Index) return Long_Float is
     (To_Long (Odometer (Self, C)));
   function Place_Of (Self : Race_Simulation.Race; C : Car_Index) return Long_Long_Integer is
     (To_Long (Natural (Place (Self, C))));
   function Lap_Of (Self : Race_Simulation.Race; C : Car_Index) return Long_Long_Integer is
     (To_Long (Natural (Lap (Self, C))));
   function Gates_Of (Self : Race_Simulation.Race; C : Car_Index) return Long_Long_Integer is
     (To_Long (Gates_Passed (Self, C)));
   function Position_Of (Self : Race_Simulation.Race; C : Car_Index) return Vector3 is
     (To_Vector3 (Position (Self, C)));

   function Car_Speed is new Car_Query (Long_Float, Speed_Of);
   function Car_Steer is new Car_Query (Long_Float, Steer_Of);
   function Car_Wheel is new Car_Query (Long_Float, Wheel_Of);
   function Car_Drift is new Car_Query (Long_Float, Drift_Of);
   function Car_Heading is new Car_Query (Long_Float, Heading_Of);
   function Car_Finish is new Car_Query (Long_Float, Finish_Of);
   function Car_Odometer is new Car_Query (Long_Float, Odometer_Of);
   function Car_Place is new Car_Query (Long_Long_Integer, Place_Of);
   function Car_Lap is new Car_Query (Long_Long_Integer, Lap_Of);
   function Car_Gates is new Car_Query (Long_Long_Integer, Gates_Of);
   function Car_Airborne is new Car_Query (Boolean, Airborne);
   function Car_Finished is new Car_Query (Boolean, Finished);
   function Car_Position is new Car_Query (Vector3, Position_Of);

   package Car_Speed_Binding is new Race_Class.Function_1
     (Long_Long_Integer, Long_Float, Car_Speed, "car_speed", "car") with Unreferenced;
   package Car_Steer_Binding is new Race_Class.Function_1
     (Long_Long_Integer, Long_Float, Car_Steer, "car_steer", "car") with Unreferenced;
   package Car_Wheel_Binding is new Race_Class.Function_1
     (Long_Long_Integer, Long_Float, Car_Wheel, "car_wheel_turn", "car") with Unreferenced;
   package Car_Drift_Binding is new Race_Class.Function_1
     (Long_Long_Integer, Long_Float, Car_Drift, "car_drift", "car") with Unreferenced;
   package Car_Heading_Binding is new Race_Class.Function_1
     (Long_Long_Integer, Long_Float, Car_Heading, "car_heading", "car") with Unreferenced;
   package Car_Finish_Binding is new Race_Class.Function_1
     (Long_Long_Integer, Long_Float, Car_Finish, "car_finish_time", "car") with Unreferenced;
   package Car_Odometer_Binding is new Race_Class.Function_1
     (Long_Long_Integer, Long_Float, Car_Odometer, "car_odometer", "car") with Unreferenced;
   package Car_Place_Binding is new Race_Class.Function_1
     (Long_Long_Integer, Long_Long_Integer, Car_Place, "car_place", "car") with Unreferenced;
   package Car_Lap_Binding is new Race_Class.Function_1
     (Long_Long_Integer, Long_Long_Integer, Car_Lap, "car_lap", "car") with Unreferenced;
   package Car_Gates_Binding is new Race_Class.Function_1
     (Long_Long_Integer, Long_Long_Integer, Car_Gates, "car_gates", "car") with Unreferenced;
   package Car_Airborne_Binding is new Race_Class.Function_1
     (Long_Long_Integer, Boolean, Car_Airborne, "car_airborne", "car") with Unreferenced;
   package Car_Finished_Binding is new Race_Class.Function_1
     (Long_Long_Integer, Boolean, Car_Finished, "car_finished", "car") with Unreferenced;
   package Car_Position_Binding is new Race_Class.Function_1
     (Long_Long_Integer, Vector3, Car_Position, "car_position", "car") with Unreferenced;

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

   --  road_outline (which: int) -> PackedVector2Array: the main road (0) or the shortcut (1) seen from above, (x, z).
   function Outline (Self : in out Race; Which : Long_Long_Integer) return PackedVector2Array is
      Path   : Path_Kind;
      Result : PackedVector2Array;
   begin
      Ensure (Self);
      Path := (if Which = 0 then Main else Shortcut);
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
   --  windmill, water tower, cone.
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
   function Rescues_Of (Self : Race) return Long_Long_Integer is
     (if Self.Game = null then 0 else To_Long (Rescues (Self.Game.all)));
   function Step_Usec_Of (Self : Race) return Long_Long_Integer is (Self.Step_Usec);
   function Cars_Of (Self : Race) return Long_Long_Integer is
      pragma Unreferenced (Self);
   begin
      return CARS;
   end Cars_Of;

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

   package Countdown_Property is new Race_Class.Read_Only_Property (Long_Float, Countdown_Of, "countdown")
     with Unreferenced;
   package Race_Time_Property is new Race_Class.Read_Only_Property (Long_Float, Race_Time_Of, "race_time")
     with Unreferenced;
   package Time_Left_Property is new Race_Class.Read_Only_Property (Long_Float, Time_Left_Of, "time_left")
     with Unreferenced;
   package Laps_Property is new Race_Class.Read_Only_Property (Long_Long_Integer, Laps_Of, "laps") with Unreferenced;
   package Next_Gate_Property is new Race_Class.Read_Only_Property (Long_Long_Integer, Next_Gate_Of, "next_gate")
     with Unreferenced;
   package Wrong_Way_Property is new Race_Class.Read_Only_Property (Boolean, Wrong_Way_Of, "wrong_way")
     with Unreferenced;
   package All_Finished_Property is new Race_Class.Read_Only_Property (Boolean, All_Finished_Of, "all_finished")
     with Unreferenced;
   package Flight_Property is new Race_Class.Read_Only_Property (Long_Float, Flight_Of, "longest_flight")
     with Unreferenced;
   package Drift_Property is new Race_Class.Read_Only_Property (Long_Float, Drift_Time_Of, "longest_drift")
     with Unreferenced;
   package Shortcuts_Property is new Race_Class.Read_Only_Property (Long_Long_Integer, Shortcuts_Of, "shortcuts_taken")
     with Unreferenced;
   package Rescues_Property is new Race_Class.Read_Only_Property (Long_Long_Integer, Rescues_Of, "rescues")
     with Unreferenced;
   package Usec_Property is new Race_Class.Read_Only_Property (Long_Long_Integer, Step_Usec_Of, "step_usec")
     with Unreferenced;
   package Cars_Property is new Race_Class.Read_Only_Property (Long_Long_Integer, Cars_Of, "cars") with Unreferenced;
   package Gates_Property is new Race_Class.Read_Only_Property (Long_Long_Integer, Gates_Of, "gates")
     with Unreferenced;
   package Map_Size_Property is new Race_Class.Read_Only_Property (Long_Float, Map_Size_Of, "map_size")
     with Unreferenced;

   procedure Register is
   begin
      Race_Class.Register;
   end Register;

end Switchback.Race;
