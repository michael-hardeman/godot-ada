--  GENERATED from extension_api.json by tools/generate.py. DO NOT EDIT.
--  Regenerate with: make generate

with Godot.AnimationMixer;
with Interfaces;
limited with Godot.Animation;
limited with Godot.InputEvent;
limited with Godot.Tween;

package Godot.AnimationPlayer is

   type AnimationPlayer is new Godot.AnimationMixer.AnimationMixer with null record;

   type AnimationProcessCallback is
     (ANIMATION_PROCESS_PHYSICS,
      ANIMATION_PROCESS_IDLE,
      ANIMATION_PROCESS_MANUAL);
   for AnimationProcessCallback use
     (ANIMATION_PROCESS_PHYSICS => 0,
      ANIMATION_PROCESS_IDLE => 1,
      ANIMATION_PROCESS_MANUAL => 2);
   for AnimationProcessCallback'Size use 64;

   type AnimationMethodCallMode is
     (ANIMATION_METHOD_CALL_DEFERRED,
      ANIMATION_METHOD_CALL_IMMEDIATE);
   for AnimationMethodCallMode use
     (ANIMATION_METHOD_CALL_DEFERRED => 0,
      ANIMATION_METHOD_CALL_IMMEDIATE => 1);
   for AnimationMethodCallMode'Size use 64;

   --  A new AnimationPlayer, like AnimationPlayer.new () in GDScript.
   function Create return AnimationPlayer'Class;

   procedure Animation_Set_Next
     (Self           : Godot.AnimationPlayer.AnimationPlayer;
      Animation_From : Godot.StringName;
      Animation_To   : Godot.StringName);

   function Animation_Get_Next
     (Self           : Godot.AnimationPlayer.AnimationPlayer;
      Animation_From : Godot.StringName) return Godot.StringName;

   procedure Set_Blend_Time
     (Self           : Godot.AnimationPlayer.AnimationPlayer;
      Animation_From : Godot.StringName;
      Animation_To   : Godot.StringName;
      Sec            : Long_Float);

   function Get_Blend_Time
     (Self           : Godot.AnimationPlayer.AnimationPlayer;
      Animation_From : Godot.StringName;
      Animation_To   : Godot.StringName) return Long_Float;

   procedure Set_Default_Blend_Time (Self : Godot.AnimationPlayer.AnimationPlayer; Sec : Long_Float);

   function Get_Default_Blend_Time (Self : Godot.AnimationPlayer.AnimationPlayer) return Long_Float;

   procedure Set_Auto_Capture (Self : Godot.AnimationPlayer.AnimationPlayer; Auto_Capture : Boolean);

   function Is_Auto_Capture (Self : Godot.AnimationPlayer.AnimationPlayer) return Boolean;

   procedure Set_Auto_Capture_Duration
     (Self                  : Godot.AnimationPlayer.AnimationPlayer;
      Auto_Capture_Duration : Long_Float);

   function Get_Auto_Capture_Duration (Self : Godot.AnimationPlayer.AnimationPlayer) return Long_Float;

   procedure Set_Auto_Capture_Transition_Type
     (Self                         : Godot.AnimationPlayer.AnimationPlayer;
      Auto_Capture_Transition_Type : Godot.Tween.TransitionType);

   function Get_Auto_Capture_Transition_Type
     (Self : Godot.AnimationPlayer.AnimationPlayer) return Godot.Tween.TransitionType;

   procedure Set_Auto_Capture_Ease_Type
     (Self                   : Godot.AnimationPlayer.AnimationPlayer;
      Auto_Capture_Ease_Type : Godot.Tween.EaseType);

   function Get_Auto_Capture_Ease_Type (Self : Godot.AnimationPlayer.AnimationPlayer) return Godot.Tween.EaseType;

   procedure Play
     (Self         : Godot.AnimationPlayer.AnimationPlayer;
      Name         : Godot.StringName := +"";
      Custom_Blend : Long_Float := -1.0;
      Custom_Speed : Float := 1.0;
      From_End     : Boolean := False);

   procedure Play_Section_With_Markers
     (Self         : Godot.AnimationPlayer.AnimationPlayer;
      Name         : Godot.StringName := +"";
      Start_Marker : Godot.StringName := +"";
      End_Marker   : Godot.StringName := +"";
      Custom_Blend : Long_Float := -1.0;
      Custom_Speed : Float := 1.0;
      From_End     : Boolean := False);

   procedure Play_Section
     (Self         : Godot.AnimationPlayer.AnimationPlayer;
      Name         : Godot.StringName := +"";
      Start_Time   : Long_Float := -1.0;
      End_Time     : Long_Float := -1.0;
      Custom_Blend : Long_Float := -1.0;
      Custom_Speed : Float := 1.0;
      From_End     : Boolean := False);

   procedure Play_Backwards
     (Self         : Godot.AnimationPlayer.AnimationPlayer;
      Name         : Godot.StringName := +"";
      Custom_Blend : Long_Float := -1.0);

   procedure Play_Section_With_Markers_Backwards
     (Self         : Godot.AnimationPlayer.AnimationPlayer;
      Name         : Godot.StringName := +"";
      Start_Marker : Godot.StringName := +"";
      End_Marker   : Godot.StringName := +"";
      Custom_Blend : Long_Float := -1.0);

   procedure Play_Section_Backwards
     (Self         : Godot.AnimationPlayer.AnimationPlayer;
      Name         : Godot.StringName := +"";
      Start_Time   : Long_Float := -1.0;
      End_Time     : Long_Float := -1.0;
      Custom_Blend : Long_Float := -1.0);

   procedure Play_With_Capture
     (Self         : Godot.AnimationPlayer.AnimationPlayer;
      Name         : Godot.StringName := +"";
      Duration     : Long_Float := -1.0;
      Custom_Blend : Long_Float := -1.0;
      Custom_Speed : Float := 1.0;
      From_End     : Boolean := False;
      Trans_Type   : Godot.Tween.TransitionType;
      Ease_Type    : Godot.Tween.EaseType);

   procedure Pause (Self : Godot.AnimationPlayer.AnimationPlayer);

   procedure Stop (Self : Godot.AnimationPlayer.AnimationPlayer; Keep_State : Boolean := False);

   function Is_Playing (Self : Godot.AnimationPlayer.AnimationPlayer) return Boolean;

   function Is_Animation_Active (Self : Godot.AnimationPlayer.AnimationPlayer) return Boolean;

   procedure Set_Current_Animation (Self : Godot.AnimationPlayer.AnimationPlayer; Animation : Godot.StringName);

   function Get_Current_Animation (Self : Godot.AnimationPlayer.AnimationPlayer) return Godot.StringName;

   procedure Set_Assigned_Animation (Self : Godot.AnimationPlayer.AnimationPlayer; Animation : Godot.StringName);

   function Get_Assigned_Animation (Self : Godot.AnimationPlayer.AnimationPlayer) return Godot.StringName;

   procedure Queue (Self : Godot.AnimationPlayer.AnimationPlayer; Name : Godot.StringName);

   function Get_Queue (Self : Godot.AnimationPlayer.AnimationPlayer) return Godot.GArray;

   procedure Clear_Queue (Self : Godot.AnimationPlayer.AnimationPlayer);

   procedure Set_Speed_Scale (Self : Godot.AnimationPlayer.AnimationPlayer; Speed : Float);

   function Get_Speed_Scale (Self : Godot.AnimationPlayer.AnimationPlayer) return Float;

   function Get_Playing_Speed (Self : Godot.AnimationPlayer.AnimationPlayer) return Float;

   procedure Set_Autoplay (Self : Godot.AnimationPlayer.AnimationPlayer; Name : Godot.StringName);

   function Get_Autoplay (Self : Godot.AnimationPlayer.AnimationPlayer) return Godot.StringName;

   procedure Set_Movie_Quit_On_Finish_Enabled (Self : Godot.AnimationPlayer.AnimationPlayer; Enabled : Boolean);

   function Is_Movie_Quit_On_Finish_Enabled (Self : Godot.AnimationPlayer.AnimationPlayer) return Boolean;

   procedure Set_Clear_Cache_On_Stop_Enabled (Self : Godot.AnimationPlayer.AnimationPlayer; Enabled : Boolean);

   function Is_Clear_Cache_On_Stop_Enabled (Self : Godot.AnimationPlayer.AnimationPlayer) return Boolean;

   function Get_Current_Animation_Position (Self : Godot.AnimationPlayer.AnimationPlayer) return Long_Float;

   function Get_Current_Animation_Length (Self : Godot.AnimationPlayer.AnimationPlayer) return Long_Float;

   procedure Set_Section_With_Markers
     (Self         : Godot.AnimationPlayer.AnimationPlayer;
      Start_Marker : Godot.StringName := +"";
      End_Marker   : Godot.StringName := +"");

   procedure Set_Section
     (Self       : Godot.AnimationPlayer.AnimationPlayer;
      Start_Time : Long_Float := -1.0;
      End_Time   : Long_Float := -1.0);

   procedure Reset_Section (Self : Godot.AnimationPlayer.AnimationPlayer);

   function Get_Section_Start_Time (Self : Godot.AnimationPlayer.AnimationPlayer) return Long_Float;

   function Get_Section_End_Time (Self : Godot.AnimationPlayer.AnimationPlayer) return Long_Float;

   function Has_Section (Self : Godot.AnimationPlayer.AnimationPlayer) return Boolean;

   procedure Seek
     (Self        : Godot.AnimationPlayer.AnimationPlayer;
      Seconds     : Long_Float;
      Update      : Boolean := False;
      Update_Only : Boolean := False);

   procedure Set_Process_Callback
     (Self : Godot.AnimationPlayer.AnimationPlayer;
      Mode : Godot.AnimationPlayer.AnimationProcessCallback);

   function Get_Process_Callback
     (Self : Godot.AnimationPlayer.AnimationPlayer) return Godot.AnimationPlayer.AnimationProcessCallback;

   procedure Set_Method_Call_Mode
     (Self : Godot.AnimationPlayer.AnimationPlayer;
      Mode : Godot.AnimationPlayer.AnimationMethodCallMode);

   function Get_Method_Call_Mode
     (Self : Godot.AnimationPlayer.AnimationPlayer) return Godot.AnimationPlayer.AnimationMethodCallMode;

   procedure Set_Root (Self : Godot.AnimationPlayer.AnimationPlayer; Path : Godot.NodePath);

   function Get_Root (Self : Godot.AnimationPlayer.AnimationPlayer) return Godot.NodePath;

   --  Make Extended, an Ada type derived from AnimationPlayer, a new Godot class named Name. Give the procedures
   --  that override Godot's virtual methods (Ready => My_Ready'Access...); leave out the others. Instantiate at
   --  library level, and call Register when your library initializes at the Scene level.
   --  Runs_In_Editor: run the class's code in the editor too, as GDScript's @tool does.
   generic
      type Extended is new Godot.AnimationPlayer.AnimationPlayer with private;
      Name : Standard.String;
      Runs_In_Editor : Boolean := False;
      Post_Process_Key_Value :
        access function
          (Self            : in out Extended;
           Animation_Value : Godot.Animation.Animation'Class;
           Track           : Integer;
           Value           : Godot.Variant;
           Object_Id       : Interfaces.Unsigned_64;
           Object_Sub_Idx  : Integer)
          return Godot.Variant := null;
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

end Godot.AnimationPlayer;
