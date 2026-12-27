--  GENERATED from extension_api.json by tools/generate.py. DO NOT EDIT.
--  Regenerate with: make generate

with Godot.Callables;
with Godot.Classes;
with Godot.Global_Scope;
with Godot.Properties;
with Godot.Resource;
with Godot.Signals;
with Interfaces;

package Godot.Animation is

   --  Holds data that can be used to animate anything in the engine.
   --
   --  This resource holds data that can be used to animate anything in the engine. Animations are divided into
   --  tracks and each track must be linked to a node. The state of that node can be changed through time, by
   --  adding timed keys (events) to the track.
   --
   --    # This creates an animation that makes the node "Enemy" move to the right by
   --    # 100 pixels in 2.0 seconds.
   --    var animation = Animation.new()
   --    var track_index = animation.add_track(Animation.TYPE_VALUE)
   --    animation.track_set_path(track_index, "Enemy:position:x")
   --    animation.track_insert_key(track_index, 0.0, 0)
   --    animation.track_insert_key(track_index, 2.0, 100)
   --    animation.length = 2.0
   --
   --  Animations are just data containers, and must be added to nodes such as an AnimationPlayer to be played
   --  back. Animation tracks have different types, each with its own set of dedicated methods. Check TrackType
   --  to see available types.
   --  Note: For 3D position/rotation/scale, using the dedicated TYPE_POSITION_3D, TYPE_ROTATION_3D and
   --  TYPE_SCALE_3D track types instead of TYPE_VALUE is recommended for performance reasons.
   type Animation is new Godot.Resource.Resource with null record;

   type TrackType is
      --  Value tracks set values in node properties, but only those which can be interpolated. For 3D
      --  position/rotation/scale, using the dedicated TYPE_POSITION_3D, TYPE_ROTATION_3D and TYPE_SCALE_3D
      --  track types instead of TYPE_VALUE is recommended for performance reasons.
     (TYPE_VALUE,
      --  3D position track (values are stored in Vector3s).
      TYPE_POSITION_3D,
      --  3D rotation track (values are stored in Quaternions).
      TYPE_ROTATION_3D,
      --  3D scale track (values are stored in Vector3s).
      TYPE_SCALE_3D,
      --  Blend shape track.
      TYPE_BLEND_SHAPE,
      --  Method tracks call functions with given arguments per key.
      TYPE_METHOD,
      --  Bezier tracks are used to interpolate a value using custom curves. They can also be used to animate
      --  sub-properties of vectors and colors (e.g. alpha value of a Color).
      TYPE_BEZIER,
      --  Audio tracks are used to play an audio stream with either type of AudioStreamPlayer. The stream can
      --  be trimmed and previewed in the animation.
      TYPE_AUDIO,
      --  Animation tracks play animations in other AnimationPlayer nodes.
      TYPE_ANIMATION);
   for TrackType use
     (TYPE_VALUE => 0,
      TYPE_POSITION_3D => 1,
      TYPE_ROTATION_3D => 2,
      TYPE_SCALE_3D => 3,
      TYPE_BLEND_SHAPE => 4,
      TYPE_METHOD => 5,
      TYPE_BEZIER => 6,
      TYPE_AUDIO => 7,
      TYPE_ANIMATION => 8);
   for TrackType'Size use 64;

   type InterpolationType is
      --  No interpolation (nearest value).
     (INTERPOLATION_NEAREST,
      --  Linear interpolation.
      INTERPOLATION_LINEAR,
      --  Cubic interpolation. This looks smoother than linear interpolation, but is more expensive to
      --  interpolate. Stick to INTERPOLATION_LINEAR for complex 3D animations imported from external
      --  software, even if it requires using a higher animation framerate in return.
      --  Note: If the last and first keys have different values and are close to the ends of the track, a
      --  huge overshoot in interpolation may occur if Track_Set_Interpolation_Loop_Wrap is set to true.
      INTERPOLATION_CUBIC,
      --  Linear interpolation with shortest path rotation.
      --  Note: The result value is always normalized and may not match the key value.
      INTERPOLATION_LINEAR_ANGLE,
      --  Cubic interpolation with shortest path rotation.
      --  Note: The result value is always normalized and may not match the key value.
      INTERPOLATION_CUBIC_ANGLE,
      --  Modified Akima interpolation. Like INTERPOLATION_CUBIC, this produces a smooth curve through the
      --  keys, but it overshoots less and stays flat where three or more adjacent keys have the same value.
      --  It uses two keys on each side of the current segment, so it is slightly more expensive than cubic
      --  interpolation.
      INTERPOLATION_MAKIMA,
      --  Modified Akima interpolation with shortest path rotation.
      --  Note: The result value is always normalized and may not match the key value.
      INTERPOLATION_MAKIMA_ANGLE);
   for InterpolationType use
     (INTERPOLATION_NEAREST => 0,
      INTERPOLATION_LINEAR => 1,
      INTERPOLATION_CUBIC => 2,
      INTERPOLATION_LINEAR_ANGLE => 3,
      INTERPOLATION_CUBIC_ANGLE => 4,
      INTERPOLATION_MAKIMA => 5,
      INTERPOLATION_MAKIMA_ANGLE => 6);
   for InterpolationType'Size use 64;

   type UpdateMode is
      --  Update between keyframes and hold the value.
     (UPDATE_CONTINUOUS,
      --  Update at the keyframes.
      UPDATE_DISCRETE,
      --  Same as UPDATE_CONTINUOUS but works as a flag to capture the value of the current object and perform
      --  interpolation in some methods. See also AnimationMixer.Capture,
      --  AnimationPlayer.playback_auto_capture, and AnimationPlayer.Play_With_Capture.
      UPDATE_CAPTURE);
   for UpdateMode use
     (UPDATE_CONTINUOUS => 0,
      UPDATE_DISCRETE => 1,
      UPDATE_CAPTURE => 2);
   for UpdateMode'Size use 64;

   type LoopMode is
      --  At both ends of the animation, the animation will stop playing.
     (LOOP_NONE,
      --  At both ends of the animation, the animation will be repeated without changing the playback
      --  direction.
      LOOP_LINEAR,
      --  Repeats playback and reverse playback at both ends of the animation.
      LOOP_PINGPONG);
   for LoopMode use
     (LOOP_NONE => 0,
      LOOP_LINEAR => 1,
      LOOP_PINGPONG => 2);
   for LoopMode'Size use 64;

   type LoopedFlag is
      --  This flag indicates that the animation proceeds without any looping.
     (LOOPED_FLAG_NONE,
      --  This flag indicates that the animation has reached the end of the animation and just after loop
      --  processed.
      LOOPED_FLAG_END,
      --  This flag indicates that the animation has reached the start of the animation and just after loop
      --  processed.
      LOOPED_FLAG_START);
   for LoopedFlag use
     (LOOPED_FLAG_NONE => 0,
      LOOPED_FLAG_END => 1,
      LOOPED_FLAG_START => 2);
   for LoopedFlag'Size use 64;

   type FindMode is
      --  Finds the nearest time key.
     (FIND_MODE_NEAREST,
      --  Finds only the key with approximating the time.
      FIND_MODE_APPROX,
      --  Finds only the key with matching the time.
      FIND_MODE_EXACT);
   for FindMode use
     (FIND_MODE_NEAREST => 0,
      FIND_MODE_APPROX => 1,
      FIND_MODE_EXACT => 2);
   for FindMode'Size use 64;

   --  A new Animation, like Animation.new () in GDScript.
   function Create return Animation'Class;

   --  Adds a track to the Animation.
   function Add_Track
     (Self        : Godot.Animation.Animation;
      Type_Value  : Godot.Animation.TrackType;
      At_Position : Integer := -1) return Integer;

   --  Removes a track by specifying the track index.
   procedure Remove_Track (Self : Godot.Animation.Animation; Track_Idx : Integer);

   --  Returns the amount of tracks in the animation.
   function Get_Track_Count (Self : Godot.Animation.Animation) return Integer;

   --  Gets the type of a track.
   function Track_Get_Type (Self : Godot.Animation.Animation; Track_Idx : Integer) return Godot.Animation.TrackType;

   --  Gets the path of a track. For more information on the path format, see Track_Set_Path.
   function Track_Get_Path (Self : Godot.Animation.Animation; Track_Idx : Integer) return Godot.NodePath;

   --  Sets the path of a track. Paths must be valid scene-tree paths to a node and must be specified starting
   --  from the AnimationMixer.root_node that will reproduce the animation. Tracks that control properties or
   --  bones must append their name after the path, separated by ":".
   --  For example, "character/skeleton:ankle" or "character/mesh:transform/local".
   procedure Track_Set_Path
     (Self      : Godot.Animation.Animation;
      Track_Idx : Integer;
      Path      : Godot.NodePath);

   --  Returns the index of the specified track. If the track is not found, return -1.
   function Find_Track
     (Self       : Godot.Animation.Animation;
      Path       : Godot.NodePath;
      Type_Value : Godot.Animation.TrackType) return Integer;

   --  Moves a track up.
   procedure Track_Move_Up (Self : Godot.Animation.Animation; Track_Idx : Integer);

   --  Moves a track down.
   procedure Track_Move_Down (Self : Godot.Animation.Animation; Track_Idx : Integer);

   --  Changes the index position of track Track_Idx to the one defined in To_Idx.
   procedure Track_Move_To
     (Self      : Godot.Animation.Animation;
      Track_Idx : Integer;
      To_Idx    : Integer);

   --  Swaps the track Track_Idx's index position with the track With_Idx.
   procedure Track_Swap
     (Self      : Godot.Animation.Animation;
      Track_Idx : Integer;
      With_Idx  : Integer);

   --  Sets the given track as imported or not.
   procedure Track_Set_Imported
     (Self      : Godot.Animation.Animation;
      Track_Idx : Integer;
      Imported  : Boolean);

   --  Returns true if the given track is imported. Else, return false.
   function Track_Is_Imported (Self : Godot.Animation.Animation; Track_Idx : Integer) return Boolean;

   --  Enables/disables the given track. Tracks are enabled by default.
   procedure Track_Set_Enabled
     (Self      : Godot.Animation.Animation;
      Track_Idx : Integer;
      Enabled   : Boolean);

   --  Returns true if the track at index Track_Idx is enabled.
   function Track_Is_Enabled (Self : Godot.Animation.Animation; Track_Idx : Integer) return Boolean;

   --  Inserts a key in a given 3D position track. Returns the key index.
   function Position_Track_Insert_Key
     (Self      : Godot.Animation.Animation;
      Track_Idx : Integer;
      Time      : Long_Float;
      Position  : Godot.Vector3) return Integer;

   --  Inserts a key in a given 3D rotation track. Returns the key index.
   function Rotation_Track_Insert_Key
     (Self      : Godot.Animation.Animation;
      Track_Idx : Integer;
      Time      : Long_Float;
      Rotation  : Godot.Quaternion) return Integer;

   --  Inserts a key in a given 3D scale track. Returns the key index.
   function Scale_Track_Insert_Key
     (Self      : Godot.Animation.Animation;
      Track_Idx : Integer;
      Time      : Long_Float;
      Scale     : Godot.Vector3) return Integer;

   --  Inserts a key in a given blend shape track. Returns the key index.
   function Blend_Shape_Track_Insert_Key
     (Self      : Godot.Animation.Animation;
      Track_Idx : Integer;
      Time      : Long_Float;
      Amount    : Float) return Integer;

   --  Returns the interpolated position value at the given time (in seconds). The Track_Idx must be the index of
   --  a 3D position track.
   --  Note: If Backward is true, the keys are retrieved on the reversed timeline. See also
   --  Value_Track_Interpolate.
   function Position_Track_Interpolate
     (Self      : Godot.Animation.Animation;
      Track_Idx : Integer;
      Time_Sec  : Long_Float;
      Backward  : Boolean := False) return Godot.Vector3;

   --  Returns the interpolated rotation value at the given time (in seconds). The Track_Idx must be the index of
   --  a 3D rotation track.
   --  Note: If Backward is true, the keys are retrieved on the reversed timeline. See also
   --  Value_Track_Interpolate.
   function Rotation_Track_Interpolate
     (Self      : Godot.Animation.Animation;
      Track_Idx : Integer;
      Time_Sec  : Long_Float;
      Backward  : Boolean := False) return Godot.Quaternion;

   --  Returns the interpolated scale value at the given time (in seconds). The Track_Idx must be the index of a
   --  3D scale track.
   --  Note: If Backward is true, the keys are retrieved on the reversed timeline. See also
   --  Value_Track_Interpolate.
   function Scale_Track_Interpolate
     (Self      : Godot.Animation.Animation;
      Track_Idx : Integer;
      Time_Sec  : Long_Float;
      Backward  : Boolean := False) return Godot.Vector3;

   --  Returns the interpolated blend shape value at the given time (in seconds). The Track_Idx must be the index
   --  of a blend shape track.
   --  Note: If Backward is true, the keys are retrieved on the reversed timeline. See also
   --  Value_Track_Interpolate.
   function Blend_Shape_Track_Interpolate
     (Self      : Godot.Animation.Animation;
      Track_Idx : Integer;
      Time_Sec  : Long_Float;
      Backward  : Boolean := False) return Float;

   --  Inserts a generic key in a given track. Returns the key index.
   function Track_Insert_Key
     (Self       : Godot.Animation.Animation;
      Track_Idx  : Integer;
      Time       : Long_Float;
      Key        : Godot.Variant;
      Transition : Float := 1.0) return Integer;

   --  Removes a key by index in a given track.
   procedure Track_Remove_Key
     (Self      : Godot.Animation.Animation;
      Track_Idx : Integer;
      Key_Idx   : Integer);

   --  Removes a key at Time in a given track.
   procedure Track_Remove_Key_At_Time
     (Self      : Godot.Animation.Animation;
      Track_Idx : Integer;
      Time      : Long_Float);

   --  Sets the value of an existing key.
   procedure Track_Set_Key_Value
     (Self      : Godot.Animation.Animation;
      Track_Idx : Integer;
      Key       : Integer;
      Value     : Godot.Variant);

   --  Sets the transition curve (easing) for a specific key (see the built-in math function @GlobalScope.Ease).
   procedure Track_Set_Key_Transition
     (Self       : Godot.Animation.Animation;
      Track_Idx  : Integer;
      Key_Idx    : Integer;
      Transition : Float);

   --  Sets the time of an existing key.
   procedure Track_Set_Key_Time
     (Self      : Godot.Animation.Animation;
      Track_Idx : Integer;
      Key_Idx   : Integer;
      Time      : Long_Float);

   --  Returns the transition curve (easing) for a specific key (see the built-in math function
   --  @GlobalScope.Ease).
   function Track_Get_Key_Transition
     (Self      : Godot.Animation.Animation;
      Track_Idx : Integer;
      Key_Idx   : Integer) return Float;

   --  Returns the number of keys in a given track.
   function Track_Get_Key_Count (Self : Godot.Animation.Animation; Track_Idx : Integer) return Integer;

   --  Returns the value of a given key in a given track.
   function Track_Get_Key_Value
     (Self      : Godot.Animation.Animation;
      Track_Idx : Integer;
      Key_Idx   : Integer) return Godot.Variant;

   --  Returns the time at which the key is located.
   function Track_Get_Key_Time
     (Self      : Godot.Animation.Animation;
      Track_Idx : Integer;
      Key_Idx   : Integer) return Long_Float;

   --  Finds the key index by time in a given track. Optionally, only find it if the approx/exact time is given.
   --  If Limit is true, it does not return keys outside the animation range.
   --  If Backward is true, the direction is reversed in methods that rely on one directional processing.
   --  For example, in case Find_Mode is FIND_MODE_NEAREST, if there is no key in the current position just after
   --  seeked, the first key found is retrieved by searching before the position, but if Backward is true, the
   --  first key found is retrieved after the position.
   function Track_Find_Key
     (Self      : Godot.Animation.Animation;
      Track_Idx : Integer;
      Time      : Long_Float;
      Find_Mode : Godot.Animation.FindMode := Godot.Animation.FIND_MODE_NEAREST;
      Limit     : Boolean := False;
      Backward  : Boolean := False) return Integer;

   --  Sets the interpolation type of a given track.
   procedure Track_Set_Interpolation_Type
     (Self          : Godot.Animation.Animation;
      Track_Idx     : Integer;
      Interpolation : Godot.Animation.InterpolationType);

   --  Returns the interpolation type of a given track.
   function Track_Get_Interpolation_Type
     (Self      : Godot.Animation.Animation;
      Track_Idx : Integer) return Godot.Animation.InterpolationType;

   --  If true, the track at Track_Idx wraps the interpolation loop.
   --  Note: If Interpolation is true, the animation interpolates between the last and first key of the track. If
   --  the last key is placed exactly at the end of the animation, it is ignored as being placed outside the
   --  looped animation range.
   procedure Track_Set_Interpolation_Loop_Wrap
     (Self          : Godot.Animation.Animation;
      Track_Idx     : Integer;
      Interpolation : Boolean);

   --  Returns true if the track at Track_Idx wraps the interpolation loop. New tracks wrap the interpolation
   --  loop by default.
   function Track_Get_Interpolation_Loop_Wrap (Self : Godot.Animation.Animation; Track_Idx : Integer) return Boolean;

   --  Returns true if the track is compressed, false otherwise. See also Compress.
   function Track_Is_Compressed (Self : Godot.Animation.Animation; Track_Idx : Integer) return Boolean;

   --  Sets the update mode of a value track.
   procedure Value_Track_Set_Update_Mode
     (Self      : Godot.Animation.Animation;
      Track_Idx : Integer;
      Mode      : Godot.Animation.UpdateMode);

   --  Returns the update mode of a value track.
   function Value_Track_Get_Update_Mode
     (Self      : Godot.Animation.Animation;
      Track_Idx : Integer) return Godot.Animation.UpdateMode;

   --  Returns the interpolated value at the given time (in seconds). The Track_Idx must be the index of a value
   --  track.
   --  If Backward is true, the keys are retrieved on the reversed timeline, so the base key is the key after
   --  Time_Sec. This changes the result only for UPDATE_DISCRETE and INTERPOLATION_NEAREST; the other
   --  interpolation types give the same result as forward.
   --  Note: AnimationMixer always passes false for continuous tracks with playback API.
   function Value_Track_Interpolate
     (Self      : Godot.Animation.Animation;
      Track_Idx : Integer;
      Time_Sec  : Long_Float;
      Backward  : Boolean := False) return Godot.Variant;

   --  Returns the method name of a method track.
   function Method_Track_Get_Name
     (Self      : Godot.Animation.Animation;
      Track_Idx : Integer;
      Key_Idx   : Integer) return Godot.StringName;

   --  Returns the arguments values to be called on a method track for a given key in a given track.
   function Method_Track_Get_Params
     (Self      : Godot.Animation.Animation;
      Track_Idx : Integer;
      Key_Idx   : Integer) return Godot.GArray;

   --  Inserts a Bezier Track key at the given Time in seconds. The Track_Idx must be the index of a Bezier
   --  Track.
   --  In_Handle is the left-side weight of the added Bezier curve point, Out_Handle is the right-side one, while
   --  Value is the actual value at this point.
   function Bezier_Track_Insert_Key
     (Self       : Godot.Animation.Animation;
      Track_Idx  : Integer;
      Time       : Long_Float;
      Value      : Float;
      In_Handle  : Godot.Vector2 := Godot.Vector2'(0.0, 0.0);
      Out_Handle : Godot.Vector2 := Godot.Vector2'(0.0, 0.0)) return Integer;

   --  Sets the value of the key identified by Key_Idx to the given value. The Track_Idx must be the index of a
   --  Bezier Track.
   procedure Bezier_Track_Set_Key_Value
     (Self      : Godot.Animation.Animation;
      Track_Idx : Integer;
      Key_Idx   : Integer;
      Value     : Float);

   --  Sets the in handle of the key identified by Key_Idx to value In_Handle. The Track_Idx must be the index of
   --  a Bezier Track.
   procedure Bezier_Track_Set_Key_In_Handle
     (Self                      : Godot.Animation.Animation;
      Track_Idx                 : Integer;
      Key_Idx                   : Integer;
      In_Handle                 : Godot.Vector2;
      Balanced_Value_Time_Ratio : Float := 1.0);

   --  Sets the out handle of the key identified by Key_Idx to value Out_Handle. The Track_Idx must be the index
   --  of a Bezier Track.
   procedure Bezier_Track_Set_Key_Out_Handle
     (Self                      : Godot.Animation.Animation;
      Track_Idx                 : Integer;
      Key_Idx                   : Integer;
      Out_Handle                : Godot.Vector2;
      Balanced_Value_Time_Ratio : Float := 1.0);

   --  Returns the value of the key identified by Key_Idx. The Track_Idx must be the index of a Bezier Track.
   function Bezier_Track_Get_Key_Value
     (Self      : Godot.Animation.Animation;
      Track_Idx : Integer;
      Key_Idx   : Integer) return Float;

   --  Returns the in handle of the key identified by Key_Idx. The Track_Idx must be the index of a Bezier Track.
   function Bezier_Track_Get_Key_In_Handle
     (Self      : Godot.Animation.Animation;
      Track_Idx : Integer;
      Key_Idx   : Integer) return Godot.Vector2;

   --  Returns the out handle of the key identified by Key_Idx. The Track_Idx must be the index of a Bezier
   --  Track.
   function Bezier_Track_Get_Key_Out_Handle
     (Self      : Godot.Animation.Animation;
      Track_Idx : Integer;
      Key_Idx   : Integer) return Godot.Vector2;

   --  Returns the interpolated value at the given Time (in seconds). The Track_Idx must be the index of a Bezier
   --  Track.
   function Bezier_Track_Interpolate
     (Self      : Godot.Animation.Animation;
      Track_Idx : Integer;
      Time      : Long_Float) return Float;

   --  Inserts an Audio Track key at the given Time in seconds. The Track_Idx must be the index of an Audio
   --  Track.
   --  Stream is the AudioStream resource to play. Start_Offset is the number of seconds cut off at the beginning
   --  of the audio stream, while End_Offset is at the ending.
   function Audio_Track_Insert_Key
     (Self         : Godot.Animation.Animation;
      Track_Idx    : Integer;
      Time         : Long_Float;
      Stream       : Godot.Resource.Resource'Class;
      Start_Offset : Float := 0.0;
      End_Offset   : Float := 0.0) return Integer;

   --  Sets the stream of the key identified by Key_Idx to value Stream. The Track_Idx must be the index of an
   --  Audio Track.
   procedure Audio_Track_Set_Key_Stream
     (Self      : Godot.Animation.Animation;
      Track_Idx : Integer;
      Key_Idx   : Integer;
      Stream    : Godot.Resource.Resource'Class);

   --  Sets the start offset of the key identified by Key_Idx to value Offset. The Track_Idx must be the index of
   --  an Audio Track.
   procedure Audio_Track_Set_Key_Start_Offset
     (Self      : Godot.Animation.Animation;
      Track_Idx : Integer;
      Key_Idx   : Integer;
      Offset    : Float);

   --  Sets the end offset of the key identified by Key_Idx to value Offset. The Track_Idx must be the index of
   --  an Audio Track.
   procedure Audio_Track_Set_Key_End_Offset
     (Self      : Godot.Animation.Animation;
      Track_Idx : Integer;
      Key_Idx   : Integer;
      Offset    : Float);

   --  Returns the audio stream of the key identified by Key_Idx. The Track_Idx must be the index of an Audio
   --  Track.
   function Audio_Track_Get_Key_Stream
     (Self      : Godot.Animation.Animation;
      Track_Idx : Integer;
      Key_Idx   : Integer) return Godot.Resource.Resource'Class;

   --  Returns the start offset of the key identified by Key_Idx. The Track_Idx must be the index of an Audio
   --  Track.
   --  Start offset is the number of seconds cut off at the beginning of the audio stream.
   function Audio_Track_Get_Key_Start_Offset
     (Self      : Godot.Animation.Animation;
      Track_Idx : Integer;
      Key_Idx   : Integer) return Float;

   --  Returns the end offset of the key identified by Key_Idx. The Track_Idx must be the index of an Audio
   --  Track.
   --  End offset is the number of seconds cut off at the ending of the audio stream.
   function Audio_Track_Get_Key_End_Offset
     (Self      : Godot.Animation.Animation;
      Track_Idx : Integer;
      Key_Idx   : Integer) return Float;

   --  Sets whether the track will be blended with other animations. If true, the audio playback volume changes
   --  depending on the blend value.
   procedure Audio_Track_Set_Use_Blend
     (Self      : Godot.Animation.Animation;
      Track_Idx : Integer;
      Enable    : Boolean);

   --  Returns true if the track at Track_Idx will be blended with other animations.
   function Audio_Track_Is_Use_Blend (Self : Godot.Animation.Animation; Track_Idx : Integer) return Boolean;

   --  Inserts a key with value Animation at the given Time (in seconds). The Track_Idx must be the index of an
   --  Animation Track.
   function Animation_Track_Insert_Key
     (Self            : Godot.Animation.Animation;
      Track_Idx       : Integer;
      Time            : Long_Float;
      Animation_Value : Godot.StringName) return Integer;

   --  Sets the key identified by Key_Idx to value Animation. The Track_Idx must be the index of an Animation
   --  Track.
   procedure Animation_Track_Set_Key_Animation
     (Self            : Godot.Animation.Animation;
      Track_Idx       : Integer;
      Key_Idx         : Integer;
      Animation_Value : Godot.StringName);

   --  Returns the animation name at the key identified by Key_Idx. The Track_Idx must be the index of an
   --  Animation Track.
   function Animation_Track_Get_Key_Animation
     (Self      : Godot.Animation.Animation;
      Track_Idx : Integer;
      Key_Idx   : Integer) return Godot.StringName;

   --  Adds a marker to this Animation.
   procedure Add_Marker
     (Self : Godot.Animation.Animation;
      Name : Godot.StringName;
      Time : Long_Float);

   --  Removes the marker with the given name from this Animation.
   procedure Remove_Marker (Self : Godot.Animation.Animation; Name : Godot.StringName);

   --  Returns true if this Animation contains a marker with the given name.
   function Has_Marker (Self : Godot.Animation.Animation; Name : Godot.StringName) return Boolean;

   --  Returns the name of the marker located at the given time.
   function Get_Marker_At_Time (Self : Godot.Animation.Animation; Time : Long_Float) return Godot.StringName;

   --  Returns the closest marker that comes after the given time. If no such marker exists, an empty string is
   --  returned.
   function Get_Next_Marker (Self : Godot.Animation.Animation; Time : Long_Float) return Godot.StringName;

   --  Returns the closest marker that comes before the given time. If no such marker exists, an empty string is
   --  returned.
   function Get_Prev_Marker (Self : Godot.Animation.Animation; Time : Long_Float) return Godot.StringName;

   --  Returns the given marker's time.
   function Get_Marker_Time (Self : Godot.Animation.Animation; Name : Godot.StringName) return Long_Float;

   --  Returns every marker in this Animation, sorted ascending by time.
   function Get_Marker_Names (Self : Godot.Animation.Animation) return Godot.PackedStringArray;

   --  Returns the given marker's color.
   function Get_Marker_Color (Self : Godot.Animation.Animation; Name : Godot.StringName) return Godot.Color;

   --  Sets the given marker's color.
   procedure Set_Marker_Color
     (Self        : Godot.Animation.Animation;
      Name        : Godot.StringName;
      Color_Value : Godot.Color);

   --  The total length of the animation (in seconds).
   --  Note: Length is not delimited by the last key, as this one may be before or after the end to ensure
   --  correct interpolation and looping.
   procedure Set_Length (Self : Godot.Animation.Animation; Time_Sec : Long_Float);

   --  The total length of the animation (in seconds).
   --  Note: Length is not delimited by the last key, as this one may be before or after the end to ensure
   --  correct interpolation and looping.
   function Get_Length (Self : Godot.Animation.Animation) return Long_Float;

   --  Determines the behavior of both ends of the animation timeline during animation playback. This indicates
   --  whether and how the animation should be restarted, and is also used to correctly interpolate animation
   --  cycles.
   procedure Set_Loop_Mode (Self : Godot.Animation.Animation; Loop_Mode : Godot.Animation.LoopMode);

   --  Determines the behavior of both ends of the animation timeline during animation playback. This indicates
   --  whether and how the animation should be restarted, and is also used to correctly interpolate animation
   --  cycles.
   function Get_Loop_Mode (Self : Godot.Animation.Animation) return Godot.Animation.LoopMode;

   --  The animation step value.
   procedure Set_Step (Self : Godot.Animation.Animation; Size_Sec : Float);

   --  The animation step value.
   function Get_Step (Self : Godot.Animation.Animation) return Float;

   --  Clear the animation (clear all tracks and reset all).
   procedure Clear (Self : Godot.Animation.Animation);

   --  Adds a new track to To_Animation that is a copy of the given track from this animation.
   procedure Copy_Track
     (Self         : Godot.Animation.Animation;
      Track_Idx    : Integer;
      To_Animation : Godot.Animation.Animation'Class);

   --  Optimize the animation and all its tracks in-place. This will preserve only as many keys as are necessary
   --  to keep the animation within the specified bounds.
   procedure Optimize
     (Self                 : Godot.Animation.Animation;
      Allowed_Velocity_Err : Float := 0.01;
      Allowed_Angular_Err  : Float := 0.01;
      Precision            : Integer := 3);

   --  Compress the animation and all its tracks in-place. This will make Track_Is_Compressed return true once
   --  called on this Animation. Compressed tracks require less memory to be played, and are designed to be used
   --  for complex 3D animations (such as cutscenes) imported from external 3D software. Compression is lossy,
   --  but the difference is usually not noticeable in real world conditions.
   --  Note: Compressed tracks have various limitations (such as not being editable from the editor), so only use
   --  compressed animations if you actually need them.
   procedure Compress
     (Self            : Godot.Animation.Animation;
      Page_Size       : Interfaces.Unsigned_32 := 8192;
      Fps             : Interfaces.Unsigned_32 := 120;
      Split_Tolerance : Float := 4.0);

   --  Returns true if the capture track is included. This is a cached readonly value for performance.
   function Is_Capture_Included (Self : Godot.Animation.Animation) return Boolean;

   --  Make Extended, an Ada type derived from Animation, a new Godot class named Name. Give the procedures that
   --  override Godot's virtual methods (Ready => My_Ready'Access...); leave out the others. Instantiate at
   --  library level, and call Register when your library initializes at the Scene level (on the main thread).
   --  Runs_In_Editor: run the class's code in the editor too, as GDScript's @tool does.
   generic
      type Extended is new Godot.Animation.Animation with private;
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
      --  Override this method to customize the newly duplicated resource created from
      --  PackedScene.Instantiate, if the original's resource_local_to_scene is set to true. (Godot's
      --  _setup_local_to_scene; in full: Godot.Resource.Extension)
      Setup_Local_To_Scene :
        access procedure
          (Self : in out Extended) := null;
      --  Override this method to return a custom RID when Get_Rid is called. (Godot's _get_rid; in full:
      --  Godot.Resource.Extension)
      Get_Rid :
        access function
          (Self : in out Extended)
          return Godot.RID := null;
      --  For resources that store state in non-exported properties, such as via Object.Validate_Property or
      --  Object.Get_Property_List, this method must be implemented to clear them. (Godot's _reset_state; in
      --  full: Godot.Resource.Extension)
      Reset_State :
        access procedure
          (Self : in out Extended) := null;
      --  Override this method to execute additional logic after Set_Path_Cache is called on this object.
      --  (Godot's _set_path_cache; in full: Godot.Resource.Extension)
      Set_Path_Cache :
        access procedure
          (Self : in out Extended;
           Path : Godot.GString) := null;
   package Extension is

      package Shared is new Godot.Classes
        (Extended, Name, "Animation", Runs_In_Editor, Notification, Is_Abstract, Is_Virtual, Icon, Image,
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

end Godot.Animation;
