--  GENERATED from extension_api.json by tools/generate.py. DO NOT EDIT.
--  Regenerate with: make generate

with Godot.Resource;
limited with Godot.Curve;

package Godot.AnimationNodeStateMachineTransition is

   type AnimationNodeStateMachineTransition is new Godot.Resource.Resource with null record;

   type SwitchMode is
     (SWITCH_MODE_IMMEDIATE,
      SWITCH_MODE_SYNC,
      SWITCH_MODE_AT_END);
   for SwitchMode use
     (SWITCH_MODE_IMMEDIATE => 0,
      SWITCH_MODE_SYNC => 1,
      SWITCH_MODE_AT_END => 2);
   for SwitchMode'Size use 64;

   type AdvanceMode is
     (ADVANCE_MODE_DISABLED,
      ADVANCE_MODE_ENABLED,
      ADVANCE_MODE_AUTO);
   for AdvanceMode use
     (ADVANCE_MODE_DISABLED => 0,
      ADVANCE_MODE_ENABLED => 1,
      ADVANCE_MODE_AUTO => 2);
   for AdvanceMode'Size use 64;

   --  A new AnimationNodeStateMachineTransition, like AnimationNodeStateMachineTransition.new () in GDScript.
   function Create return AnimationNodeStateMachineTransition'Class;

   procedure Set_Switch_Mode
     (Self : Godot.AnimationNodeStateMachineTransition.AnimationNodeStateMachineTransition;
      Mode : Godot.AnimationNodeStateMachineTransition.SwitchMode);

   function Get_Switch_Mode
     (Self : Godot.AnimationNodeStateMachineTransition.AnimationNodeStateMachineTransition)
     return Godot.AnimationNodeStateMachineTransition.SwitchMode;

   procedure Set_Advance_Mode
     (Self : Godot.AnimationNodeStateMachineTransition.AnimationNodeStateMachineTransition;
      Mode : Godot.AnimationNodeStateMachineTransition.AdvanceMode);

   function Get_Advance_Mode
     (Self : Godot.AnimationNodeStateMachineTransition.AnimationNodeStateMachineTransition)
     return Godot.AnimationNodeStateMachineTransition.AdvanceMode;

   procedure Set_Advance_Condition
     (Self : Godot.AnimationNodeStateMachineTransition.AnimationNodeStateMachineTransition;
      Name : Godot.StringName);

   function Get_Advance_Condition
     (Self : Godot.AnimationNodeStateMachineTransition.AnimationNodeStateMachineTransition) return Godot.StringName;

   procedure Set_Xfade_Time
     (Self : Godot.AnimationNodeStateMachineTransition.AnimationNodeStateMachineTransition;
      Secs : Float);

   function Get_Xfade_Time
     (Self : Godot.AnimationNodeStateMachineTransition.AnimationNodeStateMachineTransition) return Float;

   procedure Set_Xfade_Curve
     (Self        : Godot.AnimationNodeStateMachineTransition.AnimationNodeStateMachineTransition;
      Curve_Value : Godot.Curve.Curve'Class);

   function Get_Xfade_Curve
     (Self : Godot.AnimationNodeStateMachineTransition.AnimationNodeStateMachineTransition)
     return Godot.Curve.Curve'Class;

   procedure Set_Break_Loop_At_End
     (Self   : Godot.AnimationNodeStateMachineTransition.AnimationNodeStateMachineTransition;
      Enable : Boolean);

   function Is_Loop_Broken_At_End
     (Self : Godot.AnimationNodeStateMachineTransition.AnimationNodeStateMachineTransition) return Boolean;

   procedure Set_Reset
     (Self  : Godot.AnimationNodeStateMachineTransition.AnimationNodeStateMachineTransition;
      Reset : Boolean);

   function Is_Reset
     (Self : Godot.AnimationNodeStateMachineTransition.AnimationNodeStateMachineTransition) return Boolean;

   procedure Set_Priority
     (Self     : Godot.AnimationNodeStateMachineTransition.AnimationNodeStateMachineTransition;
      Priority : Integer);

   function Get_Priority
     (Self : Godot.AnimationNodeStateMachineTransition.AnimationNodeStateMachineTransition) return Integer;

   procedure Set_Advance_Expression
     (Self : Godot.AnimationNodeStateMachineTransition.AnimationNodeStateMachineTransition;
      Text : Godot.GString);

   function Get_Advance_Expression
     (Self : Godot.AnimationNodeStateMachineTransition.AnimationNodeStateMachineTransition) return Godot.GString;

   --  Make Extended, an Ada type derived from AnimationNodeStateMachineTransition, a new Godot class named Name.
   --  Give the procedures that override Godot's virtual methods (Ready => My_Ready'Access...); leave out the
   --  others. Instantiate at library level, and call Register when your library initializes at the Scene level.
   --  Runs_In_Editor: run the class's code in the editor too, as GDScript's @tool does.
   generic
      type Extended is new Godot.AnimationNodeStateMachineTransition.AnimationNodeStateMachineTransition with private;
      Name : Standard.String;
      Runs_In_Editor : Boolean := False;
      Setup_Local_To_Scene :
        access procedure
          (Self : in out Extended) := null;
      Get_Rid :
        access function
          (Self : in out Extended)
          return Godot.RID := null;
      Reset_State :
        access procedure
          (Self : in out Extended) := null;
      Set_Path_Cache :
        access procedure
          (Self : in out Extended;
           Path : Godot.GString) := null;
   package Extension is

      procedure Register;

      --  The Ada object of Item, or null if Item is not an instance of this class.
      function Get (Item : Godot.Wrapper'Class) return access Extended;

   end Extension;

private

   --  Tell the runtime about this class, as the package elaborates.
   procedure Register;

end Godot.AnimationNodeStateMachineTransition;
