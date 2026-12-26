--  GENERATED from extension_api.json by tools/generate.py. DO NOT EDIT.
--  Regenerate with: make generate

with Godot.Object;

package Godot.NavigationServer3DManager is

   type NavigationServer3DManager is new Godot.Object.Object with null record;

   --  The engine's one instance of this class.
   function Singleton return NavigationServer3DManager;

   --  A new NavigationServer3DManager, like NavigationServer3DManager.new () in GDScript.
   function Create return NavigationServer3DManager'Class;

   procedure Register_Server
     (Self            : Godot.NavigationServer3DManager.NavigationServer3DManager;
      Name            : Godot.GString;
      Create_Callback : Godot.Callable);

   procedure Set_Default_Server
     (Self     : Godot.NavigationServer3DManager.NavigationServer3DManager;
      Name     : Godot.GString;
      Priority : Integer);

   --  Make Extended, an Ada type derived from NavigationServer3DManager, a new Godot class named Name. Give the
   --  procedures that override Godot's virtual methods (Ready => My_Ready'Access...); leave out the others.
   --  Instantiate at library level, and call Register when your library initializes at the Scene level.
   --  Runs_In_Editor: run the class's code in the editor too, as GDScript's @tool does.
   generic
      type Extended is new Godot.NavigationServer3DManager.NavigationServer3DManager with private;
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

end Godot.NavigationServer3DManager;
