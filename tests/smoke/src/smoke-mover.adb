with Smoke.Scripted;
with Godot.Node;
with Godot.SceneTree;
with Godot.Window;
with Smoke.Threads;

package body Smoke.Mover is

   use Godot;

   procedure Ready (Self : in out Mover) is
   begin
      Check (not Self.Readied, "Ready called once");
      Self.Readied := True;
      Defaults;
      Check (Scripted.Done, "the GDScript checks ran to the end");
      Check (To_String (Self.Get_Name) = "Main", "the scene root is the Ada class: " & To_String (Self.Get_Name));
      Check (To_String (Self.Get_Class) = "AdaMover", "class name is " & To_String (Self.Get_Class));
      Check (Self.Is_Class ("Node2D"), "AdaMover is a Node2D");
      Check (Mover_Class.Get (Self) /= null and then Mover_Class.Get (Self).Readied, "Extension.Get finds the object");
      declare
         As_Node : constant Node.Node'Class := Self.Get_Tree.Get_Root.Get_Child (0);
      begin
         Check (As_Node in Node2D.Node2D'Class, "a wrapped AdaMover is a Node2D in Ada");
         Check (Mover_Class.Get (As_Node) /= null, "Extension.Get from another wrapper");
      end;
      Self.Set_Position ((10.0, 20.0));
      Threads.Start (Self);
   end Ready;

   procedure Notification (Self : in out Mover; What : Integer) is
   begin
      if What = Node.NOTIFICATION_READY then
         Self.Ready_Notifications := Self.Ready_Notifications + 1;
      end if;
   end Notification;

   procedure Process (Self : in out Mover; Delta_Value : Long_Float) is
   begin
      Self.Frames := Self.Frames + 1;
      Self.Elapsed := Self.Elapsed + Delta_Value;
      Self.Set_Position (Self.Get_Position + Vector2'(1.0, 0.0));
      if Self.Frames = 3 then
         Check (Self.Readied, "Ready came before Process");
         Check (Self.Get_Position = (13.0, 20.0), "moved three frames");
         Check (Self.Elapsed > 0.0, "Process gets a delta");
         Check (Self.Ready_Notifications = 1, "NOTIFICATION_READY once:" & Self.Ready_Notifications'Image);
      end if;
      if Self.Frames > 3 and then (Threads.Finished or else Self.Frames = 600) then
         Threads.Report;
         Self.Get_Tree.Quit (Finish);
      end if;
   end Process;

end Smoke.Mover;
