with Godot.Control;
with Godot.Font;
with Delve.Random;
with Delve.Rules;

--  AdaDelve: a Control that runs a game and draws its map, lit as in Brogue, one glyph per cell. main.gd turns keys
--  into calls (move, rest, explore, use_item...), draws the sidebar, messages and menus from what this class returns,
--  and hears "changed" after every turn and "game_over" at the end.
private package Delve.Screen is

   type Auto_Mode is (Off, Exploring, To_Stairs);

   type Screen is new Godot.Control.Control with record
      Game       : Rules.Game_Access;
      Looks      : Random.Generator;  --  for hallucinations: the game's own generator must not be touched by drawing
      Font       : Godot.Font.Font;
      Cell_W     : Float := 12.0;
      Cell_H     : Float := 20.0;
      Font_Size  : Integer := 16;
      Clock      : Long_Float := 0.0;  --  seconds, for the shimmer of liquids
      Since_Draw : Long_Float := 0.0;
      Auto       : Auto_Mode := Off;
      Since_Step : Long_Float := 0.0;
      Seen       : Rules.Actor_Vectors.Vector;  --  the monsters in view when auto-moving began
      Turn_Usec  : Long_Long_Integer := 0;      --  how long the last turn took to compute
      Reported   : Boolean := False;            --  game_over has been emitted
   end record;

   procedure Ready (Self : in out Screen);
   procedure Process (Self : in out Screen; Delta_Value : Long_Float);
   procedure Draw (Self : in out Screen);
   procedure Notification (Self : in out Screen; What : Integer);

   package Screen_Class is new Godot.Control.Extension
     (Screen, "AdaDelve",
      Notification => Notification'Access,
      Ready        => Ready'Access,
      Process      => Process'Access,
      Draw         => Draw'Access);

   procedure Register;

end Delve.Screen;
