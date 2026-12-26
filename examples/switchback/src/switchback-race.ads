with Godot.Node3D;
with Race_Simulation;
with Track_World;

--  AdaRace: the world and the race, stepped at the physics rate. main.gd builds the scene from what it gives
--  (terrain and road meshes, scenery, gates), places the cars where it says each physics frame, feeds it the
--  player's controls and draws the HUD from its properties; it hears checkpoint, lap_started, finished and
--  time_up.
private package Switchback.Race is

   type Race is new Godot.Node3D.Node3D with record
      World     : Track_World.World_Access;
      Game      : Race_Simulation.Race_Access;
      Last_Gate : Natural := 0;   --  The player's gates passed at the last step, to tell GDScript of new ones.
      Was_Over  : Boolean := False;
      Step_Usec : Long_Long_Integer := 0;
   end record;

   procedure Ready (Self : in out Race);
   procedure Physics_Process (Self : in out Race; Delta_Value : Long_Float);
   procedure Notification (Self : in out Race; What : Integer);

   package Race_Class is new Godot.Node3D.Extension
     (Race, "AdaRace",
      Notification    => Notification'Access,
      Ready           => Ready'Access,
      Physics_Process => Physics_Process'Access);

   procedure Register;

end Switchback.Race;
