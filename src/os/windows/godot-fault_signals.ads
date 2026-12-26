--  Leave fault signals to Godot's crash handler, as on POSIX (see the POSIX version of this unit). Windows has no
--  SIGBUS, and reports access violations as structured exceptions, not signals. Untested: how GNAT's exception
--  handling and Godot's crash handler share a structured exception raised in Ada code.
pragma Interrupt_State (Name => SIGSEGV, State => System);
pragma Interrupt_State (Name => SIGFPE, State => System);
pragma Interrupt_State (Name => SIGILL, State => System);
pragma Interrupt_State (Name => SIGABRT, State => System);

--  For Windows. Withed by Godot.Extension; the pragmas hold for the whole library.
package Godot.Fault_Signals is
end Godot.Fault_Signals;
