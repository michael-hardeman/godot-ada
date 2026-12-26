--  GENERATED from extension_api.json by tools/generate.py. DO NOT EDIT.
--  Regenerate with: make generate

with Godot.Object;
with Godot.RefCounted;
limited with Godot.AwaitTweener;
limited with Godot.CallbackTweener;
limited with Godot.IntervalTweener;
limited with Godot.MethodTweener;
limited with Godot.Node;
limited with Godot.PropertyTweener;
limited with Godot.SubtweenTweener;

package Godot.Tween is

   type Tween is new Godot.RefCounted.RefCounted with null record;

   type TweenProcessMode is
     (TWEEN_PROCESS_PHYSICS,
      TWEEN_PROCESS_IDLE);
   for TweenProcessMode use
     (TWEEN_PROCESS_PHYSICS => 0,
      TWEEN_PROCESS_IDLE => 1);
   for TweenProcessMode'Size use 64;

   type TweenPauseMode is
     (TWEEN_PAUSE_BOUND,
      TWEEN_PAUSE_STOP,
      TWEEN_PAUSE_PROCESS);
   for TweenPauseMode use
     (TWEEN_PAUSE_BOUND => 0,
      TWEEN_PAUSE_STOP => 1,
      TWEEN_PAUSE_PROCESS => 2);
   for TweenPauseMode'Size use 64;

   type TransitionType is
     (TRANS_LINEAR,
      TRANS_SINE,
      TRANS_QUINT,
      TRANS_QUART,
      TRANS_QUAD,
      TRANS_EXPO,
      TRANS_ELASTIC,
      TRANS_CUBIC,
      TRANS_CIRC,
      TRANS_BOUNCE,
      TRANS_BACK,
      TRANS_SPRING);
   for TransitionType use
     (TRANS_LINEAR => 0,
      TRANS_SINE => 1,
      TRANS_QUINT => 2,
      TRANS_QUART => 3,
      TRANS_QUAD => 4,
      TRANS_EXPO => 5,
      TRANS_ELASTIC => 6,
      TRANS_CUBIC => 7,
      TRANS_CIRC => 8,
      TRANS_BOUNCE => 9,
      TRANS_BACK => 10,
      TRANS_SPRING => 11);
   for TransitionType'Size use 64;

   type EaseType is
     (EASE_IN,
      EASE_OUT,
      EASE_IN_OUT,
      EASE_OUT_IN);
   for EaseType use
     (EASE_IN => 0,
      EASE_OUT => 1,
      EASE_IN_OUT => 2,
      EASE_OUT_IN => 3);
   for EaseType'Size use 64;

   --  A new Tween, like Tween.new () in GDScript.
   function Create return Tween'Class;

   function Tween_Property
     (Self         : Godot.Tween.Tween;
      Object_Value : Godot.Object.Object'Class;
      Property     : Godot.NodePath;
      Final_Val    : Godot.Variant;
      Duration     : Long_Float) return Godot.PropertyTweener.PropertyTweener'Class;

   function Tween_Interval
     (Self : Godot.Tween.Tween;
      Time : Long_Float) return Godot.IntervalTweener.IntervalTweener'Class;

   function Tween_Callback
     (Self     : Godot.Tween.Tween;
      Callback : Godot.Callable) return Godot.CallbackTweener.CallbackTweener'Class;

   function Tween_Method
     (Self     : Godot.Tween.Tween;
      Method   : Godot.Callable;
      From     : Godot.Variant;
      To       : Godot.Variant;
      Duration : Long_Float) return Godot.MethodTweener.MethodTweener'Class;

   function Tween_Subtween
     (Self     : Godot.Tween.Tween;
      Subtween : Godot.Tween.Tween'Class) return Godot.SubtweenTweener.SubtweenTweener'Class;

   function Tween_Await
     (Self         : Godot.Tween.Tween;
      Signal_Value : Godot.Signal) return Godot.AwaitTweener.AwaitTweener'Class;

   function Custom_Step (Self : Godot.Tween.Tween; Delta_Value : Long_Float) return Boolean;

   procedure Stop (Self : Godot.Tween.Tween);

   procedure Pause (Self : Godot.Tween.Tween);

   procedure Play (Self : Godot.Tween.Tween);

   procedure Kill (Self : Godot.Tween.Tween);

   function Get_Total_Elapsed_Time (Self : Godot.Tween.Tween) return Long_Float;

   function Has_Tweeners (Self : Godot.Tween.Tween) return Boolean;

   function Is_Running (Self : Godot.Tween.Tween) return Boolean;

   function Is_Valid (Self : Godot.Tween.Tween) return Boolean;

   function Bind_Node (Self : Godot.Tween.Tween; Node_Value : Godot.Node.Node'Class) return Godot.Tween.Tween'Class;

   function Set_Process_Mode
     (Self : Godot.Tween.Tween;
      Mode : Godot.Tween.TweenProcessMode) return Godot.Tween.Tween'Class;

   function Set_Pause_Mode
     (Self : Godot.Tween.Tween;
      Mode : Godot.Tween.TweenPauseMode) return Godot.Tween.Tween'Class;

   function Set_Ignore_Time_Scale (Self : Godot.Tween.Tween; Ignore : Boolean := True) return Godot.Tween.Tween'Class;

   function Set_Parallel (Self : Godot.Tween.Tween; Parallel_Value : Boolean := True) return Godot.Tween.Tween'Class;

   function Set_Loops (Self : Godot.Tween.Tween; Loops : Integer := 0) return Godot.Tween.Tween'Class;

   function Get_Loops_Left (Self : Godot.Tween.Tween) return Integer;

   function Set_Speed_Scale (Self : Godot.Tween.Tween; Speed : Float) return Godot.Tween.Tween'Class;

   function Set_Trans (Self : Godot.Tween.Tween; Trans : Godot.Tween.TransitionType) return Godot.Tween.Tween'Class;

   function Set_Ease (Self : Godot.Tween.Tween; Ease : Godot.Tween.EaseType) return Godot.Tween.Tween'Class;

   function Parallel_Value (Self : Godot.Tween.Tween) return Godot.Tween.Tween'Class;

   function Chain (Self : Godot.Tween.Tween) return Godot.Tween.Tween'Class;

   function Interpolate_Value
     (Initial_Value : Godot.Variant;
      Delta_Value   : Godot.Variant;
      Elapsed_Time  : Long_Float;
      Duration      : Long_Float;
      Trans_Type    : Godot.Tween.TransitionType;
      Ease_Type     : Godot.Tween.EaseType) return Godot.Variant;

   --  Make Extended, an Ada type derived from Tween, a new Godot class named Name. Give the procedures that
   --  override Godot's virtual methods (Ready => My_Ready'Access...); leave out the others. Instantiate at
   --  library level, and call Register when your library initializes at the Scene level.
   --  Runs_In_Editor: run the class's code in the editor too, as GDScript's @tool does.
   generic
      type Extended is new Godot.Tween.Tween with private;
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

end Godot.Tween;
