with Godot.Node;

--  Ada nodes processed on Godot's worker threads (process thread group Sub Thread), all at once, each frame hammering
--  what the bindings share between threads: the secondary stack (functions returning String or Wrapper'Class), Ada
--  exceptions, method caches, and the first wrap of many engine classes.
private package Smoke.Threads is

   WORKER_COUNT : constant := 32;
   FRAME_COUNT  : constant := 30;

   type Text is access String;

   type Worker is new Godot.Node.Node with record
      Id        : Natural := 0;
      Frames    : Natural := 0;
      Errors    : Natural := 0;
      First     : Text;          --  The first error, if any.
      Off_Main  : Natural := 0;   --  Frames processed on a thread other than the main one.
      Done      : Boolean := False with Atomic;
   end record;

   procedure Process (Self : in out Worker; Delta_Value : Long_Float);

   package Worker_Class is new Godot.Node.Extension (Worker, "AdaWorker", Process => Process'Access);

   --  Add the workers as children of Parent.
   procedure Start (Parent : Godot.Node.Node'Class);

   --  Whether every worker has done its frames.
   function Finished return Boolean;

   --  Check what the workers saw.
   procedure Report;

end Smoke.Threads;
