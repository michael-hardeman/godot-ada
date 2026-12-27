--  GENERATED from extension_api.json by tools/generate.py. DO NOT EDIT.
--  Regenerate with: make generate

with Godot.Callables;
with Godot.Classes;
with Godot.GeometryInstance3D;
with Godot.Global_Scope;
with Godot.Node;
with Godot.Properties;
with Godot.Signals;
with Interfaces;
limited with Godot.Curve;
limited with Godot.Gradient;
limited with Godot.InputEvent;
limited with Godot.Mesh;

package Godot.CPUParticles3D is

   --  A CPU-based 3D particle emitter.
   --
   --  CPU-based 3D particle node used to create a variety of particle systems and effects.
   --  See also GPUParticles3D, which provides the same functionality with hardware acceleration, but may not run
   --  on older devices.
   type CPUParticles3D is new Godot.GeometryInstance3D.GeometryInstance3D with null record;

   type DrawOrder is
      --  Particles are drawn in the order emitted.
     (DRAW_ORDER_INDEX,
      --  Particles are drawn in order of remaining lifetime. In other words, the particle with the highest
      --  lifetime is drawn at the front.
      DRAW_ORDER_LIFETIME,
      --  Particles are drawn in order of depth.
      DRAW_ORDER_VIEW_DEPTH);
   for DrawOrder use
     (DRAW_ORDER_INDEX => 0,
      DRAW_ORDER_LIFETIME => 1,
      DRAW_ORDER_VIEW_DEPTH => 2);
   for DrawOrder'Size use 64;

   type Parameter is
      --  Use with Set_Param_Min, Set_Param_Max, and Set_Param_Curve to set initial velocity properties.
     (PARAM_INITIAL_LINEAR_VELOCITY,
      --  Use with Set_Param_Min, Set_Param_Max, and Set_Param_Curve to set angular velocity properties.
      PARAM_ANGULAR_VELOCITY,
      --  Use with Set_Param_Min, Set_Param_Max, and Set_Param_Curve to set orbital velocity properties.
      PARAM_ORBIT_VELOCITY,
      --  Use with Set_Param_Min, Set_Param_Max, and Set_Param_Curve to set linear acceleration properties.
      PARAM_LINEAR_ACCEL,
      --  Use with Set_Param_Min, Set_Param_Max, and Set_Param_Curve to set radial acceleration properties.
      PARAM_RADIAL_ACCEL,
      --  Use with Set_Param_Min, Set_Param_Max, and Set_Param_Curve to set tangential acceleration
      --  properties.
      PARAM_TANGENTIAL_ACCEL,
      --  Use with Set_Param_Min, Set_Param_Max, and Set_Param_Curve to set damping properties.
      PARAM_DAMPING,
      --  Use with Set_Param_Min, Set_Param_Max, and Set_Param_Curve to set angle properties.
      PARAM_ANGLE,
      --  Use with Set_Param_Min, Set_Param_Max, and Set_Param_Curve to set scale properties.
      PARAM_SCALE,
      --  Use with Set_Param_Min, Set_Param_Max, and Set_Param_Curve to set hue variation properties.
      PARAM_HUE_VARIATION,
      --  Use with Set_Param_Min, Set_Param_Max, and Set_Param_Curve to set animation speed properties.
      PARAM_ANIM_SPEED,
      --  Use with Set_Param_Min, Set_Param_Max, and Set_Param_Curve to set animation offset properties.
      PARAM_ANIM_OFFSET,
      --  Represents the size of the Parameter enum.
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
      --  Use with Set_Particle_Flag to set particle_flag_align_y.
     (PARTICLE_FLAG_ALIGN_Y_TO_VELOCITY,
      --  Use with Set_Particle_Flag to set particle_flag_rotate_y.
      PARTICLE_FLAG_ROTATE_Y,
      --  Use with Set_Particle_Flag to set particle_flag_disable_z.
      PARTICLE_FLAG_DISABLE_Z,
      --  Represents the size of the ParticleFlags enum.
      PARTICLE_FLAG_MAX);
   for ParticleFlags use
     (PARTICLE_FLAG_ALIGN_Y_TO_VELOCITY => 0,
      PARTICLE_FLAG_ROTATE_Y => 1,
      PARTICLE_FLAG_DISABLE_Z => 2,
      PARTICLE_FLAG_MAX => 3);
   for ParticleFlags'Size use 64;

   type EmissionShape is
      --  All particles will be emitted from a single point.
     (EMISSION_SHAPE_POINT,
      --  Particles will be emitted in the volume of a sphere.
      EMISSION_SHAPE_SPHERE,
      --  Particles will be emitted on the surface of a sphere.
      EMISSION_SHAPE_SPHERE_SURFACE,
      --  Particles will be emitted in the volume of a box.
      EMISSION_SHAPE_BOX,
      --  Particles will be emitted at a position chosen randomly among emission_points. Particle color will
      --  be modulated by emission_colors.
      EMISSION_SHAPE_POINTS,
      --  Particles will be emitted at a position chosen randomly among emission_points. Particle velocity and
      --  rotation will be set based on emission_normals. Particle color will be modulated by emission_colors.
      EMISSION_SHAPE_DIRECTED_POINTS,
      --  Particles will be emitted in a ring or cylinder.
      EMISSION_SHAPE_RING,
      --  Represents the size of the EmissionShape enum.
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

   --  If true, particles are being emitted. emitting can be used to start and stop particles from emitting.
   --  However, if one_shot is true setting emitting to true will not restart the emission cycle until after all
   --  active particles finish processing. You can use the finished signal to be notified once all active
   --  particles finish processing.
   procedure Set_Emitting (Self : Godot.CPUParticles3D.CPUParticles3D; Emitting : Boolean);

   --  Number of particles emitted in one emission cycle.
   procedure Set_Amount (Self : Godot.CPUParticles3D.CPUParticles3D; Amount : Integer);

   --  Amount of time each particle will exist.
   procedure Set_Lifetime (Self : Godot.CPUParticles3D.CPUParticles3D; Secs : Long_Float);

   --  If true, only one emission cycle occurs. If set true during a cycle, emission will stop at the cycle's
   --  end.
   procedure Set_One_Shot (Self : Godot.CPUParticles3D.CPUParticles3D; Enable : Boolean);

   --  Particle system starts as if it had already run for this many seconds.
   procedure Set_Pre_Process_Time (Self : Godot.CPUParticles3D.CPUParticles3D; Secs : Long_Float);

   --  How rapidly particles in an emission cycle are emitted. If greater than 0, there will be a gap in
   --  emissions before the next cycle begins.
   procedure Set_Explosiveness_Ratio (Self : Godot.CPUParticles3D.CPUParticles3D; Ratio : Float);

   --  Emission lifetime randomness ratio.
   procedure Set_Randomness_Ratio (Self : Godot.CPUParticles3D.CPUParticles3D; Ratio : Float);

   --  The AABB that determines the node's region which needs to be visible on screen for the particle system to
   --  be active.
   --  Grow the box if particles suddenly appear/disappear when the node enters/exits the screen. The AABB can be
   --  grown via code or with the Particles -> Generate AABB editor tool.
   procedure Set_Visibility_Aabb (Self : Godot.CPUParticles3D.CPUParticles3D; Aabb_Value : Godot.AABB);

   --  Particle lifetime randomness ratio.
   procedure Set_Lifetime_Randomness (Self : Godot.CPUParticles3D.CPUParticles3D; Random : Long_Float);

   --  If true, particles use the parent node's coordinate space (known as local coordinates). This will cause
   --  particles to move and rotate along the CPUParticles3D node (and its parents) when it is moved or rotated.
   --  If false, particles use global coordinates; they will not move or rotate along the CPUParticles3D node
   --  (and its parents) when it is moved or rotated.
   procedure Set_Use_Local_Coordinates (Self : Godot.CPUParticles3D.CPUParticles3D; Enable : Boolean);

   --  The particle system's frame rate is fixed to a value. For example, changing the value to 2 will make the
   --  particles render at 2 frames per second. Note this does not slow down the particle system itself.
   procedure Set_Fixed_Fps (Self : Godot.CPUParticles3D.CPUParticles3D; Fps : Integer);

   --  If true, results in fractional delta calculation which has a smoother particles display effect.
   procedure Set_Fractional_Delta (Self : Godot.CPUParticles3D.CPUParticles3D; Enable : Boolean);

   --  Particle system's running speed scaling ratio. A value of 0 can be used to pause the particles.
   procedure Set_Speed_Scale (Self : Godot.CPUParticles3D.CPUParticles3D; Scale : Long_Float);

   --  If true, particles are being emitted. emitting can be used to start and stop particles from emitting.
   --  However, if one_shot is true setting emitting to true will not restart the emission cycle until after all
   --  active particles finish processing. You can use the finished signal to be notified once all active
   --  particles finish processing.
   function Is_Emitting (Self : Godot.CPUParticles3D.CPUParticles3D) return Boolean;

   --  Number of particles emitted in one emission cycle.
   function Get_Amount (Self : Godot.CPUParticles3D.CPUParticles3D) return Integer;

   --  Amount of time each particle will exist.
   function Get_Lifetime (Self : Godot.CPUParticles3D.CPUParticles3D) return Long_Float;

   --  If true, only one emission cycle occurs. If set true during a cycle, emission will stop at the cycle's
   --  end.
   function Get_One_Shot (Self : Godot.CPUParticles3D.CPUParticles3D) return Boolean;

   --  Particle system starts as if it had already run for this many seconds.
   function Get_Pre_Process_Time (Self : Godot.CPUParticles3D.CPUParticles3D) return Long_Float;

   --  How rapidly particles in an emission cycle are emitted. If greater than 0, there will be a gap in
   --  emissions before the next cycle begins.
   function Get_Explosiveness_Ratio (Self : Godot.CPUParticles3D.CPUParticles3D) return Float;

   --  Emission lifetime randomness ratio.
   function Get_Randomness_Ratio (Self : Godot.CPUParticles3D.CPUParticles3D) return Float;

   --  The AABB that determines the node's region which needs to be visible on screen for the particle system to
   --  be active.
   --  Grow the box if particles suddenly appear/disappear when the node enters/exits the screen. The AABB can be
   --  grown via code or with the Particles -> Generate AABB editor tool.
   function Get_Visibility_Aabb (Self : Godot.CPUParticles3D.CPUParticles3D) return Godot.AABB;

   --  Particle lifetime randomness ratio.
   function Get_Lifetime_Randomness (Self : Godot.CPUParticles3D.CPUParticles3D) return Long_Float;

   --  If true, particles use the parent node's coordinate space (known as local coordinates). This will cause
   --  particles to move and rotate along the CPUParticles3D node (and its parents) when it is moved or rotated.
   --  If false, particles use global coordinates; they will not move or rotate along the CPUParticles3D node
   --  (and its parents) when it is moved or rotated.
   function Get_Use_Local_Coordinates (Self : Godot.CPUParticles3D.CPUParticles3D) return Boolean;

   --  The particle system's frame rate is fixed to a value. For example, changing the value to 2 will make the
   --  particles render at 2 frames per second. Note this does not slow down the particle system itself.
   function Get_Fixed_Fps (Self : Godot.CPUParticles3D.CPUParticles3D) return Integer;

   --  If true, results in fractional delta calculation which has a smoother particles display effect.
   function Get_Fractional_Delta (Self : Godot.CPUParticles3D.CPUParticles3D) return Boolean;

   --  Particle system's running speed scaling ratio. A value of 0 can be used to pause the particles.
   function Get_Speed_Scale (Self : Godot.CPUParticles3D.CPUParticles3D) return Long_Float;

   --  Particle draw order.
   procedure Set_Draw_Order (Self : Godot.CPUParticles3D.CPUParticles3D; Order : Godot.CPUParticles3D.DrawOrder);

   --  Particle draw order.
   function Get_Draw_Order (Self : Godot.CPUParticles3D.CPUParticles3D) return Godot.CPUParticles3D.DrawOrder;

   --  The Mesh used for each particle. If null, particles will be spheres.
   procedure Set_Mesh (Self : Godot.CPUParticles3D.CPUParticles3D; Mesh_Value : Godot.Mesh.Mesh'Class);

   --  The Mesh used for each particle. If null, particles will be spheres.
   function Get_Mesh (Self : Godot.CPUParticles3D.CPUParticles3D) return Godot.Mesh.Mesh'Class;

   --  If true, particles will use the same seed for every simulation using the seed defined in seed. This is
   --  useful for situations where the visual outcome should be consistent across replays, for example when using
   --  Movie Maker mode.
   procedure Set_Use_Fixed_Seed (Self : Godot.CPUParticles3D.CPUParticles3D; Use_Fixed_Seed : Boolean);

   --  If true, particles will use the same seed for every simulation using the seed defined in seed. This is
   --  useful for situations where the visual outcome should be consistent across replays, for example when using
   --  Movie Maker mode.
   function Get_Use_Fixed_Seed (Self : Godot.CPUParticles3D.CPUParticles3D) return Boolean;

   --  Sets the random seed used by the particle system. Only effective if use_fixed_seed is true.
   procedure Set_Seed (Self : Godot.CPUParticles3D.CPUParticles3D; Seed : Interfaces.Unsigned_32);

   --  Sets the random seed used by the particle system. Only effective if use_fixed_seed is true.
   function Get_Seed (Self : Godot.CPUParticles3D.CPUParticles3D) return Interfaces.Unsigned_32;

   --  Restarts the particle emitter.
   --  If Keep_Seed is true, the current random seed will be preserved. Useful for seeking and playback.
   procedure Restart (Self : Godot.CPUParticles3D.CPUParticles3D; Keep_Seed : Boolean := False);

   --  Requests the particles to process for extra process time during a single frame.
   --  Process_Time defines the time that the particles will process while emitting is on. Process_Time_Residual
   --  defines the time that particles will process with emitting turned off for the simulation. When combined
   --  with speed_scale set to 0.0, this is useful to be able to seek a particle system timeline.
   procedure Request_Particles_Process
     (Self                  : Godot.CPUParticles3D.CPUParticles3D;
      Process_Time          : Float;
      Process_Time_Residual : Float := 0.0);

   --  Returns the axis-aligned bounding box that contains all the particles that are active in the current
   --  frame.
   function Capture_Aabb (Self : Godot.CPUParticles3D.CPUParticles3D) return Godot.AABB;

   --  Unit vector specifying the particles' emission direction.
   procedure Set_Direction (Self : Godot.CPUParticles3D.CPUParticles3D; Direction : Godot.Vector3);

   --  Unit vector specifying the particles' emission direction.
   function Get_Direction (Self : Godot.CPUParticles3D.CPUParticles3D) return Godot.Vector3;

   --  Each particle's initial direction range from +spread to -spread degrees. Applied to X/Z plane and Y/Z
   --  planes.
   procedure Set_Spread (Self : Godot.CPUParticles3D.CPUParticles3D; Degrees : Float);

   --  Each particle's initial direction range from +spread to -spread degrees. Applied to X/Z plane and Y/Z
   --  planes.
   function Get_Spread (Self : Godot.CPUParticles3D.CPUParticles3D) return Float;

   --  Amount of spread in Y/Z plane. A value of 1 restricts particles to X/Z plane.
   procedure Set_Flatness (Self : Godot.CPUParticles3D.CPUParticles3D; Amount : Float);

   --  Amount of spread in Y/Z plane. A value of 1 restricts particles to X/Z plane.
   function Get_Flatness (Self : Godot.CPUParticles3D.CPUParticles3D) return Float;

   --  Sets the minimum value for the given parameter.
   procedure Set_Param_Min
     (Self  : Godot.CPUParticles3D.CPUParticles3D;
      Param : Godot.CPUParticles3D.Parameter;
      Value : Float);

   --  Returns the minimum value range for the given parameter.
   function Get_Param_Min
     (Self  : Godot.CPUParticles3D.CPUParticles3D;
      Param : Godot.CPUParticles3D.Parameter) return Float;

   --  Sets the maximum value for the given parameter.
   procedure Set_Param_Max
     (Self  : Godot.CPUParticles3D.CPUParticles3D;
      Param : Godot.CPUParticles3D.Parameter;
      Value : Float);

   --  Returns the maximum value range for the given parameter.
   function Get_Param_Max
     (Self  : Godot.CPUParticles3D.CPUParticles3D;
      Param : Godot.CPUParticles3D.Parameter) return Float;

   --  Sets the Curve of the parameter specified by Parameter. Should be a unit Curve.
   procedure Set_Param_Curve
     (Self        : Godot.CPUParticles3D.CPUParticles3D;
      Param       : Godot.CPUParticles3D.Parameter;
      Curve_Value : Godot.Curve.Curve'Class);

   --  Returns the Curve of the parameter specified by Parameter.
   function Get_Param_Curve
     (Self  : Godot.CPUParticles3D.CPUParticles3D;
      Param : Godot.CPUParticles3D.Parameter) return Godot.Curve.Curve'Class;

   --  Each particle's initial color.
   --  Note: color multiplies the particle mesh's vertex colors. To have a visible effect on a BaseMaterial3D,
   --  BaseMaterial3D.vertex_color_use_as_albedo must be true. For a ShaderMaterial, ALBEDO *= COLOR.rgb; must be
   --  inserted in the shader's fragment() function. Otherwise, color will have no visible effect.
   procedure Set_Color (Self : Godot.CPUParticles3D.CPUParticles3D; Color_Value : Godot.Color);

   --  Each particle's initial color.
   --  Note: color multiplies the particle mesh's vertex colors. To have a visible effect on a BaseMaterial3D,
   --  BaseMaterial3D.vertex_color_use_as_albedo must be true. For a ShaderMaterial, ALBEDO *= COLOR.rgb; must be
   --  inserted in the shader's fragment() function. Otherwise, color will have no visible effect.
   function Get_Color (Self : Godot.CPUParticles3D.CPUParticles3D) return Godot.Color;

   --  Each particle's color will vary along this Gradient over its lifetime (multiplied with color).
   --  Note: color_ramp multiplies the particle mesh's vertex colors. To have a visible effect on a
   --  BaseMaterial3D, BaseMaterial3D.vertex_color_use_as_albedo must be true. For a ShaderMaterial, ALBEDO *=
   --  COLOR.rgb; must be inserted in the shader's fragment() function. Otherwise, color_ramp will have no
   --  visible effect.
   procedure Set_Color_Ramp (Self : Godot.CPUParticles3D.CPUParticles3D; Ramp : Godot.Gradient.Gradient'Class);

   --  Each particle's color will vary along this Gradient over its lifetime (multiplied with color).
   --  Note: color_ramp multiplies the particle mesh's vertex colors. To have a visible effect on a
   --  BaseMaterial3D, BaseMaterial3D.vertex_color_use_as_albedo must be true. For a ShaderMaterial, ALBEDO *=
   --  COLOR.rgb; must be inserted in the shader's fragment() function. Otherwise, color_ramp will have no
   --  visible effect.
   function Get_Color_Ramp (Self : Godot.CPUParticles3D.CPUParticles3D) return Godot.Gradient.Gradient'Class;

   --  Each particle's initial color will vary along this Gradient (multiplied with color).
   --  Note: color_initial_ramp multiplies the particle mesh's vertex colors. To have a visible effect on a
   --  BaseMaterial3D, BaseMaterial3D.vertex_color_use_as_albedo must be true. For a ShaderMaterial, ALBEDO *=
   --  COLOR.rgb; must be inserted in the shader's fragment() function. Otherwise, color_initial_ramp will have
   --  no visible effect.
   procedure Set_Color_Initial_Ramp
     (Self : Godot.CPUParticles3D.CPUParticles3D;
      Ramp : Godot.Gradient.Gradient'Class);

   --  Each particle's initial color will vary along this Gradient (multiplied with color).
   --  Note: color_initial_ramp multiplies the particle mesh's vertex colors. To have a visible effect on a
   --  BaseMaterial3D, BaseMaterial3D.vertex_color_use_as_albedo must be true. For a ShaderMaterial, ALBEDO *=
   --  COLOR.rgb; must be inserted in the shader's fragment() function. Otherwise, color_initial_ramp will have
   --  no visible effect.
   function Get_Color_Initial_Ramp (Self : Godot.CPUParticles3D.CPUParticles3D) return Godot.Gradient.Gradient'Class;

   --  Enables or disables the given particle flag.
   procedure Set_Particle_Flag
     (Self          : Godot.CPUParticles3D.CPUParticles3D;
      Particle_Flag : Godot.CPUParticles3D.ParticleFlags;
      Enable        : Boolean);

   --  Returns the enabled state of the given particle flag.
   function Get_Particle_Flag
     (Self          : Godot.CPUParticles3D.CPUParticles3D;
      Particle_Flag : Godot.CPUParticles3D.ParticleFlags) return Boolean;

   --  Particles will be emitted inside this region.
   procedure Set_Emission_Shape
     (Self  : Godot.CPUParticles3D.CPUParticles3D;
      Shape : Godot.CPUParticles3D.EmissionShape);

   --  Particles will be emitted inside this region.
   function Get_Emission_Shape (Self : Godot.CPUParticles3D.CPUParticles3D) return Godot.CPUParticles3D.EmissionShape;

   --  The sphere's radius if EmissionShape is set to EMISSION_SHAPE_SPHERE.
   procedure Set_Emission_Sphere_Radius (Self : Godot.CPUParticles3D.CPUParticles3D; Radius : Float);

   --  The sphere's radius if EmissionShape is set to EMISSION_SHAPE_SPHERE.
   function Get_Emission_Sphere_Radius (Self : Godot.CPUParticles3D.CPUParticles3D) return Float;

   --  The rectangle's extents if emission_shape is set to EMISSION_SHAPE_BOX.
   procedure Set_Emission_Box_Extents (Self : Godot.CPUParticles3D.CPUParticles3D; Extents : Godot.Vector3);

   --  The rectangle's extents if emission_shape is set to EMISSION_SHAPE_BOX.
   function Get_Emission_Box_Extents (Self : Godot.CPUParticles3D.CPUParticles3D) return Godot.Vector3;

   --  Sets the initial positions to spawn particles when using EMISSION_SHAPE_POINTS or
   --  EMISSION_SHAPE_DIRECTED_POINTS.
   procedure Set_Emission_Points (Self : Godot.CPUParticles3D.CPUParticles3D; Array_Value : Godot.PackedVector3Array);

   --  Sets the initial positions to spawn particles when using EMISSION_SHAPE_POINTS or
   --  EMISSION_SHAPE_DIRECTED_POINTS.
   function Get_Emission_Points (Self : Godot.CPUParticles3D.CPUParticles3D) return Godot.PackedVector3Array;

   --  Sets the direction the particles will be emitted in when using EMISSION_SHAPE_DIRECTED_POINTS.
   procedure Set_Emission_Normals
     (Self        : Godot.CPUParticles3D.CPUParticles3D;
      Array_Value : Godot.PackedVector3Array);

   --  Sets the direction the particles will be emitted in when using EMISSION_SHAPE_DIRECTED_POINTS.
   function Get_Emission_Normals (Self : Godot.CPUParticles3D.CPUParticles3D) return Godot.PackedVector3Array;

   --  Sets the Colors to modulate particles by when using EMISSION_SHAPE_POINTS or
   --  EMISSION_SHAPE_DIRECTED_POINTS.
   --  Note: emission_colors multiplies the particle mesh's vertex colors. To have a visible effect on a
   --  BaseMaterial3D, BaseMaterial3D.vertex_color_use_as_albedo must be true. For a ShaderMaterial, ALBEDO *=
   --  COLOR.rgb; must be inserted in the shader's fragment() function. Otherwise, emission_colors will have no
   --  visible effect.
   procedure Set_Emission_Colors (Self : Godot.CPUParticles3D.CPUParticles3D; Array_Value : Godot.PackedColorArray);

   --  Sets the Colors to modulate particles by when using EMISSION_SHAPE_POINTS or
   --  EMISSION_SHAPE_DIRECTED_POINTS.
   --  Note: emission_colors multiplies the particle mesh's vertex colors. To have a visible effect on a
   --  BaseMaterial3D, BaseMaterial3D.vertex_color_use_as_albedo must be true. For a ShaderMaterial, ALBEDO *=
   --  COLOR.rgb; must be inserted in the shader's fragment() function. Otherwise, emission_colors will have no
   --  visible effect.
   function Get_Emission_Colors (Self : Godot.CPUParticles3D.CPUParticles3D) return Godot.PackedColorArray;

   --  The axis of the ring when using the emitter EMISSION_SHAPE_RING.
   procedure Set_Emission_Ring_Axis (Self : Godot.CPUParticles3D.CPUParticles3D; Axis : Godot.Vector3);

   --  The axis of the ring when using the emitter EMISSION_SHAPE_RING.
   function Get_Emission_Ring_Axis (Self : Godot.CPUParticles3D.CPUParticles3D) return Godot.Vector3;

   --  The height of the ring when using the emitter EMISSION_SHAPE_RING.
   procedure Set_Emission_Ring_Height (Self : Godot.CPUParticles3D.CPUParticles3D; Height : Float);

   --  The height of the ring when using the emitter EMISSION_SHAPE_RING.
   function Get_Emission_Ring_Height (Self : Godot.CPUParticles3D.CPUParticles3D) return Float;

   --  The radius of the ring when using the emitter EMISSION_SHAPE_RING.
   procedure Set_Emission_Ring_Radius (Self : Godot.CPUParticles3D.CPUParticles3D; Radius : Float);

   --  The radius of the ring when using the emitter EMISSION_SHAPE_RING.
   function Get_Emission_Ring_Radius (Self : Godot.CPUParticles3D.CPUParticles3D) return Float;

   --  The inner radius of the ring when using the emitter EMISSION_SHAPE_RING.
   procedure Set_Emission_Ring_Inner_Radius (Self : Godot.CPUParticles3D.CPUParticles3D; Inner_Radius : Float);

   --  The inner radius of the ring when using the emitter EMISSION_SHAPE_RING.
   function Get_Emission_Ring_Inner_Radius (Self : Godot.CPUParticles3D.CPUParticles3D) return Float;

   --  The angle of the cone when using the emitter EMISSION_SHAPE_RING. The default angle of 90 degrees results
   --  in a ring, while an angle of 0 degrees results in a cone. Intermediate values will result in a ring where
   --  one end is larger than the other.
   --  Note: Depending on emission_ring_height, the angle may be clamped if the ring's end is reached to form a
   --  perfect cone.
   procedure Set_Emission_Ring_Cone_Angle (Self : Godot.CPUParticles3D.CPUParticles3D; Cone_Angle : Float);

   --  The angle of the cone when using the emitter EMISSION_SHAPE_RING. The default angle of 90 degrees results
   --  in a ring, while an angle of 0 degrees results in a cone. Intermediate values will result in a ring where
   --  one end is larger than the other.
   --  Note: Depending on emission_ring_height, the angle may be clamped if the ring's end is reached to form a
   --  perfect cone.
   function Get_Emission_Ring_Cone_Angle (Self : Godot.CPUParticles3D.CPUParticles3D) return Float;

   --  Gravity applied to every particle.
   function Get_Gravity (Self : Godot.CPUParticles3D.CPUParticles3D) return Godot.Vector3;

   --  Gravity applied to every particle.
   procedure Set_Gravity (Self : Godot.CPUParticles3D.CPUParticles3D; Accel_Vec : Godot.Vector3);

   --  If set to true, three different scale curves can be specified, one per scale axis.
   function Get_Split_Scale (Self : Godot.CPUParticles3D.CPUParticles3D) return Boolean;

   --  If set to true, three different scale curves can be specified, one per scale axis.
   procedure Set_Split_Scale (Self : Godot.CPUParticles3D.CPUParticles3D; Split_Scale : Boolean);

   --  Curve for the scale over life, along the x axis.
   function Get_Scale_Curve_X (Self : Godot.CPUParticles3D.CPUParticles3D) return Godot.Curve.Curve'Class;

   --  Curve for the scale over life, along the x axis.
   procedure Set_Scale_Curve_X (Self : Godot.CPUParticles3D.CPUParticles3D; Scale_Curve : Godot.Curve.Curve'Class);

   --  Curve for the scale over life, along the y axis.
   function Get_Scale_Curve_Y (Self : Godot.CPUParticles3D.CPUParticles3D) return Godot.Curve.Curve'Class;

   --  Curve for the scale over life, along the y axis.
   procedure Set_Scale_Curve_Y (Self : Godot.CPUParticles3D.CPUParticles3D; Scale_Curve : Godot.Curve.Curve'Class);

   --  Curve for the scale over life, along the z axis.
   function Get_Scale_Curve_Z (Self : Godot.CPUParticles3D.CPUParticles3D) return Godot.Curve.Curve'Class;

   --  Curve for the scale over life, along the z axis.
   procedure Set_Scale_Curve_Z (Self : Godot.CPUParticles3D.CPUParticles3D; Scale_Curve : Godot.Curve.Curve'Class);

   --  Sets this node's properties to match a given GPUParticles3D node with an assigned ParticleProcessMaterial.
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
      Get_Aabb :
        access function
          (Self : in out Extended)
          return Godot.AABB := null;
      --  Called on each idle frame, prior to rendering, and after physics ticks have been processed.
      --  Delta_Value is the time between frames in seconds. (Godot's _process; in full: Godot.Node.Extension)
      Process :
        access procedure
          (Self        : in out Extended;
           Delta_Value : Long_Float) := null;
      --  Called once on each physics tick, and allows Nodes to synchronize their logic with physics ticks.
      --  Delta_Value is the logical time between physics ticks in seconds and is equal to Engine.time_scale /
      --  Engine.physics_ticks_per_second. (Godot's _physics_process; in full: Godot.Node.Extension)
      Physics_Process :
        access procedure
          (Self        : in out Extended;
           Delta_Value : Long_Float) := null;
      --  Called when the node enters the SceneTree (e.g. upon instantiating, scene changing, or after calling
      --  Add_Child in a script). If the node has children, its Enter_Tree callback will be called first, and
      --  then that of the children. (Godot's _enter_tree; in full: Godot.Node.Extension)
      Enter_Tree :
        access procedure
          (Self : in out Extended) := null;
      --  Called when the node is about to leave the SceneTree (e.g. upon freeing, scene changing, or after
      --  calling Remove_Child in a script). If the node has children, its Exit_Tree callback will be called
      --  last, after all its children have left the tree. (Godot's _exit_tree; in full: Godot.Node.Extension)
      Exit_Tree :
        access procedure
          (Self : in out Extended) := null;
      --  Called when the node is "ready", i.e. when both the node and its children have entered the scene
      --  tree. If the node has children, their Ready callbacks get triggered first, and the parent node will
      --  receive the ready notification afterwards. (Godot's _ready; in full: Godot.Node.Extension)
      Ready :
        access procedure
          (Self : in out Extended) := null;
      --  The elements in the array returned from this method are displayed as warnings in the Scene dock if
      --  the script that overrides it is a tool script. (Godot's _get_configuration_warnings; in full:
      --  Godot.Node.Extension)
      Get_Configuration_Warnings :
        access function
          (Self : in out Extended)
          return Godot.PackedStringArray := null;
      --  The elements in the array returned from this method are displayed as warnings in the Scene dock if
      --  the script that overrides it is a tool script, and accessibility warnings are enabled in the editor
      --  settings. (Godot's _get_accessibility_configuration_warnings; in full: Godot.Node.Extension)
      Get_Accessibility_Configuration_Warnings :
        access function
          (Self : in out Extended)
          return Godot.PackedStringArray := null;
      --  Called when there is an input event. The input event propagates up through the node tree until a
      --  node consumes it. (Godot's _input; in full: Godot.Node.Extension)
      Input :
        access procedure
          (Self  : in out Extended;
           Event : Godot.InputEvent.InputEvent'Class) := null;
      --  Called when an InputEventKey, InputEventShortcut, or InputEventJoypadButton hasn't been consumed by
      --  Input or any GUI Control item. It is called before Unhandled_Key_Input and Unhandled_Input. The
      --  input event propagates up through the node tree until a node consumes it. (Godot's _shortcut_input;
      --  in full: Godot.Node.Extension)
      Shortcut_Input :
        access procedure
          (Self  : in out Extended;
           Event : Godot.InputEvent.InputEvent'Class) := null;
      --  Called when an InputEvent hasn't been consumed by Input or any GUI Control item. It is called after
      --  Shortcut_Input and after Unhandled_Key_Input. The input event propagates up through the node tree
      --  until a node consumes it. (Godot's _unhandled_input; in full: Godot.Node.Extension)
      Unhandled_Input :
        access procedure
          (Self  : in out Extended;
           Event : Godot.InputEvent.InputEvent'Class) := null;
      --  Called when an InputEventKey hasn't been consumed by Input or any GUI Control item. It is called
      --  after Shortcut_Input but before Unhandled_Input. The input event propagates up through the node tree
      --  until a node consumes it. (Godot's _unhandled_key_input; in full: Godot.Node.Extension)
      Unhandled_Key_Input :
        access procedure
          (Self  : in out Extended;
           Event : Godot.InputEvent.InputEvent'Class) := null;
      --  Called during accessibility information updates to determine the currently focused sub-element,
      --  should return a sub-element RID or the value returned by Get_Accessibility_Element. (Godot's
      --  _get_focused_accessibility_element; in full: Godot.Node.Extension)
      Get_Focused_Accessibility_Element :
        access function
          (Self : in out Extended)
          return Godot.RID := null;
   package Extension is

      package Shared is new Godot.Classes
        (Extended, Name, "CPUParticles3D", Runs_In_Editor, Notification, Is_Abstract, Is_Virtual, Icon, Image,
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

end Godot.CPUParticles3D;
