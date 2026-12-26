with Godot.MultiMesh;
with Godot.Node2D;
with Swarm_Simulation;

--  AdaSwarm: runs a Swarm_Simulation game at the physics rate and draws its drones and bullets into two MultiMeshes
--  that the scene owns. main.gd moves the player, fires, and shows the score; it hears wave_started and game_over.
private package Swarm_Defense.Swarm is

   type Swarm is new Godot.Node2D.Node2D with record
      Game          : Swarm_Simulation.Game_Access;
      Drone_Mesh    : Godot.MultiMesh.MultiMesh;
      Bullet_Mesh   : Godot.MultiMesh.MultiMesh;
      Drone_Buffer  : Godot.PackedFloat32Array;
      Bullet_Buffer : Godot.PackedFloat32Array;
      Step_Usec     : Long_Long_Integer := 0;  --  How long the last step took.
   end record;

   procedure Ready (Self : in out Swarm);
   procedure Physics_Process (Self : in out Swarm; Delta_Value : Long_Float);
   procedure Notification (Self : in out Swarm; What : Integer);

   package Swarm_Class is new Godot.Node2D.Extension
     (Swarm, "AdaSwarm",
      Notification    => Notification'Access,
      Ready           => Ready'Access,
      Physics_Process => Physics_Process'Access);

   procedure Register;

end Swarm_Defense.Swarm;
