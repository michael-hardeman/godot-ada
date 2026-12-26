--  Leave fault signals to Godot's crash handler, which prints a backtrace and notifies the scene (NOTIFICATION_CRASH).
--  The GNAT runtime would otherwise take them over for the whole process and turn a crash in the engine into an Ada
--  exception unwinding through C++ frames. The cost: an Ada stack overflow crashes instead of raising Storage_Error.
pragma Interrupt_State (Name => SIGSEGV, State => System);
pragma Interrupt_State (Name => SIGBUS, State => System);
pragma Interrupt_State (Name => SIGFPE, State => System);
pragma Interrupt_State (Name => SIGILL, State => System);
pragma Interrupt_State (Name => SIGABRT, State => System);

--  The entry point Godot calls when it loads your library, and the hooks you register for each initialization level.
--
--  In your .gdextension file:
--
--     [configuration]
--     entry_symbol = "godot_ada_init"
--     compatibility_minimum = "4.8"
--
--  In the spec of a package listed in your library project's Library_Interface:
--
--     with Godot.Extension;
--     package My_Game is
--        procedure Initialize (Level : Godot.Extension.Initialization_Level);
--        package Extension is new Godot.Extension.Library (Initialize'Access);
--     end My_Game;
--
--  Initialize is called once per level as the engine starts; register your classes at the Scene level.
--
--  Threads. Godot may call your code from its worker threads: Process of nodes in a Sub Thread process group,
--  threaded resource loading, WorkerThreadPool tasks, physics on its own thread. The bindings are safe to use from
--  any of them. What stays yours:
--  * Data your Ada objects share between threads: protect it, as in any Ada program (protected objects, atomics).
--  * Registering classes and signals: do it in Initialize, which runs on the main thread.
--  * The Ada object Extension.Get returns lives as long as its engine object. Use it only while a wrapper keeps the
--    object alive, and not once another thread may have freed the object.
--  * Each Godot thread that enters Ada keeps a small GNAT record (its secondary stack and exception state) until the
--    program exits. Godot's own threads are few and long-lived; a game that starts threads of its own and calls Ada
--    from each should reuse them.
--
--  Speed. The bindings link GNAT's tasking runtime, and in a program with tasks every `for X of V` over an
--  Ada.Containers container finalizes its iterator under one lock for the whole runtime. In a hot loop over small
--  vectors that is about 25 times slower than indexing with V.Element (I), and slower still when several threads do
--  it at once (four threads took ten times as long as one). V (I) and V.Reference (I) take no lock but finalize a
--  reference each: about 40 times slower than V.Element (I) unless the unit says pragma Suppress (Container_Checks).
--  In code that runs every frame, read with Element, write with Replace_Element or Swap, and loop over indices.
private with Godot.Thin;

package Godot.Extension is

   --  The engine starts up in these levels, in order, and shuts down in reverse order.
   type Initialization_Level is (Core, Servers, Scene, Editor);

   type Level_Procedure is access procedure (Level : Initialization_Level);

   --  Instantiate exactly once per library, at library level: it exports the godot_ada_init entry symbol.
   --  Initialize and Deinitialize are called once for every level. Minimum_Level is the lowest level your library
   --  needs: Core or Servers mean the editor must restart, rather than reload, to pick up a rebuilt library.
   generic
      Initialize    : not null Level_Procedure;
      Deinitialize  : Level_Procedure := null;
      Minimum_Level : Initialization_Level := Scene;
   package Library is
   private
      --  One entry symbol per library is the point; linking two instances fails, as it should.
      pragma Warnings (Off, "all instances of ""Entry_Point"" will have the same external name");
      function Entry_Point
        (Get_Proc_Address : Thin.GDExtensionInterfaceGetProcAddress;
         Library          : Thin.GDExtensionClassLibraryPtr;
         Initialization   : access Thin.GDExtensionInitialization) return Thin.GDExtensionBool
        with Export, Convention => C, External_Name => "godot_ada_init";
      pragma Warnings (On, "all instances of ""Entry_Point"" will have the same external name");
   end Library;

private

   function Start
     (Get_Proc_Address : Thin.GDExtensionInterfaceGetProcAddress;
      Library          : Thin.GDExtensionClassLibraryPtr;
      Initialization   : access Thin.GDExtensionInitialization;
      Initialize       : not null Level_Procedure;
      Deinitialize     : Level_Procedure;
      Minimum_Level    : Initialization_Level) return Thin.GDExtensionBool;

end Godot.Extension;
