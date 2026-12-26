with Godot.Node;
with Godot.SceneTree;
with Godot.Window;

package body Smoke.Mover is

   use Godot;

   procedure Ready (Self : in out Mover) is
   begin
      Check (not Self.Readied, "Ready called once");
      Self.Readied := True;
      Check (To_String (Self.Get_Name) = "Main", "the scene root is the Ada class: " & To_String (Self.Get_Name));
      Check (To_String (Self.Get_Class) = "AdaMover", "class name is " & To_String (Self.Get_Class));
      Check (Self.Is_Class (+"Node2D"), "AdaMover is a Node2D");
      Check (Mover_Class.Get (Self) /= null and then Mover_Class.Get (Self).Readied, "Extension.Get finds the object");
      declare
         As_Node : constant Node.Node'Class := Self.Get_Tree.Get_Root.Get_Child (0);
      begin
         Check (As_Node in Node2D.Node2D'Class, "a wrapped AdaMover is a Node2D in Ada");
         Check (Mover_Class.Get (As_Node) /= null, "Extension.Get from another wrapper");
      end;
      Self.Set_Position ((10.0, 20.0));
   end Ready;

   procedure Process (Self : in out Mover; Delta_Value : Long_Float) is
   begin
      Self.Frames := Self.Frames + 1;
      Self.Elapsed := Self.Elapsed + Delta_Value;
      Self.Set_Position (Self.Get_Position + Vector2'(1.0, 0.0));
      if Self.Frames = 3 then
         Check (Self.Readied, "Ready came before Process");
         Check (Self.Get_Position = (13.0, 20.0), "moved three frames");
         Check (Self.Elapsed > 0.0, "Process gets a delta");
         Self.Get_Tree.Quit (Finish);
      end if;
   end Process;

end Smoke.Mover;
