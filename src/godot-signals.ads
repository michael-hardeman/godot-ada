--  The arguments of a signal you add to an extension class with its Extension instance's Add_Signal:
--
--     Emitter_Class.Add_Signal ("hit", [("amount", Godot.TYPE_INT)]);
--
--  Emit it with Emit_Signal, connect to it with Connect (both of Godot.Object). The methods you add with Add_Method
--  name and type their arguments the same way. TYPE_NIL stands for any Variant. The typed generics of an Extension
--  (Signal_0 .. Signal_4, Function_0 .. Function_4...) build these lists for you, from Ada types.
package Godot.Signals is

   type Argument is record
      Name : StringName;
      Kind : Variant_Type;
   end record;

   type Argument_List is array (Positive range <>) of Argument;

   NO_ARGUMENTS : constant Argument_List (1 .. 0) := [];

end Godot.Signals;
