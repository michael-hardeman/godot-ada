--  GENERATED from extension_api.json by tools/generate.py. DO NOT EDIT.
--  Regenerate with: make generate

with Godot.AnimationMixer;
with Godot.Callables;
with Godot.Global_Scope;
with Godot.Signals;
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
      Name         : Godot.StringName := "";
      Custom_Blend : Long_Float := -1.0;
      Custom_Speed : Float := 1.0;
      From_End     : Boolean := False);

   procedure Play_Section_With_Markers
     (Self         : Godot.AnimationPlayer.AnimationPlayer;
      Name         : Godot.StringName := "";
      Start_Marker : Godot.StringName := "";
      End_Marker   : Godot.StringName := "";
      Custom_Blend : Long_Float := -1.0;
      Custom_Speed : Float := 1.0;
      From_End     : Boolean := False);

   procedure Play_Section
     (Self         : Godot.AnimationPlayer.AnimationPlayer;
      Name         : Godot.StringName := "";
      Start_Time   : Long_Float := -1.0;
      End_Time     : Long_Float := -1.0;
      Custom_Blend : Long_Float := -1.0;
      Custom_Speed : Float := 1.0;
      From_End     : Boolean := False);

   procedure Play_Backwards
     (Self         : Godot.AnimationPlayer.AnimationPlayer;
      Name         : Godot.StringName := "";
      Custom_Blend : Long_Float := -1.0);

   procedure Play_Section_With_Markers_Backwards
     (Self         : Godot.AnimationPlayer.AnimationPlayer;
      Name         : Godot.StringName := "";
      Start_Marker : Godot.StringName := "";
      End_Marker   : Godot.StringName := "";
      Custom_Blend : Long_Float := -1.0);

   procedure Play_Section_Backwards
     (Self         : Godot.AnimationPlayer.AnimationPlayer;
      Name         : Godot.StringName := "";
      Start_Time   : Long_Float := -1.0;
      End_Time     : Long_Float := -1.0;
      Custom_Blend : Long_Float := -1.0);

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

   procedure Pause (Self : Godot.AnimationPlayer.AnimationPlayer);

   procedure Stop (Self : Godot.AnimationPlayer.AnimationPlayer; Keep_State : Boolean := False);

   function Is_Playing (Self : Godot.AnimationPlayer.AnimationPlayer) return Boolean;

   function Is_Animation_Active (Self : Godot.AnimationPlayer.AnimationPlayer) return Boolean;

   procedure Set_Current_Animation (Self : Godot.AnimationPlayer.AnimationPlayer; Animation : Godot.StringName);

   function Get_Current_Animation (Self : Godot.AnimationPlayer.AnimationPlayer) return Godot.StringName;

   procedure Set_Assigned_Animation (Self : Godot.AnimationPlayer.AnimationPlayer; Animation : Godot.StringName);

   function Get_Assigned_Animation (Self : Godot.AnimationPlayer.AnimationPlayer) return Godot.StringName;

   procedure Queue (Self : Godot.AnimationPlayer.AnimationPlayer; Name : Godot.StringName);

   --  Godot types: the result is Array[StringName].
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
      Start_Marker : Godot.StringName := "";
      End_Marker   : Godot.StringName := "");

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
   --  library level, and call Register when your library initializes at the Scene level (on the main thread).
   --  Runs_In_Editor: run the class's code in the editor too, as GDScript's @tool does.
   generic
      type Extended is new Godot.AnimationPlayer.AnimationPlayer with private;
      Name : Standard.String;
      Runs_In_Editor : Boolean := False;
      --  Every notification the object receives, as _notification in GDScript: What is one of the
      --  NOTIFICATION_ constants of this class and its ancestors, such as NOTIFICATION_READY.
      Notification : access procedure (Self : in out Extended; What : Integer) := null;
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

      --  Typed forms of Add_Property and Add_Method, for Ada values instead of Variants. A Value, Argument_N
      --  or Result_Type needs To_Variant and From_Variant, which default to the ones visible where you
      --  instantiate (Godot has them for Boolean, Long_Long_Integer, Long_Float, String, Wrapper'Class and
      --  the built-ins); Kind, Kind_N and Result_Kind are their Variant_Type. Instantiate at library level:
      --
      --     function Speed (Self : Player) return Long_Float is (Self.Speed);
      --     procedure Set_Speed (Self : in out Player; Value : Long_Float);
      --     package Speed_Property is new Player_Class.Typed_Property
      --       (Long_Float, TYPE_FLOAT, Speed, Set_Speed);
      --     function Jump (Self : in out Player; Height : Long_Float) return Boolean;
      --     package Jump_Method is new Player_Class.Function_1
      --       (Long_Float, TYPE_FLOAT, Boolean, TYPE_BOOL, Jump);
      --     ...  after Register: Speed_Property.Add ("speed"); Jump_Method.Add ("jump", "height");
      --
      --  More arguments, defaults and static methods take the Variant forms.
      generic
         type Value (<>) is private;
         Kind : Godot.Variant_Type;
         with function Get (Self : Extended) return Value;
         with procedure Set (Self : in out Extended; Item : Value);
         with function To_Variant (Item : Value) return Godot.Variant is <>;
         with function From_Variant (Item : Godot.Variant) return Value is <>;
      package Typed_Property is
         procedure Add
           (Property    : Standard.String;
            Hint        : Godot.Global_Scope.PropertyHint := Godot.Global_Scope.PROPERTY_HINT_NONE;
            Hint_String : Standard.String := "";
            Usage       : Godot.Global_Scope.PropertyUsageFlags := Godot.Global_Scope.PROPERTY_USAGE_DEFAULT);
      end Typed_Property;

      generic
         type Result_Type (<>) is private;
         Result_Kind : Godot.Variant_Type;
         with function Call (Self : in out Extended) return Result_Type;
         with function To_Variant (Item : Result_Type) return Godot.Variant is <>;
      package Function_0 is
         procedure Add (Method_Name : Standard.String);
      end Function_0;

      generic
         type Argument_1 (<>) is private;
         Kind_1 : Godot.Variant_Type;
         type Result_Type (<>) is private;
         Result_Kind : Godot.Variant_Type;
         with function Call (Self : in out Extended; Item_1 : Argument_1) return Result_Type;
         with function From_Variant (Item : Godot.Variant) return Argument_1 is <>;
         with function To_Variant (Item : Result_Type) return Godot.Variant is <>;
      package Function_1 is
         procedure Add (Method_Name : Standard.String; Name_1 : Standard.String := "arg_1");
      end Function_1;

      generic
         type Argument_1 (<>) is private;
         Kind_1 : Godot.Variant_Type;
         type Argument_2 (<>) is private;
         Kind_2 : Godot.Variant_Type;
         type Result_Type (<>) is private;
         Result_Kind : Godot.Variant_Type;
         with function Call (Self : in out Extended; Item_1 : Argument_1; Item_2 : Argument_2) return Result_Type;
         with function From_Variant (Item : Godot.Variant) return Argument_1 is <>;
         with function From_Variant (Item : Godot.Variant) return Argument_2 is <>;
         with function To_Variant (Item : Result_Type) return Godot.Variant is <>;
      package Function_2 is
         procedure Add (Method_Name : Standard.String; Name_1 : Standard.String := "arg_1"; Name_2 : Standard.String :=
           "arg_2");
      end Function_2;

      generic
         with procedure Call (Self : in out Extended);
      package Procedure_0 is
         procedure Add (Method_Name : Standard.String);
      end Procedure_0;

      generic
         type Argument_1 (<>) is private;
         Kind_1 : Godot.Variant_Type;
         with procedure Call (Self : in out Extended; Item_1 : Argument_1);
         with function From_Variant (Item : Godot.Variant) return Argument_1 is <>;
      package Procedure_1 is
         procedure Add (Method_Name : Standard.String; Name_1 : Standard.String := "arg_1");
      end Procedure_1;

      generic
         type Argument_1 (<>) is private;
         Kind_1 : Godot.Variant_Type;
         type Argument_2 (<>) is private;
         Kind_2 : Godot.Variant_Type;
         with procedure Call (Self : in out Extended; Item_1 : Argument_1; Item_2 : Argument_2);
         with function From_Variant (Item : Godot.Variant) return Argument_1 is <>;
         with function From_Variant (Item : Godot.Variant) return Argument_2 is <>;
      package Procedure_2 is
         procedure Add (Method_Name : Standard.String; Name_1 : Standard.String := "arg_1"; Name_2 : Standard.String :=
           "arg_2");
      end Procedure_2;

   end Extension;

private

   --  Tell the runtime about this class, as the package elaborates.
   procedure Register;

end Godot.AnimationPlayer;
