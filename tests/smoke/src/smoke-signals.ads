with Ada.Finalization;
with Godot.Callables;
with Godot.Node;

--  Callables running Ada code, and signals: an Ada class's own signal, an engine signal, and connections that go
--  away with their object.
private package Smoke.Signals is

   type Emitter is new Godot.Node.Node with null record;
   package Emitter_Class is new Godot.Node.Extension (Emitter, "AdaEmitter");

   type Receiver is new Godot.Node.Node with record
      Received : Long_Long_Integer := 0;
   end record;
   procedure On_Hit (Self : in out Receiver; Arguments : Godot.Variant_Array);
   package Receiver_Class is new Godot.Node.Extension (Receiver, "AdaReceiver");

   --  Counts its live copies, to check that Godot frees the copies it keeps.
   type Tracker is new Ada.Finalization.Controlled with null record;
   overriding procedure Initialize (Item : in out Tracker);
   overriding procedure Adjust (Item : in out Tracker);
   overriding procedure Finalize (Item : in out Tracker);

   --  Adds its integer arguments to Total.all and returns their sum.
   type Adder is new Godot.Callables.Handler with record
      Total   : access Long_Long_Integer;
      Tracked : Tracker;
   end record;
   overriding procedure Call (Self : in out Adder; Arguments : Godot.Variant_Array; Result : in out Godot.Variant);

   procedure Register;
   procedure Run;

end Smoke.Signals;
