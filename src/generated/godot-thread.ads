--  GENERATED from extension_api.json by tools/generate.py. DO NOT EDIT.
--  Regenerate with: make generate

with Godot.Global_Scope;
with Godot.RefCounted;

package Godot.Thread is

   type Thread is new Godot.RefCounted.RefCounted with null record;

   type Priority is
     (PRIORITY_LOW,
      PRIORITY_NORMAL,
      PRIORITY_HIGH);
   for Priority use
     (PRIORITY_LOW => 0,
      PRIORITY_NORMAL => 1,
      PRIORITY_HIGH => 2);
   for Priority'Size use 64;

   --  A new Thread, like Thread.new () in GDScript.
   function Create return Thread'Class;

   function Start
     (Self           : Godot.Thread.Thread;
      Callable_Value : Godot.Callable;
      Priority_Value : Godot.Thread.Priority := Godot.Thread.PRIORITY_NORMAL) return Godot.Global_Scope.Error;

   function Get_Id (Self : Godot.Thread.Thread) return Godot.GString;

   function Is_Started (Self : Godot.Thread.Thread) return Boolean;

   function Is_Alive (Self : Godot.Thread.Thread) return Boolean;

   function Wait_To_Finish (Self : Godot.Thread.Thread) return Godot.Variant;

   procedure Set_Thread_Safety_Checks_Enabled (Enabled : Boolean);

   function Is_Main_Thread return Boolean;

   --  Make Extended, an Ada type derived from Thread, a new Godot class named Name. Give the procedures that
   --  override Godot's virtual methods (Ready => My_Ready'Access...); leave out the others. Instantiate at
   --  library level, and call Register when your library initializes at the Scene level.
   --  Runs_In_Editor: run the class's code in the editor too, as GDScript's @tool does.
   generic
      type Extended is new Godot.Thread.Thread with private;
      Name : Standard.String;
      Runs_In_Editor : Boolean := False;
   package Extension is

      procedure Register;

      --  The Ada object of Item, or null if Item is not an instance of this class.
      function Get (Item : Godot.Wrapper'Class) return access Extended;

   end Extension;

private

   --  Tell the runtime about this class, as the package elaborates.
   procedure Register;

end Godot.Thread;
