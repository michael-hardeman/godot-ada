--  GENERATED from extension_api.json by tools/generate.py. DO NOT EDIT.
--  Regenerate with: make generate

with Godot.Node;
limited with Godot.InputEvent;

package Godot.Timer is

   type Timer is new Godot.Node.Node with null record;

   type TimerProcessCallback is
     (TIMER_PROCESS_PHYSICS,
      TIMER_PROCESS_IDLE);
   for TimerProcessCallback use
     (TIMER_PROCESS_PHYSICS => 0,
      TIMER_PROCESS_IDLE => 1);
   for TimerProcessCallback'Size use 64;

   --  A new Timer, like Timer.new () in GDScript.
   function Create return Timer'Class;

   procedure Set_Wait_Time (Self : Godot.Timer.Timer; Time_Sec : Long_Float);

   function Get_Wait_Time (Self : Godot.Timer.Timer) return Long_Float;

   procedure Set_One_Shot (Self : Godot.Timer.Timer; Enable : Boolean);

   function Is_One_Shot (Self : Godot.Timer.Timer) return Boolean;

   procedure Set_Autostart (Self : Godot.Timer.Timer; Enable : Boolean);

   function Has_Autostart (Self : Godot.Timer.Timer) return Boolean;

   procedure Start (Self : Godot.Timer.Timer; Time_Sec : Long_Float := -1.0);

   procedure Stop (Self : Godot.Timer.Timer);

   procedure Set_Paused (Self : Godot.Timer.Timer; Paused : Boolean);

   function Is_Paused (Self : Godot.Timer.Timer) return Boolean;

   procedure Set_Ignore_Time_Scale (Self : Godot.Timer.Timer; Ignore : Boolean);

   function Is_Ignoring_Time_Scale (Self : Godot.Timer.Timer) return Boolean;

   function Is_Stopped (Self : Godot.Timer.Timer) return Boolean;

   function Get_Time_Left (Self : Godot.Timer.Timer) return Long_Float;

   procedure Set_Timer_Process_Callback (Self : Godot.Timer.Timer; Callback : Godot.Timer.TimerProcessCallback);

   function Get_Timer_Process_Callback (Self : Godot.Timer.Timer) return Godot.Timer.TimerProcessCallback;

   --  Make Extended, an Ada type derived from Timer, a new Godot class named Name. Give the procedures that
   --  override Godot's virtual methods (Ready => My_Ready'Access...); leave out the others. Instantiate at
   --  library level, and call Register when your library initializes at the Scene level.
   --  Runs_In_Editor: run the class's code in the editor too, as GDScript's @tool does.
   generic
      type Extended is new Godot.Timer.Timer with private;
      Name : Standard.String;
      Runs_In_Editor : Boolean := False;
      Process :
        access procedure
          (Self        : in out Extended;
           Delta_Value : Long_Float) := null;
      Physics_Process :
        access procedure
          (Self        : in out Extended;
           Delta_Value : Long_Float) := null;
      Enter_Tree :
        access procedure
          (Self : in out Extended) := null;
      Exit_Tree :
        access procedure
          (Self : in out Extended) := null;
      Ready :
        access procedure
          (Self : in out Extended) := null;
      Get_Configuration_Warnings :
        access function
          (Self : in out Extended)
          return Godot.PackedStringArray := null;
      Get_Accessibility_Configuration_Warnings :
        access function
          (Self : in out Extended)
          return Godot.PackedStringArray := null;
      Input :
        access procedure
          (Self  : in out Extended;
           Event : Godot.InputEvent.InputEvent'Class) := null;
      Shortcut_Input :
        access procedure
          (Self  : in out Extended;
           Event : Godot.InputEvent.InputEvent'Class) := null;
      Unhandled_Input :
        access procedure
          (Self  : in out Extended;
           Event : Godot.InputEvent.InputEvent'Class) := null;
      Unhandled_Key_Input :
        access procedure
          (Self  : in out Extended;
           Event : Godot.InputEvent.InputEvent'Class) := null;
      Get_Focused_Accessibility_Element :
        access function
          (Self : in out Extended)
          return Godot.RID := null;
   package Extension is

      procedure Register;

      --  The Ada object of Item, or null if Item is not an instance of this class.
      function Get (Item : Godot.Wrapper'Class) return access Extended;

   end Extension;

private

   --  Tell the runtime about this class, as the package elaborates.
   procedure Register;

end Godot.Timer;
