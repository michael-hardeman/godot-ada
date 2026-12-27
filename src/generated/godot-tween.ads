--  GENERATED from extension_api.json by tools/generate.py. DO NOT EDIT.
--  Regenerate with: make generate

with Godot.Callables;
with Godot.Classes;
with Godot.Global_Scope;
with Godot.Object;
with Godot.Properties;
with Godot.RefCounted;
with Godot.Signals;
limited with Godot.AwaitTweener;
limited with Godot.CallbackTweener;
limited with Godot.IntervalTweener;
limited with Godot.MethodTweener;
limited with Godot.Node;
limited with Godot.PropertyTweener;
limited with Godot.SubtweenTweener;

package Godot.Tween is

   --  Lightweight object used for general-purpose animation via script, using Tweeners.
   --
   --  Tweens are mostly useful for animations requiring a numerical property to be interpolated over a range of
   --  values. The name tween comes from in-betweening, an animation technique where you specify keyframes and
   --  the computer interpolates the frames that appear between them. Animating something with a Tween is called
   --  tweening.
   --  Tween is more suited than AnimationPlayer for animations where you don't know the final values in advance.
   --  For example, interpolating a dynamically-chosen camera zoom value is best done with a Tween; it would be
   --  difficult to do the same thing with an AnimationPlayer node. Tweens are also more light-weight than
   --  AnimationPlayer, so they are very much suited for simple animations or general tasks that don't require
   --  visual tweaking provided by the editor. They can be used in a "fire-and-forget" manner for some logic that
   --  normally would be done by code. You can e.g. make something shoot periodically by using a looped
   --  CallbackTweener with a delay.
   --  A Tween can be created by using either SceneTree.Create_Tween or Node.Create_Tween. Tweens created
   --  manually (i.e. by using Tween.new()) are invalid and can't be used for tweening values.
   --  A tween animation is created by adding Tweeners to the Tween object, using Tween_Property, Tween_Interval,
   --  Tween_Callback, Tween_Method, Tween_Subtween, or Tween_Await:
   --
   --    var tween = get_tree().create_tween()
   --    tween.tween_property($Sprite, "modulate", Color.RED, 1.0)
   --    tween.tween_property($Sprite, "scale", Vector2(), 1.0)
   --    tween.tween_callback($Sprite.queue_free)
   --
   --  This sequence will make the $Sprite node turn red, then shrink, before finally calling Node.Queue_Free to
   --  free the sprite. Tweeners are executed one after another by default. This behavior can be changed using
   --  Parallel_Value and Set_Parallel.
   --  When a Tweener is created with one of the tween_* methods, a chained method call can be used to tweak the
   --  properties of this Tweener. For example, if you want to set a different transition type in the above
   --  example, you can use Set_Trans:
   --
   --    var tween = get_tree().create_tween()
   --    tween.tween_property($Sprite, "modulate", Color.RED, 1.0).set_trans(Tween.TRANS_SINE)
   --    tween.tween_property($Sprite, "scale", Vector2(), 1.0).set_trans(Tween.TRANS_BOUNCE)
   --    tween.tween_callback($Sprite.queue_free)
   --
   --  Most of the Tween methods can be chained this way too. In the following example the Tween is bound to the
   --  running script's node and a default transition is set for its Tweeners:
   --
   --    var tween = get_tree().create_tween().bind_node(self).set_trans(Tween.TRANS_ELASTIC)
   --    tween.tween_property($Sprite, "modulate", Color.RED, 1.0)
   --    tween.tween_property($Sprite, "scale", Vector2(), 1.0)
   --    tween.tween_callback($Sprite.queue_free)
   --
   --  Another interesting use for Tweens is animating arbitrary sets of objects:
   --
   --    var tween = create_tween()
   --    for sprite in get_children():
   --        tween.tween_property(sprite, "position", Vector2(0, 0), 1.0)
   --
   --  In the example above, all children of a node are moved one after another to position (0, 0).
   --  You should avoid using more than one Tween per object's property. If two or more tweens animate one
   --  property at the same time, the last one created will take priority and assign the final value. If you want
   --  to interrupt and restart an animation, consider assigning the Tween to a variable:
   --
   --    var tween
   --    func animate():
   --        if tween:
   --            tween.kill() # Abort the previous animation.
   --        tween = create_tween()
   --
   --  Some Tweeners use transitions and eases. The first accepts a TransitionType constant, and refers to the
   --  way the timing of the animation is handled (see easings.net (https://easings.net/) for some examples). The
   --  second accepts an EaseType constant, and controls where the trans_type is applied to the interpolation (in
   --  the beginning, the end, or both). If you don't know which transition and easing to pick, you can try
   --  different TransitionType constants with EASE_IN_OUT, and use the one that looks best.
   --  Tween easing and transition types cheatsheet
   --  (https://raw.githubusercontent.com/godotengine/godot-docs/master/img/tween_cheatsheet.webp)
   --  Note: Tweens are not designed to be reused and trying to do so results in an undefined behavior. Create a
   --  new Tween for each animation and every time you replay an animation from start. Keep in mind that Tweens
   --  start immediately, so only create a Tween when you want to start animating.
   --  Note: The tween is processed after all of the nodes in the current frame, i.e. node's Node.Process method
   --  would be called before the tween (or Node.Physics_Process depending on the value passed to
   --  Set_Process_Mode).
   type Tween is new Godot.RefCounted.RefCounted with null record;

   type TweenProcessMode is
      --  The Tween updates after each physics frame (see Node.Physics_Process).
     (TWEEN_PROCESS_PHYSICS,
      --  The Tween updates after each process frame (see Node.Process).
      TWEEN_PROCESS_IDLE);
   for TweenProcessMode use
     (TWEEN_PROCESS_PHYSICS => 0,
      TWEEN_PROCESS_IDLE => 1);
   for TweenProcessMode'Size use 64;

   type TweenPauseMode is
      --  If the Tween has a bound node, it will process when that node can process (see Node.process_mode).
      --  Otherwise it's the same as TWEEN_PAUSE_STOP.
     (TWEEN_PAUSE_BOUND,
      --  If SceneTree is paused, the Tween will also pause.
      TWEEN_PAUSE_STOP,
      --  The Tween will process regardless of whether SceneTree is paused.
      TWEEN_PAUSE_PROCESS);
   for TweenPauseMode use
     (TWEEN_PAUSE_BOUND => 0,
      TWEEN_PAUSE_STOP => 1,
      TWEEN_PAUSE_PROCESS => 2);
   for TweenPauseMode'Size use 64;

   type TransitionType is
      --  The animation is interpolated linearly.
     (TRANS_LINEAR,
      --  The animation is interpolated using a sine function.
      TRANS_SINE,
      --  The animation is interpolated with a quintic (to the power of 5) function.
      TRANS_QUINT,
      --  The animation is interpolated with a quartic (to the power of 4) function.
      TRANS_QUART,
      --  The animation is interpolated with a quadratic (to the power of 2) function.
      TRANS_QUAD,
      --  The animation is interpolated with an exponential (to the power of x) function.
      TRANS_EXPO,
      --  The animation is interpolated with elasticity, wiggling around the edges.
      TRANS_ELASTIC,
      --  The animation is interpolated with a cubic (to the power of 3) function.
      TRANS_CUBIC,
      --  The animation is interpolated with a function using square roots.
      TRANS_CIRC,
      --  The animation is interpolated by bouncing at the end.
      TRANS_BOUNCE,
      --  The animation is interpolated backing out at ends.
      TRANS_BACK,
      --  The animation is interpolated like a spring towards the end.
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
      --  The interpolation starts slowly and speeds up towards the end.
     (EASE_IN,
      --  The interpolation starts quickly and slows down towards the end.
      EASE_OUT,
      --  A combination of EASE_IN and EASE_OUT. The interpolation is slowest at both ends.
      EASE_IN_OUT,
      --  A combination of EASE_IN and EASE_OUT. The interpolation is fastest at both ends.
      EASE_OUT_IN);
   for EaseType use
     (EASE_IN => 0,
      EASE_OUT => 1,
      EASE_IN_OUT => 2,
      EASE_OUT_IN => 3);
   for EaseType'Size use 64;

   --  A new Tween, like Tween.new () in GDScript.
   function Create return Tween'Class;

   --  Creates and appends a PropertyTweener. This method tweens a Property of an Object between an initial value
   --  and Final_Val in a span of time equal to Duration, in seconds. The initial value by default is the
   --  property's value at the time the tweening of the PropertyTweener starts.
   --
   --    var tween = create_tween()
   --    tween.tween_property($Sprite, "position", Vector2(100, 200), 1.0)
   --    tween.tween_property($Sprite, "position", Vector2(200, 300), 1.0)
   --
   --  will move the sprite to position (100, 200) and then to (200, 300). If you use PropertyTweener.From or
   --  PropertyTweener.From_Current, the starting position will be overwritten by the given value instead. See
   --  other methods in PropertyTweener to see how the tweening can be tweaked further.
   --  Note: You can find the correct property name by hovering over the property in the Inspector. You can also
   --  provide the components of a property directly by using "property:component" (eg. position:x), where it
   --  would only apply to that particular component.
   --  Example: Moving an object twice from the same position, with different transition types:
   --
   --    var tween = create_tween()
   --    tween.tween_property($Sprite, "position", Vector2.RIGHT * 300, 1.0).as_relative().set_trans(Tween.TRANS_SINE)
   --    tween.tween_property($Sprite, "position", Vector2.RIGHT * 300, 1.0).as_relative().from_current().set_trans(Twee
   --  n.TRANS_EXPO)
   function Tween_Property
     (Self         : Godot.Tween.Tween;
      Object_Value : Godot.Object.Object'Class;
      Property     : Godot.NodePath;
      Final_Val    : Godot.Variant;
      Duration     : Long_Float) return Godot.PropertyTweener.PropertyTweener'Class;

   --  Creates and appends an IntervalTweener. This method can be used to create delays in the tween animation,
   --  as an alternative to using the delay in other Tweeners, or when there's no animation (in which case the
   --  Tween acts as a timer). Time is the length of the interval, in seconds.
   --  Example: Creating an interval in code execution:
   --
   --    # ... some code
   --    await create_tween().tween_interval(2).finished
   --    # ... more code
   --
   --  Example: Creating an object that moves back and forth and jumps every few seconds:
   --
   --    var tween = create_tween().set_loops()
   --    tween.tween_property($Sprite, "position:x", 200.0, 1.0).as_relative()
   --    tween.tween_callback(jump)
   --    tween.tween_interval(2)
   --    tween.tween_property($Sprite, "position:x", -200.0, 1.0).as_relative()
   --    tween.tween_callback(jump)
   --    tween.tween_interval(2)
   function Tween_Interval
     (Self : Godot.Tween.Tween;
      Time : Long_Float) return Godot.IntervalTweener.IntervalTweener'Class;

   --  Creates and appends a CallbackTweener. This method can be used to call an arbitrary method in any object.
   --  Use Callable.Bind to bind additional arguments for the call.
   --  Example: Object that keeps shooting every 1 second:
   --
   --    var tween = get_tree().create_tween().set_loops()
   --    tween.tween_callback(shoot).set_delay(1.0)
   --
   --  Example: Turning a sprite red and then blue, with 2 second delay:
   --
   --    var tween = get_tree().create_tween()
   --    tween.tween_callback($Sprite.set_modulate.bind(Color.RED)).set_delay(2)
   --    tween.tween_callback($Sprite.set_modulate.bind(Color.BLUE)).set_delay(2)
   function Tween_Callback
     (Self     : Godot.Tween.Tween;
      Callback : Godot.Callable) return Godot.CallbackTweener.CallbackTweener'Class;

   --  Creates and appends a MethodTweener. This method is similar to a combination of Tween_Callback and
   --  Tween_Property. It calls a method over time with a tweened value provided as an argument. The value is
   --  tweened between From and To over the time specified by Duration, in seconds. Use Callable.Bind to bind
   --  additional arguments for the call. You can use MethodTweener.Set_Ease and MethodTweener.Set_Trans to tweak
   --  the easing and transition of the value or MethodTweener.Set_Delay to delay the tweening.
   --  Example: Making a 3D object look from one point to another point:
   --
   --    var tween = create_tween()
   --    tween.tween_method(look_at.bind(Vector3.UP), Vector3(-1, 0, -1), Vector3(1, 0, -1), 1.0) # The look_at() method
   --   takes up vector as second argument.
   --
   --  Example: Setting the text of a Label, using an intermediate method and after a delay:
   --
   --    func _ready():
   --        var tween = create_tween()
   --        tween.tween_method(set_label_text, 0, 10, 1.0).set_delay(1.0)
   --
   --    func set_label_text(value: int):
   --        $Label.text = "Counting " + str(value)
   function Tween_Method
     (Self     : Godot.Tween.Tween;
      Method   : Godot.Callable;
      From     : Godot.Variant;
      To       : Godot.Variant;
      Duration : Long_Float) return Godot.MethodTweener.MethodTweener'Class;

   --  Creates and appends a SubtweenTweener. This method can be used to nest Subtween within this Tween,
   --  allowing for the creation of more complex and composable sequences.
   --
   --    # Subtween will rotate the object.
   --    var subtween = create_tween()
   --    subtween.tween_property(self, "rotation_degrees", 45.0, 1.0)
   --    subtween.tween_property(self, "rotation_degrees", 0.0, 1.0)
   --
   --    # Parent tween will execute the subtween as one of its steps.
   --    var tween = create_tween()
   --    tween.tween_property(self, "position:x", 500, 3.0)
   --    tween.tween_subtween(subtween)
   --    tween.tween_property(self, "position:x", 300, 2.0)
   --
   --  Note: The methods Pause, Stop, and Set_Loops can cause the parent Tween to get stuck on the subtween step;
   --  see the documentation for those methods for more information.
   --  Note: The pause and process modes set by Set_Pause_Mode and Set_Process_Mode on Subtween will be
   --  overridden by the parent Tween's settings.
   function Tween_Subtween
     (Self     : Godot.Tween.Tween;
      Subtween : Godot.Tween.Tween'Class) return Godot.SubtweenTweener.SubtweenTweener'Class;

   --  Creates and appends an AwaitTweener. This method can be used to await a signal to be emitted and create
   --  asynchronous animations or cutscenes.
   --  The animation will not progress to the next step until the awaited signal is emitted or the connection
   --  becomes invalid (e.g. as a result of freeing the target object). If you know that the emission may not
   --  happen, use AwaitTweener.Set_Timeout.
   --  Note: The awaited signal should be emitted during the step when AwaitTweener is active.
   --  Example: An object launches itself and explodes upon collision or after 4 seconds.
   --
   --    var tween = create_tween()
   --    tween.tween_callback(launch)
   --    tween.tween_await(collided).set_timeout(4.0)
   --    tween.tween_callback(explode)
   --
   --  Example: A character walks to a specific point, says some lines and walks back when the player closes the
   --  message box.
   --
   --    var tween = create_tween()
   --    tween.tween_callback(walk_to.bind(600.0))
   --    tween.tween_await(destination_reached)
   --    tween.tween_callback(say_dialogue.bind("Good day, sir!"))
   --    tween.tween_await(dialogue_closed)
   --    tween.tween_callback(walk_to.bind(0.0))
   --
   --  Note: If you are awaiting a signal from a callback called in the same Tween, make sure the signal is
   --  emitted after the await starts. If it can't be reasonably guaranteed, you can await and emit in the same
   --  step:
   --
   --    var tween = create_tween()
   --    tween.tween_await(signal)
   --    tween.parallel().tween_callback(method_that_emits_signal)
   function Tween_Await
     (Self         : Godot.Tween.Tween;
      Signal_Value : Godot.Signal) return Godot.AwaitTweener.AwaitTweener'Class;

   --  Processes the Tween by the given Delta_Value value, in seconds. This is mostly useful for manual control
   --  when the Tween is paused. It can also be used to end the Tween animation immediately, by setting
   --  Delta_Value longer than the whole duration of the Tween animation.
   --  Returns true if the Tween still has Tweeners that haven't finished.
   function Custom_Step (Self : Godot.Tween.Tween; Delta_Value : Long_Float) return Boolean;

   --  Stops the tweening and resets the Tween to its initial state. This will not remove any appended Tweeners.
   --  Note: This does not reset targets of PropertyTweeners to their values when the Tween first started.
   --
   --    var tween = create_tween()
   --
   --    # Will move from 0 to 500 over 1 second.
   --    position.x = 0.0
   --    tween.tween_property(self, "position:x", 500, 1.0)
   --
   --    # Will be at (about) 250 when the timer finishes.
   --    await get_tree().create_timer(0.5).timeout
   --
   --    # Will now move from (about) 250 to 500 over 1 second,
   --    # thus at half the speed as before.
   --    tween.stop()
   --    tween.play()
   --
   --  Note: If a Tween is stopped and not bound to any node, it will exist indefinitely until manually started
   --  or invalidated. If you lose a reference to such Tween, you can retrieve it using
   --  SceneTree.Get_Processed_Tweens.
   procedure Stop (Self : Godot.Tween.Tween);

   --  Pauses the tweening. The animation can be resumed by using Play.
   --  Note: If a Tween is paused and not bound to any node, it will exist indefinitely until manually started or
   --  invalidated. If you lose a reference to such Tween, you can retrieve it using
   --  SceneTree.Get_Processed_Tweens.
   procedure Pause (Self : Godot.Tween.Tween);

   --  Resumes a paused or stopped Tween.
   procedure Play (Self : Godot.Tween.Tween);

   --  Aborts all tweening operations and invalidates the Tween.
   procedure Kill (Self : Godot.Tween.Tween);

   --  Returns the total time in seconds the Tween has been animating (i.e. the time since it started, not
   --  counting pauses etc.). The time is affected by Set_Speed_Scale, and Stop will reset it to 0.
   --  Note: As it results from accumulating frame deltas, the time returned after the Tween has finished
   --  animating will be slightly greater than the actual Tween duration.
   function Get_Total_Elapsed_Time (Self : Godot.Tween.Tween) return Long_Float;

   --  Returns true if any Tweener has been added to the Tween and the Tween is valid. Useful when tweeners are
   --  added dynamically and the tween can end up empty. Killing an empty tween before it starts will prevent
   --  errors.
   function Has_Tweeners (Self : Godot.Tween.Tween) return Boolean;

   --  Returns whether the Tween is currently running, i.e. it wasn't paused and it's not finished.
   function Is_Running (Self : Godot.Tween.Tween) return Boolean;

   --  Returns whether the Tween is valid. A valid Tween is a Tween contained by the scene tree (i.e. the array
   --  from SceneTree.Get_Processed_Tweens will contain this Tween). A Tween might become invalid when it has
   --  finished tweening, is killed, or when created with Tween.new(). Invalid Tweens can't have Tweeners
   --  appended.
   function Is_Valid (Self : Godot.Tween.Tween) return Boolean;

   --  Binds this Tween with the given Node. Tweens are processed directly by the SceneTree, so they run
   --  independently of the animated nodes. When you bind a Node with the Tween, the Tween will halt the
   --  animation when the object is not inside tree and the Tween will be automatically killed when the bound
   --  object is freed. Also TWEEN_PAUSE_BOUND will make the pausing behavior dependent on the bound node.
   --  For a shorter way to create and bind a Tween, you can use Node.Create_Tween.
   function Bind_Node (Self : Godot.Tween.Tween; Node_Value : Godot.Node.Node'Class) return Godot.Tween.Tween'Class;

   --  Determines whether the Tween should run after process frames (see Node.Process) or physics frames (see
   --  Node.Physics_Process).
   --  Default value is TWEEN_PROCESS_IDLE.
   function Set_Process_Mode
     (Self : Godot.Tween.Tween;
      Mode : Godot.Tween.TweenProcessMode) return Godot.Tween.Tween'Class;

   --  Determines the behavior of the Tween when the SceneTree is paused.
   --  Default value is TWEEN_PAUSE_BOUND.
   function Set_Pause_Mode
     (Self : Godot.Tween.Tween;
      Mode : Godot.Tween.TweenPauseMode) return Godot.Tween.Tween'Class;

   --  If Ignore is true, the tween will ignore Engine.time_scale and update with the real, elapsed time. This
   --  affects all Tweeners and their delays. Default value is false.
   function Set_Ignore_Time_Scale (Self : Godot.Tween.Tween; Ignore : Boolean := True) return Godot.Tween.Tween'Class;

   --  If Parallel_Value is true, the Tweeners appended after this method will by default run simultaneously, as
   --  opposed to sequentially.
   --  Note: Just like with Parallel_Value, the tweener added right before this method will also be part of the
   --  parallel step.
   --
   --    tween.tween_property(self, "position", Vector2(300, 0), 0.5)
   --    tween.set_parallel()
   --    tween.tween_property(self, "modulate", Color.GREEN, 0.5) # Runs together with the position tweener.
   function Set_Parallel (Self : Godot.Tween.Tween; Parallel_Value : Boolean := True) return Godot.Tween.Tween'Class;

   --  Sets the number of times the tweening sequence will be repeated, i.e. set_loops(2) will run the animation
   --  twice.
   --  Calling this method without arguments will make the Tween run infinitely, until either it is killed with
   --  Kill, the Tween's bound node is freed, or all the animated objects have been freed (which makes further
   --  animation impossible).
   --  Warning: Make sure to always add some duration/delay when using infinite loops. To prevent the game
   --  freezing, 0-duration looped animations (e.g. a single CallbackTweener with no delay) are stopped after a
   --  small number of loops, which may produce unexpected results. If a Tween's lifetime depends on some node,
   --  always use Bind_Node.
   function Set_Loops (Self : Godot.Tween.Tween; Loops : Integer := 0) return Godot.Tween.Tween'Class;

   --  Returns the number of remaining loops for this Tween (see Set_Loops). A return value of -1 indicates an
   --  infinitely looping Tween, and a return value of 0 indicates that the Tween has already finished.
   function Get_Loops_Left (Self : Godot.Tween.Tween) return Integer;

   --  Scales the speed of tweening. This affects all Tweeners and their delays.
   function Set_Speed_Scale (Self : Godot.Tween.Tween; Speed : Float) return Godot.Tween.Tween'Class;

   --  Sets the default transition type for PropertyTweeners and MethodTweeners appended after this method.
   --  Before this method is called, the default transition type is TRANS_LINEAR.
   --
   --    var tween = create_tween()
   --    tween.tween_property(self, "position", Vector2(300, 0), 0.5) # Uses TRANS_LINEAR.
   --    tween.set_trans(Tween.TRANS_SINE)
   --    tween.tween_property(self, "rotation_degrees", 45.0, 0.5) # Uses TRANS_SINE.
   function Set_Trans (Self : Godot.Tween.Tween; Trans : Godot.Tween.TransitionType) return Godot.Tween.Tween'Class;

   --  Sets the default ease type for PropertyTweeners and MethodTweeners appended after this method.
   --  Before this method is called, the default ease type is EASE_IN_OUT.
   --
   --    var tween = create_tween()
   --    tween.tween_property(self, "position", Vector2(300, 0), 0.5) # Uses EASE_IN_OUT.
   --    tween.set_ease(Tween.EASE_IN)
   --    tween.tween_property(self, "rotation_degrees", 45.0, 0.5) # Uses EASE_IN.
   function Set_Ease (Self : Godot.Tween.Tween; Ease : Godot.Tween.EaseType) return Godot.Tween.Tween'Class;

   --  Makes the next Tweener run parallelly to the previous one.
   --
   --    var tween = create_tween()
   --    tween.tween_property(...)
   --    tween.parallel().tween_property(...)
   --    tween.parallel().tween_property(...)
   --
   --  All Tweeners in the example will run at the same time.
   --  You can make the Tween parallel by default by using Set_Parallel.
   function Parallel_Value (Self : Godot.Tween.Tween) return Godot.Tween.Tween'Class;

   --  Used to chain two Tweeners after Set_Parallel is called with true.
   --
   --    var tween = create_tween().set_parallel(true)
   --    tween.tween_property(...)
   --    tween.tween_property(...) # Will run parallelly with above.
   --    tween.chain().tween_property(...) # Will run after two above are finished.
   function Chain (Self : Godot.Tween.Tween) return Godot.Tween.Tween'Class;

   --  This method can be used for manual interpolation of a value, when you don't want Tween to do animating for
   --  you. It's similar to @GlobalScope.Lerp, but with support for custom transition and easing.
   --  Initial_Value is the starting value of the interpolation.
   --  Delta_Value is the change of the value in the interpolation, i.e. it's equal to final_value -
   --  initial_value.
   --  Elapsed_Time is the time in seconds that passed after the interpolation started and it's used to control
   --  the position of the interpolation. E.g. when it's equal to half of the Duration, the interpolated value
   --  will be halfway between initial and final values. This value can also be greater than Duration or lower
   --  than 0, which will extrapolate the value.
   --  Duration is the total time of the interpolation.
   --  Note: If Duration is equal to 0, the method will always return the final value, regardless of Elapsed_Time
   --  provided.
   function Interpolate_Value
     (Initial_Value : Godot.Variant;
      Delta_Value   : Godot.Variant;
      Elapsed_Time  : Long_Float;
      Duration      : Long_Float;
      Trans_Type    : Godot.Tween.TransitionType;
      Ease_Type     : Godot.Tween.EaseType) return Godot.Variant;

   --  Make Extended, an Ada type derived from Tween, a new Godot class named Name. Give the procedures that
   --  override Godot's virtual methods (Ready => My_Ready'Access...); leave out the others. Instantiate at
   --  library level, and call Register when your library initializes at the Scene level (on the main thread).
   --  Runs_In_Editor: run the class's code in the editor too, as GDScript's @tool does.
   generic
      type Extended is new Godot.Tween.Tween with private;
      Name : Standard.String;
      Runs_In_Editor : Boolean := False;
      --  Every notification the object receives, as _notification in GDScript: What is one of the
      --  NOTIFICATION_ constants of this class and its ancestors, such as NOTIFICATION_READY.
      Notification : access procedure (Self : in out Extended; What : Integer) := null;
      --  The class options and object callbacks below are documented in Godot.Classes.
      Is_Abstract : Boolean := False;
      Is_Virtual : Boolean := False;
      Icon : Standard.String := "";
      Image : access function (Self : Extended) return Standard.String := null;
      Revert_Property : access function
        (Self : Extended; Property : Standard.String; Value : out Godot.Variant) return Boolean := null;
      Validate_Property : access procedure
        (Self : Extended; Property : Standard.String; Usage : in out Godot.Global_Scope.PropertyUsageFlags)
        := null;
      Get_Property : access function
        (Self : Extended; Property : Standard.String; Value : out Godot.Variant) return Boolean := null;
      Set_Property : access function
        (Self : in out Extended; Property : Standard.String; Value : Godot.Variant) return Boolean := null;
      Property_List : access function (Self : Extended) return Godot.Properties.Property_List := null;
   package Extension is

      package Shared is new Godot.Classes
        (Extended, Name, "Tween", Runs_In_Editor, Notification, Is_Abstract, Is_Virtual, Icon, Image,
         Revert_Property, Validate_Property, Get_Property, Set_Property, Property_List);

      --  Make the class known to Godot, with the overrides given and every method, property and signal
      --  instantiated so far.
      procedure Register;

      --  Methods, properties and signals: see Godot.Classes, which documents them.
      procedure Add_Signal
        (Signal    : Standard.String;
         Arguments : Godot.Signals.Argument_List := Godot.Signals.NO_ARGUMENTS) renames Shared.Add_Signal;
      subtype Method is Shared.Method;
      function To_Callable (Self : Extended; Call : not null Method) return Godot.Callable
        renames Shared.To_Callable;
      procedure Add_Method
        (Method_Name : Standard.String;
         Call        : not null Method;
         Arguments   : Godot.Signals.Argument_List := Godot.Signals.NO_ARGUMENTS;
         Defaults    : Godot.Variant_Array := Godot.NO_VARIANTS) renames Shared.Add_Method;
      subtype Function_Method is Shared.Function_Method;
      procedure Add_Method
        (Method_Name : Standard.String;
         Call        : not null Function_Method;
         Arguments   : Godot.Signals.Argument_List := Godot.Signals.NO_ARGUMENTS;
         Result      : Godot.Variant_Type := Godot.TYPE_NIL;
         Defaults    : Godot.Variant_Array := Godot.NO_VARIANTS) renames Shared.Add_Method;
      procedure Add_Static_Method
        (Method_Name : Standard.String;
         Call        : not null Godot.Callables.Procedure_Access;
         Arguments   : Godot.Signals.Argument_List := Godot.Signals.NO_ARGUMENTS;
         Defaults    : Godot.Variant_Array := Godot.NO_VARIANTS) renames Shared.Add_Static_Method;
      procedure Add_Static_Method
        (Method_Name : Standard.String;
         Call        : not null Godot.Callables.Function_Access;
         Arguments   : Godot.Signals.Argument_List := Godot.Signals.NO_ARGUMENTS;
         Result      : Godot.Variant_Type := Godot.TYPE_NIL;
         Defaults    : Godot.Variant_Array := Godot.NO_VARIANTS) renames Shared.Add_Static_Method;
      subtype Getter is Shared.Getter;
      subtype Setter is Shared.Setter;
      procedure Add_Property
        (Property    : Standard.String;
         Kind        : Godot.Variant_Type;
         Get         : not null Getter;
         Set         : Setter := null;
         Hint        : Godot.Global_Scope.PropertyHint := Godot.Global_Scope.PROPERTY_HINT_NONE;
         Hint_String : Standard.String := "";
         Usage       : Godot.Global_Scope.PropertyUsageFlags := Godot.Global_Scope.PROPERTY_USAGE_DEFAULT)
        renames Shared.Add_Property;
      function Get (Item : Godot.Wrapper'Class) return access Extended renames Shared.Get;
      procedure Add_Constant
        (Constant_Name : Standard.String;
         Value         : Long_Long_Integer;
         Enum_Name     : Standard.String := "";
         Bitfield      : Boolean := False) renames Shared.Add_Constant;
      procedure Add_Group (Group_Name : Standard.String; Prefix : Standard.String := "")
        renames Shared.Add_Group;
      procedure Add_Subgroup (Subgroup_Name : Standard.String; Prefix : Standard.String := "")
        renames Shared.Add_Subgroup;
      procedure Add_Editor_Plugin renames Shared.Add_Editor_Plugin;

      --  Typed properties of common types, added by plain calls after Register (see Godot.Classes.Typed).
      package Booleans is new Shared.Typed (Boolean, Godot.To_Variant, Godot.From_Variant, Godot.Kind_Of);
      package Integers is new Shared.Typed
        (Long_Long_Integer, Godot.To_Variant, Godot.From_Variant, Godot.Kind_Of);
      package Floats is new Shared.Typed (Long_Float, Godot.To_Variant, Godot.From_Variant, Godot.Kind_Of);
      package Strings is new Shared.Typed
        (Standard.String, Godot.To_Variant, Godot.From_Variant, Godot.Kind_Of);
      package Vector2s is new Shared.Typed
        (Godot.Vector2, Godot.To_Variant, Godot.From_Variant, Godot.Kind_Of);
      package Vector3s is new Shared.Typed
        (Godot.Vector3, Godot.To_Variant, Godot.From_Variant, Godot.Kind_Of);

      generic package Property renames Shared.Property;
      generic package Read_Only_Property renames Shared.Read_Only_Property;
      generic package Indexed_Property renames Shared.Indexed_Property;
      generic package Typed renames Shared.Typed;
      generic package Enumeration renames Shared.Enumeration;
      generic package Group renames Shared.Group;
      generic package Subgroup renames Shared.Subgroup;
      generic package Function_0 renames Shared.Function_0;
      generic package Function_1 renames Shared.Function_1;
      generic package Function_2 renames Shared.Function_2;
      generic package Function_3 renames Shared.Function_3;
      generic package Function_4 renames Shared.Function_4;
      generic package Procedure_0 renames Shared.Procedure_0;
      generic package Procedure_1 renames Shared.Procedure_1;
      generic package Procedure_2 renames Shared.Procedure_2;
      generic package Procedure_3 renames Shared.Procedure_3;
      generic package Procedure_4 renames Shared.Procedure_4;
      generic package Signal_0 renames Shared.Signal_0;
      generic package Signal_1 renames Shared.Signal_1;
      generic package Signal_2 renames Shared.Signal_2;
      generic package Signal_3 renames Shared.Signal_3;
      generic package Signal_4 renames Shared.Signal_4;
      generic package Script_Procedure_0 renames Shared.Script_Procedure_0;
      generic package Script_Procedure_1 renames Shared.Script_Procedure_1;
      generic package Script_Procedure_2 renames Shared.Script_Procedure_2;
      generic package Script_Procedure_3 renames Shared.Script_Procedure_3;
      generic package Script_Procedure_4 renames Shared.Script_Procedure_4;
      generic package Script_Function_0 renames Shared.Script_Function_0;
      generic package Script_Function_1 renames Shared.Script_Function_1;
      generic package Script_Function_2 renames Shared.Script_Function_2;
      generic package Script_Function_3 renames Shared.Script_Function_3;
      generic package Script_Function_4 renames Shared.Script_Function_4;

   end Extension;

private

   --  Tell the runtime about this class, as the package elaborates.
   procedure Register;

end Godot.Tween;
