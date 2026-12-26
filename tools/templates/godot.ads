with Ada.Finalization;
with Interfaces;
with System;

--  Godot's built-in types, as GDScript has them: Vector2, Color, GString, GArray, Dictionary, Variant...
--  Engine classes are in child packages named after the class: Godot.Node, Godot.Node2D, Godot.Input...
--
--  Names: types keep Godot's spelling (Vector2i, Transform2D). Godot's String, Array and Range are GString, GArray and
--  GRange, since Ada already uses those names. Methods and parameters are Ada style: get_node is Get_Node.
--  Godot's int is Long_Long_Integer and float is Long_Float, unless the API says the value is 32-bit.
--
--  Values of the types with storage in the engine (GString, GArray, Dictionary, Variant...) can only exist while
--  the engine has your library loaded: declare them in subprograms and records, never at library level.
package Godot is

   --  Every engine object is a Wrapper: a reference to an object that lives in the engine. Copying a wrapper copies
   --  the reference, not the object. A wrapper of a RefCounted object (a Resource, for example) keeps it alive.
   type Wrapper is abstract tagged private;

   --  A default-initialized wrapper refers to no object. Pass one where Godot accepts null.
   function Is_Null (Item : Wrapper'Class) return Boolean;

   --  The engine object, for calls through Godot.Thin. Item keeps it alive while you use it.
   function Handle (Item : Wrapper'Class) return System.Address;

   --  The engine refused or could not do what was asked; the message says what.
   Godot_Error : exception;

   ---------------
   -- Built-ins --
   ---------------

--  @@visible@@

private

   type Wrapper is abstract new Ada.Finalization.Controlled with record
      Handle  : System.Address := System.Null_Address;
      --  The wrapper owns one reference of a RefCounted object.
      Counted : Boolean := False;
   end record;

   overriding procedure Adjust (Self : in out Wrapper);
   overriding procedure Finalize (Self : in out Wrapper);

   function Handle (Item : Wrapper'Class) return System.Address is (Item.Handle);

   function Is_Null (Item : Wrapper'Class) return Boolean is (System."=" (Item.Handle, System.Null_Address));

   --  Storage for a value the engine manages, 8-byte aligned.
   type Native_Storage is array (Positive range <>) of Interfaces.Unsigned_64
     with Convention => C;

--  @@private@@

end Godot;
