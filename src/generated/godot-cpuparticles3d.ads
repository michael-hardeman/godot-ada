--  GENERATED from extension_api.json by tools/generate.py. DO NOT EDIT.
--  Regenerate with: make generate

with Godot.Callables;
with Godot.Classes;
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

      package Shared is new Godot.Classes (Extended, Name, "CPUParticles3D", Runs_In_Editor, Notification);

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

end Godot.CPUParticles3D;
