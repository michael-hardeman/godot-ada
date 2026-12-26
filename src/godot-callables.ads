--  Godot Callables that run Ada code: connect them to signals (Object.Connect), hand them to Tweens, timers, or
--  anything else in Godot that takes a Callable.
--
--  For a method of your own extension class, use the To_Callable of its Extension instance instead: it is tied to
--  the object, so Godot disconnects it from every signal when the object is freed.
--
--  Godot may call a Callable from any thread; data a handler shares with other code is yours to protect.
package Godot.Callables is

   --  An Ada closure: derive from Handler, give your type the data the call needs, and override Call.
   type Handler is abstract tagged null record;

   --  Arguments as the caller passed them. Result starts as NIL; set it to return a value.
   procedure Call (Self : in out Handler; Arguments : Variant_Array; Result : in out Variant) is abstract;

   --  A Callable running a copy of Handler. Godot keeps the copy (so state changed by Call lives in it, not in your
   --  original) and frees it when the last Callable referring to it goes.
   function To_Callable (Handler : Callables.Handler'Class) return Callable;

   --  The same, tied to Target: when Target is freed, Godot disconnects the Callable from every signal and Is_Valid
   --  becomes False.
   function To_Callable (Handler : Callables.Handler'Class; Target : Wrapper'Class) return Callable;

   type Procedure_Access is access procedure (Arguments : Variant_Array);

   --  A Callable running a library-level procedure.
   function To_Callable (Call : not null Procedure_Access) return Callable;

   --  A library-level procedure giving a value: it sets Result. Static methods of extension classes take one.
   type Function_Access is access procedure (Arguments : Variant_Array; Result : in out Variant);

end Godot.Callables;
