--  GENERATED from extension_api.json by tools/generate.py. DO NOT EDIT.
--  Regenerate with: make generate

with Godot.Callables;
with Godot.Global_Scope;
with Godot.Node3D;
with Godot.Signals;
with Interfaces;
limited with Godot.CameraAttributes;
limited with Godot.Compositor;
limited with Godot.Environment;
limited with Godot.InputEvent;

package Godot.Camera3D is

   type Camera3D is new Godot.Node3D.Node3D with null record;

   type ProjectionType is
     (PROJECTION_PERSPECTIVE,
      PROJECTION_ORTHOGONAL,
      PROJECTION_FRUSTUM);
   for ProjectionType use
     (PROJECTION_PERSPECTIVE => 0,
      PROJECTION_ORTHOGONAL => 1,
      PROJECTION_FRUSTUM => 2);
   for ProjectionType'Size use 64;

   type KeepAspect is
     (KEEP_WIDTH,
      KEEP_HEIGHT);
   for KeepAspect use
     (KEEP_WIDTH => 0,
      KEEP_HEIGHT => 1);
   for KeepAspect'Size use 64;

   type DopplerTracking is
     (DOPPLER_TRACKING_DISABLED,
      DOPPLER_TRACKING_IDLE_STEP,
      DOPPLER_TRACKING_PHYSICS_STEP);
   for DopplerTracking use
     (DOPPLER_TRACKING_DISABLED => 0,
      DOPPLER_TRACKING_IDLE_STEP => 1,
      DOPPLER_TRACKING_PHYSICS_STEP => 2);
   for DopplerTracking'Size use 64;

   --  A new Camera3D, like Camera3D.new () in GDScript.
   function Create return Camera3D'Class;

   function Project_Ray_Normal (Self : Godot.Camera3D.Camera3D; Screen_Point : Godot.Vector2) return Godot.Vector3;

   function Project_Local_Ray_Normal
     (Self         : Godot.Camera3D.Camera3D;
      Screen_Point : Godot.Vector2) return Godot.Vector3;

   function Project_Ray_Origin (Self : Godot.Camera3D.Camera3D; Screen_Point : Godot.Vector2) return Godot.Vector3;

   function Unproject_Position (Self : Godot.Camera3D.Camera3D; World_Point : Godot.Vector3) return Godot.Vector2;

   function Is_Position_Behind (Self : Godot.Camera3D.Camera3D; World_Point : Godot.Vector3) return Boolean;

   function Project_Position
     (Self         : Godot.Camera3D.Camera3D;
      Screen_Point : Godot.Vector2;
      Z_Depth      : Float) return Godot.Vector3;

   procedure Set_Perspective
     (Self   : Godot.Camera3D.Camera3D;
      Fov    : Float;
      Z_Near : Float;
      Z_Far  : Float);

   procedure Set_Orthogonal
     (Self   : Godot.Camera3D.Camera3D;
      Size   : Float;
      Z_Near : Float;
      Z_Far  : Float);

   procedure Set_Frustum
     (Self   : Godot.Camera3D.Camera3D;
      Size   : Float;
      Offset : Godot.Vector2;
      Z_Near : Float;
      Z_Far  : Float);

   procedure Make_Current (Self : Godot.Camera3D.Camera3D);

   procedure Clear_Current (Self : Godot.Camera3D.Camera3D; Enable_Next : Boolean := True);

   procedure Set_Current (Self : Godot.Camera3D.Camera3D; Enabled : Boolean);

   function Is_Current (Self : Godot.Camera3D.Camera3D) return Boolean;

   function Get_Camera_Transform (Self : Godot.Camera3D.Camera3D) return Godot.Transform3D;

   function Get_Camera_Projection (Self : Godot.Camera3D.Camera3D) return Godot.Projection;

   function Get_Fov (Self : Godot.Camera3D.Camera3D) return Float;

   function Get_Frustum_Offset (Self : Godot.Camera3D.Camera3D) return Godot.Vector2;

   function Get_Size (Self : Godot.Camera3D.Camera3D) return Float;

   function Get_Far (Self : Godot.Camera3D.Camera3D) return Float;

   function Get_Near (Self : Godot.Camera3D.Camera3D) return Float;

   procedure Set_Fov (Self : Godot.Camera3D.Camera3D; Fov : Float);

   procedure Set_Frustum_Offset (Self : Godot.Camera3D.Camera3D; Offset : Godot.Vector2);

   procedure Set_Size (Self : Godot.Camera3D.Camera3D; Size : Float);

   procedure Set_Far (Self : Godot.Camera3D.Camera3D; Far : Float);

   procedure Set_Near (Self : Godot.Camera3D.Camera3D; Near : Float);

   function Get_Projection (Self : Godot.Camera3D.Camera3D) return Godot.Camera3D.ProjectionType;

   procedure Set_Projection (Self : Godot.Camera3D.Camera3D; Mode : Godot.Camera3D.ProjectionType);

   procedure Set_H_Offset (Self : Godot.Camera3D.Camera3D; Offset : Float);

   function Get_H_Offset (Self : Godot.Camera3D.Camera3D) return Float;

   procedure Set_V_Offset (Self : Godot.Camera3D.Camera3D; Offset : Float);

   function Get_V_Offset (Self : Godot.Camera3D.Camera3D) return Float;

   procedure Set_Cull_Mask (Self : Godot.Camera3D.Camera3D; Mask : Interfaces.Unsigned_32);

   function Get_Cull_Mask (Self : Godot.Camera3D.Camera3D) return Interfaces.Unsigned_32;

   procedure Set_Environment (Self : Godot.Camera3D.Camera3D; Env : Godot.Environment.Environment'Class);

   function Get_Environment (Self : Godot.Camera3D.Camera3D) return Godot.Environment.Environment'Class;

   procedure Set_Attributes (Self : Godot.Camera3D.Camera3D; Env : Godot.CameraAttributes.CameraAttributes'Class);

   function Get_Attributes (Self : Godot.Camera3D.Camera3D) return Godot.CameraAttributes.CameraAttributes'Class;

   procedure Set_Compositor (Self : Godot.Camera3D.Camera3D; Compositor_Value : Godot.Compositor.Compositor'Class);

   function Get_Compositor (Self : Godot.Camera3D.Camera3D) return Godot.Compositor.Compositor'Class;

   procedure Set_Keep_Aspect_Mode (Self : Godot.Camera3D.Camera3D; Mode : Godot.Camera3D.KeepAspect);

   function Get_Keep_Aspect_Mode (Self : Godot.Camera3D.Camera3D) return Godot.Camera3D.KeepAspect;

   procedure Set_Doppler_Tracking (Self : Godot.Camera3D.Camera3D; Mode : Godot.Camera3D.DopplerTracking);

   function Get_Doppler_Tracking (Self : Godot.Camera3D.Camera3D) return Godot.Camera3D.DopplerTracking;

   --  Godot types: the result is Array[Plane].
   function Get_Frustum (Self : Godot.Camera3D.Camera3D) return Godot.GArray;

   function Is_Position_In_Frustum (Self : Godot.Camera3D.Camera3D; World_Point : Godot.Vector3) return Boolean;

   function Get_Camera_Rid (Self : Godot.Camera3D.Camera3D) return Godot.RID;

   function Get_Pyramid_Shape_Rid (Self : Godot.Camera3D.Camera3D) return Godot.RID;

   procedure Set_Cull_Mask_Value
     (Self         : Godot.Camera3D.Camera3D;
      Layer_Number : Integer;
      Value        : Boolean);

   function Get_Cull_Mask_Value (Self : Godot.Camera3D.Camera3D; Layer_Number : Integer) return Boolean;

   --  Make Extended, an Ada type derived from Camera3D, a new Godot class named Name. Give the procedures that
   --  override Godot's virtual methods (Ready => My_Ready'Access...); leave out the others. Instantiate at
   --  library level, and call Register when your library initializes at the Scene level (on the main thread).
   --  Runs_In_Editor: run the class's code in the editor too, as GDScript's @tool does.
   generic
      type Extended is new Godot.Camera3D.Camera3D with private;
      Name : Standard.String;
      Runs_In_Editor : Boolean := False;
      --  Every notification the object receives, as _notification in GDScript: What is one of the
      --  NOTIFICATION_ constants of this class and its ancestors, such as NOTIFICATION_READY.
      Notification : access procedure (Self : in out Extended; What : Integer) := null;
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

end Godot.Camera3D;
