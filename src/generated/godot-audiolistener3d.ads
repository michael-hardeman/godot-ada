--  GENERATED from extension_api.json by tools/generate.py. DO NOT EDIT.
--  Regenerate with: make generate

with Godot.Node3D;
limited with Godot.InputEvent;

package Godot.AudioListener3D is

   type AudioListener3D is new Godot.Node3D.Node3D with null record;

   type DopplerTracking is
     (DOPPLER_TRACKING_DISABLED,
      DOPPLER_TRACKING_IDLE_STEP,
      DOPPLER_TRACKING_PHYSICS_STEP);
   for DopplerTracking use
     (DOPPLER_TRACKING_DISABLED => 0,
      DOPPLER_TRACKING_IDLE_STEP => 1,
      DOPPLER_TRACKING_PHYSICS_STEP => 2);
   for DopplerTracking'Size use 64;

   --  A new AudioListener3D, like AudioListener3D.new () in GDScript.
   function Create return AudioListener3D'Class;

   procedure Make_Current (Self : Godot.AudioListener3D.AudioListener3D);

   procedure Clear_Current (Self : Godot.AudioListener3D.AudioListener3D);

   function Is_Current (Self : Godot.AudioListener3D.AudioListener3D) return Boolean;

   function Get_Listener_Transform (Self : Godot.AudioListener3D.AudioListener3D) return Godot.Transform3D;

   procedure Set_Doppler_Tracking
     (Self : Godot.AudioListener3D.AudioListener3D;
      Mode : Godot.AudioListener3D.DopplerTracking);

   function Get_Doppler_Tracking
     (Self : Godot.AudioListener3D.AudioListener3D) return Godot.AudioListener3D.DopplerTracking;

   --  Make Extended, an Ada type derived from AudioListener3D, a new Godot class named Name. Give the procedures
   --  that override Godot's virtual methods (Ready => My_Ready'Access...); leave out the others. Instantiate at
   --  library level, and call Register when your library initializes at the Scene level.
   --  Runs_In_Editor: run the class's code in the editor too, as GDScript's @tool does.
   generic
      type Extended is new Godot.AudioListener3D.AudioListener3D with private;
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

end Godot.AudioListener3D;
