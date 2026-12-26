--  Extension classes: Ada types registered as Godot classes. The generated Extension generics fill a Class_Info
--  and call Register; the engine then creates and frees instances and calls virtual methods through here.
--  Not for users.
with System;

private package Godot.Registry is

   --  Call one virtual method of Instance. Arguments is the engine's array of argument addresses; Result is where
   --  a result goes (null when there is none).
   type Virtual_Thunk is access procedure (Instance, Arguments, Result : System.Address);

   --  Make the Ada instance for a new engine object Object (already of the native parent class). Returns its address.
   type Create_Function is access function (Object : System.Address) return System.Address;
   type Free_Procedure is access procedure (Instance : System.Address);

   type Class_Info is limited private;
   type Class_Access is access all Class_Info;

   --  A new class named Name, extending the engine class Parent.
   function New_Class
     (Name, Parent    : Standard.String;
      Create          : not null Create_Function;
      Free            : not null Free_Procedure;
      Runs_In_Editor  : Boolean) return Class_Access;

   --  Make Thunk the class's override of the virtual method Name (as Godot spells it: _ready).
   procedure Add_Virtual (Class : Class_Access; Name : Standard.String; Thunk : not null Virtual_Thunk);

   --  Register the class with the engine. Raises Program_Error if the class is registered already.
   procedure Register (Class : Class_Access);

   --  Unregister every class, in the reverse order of registration.
   procedure Unregister_All;

   --  The address of argument Index (from 1) in the engine's argument array.
   function Argument (Arguments : System.Address; Index : Positive) return System.Address;

   --  The Ada instance of the engine object Object, or null if it is not an instance of Class.
   function Instance_Of (Object : System.Address; Class : Class_Access) return System.Address;

private

   type Text is access constant Standard.String;

   type Virtual_Entry;
   type Virtual_Access is access Virtual_Entry;

   type Virtual_Entry is record
      Name  : Text;
      Thunk : Virtual_Thunk;
      Next  : Virtual_Access;
   end record;

   type Class_Info is limited record
      Name           : Text;
      Parent         : Text;
      Create         : Create_Function;
      Free           : Free_Procedure;
      Runs_In_Editor : Boolean;
      Virtuals       : Virtual_Access;
      Registered     : Boolean := False;
      Next           : Class_Access;
   end record;

end Godot.Registry;
