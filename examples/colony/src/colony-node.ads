with Ada.Strings.Unbounded;
with Godot.Node2D;
with Godot.TileMapLayer;
with Colony_World;

--  AdaColony: runs a Colony_World at the physics rate, keeps two TileMapLayers (ground, and what is built on it) in
--  step with it, and draws the workers and the goods on belts. main.gd places buildings with build and demolish,
--  shows money and prices from the properties, and saves and loads through the state property.
private package Colony.Node is

   type Colony_Node is new Godot.Node2D.Node2D with record
      World      : Colony_World.World_Access;
      Ground     : Godot.TileMapLayer.TileMapLayer;
      Buildings  : Godot.TileMapLayer.TileMapLayer;
      Speed      : Natural := 1;      --  ticks per physics frame; 0 is paused
      Step_Usec  : Long_Long_Integer := 0;  --  how long the last frame's ticks took
      Tools_Sold : Natural := 0;      --  as last reported by the tools_sold signal
      Last_Error : Ada.Strings.Unbounded.Unbounded_String;
   end record;

   procedure Ready (Self : in out Colony_Node);
   procedure Physics_Process (Self : in out Colony_Node; Delta_Value : Long_Float);
   procedure Draw (Self : in out Colony_Node);
   procedure Notification (Self : in out Colony_Node; What : Integer);

   package Colony_Class is new Godot.Node2D.Extension
     (Colony_Node, "AdaColony",
      Notification    => Notification'Access,
      Ready           => Ready'Access,
      Physics_Process => Physics_Process'Access,
      Draw            => Draw'Access);

   procedure Register;

end Colony.Node;
