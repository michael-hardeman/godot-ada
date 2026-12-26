--  GENERATED from extension_api.json by tools/generate.py. DO NOT EDIT.
--  Regenerate with: make generate

with Godot.Callables;
with Godot.GeometryInstance3D;
with Godot.Global_Scope;
with Godot.Node;
with Godot.Signals;
with Interfaces;
limited with Godot.Curve;
limited with Godot.Gradient;
limited with Godot.InputEvent;
limited with Godot.Mesh;

package Godot.CPUParticles3D is

   type CPUParticles3D is new Godot.GeometryInstance3D.GeometryInstance3D with null record;

   type DrawOrder is
     (DRAW_ORDER_INDEX,
      DRAW_ORDER_LIFETIME,
      DRAW_ORDER_VIEW_DEPTH);
   for DrawOrder use
     (DRAW_ORDER_INDEX => 0,
      DRAW_ORDER_LIFETIME => 1,
      DRAW_ORDER_VIEW_DEPTH => 2);
   for DrawOrder'Size use 64;

   type Parameter is
     (PARAM_INITIAL_LINEAR_VELOCITY,
      PARAM_ANGULAR_VELOCITY,
      PARAM_ORBIT_VELOCITY,
      PARAM_LINEAR_ACCEL,
      PARAM_RADIAL_ACCEL,
      PARAM_TANGENTIAL_ACCEL,
      PARAM_DAMPING,
      PARAM_ANGLE,
      PARAM_SCALE,
      PARAM_HUE_VARIATION,
      PARAM_ANIM_SPEED,
      PARAM_ANIM_OFFSET,
      PARAM_MAX);
   for Parameter use
     (PARAM_INITIAL_LINEAR_VELOCITY => 0,
      PARAM_ANGULAR_VELOCITY => 1,
      PARAM_ORBIT_VELOCITY => 2,
      PARAM_LINEAR_ACCEL => 3,
      PARAM_RADIAL_ACCEL => 4,
      PARAM_TANGENTIAL_ACCEL => 5,
      PARAM_DAMPING => 6,
      PARAM_ANGLE => 7,
      PARAM_SCALE => 8,
      PARAM_HUE_VARIATION => 9,
      PARAM_ANIM_SPEED => 10,
      PARAM_ANIM_OFFSET => 11,
      PARAM_MAX => 12);
   for Parameter'Size use 64;

   type ParticleFlags is
     (PARTICLE_FLAG_ALIGN_Y_TO_VELOCITY,
      PARTICLE_FLAG_ROTATE_Y,
      PARTICLE_FLAG_DISABLE_Z,
      PARTICLE_FLAG_MAX);
   for ParticleFlags use
     (PARTICLE_FLAG_ALIGN_Y_TO_VELOCITY => 0,
      PARTICLE_FLAG_ROTATE_Y => 1,
      PARTICLE_FLAG_DISABLE_Z => 2,
      PARTICLE_FLAG_MAX => 3);
   for ParticleFlags'Size use 64;

   type EmissionShape is
     (EMISSION_SHAPE_POINT,
      EMISSION_SHAPE_SPHERE,
      EMISSION_SHAPE_SPHERE_SURFACE,
      EMISSION_SHAPE_BOX,
      EMISSION_SHAPE_POINTS,
      EMISSION_SHAPE_DIRECTED_POINTS,
      EMISSION_SHAPE_RING,
      EMISSION_SHAPE_MAX);
   for EmissionShape use
     (EMISSION_SHAPE_POINT => 0,
      EMISSION_SHAPE_SPHERE => 1,
      EMISSION_SHAPE_SPHERE_SURFACE => 2,
      EMISSION_SHAPE_BOX => 3,
      EMISSION_SHAPE_POINTS => 4,
      EMISSION_SHAPE_DIRECTED_POINTS => 5,
      EMISSION_SHAPE_RING => 6,
      EMISSION_SHAPE_MAX => 7);
   for EmissionShape'Size use 64;

   --  A new CPUParticles3D, like CPUParticles3D.new () in GDScript.
   function Create return CPUParticles3D'Class;

   procedure Set_Emitting (Self : Godot.CPUParticles3D.CPUParticles3D; Emitting : Boolean);

   procedure Set_Amount (Self : Godot.CPUParticles3D.CPUParticles3D; Amount : Integer);

   procedure Set_Lifetime (Self : Godot.CPUParticles3D.CPUParticles3D; Secs : Long_Float);

   procedure Set_One_Shot (Self : Godot.CPUParticles3D.CPUParticles3D; Enable : Boolean);

   procedure Set_Pre_Process_Time (Self : Godot.CPUParticles3D.CPUParticles3D; Secs : Long_Float);

   procedure Set_Explosiveness_Ratio (Self : Godot.CPUParticles3D.CPUParticles3D; Ratio : Float);

   procedure Set_Randomness_Ratio (Self : Godot.CPUParticles3D.CPUParticles3D; Ratio : Float);

   procedure Set_Visibility_Aabb (Self : Godot.CPUParticles3D.CPUParticles3D; Aabb_Value : Godot.AABB);

   procedure Set_Lifetime_Randomness (Self : Godot.CPUParticles3D.CPUParticles3D; Random : Long_Float);

   procedure Set_Use_Local_Coordinates (Self : Godot.CPUParticles3D.CPUParticles3D; Enable : Boolean);

   procedure Set_Fixed_Fps (Self : Godot.CPUParticles3D.CPUParticles3D; Fps : Integer);

   procedure Set_Fractional_Delta (Self : Godot.CPUParticles3D.CPUParticles3D; Enable : Boolean);

   procedure Set_Speed_Scale (Self : Godot.CPUParticles3D.CPUParticles3D; Scale : Long_Float);

   function Is_Emitting (Self : Godot.CPUParticles3D.CPUParticles3D) return Boolean;

   function Get_Amount (Self : Godot.CPUParticles3D.CPUParticles3D) return Integer;

   function Get_Lifetime (Self : Godot.CPUParticles3D.CPUParticles3D) return Long_Float;

   function Get_One_Shot (Self : Godot.CPUParticles3D.CPUParticles3D) return Boolean;

   function Get_Pre_Process_Time (Self : Godot.CPUParticles3D.CPUParticles3D) return Long_Float;

   function Get_Explosiveness_Ratio (Self : Godot.CPUParticles3D.CPUParticles3D) return Float;

   function Get_Randomness_Ratio (Self : Godot.CPUParticles3D.CPUParticles3D) return Float;

   function Get_Visibility_Aabb (Self : Godot.CPUParticles3D.CPUParticles3D) return Godot.AABB;

   function Get_Lifetime_Randomness (Self : Godot.CPUParticles3D.CPUParticles3D) return Long_Float;

   function Get_Use_Local_Coordinates (Self : Godot.CPUParticles3D.CPUParticles3D) return Boolean;

   function Get_Fixed_Fps (Self : Godot.CPUParticles3D.CPUParticles3D) return Integer;

   function Get_Fractional_Delta (Self : Godot.CPUParticles3D.CPUParticles3D) return Boolean;

   function Get_Speed_Scale (Self : Godot.CPUParticles3D.CPUParticles3D) return Long_Float;

   procedure Set_Draw_Order (Self : Godot.CPUParticles3D.CPUParticles3D; Order : Godot.CPUParticles3D.DrawOrder);

   function Get_Draw_Order (Self : Godot.CPUParticles3D.CPUParticles3D) return Godot.CPUParticles3D.DrawOrder;

   procedure Set_Mesh (Self : Godot.CPUParticles3D.CPUParticles3D; Mesh_Value : Godot.Mesh.Mesh'Class);

   function Get_Mesh (Self : Godot.CPUParticles3D.CPUParticles3D) return Godot.Mesh.Mesh'Class;

   procedure Set_Use_Fixed_Seed (Self : Godot.CPUParticles3D.CPUParticles3D; Use_Fixed_Seed : Boolean);

   function Get_Use_Fixed_Seed (Self : Godot.CPUParticles3D.CPUParticles3D) return Boolean;

   procedure Set_Seed (Self : Godot.CPUParticles3D.CPUParticles3D; Seed : Interfaces.Unsigned_32);

   function Get_Seed (Self : Godot.CPUParticles3D.CPUParticles3D) return Interfaces.Unsigned_32;

   procedure Restart (Self : Godot.CPUParticles3D.CPUParticles3D; Keep_Seed : Boolean := False);

   procedure Request_Particles_Process
     (Self                  : Godot.CPUParticles3D.CPUParticles3D;
      Process_Time          : Float;
      Process_Time_Residual : Float := 0.0);

   function Capture_Aabb (Self : Godot.CPUParticles3D.CPUParticles3D) return Godot.AABB;

   procedure Set_Direction (Self : Godot.CPUParticles3D.CPUParticles3D; Direction : Godot.Vector3);

   function Get_Direction (Self : Godot.CPUParticles3D.CPUParticles3D) return Godot.Vector3;

   procedure Set_Spread (Self : Godot.CPUParticles3D.CPUParticles3D; Degrees : Float);

   function Get_Spread (Self : Godot.CPUParticles3D.CPUParticles3D) return Float;

   procedure Set_Flatness (Self : Godot.CPUParticles3D.CPUParticles3D; Amount : Float);

   function Get_Flatness (Self : Godot.CPUParticles3D.CPUParticles3D) return Float;

   procedure Set_Param_Min
     (Self  : Godot.CPUParticles3D.CPUParticles3D;
      Param : Godot.CPUParticles3D.Parameter;
      Value : Float);

   function Get_Param_Min
     (Self  : Godot.CPUParticles3D.CPUParticles3D;
      Param : Godot.CPUParticles3D.Parameter) return Float;

   procedure Set_Param_Max
     (Self  : Godot.CPUParticles3D.CPUParticles3D;
      Param : Godot.CPUParticles3D.Parameter;
      Value : Float);

   function Get_Param_Max
     (Self  : Godot.CPUParticles3D.CPUParticles3D;
      Param : Godot.CPUParticles3D.Parameter) return Float;

   procedure Set_Param_Curve
     (Self        : Godot.CPUParticles3D.CPUParticles3D;
      Param       : Godot.CPUParticles3D.Parameter;
      Curve_Value : Godot.Curve.Curve'Class);

   function Get_Param_Curve
     (Self  : Godot.CPUParticles3D.CPUParticles3D;
      Param : Godot.CPUParticles3D.Parameter) return Godot.Curve.Curve'Class;

   procedure Set_Color (Self : Godot.CPUParticles3D.CPUParticles3D; Color_Value : Godot.Color);

   function Get_Color (Self : Godot.CPUParticles3D.CPUParticles3D) return Godot.Color;

   procedure Set_Color_Ramp (Self : Godot.CPUParticles3D.CPUParticles3D; Ramp : Godot.Gradient.Gradient'Class);

   function Get_Color_Ramp (Self : Godot.CPUParticles3D.CPUParticles3D) return Godot.Gradient.Gradient'Class;

   procedure Set_Color_Initial_Ramp
     (Self : Godot.CPUParticles3D.CPUParticles3D;
      Ramp : Godot.Gradient.Gradient'Class);

   function Get_Color_Initial_Ramp (Self : Godot.CPUParticles3D.CPUParticles3D) return Godot.Gradient.Gradient'Class;

   procedure Set_Particle_Flag
     (Self          : Godot.CPUParticles3D.CPUParticles3D;
      Particle_Flag : Godot.CPUParticles3D.ParticleFlags;
      Enable        : Boolean);

   function Get_Particle_Flag
     (Self          : Godot.CPUParticles3D.CPUParticles3D;
      Particle_Flag : Godot.CPUParticles3D.ParticleFlags) return Boolean;

   procedure Set_Emission_Shape
     (Self  : Godot.CPUParticles3D.CPUParticles3D;
      Shape : Godot.CPUParticles3D.EmissionShape);

   function Get_Emission_Shape (Self : Godot.CPUParticles3D.CPUParticles3D) return Godot.CPUParticles3D.EmissionShape;

   procedure Set_Emission_Sphere_Radius (Self : Godot.CPUParticles3D.CPUParticles3D; Radius : Float);

   function Get_Emission_Sphere_Radius (Self : Godot.CPUParticles3D.CPUParticles3D) return Float;

   procedure Set_Emission_Box_Extents (Self : Godot.CPUParticles3D.CPUParticles3D; Extents : Godot.Vector3);

   function Get_Emission_Box_Extents (Self : Godot.CPUParticles3D.CPUParticles3D) return Godot.Vector3;

   procedure Set_Emission_Points (Self : Godot.CPUParticles3D.CPUParticles3D; Array_Value : Godot.PackedVector3Array);

   function Get_Emission_Points (Self : Godot.CPUParticles3D.CPUParticles3D) return Godot.PackedVector3Array;

   procedure Set_Emission_Normals
     (Self        : Godot.CPUParticles3D.CPUParticles3D;
      Array_Value : Godot.PackedVector3Array);

   function Get_Emission_Normals (Self : Godot.CPUParticles3D.CPUParticles3D) return Godot.PackedVector3Array;

   procedure Set_Emission_Colors (Self : Godot.CPUParticles3D.CPUParticles3D; Array_Value : Godot.PackedColorArray);

   function Get_Emission_Colors (Self : Godot.CPUParticles3D.CPUParticles3D) return Godot.PackedColorArray;

   procedure Set_Emission_Ring_Axis (Self : Godot.CPUParticles3D.CPUParticles3D; Axis : Godot.Vector3);

   function Get_Emission_Ring_Axis (Self : Godot.CPUParticles3D.CPUParticles3D) return Godot.Vector3;

   procedure Set_Emission_Ring_Height (Self : Godot.CPUParticles3D.CPUParticles3D; Height : Float);

   function Get_Emission_Ring_Height (Self : Godot.CPUParticles3D.CPUParticles3D) return Float;

   procedure Set_Emission_Ring_Radius (Self : Godot.CPUParticles3D.CPUParticles3D; Radius : Float);

   function Get_Emission_Ring_Radius (Self : Godot.CPUParticles3D.CPUParticles3D) return Float;

   procedure Set_Emission_Ring_Inner_Radius (Self : Godot.CPUParticles3D.CPUParticles3D; Inner_Radius : Float);

   function Get_Emission_Ring_Inner_Radius (Self : Godot.CPUParticles3D.CPUParticles3D) return Float;

   procedure Set_Emission_Ring_Cone_Angle (Self : Godot.CPUParticles3D.CPUParticles3D; Cone_Angle : Float);

   function Get_Emission_Ring_Cone_Angle (Self : Godot.CPUParticles3D.CPUParticles3D) return Float;

   function Get_Gravity (Self : Godot.CPUParticles3D.CPUParticles3D) return Godot.Vector3;

   procedure Set_Gravity (Self : Godot.CPUParticles3D.CPUParticles3D; Accel_Vec : Godot.Vector3);

   function Get_Split_Scale (Self : Godot.CPUParticles3D.CPUParticles3D) return Boolean;

   procedure Set_Split_Scale (Self : Godot.CPUParticles3D.CPUParticles3D; Split_Scale : Boolean);

   function Get_Scale_Curve_X (Self : Godot.CPUParticles3D.CPUParticles3D) return Godot.Curve.Curve'Class;

   procedure Set_Scale_Curve_X (Self : Godot.CPUParticles3D.CPUParticles3D; Scale_Curve : Godot.Curve.Curve'Class);

   function Get_Scale_Curve_Y (Self : Godot.CPUParticles3D.CPUParticles3D) return Godot.Curve.Curve'Class;

   procedure Set_Scale_Curve_Y (Self : Godot.CPUParticles3D.CPUParticles3D; Scale_Curve : Godot.Curve.Curve'Class);

   function Get_Scale_Curve_Z (Self : Godot.CPUParticles3D.CPUParticles3D) return Godot.Curve.Curve'Class;

   procedure Set_Scale_Curve_Z (Self : Godot.CPUParticles3D.CPUParticles3D; Scale_Curve : Godot.Curve.Curve'Class);

   procedure Convert_From_Particles (Self : Godot.CPUParticles3D.CPUParticles3D; Particles : Godot.Node.Node'Class);

   --  Make Extended, an Ada type derived from CPUParticles3D, a new Godot class named Name. Give the procedures
   --  that override Godot's virtual methods (Ready => My_Ready'Access...); leave out the others. Instantiate at
   --  library level, and call Register when your library initializes at the Scene level (on the main thread).
   --  Runs_In_Editor: run the class's code in the editor too, as GDScript's @tool does.
   generic
      type Extended is new Godot.CPUParticles3D.CPUParticles3D with private;
      Name : Standard.String;
      Runs_In_Editor : Boolean := False;
      --  Every notification the object receives, as _notification in GDScript: What is one of the
      --  NOTIFICATION_ constants of this class and its ancestors, such as NOTIFICATION_READY.
      Notification : access procedure (Self : in out Extended; What : Integer) := null;
      Get_Aabb :
        access function
          (Self : in out Extended)
          return Godot.AABB := null;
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

end Godot.CPUParticles3D;
