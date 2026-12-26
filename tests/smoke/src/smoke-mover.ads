with Godot.Node2D;

--  An Ada class used as the main scene's root: checks Ready, Process and Extension.Get.
private package Smoke.Mover is

   type Mover is new Godot.Node2D.Node2D with record
      Frames  : Natural := 0;
      Elapsed : Long_Float := 0.0;
      Readied : Boolean := False;
      Ready_Notifications : Natural := 0;
   end record;

   procedure Ready (Self : in out Mover);
   procedure Process (Self : in out Mover; Delta_Value : Long_Float);
   procedure Notification (Self : in out Mover; What : Integer);

   package Mover_Class is new Godot.Node2D.Extension
     (Mover, "AdaMover", Notification => Notification'Access, Ready => Ready'Access, Process => Process'Access);

end Smoke.Mover;
