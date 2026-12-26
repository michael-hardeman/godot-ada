--  GENERATED from extension_api.json by tools/generate.py. DO NOT EDIT.
--  Regenerate with: make generate

with Godot.Object;

package Godot.MainLoop is

   type MainLoop is new Godot.Object.Object with null record;

   NOTIFICATION_OS_MEMORY_WARNING : constant := 2009;
   NOTIFICATION_TRANSLATION_CHANGED : constant := 2010;
   NOTIFICATION_WM_ABOUT : constant := 2011;
   NOTIFICATION_CRASH : constant := 2012;
   NOTIFICATION_OS_IME_UPDATE : constant := 2013;
   NOTIFICATION_APPLICATION_RESUMED : constant := 2014;
   NOTIFICATION_APPLICATION_PAUSED : constant := 2015;
   NOTIFICATION_APPLICATION_FOCUS_IN : constant := 2016;
   NOTIFICATION_APPLICATION_FOCUS_OUT : constant := 2017;
   NOTIFICATION_TEXT_SERVER_CHANGED : constant := 2018;
   NOTIFICATION_APPLICATION_PIP_MODE_ENTERED : constant := 2019;
   NOTIFICATION_APPLICATION_PIP_MODE_EXITED : constant := 2020;

   --  A new MainLoop, like MainLoop.new () in GDScript.
   function Create return MainLoop'Class;

   --  Make Extended, an Ada type derived from MainLoop, a new Godot class named Name. Give the procedures that
   --  override Godot's virtual methods (Ready => My_Ready'Access...); leave out the others. Instantiate at
   --  library level, and call Register when your library initializes at the Scene level.
   --  Runs_In_Editor: run the class's code in the editor too, as GDScript's @tool does.
   generic
      type Extended is new Godot.MainLoop.MainLoop with private;
      Name : Standard.String;
      Runs_In_Editor : Boolean := False;
      Initialize :
        access procedure
          (Self : in out Extended) := null;
      Physics_Process :
        access function
          (Self        : in out Extended;
           Delta_Value : Long_Float)
          return Boolean := null;
      Process :
        access function
          (Self        : in out Extended;
           Delta_Value : Long_Float)
          return Boolean := null;
      Finalize :
        access procedure
          (Self : in out Extended) := null;
   package Extension is

      procedure Register;

      --  The Ada object of Item, or null if Item is not an instance of this class.
      function Get (Item : Godot.Wrapper'Class) return access Extended;

   end Extension;

private

   --  Tell the runtime about this class, as the package elaborates.
   procedure Register;

end Godot.MainLoop;
