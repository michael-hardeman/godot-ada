with Godot.Image;
with Godot.ImageTexture;
with Godot.TextureRect;
with Sand_Simulation;

--  AdaSandbox: a TextureRect showing a Sand_Simulation world, stepped and drawn at the physics rate (60 Hz by
--  default) whatever the frame rate. main.gd paints into it and drives
--  the UI through its methods and properties.
private package Falling_Sand.Sandbox is

   type Sandbox is new Godot.TextureRect.TextureRect with record
      World           : Sand_Simulation.World_Access;
      Pixels          : Godot.PackedByteArray;
      Image           : Godot.Image.Image;
      Texture         : Godot.ImageTexture.ImageTexture;
      Paused          : Boolean := False;
      Steps_Per_Tick  : Long_Long_Integer := 2;
      Step_Usec       : Long_Long_Integer := 0;  --  How long the last tick's steps took.
   end record;

   procedure Ready (Self : in out Sandbox);
   procedure Physics_Process (Self : in out Sandbox; Delta_Value : Long_Float);
   procedure Notification (Self : in out Sandbox; What : Integer);

   package Sandbox_Class is new Godot.TextureRect.Extension
     (Sandbox, "AdaSandbox",
      Notification    => Notification'Access,
      Ready           => Ready'Access,
      Physics_Process => Physics_Process'Access);

   procedure Register;

end Falling_Sand.Sandbox;
