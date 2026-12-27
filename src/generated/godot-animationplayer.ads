--  GENERATED from extension_api.json by tools/generate.py. DO NOT EDIT.
--  Regenerate with: make generate

with Godot.AnimationMixer;
with Godot.Callables;
with Godot.Classes;
with Godot.Global_Scope;
with Godot.Properties;
with Godot.Signals;
with Interfaces;
limited with Godot.Animation;
limited with Godot.InputEvent;
limited with Godot.Tween;

package Godot.AnimationPlayer is

   --  A node used for animation playback.
   --
   --  An animation player is used for general-purpose playback of animations. It contains a dictionary of
   --  AnimationLibrary resources and custom blend times between animation transitions.
   --  Some methods and properties use a single key to reference an animation directly. These keys are formatted
   --  as the key for the library, followed by a forward slash, then the key for the animation within the
   --  library, for example "movement/run". If the library's key is an empty string (known as the default
   --  library), the forward slash is omitted, being the same key used by the library.
   --  AnimationPlayer is better-suited than Tween for more complex animations, for example ones with non-trivial
   --  timings. It can also be used over Tween if the animation track editor is more convenient than doing it in
   --  code.
   --  Updating the target properties of animations occurs at the process frame.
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

   --  Triggers the Animation_To animation when the Animation_From animation completes.
   procedure Animation_Set_Next
     (Self           : Godot.AnimationPlayer.AnimationPlayer;
      Animation_From : Godot.StringName;
      Animation_To   : Godot.StringName);

   --  Returns the key of the animation which is queued to play after the Animation_From animation.
   function Animation_Get_Next
     (Self           : Godot.AnimationPlayer.AnimationPlayer;
      Animation_From : Godot.StringName) return Godot.StringName;

   --  Specifies a blend time (in seconds) between two animations, referenced by their keys.
   procedure Set_Blend_Time
     (Self           : Godot.AnimationPlayer.AnimationPlayer;
      Animation_From : Godot.StringName;
      Animation_To   : Godot.StringName;
      Sec            : Long_Float);

   --  Returns the blend time (in seconds) between two animations, referenced by their keys.
   function Get_Blend_Time
     (Self           : Godot.AnimationPlayer.AnimationPlayer;
      Animation_From : Godot.StringName;
      Animation_To   : Godot.StringName) return Long_Float;

   --  The default time in which to blend animations. Ranges from 0 to 4096 with 0.01 precision.
   procedure Set_Default_Blend_Time (Self : Godot.AnimationPlayer.AnimationPlayer; Sec : Long_Float);

   --  The default time in which to blend animations. Ranges from 0 to 4096 with 0.01 precision.
   function Get_Default_Blend_Time (Self : Godot.AnimationPlayer.AnimationPlayer) return Long_Float;

   --  If true, performs AnimationMixer.Capture before playback automatically. This means just Play_With_Capture
   --  is executed with default arguments instead of Play.
   --  Note: Capture interpolation is only performed if the animation contains a capture track. See also
   --  Animation.UPDATE_CAPTURE.
   procedure Set_Auto_Capture (Self : Godot.AnimationPlayer.AnimationPlayer; Auto_Capture : Boolean);

   --  If true, performs AnimationMixer.Capture before playback automatically. This means just Play_With_Capture
   --  is executed with default arguments instead of Play.
   --  Note: Capture interpolation is only performed if the animation contains a capture track. See also
   --  Animation.UPDATE_CAPTURE.
   function Is_Auto_Capture (Self : Godot.AnimationPlayer.AnimationPlayer) return Boolean;

   --  See also Play_With_Capture and AnimationMixer.Capture.
   --  If playback_auto_capture_duration is negative value, the duration is set to the interval between the
   --  current position and the first key.
   procedure Set_Auto_Capture_Duration
     (Self                  : Godot.AnimationPlayer.AnimationPlayer;
      Auto_Capture_Duration : Long_Float);

   --  See also Play_With_Capture and AnimationMixer.Capture.
   --  If playback_auto_capture_duration is negative value, the duration is set to the interval between the
   --  current position and the first key.
   function Get_Auto_Capture_Duration (Self : Godot.AnimationPlayer.AnimationPlayer) return Long_Float;

   --  The transition type of the capture interpolation. See also Tween.TransitionType.
   procedure Set_Auto_Capture_Transition_Type
     (Self                         : Godot.AnimationPlayer.AnimationPlayer;
      Auto_Capture_Transition_Type : Godot.Tween.TransitionType);

   --  The transition type of the capture interpolation. See also Tween.TransitionType.
   function Get_Auto_Capture_Transition_Type
     (Self : Godot.AnimationPlayer.AnimationPlayer) return Godot.Tween.TransitionType;

   --  The ease type of the capture interpolation. See also Tween.EaseType.
   procedure Set_Auto_Capture_Ease_Type
     (Self                   : Godot.AnimationPlayer.AnimationPlayer;
      Auto_Capture_Ease_Type : Godot.Tween.EaseType);

   --  The ease type of the capture interpolation. See also Tween.EaseType.
   function Get_Auto_Capture_Ease_Type (Self : Godot.AnimationPlayer.AnimationPlayer) return Godot.Tween.EaseType;

   --  Plays the animation with key Name. Custom blend times and speed can be set.
   --  The From_End option only affects when switching to a new animation track, or if the same track but at the
   --  start or end. It does not affect resuming playback that was paused in the middle of an animation. If
   --  Custom_Speed is negative and From_End is true, the animation will play backwards (which is equivalent to
   --  calling Play_Backwards).
   --  The AnimationPlayer keeps track of its current or last played animation with assigned_animation. If this
   --  method is called with that same animation Name, or with no Name parameter, the assigned animation will
   --  resume playing if it was paused.
   --  Note: The animation will be updated the next time the AnimationPlayer is processed. If other variables are
   --  updated at the same time this is called, they may be updated too early. To perform the update immediately,
   --  call advance(0).
   procedure Play
     (Self         : Godot.AnimationPlayer.AnimationPlayer;
      Name         : Godot.StringName := "";
      Custom_Blend : Long_Float := -1.0;
      Custom_Speed : Float := 1.0;
      From_End     : Boolean := False);

   --  Plays the animation with key Name and the section starting from Start_Marker and ending on End_Marker.
   --  If the start marker is empty, the section starts from the beginning of the animation. If the end marker is
   --  empty, the section ends on the end of the animation. See also Play.
   procedure Play_Section_With_Markers
     (Self         : Godot.AnimationPlayer.AnimationPlayer;
      Name         : Godot.StringName := "";
      Start_Marker : Godot.StringName := "";
      End_Marker   : Godot.StringName := "";
      Custom_Blend : Long_Float := -1.0;
      Custom_Speed : Float := 1.0;
      From_End     : Boolean := False);

   --  Plays the animation with key Name and the section starting from Start_Time and ending on End_Time. See
   --  also Play.
   --  Setting Start_Time to a value outside the range of the animation means the start of the animation will be
   --  used instead, and setting End_Time to a value outside the range of the animation means the end of the
   --  animation will be used instead. Start_Time cannot be equal to End_Time.
   procedure Play_Section
     (Self         : Godot.AnimationPlayer.AnimationPlayer;
      Name         : Godot.StringName := "";
      Start_Time   : Long_Float := -1.0;
      End_Time     : Long_Float := -1.0;
      Custom_Blend : Long_Float := -1.0;
      Custom_Speed : Float := 1.0;
      From_End     : Boolean := False);

   --  Plays the animation with key Name in reverse.
   --  This method is a shorthand for Play with custom_speed = -1.0 and from_end = true, so see its description
   --  for more information.
   --  Note: Continuous tracks, including value tracks with Animation.UPDATE_CONTINUOUS, are simply interpolated
   --  on the reversed timeline, while value tracks with Animation.UPDATE_DISCRETE apply a key only in the frame
   --  it is passed, so the value held between two keys can differ from forward playback.
   procedure Play_Backwards
     (Self         : Godot.AnimationPlayer.AnimationPlayer;
      Name         : Godot.StringName := "";
      Custom_Blend : Long_Float := -1.0);

   --  Plays the animation with key Name and the section starting from Start_Marker and ending on End_Marker in
   --  reverse.
   --  This method is a shorthand for Play_Section_With_Markers with custom_speed = -1.0 and from_end = true, see
   --  its description for more information.
   procedure Play_Section_With_Markers_Backwards
     (Self         : Godot.AnimationPlayer.AnimationPlayer;
      Name         : Godot.StringName := "";
      Start_Marker : Godot.StringName := "";
      End_Marker   : Godot.StringName := "";
      Custom_Blend : Long_Float := -1.0);

   --  Plays the animation with key Name and the section starting from Start_Time and ending on End_Time in
   --  reverse.
   --  This method is a shorthand for Play_Section with custom_speed = -1.0 and from_end = true, see its
   --  description for more information.
   procedure Play_Section_Backwards
     (Self         : Godot.AnimationPlayer.AnimationPlayer;
      Name         : Godot.StringName := "";
      Start_Time   : Long_Float := -1.0;
      End_Time     : Long_Float := -1.0;
      Custom_Blend : Long_Float := -1.0);

   --  See also AnimationMixer.Capture.
   --  You can use this method to use more detailed options for capture than those performed by
   --  playback_auto_capture. When playback_auto_capture is false, this method is almost the same as the
   --  following:
   --
   --    capture(name, duration, trans_type, ease_type)
   --    play(name, custom_blend, custom_speed, from_end)
   --
   --  If Name is blank, it specifies assigned_animation.
   --  If Duration is a negative value, the duration is set to the interval between the current position and the
   --  first key, when From_End is true, uses the interval between the current position and the last key instead.
   --  Note: The Duration takes speed_scale into account, but Custom_Speed does not, because the capture cache is
   --  interpolated with the blend result and the result may contain multiple animations.
   procedure Play_With_Capture
     (Self         : Godot.AnimationPlayer.AnimationPlayer;
      Name         : Godot.StringName := "";
      Duration     : Long_Float := -1.0;
      Custom_Blend : Long_Float := -1.0;
      Custom_Speed : Float := 1.0;
      From_End     : Boolean := False;
      Trans_Type   : Godot.Tween.TransitionType;
      Ease_Type    : Godot.Tween.EaseType);

   --  Play_With_Capture with Ease_Type, Trans_Type at their defaults.
   procedure Play_With_Capture
     (Self         : Godot.AnimationPlayer.AnimationPlayer;
      Name         : Godot.StringName := "";
      Duration     : Long_Float := -1.0;
      Custom_Blend : Long_Float := -1.0;
      Custom_Speed : Float := 1.0;
      From_End     : Boolean := False);

   --  Pauses the currently playing animation. The current_animation_position will be kept and calling Play or
   --  Play_Backwards without arguments or with the same animation name as assigned_animation will resume the
   --  animation.
   --  See also Stop.
   procedure Pause (Self : Godot.AnimationPlayer.AnimationPlayer);

   --  Stops the currently playing animation. The animation position is reset to 0 and the custom_speed is reset
   --  to 1.0. See also Pause.
   --  If Keep_State is true, the animation state is not updated visually.
   --  Note: The method / audio / animation playback tracks will not be processed by this method.
   procedure Stop (Self : Godot.AnimationPlayer.AnimationPlayer; Keep_State : Boolean := False);

   --  Returns true if an animation is currently playing (even if speed_scale and/or custom_speed are 0).
   function Is_Playing (Self : Godot.AnimationPlayer.AnimationPlayer) return Boolean;

   --  Returns true if the an animation is currently active. An animation is active if it was played by calling
   --  Play and was not finished yet, or was stopped by calling Stop.
   --  This can be used to check whether an animation is currently paused or stopped.
   --
   --    var is_paused = not is_playing() and is_animation_active()
   --    var is_stopped = not is_playing() and not is_animation_active()
   function Is_Animation_Active (Self : Godot.AnimationPlayer.AnimationPlayer) return Boolean;

   --  The key of the currently playing animation. If no animation is playing, the property's value is an empty
   --  string. Changing this value does not restart the animation. See Play for more information on playing
   --  animations.
   --  Note: While this property appears in the Inspector, it's not meant to be edited, and it's not saved in the
   --  scene. This property is mainly used to get the currently playing animation, and internally for animation
   --  playback tracks. For more information, see Animation.
   procedure Set_Current_Animation (Self : Godot.AnimationPlayer.AnimationPlayer; Animation : Godot.StringName);

   --  The key of the currently playing animation. If no animation is playing, the property's value is an empty
   --  string. Changing this value does not restart the animation. See Play for more information on playing
   --  animations.
   --  Note: While this property appears in the Inspector, it's not meant to be edited, and it's not saved in the
   --  scene. This property is mainly used to get the currently playing animation, and internally for animation
   --  playback tracks. For more information, see Animation.
   function Get_Current_Animation (Self : Godot.AnimationPlayer.AnimationPlayer) return Godot.StringName;

   --  If playing, the current animation's key, otherwise, the animation last played. When set, this changes the
   --  animation, but will not play it unless already playing. See also current_animation.
   procedure Set_Assigned_Animation (Self : Godot.AnimationPlayer.AnimationPlayer; Animation : Godot.StringName);

   --  If playing, the current animation's key, otherwise, the animation last played. When set, this changes the
   --  animation, but will not play it unless already playing. See also current_animation.
   function Get_Assigned_Animation (Self : Godot.AnimationPlayer.AnimationPlayer) return Godot.StringName;

   --  Queues an animation for playback once the current animation and all previously queued animations are done.
   --  Note: If a looped animation is currently playing, the queued animation will never play unless the looped
   --  animation is stopped somehow.
   procedure Queue (Self : Godot.AnimationPlayer.AnimationPlayer; Name : Godot.StringName);

   --  Returns a list of the animation keys that are currently queued to play.
   --  Godot types: the result is Array[StringName].
   function Get_Queue (Self : Godot.AnimationPlayer.AnimationPlayer) return Godot.GArray;

   --  Clears all queued, unplayed animations.
   procedure Clear_Queue (Self : Godot.AnimationPlayer.AnimationPlayer);

   --  The speed scaling ratio. For example, if this value is 1, then the animation plays at normal speed. If
   --  it's 0.5, then it plays at half speed. If it's 2, then it plays at double speed.
   --  If set to a negative value, the animation is played in reverse. If set to 0, the animation will not
   --  advance.
   procedure Set_Speed_Scale (Self : Godot.AnimationPlayer.AnimationPlayer; Speed : Float);

   --  The speed scaling ratio. For example, if this value is 1, then the animation plays at normal speed. If
   --  it's 0.5, then it plays at half speed. If it's 2, then it plays at double speed.
   --  If set to a negative value, the animation is played in reverse. If set to 0, the animation will not
   --  advance.
   function Get_Speed_Scale (Self : Godot.AnimationPlayer.AnimationPlayer) return Float;

   --  Returns the actual playing speed of current animation or 0 if not playing. This speed is the speed_scale
   --  property multiplied by custom_speed argument specified when calling the Play method.
   --  Returns a negative value if the current animation is playing backwards.
   function Get_Playing_Speed (Self : Godot.AnimationPlayer.AnimationPlayer) return Float;

   --  The key of the animation to play when the scene loads.
   procedure Set_Autoplay (Self : Godot.AnimationPlayer.AnimationPlayer; Name : Godot.StringName);

   --  The key of the animation to play when the scene loads.
   function Get_Autoplay (Self : Godot.AnimationPlayer.AnimationPlayer) return Godot.StringName;

   --  If true and the engine is running in Movie Maker mode (see MovieWriter), exits the engine with
   --  SceneTree.Quit as soon as an animation is done playing in this AnimationPlayer. A message is printed when
   --  the engine quits for this reason.
   --  Note: This obeys the same logic as the AnimationMixer.animation_finished signal, so it will not quit the
   --  engine if the animation is set to be looping.
   procedure Set_Movie_Quit_On_Finish_Enabled (Self : Godot.AnimationPlayer.AnimationPlayer; Enabled : Boolean);

   --  If true and the engine is running in Movie Maker mode (see MovieWriter), exits the engine with
   --  SceneTree.Quit as soon as an animation is done playing in this AnimationPlayer. A message is printed when
   --  the engine quits for this reason.
   --  Note: This obeys the same logic as the AnimationMixer.animation_finished signal, so it will not quit the
   --  engine if the animation is set to be looping.
   function Is_Movie_Quit_On_Finish_Enabled (Self : Godot.AnimationPlayer.AnimationPlayer) return Boolean;

   --  If true, the animation track cache is cleared when the animation is stopped or the playback queue becomes
   --  empty. If false, the track cache is preserved, which can improve performance when animations are
   --  frequently started and stopped.
   procedure Set_Clear_Cache_On_Stop_Enabled (Self : Godot.AnimationPlayer.AnimationPlayer; Enabled : Boolean);

   --  If true, the animation track cache is cleared when the animation is stopped or the playback queue becomes
   --  empty. If false, the track cache is preserved, which can improve performance when animations are
   --  frequently started and stopped.
   function Is_Clear_Cache_On_Stop_Enabled (Self : Godot.AnimationPlayer.AnimationPlayer) return Boolean;

   --  The position (in seconds) of the currently playing animation.
   function Get_Current_Animation_Position (Self : Godot.AnimationPlayer.AnimationPlayer) return Long_Float;

   --  The length (in seconds) of the currently playing animation.
   function Get_Current_Animation_Length (Self : Godot.AnimationPlayer.AnimationPlayer) return Long_Float;

   --  Changes the start and end markers of the section being played. The current playback position will be
   --  clamped within the new section. See also Play_Section_With_Markers.
   --  If the argument is empty, the section uses the beginning or end of the animation. If both are empty, it
   --  means that the section is not set.
   procedure Set_Section_With_Markers
     (Self         : Godot.AnimationPlayer.AnimationPlayer;
      Start_Marker : Godot.StringName := "";
      End_Marker   : Godot.StringName := "");

   --  Changes the start and end times of the section being played. The current playback position will be clamped
   --  within the new section. See also Play_Section.
   procedure Set_Section
     (Self       : Godot.AnimationPlayer.AnimationPlayer;
      Start_Time : Long_Float := -1.0;
      End_Time   : Long_Float := -1.0);

   --  Resets the current section. Does nothing if a section has not been set.
   procedure Reset_Section (Self : Godot.AnimationPlayer.AnimationPlayer);

   --  Returns the start time of the section currently being played.
   function Get_Section_Start_Time (Self : Godot.AnimationPlayer.AnimationPlayer) return Long_Float;

   --  Returns the end time of the section currently being played.
   function Get_Section_End_Time (Self : Godot.AnimationPlayer.AnimationPlayer) return Long_Float;

   --  Returns true if an animation is currently playing with a section.
   function Has_Section (Self : Godot.AnimationPlayer.AnimationPlayer) return Boolean;

   --  Seeks the animation to the Seconds point in time (in seconds). If Update is true, the animation updates
   --  too, otherwise it updates at process time. Events between the current frame and Seconds are skipped.
   --  If Update_Only is true, the method / audio / animation playback tracks will not be processed.
   --  Note: Seeking to the end of the animation doesn't emit AnimationMixer.animation_finished. If you want to
   --  skip animation and emit the signal, use AnimationMixer.Advance.
   procedure Seek
     (Self        : Godot.AnimationPlayer.AnimationPlayer;
      Seconds     : Long_Float;
      Update      : Boolean := False;
      Update_Only : Boolean := False);

   --  Sets the process notification in which to update animations.
   procedure Set_Process_Callback
     (Self : Godot.AnimationPlayer.AnimationPlayer;
      Mode : Godot.AnimationPlayer.AnimationProcessCallback);

   --  Returns the process notification in which to update animations.
   function Get_Process_Callback
     (Self : Godot.AnimationPlayer.AnimationPlayer) return Godot.AnimationPlayer.AnimationProcessCallback;

   --  Sets the call mode used for "Call Method" tracks.
   procedure Set_Method_Call_Mode
     (Self : Godot.AnimationPlayer.AnimationPlayer;
      Mode : Godot.AnimationPlayer.AnimationMethodCallMode);

   --  Returns the call mode used for "Call Method" tracks.
   function Get_Method_Call_Mode
     (Self : Godot.AnimationPlayer.AnimationPlayer) return Godot.AnimationPlayer.AnimationMethodCallMode;

   --  Sets the node which node path references will travel from.
   procedure Set_Root (Self : Godot.AnimationPlayer.AnimationPlayer; Path : Godot.NodePath);

   --  Returns the node which node path references will travel from.
   function Get_Root (Self : Godot.AnimationPlayer.AnimationPlayer) return Godot.NodePath;

   --  Make Extended, an Ada type derived from AnimationPlayer, a new Godot class named Name. Give the procedures
   --  that override Godot's virtual methods (Ready => My_Ready'Access...); leave out the others. Instantiate at
   --  library level, and call Register when your library initializes at the Scene level (on the main thread).
   --  Runs_In_Editor: run the class's code in the editor too, as GDScript's @tool does.
   generic
      type Extended is new Godot.AnimationPlayer.AnimationPlayer with private;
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
      --  A virtual function for processing after getting a key during playback. (Godot's
      --  _post_process_key_value; in full: Godot.AnimationMixer.Extension)
      Post_Process_Key_Value :
        access function
          (Self            : in out Extended;
           Animation_Value : Godot.Animation.Animation'Class;
           Track           : Integer;
           Value           : Godot.Variant;
           Object_Id       : Interfaces.Unsigned_64;
           Object_Sub_Idx  : Integer)
          return Godot.Variant := null;
      --  Called on each idle frame, prior to rendering, and after physics ticks have been processed.
      --  Delta_Value is the time between frames in seconds. (Godot's _process; in full: Godot.Node.Extension)
      Process :
        access procedure
          (Self        : in out Extended;
           Delta_Value : Long_Float) := null;
      --  Called once on each physics tick, and allows Nodes to synchronize their logic with physics ticks.
      --  Delta_Value is the logical time between physics ticks in seconds and is equal to Engine.time_scale /
      --  Engine.physics_ticks_per_second. (Godot's _physics_process; in full: Godot.Node.Extension)
      Physics_Process :
        access procedure
          (Self        : in out Extended;
           Delta_Value : Long_Float) := null;
      --  Called when the node enters the SceneTree (e.g. upon instantiating, scene changing, or after calling
      --  Add_Child in a script). If the node has children, its Enter_Tree callback will be called first, and
      --  then that of the children. (Godot's _enter_tree; in full: Godot.Node.Extension)
      Enter_Tree :
        access procedure
          (Self : in out Extended) := null;
      --  Called when the node is about to leave the SceneTree (e.g. upon freeing, scene changing, or after
      --  calling Remove_Child in a script). If the node has children, its Exit_Tree callback will be called
      --  last, after all its children have left the tree. (Godot's _exit_tree; in full: Godot.Node.Extension)
      Exit_Tree :
        access procedure
          (Self : in out Extended) := null;
      --  Called when the node is "ready", i.e. when both the node and its children have entered the scene
      --  tree. If the node has children, their Ready callbacks get triggered first, and the parent node will
      --  receive the ready notification afterwards. (Godot's _ready; in full: Godot.Node.Extension)
      Ready :
        access procedure
          (Self : in out Extended) := null;
      --  The elements in the array returned from this method are displayed as warnings in the Scene dock if
      --  the script that overrides it is a tool script. (Godot's _get_configuration_warnings; in full:
      --  Godot.Node.Extension)
      Get_Configuration_Warnings :
        access function
          (Self : in out Extended)
          return Godot.PackedStringArray := null;
      --  The elements in the array returned from this method are displayed as warnings in the Scene dock if
      --  the script that overrides it is a tool script, and accessibility warnings are enabled in the editor
      --  settings. (Godot's _get_accessibility_configuration_warnings; in full: Godot.Node.Extension)
      Get_Accessibility_Configuration_Warnings :
        access function
          (Self : in out Extended)
          return Godot.PackedStringArray := null;
      --  Called when there is an input event. The input event propagates up through the node tree until a
      --  node consumes it. (Godot's _input; in full: Godot.Node.Extension)
      Input :
        access procedure
          (Self  : in out Extended;
           Event : Godot.InputEvent.InputEvent'Class) := null;
      --  Called when an InputEventKey, InputEventShortcut, or InputEventJoypadButton hasn't been consumed by
      --  Input or any GUI Control item. It is called before Unhandled_Key_Input and Unhandled_Input. The
      --  input event propagates up through the node tree until a node consumes it. (Godot's _shortcut_input;
      --  in full: Godot.Node.Extension)
      Shortcut_Input :
        access procedure
          (Self  : in out Extended;
           Event : Godot.InputEvent.InputEvent'Class) := null;
      --  Called when an InputEvent hasn't been consumed by Input or any GUI Control item. It is called after
      --  Shortcut_Input and after Unhandled_Key_Input. The input event propagates up through the node tree
      --  until a node consumes it. (Godot's _unhandled_input; in full: Godot.Node.Extension)
      Unhandled_Input :
        access procedure
          (Self  : in out Extended;
           Event : Godot.InputEvent.InputEvent'Class) := null;
      --  Called when an InputEventKey hasn't been consumed by Input or any GUI Control item. It is called
      --  after Shortcut_Input but before Unhandled_Input. The input event propagates up through the node tree
      --  until a node consumes it. (Godot's _unhandled_key_input; in full: Godot.Node.Extension)
      Unhandled_Key_Input :
        access procedure
          (Self  : in out Extended;
           Event : Godot.InputEvent.InputEvent'Class) := null;
      --  Called during accessibility information updates to determine the currently focused sub-element,
      --  should return a sub-element RID or the value returned by Get_Accessibility_Element. (Godot's
      --  _get_focused_accessibility_element; in full: Godot.Node.Extension)
      Get_Focused_Accessibility_Element :
        access function
          (Self : in out Extended)
          return Godot.RID := null;
   package Extension is

      package Shared is new Godot.Classes
        (Extended, Name, "AnimationPlayer", Runs_In_Editor, Notification, Is_Abstract, Is_Virtual, Icon, Image,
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

end Godot.AnimationPlayer;
