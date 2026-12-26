--  GENERATED from extension_api.json by tools/generate.py. DO NOT EDIT.
--  Regenerate with: make generate

with Godot.Callables;
with Godot.Global_Scope;
with Godot.Material;
with Godot.Signals;
limited with Godot.Shader;
limited with Godot.Texture2D;

package Godot.ParticleProcessMaterial is

   type ParticleProcessMaterial is new Godot.Material.Material with null record;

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
      PARAM_TURB_INFLUENCE_OVER_LIFE,
      PARAM_TURB_VEL_INFLUENCE,
      PARAM_TURB_INIT_DISPLACEMENT,
      PARAM_RADIAL_VELOCITY,
      PARAM_DIRECTIONAL_VELOCITY,
      PARAM_SCALE_OVER_VELOCITY,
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
      PARAM_TURB_INFLUENCE_OVER_LIFE => 12,
      PARAM_TURB_VEL_INFLUENCE => 13,
      PARAM_TURB_INIT_DISPLACEMENT => 14,
      PARAM_RADIAL_VELOCITY => 15,
      PARAM_DIRECTIONAL_VELOCITY => 16,
      PARAM_SCALE_OVER_VELOCITY => 17,
      PARAM_MAX => 18);
   for Parameter'Size use 64;

   type ParticleFlags is
     (PARTICLE_FLAG_ALIGN_Y_TO_VELOCITY,
      PARTICLE_FLAG_ROTATE_Y,
      PARTICLE_FLAG_DISABLE_Z,
      PARTICLE_FLAG_DAMPING_AS_FRICTION,
      PARTICLE_FLAG_INHERIT_EMITTER_SCALE,
      PARTICLE_FLAG_PRESERVE_COLOR,
      PARTICLE_FLAG_MAX);
   for ParticleFlags use
     (PARTICLE_FLAG_ALIGN_Y_TO_VELOCITY => 0,
      PARTICLE_FLAG_ROTATE_Y => 1,
      PARTICLE_FLAG_DISABLE_Z => 2,
      PARTICLE_FLAG_DAMPING_AS_FRICTION => 3,
      PARTICLE_FLAG_INHERIT_EMITTER_SCALE => 4,
      PARTICLE_FLAG_PRESERVE_COLOR => 5,
      PARTICLE_FLAG_MAX => 6);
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

   type SubEmitterMode is
     (SUB_EMITTER_DISABLED,
      SUB_EMITTER_CONSTANT,
      SUB_EMITTER_AT_END,
      SUB_EMITTER_AT_COLLISION,
      SUB_EMITTER_AT_START,
      SUB_EMITTER_MAX);
   for SubEmitterMode use
     (SUB_EMITTER_DISABLED => 0,
      SUB_EMITTER_CONSTANT => 1,
      SUB_EMITTER_AT_END => 2,
      SUB_EMITTER_AT_COLLISION => 3,
      SUB_EMITTER_AT_START => 4,
      SUB_EMITTER_MAX => 5);
   for SubEmitterMode'Size use 64;

   type CollisionMode is
     (COLLISION_DISABLED,
      COLLISION_RIGID,
      COLLISION_HIDE_ON_CONTACT,
      COLLISION_MAX);
   for CollisionMode use
     (COLLISION_DISABLED => 0,
      COLLISION_RIGID => 1,
      COLLISION_HIDE_ON_CONTACT => 2,
      COLLISION_MAX => 3);
   for CollisionMode'Size use 64;

   --  A new ParticleProcessMaterial, like ParticleProcessMaterial.new () in GDScript.
   function Create return ParticleProcessMaterial'Class;

   procedure Set_Direction (Self : Godot.ParticleProcessMaterial.ParticleProcessMaterial; Degrees : Godot.Vector3);

   function Get_Direction (Self : Godot.ParticleProcessMaterial.ParticleProcessMaterial) return Godot.Vector3;

   procedure Set_Inherit_Velocity_Ratio
     (Self  : Godot.ParticleProcessMaterial.ParticleProcessMaterial;
      Ratio : Long_Float);

   function Get_Inherit_Velocity_Ratio
     (Self : Godot.ParticleProcessMaterial.ParticleProcessMaterial) return Long_Float;

   procedure Set_Spread (Self : Godot.ParticleProcessMaterial.ParticleProcessMaterial; Degrees : Float);

   function Get_Spread (Self : Godot.ParticleProcessMaterial.ParticleProcessMaterial) return Float;

   procedure Set_Flatness (Self : Godot.ParticleProcessMaterial.ParticleProcessMaterial; Amount : Float);

   function Get_Flatness (Self : Godot.ParticleProcessMaterial.ParticleProcessMaterial) return Float;

   procedure Set_Param
     (Self  : Godot.ParticleProcessMaterial.ParticleProcessMaterial;
      Param : Godot.ParticleProcessMaterial.Parameter;
      Value : Godot.Vector2);

   function Get_Param
     (Self  : Godot.ParticleProcessMaterial.ParticleProcessMaterial;
      Param : Godot.ParticleProcessMaterial.Parameter) return Godot.Vector2;

   procedure Set_Param_Min
     (Self  : Godot.ParticleProcessMaterial.ParticleProcessMaterial;
      Param : Godot.ParticleProcessMaterial.Parameter;
      Value : Float);

   function Get_Param_Min
     (Self  : Godot.ParticleProcessMaterial.ParticleProcessMaterial;
      Param : Godot.ParticleProcessMaterial.Parameter) return Float;

   procedure Set_Param_Max
     (Self  : Godot.ParticleProcessMaterial.ParticleProcessMaterial;
      Param : Godot.ParticleProcessMaterial.Parameter;
      Value : Float);

   function Get_Param_Max
     (Self  : Godot.ParticleProcessMaterial.ParticleProcessMaterial;
      Param : Godot.ParticleProcessMaterial.Parameter) return Float;

   procedure Set_Param_Texture
     (Self    : Godot.ParticleProcessMaterial.ParticleProcessMaterial;
      Param   : Godot.ParticleProcessMaterial.Parameter;
      Texture : Godot.Texture2D.Texture2D'Class);

   function Get_Param_Texture
     (Self  : Godot.ParticleProcessMaterial.ParticleProcessMaterial;
      Param : Godot.ParticleProcessMaterial.Parameter) return Godot.Texture2D.Texture2D'Class;

   procedure Set_Color (Self : Godot.ParticleProcessMaterial.ParticleProcessMaterial; Color_Value : Godot.Color);

   function Get_Color (Self : Godot.ParticleProcessMaterial.ParticleProcessMaterial) return Godot.Color;

   procedure Set_Use_Scale_3d
     (Self           : Godot.ParticleProcessMaterial.ParticleProcessMaterial;
      Using_Scale_3d : Boolean);

   function Is_Using_Scale_3d (Self : Godot.ParticleProcessMaterial.ParticleProcessMaterial) return Boolean;

   procedure Set_Scale_3d_Min
     (Self         : Godot.ParticleProcessMaterial.ParticleProcessMaterial;
      Scale_3d_Min : Godot.Vector3);

   function Get_Scale_3d_Min (Self : Godot.ParticleProcessMaterial.ParticleProcessMaterial) return Godot.Vector3;

   procedure Set_Scale_3d_Max
     (Self         : Godot.ParticleProcessMaterial.ParticleProcessMaterial;
      Scale_3d_Max : Godot.Vector3);

   function Get_Scale_3d_Max (Self : Godot.ParticleProcessMaterial.ParticleProcessMaterial) return Godot.Vector3;

   procedure Set_Use_Rotation_3d
     (Self              : Godot.ParticleProcessMaterial.ParticleProcessMaterial;
      Using_Rotation_3d : Boolean);

   function Is_Using_Rotation_3d (Self : Godot.ParticleProcessMaterial.ParticleProcessMaterial) return Boolean;

   procedure Set_Rotation_3d_Min
     (Self            : Godot.ParticleProcessMaterial.ParticleProcessMaterial;
      Rotation_3d_Min : Godot.Vector3);

   function Get_Rotation_3d_Min (Self : Godot.ParticleProcessMaterial.ParticleProcessMaterial) return Godot.Vector3;

   procedure Set_Rotation_3d_Max
     (Self            : Godot.ParticleProcessMaterial.ParticleProcessMaterial;
      Rotation_3d_Max : Godot.Vector3);

   function Get_Rotation_3d_Max (Self : Godot.ParticleProcessMaterial.ParticleProcessMaterial) return Godot.Vector3;

   procedure Set_Color_Ramp
     (Self : Godot.ParticleProcessMaterial.ParticleProcessMaterial;
      Ramp : Godot.Texture2D.Texture2D'Class);

   function Get_Color_Ramp
     (Self : Godot.ParticleProcessMaterial.ParticleProcessMaterial) return Godot.Texture2D.Texture2D'Class;

   procedure Set_Alpha_Curve
     (Self  : Godot.ParticleProcessMaterial.ParticleProcessMaterial;
      Curve : Godot.Texture2D.Texture2D'Class);

   function Get_Alpha_Curve
     (Self : Godot.ParticleProcessMaterial.ParticleProcessMaterial) return Godot.Texture2D.Texture2D'Class;

   procedure Set_Emission_Curve
     (Self  : Godot.ParticleProcessMaterial.ParticleProcessMaterial;
      Curve : Godot.Texture2D.Texture2D'Class);

   function Get_Emission_Curve
     (Self : Godot.ParticleProcessMaterial.ParticleProcessMaterial) return Godot.Texture2D.Texture2D'Class;

   procedure Set_Color_Initial_Ramp
     (Self : Godot.ParticleProcessMaterial.ParticleProcessMaterial;
      Ramp : Godot.Texture2D.Texture2D'Class);

   function Get_Color_Initial_Ramp
     (Self : Godot.ParticleProcessMaterial.ParticleProcessMaterial) return Godot.Texture2D.Texture2D'Class;

   procedure Set_Velocity_Limit_Curve
     (Self  : Godot.ParticleProcessMaterial.ParticleProcessMaterial;
      Curve : Godot.Texture2D.Texture2D'Class);

   function Get_Velocity_Limit_Curve
     (Self : Godot.ParticleProcessMaterial.ParticleProcessMaterial) return Godot.Texture2D.Texture2D'Class;

   procedure Set_Particle_Flag
     (Self          : Godot.ParticleProcessMaterial.ParticleProcessMaterial;
      Particle_Flag : Godot.ParticleProcessMaterial.ParticleFlags;
      Enable        : Boolean);

   function Get_Particle_Flag
     (Self          : Godot.ParticleProcessMaterial.ParticleProcessMaterial;
      Particle_Flag : Godot.ParticleProcessMaterial.ParticleFlags) return Boolean;

   procedure Set_Velocity_Pivot (Self : Godot.ParticleProcessMaterial.ParticleProcessMaterial; Pivot : Godot.Vector3);

   function Get_Velocity_Pivot (Self : Godot.ParticleProcessMaterial.ParticleProcessMaterial) return Godot.Vector3;

   procedure Set_Emission_Shape
     (Self  : Godot.ParticleProcessMaterial.ParticleProcessMaterial;
      Shape : Godot.ParticleProcessMaterial.EmissionShape);

   function Get_Emission_Shape
     (Self : Godot.ParticleProcessMaterial.ParticleProcessMaterial)
     return Godot.ParticleProcessMaterial.EmissionShape;

   procedure Set_Emission_Sphere_Radius
     (Self   : Godot.ParticleProcessMaterial.ParticleProcessMaterial;
      Radius : Float);

   function Get_Emission_Sphere_Radius (Self : Godot.ParticleProcessMaterial.ParticleProcessMaterial) return Float;

   procedure Set_Emission_Box_Extents
     (Self    : Godot.ParticleProcessMaterial.ParticleProcessMaterial;
      Extents : Godot.Vector3);

   function Get_Emission_Box_Extents
     (Self : Godot.ParticleProcessMaterial.ParticleProcessMaterial) return Godot.Vector3;

   procedure Set_Emission_Point_Texture
     (Self    : Godot.ParticleProcessMaterial.ParticleProcessMaterial;
      Texture : Godot.Texture2D.Texture2D'Class);

   function Get_Emission_Point_Texture
     (Self : Godot.ParticleProcessMaterial.ParticleProcessMaterial) return Godot.Texture2D.Texture2D'Class;

   procedure Set_Emission_Normal_Texture
     (Self    : Godot.ParticleProcessMaterial.ParticleProcessMaterial;
      Texture : Godot.Texture2D.Texture2D'Class);

   function Get_Emission_Normal_Texture
     (Self : Godot.ParticleProcessMaterial.ParticleProcessMaterial) return Godot.Texture2D.Texture2D'Class;

   procedure Set_Emission_Color_Texture
     (Self    : Godot.ParticleProcessMaterial.ParticleProcessMaterial;
      Texture : Godot.Texture2D.Texture2D'Class);

   function Get_Emission_Color_Texture
     (Self : Godot.ParticleProcessMaterial.ParticleProcessMaterial) return Godot.Texture2D.Texture2D'Class;

   procedure Set_Emission_Point_Count
     (Self        : Godot.ParticleProcessMaterial.ParticleProcessMaterial;
      Point_Count : Integer);

   function Get_Emission_Point_Count (Self : Godot.ParticleProcessMaterial.ParticleProcessMaterial) return Integer;

   procedure Set_Emission_Ring_Axis
     (Self : Godot.ParticleProcessMaterial.ParticleProcessMaterial;
      Axis : Godot.Vector3);

   function Get_Emission_Ring_Axis
     (Self : Godot.ParticleProcessMaterial.ParticleProcessMaterial) return Godot.Vector3;

   procedure Set_Emission_Ring_Height (Self : Godot.ParticleProcessMaterial.ParticleProcessMaterial; Height : Float);

   function Get_Emission_Ring_Height (Self : Godot.ParticleProcessMaterial.ParticleProcessMaterial) return Float;

   procedure Set_Emission_Ring_Radius (Self : Godot.ParticleProcessMaterial.ParticleProcessMaterial; Radius : Float);

   function Get_Emission_Ring_Radius (Self : Godot.ParticleProcessMaterial.ParticleProcessMaterial) return Float;

   procedure Set_Emission_Ring_Inner_Radius
     (Self         : Godot.ParticleProcessMaterial.ParticleProcessMaterial;
      Inner_Radius : Float);

   function Get_Emission_Ring_Inner_Radius
     (Self : Godot.ParticleProcessMaterial.ParticleProcessMaterial) return Float;

   procedure Set_Emission_Ring_Cone_Angle
     (Self       : Godot.ParticleProcessMaterial.ParticleProcessMaterial;
      Cone_Angle : Float);

   function Get_Emission_Ring_Cone_Angle (Self : Godot.ParticleProcessMaterial.ParticleProcessMaterial) return Float;

   procedure Set_Emission_Shape_Offset
     (Self                  : Godot.ParticleProcessMaterial.ParticleProcessMaterial;
      Emission_Shape_Offset : Godot.Vector3);

   function Get_Emission_Shape_Offset
     (Self : Godot.ParticleProcessMaterial.ParticleProcessMaterial) return Godot.Vector3;

   procedure Set_Emission_Shape_Scale
     (Self                 : Godot.ParticleProcessMaterial.ParticleProcessMaterial;
      Emission_Shape_Scale : Godot.Vector3);

   function Get_Emission_Shape_Scale
     (Self : Godot.ParticleProcessMaterial.ParticleProcessMaterial) return Godot.Vector3;

   function Get_Turbulence_Enabled (Self : Godot.ParticleProcessMaterial.ParticleProcessMaterial) return Boolean;

   procedure Set_Turbulence_Enabled
     (Self               : Godot.ParticleProcessMaterial.ParticleProcessMaterial;
      Turbulence_Enabled : Boolean);

   function Get_Turbulence_Noise_Strength (Self : Godot.ParticleProcessMaterial.ParticleProcessMaterial) return Float;

   procedure Set_Turbulence_Noise_Strength
     (Self                      : Godot.ParticleProcessMaterial.ParticleProcessMaterial;
      Turbulence_Noise_Strength : Float);

   function Get_Turbulence_Noise_Scale (Self : Godot.ParticleProcessMaterial.ParticleProcessMaterial) return Float;

   procedure Set_Turbulence_Noise_Scale
     (Self                   : Godot.ParticleProcessMaterial.ParticleProcessMaterial;
      Turbulence_Noise_Scale : Float);

   function Get_Turbulence_Noise_Speed_Random
     (Self : Godot.ParticleProcessMaterial.ParticleProcessMaterial) return Float;

   procedure Set_Turbulence_Noise_Speed_Random
     (Self                          : Godot.ParticleProcessMaterial.ParticleProcessMaterial;
      Turbulence_Noise_Speed_Random : Float);

   function Get_Turbulence_Noise_Speed
     (Self : Godot.ParticleProcessMaterial.ParticleProcessMaterial) return Godot.Vector3;

   procedure Set_Turbulence_Noise_Speed
     (Self                   : Godot.ParticleProcessMaterial.ParticleProcessMaterial;
      Turbulence_Noise_Speed : Godot.Vector3);

   function Get_Gravity (Self : Godot.ParticleProcessMaterial.ParticleProcessMaterial) return Godot.Vector3;

   procedure Set_Gravity (Self : Godot.ParticleProcessMaterial.ParticleProcessMaterial; Accel_Vec : Godot.Vector3);

   procedure Set_Lifetime_Randomness
     (Self       : Godot.ParticleProcessMaterial.ParticleProcessMaterial;
      Randomness : Long_Float);

   function Get_Lifetime_Randomness (Self : Godot.ParticleProcessMaterial.ParticleProcessMaterial) return Long_Float;

   function Get_Sub_Emitter_Mode
     (Self : Godot.ParticleProcessMaterial.ParticleProcessMaterial)
     return Godot.ParticleProcessMaterial.SubEmitterMode;

   procedure Set_Sub_Emitter_Mode
     (Self : Godot.ParticleProcessMaterial.ParticleProcessMaterial;
      Mode : Godot.ParticleProcessMaterial.SubEmitterMode);

   function Get_Sub_Emitter_Frequency
     (Self : Godot.ParticleProcessMaterial.ParticleProcessMaterial) return Long_Float;

   procedure Set_Sub_Emitter_Frequency
     (Self : Godot.ParticleProcessMaterial.ParticleProcessMaterial;
      Hz   : Long_Float);

   function Get_Sub_Emitter_Amount_At_End
     (Self : Godot.ParticleProcessMaterial.ParticleProcessMaterial) return Integer;

   procedure Set_Sub_Emitter_Amount_At_End
     (Self   : Godot.ParticleProcessMaterial.ParticleProcessMaterial;
      Amount : Integer);

   function Get_Sub_Emitter_Amount_At_Collision
     (Self : Godot.ParticleProcessMaterial.ParticleProcessMaterial) return Integer;

   procedure Set_Sub_Emitter_Amount_At_Collision
     (Self   : Godot.ParticleProcessMaterial.ParticleProcessMaterial;
      Amount : Integer);

   function Get_Sub_Emitter_Amount_At_Start
     (Self : Godot.ParticleProcessMaterial.ParticleProcessMaterial) return Integer;

   procedure Set_Sub_Emitter_Amount_At_Start
     (Self   : Godot.ParticleProcessMaterial.ParticleProcessMaterial;
      Amount : Integer);

   function Get_Sub_Emitter_Keep_Velocity
     (Self : Godot.ParticleProcessMaterial.ParticleProcessMaterial) return Boolean;

   procedure Set_Sub_Emitter_Keep_Velocity
     (Self   : Godot.ParticleProcessMaterial.ParticleProcessMaterial;
      Enable : Boolean);

   procedure Set_Attractor_Interaction_Enabled
     (Self    : Godot.ParticleProcessMaterial.ParticleProcessMaterial;
      Enabled : Boolean);

   function Is_Attractor_Interaction_Enabled
     (Self : Godot.ParticleProcessMaterial.ParticleProcessMaterial) return Boolean;

   procedure Set_Collision_Mode
     (Self : Godot.ParticleProcessMaterial.ParticleProcessMaterial;
      Mode : Godot.ParticleProcessMaterial.CollisionMode);

   function Get_Collision_Mode
     (Self : Godot.ParticleProcessMaterial.ParticleProcessMaterial)
     return Godot.ParticleProcessMaterial.CollisionMode;

   procedure Set_Collision_Use_Scale (Self : Godot.ParticleProcessMaterial.ParticleProcessMaterial; Radius : Boolean);

   function Is_Collision_Using_Scale (Self : Godot.ParticleProcessMaterial.ParticleProcessMaterial) return Boolean;

   procedure Set_Collision_Friction (Self : Godot.ParticleProcessMaterial.ParticleProcessMaterial; Friction : Float);

   function Get_Collision_Friction (Self : Godot.ParticleProcessMaterial.ParticleProcessMaterial) return Float;

   procedure Set_Collision_Bounce (Self : Godot.ParticleProcessMaterial.ParticleProcessMaterial; Bounce : Float);

   function Get_Collision_Bounce (Self : Godot.ParticleProcessMaterial.ParticleProcessMaterial) return Float;

   procedure Set_Using_Rotation_Velocity_3d
     (Self                     : Godot.ParticleProcessMaterial.ParticleProcessMaterial;
      Use_Rotation_Velocity_3d : Boolean);

   function Is_Using_Rotation_Velocity_3d
     (Self : Godot.ParticleProcessMaterial.ParticleProcessMaterial) return Boolean;

   procedure Set_Rotation_Velocity_3d_Max
     (Self                     : Godot.ParticleProcessMaterial.ParticleProcessMaterial;
      Rotation_Velocity_3d_Max : Godot.Vector3);

   function Get_Rotation_Velocity_3d_Max
     (Self : Godot.ParticleProcessMaterial.ParticleProcessMaterial) return Godot.Vector3;

   procedure Set_Rotation_Velocity_3d_Min
     (Self                     : Godot.ParticleProcessMaterial.ParticleProcessMaterial;
      Rotation_Velocity_3d_Min : Godot.Vector3);

   function Get_Rotation_Velocity_3d_Min
     (Self : Godot.ParticleProcessMaterial.ParticleProcessMaterial) return Godot.Vector3;

   procedure Set_Rotation_Velocity_3d_Curve
     (Self                       : Godot.ParticleProcessMaterial.ParticleProcessMaterial;
      Rotation_Velocity_3d_Curve : Godot.Texture2D.Texture2D'Class);

   function Get_Rotation_Velocity_3d_Curve
     (Self : Godot.ParticleProcessMaterial.ParticleProcessMaterial) return Godot.Texture2D.Texture2D'Class;

   --  Make Extended, an Ada type derived from ParticleProcessMaterial, a new Godot class named Name. Give the
   --  procedures that override Godot's virtual methods (Ready => My_Ready'Access...); leave out the others.
   --  Instantiate at library level, and call Register when your library initializes at the Scene level (on the
   --  main thread).
   --  Runs_In_Editor: run the class's code in the editor too, as GDScript's @tool does.
   generic
      type Extended is new Godot.ParticleProcessMaterial.ParticleProcessMaterial with private;
      Name : Standard.String;
      Runs_In_Editor : Boolean := False;
      --  Every notification the object receives, as _notification in GDScript: What is one of the
      --  NOTIFICATION_ constants of this class and its ancestors, such as NOTIFICATION_READY.
      Notification : access procedure (Self : in out Extended; What : Integer) := null;
      Get_Shader_Rid :
        access function
          (Self : in out Extended)
          return Godot.RID := null;
      Get_Shader_Mode :
        access function
          (Self : in out Extended)
          return Godot.Shader.Mode := null;
      Can_Do_Next_Pass :
        access function
          (Self : in out Extended)
          return Boolean := null;
      Can_Use_Render_Priority :
        access function
          (Self : in out Extended)
          return Boolean := null;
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

end Godot.ParticleProcessMaterial;
