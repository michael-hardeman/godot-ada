--  GENERATED from extension_api.json by tools/generate.py. DO NOT EDIT.
--  Regenerate with: make generate

with Godot.Callables;
with Godot.Classes;
with Godot.Global_Scope;
with Godot.Node;
with Godot.Properties;
with Godot.Signals;
with Interfaces;
limited with Godot.Animation;
limited with Godot.AnimationLibrary;
limited with Godot.InputEvent;
limited with Godot.Tween;

package Godot.AnimationMixer is

   --  Base class for AnimationPlayer and AnimationTree.
   --
   --  Base class for AnimationPlayer and AnimationTree to manage animation lists. It also has general properties
   --  and methods for playback and blending.
   --  After instantiating the playback information data within the extended class, the blending is processed by
   --  the AnimationMixer.
   type AnimationMixer is new Godot.Node.Node with null record;

   type AnimationCallbackModeProcess is
      --  Process animation during physics frames (see Node.NOTIFICATION_INTERNAL_PHYSICS_PROCESS). This is
      --  especially useful when animating physics bodies.
     (ANIMATION_CALLBACK_MODE_PROCESS_PHYSICS,
      --  Process animation during process frames (see Node.NOTIFICATION_INTERNAL_PROCESS).
      ANIMATION_CALLBACK_MODE_PROCESS_IDLE,
      --  Do not process animation. Use Advance to process the animation manually.
      ANIMATION_CALLBACK_MODE_PROCESS_MANUAL);
   for AnimationCallbackModeProcess use
     (ANIMATION_CALLBACK_MODE_PROCESS_PHYSICS => 0,
      ANIMATION_CALLBACK_MODE_PROCESS_IDLE => 1,
      ANIMATION_CALLBACK_MODE_PROCESS_MANUAL => 2);
   for AnimationCallbackModeProcess'Size use 64;

   type AnimationCallbackModeMethod is
      --  Batch method calls during the animation process, then do the calls after events are processed. This
      --  avoids bugs involving deleting nodes or modifying the AnimationPlayer while playing.
     (ANIMATION_CALLBACK_MODE_METHOD_DEFERRED,
      --  Make method calls immediately when reached in the animation.
      ANIMATION_CALLBACK_MODE_METHOD_IMMEDIATE);
   for AnimationCallbackModeMethod use
     (ANIMATION_CALLBACK_MODE_METHOD_DEFERRED => 0,
      ANIMATION_CALLBACK_MODE_METHOD_IMMEDIATE => 1);
   for AnimationCallbackModeMethod'Size use 64;

   type AnimationCallbackModeDiscrete is
      --  An Animation.UPDATE_DISCRETE track value takes precedence when blending Animation.UPDATE_CONTINUOUS
      --  or Animation.UPDATE_CAPTURE track values and Animation.UPDATE_DISCRETE track values.
     (ANIMATION_CALLBACK_MODE_DISCRETE_DOMINANT,
      --  An Animation.UPDATE_CONTINUOUS or Animation.UPDATE_CAPTURE track value takes precedence when
      --  blending the Animation.UPDATE_CONTINUOUS or Animation.UPDATE_CAPTURE track values and the
      --  Animation.UPDATE_DISCRETE track values. This is the default behavior for AnimationPlayer.
      ANIMATION_CALLBACK_MODE_DISCRETE_RECESSIVE,
      --  Always treat the Animation.UPDATE_DISCRETE track value as Animation.UPDATE_CONTINUOUS with
      --  Animation.INTERPOLATION_NEAREST. This is the default behavior for AnimationTree.
      --  If a value track has un-interpolatable type key values, it is internally converted to use
      --  ANIMATION_CALLBACK_MODE_DISCRETE_RECESSIVE with Animation.UPDATE_DISCRETE.
      --  Un-interpolatable type list:
      --  - @GlobalScope.TYPE_NIL
      --  - @GlobalScope.TYPE_NODE_PATH
      --  - @GlobalScope.TYPE_RID
      --  - @GlobalScope.TYPE_OBJECT
      --  - @GlobalScope.TYPE_CALLABLE
      --  - @GlobalScope.TYPE_SIGNAL
      --  - @GlobalScope.TYPE_DICTIONARY
      --  - @GlobalScope.TYPE_PACKED_BYTE_ARRAY
      --  @GlobalScope.TYPE_BOOL and @GlobalScope.TYPE_INT are treated as @GlobalScope.TYPE_FLOAT during
      --  blending and rounded when the result is retrieved.
      --  It is same for arrays and vectors with them such as @GlobalScope.TYPE_PACKED_INT32_ARRAY or
      --  @GlobalScope.TYPE_VECTOR2I, they are treated as @GlobalScope.TYPE_PACKED_FLOAT32_ARRAY or
      --  @GlobalScope.TYPE_VECTOR2. Also note that for arrays, the size is also interpolated.
      --  @GlobalScope.TYPE_STRING and @GlobalScope.TYPE_STRING_NAME are interpolated between character codes
      --  and lengths, but note that there is a difference in algorithm between interpolation between keys and
      --  interpolation by blending.
      ANIMATION_CALLBACK_MODE_DISCRETE_FORCE_CONTINUOUS);
   for AnimationCallbackModeDiscrete use
     (ANIMATION_CALLBACK_MODE_DISCRETE_DOMINANT => 0,
      ANIMATION_CALLBACK_MODE_DISCRETE_RECESSIVE => 1,
      ANIMATION_CALLBACK_MODE_DISCRETE_FORCE_CONTINUOUS => 2);
   for AnimationCallbackModeDiscrete'Size use 64;

   --  Adds Library to the animation player, under the key Name.
   --  AnimationMixer has a global library by default with an empty string as key. For adding an animation to the
   --  global library:
   --
   --    var global_library = mixer.get_animation_library("")
   --    global_library.add_animation("animation_name", animation_resource)
   function Add_Animation_Library
     (Self    : Godot.AnimationMixer.AnimationMixer;
      Name    : Godot.StringName;
      Library : Godot.AnimationLibrary.AnimationLibrary'Class) return Godot.Global_Scope.Error;

   --  Add_Animation_Library, raising Godot_Error unless the result is OK.
   procedure Add_Animation_Library
     (Self    : Godot.AnimationMixer.AnimationMixer;
      Name    : Godot.StringName;
      Library : Godot.AnimationLibrary.AnimationLibrary'Class);

   --  Removes the AnimationLibrary associated with the key Name.
   procedure Remove_Animation_Library (Self : Godot.AnimationMixer.AnimationMixer; Name : Godot.StringName);

   --  Moves the AnimationLibrary associated with the key Name to the key Newname.
   procedure Rename_Animation_Library
     (Self    : Godot.AnimationMixer.AnimationMixer;
      Name    : Godot.StringName;
      Newname : Godot.StringName);

   --  Returns true if the AnimationMixer stores an AnimationLibrary with key Name.
   function Has_Animation_Library
     (Self : Godot.AnimationMixer.AnimationMixer;
      Name : Godot.StringName) return Boolean;

   --  Returns the first AnimationLibrary with key Name or null if not found.
   --  To get the AnimationMixer's global animation library, use get_animation_library("").
   function Get_Animation_Library
     (Self : Godot.AnimationMixer.AnimationMixer;
      Name : Godot.StringName) return Godot.AnimationLibrary.AnimationLibrary'Class;

   --  Returns the list of stored library keys.
   --  Godot types: the result is Array[StringName].
   function Get_Animation_Library_List (Self : Godot.AnimationMixer.AnimationMixer) return Godot.GArray;

   --  Returns true if the AnimationMixer stores an Animation with key Name.
   function Has_Animation (Self : Godot.AnimationMixer.AnimationMixer; Name : Godot.StringName) return Boolean;

   --  Returns the Animation with the key Name. If the animation does not exist, null is returned and an error is
   --  logged.
   function Get_Animation
     (Self : Godot.AnimationMixer.AnimationMixer;
      Name : Godot.StringName) return Godot.Animation.Animation'Class;

   --  Returns the list of stored animation keys.
   function Get_Animation_List (Self : Godot.AnimationMixer.AnimationMixer) return Godot.PackedStringArray;

   --  If true, the AnimationMixer will be processing.
   procedure Set_Active (Self : Godot.AnimationMixer.AnimationMixer; Active : Boolean);

   --  If true, the AnimationMixer will be processing.
   function Is_Active (Self : Godot.AnimationMixer.AnimationMixer) return Boolean;

   --  If true, the blending uses the deterministic algorithm. The total weight is not normalized and the result
   --  is accumulated with an initial value (0 or a "RESET" animation if present).
   --  This means that if the total amount of blending is 0.0, the result is equal to the "RESET" animation.
   --  If the number of tracks between the blended animations is different, the animation with the missing track
   --  is treated as if it had the initial value.
   --  If false, The blend does not use the deterministic algorithm. The total weight is normalized and always
   --  1.0. If the number of tracks between the blended animations is different, nothing is done about the
   --  animation that is missing a track.
   --  Note: In AnimationTree, the blending with AnimationNodeAdd2, AnimationNodeAdd3, AnimationNodeSub2 or the
   --  weight greater than 1.0 may produce unexpected results.
   --  For example, if AnimationNodeAdd2 blends two nodes with the amount 1.0, then total weight is 2.0 but it
   --  will be normalized to make the total amount 1.0 and the result will be equal to AnimationNodeBlend2 with
   --  the amount 0.5.
   procedure Set_Deterministic (Self : Godot.AnimationMixer.AnimationMixer; Deterministic : Boolean);

   --  If true, the blending uses the deterministic algorithm. The total weight is not normalized and the result
   --  is accumulated with an initial value (0 or a "RESET" animation if present).
   --  This means that if the total amount of blending is 0.0, the result is equal to the "RESET" animation.
   --  If the number of tracks between the blended animations is different, the animation with the missing track
   --  is treated as if it had the initial value.
   --  If false, The blend does not use the deterministic algorithm. The total weight is normalized and always
   --  1.0. If the number of tracks between the blended animations is different, nothing is done about the
   --  animation that is missing a track.
   --  Note: In AnimationTree, the blending with AnimationNodeAdd2, AnimationNodeAdd3, AnimationNodeSub2 or the
   --  weight greater than 1.0 may produce unexpected results.
   --  For example, if AnimationNodeAdd2 blends two nodes with the amount 1.0, then total weight is 2.0 but it
   --  will be normalized to make the total amount 1.0 and the result will be equal to AnimationNodeBlend2 with
   --  the amount 0.5.
   function Is_Deterministic (Self : Godot.AnimationMixer.AnimationMixer) return Boolean;

   --  The node which node path references will travel from.
   procedure Set_Root_Node (Self : Godot.AnimationMixer.AnimationMixer; Path : Godot.NodePath);

   --  The node which node path references will travel from.
   function Get_Root_Node (Self : Godot.AnimationMixer.AnimationMixer) return Godot.NodePath;

   --  The process notification in which to update animations.
   procedure Set_Callback_Mode_Process
     (Self : Godot.AnimationMixer.AnimationMixer;
      Mode : Godot.AnimationMixer.AnimationCallbackModeProcess);

   --  The process notification in which to update animations.
   function Get_Callback_Mode_Process
     (Self : Godot.AnimationMixer.AnimationMixer) return Godot.AnimationMixer.AnimationCallbackModeProcess;

   --  The call mode used for "Call Method" tracks.
   procedure Set_Callback_Mode_Method
     (Self : Godot.AnimationMixer.AnimationMixer;
      Mode : Godot.AnimationMixer.AnimationCallbackModeMethod);

   --  The call mode used for "Call Method" tracks.
   function Get_Callback_Mode_Method
     (Self : Godot.AnimationMixer.AnimationMixer) return Godot.AnimationMixer.AnimationCallbackModeMethod;

   --  Ordinarily, tracks can be set to Animation.UPDATE_DISCRETE to update infrequently, usually when using
   --  nearest interpolation.
   --  However, when blending with Animation.UPDATE_CONTINUOUS several results are considered. The
   --  callback_mode_discrete specify it explicitly. See also AnimationCallbackModeDiscrete.
   --  To make the blended results look good, it is recommended to set this to
   --  ANIMATION_CALLBACK_MODE_DISCRETE_FORCE_CONTINUOUS to update every frame during blending. Other values
   --  exist for compatibility and they are fine if there is no blending, but not so, may produce artifacts.
   procedure Set_Callback_Mode_Discrete
     (Self : Godot.AnimationMixer.AnimationMixer;
      Mode : Godot.AnimationMixer.AnimationCallbackModeDiscrete);

   --  Ordinarily, tracks can be set to Animation.UPDATE_DISCRETE to update infrequently, usually when using
   --  nearest interpolation.
   --  However, when blending with Animation.UPDATE_CONTINUOUS several results are considered. The
   --  callback_mode_discrete specify it explicitly. See also AnimationCallbackModeDiscrete.
   --  To make the blended results look good, it is recommended to set this to
   --  ANIMATION_CALLBACK_MODE_DISCRETE_FORCE_CONTINUOUS to update every frame during blending. Other values
   --  exist for compatibility and they are fine if there is no blending, but not so, may produce artifacts.
   function Get_Callback_Mode_Discrete
     (Self : Godot.AnimationMixer.AnimationMixer) return Godot.AnimationMixer.AnimationCallbackModeDiscrete;

   --  The number of possible simultaneous sounds for each of the assigned AudioStreamPlayers.
   --  For example, if this value is 32 and the animation has two audio tracks, the two AudioStreamPlayers
   --  assigned can play simultaneously up to 32 voices each.
   procedure Set_Audio_Max_Polyphony (Self : Godot.AnimationMixer.AnimationMixer; Max_Polyphony : Integer);

   --  The number of possible simultaneous sounds for each of the assigned AudioStreamPlayers.
   --  For example, if this value is 32 and the animation has two audio tracks, the two AudioStreamPlayers
   --  assigned can play simultaneously up to 32 voices each.
   function Get_Audio_Max_Polyphony (Self : Godot.AnimationMixer.AnimationMixer) return Integer;

   --  The path to the Animation track used for root motion. Paths must be valid scene-tree paths to a node, and
   --  must be specified starting from the parent node of the node that will reproduce the animation. The
   --  root_motion_track uses the same format as Animation.Track_Set_Path, but note that a bone must be
   --  specified.
   --  If the track has type Animation.TYPE_POSITION_3D, Animation.TYPE_ROTATION_3D, or Animation.TYPE_SCALE_3D
   --  the transformation will be canceled visually, and the animation will appear to stay in place. See also
   --  Get_Root_Motion_Position, Get_Root_Motion_Rotation, Get_Root_Motion_Scale, and RootMotionView.
   procedure Set_Root_Motion_Track (Self : Godot.AnimationMixer.AnimationMixer; Path : Godot.NodePath);

   --  The path to the Animation track used for root motion. Paths must be valid scene-tree paths to a node, and
   --  must be specified starting from the parent node of the node that will reproduce the animation. The
   --  root_motion_track uses the same format as Animation.Track_Set_Path, but note that a bone must be
   --  specified.
   --  If the track has type Animation.TYPE_POSITION_3D, Animation.TYPE_ROTATION_3D, or Animation.TYPE_SCALE_3D
   --  the transformation will be canceled visually, and the animation will appear to stay in place. See also
   --  Get_Root_Motion_Position, Get_Root_Motion_Rotation, Get_Root_Motion_Scale, and RootMotionView.
   function Get_Root_Motion_Track (Self : Godot.AnimationMixer.AnimationMixer) return Godot.NodePath;

   --  If true, Get_Root_Motion_Position value is extracted as a local translation value before blending. In
   --  other words, it is treated like the translation is done after the rotation.
   procedure Set_Root_Motion_Local (Self : Godot.AnimationMixer.AnimationMixer; Enabled : Boolean);

   --  If true, Get_Root_Motion_Position value is extracted as a local translation value before blending. In
   --  other words, it is treated like the translation is done after the rotation.
   function Is_Root_Motion_Local (Self : Godot.AnimationMixer.AnimationMixer) return Boolean;

   --  Retrieve the motion delta of position with the root_motion_track as a Vector3 that can be used elsewhere.
   --  If root_motion_track is not a path to a track of type Animation.TYPE_POSITION_3D, returns Vector3(0, 0,
   --  0).
   --  See also root_motion_track and RootMotionView.
   --  The most basic example is applying position to CharacterBody3D:
   --
   --    var current_rotation
   --
   --    func _process(delta):
   --        if Input.is_action_just_pressed("animate"):
   --            current_rotation = get_quaternion()
   --            state_machine.travel("Animate")
   --        var velocity = current_rotation * animation_tree.get_root_motion_position() / delta
   --        set_velocity(velocity)
   --        move_and_slide()
   --
   --  By using this in combination with Get_Root_Motion_Rotation_Accumulator, you can apply the root motion
   --  position more correctly to account for the rotation of the node.
   --
   --    func _process(delta):
   --        if Input.is_action_just_pressed("animate"):
   --            state_machine.travel("Animate")
   --        set_quaternion(get_quaternion() * animation_tree.get_root_motion_rotation())
   --        var velocity = (animation_tree.get_root_motion_rotation_accumulator().inverse() * get_quaternion()) * anima
   --  tion_tree.get_root_motion_position() / delta
   --        set_velocity(velocity)
   --        move_and_slide()
   --
   --  If root_motion_local is true, returns the pre-multiplied translation value with the inverted rotation.
   --  In this case, the code can be written as follows:
   --
   --    func _process(delta):
   --        if Input.is_action_just_pressed("animate"):
   --            state_machine.travel("Animate")
   --        set_quaternion(get_quaternion() * animation_tree.get_root_motion_rotation())
   --        var velocity = get_quaternion() * animation_tree.get_root_motion_position() / delta
   --        set_velocity(velocity)
   --        move_and_slide()
   function Get_Root_Motion_Position (Self : Godot.AnimationMixer.AnimationMixer) return Godot.Vector3;

   --  Retrieve the motion delta of rotation with the root_motion_track as a Quaternion that can be used
   --  elsewhere.
   --  If root_motion_track is not a path to a track of type Animation.TYPE_ROTATION_3D, returns Quaternion(0, 0,
   --  0, 1).
   --  See also root_motion_track and RootMotionView.
   --  The most basic example is applying rotation to CharacterBody3D:
   --
   --    func _process(delta):
   --        if Input.is_action_just_pressed("animate"):
   --            state_machine.travel("Animate")
   --        set_quaternion(get_quaternion() * animation_tree.get_root_motion_rotation())
   function Get_Root_Motion_Rotation (Self : Godot.AnimationMixer.AnimationMixer) return Godot.Quaternion;

   --  Retrieve the motion delta of scale with the root_motion_track as a Vector3 that can be used elsewhere.
   --  If root_motion_track is not a path to a track of type Animation.TYPE_SCALE_3D, returns Vector3(0, 0, 0).
   --  See also root_motion_track and RootMotionView.
   --  The most basic example is applying scale to CharacterBody3D:
   --
   --    var current_scale = Vector3(1, 1, 1)
   --    var scale_accum = Vector3(1, 1, 1)
   --
   --    func _process(delta):
   --        if Input.is_action_just_pressed("animate"):
   --            current_scale = get_scale()
   --            scale_accum = Vector3(1, 1, 1)
   --            state_machine.travel("Animate")
   --        scale_accum += animation_tree.get_root_motion_scale()
   --        set_scale(current_scale * scale_accum)
   function Get_Root_Motion_Scale (Self : Godot.AnimationMixer.AnimationMixer) return Godot.Vector3;

   --  Retrieve the blended value of the position tracks with the root_motion_track as a Vector3 that can be used
   --  elsewhere.
   --  This is useful in cases where you want to respect the initial key values of the animation.
   --  For example, if an animation with only one key Vector3(0, 0, 0) is played in the previous frame and then
   --  an animation with only one key Vector3(1, 0, 1) is played in the next frame, the difference can be
   --  calculated as follows:
   --
   --    var prev_root_motion_position_accumulator
   --
   --    func _process(delta):
   --        if Input.is_action_just_pressed("animate"):
   --            state_machine.travel("Animate")
   --        var current_root_motion_position_accumulator = animation_tree.get_root_motion_position_accumulator()
   --        var difference = current_root_motion_position_accumulator - prev_root_motion_position_accumulator
   --        prev_root_motion_position_accumulator = current_root_motion_position_accumulator
   --        transform.origin += difference
   --
   --  However, if the animation loops, an unintended discrete change may occur, so this is only useful for some
   --  simple use cases.
   function Get_Root_Motion_Position_Accumulator (Self : Godot.AnimationMixer.AnimationMixer) return Godot.Vector3;

   --  Retrieve the blended value of the rotation tracks with the root_motion_track as a Quaternion that can be
   --  used elsewhere.
   --  This is necessary to apply the root motion position correctly, taking rotation into account. See also
   --  Get_Root_Motion_Position.
   --  Also, this is useful in cases where you want to respect the initial key values of the animation.
   --  For example, if an animation with only one key Quaternion(0, 0, 0, 1) is played in the previous frame and
   --  then an animation with only one key Quaternion(0, 0.707, 0, 0.707) is played in the next frame, the
   --  difference can be calculated as follows:
   --
   --    var prev_root_motion_rotation_accumulator
   --
   --    func _process(delta):
   --        if Input.is_action_just_pressed("animate"):
   --            state_machine.travel("Animate")
   --        var current_root_motion_rotation_accumulator = animation_tree.get_root_motion_rotation_accumulator()
   --        var difference = prev_root_motion_rotation_accumulator.inverse() * current_root_motion_rotation_accumulator
   --        prev_root_motion_rotation_accumulator = current_root_motion_rotation_accumulator
   --        transform.basis *=  Basis(difference)
   --
   --  However, if the animation loops, an unintended discrete change may occur, so this is only useful for some
   --  simple use cases.
   function Get_Root_Motion_Rotation_Accumulator (Self : Godot.AnimationMixer.AnimationMixer) return Godot.Quaternion;

   --  Retrieve the blended value of the scale tracks with the root_motion_track as a Vector3 that can be used
   --  elsewhere.
   --  For example, if an animation with only one key Vector3(1, 1, 1) is played in the previous frame and then
   --  an animation with only one key Vector3(2, 2, 2) is played in the next frame, the difference can be
   --  calculated as follows:
   --
   --    var prev_root_motion_scale_accumulator
   --
   --    func _process(delta):
   --        if Input.is_action_just_pressed("animate"):
   --            state_machine.travel("Animate")
   --        var current_root_motion_scale_accumulator = animation_tree.get_root_motion_scale_accumulator()
   --        var difference = current_root_motion_scale_accumulator - prev_root_motion_scale_accumulator
   --        prev_root_motion_scale_accumulator = current_root_motion_scale_accumulator
   --        transform.basis = transform.basis.scaled(difference)
   --
   --  However, if the animation loops, an unintended discrete change may occur, so this is only useful for some
   --  simple use cases.
   function Get_Root_Motion_Scale_Accumulator (Self : Godot.AnimationMixer.AnimationMixer) return Godot.Vector3;

   --  AnimationMixer caches animated nodes. It may not notice if a node disappears; Clear_Caches forces it to
   --  update the cache again.
   procedure Clear_Caches (Self : Godot.AnimationMixer.AnimationMixer);

   --  Manually advance the animations by the specified time (in seconds).
   procedure Advance (Self : Godot.AnimationMixer.AnimationMixer; Delta_Value : Long_Float);

   --  If the animation track specified by Name has an option Animation.UPDATE_CAPTURE, stores current values of
   --  the objects indicated by the track path as a cache. If there is already a captured cache, the old cache is
   --  discarded.
   --  After this it will interpolate with current animation blending result during the playback process for the
   --  time specified by Duration, working like a crossfade.
   --  You can specify Trans_Type as the curve for the interpolation. For better results, it may be appropriate
   --  to specify Tween.TRANS_LINEAR for cases where the first key of the track begins with a non-zero value or
   --  where the key value does not change, and Tween.TRANS_QUAD for cases where the key value changes linearly.
   procedure Capture
     (Self       : Godot.AnimationMixer.AnimationMixer;
      Name       : Godot.StringName;
      Duration   : Long_Float;
      Trans_Type : Godot.Tween.TransitionType;
      Ease_Type  : Godot.Tween.EaseType);

   --  Capture with Ease_Type, Trans_Type at their defaults.
   procedure Capture
     (Self     : Godot.AnimationMixer.AnimationMixer;
      Name     : Godot.StringName;
      Duration : Long_Float);

   --  This is used by the editor. If set to true, the scene will be saved with the effects of the reset
   --  animation (the animation with the key "RESET") applied as if it had been seeked to time 0, with the editor
   --  keeping the values that the scene had before saving.
   --  This makes it more convenient to preview and edit animations in the editor, as changes to the scene will
   --  not be saved as long as they are set in the reset animation.
   procedure Set_Reset_On_Save_Enabled (Self : Godot.AnimationMixer.AnimationMixer; Enabled : Boolean);

   --  This is used by the editor. If set to true, the scene will be saved with the effects of the reset
   --  animation (the animation with the key "RESET") applied as if it had been seeked to time 0, with the editor
   --  keeping the values that the scene had before saving.
   --  This makes it more convenient to preview and edit animations in the editor, as changes to the scene will
   --  not be saved as long as they are set in the reset animation.
   function Is_Reset_On_Save_Enabled (Self : Godot.AnimationMixer.AnimationMixer) return Boolean;

   --  Returns the key of Animation or an empty StringName if not found.
   function Find_Animation
     (Self            : Godot.AnimationMixer.AnimationMixer;
      Animation_Value : Godot.Animation.Animation'Class) return Godot.StringName;

   --  Returns the key for the AnimationLibrary that contains Animation or an empty StringName if not found.
   function Find_Animation_Library
     (Self            : Godot.AnimationMixer.AnimationMixer;
      Animation_Value : Godot.Animation.Animation'Class) return Godot.StringName;

   --  Make Extended, an Ada type derived from AnimationMixer, a new Godot class named Name. Give the procedures
   --  that override Godot's virtual methods (Ready => My_Ready'Access...); leave out the others. Instantiate at
   --  library level, and call Register when your library initializes at the Scene level (on the main thread).
   --  Runs_In_Editor: run the class's code in the editor too, as GDScript's @tool does.
   generic
      type Extended is new Godot.AnimationMixer.AnimationMixer with private;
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
      --  A virtual function for processing after getting a key during playback.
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
        (Extended, Name, "AnimationMixer", Runs_In_Editor, Notification, Is_Abstract, Is_Virtual, Icon, Image,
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

end Godot.AnimationMixer;
