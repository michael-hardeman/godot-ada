with Godot;
with Godot.Node;

--  An Ada class with methods, properties and a signal, driven by a GDScript (scripted.gd) that extends it: the
--  other side of the interop.
private package Smoke.Scripted is

   type Scripted is new Godot.Node.Node with record
      Speed  : Long_Float := 300.0;
      Health : Long_Long_Integer := 10;
      Bumps  : Natural := 0;
      Memory : Godot.GString;
   end record;

   package Scripted_Class is new Godot.Node.Extension (Scripted, "AdaScripted");

   procedure Register;

   --  True once the GDScript has run all its checks and called script_done.
   Done : Boolean := False;

end Smoke.Scripted;
