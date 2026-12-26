with Ada.Exceptions;
with Interfaces;
with Godot.ClassDB;
with Godot.Object;
with Godot.OS;
with Godot.RefCounted;
with Smoke.Results;

package body Smoke.Threads is

   use Godot;
   use type Interfaces.Unsigned_64;

   CLASSES : constant array (Positive range <>) of access constant String :=
     [new String'("Gradient"), new String'("Curve"), new String'("StyleBoxFlat"), new String'("StyleBoxEmpty"),
      new String'("BoxMesh"), new String'("SphereMesh"), new String'("CapsuleMesh"), new String'("PrismMesh"),
      new String'("CylinderMesh"), new String'("PlaneMesh"), new String'("QuadMesh"), new String'("TorusMesh"),
      new String'("StandardMaterial3D"), new String'("ORMMaterial3D"), new String'("CanvasItemMaterial"),
      new String'("ShaderMaterial"), new String'("Shader"), new String'("Animation"), new String'("AnimationLibrary"),
      new String'("Theme"), new String'("LabelSettings"), new String'("FontVariation"), new String'("PhysicsMaterial"),
      new String'("RectangleShape2D"), new String'("CircleShape2D"), new String'("CapsuleShape2D"),
      new String'("BoxShape3D"), new String'("SphereShape3D"), new String'("ImageTexture"),
      new String'("GradientTexture1D"), new String'("GradientTexture2D"), new String'("AStar2D"),
      new String'("AStar3D"), new String'("RandomNumberGenerator"), new String'("RegEx"), new String'("JSON"),
      new String'("Expression"), new String'("Curve2D"), new String'("Curve3D"), new String'("ArrayMesh")];

   Workers : array (1 .. WORKER_COUNT) of access Worker;

   procedure Fail (Self : in out Worker; What : String) is
   begin
      Self.Errors := Self.Errors + 1;
      if Self.First = null then
         Self.First := new String'(What);
      end if;
   end Fail;

   procedure Process (Self : in out Worker; Delta_Value : Long_Float) is
      Tag : constant String := "w" & Self.Id'Image & " f" & Self.Frames'Image;
   begin
      if Self.Done then
         return;
      end if;
      if OS.Get_Thread_Caller_Id /= OS.Get_Main_Thread_Id then
         Self.Off_Main := Self.Off_Main + 1;
      end if;
      for Round in 1 .. 50 loop
         declare
            Text : constant String := Tag & " r" & Round'Image;
         begin
            if To_String (GString'(+Text)) /= Text then
               Fail (Self, "string round trip: " & Text);
            end if;
            begin
               raise Godot_Error with Text;
            exception
               when Error : Godot_Error =>
                  if Ada.Exceptions.Exception_Message (Error) /= Text then
                     Fail (Self, "exception message: " & Ada.Exceptions.Exception_Message (Error) & " /= " & Text);
                  end if;
            end;
         end;
         if To_String (Self.Get_Name) /= "Worker" & Self.Id'Image then
            Fail (Self, "name: " & To_String (Self.Get_Name));
         end if;
      end loop;
      --  Each worker starts at a different class, so the first wrap of each class races between threads.
      declare
         Index : constant Positive := (Self.Id + Self.Frames) mod CLASSES'Length + 1;
         Made  : constant Wrapper'Class := To_Object (ClassDB.Instantiate (+CLASSES (Index).all));
      begin
         if To_String (Object.Object'Class (Made).Get_Class) /= CLASSES (Index).all then
            Fail (Self, "class: " & To_String (Object.Object'Class (Made).Get_Class));
         elsif Made not in RefCounted.RefCounted'Class
           or else RefCounted.RefCounted'Class (Made).Get_Reference_Count /= 1
         then
            Fail (Self, "references of a new " & CLASSES (Index).all);
         end if;
      end;
      --  Create and free instances of an Ada class here, on this thread.
      for Round in 1 .. 20 loop
         declare
            Made : constant Wrapper'Class := To_Object (ClassDB.Instantiate ("AdaMasked"));
         begin
            if Results.Masked_Class.Get (Made) = null then
               Fail (Self, "Extension.Get of a new AdaMasked");
            end if;
         end;
      end loop;
      Self.Frames := Self.Frames + 1;
      Self.Done := Self.Frames >= FRAME_COUNT;
   exception
      when Error : others =>
         Fail (Self, "exception " & Ada.Exceptions.Exception_Information (Error));
         Self.Done := True;
   end Process;

   procedure Start (Parent : Godot.Node.Node'Class) is
   begin
      for Index in Workers'Range loop
         declare
            Item : constant Node.Node'Class :=
              Node.Node'Class (To_Object (ClassDB.Instantiate ("AdaWorker")));
         begin
            Workers (Index) := Worker_Class.Get (Item);
            Workers (Index).Id := Index;
            Item.Set_Name (+("Worker" & Index'Image));
            Item.Set_Process_Thread_Group (Node.PROCESS_THREAD_GROUP_SUB_THREAD);
            Parent.Add_Child (Item);
         end;
      end loop;
   end Start;

   function Finished return Boolean is (for all Item of Workers => Item.Done);

   procedure Report is
      Errors, Off_Main : Natural := 0;
   begin
      for Item of Workers loop
         Errors := Errors + Item.Errors;
         Off_Main := Off_Main + Item.Off_Main;
         Check (Item.First = null, "worker" & Item.Id'Image & ":" & Item.Errors'Image & " errors, first: "
                & (if Item.First = null then "" else Item.First.all));
         Check (Item.Frames = FRAME_COUNT, "worker" & Item.Id'Image & " frames:" & Item.Frames'Image);
      end loop;
      Check (Off_Main > 0, "workers ran on worker threads:" & Off_Main'Image & " frames");
   end Report;

end Smoke.Threads;
