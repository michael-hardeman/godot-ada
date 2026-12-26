--  GENERATED from extension_api.json by tools/generate.py. DO NOT EDIT.
--  Regenerate with: make generate

with Godot.XRNode3D;
limited with Godot.InputEvent;
limited with Godot.XRPositionalTracker;

package Godot.XRController3D is

   type XRController3D is new Godot.XRNode3D.XRNode3D with null record;

   --  A new XRController3D, like XRController3D.new () in GDScript.
   function Create return XRController3D'Class;

   function Is_Button_Pressed (Self : Godot.XRController3D.XRController3D; Name : Godot.StringName) return Boolean;

   function Get_Input (Self : Godot.XRController3D.XRController3D; Name : Godot.StringName) return Godot.Variant;

   function Get_Float (Self : Godot.XRController3D.XRController3D; Name : Godot.StringName) return Float;

   function Get_Vector_2 (Self : Godot.XRController3D.XRController3D; Name : Godot.StringName) return Godot.Vector2;

   function Get_Tracker_Hand
     (Self : Godot.XRController3D.XRController3D) return Godot.XRPositionalTracker.TrackerHand;

   --  Make Extended, an Ada type derived from XRController3D, a new Godot class named Name. Give the procedures
   --  that override Godot's virtual methods (Ready => My_Ready'Access...); leave out the others. Instantiate at
   --  library level, and call Register when your library initializes at the Scene level.
   --  Runs_In_Editor: run the class's code in the editor too, as GDScript's @tool does.
   generic
      type Extended is new Godot.XRController3D.XRController3D with private;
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

end Godot.XRController3D;
