--  GENERATED from extension_api.json by tools/generate.py. DO NOT EDIT.
--  Regenerate with: make generate

with Godot.Callables;
with Godot.Global_Scope;
with Godot.PhysicsBody2D;
with Godot.Signals;
with Interfaces;
limited with Godot.InputEvent;
limited with Godot.KinematicCollision2D;
limited with Godot.Viewport;

package Godot.CharacterBody2D is

   type CharacterBody2D is new Godot.PhysicsBody2D.PhysicsBody2D with null record;

   type MotionMode is
     (MOTION_MODE_GROUNDED,
      MOTION_MODE_FLOATING);
   for MotionMode use
     (MOTION_MODE_GROUNDED => 0,
      MOTION_MODE_FLOATING => 1);
   for MotionMode'Size use 64;

   type PlatformOnLeave is
     (PLATFORM_ON_LEAVE_ADD_VELOCITY,
      PLATFORM_ON_LEAVE_ADD_UPWARD_VELOCITY,
      PLATFORM_ON_LEAVE_DO_NOTHING);
   for PlatformOnLeave use
     (PLATFORM_ON_LEAVE_ADD_VELOCITY => 0,
      PLATFORM_ON_LEAVE_ADD_UPWARD_VELOCITY => 1,
      PLATFORM_ON_LEAVE_DO_NOTHING => 2);
   for PlatformOnLeave'Size use 64;

   --  A new CharacterBody2D, like CharacterBody2D.new () in GDScript.
   function Create return CharacterBody2D'Class;

   function Move_And_Slide (Self : Godot.CharacterBody2D.CharacterBody2D) return Boolean;

   procedure Apply_Floor_Snap (Self : Godot.CharacterBody2D.CharacterBody2D);

   procedure Set_Velocity (Self : Godot.CharacterBody2D.CharacterBody2D; Velocity : Godot.Vector2);

   function Get_Velocity (Self : Godot.CharacterBody2D.CharacterBody2D) return Godot.Vector2;

   procedure Set_Safe_Margin (Self : Godot.CharacterBody2D.CharacterBody2D; Margin : Float);

   function Get_Safe_Margin (Self : Godot.CharacterBody2D.CharacterBody2D) return Float;

   function Is_Floor_Stop_On_Slope_Enabled (Self : Godot.CharacterBody2D.CharacterBody2D) return Boolean;

   procedure Set_Floor_Stop_On_Slope_Enabled (Self : Godot.CharacterBody2D.CharacterBody2D; Enabled : Boolean);

   procedure Set_Floor_Constant_Speed_Enabled (Self : Godot.CharacterBody2D.CharacterBody2D; Enabled : Boolean);

   function Is_Floor_Constant_Speed_Enabled (Self : Godot.CharacterBody2D.CharacterBody2D) return Boolean;

   procedure Set_Floor_Block_On_Wall_Enabled (Self : Godot.CharacterBody2D.CharacterBody2D; Enabled : Boolean);

   function Is_Floor_Block_On_Wall_Enabled (Self : Godot.CharacterBody2D.CharacterBody2D) return Boolean;

   procedure Set_Slide_On_Ceiling_Enabled (Self : Godot.CharacterBody2D.CharacterBody2D; Enabled : Boolean);

   function Is_Slide_On_Ceiling_Enabled (Self : Godot.CharacterBody2D.CharacterBody2D) return Boolean;

   procedure Set_Platform_Floor_Layers
     (Self          : Godot.CharacterBody2D.CharacterBody2D;
      Exclude_Layer : Interfaces.Unsigned_32);

   function Get_Platform_Floor_Layers (Self : Godot.CharacterBody2D.CharacterBody2D) return Interfaces.Unsigned_32;

   procedure Set_Platform_Wall_Layers
     (Self          : Godot.CharacterBody2D.CharacterBody2D;
      Exclude_Layer : Interfaces.Unsigned_32);

   function Get_Platform_Wall_Layers (Self : Godot.CharacterBody2D.CharacterBody2D) return Interfaces.Unsigned_32;

   function Get_Max_Slides (Self : Godot.CharacterBody2D.CharacterBody2D) return Integer;

   procedure Set_Max_Slides (Self : Godot.CharacterBody2D.CharacterBody2D; Max_Slides : Integer);

   function Get_Floor_Max_Angle (Self : Godot.CharacterBody2D.CharacterBody2D) return Float;

   procedure Set_Floor_Max_Angle (Self : Godot.CharacterBody2D.CharacterBody2D; Radians : Float);

   function Get_Floor_Snap_Length (Self : Godot.CharacterBody2D.CharacterBody2D) return Float;

   procedure Set_Floor_Snap_Length (Self : Godot.CharacterBody2D.CharacterBody2D; Floor_Snap_Length : Float);

   function Get_Wall_Min_Slide_Angle (Self : Godot.CharacterBody2D.CharacterBody2D) return Float;

   procedure Set_Wall_Min_Slide_Angle (Self : Godot.CharacterBody2D.CharacterBody2D; Radians : Float);

   function Get_Up_Direction (Self : Godot.CharacterBody2D.CharacterBody2D) return Godot.Vector2;

   procedure Set_Up_Direction (Self : Godot.CharacterBody2D.CharacterBody2D; Up_Direction : Godot.Vector2);

   procedure Set_Motion_Mode (Self : Godot.CharacterBody2D.CharacterBody2D; Mode : Godot.CharacterBody2D.MotionMode);

   function Get_Motion_Mode (Self : Godot.CharacterBody2D.CharacterBody2D) return Godot.CharacterBody2D.MotionMode;

   procedure Set_Platform_On_Leave
     (Self                    : Godot.CharacterBody2D.CharacterBody2D;
      On_Leave_Apply_Velocity : Godot.CharacterBody2D.PlatformOnLeave);

   function Get_Platform_On_Leave
     (Self : Godot.CharacterBody2D.CharacterBody2D) return Godot.CharacterBody2D.PlatformOnLeave;

   function Is_On_Floor (Self : Godot.CharacterBody2D.CharacterBody2D) return Boolean;

   function Is_On_Floor_Only (Self : Godot.CharacterBody2D.CharacterBody2D) return Boolean;

   function Is_On_Ceiling (Self : Godot.CharacterBody2D.CharacterBody2D) return Boolean;

   function Is_On_Ceiling_Only (Self : Godot.CharacterBody2D.CharacterBody2D) return Boolean;

   function Is_On_Wall (Self : Godot.CharacterBody2D.CharacterBody2D) return Boolean;

   function Is_On_Wall_Only (Self : Godot.CharacterBody2D.CharacterBody2D) return Boolean;

   function Get_Floor_Normal (Self : Godot.CharacterBody2D.CharacterBody2D) return Godot.Vector2;

   function Get_Wall_Normal (Self : Godot.CharacterBody2D.CharacterBody2D) return Godot.Vector2;

   function Get_Last_Motion (Self : Godot.CharacterBody2D.CharacterBody2D) return Godot.Vector2;

   function Get_Position_Delta (Self : Godot.CharacterBody2D.CharacterBody2D) return Godot.Vector2;

   function Get_Real_Velocity (Self : Godot.CharacterBody2D.CharacterBody2D) return Godot.Vector2;

   function Get_Floor_Angle
     (Self         : Godot.CharacterBody2D.CharacterBody2D;
      Up_Direction : Godot.Vector2 := Godot.Vector2'(0.0, -1.0)) return Float;

   function Get_Platform_Velocity (Self : Godot.CharacterBody2D.CharacterBody2D) return Godot.Vector2;

   function Get_Slide_Collision_Count (Self : Godot.CharacterBody2D.CharacterBody2D) return Integer;

   function Get_Slide_Collision
     (Self      : Godot.CharacterBody2D.CharacterBody2D;
      Slide_Idx : Integer) return Godot.KinematicCollision2D.KinematicCollision2D'Class;

   function Get_Last_Slide_Collision
     (Self : Godot.CharacterBody2D.CharacterBody2D) return Godot.KinematicCollision2D.KinematicCollision2D'Class;

   --  Make Extended, an Ada type derived from CharacterBody2D, a new Godot class named Name. Give the procedures
   --  that override Godot's virtual methods (Ready => My_Ready'Access...); leave out the others. Instantiate at
   --  library level, and call Register when your library initializes at the Scene level (on the main thread).
   --  Runs_In_Editor: run the class's code in the editor too, as GDScript's @tool does.
   generic
      type Extended is new Godot.CharacterBody2D.CharacterBody2D with private;
      Name : Standard.String;
      Runs_In_Editor : Boolean := False;
      --  Every notification the object receives, as _notification in GDScript: What is one of the
      --  NOTIFICATION_ constants of this class and its ancestors, such as NOTIFICATION_READY.
      Notification : access procedure (Self : in out Extended; What : Integer) := null;
      Input_Event :
        access procedure
          (Self           : in out Extended;
           Viewport_Value : Godot.Viewport.Viewport'Class;
           Event          : Godot.InputEvent.InputEvent'Class;
           Shape_Idx      : Integer) := null;
      Mouse_Enter :
        access procedure
          (Self : in out Extended) := null;
      Mouse_Exit :
        access procedure
          (Self : in out Extended) := null;
      Mouse_Shape_Enter :
        access procedure
          (Self      : in out Extended;
           Shape_Idx : Integer) := null;
      Mouse_Shape_Exit :
        access procedure
          (Self      : in out Extended;
           Shape_Idx : Integer) := null;
      Draw :
        access procedure
          (Self : in out Extended) := null;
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

end Godot.CharacterBody2D;
