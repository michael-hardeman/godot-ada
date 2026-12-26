--  Leave fault signals to Godot's crash handler, which prints a backtrace and notifies the scene (NOTIFICATION_CRASH).
--  The GNAT runtime would otherwise take them over for the whole process and turn a crash in the engine into an Ada
--  exception unwinding through C++ frames. The cost: an Ada stack overflow crashes instead of raising Storage_Error.
pragma Interrupt_State (Name => SIGSEGV, State => System);
pragma Interrupt_State (Name => SIGBUS, State => System);
pragma Interrupt_State (Name => SIGFPE, State => System);
pragma Interrupt_State (Name => SIGILL, State => System);
pragma Interrupt_State (Name => SIGABRT, State => System);

--  For Linux, macOS and Android. Withed by Godot.Extension; the pragmas hold for the whole library.
package Godot.Fault_Signals is
end Godot.Fault_Signals;
