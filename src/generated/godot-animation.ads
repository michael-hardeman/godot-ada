--  GENERATED from extension_api.json by tools/generate.py. DO NOT EDIT.
--  Regenerate with: make generate

with Godot.Callables;
with Godot.Classes;
with Godot.Global_Scope;
with Godot.Resource;
with Godot.Signals;
with Interfaces;

package Godot.Animation is

   type Animation is new Godot.Resource.Resource with null record;

   type TrackType is
     (TYPE_VALUE,
      TYPE_POSITION_3D,
      TYPE_ROTATION_3D,
      TYPE_SCALE_3D,
      TYPE_BLEND_SHAPE,
      TYPE_METHOD,
      TYPE_BEZIER,
      TYPE_AUDIO,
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
     (INTERPOLATION_NEAREST,
      INTERPOLATION_LINEAR,
      INTERPOLATION_CUBIC,
      INTERPOLATION_LINEAR_ANGLE,
      INTERPOLATION_CUBIC_ANGLE,
      INTERPOLATION_MAKIMA,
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
     (UPDATE_CONTINUOUS,
      UPDATE_DISCRETE,
      UPDATE_CAPTURE);
   for UpdateMode use
     (UPDATE_CONTINUOUS => 0,
      UPDATE_DISCRETE => 1,
      UPDATE_CAPTURE => 2);
   for UpdateMode'Size use 64;

   type LoopMode is
     (LOOP_NONE,
      LOOP_LINEAR,
      LOOP_PINGPONG);
   for LoopMode use
     (LOOP_NONE => 0,
      LOOP_LINEAR => 1,
      LOOP_PINGPONG => 2);
   for LoopMode'Size use 64;

   type LoopedFlag is
     (LOOPED_FLAG_NONE,
      LOOPED_FLAG_END,
      LOOPED_FLAG_START);
   for LoopedFlag use
     (LOOPED_FLAG_NONE => 0,
      LOOPED_FLAG_END => 1,
      LOOPED_FLAG_START => 2);
   for LoopedFlag'Size use 64;

   type FindMode is
     (FIND_MODE_NEAREST,
      FIND_MODE_APPROX,
      FIND_MODE_EXACT);
   for FindMode use
     (FIND_MODE_NEAREST => 0,
      FIND_MODE_APPROX => 1,
      FIND_MODE_EXACT => 2);
   for FindMode'Size use 64;

   --  A new Animation, like Animation.new () in GDScript.
   function Create return Animation'Class;

   function Add_Track
     (Self        : Godot.Animation.Animation;
      Type_Value  : Godot.Animation.TrackType;
      At_Position : Integer := -1) return Integer;

   procedure Remove_Track (Self : Godot.Animation.Animation; Track_Idx : Integer);

   function Get_Track_Count (Self : Godot.Animation.Animation) return Integer;

   function Track_Get_Type (Self : Godot.Animation.Animation; Track_Idx : Integer) return Godot.Animation.TrackType;

   function Track_Get_Path (Self : Godot.Animation.Animation; Track_Idx : Integer) return Godot.NodePath;

   procedure Track_Set_Path
     (Self      : Godot.Animation.Animation;
      Track_Idx : Integer;
      Path      : Godot.NodePath);

   function Find_Track
     (Self       : Godot.Animation.Animation;
      Path       : Godot.NodePath;
      Type_Value : Godot.Animation.TrackType) return Integer;

   procedure Track_Move_Up (Self : Godot.Animation.Animation; Track_Idx : Integer);

   procedure Track_Move_Down (Self : Godot.Animation.Animation; Track_Idx : Integer);

   procedure Track_Move_To
     (Self      : Godot.Animation.Animation;
      Track_Idx : Integer;
      To_Idx    : Integer);

   procedure Track_Swap
     (Self      : Godot.Animation.Animation;
      Track_Idx : Integer;
      With_Idx  : Integer);

   procedure Track_Set_Imported
     (Self      : Godot.Animation.Animation;
      Track_Idx : Integer;
      Imported  : Boolean);

   function Track_Is_Imported (Self : Godot.Animation.Animation; Track_Idx : Integer) return Boolean;

   procedure Track_Set_Enabled
     (Self      : Godot.Animation.Animation;
      Track_Idx : Integer;
      Enabled   : Boolean);

   function Track_Is_Enabled (Self : Godot.Animation.Animation; Track_Idx : Integer) return Boolean;

   function Position_Track_Insert_Key
     (Self      : Godot.Animation.Animation;
      Track_Idx : Integer;
      Time      : Long_Float;
      Position  : Godot.Vector3) return Integer;

   function Rotation_Track_Insert_Key
     (Self      : Godot.Animation.Animation;
      Track_Idx : Integer;
      Time      : Long_Float;
      Rotation  : Godot.Quaternion) return Integer;

   function Scale_Track_Insert_Key
     (Self      : Godot.Animation.Animation;
      Track_Idx : Integer;
      Time      : Long_Float;
      Scale     : Godot.Vector3) return Integer;

   function Blend_Shape_Track_Insert_Key
     (Self      : Godot.Animation.Animation;
      Track_Idx : Integer;
      Time      : Long_Float;
      Amount    : Float) return Integer;

   function Position_Track_Interpolate
     (Self      : Godot.Animation.Animation;
      Track_Idx : Integer;
      Time_Sec  : Long_Float;
      Backward  : Boolean := False) return Godot.Vector3;

   function Rotation_Track_Interpolate
     (Self      : Godot.Animation.Animation;
      Track_Idx : Integer;
      Time_Sec  : Long_Float;
      Backward  : Boolean := False) return Godot.Quaternion;

   function Scale_Track_Interpolate
     (Self      : Godot.Animation.Animation;
      Track_Idx : Integer;
      Time_Sec  : Long_Float;
      Backward  : Boolean := False) return Godot.Vector3;

   function Blend_Shape_Track_Interpolate
     (Self      : Godot.Animation.Animation;
      Track_Idx : Integer;
      Time_Sec  : Long_Float;
      Backward  : Boolean := False) return Float;

   function Track_Insert_Key
     (Self       : Godot.Animation.Animation;
      Track_Idx  : Integer;
      Time       : Long_Float;
      Key        : Godot.Variant;
      Transition : Float := 1.0) return Integer;

   procedure Track_Remove_Key
     (Self      : Godot.Animation.Animation;
      Track_Idx : Integer;
      Key_Idx   : Integer);

   procedure Track_Remove_Key_At_Time
     (Self      : Godot.Animation.Animation;
      Track_Idx : Integer;
      Time      : Long_Float);

   procedure Track_Set_Key_Value
     (Self      : Godot.Animation.Animation;
      Track_Idx : Integer;
      Key       : Integer;
      Value     : Godot.Variant);

   procedure Track_Set_Key_Transition
     (Self       : Godot.Animation.Animation;
      Track_Idx  : Integer;
      Key_Idx    : Integer;
      Transition : Float);

   procedure Track_Set_Key_Time
     (Self      : Godot.Animation.Animation;
      Track_Idx : Integer;
      Key_Idx   : Integer;
      Time      : Long_Float);

   function Track_Get_Key_Transition
     (Self      : Godot.Animation.Animation;
      Track_Idx : Integer;
      Key_Idx   : Integer) return Float;

   function Track_Get_Key_Count (Self : Godot.Animation.Animation; Track_Idx : Integer) return Integer;

   function Track_Get_Key_Value
     (Self      : Godot.Animation.Animation;
      Track_Idx : Integer;
      Key_Idx   : Integer) return Godot.Variant;

   function Track_Get_Key_Time
     (Self      : Godot.Animation.Animation;
      Track_Idx : Integer;
      Key_Idx   : Integer) return Long_Float;

   function Track_Find_Key
     (Self      : Godot.Animation.Animation;
      Track_Idx : Integer;
      Time      : Long_Float;
      Find_Mode : Godot.Animation.FindMode := Godot.Animation.FIND_MODE_NEAREST;
      Limit     : Boolean := False;
      Backward  : Boolean := False) return Integer;

   procedure Track_Set_Interpolation_Type
     (Self          : Godot.Animation.Animation;
      Track_Idx     : Integer;
      Interpolation : Godot.Animation.InterpolationType);

   function Track_Get_Interpolation_Type
     (Self      : Godot.Animation.Animation;
      Track_Idx : Integer) return Godot.Animation.InterpolationType;

   procedure Track_Set_Interpolation_Loop_Wrap
     (Self          : Godot.Animation.Animation;
      Track_Idx     : Integer;
      Interpolation : Boolean);

   function Track_Get_Interpolation_Loop_Wrap (Self : Godot.Animation.Animation; Track_Idx : Integer) return Boolean;

   function Track_Is_Compressed (Self : Godot.Animation.Animation; Track_Idx : Integer) return Boolean;

   procedure Value_Track_Set_Update_Mode
     (Self      : Godot.Animation.Animation;
      Track_Idx : Integer;
      Mode      : Godot.Animation.UpdateMode);

   function Value_Track_Get_Update_Mode
     (Self      : Godot.Animation.Animation;
      Track_Idx : Integer) return Godot.Animation.UpdateMode;

   function Value_Track_Interpolate
     (Self      : Godot.Animation.Animation;
      Track_Idx : Integer;
      Time_Sec  : Long_Float;
      Backward  : Boolean := False) return Godot.Variant;

   function Method_Track_Get_Name
     (Self      : Godot.Animation.Animation;
      Track_Idx : Integer;
      Key_Idx   : Integer) return Godot.StringName;

   function Method_Track_Get_Params
     (Self      : Godot.Animation.Animation;
      Track_Idx : Integer;
      Key_Idx   : Integer) return Godot.GArray;

   function Bezier_Track_Insert_Key
     (Self       : Godot.Animation.Animation;
      Track_Idx  : Integer;
      Time       : Long_Float;
      Value      : Float;
      In_Handle  : Godot.Vector2 := Godot.Vector2'(0.0, 0.0);
      Out_Handle : Godot.Vector2 := Godot.Vector2'(0.0, 0.0)) return Integer;

   procedure Bezier_Track_Set_Key_Value
     (Self      : Godot.Animation.Animation;
      Track_Idx : Integer;
      Key_Idx   : Integer;
      Value     : Float);

   procedure Bezier_Track_Set_Key_In_Handle
     (Self                      : Godot.Animation.Animation;
      Track_Idx                 : Integer;
      Key_Idx                   : Integer;
      In_Handle                 : Godot.Vector2;
      Balanced_Value_Time_Ratio : Float := 1.0);

   procedure Bezier_Track_Set_Key_Out_Handle
     (Self                      : Godot.Animation.Animation;
      Track_Idx                 : Integer;
      Key_Idx                   : Integer;
      Out_Handle                : Godot.Vector2;
      Balanced_Value_Time_Ratio : Float := 1.0);

   function Bezier_Track_Get_Key_Value
     (Self      : Godot.Animation.Animation;
      Track_Idx : Integer;
      Key_Idx   : Integer) return Float;

   function Bezier_Track_Get_Key_In_Handle
     (Self      : Godot.Animation.Animation;
      Track_Idx : Integer;
      Key_Idx   : Integer) return Godot.Vector2;

   function Bezier_Track_Get_Key_Out_Handle
     (Self      : Godot.Animation.Animation;
      Track_Idx : Integer;
      Key_Idx   : Integer) return Godot.Vector2;

   function Bezier_Track_Interpolate
     (Self      : Godot.Animation.Animation;
      Track_Idx : Integer;
      Time      : Long_Float) return Float;

   function Audio_Track_Insert_Key
     (Self         : Godot.Animation.Animation;
      Track_Idx    : Integer;
      Time         : Long_Float;
      Stream       : Godot.Resource.Resource'Class;
      Start_Offset : Float := 0.0;
      End_Offset   : Float := 0.0) return Integer;

   procedure Audio_Track_Set_Key_Stream
     (Self      : Godot.Animation.Animation;
      Track_Idx : Integer;
      Key_Idx   : Integer;
      Stream    : Godot.Resource.Resource'Class);

   procedure Audio_Track_Set_Key_Start_Offset
     (Self      : Godot.Animation.Animation;
      Track_Idx : Integer;
      Key_Idx   : Integer;
      Offset    : Float);

   procedure Audio_Track_Set_Key_End_Offset
     (Self      : Godot.Animation.Animation;
      Track_Idx : Integer;
      Key_Idx   : Integer;
      Offset    : Float);

   function Audio_Track_Get_Key_Stream
     (Self      : Godot.Animation.Animation;
      Track_Idx : Integer;
      Key_Idx   : Integer) return Godot.Resource.Resource'Class;

   function Audio_Track_Get_Key_Start_Offset
     (Self      : Godot.Animation.Animation;
      Track_Idx : Integer;
      Key_Idx   : Integer) return Float;

   function Audio_Track_Get_Key_End_Offset
     (Self      : Godot.Animation.Animation;
      Track_Idx : Integer;
      Key_Idx   : Integer) return Float;

   procedure Audio_Track_Set_Use_Blend
     (Self      : Godot.Animation.Animation;
      Track_Idx : Integer;
      Enable    : Boolean);

   function Audio_Track_Is_Use_Blend (Self : Godot.Animation.Animation; Track_Idx : Integer) return Boolean;

   function Animation_Track_Insert_Key
     (Self            : Godot.Animation.Animation;
      Track_Idx       : Integer;
      Time            : Long_Float;
      Animation_Value : Godot.StringName) return Integer;

   procedure Animation_Track_Set_Key_Animation
     (Self            : Godot.Animation.Animation;
      Track_Idx       : Integer;
      Key_Idx         : Integer;
      Animation_Value : Godot.StringName);

   function Animation_Track_Get_Key_Animation
     (Self      : Godot.Animation.Animation;
      Track_Idx : Integer;
      Key_Idx   : Integer) return Godot.StringName;

   procedure Add_Marker
     (Self : Godot.Animation.Animation;
      Name : Godot.StringName;
      Time : Long_Float);

   procedure Remove_Marker (Self : Godot.Animation.Animation; Name : Godot.StringName);

   function Has_Marker (Self : Godot.Animation.Animation; Name : Godot.StringName) return Boolean;

   function Get_Marker_At_Time (Self : Godot.Animation.Animation; Time : Long_Float) return Godot.StringName;

   function Get_Next_Marker (Self : Godot.Animation.Animation; Time : Long_Float) return Godot.StringName;

   function Get_Prev_Marker (Self : Godot.Animation.Animation; Time : Long_Float) return Godot.StringName;

   function Get_Marker_Time (Self : Godot.Animation.Animation; Name : Godot.StringName) return Long_Float;

   function Get_Marker_Names (Self : Godot.Animation.Animation) return Godot.PackedStringArray;

   function Get_Marker_Color (Self : Godot.Animation.Animation; Name : Godot.StringName) return Godot.Color;

   procedure Set_Marker_Color
     (Self        : Godot.Animation.Animation;
      Name        : Godot.StringName;
      Color_Value : Godot.Color);

   procedure Set_Length (Self : Godot.Animation.Animation; Time_Sec : Long_Float);

   function Get_Length (Self : Godot.Animation.Animation) return Long_Float;

   procedure Set_Loop_Mode (Self : Godot.Animation.Animation; Loop_Mode : Godot.Animation.LoopMode);

   function Get_Loop_Mode (Self : Godot.Animation.Animation) return Godot.Animation.LoopMode;

   procedure Set_Step (Self : Godot.Animation.Animation; Size_Sec : Float);

   function Get_Step (Self : Godot.Animation.Animation) return Float;

   procedure Clear (Self : Godot.Animation.Animation);

   procedure Copy_Track
     (Self         : Godot.Animation.Animation;
      Track_Idx    : Integer;
      To_Animation : Godot.Animation.Animation'Class);

   procedure Optimize
     (Self                 : Godot.Animation.Animation;
      Allowed_Velocity_Err : Float := 0.01;
      Allowed_Angular_Err  : Float := 0.01;
      Precision            : Integer := 3);

   procedure Compress
     (Self            : Godot.Animation.Animation;
      Page_Size       : Interfaces.Unsigned_32 := 8192;
      Fps             : Interfaces.Unsigned_32 := 120;
      Split_Tolerance : Float := 4.0);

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

      package Shared is new Godot.Classes (Extended, Name, "Animation", Runs_In_Editor, Notification);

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
      generic package Property renames Shared.Property;
      generic package Read_Only_Property renames Shared.Read_Only_Property;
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

   end Extension;

private

   --  Tell the runtime about this class, as the package elaborates.
   procedure Register;

end Godot.Animation;
