with Ada.Real_Time;
with Interfaces;
with Godot.Object;
with Godot.Object_Values;

package body Swarm_Defense.Swarm is

   use Godot;
   use Swarm_Simulation;

   function To_Point (Item : Vector2) return Point is ((Item.X, Item.Y));
   function To_Vector2 (Item : Point) return Vector2 is ((Item.X, Item.Y));

   procedure Restart (Self : in out Swarm; Seed : Interfaces.Unsigned_32) is
   begin
      Free (Self.Game);
      Self.Game := New_Game (Seed);
   end Restart;

   procedure Ready (Self : in out Swarm) is
   begin
      if Self.Game = null then
         Restart (Self, 1);
      end if;
   end Ready;

   --  Copy the drones and bullets into their MultiMeshes, if attach has given them.
   procedure Draw_Game (Self : in out Swarm) is
   begin
      if Self.Drone_Mesh.Is_Null then
         return;
      end if;
      declare
         Drones  : Float_Array (0 .. MAX_DRONES * 8 - 1) with Import, Address => Data (Self.Drone_Buffer);
         Bullets : Float_Array (0 .. MAX_BULLETS * 8 - 1) with Import, Address => Data (Self.Bullet_Buffer);
      begin
         Fill_Drones (Self.Game.all, Drones);
         Fill_Bullets (Self.Game.all, Bullets);
      end;
      Self.Drone_Mesh.Set_Buffer (Self.Drone_Buffer);
      Self.Drone_Mesh.Set_Visible_Instance_Count (Drones (Self.Game.all));
      Self.Bullet_Mesh.Set_Buffer (Self.Bullet_Buffer);
      Self.Bullet_Mesh.Set_Visible_Instance_Count (Bullets (Self.Game.all));
   end Draw_Game;

   package Wave_Started_Signal is new Swarm_Class.Signal_1 (Long_Long_Integer, "wave_started", "wave");
   package Game_Over_Signal is new Swarm_Class.Signal_1 (Long_Long_Integer, "game_over", "score");

   --  One step of Dt seconds: simulate, draw, and tell GDScript what happened.
   procedure Advance (Self : in out Swarm; Dt : Long_Float) is
      use Ada.Real_Time;
      Start : constant Time := Clock;
   begin
      Step (Self.Game.all, Float (Dt));
      Self.Step_Usec := Long_Long_Integer (To_Duration (Clock - Start) * 1_000_000);
      Draw_Game (Self);
      if Wave_Started (Self.Game.all) then
         Wave_Started_Signal.Emit (Self, Long_Long_Integer (Wave (Self.Game.all)));
      end if;
      if Ended (Self.Game.all) then
         Game_Over_Signal.Emit (Self, Long_Long_Integer (Score (Self.Game.all)));
      end if;
   end Advance;

   procedure Physics_Process (Self : in out Swarm; Delta_Value : Long_Float) is
   begin
      Advance (Self, Delta_Value);
   end Physics_Process;

   procedure Notification (Self : in out Swarm; What : Integer) is
   begin
      if What = Object.NOTIFICATION_PREDELETE then
         Free (Self.Game);
      end if;
   end Notification;

   --  A MultiMesh of Count 2D instances, all hidden, with a buffer to match.
   procedure Prepare (Mesh : MultiMesh.MultiMesh; Buffer : in out PackedFloat32Array; Count : Positive) is
   begin
      Mesh.Set_Instance_Count (0);  --  The format can change only while there are no instances.
      Mesh.Set_Transform_Format (MultiMesh.TRANSFORM_2D);
      Mesh.Set_Instance_Count (Count);
      Mesh.Set_Visible_Instance_Count (0);
      Resize (Buffer, Long_Long_Integer (Count * 8));
   end Prepare;

   package Meshes is new Godot.Object_Values (MultiMesh.MultiMesh);
   use Meshes;

   --  attach (drones: MultiMesh, bullets: MultiMesh)
   procedure Attach (Self : in out Swarm; Drones, Bullets : MultiMesh.MultiMesh) is
   begin
      Self.Drone_Mesh := Drones;
      Self.Bullet_Mesh := Bullets;
      Prepare (Self.Drone_Mesh, Self.Drone_Buffer, MAX_DRONES);
      Prepare (Self.Bullet_Mesh, Self.Bullet_Buffer, MAX_BULLETS);
   end Attach;

   package Attach_Binding is new Swarm_Class.Procedure_2
     (MultiMesh.MultiMesh, MultiMesh.MultiMesh, Attach, "attach", "drones", "bullets") with Unreferenced;

   --  restart (seed: int)
   procedure Restart_Method (Self : in out Swarm; Seed : Long_Long_Integer) is
   begin
      Restart (Self, Interfaces.Unsigned_32 (Seed mod 2 ** 32));
      Draw_Game (Self);
   end Restart_Method;

   package Restart_Binding is new Swarm_Class.Procedure_1 (Long_Long_Integer, Restart_Method, "restart", "seed")
     with Unreferenced;

   --  step_game (dt: float): one step by hand, for the self-test, which runs the game faster than real time.
   package Step_Binding is new Swarm_Class.Procedure_1 (Long_Float, Advance, "step_game", "dt") with Unreferenced;

   --  fire (origin: Vector2, direction: Vector2)
   procedure Fire_Method (Self : in out Swarm; Origin, Direction : Vector2) is
   begin
      Fire (Self.Game.all, To_Point (Origin), To_Point (Direction));
   end Fire_Method;

   package Fire_Binding is new Swarm_Class.Procedure_2
     (Vector2, Vector2, Fire_Method, "fire", "origin", "direction") with Unreferenced;

   --  nearest_drone (from: Vector2) -> Vector2
   function Nearest (Self : in out Swarm; From : Vector2) return Vector2 is
     (To_Vector2 (Nearest_Drone (Self.Game.all, To_Point (From))));

   package Nearest_Binding is new Swarm_Class.Function_1 (Vector2, Vector2, Nearest, "nearest_drone", "from")
     with Unreferenced;

   --  spawn_now (count: int)
   procedure Spawn_Now_Method (Self : in out Swarm; Count : Long_Long_Integer) is
   begin
      Spawn_Now (Self.Game.all, Natural (Long_Long_Integer'Max (0, Long_Long_Integer'Min (MAX_DRONES, Count))));
   end Spawn_Now_Method;

   package Spawn_Now_Binding is new Swarm_Class.Procedure_1 (Long_Long_Integer, Spawn_Now_Method, "spawn_now", "count")
     with Unreferenced;

   --  get_drone_positions () -> PackedVector2Array
   function Positions (Self : in out Swarm) return PackedVector2Array is
      Result : PackedVector2Array;
   begin
      if Drones (Self.Game.all) > 0 then
         Resize (Result, Long_Long_Integer (Drones (Self.Game.all)));
         declare
            View : Point_Array (1 .. Drones (Self.Game.all)) with Import, Address => Data (Result);
         begin
            Fill_Positions (Self.Game.all, View);
         end;
      end if;
      return Result;
   end Positions;

   package Positions_Binding is new Swarm_Class.Function_0 (PackedVector2Array, Positions, "get_drone_positions")
     with Unreferenced;

   function Player_Position (Self : Swarm) return Vector2 is
     (if Self.Game = null then (others => 0.0) else To_Vector2 (Player (Self.Game.all)));

   procedure Set_Player_Position (Self : in out Swarm; Value : Vector2) is
   begin
      Set_Player (Self.Game.all, To_Point (Value));
   end Set_Player_Position;

   package Player_Property is new Swarm_Class.Property
     (Vector2, Player_Position, Set_Player_Position, "player_position") with Unreferenced;

   function Count (Value : Natural) return Long_Long_Integer is (Long_Long_Integer (Value));

   function Score_Of (Self : Swarm) return Long_Long_Integer is
     (if Self.Game = null then 0 else Count (Score (Self.Game.all)));
   function Wave_Of (Self : Swarm) return Long_Long_Integer is
     (if Self.Game = null then 0 else Count (Wave (Self.Game.all)));
   function Health_Of (Self : Swarm) return Long_Long_Integer is
     (if Self.Game = null then 0 else Count (Beacon_Health (Self.Game.all)));
   function Drones_Of (Self : Swarm) return Long_Long_Integer is
     (if Self.Game = null then 0 else Count (Drones (Self.Game.all)));
   function Bullets_Of (Self : Swarm) return Long_Long_Integer is
     (if Self.Game = null then 0 else Count (Bullets (Self.Game.all)));
   function Over_Of (Self : Swarm) return Boolean is
     (if Self.Game = null then False else Over (Self.Game.all));
   function Step_Usec_Of (Self : Swarm) return Long_Long_Integer is (Self.Step_Usec);

   package Score_Property is new Swarm_Class.Read_Only_Property (Long_Long_Integer, Score_Of, "score")
     with Unreferenced;
   package Wave_Property is new Swarm_Class.Read_Only_Property (Long_Long_Integer, Wave_Of, "wave")
     with Unreferenced;
   package Health_Property is new Swarm_Class.Read_Only_Property (Long_Long_Integer, Health_Of, "beacon_health")
     with Unreferenced;
   package Drones_Property is new Swarm_Class.Read_Only_Property (Long_Long_Integer, Drones_Of, "drones")
     with Unreferenced;
   package Bullets_Property is new Swarm_Class.Read_Only_Property (Long_Long_Integer, Bullets_Of, "bullets")
     with Unreferenced;
   package Over_Property is new Swarm_Class.Read_Only_Property (Boolean, Over_Of, "over") with Unreferenced;
   package Usec_Property is new Swarm_Class.Read_Only_Property (Long_Long_Integer, Step_Usec_Of, "step_usec")
     with Unreferenced;

   procedure Register is
   begin
      Swarm_Class.Register;
   end Register;

end Swarm_Defense.Swarm;
