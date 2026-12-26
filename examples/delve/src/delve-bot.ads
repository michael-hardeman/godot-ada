with Delve.Rules; use Delve.Rules;

--  An autopilot that plays the game through the same actions as the player, for the self-test: fight whatever is
--  next to it, explore, take the stairs down, fetch the amulet and climb out. It plays badly, but it exercises nearly
--  every rule; with the cheats it should win.
package Delve.Bot is

   --  Swap the starting dagger and leather armour for a +5 war hammer and +5 plate. No amount of cheating on hit
   --  points ends a fight the bot can't win, such as a bat draining it.
   procedure Arm (G : in out Game);

   --  What the bot does next.
   function Choose (G : in out Game) return Action;

   --  One turn: refill health and food if Cheat, then act, answering any request for a target. The result is an
   --  error only if it is one the bot should never cause.
   function Play_Turn (G : in out Game; Cheat : Boolean) return Result;

end Delve.Bot;
