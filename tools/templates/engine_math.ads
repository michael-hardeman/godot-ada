--  The engine's own versions of the subprograms that package Godot computes in Ada (tools/templates/native.adb),
--  with the same profiles, and a check that the two agree. For testing the bindings; Godot's are the ones to call.
package Godot.Engine_Math is

   --  Compares each native subprogram with the engine's version on Trials random arguments. Report gets the first
   --  disagreement of each; Checked is the number of subprograms compared and Failed the number that disagreed.
   procedure Check
     (Trials  : Positive;
      Report  : not null access procedure (Text : String);
      Checked : out Natural;
      Failed  : out Natural);

   --  Calls each native subprogram on Trials random arguments, never the engine: it runs without Godot loaded.
   --  Calls is how many calls it made.
   procedure Exercise (Trials : Positive; Calls : out Natural);

   ----------------------------
   -- The engine's versions --
   ----------------------------

--  @@visible@@

end Godot.Engine_Math;
