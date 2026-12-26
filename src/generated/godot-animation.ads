--  GENERATED from extension_api.json by tools/generate.py. DO NOT EDIT.
--  Regenerate with: make generate

with Godot.Callables;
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

      procedure Register;

      --  Add a signal to the class, as the signal keyword in GDScript. Call after Register.
      procedure Add_Signal
        (Signal    : Standard.String;
         Arguments : Godot.Signals.Argument_List := Godot.Signals.NO_ARGUMENTS);

      type Method is access procedure (Self : in out Extended; Arguments : Godot.Variant_Array);

      --  A Callable running Call on Self, for Connect and anything else taking a Callable. It is tied to
      --  Self: when Self's engine object is freed, Godot disconnects it from every signal.
      function To_Callable (Self : Extended; Call : not null Method) return Godot.Callable;

      --  Add Call as the method Method_Name of the class, for GDScript, Object.Call, signals connected in the
      --  editor and AnimationPlayer method tracks. Arguments name and type its arguments (TYPE_NIL: any
      --  Variant); Godot refuses a call with another number of arguments, or with one it cannot convert to
      --  the declared type. Defaults are the values of the last Defaults'Length arguments when a call leaves
      --  them out, as in GDScript's func jump (height := 2.0). Call after Register.
      procedure Add_Method
        (Method_Name : Standard.String;
         Call        : not null Method;
         Arguments   : Godot.Signals.Argument_List := Godot.Signals.NO_ARGUMENTS;
         Defaults    : Godot.Variant_Array := Godot.NO_VARIANTS);

      type Function_Method is access procedure
        (Self : in out Extended; Arguments : Godot.Variant_Array; Result : in out Godot.Variant);

      --  The same for a method giving a value of type Result (TYPE_NIL: any Variant), which Call sets.
      procedure Add_Method
        (Method_Name : Standard.String;
         Call        : not null Function_Method;
         Arguments   : Godot.Signals.Argument_List := Godot.Signals.NO_ARGUMENTS;
         Result      : Godot.Variant_Type := Godot.TYPE_NIL;
         Defaults    : Godot.Variant_Array := Godot.NO_VARIANTS);

      --  Static methods, as static func in GDScript: called on the class (AdaPlayer.make ()), with no object.
      procedure Add_Static_Method
        (Method_Name : Standard.String;
         Call        : not null Godot.Callables.Procedure_Access;
         Arguments   : Godot.Signals.Argument_List := Godot.Signals.NO_ARGUMENTS;
         Defaults    : Godot.Variant_Array := Godot.NO_VARIANTS);

      procedure Add_Static_Method
        (Method_Name : Standard.String;
         Call        : not null Godot.Callables.Function_Access;
         Arguments   : Godot.Signals.Argument_List := Godot.Signals.NO_ARGUMENTS;
         Result      : Godot.Variant_Type := Godot.TYPE_NIL;
         Defaults    : Godot.Variant_Array := Godot.NO_VARIANTS);

      type Getter is access function (Self : Extended) return Godot.Variant;
      type Setter is access procedure (Self : in out Extended; Value : Godot.Variant);

      --  Add the property Property of type Kind, read by Get and written by Set (null: read-only), as
      --  @export does in GDScript. It is registered with the methods get_<Property> and set_<Property>. The
      --  inspector shows it and scenes save it, as Usage says; Hint and Hint_String refine how the editor
      --  edits it (PROPERTY_HINT_RANGE with "0,100,1" for @export_range (0, 100, 1)). Call after Register.
      procedure Add_Property
        (Property    : Standard.String;
         Kind        : Godot.Variant_Type;
         Get         : not null Getter;
         Set         : Setter := null;
         Hint        : Godot.Global_Scope.PropertyHint := Godot.Global_Scope.PROPERTY_HINT_NONE;
         Hint_String : Standard.String := "";
         Usage       : Godot.Global_Scope.PropertyUsageFlags := Godot.Global_Scope.PROPERTY_USAGE_DEFAULT);

      --  The Ada object of Item, or null if Item is not an instance of this class. It lives as long as the
      --  engine object: use it only while a wrapper such as Item keeps that alive, and not once another
      --  thread may have freed the object.
      function Get (Item : Godot.Wrapper'Class) return access Extended;

      --  Typed methods, properties and signals: Ada values instead of Variants, named once, where you
      --  instantiate. Instantiate at library level, before Register runs (as the package elaborates):
      --  Register adds every one to the class, in the order they were instantiated. Nothing else need name
      --  the instance: with Unreferenced says so, and keeps GNAT from warning that it is not referenced.
      --
      --     function Jump (Self : in out Player; Height : Long_Float) return Boolean;
      --     package Jump_Method is new Player_Class.Function_1
      --       (Long_Float, Boolean, Jump, "jump", "height") with Unreferenced;
      --     function Speed (Self : Player) return Long_Float is (Self.Speed);
      --     procedure Set_Speed (Self : in out Player; Value : Long_Float);
      --     package Speed_Property is new Player_Class.Property
      --       (Long_Float, Speed, Set_Speed, "speed") with Unreferenced;
      --     package Landed is new Player_Class.Signal_1 (Long_Float, "landed", "speed");
      --     ...  Landed.Emit (Self, 3.5);
      --
      --  Each Ada type needs From_Variant, To_Variant and Kind_Of (its Variant_Type), which default to the ones
      --  visible where you instantiate: Godot has them for Boolean, Long_Long_Integer, Long_Float, String,
      --  Variant (any value) and every built-in; instantiate Godot.Object_Values for an engine class.
      --  More than 4 arguments, defaults and static methods take Add_Method and its kin.

      --  The property Property_Name, read by Get and written by Set, as @export does in GDScript; Hint and
      --  Hint_String refine how the editor edits it (PROPERTY_HINT_RANGE with "0,100,1").
      generic
         type Value (<>) is private;
         with function Get (Self : Extended) return Value;
         with procedure Set (Self : in out Extended; Item : Value);
         Property_Name : Standard.String;
         Hint          : Godot.Global_Scope.PropertyHint := Godot.Global_Scope.PROPERTY_HINT_NONE;
         Hint_String   : Standard.String := "";
         Usage         : Godot.Global_Scope.PropertyUsageFlags := Godot.Global_Scope.PROPERTY_USAGE_DEFAULT;
         with function To_Variant (Item : Value) return Godot.Variant is <>;
         with function From_Variant (Item : Godot.Variant) return Value is <>;
         with function Kind_Of (Item : access Value) return Godot.Variant_Type is <>;
      package Property is
      private
         procedure Add_To_Class;
      end Property;

      --  The property Property_Name, read by Get, shown read-only in the inspector, as @export does in GDScript; Hint
      --  and
      --  Hint_String refine how the editor edits it (PROPERTY_HINT_RANGE with "0,100,1").
      generic
         type Value (<>) is private;
         with function Get (Self : Extended) return Value;
         Property_Name : Standard.String;
         Hint          : Godot.Global_Scope.PropertyHint := Godot.Global_Scope.PROPERTY_HINT_NONE;
         Hint_String   : Standard.String := "";
         Usage         : Godot.Global_Scope.PropertyUsageFlags :=
           Godot.Global_Scope."or" (Godot.Global_Scope.PROPERTY_USAGE_EDITOR,
           Godot.Global_Scope.PROPERTY_USAGE_READ_ONLY);
         with function To_Variant (Item : Value) return Godot.Variant is <>;
         with function Kind_Of (Item : access Value) return Godot.Variant_Type is <>;
      package Read_Only_Property is
      private
         procedure Add_To_Class;
      end Read_Only_Property;

      generic
         type Result_Type (<>) is private;
         with function Call (Self : in out Extended) return Result_Type;
         Method_Name : Standard.String;
         with function To_Variant (Item : Result_Type) return Godot.Variant is <>;
         with function Kind_Of (Item : access Result_Type) return Godot.Variant_Type is <>;
      package Function_0 is
      private
         procedure Add_To_Class;
      end Function_0;

      generic
         type Argument_1 (<>) is private;
         type Result_Type (<>) is private;
         with function Call (Self : in out Extended; Item_1 : Argument_1) return Result_Type;
         Method_Name : Standard.String;
         Name_1 : Standard.String := "arg_1";
         with function From_Variant (Item : Godot.Variant) return Argument_1 is <>;
         with function Kind_Of (Item : access Argument_1) return Godot.Variant_Type is <>;
         with function To_Variant (Item : Result_Type) return Godot.Variant is <>;
         with function Kind_Of (Item : access Result_Type) return Godot.Variant_Type is <>;
      package Function_1 is
      private
         procedure Add_To_Class;
      end Function_1;

      generic
         type Argument_1 (<>) is private;
         type Argument_2 (<>) is private;
         type Result_Type (<>) is private;
         with function Call (Self : in out Extended; Item_1 : Argument_1; Item_2 : Argument_2) return Result_Type;
         Method_Name : Standard.String;
         Name_1 : Standard.String := "arg_1";
         Name_2 : Standard.String := "arg_2";
         with function From_Variant (Item : Godot.Variant) return Argument_1 is <>;
         with function Kind_Of (Item : access Argument_1) return Godot.Variant_Type is <>;
         with function From_Variant (Item : Godot.Variant) return Argument_2 is <>;
         with function Kind_Of (Item : access Argument_2) return Godot.Variant_Type is <>;
         with function To_Variant (Item : Result_Type) return Godot.Variant is <>;
         with function Kind_Of (Item : access Result_Type) return Godot.Variant_Type is <>;
      package Function_2 is
      private
         procedure Add_To_Class;
      end Function_2;

      generic
         type Argument_1 (<>) is private;
         type Argument_2 (<>) is private;
         type Argument_3 (<>) is private;
         type Result_Type (<>) is private;
         with function Call
           (Self : in out Extended; Item_1 : Argument_1; Item_2 : Argument_2; Item_3 : Argument_3) return Result_Type;
         Method_Name : Standard.String;
         Name_1 : Standard.String := "arg_1";
         Name_2 : Standard.String := "arg_2";
         Name_3 : Standard.String := "arg_3";
         with function From_Variant (Item : Godot.Variant) return Argument_1 is <>;
         with function Kind_Of (Item : access Argument_1) return Godot.Variant_Type is <>;
         with function From_Variant (Item : Godot.Variant) return Argument_2 is <>;
         with function Kind_Of (Item : access Argument_2) return Godot.Variant_Type is <>;
         with function From_Variant (Item : Godot.Variant) return Argument_3 is <>;
         with function Kind_Of (Item : access Argument_3) return Godot.Variant_Type is <>;
         with function To_Variant (Item : Result_Type) return Godot.Variant is <>;
         with function Kind_Of (Item : access Result_Type) return Godot.Variant_Type is <>;
      package Function_3 is
      private
         procedure Add_To_Class;
      end Function_3;

      generic
         type Argument_1 (<>) is private;
         type Argument_2 (<>) is private;
         type Argument_3 (<>) is private;
         type Argument_4 (<>) is private;
         type Result_Type (<>) is private;
         with function Call
           (Self :
             in out Extended; Item_1 :
             Argument_1; Item_2 : Argument_2; Item_3 : Argument_3; Item_4 : Argument_4) return Result_Type;
         Method_Name : Standard.String;
         Name_1 : Standard.String := "arg_1";
         Name_2 : Standard.String := "arg_2";
         Name_3 : Standard.String := "arg_3";
         Name_4 : Standard.String := "arg_4";
         with function From_Variant (Item : Godot.Variant) return Argument_1 is <>;
         with function Kind_Of (Item : access Argument_1) return Godot.Variant_Type is <>;
         with function From_Variant (Item : Godot.Variant) return Argument_2 is <>;
         with function Kind_Of (Item : access Argument_2) return Godot.Variant_Type is <>;
         with function From_Variant (Item : Godot.Variant) return Argument_3 is <>;
         with function Kind_Of (Item : access Argument_3) return Godot.Variant_Type is <>;
         with function From_Variant (Item : Godot.Variant) return Argument_4 is <>;
         with function Kind_Of (Item : access Argument_4) return Godot.Variant_Type is <>;
         with function To_Variant (Item : Result_Type) return Godot.Variant is <>;
         with function Kind_Of (Item : access Result_Type) return Godot.Variant_Type is <>;
      package Function_4 is
      private
         procedure Add_To_Class;
      end Function_4;

      generic
         with procedure Call (Self : in out Extended);
         Method_Name : Standard.String;
      package Procedure_0 is
      private
         procedure Add_To_Class;
      end Procedure_0;

      generic
         type Argument_1 (<>) is private;
         with procedure Call (Self : in out Extended; Item_1 : Argument_1);
         Method_Name : Standard.String;
         Name_1 : Standard.String := "arg_1";
         with function From_Variant (Item : Godot.Variant) return Argument_1 is <>;
         with function Kind_Of (Item : access Argument_1) return Godot.Variant_Type is <>;
      package Procedure_1 is
      private
         procedure Add_To_Class;
      end Procedure_1;

      generic
         type Argument_1 (<>) is private;
         type Argument_2 (<>) is private;
         with procedure Call (Self : in out Extended; Item_1 : Argument_1; Item_2 : Argument_2);
         Method_Name : Standard.String;
         Name_1 : Standard.String := "arg_1";
         Name_2 : Standard.String := "arg_2";
         with function From_Variant (Item : Godot.Variant) return Argument_1 is <>;
         with function Kind_Of (Item : access Argument_1) return Godot.Variant_Type is <>;
         with function From_Variant (Item : Godot.Variant) return Argument_2 is <>;
         with function Kind_Of (Item : access Argument_2) return Godot.Variant_Type is <>;
      package Procedure_2 is
      private
         procedure Add_To_Class;
      end Procedure_2;

      generic
         type Argument_1 (<>) is private;
         type Argument_2 (<>) is private;
         type Argument_3 (<>) is private;
         with procedure Call (Self : in out Extended; Item_1 : Argument_1; Item_2 : Argument_2; Item_3 : Argument_3);
         Method_Name : Standard.String;
         Name_1 : Standard.String := "arg_1";
         Name_2 : Standard.String := "arg_2";
         Name_3 : Standard.String := "arg_3";
         with function From_Variant (Item : Godot.Variant) return Argument_1 is <>;
         with function Kind_Of (Item : access Argument_1) return Godot.Variant_Type is <>;
         with function From_Variant (Item : Godot.Variant) return Argument_2 is <>;
         with function Kind_Of (Item : access Argument_2) return Godot.Variant_Type is <>;
         with function From_Variant (Item : Godot.Variant) return Argument_3 is <>;
         with function Kind_Of (Item : access Argument_3) return Godot.Variant_Type is <>;
      package Procedure_3 is
      private
         procedure Add_To_Class;
      end Procedure_3;

      generic
         type Argument_1 (<>) is private;
         type Argument_2 (<>) is private;
         type Argument_3 (<>) is private;
         type Argument_4 (<>) is private;
         with procedure Call
           (Self : in out Extended; Item_1 : Argument_1; Item_2 : Argument_2; Item_3 : Argument_3; Item_4 : Argument_4);
         Method_Name : Standard.String;
         Name_1 : Standard.String := "arg_1";
         Name_2 : Standard.String := "arg_2";
         Name_3 : Standard.String := "arg_3";
         Name_4 : Standard.String := "arg_4";
         with function From_Variant (Item : Godot.Variant) return Argument_1 is <>;
         with function Kind_Of (Item : access Argument_1) return Godot.Variant_Type is <>;
         with function From_Variant (Item : Godot.Variant) return Argument_2 is <>;
         with function Kind_Of (Item : access Argument_2) return Godot.Variant_Type is <>;
         with function From_Variant (Item : Godot.Variant) return Argument_3 is <>;
         with function Kind_Of (Item : access Argument_3) return Godot.Variant_Type is <>;
         with function From_Variant (Item : Godot.Variant) return Argument_4 is <>;
         with function Kind_Of (Item : access Argument_4) return Godot.Variant_Type is <>;
      package Procedure_4 is
      private
         procedure Add_To_Class;
      end Procedure_4;

      --  A signal of the class, as the signal keyword in GDScript. Emit raises Godot_Error if Godot
      --  refuses it (connecting and emitting is Godot.Object's Connect and so on).

      generic
         Signal_Name : Standard.String;
      package Signal_0 is
         procedure Emit (Self : Extended);
      private
         procedure Add_To_Class;
      end Signal_0;

      generic
         type Argument_1 (<>) is private;
         Signal_Name : Standard.String;
         Name_1 : Standard.String := "arg_1";
         with function To_Variant (Item : Argument_1) return Godot.Variant is <>;
         with function Kind_Of (Item : access Argument_1) return Godot.Variant_Type is <>;
      package Signal_1 is
         procedure Emit (Self : Extended; Item_1 : Argument_1);
      private
         procedure Add_To_Class;
      end Signal_1;

      generic
         type Argument_1 (<>) is private;
         type Argument_2 (<>) is private;
         Signal_Name : Standard.String;
         Name_1 : Standard.String := "arg_1";
         Name_2 : Standard.String := "arg_2";
         with function To_Variant (Item : Argument_1) return Godot.Variant is <>;
         with function Kind_Of (Item : access Argument_1) return Godot.Variant_Type is <>;
         with function To_Variant (Item : Argument_2) return Godot.Variant is <>;
         with function Kind_Of (Item : access Argument_2) return Godot.Variant_Type is <>;
      package Signal_2 is
         procedure Emit (Self : Extended; Item_1 : Argument_1; Item_2 : Argument_2);
      private
         procedure Add_To_Class;
      end Signal_2;

      generic
         type Argument_1 (<>) is private;
         type Argument_2 (<>) is private;
         type Argument_3 (<>) is private;
         Signal_Name : Standard.String;
         Name_1 : Standard.String := "arg_1";
         Name_2 : Standard.String := "arg_2";
         Name_3 : Standard.String := "arg_3";
         with function To_Variant (Item : Argument_1) return Godot.Variant is <>;
         with function Kind_Of (Item : access Argument_1) return Godot.Variant_Type is <>;
         with function To_Variant (Item : Argument_2) return Godot.Variant is <>;
         with function Kind_Of (Item : access Argument_2) return Godot.Variant_Type is <>;
         with function To_Variant (Item : Argument_3) return Godot.Variant is <>;
         with function Kind_Of (Item : access Argument_3) return Godot.Variant_Type is <>;
      package Signal_3 is
         procedure Emit (Self : Extended; Item_1 : Argument_1; Item_2 : Argument_2; Item_3 : Argument_3);
      private
         procedure Add_To_Class;
      end Signal_3;

      generic
         type Argument_1 (<>) is private;
         type Argument_2 (<>) is private;
         type Argument_3 (<>) is private;
         type Argument_4 (<>) is private;
         Signal_Name : Standard.String;
         Name_1 : Standard.String := "arg_1";
         Name_2 : Standard.String := "arg_2";
         Name_3 : Standard.String := "arg_3";
         Name_4 : Standard.String := "arg_4";
         with function To_Variant (Item : Argument_1) return Godot.Variant is <>;
         with function Kind_Of (Item : access Argument_1) return Godot.Variant_Type is <>;
         with function To_Variant (Item : Argument_2) return Godot.Variant is <>;
         with function Kind_Of (Item : access Argument_2) return Godot.Variant_Type is <>;
         with function To_Variant (Item : Argument_3) return Godot.Variant is <>;
         with function Kind_Of (Item : access Argument_3) return Godot.Variant_Type is <>;
         with function To_Variant (Item : Argument_4) return Godot.Variant is <>;
         with function Kind_Of (Item : access Argument_4) return Godot.Variant_Type is <>;
      package Signal_4 is
         procedure Emit
           (Self : Extended; Item_1 : Argument_1; Item_2 : Argument_2; Item_3 : Argument_3; Item_4 : Argument_4);
      private
         procedure Add_To_Class;
      end Signal_4;
   end Extension;

private

   --  Tell the runtime about this class, as the package elaborates.
   procedure Register;

end Godot.Animation;
