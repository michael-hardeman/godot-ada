--  GENERATED from extension_api.json by tools/generate.py. DO NOT EDIT.
--  Regenerate with: make generate

with Godot.Animation;
with Godot.InputEvent;
with Godot.Runtime;
with Godot.Tween;
with Godot.Virtuals;
with System;
with Ada.Unchecked_Deallocation;
with System.Address_To_Access_Conversions;
with Godot.Registry;
with Godot.Virtuals.AnimationMixer;
with Godot.Virtuals.Node;

package body Godot.AnimationPlayer is

   pragma Warnings (Off, "use clause for type*");
   use type Interfaces.Integer_64;
   use type Interfaces.Unsigned_8;
   pragma Warnings (On, "use clause for type*");

   function Make (Handle : System.Address; Counted : Boolean) return Godot.Wrapper'Class is
   begin
      return Result : Godot.AnimationPlayer.AnimationPlayer do
         Godot.Wrapper (Result).Handle := Handle;
         Godot.Wrapper (Result).Counted := Counted;
      end return;
   end Make;

   function Create return AnimationPlayer'Class is
   begin
      return AnimationPlayer'Class (Runtime.Construct_Object ("AnimationPlayer", AnimationPlayer'Tag));
   end Create;

   Animation_Set_Next_Bind : Runtime.Method_Cache;

   procedure Animation_Set_Next
     (Self           : Godot.AnimationPlayer.AnimationPlayer;
      Animation_From : Godot.StringName;
      Animation_To   : Godot.StringName) is
   begin
      Runtime.Call (Animation_Set_Next_Bind, "AnimationPlayer", "animation_set_next", 3740211285,
         Runtime.Not_Null (Godot.Handle (Self)), [Animation_From.Value.Native'Address,
         Animation_To.Value.Native'Address], System.Null_Address);
   end Animation_Set_Next;

   Animation_Get_Next_Bind : Runtime.Method_Cache;

   function Animation_Get_Next
     (Self           : Godot.AnimationPlayer.AnimationPlayer;
      Animation_From : Godot.StringName) return Godot.StringName is
      Result : aliased Godot.StringName;
   begin
      Runtime.Call (Animation_Get_Next_Bind, "AnimationPlayer", "animation_get_next", 1965194235,
         Runtime.Not_Null (Godot.Handle (Self)), [Animation_From.Value.Native'Address], Result.Value.Native'Address);
      return Result;
   end Animation_Get_Next;

   Set_Blend_Time_Bind : Runtime.Method_Cache;

   procedure Set_Blend_Time
     (Self           : Godot.AnimationPlayer.AnimationPlayer;
      Animation_From : Godot.StringName;
      Animation_To   : Godot.StringName;
      Sec            : Long_Float) is
      Sec_Argument : aliased constant Long_Float := Sec;
   begin
      Runtime.Call (Set_Blend_Time_Bind, "AnimationPlayer", "set_blend_time", 3231131886,
         Runtime.Not_Null (Godot.Handle (Self)), [Animation_From.Value.Native'Address,
         Animation_To.Value.Native'Address, Sec_Argument'Address], System.Null_Address);
   end Set_Blend_Time;

   Get_Blend_Time_Bind : Runtime.Method_Cache;

   function Get_Blend_Time
     (Self           : Godot.AnimationPlayer.AnimationPlayer;
      Animation_From : Godot.StringName;
      Animation_To   : Godot.StringName) return Long_Float is
      Result : aliased Long_Float := 0.0;
   begin
      Runtime.Call (Get_Blend_Time_Bind, "AnimationPlayer", "get_blend_time", 1958752504,
         Runtime.Not_Null (Godot.Handle (Self)), [Animation_From.Value.Native'Address,
         Animation_To.Value.Native'Address], Result'Address);
      return Result;
   end Get_Blend_Time;

   Set_Default_Blend_Time_Bind : Runtime.Method_Cache;

   procedure Set_Default_Blend_Time (Self : Godot.AnimationPlayer.AnimationPlayer; Sec : Long_Float) is
      Sec_Argument : aliased constant Long_Float := Sec;
   begin
      Runtime.Call (Set_Default_Blend_Time_Bind, "AnimationPlayer", "set_default_blend_time", 373806689,
         Runtime.Not_Null (Godot.Handle (Self)), [Sec_Argument'Address], System.Null_Address);
   end Set_Default_Blend_Time;

   Get_Default_Blend_Time_Bind : Runtime.Method_Cache;

   function Get_Default_Blend_Time (Self : Godot.AnimationPlayer.AnimationPlayer) return Long_Float is
      Result : aliased Long_Float := 0.0;
   begin
      Runtime.Call (Get_Default_Blend_Time_Bind, "AnimationPlayer", "get_default_blend_time", 1740695150,
         Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, Result'Address);
      return Result;
   end Get_Default_Blend_Time;

   Set_Auto_Capture_Bind : Runtime.Method_Cache;

   procedure Set_Auto_Capture (Self : Godot.AnimationPlayer.AnimationPlayer; Auto_Capture : Boolean) is
      Auto_Capture_Argument : aliased constant Interfaces.Unsigned_8 := Boolean'Pos (Auto_Capture);
   begin
      Runtime.Call (Set_Auto_Capture_Bind, "AnimationPlayer", "set_auto_capture", 2586408642,
         Runtime.Not_Null (Godot.Handle (Self)), [Auto_Capture_Argument'Address], System.Null_Address);
   end Set_Auto_Capture;

   Is_Auto_Capture_Bind : Runtime.Method_Cache;

   function Is_Auto_Capture (Self : Godot.AnimationPlayer.AnimationPlayer) return Boolean is
      Result : aliased Interfaces.Unsigned_8 := 0;
   begin
      Runtime.Call (Is_Auto_Capture_Bind, "AnimationPlayer", "is_auto_capture", 36873697,
         Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, Result'Address);
      return Result /= 0;
   end Is_Auto_Capture;

   Set_Auto_Capture_Duration_Bind : Runtime.Method_Cache;

   procedure Set_Auto_Capture_Duration
     (Self                  : Godot.AnimationPlayer.AnimationPlayer;
      Auto_Capture_Duration : Long_Float) is
      Auto_Capture_Duration_Argument : aliased constant Long_Float := Auto_Capture_Duration;
   begin
      Runtime.Call (Set_Auto_Capture_Duration_Bind, "AnimationPlayer", "set_auto_capture_duration", 373806689,
         Runtime.Not_Null (Godot.Handle (Self)), [Auto_Capture_Duration_Argument'Address], System.Null_Address);
   end Set_Auto_Capture_Duration;

   Get_Auto_Capture_Duration_Bind : Runtime.Method_Cache;

   function Get_Auto_Capture_Duration (Self : Godot.AnimationPlayer.AnimationPlayer) return Long_Float is
      Result : aliased Long_Float := 0.0;
   begin
      Runtime.Call (Get_Auto_Capture_Duration_Bind, "AnimationPlayer", "get_auto_capture_duration", 1740695150,
         Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, Result'Address);
      return Result;
   end Get_Auto_Capture_Duration;

   Set_Auto_Capture_Transition_Type_Bind : Runtime.Method_Cache;

   procedure Set_Auto_Capture_Transition_Type
     (Self                         : Godot.AnimationPlayer.AnimationPlayer;
      Auto_Capture_Transition_Type : Godot.Tween.TransitionType) is
      Auto_Capture_Transition_Type_Argument : aliased constant Interfaces.Integer_64 :=
        Godot.Tween.TransitionType'Enum_Rep (Auto_Capture_Transition_Type);
   begin
      Runtime.Call (Set_Auto_Capture_Transition_Type_Bind, "AnimationPlayer", "set_auto_capture_transition_type",
         1058637742, Runtime.Not_Null (Godot.Handle (Self)), [Auto_Capture_Transition_Type_Argument'Address],
         System.Null_Address);
   end Set_Auto_Capture_Transition_Type;

   Get_Auto_Capture_Transition_Type_Bind : Runtime.Method_Cache;

   function Get_Auto_Capture_Transition_Type
     (Self : Godot.AnimationPlayer.AnimationPlayer) return Godot.Tween.TransitionType is
      Result : aliased Interfaces.Integer_64 := 0;
   begin
      Runtime.Call (Get_Auto_Capture_Transition_Type_Bind, "AnimationPlayer", "get_auto_capture_transition_type",
         3842314528, Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, Result'Address);
      return Godot.Tween.TransitionType'Enum_Val (Result);
   end Get_Auto_Capture_Transition_Type;

   Set_Auto_Capture_Ease_Type_Bind : Runtime.Method_Cache;

   procedure Set_Auto_Capture_Ease_Type
     (Self                   : Godot.AnimationPlayer.AnimationPlayer;
      Auto_Capture_Ease_Type : Godot.Tween.EaseType) is
      Auto_Capture_Ease_Type_Argument : aliased constant Interfaces.Integer_64 :=
        Godot.Tween.EaseType'Enum_Rep (Auto_Capture_Ease_Type);
   begin
      Runtime.Call (Set_Auto_Capture_Ease_Type_Bind, "AnimationPlayer", "set_auto_capture_ease_type", 1208105857,
         Runtime.Not_Null (Godot.Handle (Self)), [Auto_Capture_Ease_Type_Argument'Address], System.Null_Address);
   end Set_Auto_Capture_Ease_Type;

   Get_Auto_Capture_Ease_Type_Bind : Runtime.Method_Cache;

   function Get_Auto_Capture_Ease_Type (Self : Godot.AnimationPlayer.AnimationPlayer) return Godot.Tween.EaseType is
      Result : aliased Interfaces.Integer_64 := 0;
   begin
      Runtime.Call (Get_Auto_Capture_Ease_Type_Bind, "AnimationPlayer", "get_auto_capture_ease_type", 631880200,
         Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, Result'Address);
      return Godot.Tween.EaseType'Enum_Val (Result);
   end Get_Auto_Capture_Ease_Type;

   Play_Bind : Runtime.Method_Cache;

   procedure Play
     (Self         : Godot.AnimationPlayer.AnimationPlayer;
      Name         : Godot.StringName := "";
      Custom_Blend : Long_Float := -1.0;
      Custom_Speed : Float := 1.0;
      From_End     : Boolean := False) is
      Custom_Blend_Argument : aliased constant Long_Float := Custom_Blend;
      Custom_Speed_Argument : aliased constant Long_Float := Long_Float (Custom_Speed);
      From_End_Argument : aliased constant Interfaces.Unsigned_8 := Boolean'Pos (From_End);
   begin
      Runtime.Call (Play_Bind, "AnimationPlayer", "play", 3118260607, Runtime.Not_Null (Godot.Handle (Self)),
         [Name.Value.Native'Address, Custom_Blend_Argument'Address, Custom_Speed_Argument'Address,
         From_End_Argument'Address], System.Null_Address);
   end Play;

   Play_Section_With_Markers_Bind : Runtime.Method_Cache;

   procedure Play_Section_With_Markers
     (Self         : Godot.AnimationPlayer.AnimationPlayer;
      Name         : Godot.StringName := "";
      Start_Marker : Godot.StringName := "";
      End_Marker   : Godot.StringName := "";
      Custom_Blend : Long_Float := -1.0;
      Custom_Speed : Float := 1.0;
      From_End     : Boolean := False) is
      Custom_Blend_Argument : aliased constant Long_Float := Custom_Blend;
      Custom_Speed_Argument : aliased constant Long_Float := Long_Float (Custom_Speed);
      From_End_Argument : aliased constant Interfaces.Unsigned_8 := Boolean'Pos (From_End);
   begin
      Runtime.Call (Play_Section_With_Markers_Bind, "AnimationPlayer", "play_section_with_markers", 1421431412,
         Runtime.Not_Null (Godot.Handle (Self)), [Name.Value.Native'Address, Start_Marker.Value.Native'Address,
         End_Marker.Value.Native'Address, Custom_Blend_Argument'Address, Custom_Speed_Argument'Address,
         From_End_Argument'Address], System.Null_Address);
   end Play_Section_With_Markers;

   Play_Section_Bind : Runtime.Method_Cache;

   procedure Play_Section
     (Self         : Godot.AnimationPlayer.AnimationPlayer;
      Name         : Godot.StringName := "";
      Start_Time   : Long_Float := -1.0;
      End_Time     : Long_Float := -1.0;
      Custom_Blend : Long_Float := -1.0;
      Custom_Speed : Float := 1.0;
      From_End     : Boolean := False) is
      Start_Time_Argument : aliased constant Long_Float := Start_Time;
      End_Time_Argument : aliased constant Long_Float := End_Time;
      Custom_Blend_Argument : aliased constant Long_Float := Custom_Blend;
      Custom_Speed_Argument : aliased constant Long_Float := Long_Float (Custom_Speed);
      From_End_Argument : aliased constant Interfaces.Unsigned_8 := Boolean'Pos (From_End);
   begin
      Runtime.Call (Play_Section_Bind, "AnimationPlayer", "play_section", 284774635,
         Runtime.Not_Null (Godot.Handle (Self)), [Name.Value.Native'Address, Start_Time_Argument'Address,
         End_Time_Argument'Address, Custom_Blend_Argument'Address, Custom_Speed_Argument'Address,
         From_End_Argument'Address], System.Null_Address);
   end Play_Section;

   Play_Backwards_Bind : Runtime.Method_Cache;

   procedure Play_Backwards
     (Self         : Godot.AnimationPlayer.AnimationPlayer;
      Name         : Godot.StringName := "";
      Custom_Blend : Long_Float := -1.0) is
      Custom_Blend_Argument : aliased constant Long_Float := Custom_Blend;
   begin
      Runtime.Call (Play_Backwards_Bind, "AnimationPlayer", "play_backwards", 2787282401,
         Runtime.Not_Null (Godot.Handle (Self)), [Name.Value.Native'Address, Custom_Blend_Argument'Address],
         System.Null_Address);
   end Play_Backwards;

   Play_Section_With_Markers_Backwards_Bind : Runtime.Method_Cache;

   procedure Play_Section_With_Markers_Backwards
     (Self         : Godot.AnimationPlayer.AnimationPlayer;
      Name         : Godot.StringName := "";
      Start_Marker : Godot.StringName := "";
      End_Marker   : Godot.StringName := "";
      Custom_Blend : Long_Float := -1.0) is
      Custom_Blend_Argument : aliased constant Long_Float := Custom_Blend;
   begin
      Runtime.Call (Play_Section_With_Markers_Backwards_Bind, "AnimationPlayer",
         "play_section_with_markers_backwards", 910195100, Runtime.Not_Null (Godot.Handle (Self)),
         [Name.Value.Native'Address, Start_Marker.Value.Native'Address, End_Marker.Value.Native'Address,
         Custom_Blend_Argument'Address], System.Null_Address);
   end Play_Section_With_Markers_Backwards;

   Play_Section_Backwards_Bind : Runtime.Method_Cache;

   procedure Play_Section_Backwards
     (Self         : Godot.AnimationPlayer.AnimationPlayer;
      Name         : Godot.StringName := "";
      Start_Time   : Long_Float := -1.0;
      End_Time     : Long_Float := -1.0;
      Custom_Blend : Long_Float := -1.0) is
      Start_Time_Argument : aliased constant Long_Float := Start_Time;
      End_Time_Argument : aliased constant Long_Float := End_Time;
      Custom_Blend_Argument : aliased constant Long_Float := Custom_Blend;
   begin
      Runtime.Call (Play_Section_Backwards_Bind, "AnimationPlayer", "play_section_backwards", 831955981,
         Runtime.Not_Null (Godot.Handle (Self)), [Name.Value.Native'Address, Start_Time_Argument'Address,
         End_Time_Argument'Address, Custom_Blend_Argument'Address], System.Null_Address);
   end Play_Section_Backwards;

   Play_With_Capture_Bind : Runtime.Method_Cache;

   procedure Play_With_Capture
     (Self         : Godot.AnimationPlayer.AnimationPlayer;
      Name         : Godot.StringName := "";
      Duration     : Long_Float := -1.0;
      Custom_Blend : Long_Float := -1.0;
      Custom_Speed : Float := 1.0;
      From_End     : Boolean := False;
      Trans_Type   : Godot.Tween.TransitionType;
      Ease_Type    : Godot.Tween.EaseType) is
      Duration_Argument : aliased constant Long_Float := Duration;
      Custom_Blend_Argument : aliased constant Long_Float := Custom_Blend;
      Custom_Speed_Argument : aliased constant Long_Float := Long_Float (Custom_Speed);
      From_End_Argument : aliased constant Interfaces.Unsigned_8 := Boolean'Pos (From_End);
      Trans_Type_Argument : aliased constant Interfaces.Integer_64 := Godot.Tween.TransitionType'Enum_Rep (Trans_Type);
      Ease_Type_Argument : aliased constant Interfaces.Integer_64 := Godot.Tween.EaseType'Enum_Rep (Ease_Type);
   begin
      Runtime.Call (Play_With_Capture_Bind, "AnimationPlayer", "play_with_capture", 1572969103,
         Runtime.Not_Null (Godot.Handle (Self)), [Name.Value.Native'Address, Duration_Argument'Address,
         Custom_Blend_Argument'Address, Custom_Speed_Argument'Address, From_End_Argument'Address,
         Trans_Type_Argument'Address, Ease_Type_Argument'Address], System.Null_Address);
   end Play_With_Capture;

   procedure Play_With_Capture
     (Self         : Godot.AnimationPlayer.AnimationPlayer;
      Name         : Godot.StringName := "";
      Duration     : Long_Float := -1.0;
      Custom_Blend : Long_Float := -1.0;
      Custom_Speed : Float := 1.0;
      From_End     : Boolean := False) is
      Duration_Argument : aliased constant Long_Float := Duration;
      Custom_Blend_Argument : aliased constant Long_Float := Custom_Blend;
      Custom_Speed_Argument : aliased constant Long_Float := Long_Float (Custom_Speed);
      From_End_Argument : aliased constant Interfaces.Unsigned_8 := Boolean'Pos (From_End);
      Trans_Type_Argument : aliased constant Interfaces.Integer_64 := 0;
      Ease_Type_Argument : aliased constant Interfaces.Integer_64 := 0;
   begin
      Runtime.Call (Play_With_Capture_Bind, "AnimationPlayer", "play_with_capture", 1572969103,
         Runtime.Not_Null (Godot.Handle (Self)), [Name.Value.Native'Address, Duration_Argument'Address,
         Custom_Blend_Argument'Address, Custom_Speed_Argument'Address, From_End_Argument'Address,
         Trans_Type_Argument'Address, Ease_Type_Argument'Address], System.Null_Address);
   end Play_With_Capture;

   Pause_Bind : Runtime.Method_Cache;

   procedure Pause (Self : Godot.AnimationPlayer.AnimationPlayer) is
   begin
      Runtime.Call (Pause_Bind, "AnimationPlayer", "pause", 3218959716, Runtime.Not_Null (Godot.Handle (Self)),
         Runtime.NO_ARGUMENTS, System.Null_Address);
   end Pause;

   Stop_Bind : Runtime.Method_Cache;

   procedure Stop (Self : Godot.AnimationPlayer.AnimationPlayer; Keep_State : Boolean := False) is
      Keep_State_Argument : aliased constant Interfaces.Unsigned_8 := Boolean'Pos (Keep_State);
   begin
      Runtime.Call (Stop_Bind, "AnimationPlayer", "stop", 107499316, Runtime.Not_Null (Godot.Handle (Self)),
         [Keep_State_Argument'Address], System.Null_Address);
   end Stop;

   Is_Playing_Bind : Runtime.Method_Cache;

   function Is_Playing (Self : Godot.AnimationPlayer.AnimationPlayer) return Boolean is
      Result : aliased Interfaces.Unsigned_8 := 0;
   begin
      Runtime.Call (Is_Playing_Bind, "AnimationPlayer", "is_playing", 36873697,
         Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, Result'Address);
      return Result /= 0;
   end Is_Playing;

   Is_Animation_Active_Bind : Runtime.Method_Cache;

   function Is_Animation_Active (Self : Godot.AnimationPlayer.AnimationPlayer) return Boolean is
      Result : aliased Interfaces.Unsigned_8 := 0;
   begin
      Runtime.Call (Is_Animation_Active_Bind, "AnimationPlayer", "is_animation_active", 36873697,
         Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, Result'Address);
      return Result /= 0;
   end Is_Animation_Active;

   Set_Current_Animation_Bind : Runtime.Method_Cache;

   procedure Set_Current_Animation (Self : Godot.AnimationPlayer.AnimationPlayer; Animation : Godot.StringName) is
   begin
      Runtime.Call (Set_Current_Animation_Bind, "AnimationPlayer", "set_current_animation", 3304788590,
         Runtime.Not_Null (Godot.Handle (Self)), [Animation.Value.Native'Address], System.Null_Address);
   end Set_Current_Animation;

   Get_Current_Animation_Bind : Runtime.Method_Cache;

   function Get_Current_Animation (Self : Godot.AnimationPlayer.AnimationPlayer) return Godot.StringName is
      Result : aliased Godot.StringName;
   begin
      Runtime.Call (Get_Current_Animation_Bind, "AnimationPlayer", "get_current_animation", 2002593661,
         Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, Result.Value.Native'Address);
      return Result;
   end Get_Current_Animation;

   Set_Assigned_Animation_Bind : Runtime.Method_Cache;

   procedure Set_Assigned_Animation (Self : Godot.AnimationPlayer.AnimationPlayer; Animation : Godot.StringName) is
   begin
      Runtime.Call (Set_Assigned_Animation_Bind, "AnimationPlayer", "set_assigned_animation", 3304788590,
         Runtime.Not_Null (Godot.Handle (Self)), [Animation.Value.Native'Address], System.Null_Address);
   end Set_Assigned_Animation;

   Get_Assigned_Animation_Bind : Runtime.Method_Cache;

   function Get_Assigned_Animation (Self : Godot.AnimationPlayer.AnimationPlayer) return Godot.StringName is
      Result : aliased Godot.StringName;
   begin
      Runtime.Call (Get_Assigned_Animation_Bind, "AnimationPlayer", "get_assigned_animation", 2002593661,
         Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, Result.Value.Native'Address);
      return Result;
   end Get_Assigned_Animation;

   Queue_Bind : Runtime.Method_Cache;

   procedure Queue (Self : Godot.AnimationPlayer.AnimationPlayer; Name : Godot.StringName) is
   begin
      Runtime.Call (Queue_Bind, "AnimationPlayer", "queue", 3304788590, Runtime.Not_Null (Godot.Handle (Self)),
         [Name.Value.Native'Address], System.Null_Address);
   end Queue;

   Get_Queue_Bind : Runtime.Method_Cache;

   function Get_Queue (Self : Godot.AnimationPlayer.AnimationPlayer) return Godot.GArray is
      Result : aliased Godot.GArray;
   begin
      Runtime.Call (Get_Queue_Bind, "AnimationPlayer", "get_queue", 2915620761,
         Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, Result.Value.Native'Address);
      return Result;
   end Get_Queue;

   Clear_Queue_Bind : Runtime.Method_Cache;

   procedure Clear_Queue (Self : Godot.AnimationPlayer.AnimationPlayer) is
   begin
      Runtime.Call (Clear_Queue_Bind, "AnimationPlayer", "clear_queue", 3218959716,
         Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, System.Null_Address);
   end Clear_Queue;

   Set_Speed_Scale_Bind : Runtime.Method_Cache;

   procedure Set_Speed_Scale (Self : Godot.AnimationPlayer.AnimationPlayer; Speed : Float) is
      Speed_Argument : aliased constant Long_Float := Long_Float (Speed);
   begin
      Runtime.Call (Set_Speed_Scale_Bind, "AnimationPlayer", "set_speed_scale", 373806689,
         Runtime.Not_Null (Godot.Handle (Self)), [Speed_Argument'Address], System.Null_Address);
   end Set_Speed_Scale;

   Get_Speed_Scale_Bind : Runtime.Method_Cache;

   function Get_Speed_Scale (Self : Godot.AnimationPlayer.AnimationPlayer) return Float is
      Result : aliased Long_Float := 0.0;
   begin
      Runtime.Call (Get_Speed_Scale_Bind, "AnimationPlayer", "get_speed_scale", 1740695150,
         Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, Result'Address);
      return Float (Result);
   end Get_Speed_Scale;

   Get_Playing_Speed_Bind : Runtime.Method_Cache;

   function Get_Playing_Speed (Self : Godot.AnimationPlayer.AnimationPlayer) return Float is
      Result : aliased Long_Float := 0.0;
   begin
      Runtime.Call (Get_Playing_Speed_Bind, "AnimationPlayer", "get_playing_speed", 1740695150,
         Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, Result'Address);
      return Float (Result);
   end Get_Playing_Speed;

   Set_Autoplay_Bind : Runtime.Method_Cache;

   procedure Set_Autoplay (Self : Godot.AnimationPlayer.AnimationPlayer; Name : Godot.StringName) is
   begin
      Runtime.Call (Set_Autoplay_Bind, "AnimationPlayer", "set_autoplay", 3304788590,
         Runtime.Not_Null (Godot.Handle (Self)), [Name.Value.Native'Address], System.Null_Address);
   end Set_Autoplay;

   Get_Autoplay_Bind : Runtime.Method_Cache;

   function Get_Autoplay (Self : Godot.AnimationPlayer.AnimationPlayer) return Godot.StringName is
      Result : aliased Godot.StringName;
   begin
      Runtime.Call (Get_Autoplay_Bind, "AnimationPlayer", "get_autoplay", 2002593661,
         Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, Result.Value.Native'Address);
      return Result;
   end Get_Autoplay;

   Set_Movie_Quit_On_Finish_Enabled_Bind : Runtime.Method_Cache;

   procedure Set_Movie_Quit_On_Finish_Enabled (Self : Godot.AnimationPlayer.AnimationPlayer; Enabled : Boolean) is
      Enabled_Argument : aliased constant Interfaces.Unsigned_8 := Boolean'Pos (Enabled);
   begin
      Runtime.Call (Set_Movie_Quit_On_Finish_Enabled_Bind, "AnimationPlayer", "set_movie_quit_on_finish_enabled",
         2586408642, Runtime.Not_Null (Godot.Handle (Self)), [Enabled_Argument'Address], System.Null_Address);
   end Set_Movie_Quit_On_Finish_Enabled;

   Is_Movie_Quit_On_Finish_Enabled_Bind : Runtime.Method_Cache;

   function Is_Movie_Quit_On_Finish_Enabled (Self : Godot.AnimationPlayer.AnimationPlayer) return Boolean is
      Result : aliased Interfaces.Unsigned_8 := 0;
   begin
      Runtime.Call (Is_Movie_Quit_On_Finish_Enabled_Bind, "AnimationPlayer", "is_movie_quit_on_finish_enabled",
         36873697, Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, Result'Address);
      return Result /= 0;
   end Is_Movie_Quit_On_Finish_Enabled;

   Set_Clear_Cache_On_Stop_Enabled_Bind : Runtime.Method_Cache;

   procedure Set_Clear_Cache_On_Stop_Enabled (Self : Godot.AnimationPlayer.AnimationPlayer; Enabled : Boolean) is
      Enabled_Argument : aliased constant Interfaces.Unsigned_8 := Boolean'Pos (Enabled);
   begin
      Runtime.Call (Set_Clear_Cache_On_Stop_Enabled_Bind, "AnimationPlayer", "set_clear_cache_on_stop_enabled",
         2586408642, Runtime.Not_Null (Godot.Handle (Self)), [Enabled_Argument'Address], System.Null_Address);
   end Set_Clear_Cache_On_Stop_Enabled;

   Is_Clear_Cache_On_Stop_Enabled_Bind : Runtime.Method_Cache;

   function Is_Clear_Cache_On_Stop_Enabled (Self : Godot.AnimationPlayer.AnimationPlayer) return Boolean is
      Result : aliased Interfaces.Unsigned_8 := 0;
   begin
      Runtime.Call (Is_Clear_Cache_On_Stop_Enabled_Bind, "AnimationPlayer", "is_clear_cache_on_stop_enabled",
         36873697, Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, Result'Address);
      return Result /= 0;
   end Is_Clear_Cache_On_Stop_Enabled;

   Get_Current_Animation_Position_Bind : Runtime.Method_Cache;

   function Get_Current_Animation_Position (Self : Godot.AnimationPlayer.AnimationPlayer) return Long_Float is
      Result : aliased Long_Float := 0.0;
   begin
      Runtime.Call (Get_Current_Animation_Position_Bind, "AnimationPlayer", "get_current_animation_position",
         1740695150, Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, Result'Address);
      return Result;
   end Get_Current_Animation_Position;

   Get_Current_Animation_Length_Bind : Runtime.Method_Cache;

   function Get_Current_Animation_Length (Self : Godot.AnimationPlayer.AnimationPlayer) return Long_Float is
      Result : aliased Long_Float := 0.0;
   begin
      Runtime.Call (Get_Current_Animation_Length_Bind, "AnimationPlayer", "get_current_animation_length", 1740695150,
         Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, Result'Address);
      return Result;
   end Get_Current_Animation_Length;

   Set_Section_With_Markers_Bind : Runtime.Method_Cache;

   procedure Set_Section_With_Markers
     (Self         : Godot.AnimationPlayer.AnimationPlayer;
      Start_Marker : Godot.StringName := "";
      End_Marker   : Godot.StringName := "") is
   begin
      Runtime.Call (Set_Section_With_Markers_Bind, "AnimationPlayer", "set_section_with_markers", 794792241,
         Runtime.Not_Null (Godot.Handle (Self)), [Start_Marker.Value.Native'Address, End_Marker.Value.Native'Address],
         System.Null_Address);
   end Set_Section_With_Markers;

   Set_Section_Bind : Runtime.Method_Cache;

   procedure Set_Section
     (Self       : Godot.AnimationPlayer.AnimationPlayer;
      Start_Time : Long_Float := -1.0;
      End_Time   : Long_Float := -1.0) is
      Start_Time_Argument : aliased constant Long_Float := Start_Time;
      End_Time_Argument : aliased constant Long_Float := End_Time;
   begin
      Runtime.Call (Set_Section_Bind, "AnimationPlayer", "set_section", 3749779719,
         Runtime.Not_Null (Godot.Handle (Self)), [Start_Time_Argument'Address, End_Time_Argument'Address],
         System.Null_Address);
   end Set_Section;

   Reset_Section_Bind : Runtime.Method_Cache;

   procedure Reset_Section (Self : Godot.AnimationPlayer.AnimationPlayer) is
   begin
      Runtime.Call (Reset_Section_Bind, "AnimationPlayer", "reset_section", 3218959716,
         Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, System.Null_Address);
   end Reset_Section;

   Get_Section_Start_Time_Bind : Runtime.Method_Cache;

   function Get_Section_Start_Time (Self : Godot.AnimationPlayer.AnimationPlayer) return Long_Float is
      Result : aliased Long_Float := 0.0;
   begin
      Runtime.Call (Get_Section_Start_Time_Bind, "AnimationPlayer", "get_section_start_time", 1740695150,
         Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, Result'Address);
      return Result;
   end Get_Section_Start_Time;

   Get_Section_End_Time_Bind : Runtime.Method_Cache;

   function Get_Section_End_Time (Self : Godot.AnimationPlayer.AnimationPlayer) return Long_Float is
      Result : aliased Long_Float := 0.0;
   begin
      Runtime.Call (Get_Section_End_Time_Bind, "AnimationPlayer", "get_section_end_time", 1740695150,
         Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, Result'Address);
      return Result;
   end Get_Section_End_Time;

   Has_Section_Bind : Runtime.Method_Cache;

   function Has_Section (Self : Godot.AnimationPlayer.AnimationPlayer) return Boolean is
      Result : aliased Interfaces.Unsigned_8 := 0;
   begin
      Runtime.Call (Has_Section_Bind, "AnimationPlayer", "has_section", 36873697,
         Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, Result'Address);
      return Result /= 0;
   end Has_Section;

   Seek_Bind : Runtime.Method_Cache;

   procedure Seek
     (Self        : Godot.AnimationPlayer.AnimationPlayer;
      Seconds     : Long_Float;
      Update      : Boolean := False;
      Update_Only : Boolean := False) is
      Seconds_Argument : aliased constant Long_Float := Seconds;
      Update_Argument : aliased constant Interfaces.Unsigned_8 := Boolean'Pos (Update);
      Update_Only_Argument : aliased constant Interfaces.Unsigned_8 := Boolean'Pos (Update_Only);
   begin
      Runtime.Call (Seek_Bind, "AnimationPlayer", "seek", 1807872683, Runtime.Not_Null (Godot.Handle (Self)),
         [Seconds_Argument'Address, Update_Argument'Address, Update_Only_Argument'Address], System.Null_Address);
   end Seek;

   Set_Process_Callback_Bind : Runtime.Method_Cache;

   procedure Set_Process_Callback
     (Self : Godot.AnimationPlayer.AnimationPlayer;
      Mode : Godot.AnimationPlayer.AnimationProcessCallback) is
      Mode_Argument : aliased constant Interfaces.Integer_64 :=
        Godot.AnimationPlayer.AnimationProcessCallback'Enum_Rep (Mode);
   begin
      Runtime.Call (Set_Process_Callback_Bind, "AnimationPlayer", "set_process_callback", 1663839457,
         Runtime.Not_Null (Godot.Handle (Self)), [Mode_Argument'Address], System.Null_Address);
   end Set_Process_Callback;

   Get_Process_Callback_Bind : Runtime.Method_Cache;

   function Get_Process_Callback
     (Self : Godot.AnimationPlayer.AnimationPlayer) return Godot.AnimationPlayer.AnimationProcessCallback is
      Result : aliased Interfaces.Integer_64 := 0;
   begin
      Runtime.Call (Get_Process_Callback_Bind, "AnimationPlayer", "get_process_callback", 4207496604,
         Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, Result'Address);
      return Godot.AnimationPlayer.AnimationProcessCallback'Enum_Val (Result);
   end Get_Process_Callback;

   Set_Method_Call_Mode_Bind : Runtime.Method_Cache;

   procedure Set_Method_Call_Mode
     (Self : Godot.AnimationPlayer.AnimationPlayer;
      Mode : Godot.AnimationPlayer.AnimationMethodCallMode) is
      Mode_Argument : aliased constant Interfaces.Integer_64 :=
        Godot.AnimationPlayer.AnimationMethodCallMode'Enum_Rep (Mode);
   begin
      Runtime.Call (Set_Method_Call_Mode_Bind, "AnimationPlayer", "set_method_call_mode", 3413514846,
         Runtime.Not_Null (Godot.Handle (Self)), [Mode_Argument'Address], System.Null_Address);
   end Set_Method_Call_Mode;

   Get_Method_Call_Mode_Bind : Runtime.Method_Cache;

   function Get_Method_Call_Mode
     (Self : Godot.AnimationPlayer.AnimationPlayer) return Godot.AnimationPlayer.AnimationMethodCallMode is
      Result : aliased Interfaces.Integer_64 := 0;
   begin
      Runtime.Call (Get_Method_Call_Mode_Bind, "AnimationPlayer", "get_method_call_mode", 3583380054,
         Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, Result'Address);
      return Godot.AnimationPlayer.AnimationMethodCallMode'Enum_Val (Result);
   end Get_Method_Call_Mode;

   Set_Root_Bind : Runtime.Method_Cache;

   procedure Set_Root (Self : Godot.AnimationPlayer.AnimationPlayer; Path : Godot.NodePath) is
   begin
      Runtime.Call (Set_Root_Bind, "AnimationPlayer", "set_root", 1348162250, Runtime.Not_Null (Godot.Handle (Self)),
         [Path.Value.Native'Address], System.Null_Address);
   end Set_Root;

   Get_Root_Bind : Runtime.Method_Cache;

   function Get_Root (Self : Godot.AnimationPlayer.AnimationPlayer) return Godot.NodePath is
      Result : aliased Godot.NodePath;
   begin
      Runtime.Call (Get_Root_Bind, "AnimationPlayer", "get_root", 4075236667, Runtime.Not_Null (Godot.Handle (Self)),
         Runtime.NO_ARGUMENTS, Result.Value.Native'Address);
      return Result;
   end Get_Root;

   package body Extension is

      package Conversions is new System.Address_To_Access_Conversions (Extended);
      procedure Deallocate is new Ada.Unchecked_Deallocation (Extended, Conversions.Object_Pointer);

      Class : Registry.Class_Access;

      --  The typed generics' registrations, run by Register; or at once, for one instantiated after it.
      type Registration is access procedure;
      type Queued;
      type Queued_Access is access Queued;
      type Queued is record
         Run  : Registration;
         Next : Queued_Access;
      end record;
      First_Queued, Last_Queued : Queued_Access;

      procedure Enqueue (Run : Registration) is
         Item : constant Queued_Access := new Queued'(Run => Run, Next => null);
      begin
         if Last_Queued = null then
            First_Queued := Item;
         else
            Last_Queued.Next := Item;
         end if;
         Last_Queued := Item;
         if Registry."/=" (Class, null) then
            Run.all;
         end if;
      end Enqueue;

      procedure Run_Queued is
         Item : Queued_Access := First_Queued;
      begin
         while Item /= null loop
            Item.Run.all;
            Item := Item.Next;
         end loop;
      end Run_Queued;

      function New_Instance (Object : System.Address) return System.Address is
         Instance : constant Conversions.Object_Pointer := new Extended;
      begin
         Godot.Wrapper (Instance.all).Handle := Object;
         return Conversions.To_Address (Instance);
      end New_Instance;

      pragma Warnings (Off, "*is not modified, could be declared constant");
      Notification_Callback : access procedure (Self : in out Extended; What : Integer) := Notification;
      pragma Warnings (On, "*is not modified, could be declared constant");

      procedure Notify (Instance : System.Address; What : Integer) is
      begin
         Notification_Callback (Conversions.To_Pointer (Instance).all, What);
      end Notify;

      procedure Free_Instance (Instance : System.Address) is
         Pointer : Conversions.Object_Pointer := Conversions.To_Pointer (Instance);
      begin
         Godot.Wrapper (Pointer.all).Handle := System.Null_Address;
         Deallocate (Pointer);
      end Free_Instance;

      pragma Warnings (Off, "*is not modified, could be declared constant");
      Post_Process_Key_Value_Callback :
        access function
          (Self            : in out Extended;
           Animation_Value : Godot.Animation.Animation'Class;
           Track           : Integer;
           Value           : Godot.Variant;
           Object_Id       : Interfaces.Unsigned_64;
           Object_Sub_Idx  : Integer)
          return Godot.Variant := Post_Process_Key_Value;
      procedure Post_Process_Key_Value_Thunk
        is new Godot.Virtuals.AnimationMixer.Post_Process_Key_Value
          (Extended, Post_Process_Key_Value_Callback);
      Process_Callback :
        access procedure
          (Self        : in out Extended;
           Delta_Value : Long_Float) := Process;
      procedure Process_Thunk
        is new Godot.Virtuals.Node.Process
          (Extended, Process_Callback);
      Physics_Process_Callback :
        access procedure
          (Self        : in out Extended;
           Delta_Value : Long_Float) := Physics_Process;
      procedure Physics_Process_Thunk
        is new Godot.Virtuals.Node.Physics_Process
          (Extended, Physics_Process_Callback);
      Enter_Tree_Callback :
        access procedure
          (Self : in out Extended) := Enter_Tree;
      procedure Enter_Tree_Thunk
        is new Godot.Virtuals.Node.Enter_Tree
          (Extended, Enter_Tree_Callback);
      Exit_Tree_Callback :
        access procedure
          (Self : in out Extended) := Exit_Tree;
      procedure Exit_Tree_Thunk
        is new Godot.Virtuals.Node.Exit_Tree
          (Extended, Exit_Tree_Callback);
      Ready_Callback :
        access procedure
          (Self : in out Extended) := Ready;
      procedure Ready_Thunk
        is new Godot.Virtuals.Node.Ready
          (Extended, Ready_Callback);
      Get_Configuration_Warnings_Callback :
        access function
          (Self : in out Extended)
          return Godot.PackedStringArray := Get_Configuration_Warnings;
      procedure Get_Configuration_Warnings_Thunk
        is new Godot.Virtuals.Node.Get_Configuration_Warnings
          (Extended, Get_Configuration_Warnings_Callback);
      Get_Accessibility_Configuration_Warnings_Callback :
        access function
          (Self : in out Extended)
          return Godot.PackedStringArray := Get_Accessibility_Configuration_Warnings;
      procedure Get_Accessibility_Configuration_Warnings_Thunk
        is new Godot.Virtuals.Node.Get_Accessibility_Configuration_Warnings
          (Extended, Get_Accessibility_Configuration_Warnings_Callback);
      Input_Callback :
        access procedure
          (Self  : in out Extended;
           Event : Godot.InputEvent.InputEvent'Class) := Input;
      procedure Input_Thunk
        is new Godot.Virtuals.Node.Input
          (Extended, Input_Callback);
      Shortcut_Input_Callback :
        access procedure
          (Self  : in out Extended;
           Event : Godot.InputEvent.InputEvent'Class) := Shortcut_Input;
      procedure Shortcut_Input_Thunk
        is new Godot.Virtuals.Node.Shortcut_Input
          (Extended, Shortcut_Input_Callback);
      Unhandled_Input_Callback :
        access procedure
          (Self  : in out Extended;
           Event : Godot.InputEvent.InputEvent'Class) := Unhandled_Input;
      procedure Unhandled_Input_Thunk
        is new Godot.Virtuals.Node.Unhandled_Input
          (Extended, Unhandled_Input_Callback);
      Unhandled_Key_Input_Callback :
        access procedure
          (Self  : in out Extended;
           Event : Godot.InputEvent.InputEvent'Class) := Unhandled_Key_Input;
      procedure Unhandled_Key_Input_Thunk
        is new Godot.Virtuals.Node.Unhandled_Key_Input
          (Extended, Unhandled_Key_Input_Callback);
      Get_Focused_Accessibility_Element_Callback :
        access function
          (Self : in out Extended)
          return Godot.RID := Get_Focused_Accessibility_Element;
      procedure Get_Focused_Accessibility_Element_Thunk
        is new Godot.Virtuals.Node.Get_Focused_Accessibility_Element
          (Extended, Get_Focused_Accessibility_Element_Callback);
      pragma Warnings (On, "*is not modified, could be declared constant");

      procedure Register is
      begin
         Class := Registry.New_Class (Name, "AnimationPlayer", New_Instance'Unrestricted_Access,
           Free_Instance'Unrestricted_Access, Runs_In_Editor);
         if Post_Process_Key_Value /= null then
            Registry.Add_Virtual (Class, "_post_process_key_value", Post_Process_Key_Value_Thunk'Unrestricted_Access);
         end if;
         if Process /= null then
            Registry.Add_Virtual (Class, "_process", Process_Thunk'Unrestricted_Access);
         end if;
         if Physics_Process /= null then
            Registry.Add_Virtual (Class, "_physics_process", Physics_Process_Thunk'Unrestricted_Access);
         end if;
         if Enter_Tree /= null then
            Registry.Add_Virtual (Class, "_enter_tree", Enter_Tree_Thunk'Unrestricted_Access);
         end if;
         if Exit_Tree /= null then
            Registry.Add_Virtual (Class, "_exit_tree", Exit_Tree_Thunk'Unrestricted_Access);
         end if;
         if Ready /= null then
            Registry.Add_Virtual (Class, "_ready", Ready_Thunk'Unrestricted_Access);
         end if;
         if Get_Configuration_Warnings /= null then
            Registry.Add_Virtual (Class, "_get_configuration_warnings",
              Get_Configuration_Warnings_Thunk'Unrestricted_Access);
         end if;
         if Get_Accessibility_Configuration_Warnings /= null then
            Registry.Add_Virtual (Class, "_get_accessibility_configuration_warnings",
              Get_Accessibility_Configuration_Warnings_Thunk'Unrestricted_Access);
         end if;
         if Input /= null then
            Registry.Add_Virtual (Class, "_input", Input_Thunk'Unrestricted_Access);
         end if;
         if Shortcut_Input /= null then
            Registry.Add_Virtual (Class, "_shortcut_input", Shortcut_Input_Thunk'Unrestricted_Access);
         end if;
         if Unhandled_Input /= null then
            Registry.Add_Virtual (Class, "_unhandled_input", Unhandled_Input_Thunk'Unrestricted_Access);
         end if;
         if Unhandled_Key_Input /= null then
            Registry.Add_Virtual (Class, "_unhandled_key_input", Unhandled_Key_Input_Thunk'Unrestricted_Access);
         end if;
         if Get_Focused_Accessibility_Element /= null then
            Registry.Add_Virtual (Class, "_get_focused_accessibility_element",
              Get_Focused_Accessibility_Element_Thunk'Unrestricted_Access);
         end if;
         if Notification /= null then
            Registry.Set_Notification (Class, Notify'Unrestricted_Access);
         end if;
         Registry.Register (Class);
         Run_Queued;
      end Register;

      procedure Add_Signal
        (Signal    : Standard.String;
         Arguments : Godot.Signals.Argument_List := Godot.Signals.NO_ARGUMENTS) is
      begin
         Registry.Add_Signal (Class, Signal, Arguments);
      end Add_Signal;

      type Method_Handler is new Godot.Callables.Handler with record
         Object : System.Address;
         Run    : Method;
      end record;

      overriding procedure Call
        (Self : in out Method_Handler; Arguments : Godot.Variant_Array; Result : in out Godot.Variant);

      overriding procedure Call
        (Self : in out Method_Handler; Arguments : Godot.Variant_Array; Result : in out Godot.Variant)
      is
         pragma Unreferenced (Result);
         Instance : constant System.Address := Registry.Instance_Of (Self.Object, Class);
      begin
         if System."=" (Instance, System.Null_Address) then
            raise Godot.Godot_Error with Name & ": the object of this Callable is gone";
         end if;
         Self.Run (Conversions.To_Pointer (Instance).all, Arguments);
      end Call;

      type Procedure_Binding is new Registry.Method_Binding with record
         Call : Method;
      end record;

      overriding procedure Invoke
        (Self      : Procedure_Binding;
         Instance  : System.Address;
         Arguments : Godot.Variant_Array;
         Result    : in out Godot.Variant);

      overriding procedure Invoke
        (Self      : Procedure_Binding;
         Instance  : System.Address;
         Arguments : Godot.Variant_Array;
         Result    : in out Godot.Variant)
      is
         pragma Unreferenced (Result);
      begin
         Self.Call (Conversions.To_Pointer (Instance).all, Arguments);
      end Invoke;

      type Function_Binding is new Registry.Method_Binding with record
         Call : Function_Method;
      end record;

      overriding procedure Invoke
        (Self      : Function_Binding;
         Instance  : System.Address;
         Arguments : Godot.Variant_Array;
         Result    : in out Godot.Variant);

      overriding procedure Invoke
        (Self      : Function_Binding;
         Instance  : System.Address;
         Arguments : Godot.Variant_Array;
         Result    : in out Godot.Variant) is
      begin
         Self.Call (Conversions.To_Pointer (Instance).all, Arguments, Result);
      end Invoke;

      type Getter_Binding is new Registry.Method_Binding with record
         Get : Getter;
      end record;

      overriding procedure Invoke
        (Self      : Getter_Binding;
         Instance  : System.Address;
         Arguments : Godot.Variant_Array;
         Result    : in out Godot.Variant);

      overriding procedure Invoke
        (Self      : Getter_Binding;
         Instance  : System.Address;
         Arguments : Godot.Variant_Array;
         Result    : in out Godot.Variant)
      is
         pragma Unreferenced (Arguments);
      begin
         Result := Self.Get (Conversions.To_Pointer (Instance).all);
      end Invoke;

      type Setter_Binding is new Registry.Method_Binding with record
         Set : Setter;
      end record;

      overriding procedure Invoke
        (Self      : Setter_Binding;
         Instance  : System.Address;
         Arguments : Godot.Variant_Array;
         Result    : in out Godot.Variant);

      overriding procedure Invoke
        (Self      : Setter_Binding;
         Instance  : System.Address;
         Arguments : Godot.Variant_Array;
         Result    : in out Godot.Variant)
      is
         pragma Unreferenced (Result);
      begin
         Self.Set (Conversions.To_Pointer (Instance).all, Arguments (Arguments'First));
      end Invoke;

      procedure Add_Method
        (Method_Name : Standard.String;
         Call        : not null Method;
         Arguments   : Godot.Signals.Argument_List := Godot.Signals.NO_ARGUMENTS;
         Defaults    : Godot.Variant_Array := Godot.NO_VARIANTS) is
      begin
         Registry.Add_Method
           (Class, Method_Name, new Procedure_Binding'(Call => Call), Arguments, Returns => False,
            Result => Godot.TYPE_NIL, Defaults => Defaults);
      end Add_Method;

      procedure Add_Method
        (Method_Name : Standard.String;
         Call        : not null Function_Method;
         Arguments   : Godot.Signals.Argument_List := Godot.Signals.NO_ARGUMENTS;
         Result      : Godot.Variant_Type := Godot.TYPE_NIL;
         Defaults    : Godot.Variant_Array := Godot.NO_VARIANTS) is
      begin
         Registry.Add_Method
           (Class, Method_Name, new Function_Binding'(Call => Call), Arguments, Returns => True,
            Result => Result, Defaults => Defaults);
      end Add_Method;

      procedure Add_Static_Method
        (Method_Name : Standard.String;
         Call        : not null Godot.Callables.Procedure_Access;
         Arguments   : Godot.Signals.Argument_List := Godot.Signals.NO_ARGUMENTS;
         Defaults    : Godot.Variant_Array := Godot.NO_VARIANTS) is
      begin
         Registry.Add_Static_Method (Class, Method_Name, Call, Arguments, Defaults);
      end Add_Static_Method;

      procedure Add_Static_Method
        (Method_Name : Standard.String;
         Call        : not null Godot.Callables.Function_Access;
         Arguments   : Godot.Signals.Argument_List := Godot.Signals.NO_ARGUMENTS;
         Result      : Godot.Variant_Type := Godot.TYPE_NIL;
         Defaults    : Godot.Variant_Array := Godot.NO_VARIANTS) is
      begin
         Registry.Add_Static_Method (Class, Method_Name, Call, Arguments, Result, Defaults);
      end Add_Static_Method;

      procedure Add_Property
        (Property    : Standard.String;
         Kind        : Godot.Variant_Type;
         Get         : not null Getter;
         Set         : Setter := null;
         Hint        : Godot.Global_Scope.PropertyHint := Godot.Global_Scope.PROPERTY_HINT_NONE;
         Hint_String : Standard.String := "";
         Usage       : Godot.Global_Scope.PropertyUsageFlags := Godot.Global_Scope.PROPERTY_USAGE_DEFAULT) is
      begin
         Registry.Add_Method
           (Class, "get_" & Property, new Getter_Binding'(Get => Get), Godot.Signals.NO_ARGUMENTS,
            Returns => True, Result => Kind);
         if Set /= null then
            Registry.Add_Method
              (Class, "set_" & Property, new Setter_Binding'(Set => Set), [("value", Kind)],
               Returns => False, Result => Godot.TYPE_NIL);
         end if;
         Registry.Add_Property
           (Class, Property, Kind, Interfaces.Unsigned_32 (Godot.Global_Scope.PropertyHint'Enum_Rep (Hint)),
            Hint_String, Interfaces.Unsigned_32 (Usage), (if Set = null then "" else "set_" & Property),
            "get_" & Property);
      end Add_Property;

      function To_Callable (Self : Extended; Call : not null Method) return Godot.Callable is
        (Godot.Callables.To_Callable
           (Method_Handler'(Object => Godot.Handle (Self), Run => Call), Target => Self));

      function Get (Item : Godot.Wrapper'Class) return access Extended is
        (Conversions.To_Pointer (Registry.Instance_Of (Godot.Handle (Item), Class)));

      package body Property is

         type Pointer_1 is access all Value;

         function Get_Thunk (Self : Extended) return Godot.Variant is (To_Variant (Get (Self)));

         procedure Set_Thunk (Self : in out Extended; Item : Godot.Variant) is
         begin
            Set (Self, From_Variant (Item));
         end Set_Thunk;

         procedure Add_To_Class is
         begin
            Add_Property
              (Property_Name, Kind_Of (Pointer_1'(null)), Get_Thunk'Unrestricted_Access,
               Set_Thunk'Unrestricted_Access, Hint, Hint_String, Usage);
         end Add_To_Class;

      begin
         Enqueue (Add_To_Class'Unrestricted_Access);
      end Property;

      package body Read_Only_Property is

         type Pointer_1 is access all Value;

         function Get_Thunk (Self : Extended) return Godot.Variant is (To_Variant (Get (Self)));

         procedure Add_To_Class is
         begin
            Add_Property
              (Property_Name, Kind_Of (Pointer_1'(null)), Get_Thunk'Unrestricted_Access,
               null, Hint, Hint_String, Usage);
         end Add_To_Class;

      begin
         Enqueue (Add_To_Class'Unrestricted_Access);
      end Read_Only_Property;

      package body Function_0 is

         type Pointer_0 is access all Result_Type;

         procedure Thunk
           (Self : in out Extended; Arguments : Godot.Variant_Array; Value : in out Godot.Variant) is
            pragma Unreferenced (Arguments);
         begin
            Value := To_Variant (Result_Type'(Call (Self)));
         end Thunk;

         procedure Add_To_Class is
         begin
            Add_Method (Method_Name, Thunk'Unrestricted_Access, Godot.Signals.NO_ARGUMENTS,
              Result => Kind_Of (Pointer_0'(null)));
         end Add_To_Class;

      begin
         Enqueue (Add_To_Class'Unrestricted_Access);
      end Function_0;

      package body Function_1 is

         type Pointer_1 is access all Argument_1;
         type Pointer_0 is access all Result_Type;

         procedure Thunk
           (Self : in out Extended; Arguments : Godot.Variant_Array; Value : in out Godot.Variant) is
         begin
            Value := To_Variant (Result_Type'(Call (Self, From_Variant (Arguments (Arguments'First + 0)))));
         end Thunk;

         procedure Add_To_Class is
         begin
            Add_Method (Method_Name, Thunk'Unrestricted_Access, [(+Name_1, Kind_Of (Pointer_1'(null)))],
              Result => Kind_Of (Pointer_0'(null)));
         end Add_To_Class;

      begin
         Enqueue (Add_To_Class'Unrestricted_Access);
      end Function_1;

      package body Function_2 is

         type Pointer_1 is access all Argument_1;
         type Pointer_2 is access all Argument_2;
         type Pointer_0 is access all Result_Type;

         procedure Thunk
           (Self : in out Extended; Arguments : Godot.Variant_Array; Value : in out Godot.Variant) is
         begin
            Value := To_Variant (Result_Type'(Call (Self, From_Variant (Arguments (Arguments'First + 0)),
              From_Variant (Arguments (Arguments'First + 1)))));
         end Thunk;

         procedure Add_To_Class is
         begin
            Add_Method (Method_Name, Thunk'Unrestricted_Access, [(+Name_1, Kind_Of (Pointer_1'(null))), (+Name_2,
              Kind_Of (Pointer_2'(null)))], Result => Kind_Of (Pointer_0'(null)));
         end Add_To_Class;

      begin
         Enqueue (Add_To_Class'Unrestricted_Access);
      end Function_2;

      package body Function_3 is

         type Pointer_1 is access all Argument_1;
         type Pointer_2 is access all Argument_2;
         type Pointer_3 is access all Argument_3;
         type Pointer_0 is access all Result_Type;

         procedure Thunk
           (Self : in out Extended; Arguments : Godot.Variant_Array; Value : in out Godot.Variant) is
         begin
            Value := To_Variant (Result_Type'(Call (Self, From_Variant (Arguments (Arguments'First + 0)),
              From_Variant (Arguments (Arguments'First + 1)), From_Variant (Arguments (Arguments'First + 2)))));
         end Thunk;

         procedure Add_To_Class is
         begin
            Add_Method (Method_Name, Thunk'Unrestricted_Access, [(+Name_1, Kind_Of (Pointer_1'(null))), (+Name_2,
              Kind_Of (Pointer_2'(null))), (+Name_3, Kind_Of (Pointer_3'(null)))],
              Result => Kind_Of (Pointer_0'(null)));
         end Add_To_Class;

      begin
         Enqueue (Add_To_Class'Unrestricted_Access);
      end Function_3;

      package body Function_4 is

         type Pointer_1 is access all Argument_1;
         type Pointer_2 is access all Argument_2;
         type Pointer_3 is access all Argument_3;
         type Pointer_4 is access all Argument_4;
         type Pointer_0 is access all Result_Type;

         procedure Thunk
           (Self : in out Extended; Arguments : Godot.Variant_Array; Value : in out Godot.Variant) is
         begin
            Value := To_Variant (Result_Type'(Call (Self, From_Variant (Arguments (Arguments'First + 0)),
              From_Variant (Arguments (Arguments'First + 1)), From_Variant (Arguments (Arguments'First + 2)),
              From_Variant (Arguments (Arguments'First + 3)))));
         end Thunk;

         procedure Add_To_Class is
         begin
            Add_Method (Method_Name, Thunk'Unrestricted_Access, [(+Name_1, Kind_Of (Pointer_1'(null))), (+Name_2,
              Kind_Of (Pointer_2'(null))), (+Name_3, Kind_Of (Pointer_3'(null))), (+Name_4,
              Kind_Of (Pointer_4'(null)))], Result => Kind_Of (Pointer_0'(null)));
         end Add_To_Class;

      begin
         Enqueue (Add_To_Class'Unrestricted_Access);
      end Function_4;

      package body Procedure_0 is

         procedure Thunk (Self : in out Extended; Arguments : Godot.Variant_Array) is
            pragma Unreferenced (Arguments);
         begin
            Call (Self);
         end Thunk;

         procedure Add_To_Class is
         begin
            Add_Method (Method_Name, Thunk'Unrestricted_Access, Godot.Signals.NO_ARGUMENTS);
         end Add_To_Class;

      begin
         Enqueue (Add_To_Class'Unrestricted_Access);
      end Procedure_0;

      package body Procedure_1 is

         type Pointer_1 is access all Argument_1;

         procedure Thunk (Self : in out Extended; Arguments : Godot.Variant_Array) is
         begin
            Call (Self, From_Variant (Arguments (Arguments'First + 0)));
         end Thunk;

         procedure Add_To_Class is
         begin
            Add_Method (Method_Name, Thunk'Unrestricted_Access, [(+Name_1, Kind_Of (Pointer_1'(null)))]);
         end Add_To_Class;

      begin
         Enqueue (Add_To_Class'Unrestricted_Access);
      end Procedure_1;

      package body Procedure_2 is

         type Pointer_1 is access all Argument_1;
         type Pointer_2 is access all Argument_2;

         procedure Thunk (Self : in out Extended; Arguments : Godot.Variant_Array) is
         begin
            Call (Self, From_Variant (Arguments (Arguments'First + 0)), From_Variant (Arguments (Arguments'First + 1)));
         end Thunk;

         procedure Add_To_Class is
         begin
            Add_Method (Method_Name, Thunk'Unrestricted_Access, [(+Name_1, Kind_Of (Pointer_1'(null))), (+Name_2,
              Kind_Of (Pointer_2'(null)))]);
         end Add_To_Class;

      begin
         Enqueue (Add_To_Class'Unrestricted_Access);
      end Procedure_2;

      package body Procedure_3 is

         type Pointer_1 is access all Argument_1;
         type Pointer_2 is access all Argument_2;
         type Pointer_3 is access all Argument_3;

         procedure Thunk (Self : in out Extended; Arguments : Godot.Variant_Array) is
         begin
            Call (Self, From_Variant (Arguments (Arguments'First + 0)), From_Variant (Arguments (Arguments'First + 1)),
              From_Variant (Arguments (Arguments'First + 2)));
         end Thunk;

         procedure Add_To_Class is
         begin
            Add_Method (Method_Name, Thunk'Unrestricted_Access, [(+Name_1, Kind_Of (Pointer_1'(null))), (+Name_2,
              Kind_Of (Pointer_2'(null))), (+Name_3, Kind_Of (Pointer_3'(null)))]);
         end Add_To_Class;

      begin
         Enqueue (Add_To_Class'Unrestricted_Access);
      end Procedure_3;

      package body Procedure_4 is

         type Pointer_1 is access all Argument_1;
         type Pointer_2 is access all Argument_2;
         type Pointer_3 is access all Argument_3;
         type Pointer_4 is access all Argument_4;

         procedure Thunk (Self : in out Extended; Arguments : Godot.Variant_Array) is
         begin
            Call (Self, From_Variant (Arguments (Arguments'First + 0)), From_Variant (Arguments (Arguments'First + 1)),
              From_Variant (Arguments (Arguments'First + 2)), From_Variant (Arguments (Arguments'First + 3)));
         end Thunk;

         procedure Add_To_Class is
         begin
            Add_Method (Method_Name, Thunk'Unrestricted_Access, [(+Name_1, Kind_Of (Pointer_1'(null))), (+Name_2,
              Kind_Of (Pointer_2'(null))), (+Name_3, Kind_Of (Pointer_3'(null))), (+Name_4,
              Kind_Of (Pointer_4'(null)))]);
         end Add_To_Class;

      begin
         Enqueue (Add_To_Class'Unrestricted_Access);
      end Procedure_4;

      package body Signal_0 is

         procedure Emit (Self : Extended) is
         begin
            Self.Emit_Signal (Godot.StringName'(Godot."+" (Signal_Name)));
         end Emit;

         procedure Add_To_Class is
         begin
            Add_Signal (Signal_Name, Godot.Signals.NO_ARGUMENTS);
         end Add_To_Class;

      begin
         Enqueue (Add_To_Class'Unrestricted_Access);
      end Signal_0;

      package body Signal_1 is

         type Pointer_1 is access all Argument_1;

         procedure Emit (Self : Extended; Item_1 : Argument_1) is
         begin
            Self.Emit_Signal (Godot.StringName'(Godot."+" (Signal_Name)), [To_Variant (Item_1)]);
         end Emit;

         procedure Add_To_Class is
         begin
            Add_Signal (Signal_Name, [(+Name_1, Kind_Of (Pointer_1'(null)))]);
         end Add_To_Class;

      begin
         Enqueue (Add_To_Class'Unrestricted_Access);
      end Signal_1;

      package body Signal_2 is

         type Pointer_1 is access all Argument_1;
         type Pointer_2 is access all Argument_2;

         procedure Emit (Self : Extended; Item_1 : Argument_1; Item_2 : Argument_2) is
         begin
            Self.Emit_Signal (Godot.StringName'(Godot."+" (Signal_Name)), [To_Variant (Item_1), To_Variant (Item_2)]);
         end Emit;

         procedure Add_To_Class is
         begin
            Add_Signal (Signal_Name, [(+Name_1, Kind_Of (Pointer_1'(null))), (+Name_2, Kind_Of (Pointer_2'(null)))]);
         end Add_To_Class;

      begin
         Enqueue (Add_To_Class'Unrestricted_Access);
      end Signal_2;

      package body Signal_3 is

         type Pointer_1 is access all Argument_1;
         type Pointer_2 is access all Argument_2;
         type Pointer_3 is access all Argument_3;

         procedure Emit (Self : Extended; Item_1 : Argument_1; Item_2 : Argument_2; Item_3 : Argument_3) is
         begin
            Self.Emit_Signal (Godot.StringName'(Godot."+" (Signal_Name)), [To_Variant (Item_1), To_Variant (Item_2),
              To_Variant (Item_3)]);
         end Emit;

         procedure Add_To_Class is
         begin
            Add_Signal (Signal_Name, [(+Name_1, Kind_Of (Pointer_1'(null))), (+Name_2, Kind_Of (Pointer_2'(null))),
              (+Name_3, Kind_Of (Pointer_3'(null)))]);
         end Add_To_Class;

      begin
         Enqueue (Add_To_Class'Unrestricted_Access);
      end Signal_3;

      package body Signal_4 is

         type Pointer_1 is access all Argument_1;
         type Pointer_2 is access all Argument_2;
         type Pointer_3 is access all Argument_3;
         type Pointer_4 is access all Argument_4;

         procedure Emit
           (Self : Extended; Item_1 : Argument_1; Item_2 : Argument_2; Item_3 : Argument_3; Item_4 : Argument_4) is
         begin
            Self.Emit_Signal (Godot.StringName'(Godot."+" (Signal_Name)), [To_Variant (Item_1), To_Variant (Item_2),
              To_Variant (Item_3), To_Variant (Item_4)]);
         end Emit;

         procedure Add_To_Class is
         begin
            Add_Signal (Signal_Name, [(+Name_1, Kind_Of (Pointer_1'(null))), (+Name_2, Kind_Of (Pointer_2'(null))),
              (+Name_3, Kind_Of (Pointer_3'(null))), (+Name_4, Kind_Of (Pointer_4'(null)))]);
         end Add_To_Class;

      begin
         Enqueue (Add_To_Class'Unrestricted_Access);
      end Signal_4;

   end Extension;

   procedure Register is
   begin
      Runtime.Register_Class ("AnimationPlayer", Godot.AnimationPlayer.AnimationPlayer'Tag, Make'Access,
        Counted => False);
   end Register;

begin
   Register;
end Godot.AnimationPlayer;
