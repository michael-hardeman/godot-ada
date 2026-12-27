--  GENERATED from extension_api.json by tools/generate.py. DO NOT EDIT.
--  Regenerate with: make generate

with Godot.Callables;
with Godot.Classes;
with Godot.Global_Scope;
with Godot.Material;
with Godot.Properties;
with Godot.Signals;
limited with Godot.Shader;
limited with Godot.Texture2D;

package Godot.ParticleProcessMaterial is

   --  Holds a particle configuration for GPUParticles2D or GPUParticles3D nodes.
   --
   --  ParticleProcessMaterial defines particle properties and behavior. It is used in the process_material of
   --  the GPUParticles2D and GPUParticles3D nodes. Some of this material's properties are applied to each
   --  particle when emitted, while others can have a CurveTexture or a GradientTexture1D applied to vary
   --  numerical or color values over the lifetime of the particle.
   type ParticleProcessMaterial is new Godot.Material.Material with null record;

   type Parameter is
      --  Use with Set_Param_Min, Set_Param_Max, and Set_Param_Texture to set initial velocity properties.
     (PARAM_INITIAL_LINEAR_VELOCITY,
      --  Use with Set_Param_Min, Set_Param_Max, and Set_Param_Texture to set angular velocity properties.
      PARAM_ANGULAR_VELOCITY,
      --  Use with Set_Param_Min, Set_Param_Max, and Set_Param_Texture to set orbital velocity properties.
      PARAM_ORBIT_VELOCITY,
      --  Use with Set_Param_Min, Set_Param_Max, and Set_Param_Texture to set linear acceleration properties.
      PARAM_LINEAR_ACCEL,
      --  Use with Set_Param_Min, Set_Param_Max, and Set_Param_Texture to set radial acceleration properties.
      PARAM_RADIAL_ACCEL,
      --  Use with Set_Param_Min, Set_Param_Max, and Set_Param_Texture to set tangential acceleration
      --  properties.
      PARAM_TANGENTIAL_ACCEL,
      --  Use with Set_Param_Min, Set_Param_Max, and Set_Param_Texture to set damping properties.
      PARAM_DAMPING,
      --  Use with Set_Param_Min, Set_Param_Max, and Set_Param_Texture to set angle properties.
      PARAM_ANGLE,
      --  Use with Set_Param_Min, Set_Param_Max, and Set_Param_Texture to set scale properties.
      PARAM_SCALE,
      --  Use with Set_Param_Min, Set_Param_Max, and Set_Param_Texture to set hue variation properties.
      PARAM_HUE_VARIATION,
      --  Use with Set_Param_Min, Set_Param_Max, and Set_Param_Texture to set animation speed properties.
      PARAM_ANIM_SPEED,
      --  Use with Set_Param_Min, Set_Param_Max, and Set_Param_Texture to set animation offset properties.
      PARAM_ANIM_OFFSET,
      --  Use with Set_Param_Texture to set the turbulence influence over the particles life time.
      PARAM_TURB_INFLUENCE_OVER_LIFE,
      --  Use with Set_Param_Min and Set_Param_Max to set the turbulence minimum und maximum influence on each
      --  particles velocity.
      PARAM_TURB_VEL_INFLUENCE,
      --  Use with Set_Param_Min and Set_Param_Max to set the turbulence minimum and maximum displacement of
      --  the particles spawn position.
      PARAM_TURB_INIT_DISPLACEMENT,
      --  Use with Set_Param_Min, Set_Param_Max, and Set_Param_Texture to set radial velocity properties.
      PARAM_RADIAL_VELOCITY,
      --  Use with Set_Param_Min, Set_Param_Max, and Set_Param_Texture to set directional velocity properties.
      PARAM_DIRECTIONAL_VELOCITY,
      --  Use with Set_Param_Min, Set_Param_Max, and Set_Param_Texture to set scale over velocity properties.
      PARAM_SCALE_OVER_VELOCITY,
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
      PARAM_TURB_INFLUENCE_OVER_LIFE => 12,
      PARAM_TURB_VEL_INFLUENCE => 13,
      PARAM_TURB_INIT_DISPLACEMENT => 14,
      PARAM_RADIAL_VELOCITY => 15,
      PARAM_DIRECTIONAL_VELOCITY => 16,
      PARAM_SCALE_OVER_VELOCITY => 17,
      PARAM_MAX => 18);
   for Parameter'Size use 64;

   type ParticleFlags is
      --  Use with Set_Particle_Flag to set particle_flag_align_y.
     (PARTICLE_FLAG_ALIGN_Y_TO_VELOCITY,
      --  Use with Set_Particle_Flag to set particle_flag_rotate_y.
      PARTICLE_FLAG_ROTATE_Y,
      --  Use with Set_Particle_Flag to set particle_flag_disable_z.
      PARTICLE_FLAG_DISABLE_Z,
      --  Use with Set_Particle_Flag to set particle_flag_damping_as_friction.
      PARTICLE_FLAG_DAMPING_AS_FRICTION,
      --  Use with Set_Particle_Flag to set particle_flag_inherit_emitter_scale.
      PARTICLE_FLAG_INHERIT_EMITTER_SCALE,
      --  Use with Set_Particle_Flag to set particle_flag_preserve_color.
      PARTICLE_FLAG_PRESERVE_COLOR,
      --  Represents the size of the ParticleFlags enum.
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
      --  All particles will be emitted from a single point.
     (EMISSION_SHAPE_POINT,
      --  Particles will be emitted in the volume of a sphere.
      EMISSION_SHAPE_SPHERE,
      --  Particles will be emitted on the surface of a sphere.
      EMISSION_SHAPE_SPHERE_SURFACE,
      --  Particles will be emitted in the volume of a box.
      EMISSION_SHAPE_BOX,
      --  Particles will be emitted at a position determined by sampling a random point on the
      --  emission_point_texture. Particle color will be modulated by emission_color_texture.
      EMISSION_SHAPE_POINTS,
      --  Particles will be emitted at a position determined by sampling a random point on the
      --  emission_point_texture. Particle velocity and rotation will be set based on emission_normal_texture.
      --  Particle color will be modulated by emission_color_texture.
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

   type SubEmitterMode is
      --  The subemitter is disabled.
     (SUB_EMITTER_DISABLED,
      --  The submitter is emitted on the constant interval defined by sub_emitter_frequency.
      SUB_EMITTER_CONSTANT,
      --  The subemitter is emitted at the end of the particle's lifetime.
      SUB_EMITTER_AT_END,
      --  The subemitter is emitted when the particle collides.
      SUB_EMITTER_AT_COLLISION,
      --  The subemitter is emitted when the particle spawns.
      SUB_EMITTER_AT_START,
      --  Represents the size of the SubEmitterMode enum.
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
      --  No collision for particles. Particles will go through GPUParticlesCollision3D nodes.
     (COLLISION_DISABLED,
      --  RigidBody3D-style collision for particles using GPUParticlesCollision3D nodes.
      COLLISION_RIGID,
      --  Hide particles instantly when colliding with a GPUParticlesCollision3D node. This can be combined
      --  with a subemitter that uses the COLLISION_RIGID collision mode to "replace" the parent particle with
      --  the subemitter on impact.
      COLLISION_HIDE_ON_CONTACT,
      --  Represents the size of the CollisionMode enum.
      COLLISION_MAX);
   for CollisionMode use
     (COLLISION_DISABLED => 0,
      COLLISION_RIGID => 1,
      COLLISION_HIDE_ON_CONTACT => 2,
      COLLISION_MAX => 3);
   for CollisionMode'Size use 64;

   --  A new ParticleProcessMaterial, like ParticleProcessMaterial.new () in GDScript.
   function Create return ParticleProcessMaterial'Class;

   --  Unit vector specifying the particles' emission direction.
   procedure Set_Direction (Self : Godot.ParticleProcessMaterial.ParticleProcessMaterial; Degrees : Godot.Vector3);

   --  Unit vector specifying the particles' emission direction.
   function Get_Direction (Self : Godot.ParticleProcessMaterial.ParticleProcessMaterial) return Godot.Vector3;

   --  Percentage of the velocity of the respective GPUParticles2D or GPUParticles3D inherited by each particle
   --  when spawning.
   procedure Set_Inherit_Velocity_Ratio
     (Self  : Godot.ParticleProcessMaterial.ParticleProcessMaterial;
      Ratio : Long_Float);

   --  Percentage of the velocity of the respective GPUParticles2D or GPUParticles3D inherited by each particle
   --  when spawning.
   function Get_Inherit_Velocity_Ratio
     (Self : Godot.ParticleProcessMaterial.ParticleProcessMaterial) return Long_Float;

   --  Each particle's initial direction range from +spread to -spread degrees.
   procedure Set_Spread (Self : Godot.ParticleProcessMaterial.ParticleProcessMaterial; Degrees : Float);

   --  Each particle's initial direction range from +spread to -spread degrees.
   function Get_Spread (Self : Godot.ParticleProcessMaterial.ParticleProcessMaterial) return Float;

   --  Amount of spread along the Y axis.
   procedure Set_Flatness (Self : Godot.ParticleProcessMaterial.ParticleProcessMaterial; Amount : Float);

   --  Amount of spread along the Y axis.
   function Get_Flatness (Self : Godot.ParticleProcessMaterial.ParticleProcessMaterial) return Float;

   --  Sets the minimum and maximum values of the given Param.
   --  The x component of the argument vector corresponds to minimum and the y component corresponds to maximum.
   procedure Set_Param
     (Self  : Godot.ParticleProcessMaterial.ParticleProcessMaterial;
      Param : Godot.ParticleProcessMaterial.Parameter;
      Value : Godot.Vector2);

   --  Returns the minimum and maximum values of the given Param as a vector.
   --  The x component of the returned vector corresponds to minimum and the y component corresponds to maximum.
   function Get_Param
     (Self  : Godot.ParticleProcessMaterial.ParticleProcessMaterial;
      Param : Godot.ParticleProcessMaterial.Parameter) return Godot.Vector2;

   --  Sets the minimum value range for the given parameter.
   procedure Set_Param_Min
     (Self  : Godot.ParticleProcessMaterial.ParticleProcessMaterial;
      Param : Godot.ParticleProcessMaterial.Parameter;
      Value : Float);

   --  Returns the minimum value range for the given parameter.
   function Get_Param_Min
     (Self  : Godot.ParticleProcessMaterial.ParticleProcessMaterial;
      Param : Godot.ParticleProcessMaterial.Parameter) return Float;

   --  Sets the maximum value range for the given parameter.
   procedure Set_Param_Max
     (Self  : Godot.ParticleProcessMaterial.ParticleProcessMaterial;
      Param : Godot.ParticleProcessMaterial.Parameter;
      Value : Float);

   --  Returns the maximum value range for the given parameter.
   function Get_Param_Max
     (Self  : Godot.ParticleProcessMaterial.ParticleProcessMaterial;
      Param : Godot.ParticleProcessMaterial.Parameter) return Float;

   --  Sets the Texture2D for the specified Parameter.
   procedure Set_Param_Texture
     (Self    : Godot.ParticleProcessMaterial.ParticleProcessMaterial;
      Param   : Godot.ParticleProcessMaterial.Parameter;
      Texture : Godot.Texture2D.Texture2D'Class);

   --  Returns the Texture2D used by the specified parameter.
   function Get_Param_Texture
     (Self  : Godot.ParticleProcessMaterial.ParticleProcessMaterial;
      Param : Godot.ParticleProcessMaterial.Parameter) return Godot.Texture2D.Texture2D'Class;

   --  Each particle's initial color. If the GPUParticles2D's texture is defined, it will be multiplied by this
   --  color.
   --  Note: color multiplies the particle mesh's vertex colors. To have a visible effect on a BaseMaterial3D,
   --  BaseMaterial3D.vertex_color_use_as_albedo must be true. For a ShaderMaterial, ALBEDO *= COLOR.rgb; must be
   --  inserted in the shader's fragment() function. Otherwise, color will have no visible effect.
   procedure Set_Color (Self : Godot.ParticleProcessMaterial.ParticleProcessMaterial; Color_Value : Godot.Color);

   --  Each particle's initial color. If the GPUParticles2D's texture is defined, it will be multiplied by this
   --  color.
   --  Note: color multiplies the particle mesh's vertex colors. To have a visible effect on a BaseMaterial3D,
   --  BaseMaterial3D.vertex_color_use_as_albedo must be true. For a ShaderMaterial, ALBEDO *= COLOR.rgb; must be
   --  inserted in the shader's fragment() function. Otherwise, color will have no visible effect.
   function Get_Color (Self : Godot.ParticleProcessMaterial.ParticleProcessMaterial) return Godot.Color;

   --  Enable the usage of scale_3d_min and scale_3d_max.
   procedure Set_Use_Scale_3d
     (Self           : Godot.ParticleProcessMaterial.ParticleProcessMaterial;
      Using_Scale_3d : Boolean);

   --  Enable the usage of scale_3d_min and scale_3d_max.
   function Is_Using_Scale_3d (Self : Godot.ParticleProcessMaterial.ParticleProcessMaterial) return Boolean;

   --  The minimum value of the random scale vector for each particle.
   --  Works only if use_scale_3d is enabled.
   procedure Set_Scale_3d_Min
     (Self         : Godot.ParticleProcessMaterial.ParticleProcessMaterial;
      Scale_3d_Min : Godot.Vector3);

   --  The minimum value of the random scale vector for each particle.
   --  Works only if use_scale_3d is enabled.
   function Get_Scale_3d_Min (Self : Godot.ParticleProcessMaterial.ParticleProcessMaterial) return Godot.Vector3;

   --  The maximum value of the random scale vector for each particle.
   --  Works only if use_scale_3d is enabled.
   procedure Set_Scale_3d_Max
     (Self         : Godot.ParticleProcessMaterial.ParticleProcessMaterial;
      Scale_3d_Max : Godot.Vector3);

   --  The maximum value of the random scale vector for each particle.
   --  Works only if use_scale_3d is enabled.
   function Get_Scale_3d_Max (Self : Godot.ParticleProcessMaterial.ParticleProcessMaterial) return Godot.Vector3;

   --  Enable the usage of rotation_3d_min and rotation_3d_max.
   procedure Set_Use_Rotation_3d
     (Self              : Godot.ParticleProcessMaterial.ParticleProcessMaterial;
      Using_Rotation_3d : Boolean);

   --  Enable the usage of rotation_3d_min and rotation_3d_max.
   function Is_Using_Rotation_3d (Self : Godot.ParticleProcessMaterial.ParticleProcessMaterial) return Boolean;

   --  The minimum 3D orientation, in degrees. Works only in 3D and if use_rotation_3d is enabled.
   procedure Set_Rotation_3d_Min
     (Self            : Godot.ParticleProcessMaterial.ParticleProcessMaterial;
      Rotation_3d_Min : Godot.Vector3);

   --  The minimum 3D orientation, in degrees. Works only in 3D and if use_rotation_3d is enabled.
   function Get_Rotation_3d_Min (Self : Godot.ParticleProcessMaterial.ParticleProcessMaterial) return Godot.Vector3;

   --  The maximum 3D orientation, in degrees. Works only in 3D and if use_rotation_3d is enabled.
   procedure Set_Rotation_3d_Max
     (Self            : Godot.ParticleProcessMaterial.ParticleProcessMaterial;
      Rotation_3d_Max : Godot.Vector3);

   --  The maximum 3D orientation, in degrees. Works only in 3D and if use_rotation_3d is enabled.
   function Get_Rotation_3d_Max (Self : Godot.ParticleProcessMaterial.ParticleProcessMaterial) return Godot.Vector3;

   --  Each particle's color will vary along this GradientTexture1D over its lifetime (multiplied with color).
   --  Note: color_ramp multiplies the particle mesh's vertex colors. To have a visible effect on a
   --  BaseMaterial3D, BaseMaterial3D.vertex_color_use_as_albedo must be true. For a ShaderMaterial, ALBEDO *=
   --  COLOR.rgb; must be inserted in the shader's fragment() function. Otherwise, color_ramp will have no
   --  visible effect.
   procedure Set_Color_Ramp
     (Self : Godot.ParticleProcessMaterial.ParticleProcessMaterial;
      Ramp : Godot.Texture2D.Texture2D'Class);

   --  Each particle's color will vary along this GradientTexture1D over its lifetime (multiplied with color).
   --  Note: color_ramp multiplies the particle mesh's vertex colors. To have a visible effect on a
   --  BaseMaterial3D, BaseMaterial3D.vertex_color_use_as_albedo must be true. For a ShaderMaterial, ALBEDO *=
   --  COLOR.rgb; must be inserted in the shader's fragment() function. Otherwise, color_ramp will have no
   --  visible effect.
   function Get_Color_Ramp
     (Self : Godot.ParticleProcessMaterial.ParticleProcessMaterial) return Godot.Texture2D.Texture2D'Class;

   --  The alpha value of each particle's color will be multiplied by this CurveTexture over its lifetime.
   --  Note: alpha_curve multiplies the particle mesh's vertex colors. To have a visible effect on a
   --  BaseMaterial3D, BaseMaterial3D.vertex_color_use_as_albedo must be true. For a ShaderMaterial, ALPHA *=
   --  COLOR.a; must be inserted in the shader's fragment() function. Otherwise, alpha_curve will have no visible
   --  effect.
   procedure Set_Alpha_Curve
     (Self  : Godot.ParticleProcessMaterial.ParticleProcessMaterial;
      Curve : Godot.Texture2D.Texture2D'Class);

   --  The alpha value of each particle's color will be multiplied by this CurveTexture over its lifetime.
   --  Note: alpha_curve multiplies the particle mesh's vertex colors. To have a visible effect on a
   --  BaseMaterial3D, BaseMaterial3D.vertex_color_use_as_albedo must be true. For a ShaderMaterial, ALPHA *=
   --  COLOR.a; must be inserted in the shader's fragment() function. Otherwise, alpha_curve will have no visible
   --  effect.
   function Get_Alpha_Curve
     (Self : Godot.ParticleProcessMaterial.ParticleProcessMaterial) return Godot.Texture2D.Texture2D'Class;

   --  Each particle's color will be multiplied by this CurveTexture over its lifetime.
   --  Note: emission_curve multiplies the particle mesh's vertex colors. To have a visible effect on a
   --  BaseMaterial3D, BaseMaterial3D.vertex_color_use_as_albedo must be true. For a ShaderMaterial, ALBEDO *=
   --  COLOR.rgb; must be inserted in the shader's fragment() function. Otherwise, emission_curve will have no
   --  visible effect.
   procedure Set_Emission_Curve
     (Self  : Godot.ParticleProcessMaterial.ParticleProcessMaterial;
      Curve : Godot.Texture2D.Texture2D'Class);

   --  Each particle's color will be multiplied by this CurveTexture over its lifetime.
   --  Note: emission_curve multiplies the particle mesh's vertex colors. To have a visible effect on a
   --  BaseMaterial3D, BaseMaterial3D.vertex_color_use_as_albedo must be true. For a ShaderMaterial, ALBEDO *=
   --  COLOR.rgb; must be inserted in the shader's fragment() function. Otherwise, emission_curve will have no
   --  visible effect.
   function Get_Emission_Curve
     (Self : Godot.ParticleProcessMaterial.ParticleProcessMaterial) return Godot.Texture2D.Texture2D'Class;

   --  Each particle's initial color will vary along this GradientTexture1D (multiplied with color).
   --  Note: color_initial_ramp multiplies the particle mesh's vertex colors. To have a visible effect on a
   --  BaseMaterial3D, BaseMaterial3D.vertex_color_use_as_albedo must be true. For a ShaderMaterial, ALBEDO *=
   --  COLOR.rgb; must be inserted in the shader's fragment() function. Otherwise, color_initial_ramp will have
   --  no visible effect.
   procedure Set_Color_Initial_Ramp
     (Self : Godot.ParticleProcessMaterial.ParticleProcessMaterial;
      Ramp : Godot.Texture2D.Texture2D'Class);

   --  Each particle's initial color will vary along this GradientTexture1D (multiplied with color).
   --  Note: color_initial_ramp multiplies the particle mesh's vertex colors. To have a visible effect on a
   --  BaseMaterial3D, BaseMaterial3D.vertex_color_use_as_albedo must be true. For a ShaderMaterial, ALBEDO *=
   --  COLOR.rgb; must be inserted in the shader's fragment() function. Otherwise, color_initial_ramp will have
   --  no visible effect.
   function Get_Color_Initial_Ramp
     (Self : Godot.ParticleProcessMaterial.ParticleProcessMaterial) return Godot.Texture2D.Texture2D'Class;

   --  A CurveTexture that defines the maximum velocity of a particle during its lifetime.
   procedure Set_Velocity_Limit_Curve
     (Self  : Godot.ParticleProcessMaterial.ParticleProcessMaterial;
      Curve : Godot.Texture2D.Texture2D'Class);

   --  A CurveTexture that defines the maximum velocity of a particle during its lifetime.
   function Get_Velocity_Limit_Curve
     (Self : Godot.ParticleProcessMaterial.ParticleProcessMaterial) return Godot.Texture2D.Texture2D'Class;

   --  Sets the Particle_Flag to Enable.
   procedure Set_Particle_Flag
     (Self          : Godot.ParticleProcessMaterial.ParticleProcessMaterial;
      Particle_Flag : Godot.ParticleProcessMaterial.ParticleFlags;
      Enable        : Boolean);

   --  Returns true if the specified particle flag is enabled.
   function Get_Particle_Flag
     (Self          : Godot.ParticleProcessMaterial.ParticleProcessMaterial;
      Particle_Flag : Godot.ParticleProcessMaterial.ParticleFlags) return Boolean;

   --  A pivot point used to calculate radial and orbital velocity of particles.
   procedure Set_Velocity_Pivot (Self : Godot.ParticleProcessMaterial.ParticleProcessMaterial; Pivot : Godot.Vector3);

   --  A pivot point used to calculate radial and orbital velocity of particles.
   function Get_Velocity_Pivot (Self : Godot.ParticleProcessMaterial.ParticleProcessMaterial) return Godot.Vector3;

   --  Particles will be emitted inside this region.
   procedure Set_Emission_Shape
     (Self  : Godot.ParticleProcessMaterial.ParticleProcessMaterial;
      Shape : Godot.ParticleProcessMaterial.EmissionShape);

   --  Particles will be emitted inside this region.
   function Get_Emission_Shape
     (Self : Godot.ParticleProcessMaterial.ParticleProcessMaterial)
     return Godot.ParticleProcessMaterial.EmissionShape;

   --  The sphere's radius if emission_shape is set to EMISSION_SHAPE_SPHERE.
   procedure Set_Emission_Sphere_Radius
     (Self   : Godot.ParticleProcessMaterial.ParticleProcessMaterial;
      Radius : Float);

   --  The sphere's radius if emission_shape is set to EMISSION_SHAPE_SPHERE.
   function Get_Emission_Sphere_Radius (Self : Godot.ParticleProcessMaterial.ParticleProcessMaterial) return Float;

   --  The box's extents if emission_shape is set to EMISSION_SHAPE_BOX.
   --  Note: emission_box_extents starts from the center point and applies the X, Y, and Z values in both
   --  directions. The size is twice the area of the extents.
   procedure Set_Emission_Box_Extents
     (Self    : Godot.ParticleProcessMaterial.ParticleProcessMaterial;
      Extents : Godot.Vector3);

   --  The box's extents if emission_shape is set to EMISSION_SHAPE_BOX.
   --  Note: emission_box_extents starts from the center point and applies the X, Y, and Z values in both
   --  directions. The size is twice the area of the extents.
   function Get_Emission_Box_Extents
     (Self : Godot.ParticleProcessMaterial.ParticleProcessMaterial) return Godot.Vector3;

   --  Particles will be emitted at positions determined by sampling this texture at a random position. Used with
   --  EMISSION_SHAPE_POINTS and EMISSION_SHAPE_DIRECTED_POINTS. Can be created automatically from mesh or node
   --  by selecting "Create Emission Points from Mesh/Node" under the "Particles" tool in the toolbar.
   procedure Set_Emission_Point_Texture
     (Self    : Godot.ParticleProcessMaterial.ParticleProcessMaterial;
      Texture : Godot.Texture2D.Texture2D'Class);

   --  Particles will be emitted at positions determined by sampling this texture at a random position. Used with
   --  EMISSION_SHAPE_POINTS and EMISSION_SHAPE_DIRECTED_POINTS. Can be created automatically from mesh or node
   --  by selecting "Create Emission Points from Mesh/Node" under the "Particles" tool in the toolbar.
   function Get_Emission_Point_Texture
     (Self : Godot.ParticleProcessMaterial.ParticleProcessMaterial) return Godot.Texture2D.Texture2D'Class;

   --  Particle velocity and rotation will be set by sampling this texture at the same point as the
   --  emission_point_texture. Used only in EMISSION_SHAPE_DIRECTED_POINTS. Can be created automatically from
   --  mesh or node by selecting "Create Emission Points from Mesh/Node" under the "Particles" tool in the
   --  toolbar.
   procedure Set_Emission_Normal_Texture
     (Self    : Godot.ParticleProcessMaterial.ParticleProcessMaterial;
      Texture : Godot.Texture2D.Texture2D'Class);

   --  Particle velocity and rotation will be set by sampling this texture at the same point as the
   --  emission_point_texture. Used only in EMISSION_SHAPE_DIRECTED_POINTS. Can be created automatically from
   --  mesh or node by selecting "Create Emission Points from Mesh/Node" under the "Particles" tool in the
   --  toolbar.
   function Get_Emission_Normal_Texture
     (Self : Godot.ParticleProcessMaterial.ParticleProcessMaterial) return Godot.Texture2D.Texture2D'Class;

   --  Particle color will be modulated by color determined by sampling this texture at the same point as the
   --  emission_point_texture.
   --  Note: emission_color_texture multiplies the particle mesh's vertex colors. To have a visible effect on a
   --  BaseMaterial3D, BaseMaterial3D.vertex_color_use_as_albedo must be true. For a ShaderMaterial, ALBEDO *=
   --  COLOR.rgb; must be inserted in the shader's fragment() function. Otherwise, emission_color_texture will
   --  have no visible effect.
   procedure Set_Emission_Color_Texture
     (Self    : Godot.ParticleProcessMaterial.ParticleProcessMaterial;
      Texture : Godot.Texture2D.Texture2D'Class);

   --  Particle color will be modulated by color determined by sampling this texture at the same point as the
   --  emission_point_texture.
   --  Note: emission_color_texture multiplies the particle mesh's vertex colors. To have a visible effect on a
   --  BaseMaterial3D, BaseMaterial3D.vertex_color_use_as_albedo must be true. For a ShaderMaterial, ALBEDO *=
   --  COLOR.rgb; must be inserted in the shader's fragment() function. Otherwise, emission_color_texture will
   --  have no visible effect.
   function Get_Emission_Color_Texture
     (Self : Godot.ParticleProcessMaterial.ParticleProcessMaterial) return Godot.Texture2D.Texture2D'Class;

   --  The number of emission points if emission_shape is set to EMISSION_SHAPE_POINTS or
   --  EMISSION_SHAPE_DIRECTED_POINTS.
   procedure Set_Emission_Point_Count
     (Self        : Godot.ParticleProcessMaterial.ParticleProcessMaterial;
      Point_Count : Integer);

   --  The number of emission points if emission_shape is set to EMISSION_SHAPE_POINTS or
   --  EMISSION_SHAPE_DIRECTED_POINTS.
   function Get_Emission_Point_Count (Self : Godot.ParticleProcessMaterial.ParticleProcessMaterial) return Integer;

   --  The axis of the ring when using the emitter EMISSION_SHAPE_RING.
   procedure Set_Emission_Ring_Axis
     (Self : Godot.ParticleProcessMaterial.ParticleProcessMaterial;
      Axis : Godot.Vector3);

   --  The axis of the ring when using the emitter EMISSION_SHAPE_RING.
   function Get_Emission_Ring_Axis
     (Self : Godot.ParticleProcessMaterial.ParticleProcessMaterial) return Godot.Vector3;

   --  The height of the ring when using the emitter EMISSION_SHAPE_RING.
   procedure Set_Emission_Ring_Height (Self : Godot.ParticleProcessMaterial.ParticleProcessMaterial; Height : Float);

   --  The height of the ring when using the emitter EMISSION_SHAPE_RING.
   function Get_Emission_Ring_Height (Self : Godot.ParticleProcessMaterial.ParticleProcessMaterial) return Float;

   --  The radius of the ring when using the emitter EMISSION_SHAPE_RING.
   procedure Set_Emission_Ring_Radius (Self : Godot.ParticleProcessMaterial.ParticleProcessMaterial; Radius : Float);

   --  The radius of the ring when using the emitter EMISSION_SHAPE_RING.
   function Get_Emission_Ring_Radius (Self : Godot.ParticleProcessMaterial.ParticleProcessMaterial) return Float;

   --  The inner radius of the ring when using the emitter EMISSION_SHAPE_RING.
   procedure Set_Emission_Ring_Inner_Radius
     (Self         : Godot.ParticleProcessMaterial.ParticleProcessMaterial;
      Inner_Radius : Float);

   --  The inner radius of the ring when using the emitter EMISSION_SHAPE_RING.
   function Get_Emission_Ring_Inner_Radius
     (Self : Godot.ParticleProcessMaterial.ParticleProcessMaterial) return Float;

   --  The angle of the cone when using the emitter EMISSION_SHAPE_RING. The default angle of 90 degrees results
   --  in a ring, while an angle of 0 degrees results in a cone. Intermediate values will result in a ring where
   --  one end is larger than the other.
   --  Note: Depending on emission_ring_height, the angle may be clamped if the ring's end is reached to form a
   --  perfect cone.
   procedure Set_Emission_Ring_Cone_Angle
     (Self       : Godot.ParticleProcessMaterial.ParticleProcessMaterial;
      Cone_Angle : Float);

   --  The angle of the cone when using the emitter EMISSION_SHAPE_RING. The default angle of 90 degrees results
   --  in a ring, while an angle of 0 degrees results in a cone. Intermediate values will result in a ring where
   --  one end is larger than the other.
   --  Note: Depending on emission_ring_height, the angle may be clamped if the ring's end is reached to form a
   --  perfect cone.
   function Get_Emission_Ring_Cone_Angle (Self : Godot.ParticleProcessMaterial.ParticleProcessMaterial) return Float;

   --  The offset for the emission_shape, in local space.
   procedure Set_Emission_Shape_Offset
     (Self                  : Godot.ParticleProcessMaterial.ParticleProcessMaterial;
      Emission_Shape_Offset : Godot.Vector3);

   --  The offset for the emission_shape, in local space.
   function Get_Emission_Shape_Offset
     (Self : Godot.ParticleProcessMaterial.ParticleProcessMaterial) return Godot.Vector3;

   --  The scale of the emission_shape, in local space.
   procedure Set_Emission_Shape_Scale
     (Self                 : Godot.ParticleProcessMaterial.ParticleProcessMaterial;
      Emission_Shape_Scale : Godot.Vector3);

   --  The scale of the emission_shape, in local space.
   function Get_Emission_Shape_Scale
     (Self : Godot.ParticleProcessMaterial.ParticleProcessMaterial) return Godot.Vector3;

   --  If true, enables turbulence for the particle system. Turbulence can be used to vary particle movement
   --  according to its position (based on a 3D noise pattern). In 3D, GPUParticlesAttractorVectorField3D with
   --  NoiseTexture3D can be used as an alternative to turbulence that works in world space and with multiple
   --  particle systems reacting in the same way.
   --  Note: Enabling turbulence has a high performance cost on the GPU. Only enable turbulence on a few particle
   --  systems at once at most, and consider disabling it when targeting mobile/web platforms.
   function Get_Turbulence_Enabled (Self : Godot.ParticleProcessMaterial.ParticleProcessMaterial) return Boolean;

   --  If true, enables turbulence for the particle system. Turbulence can be used to vary particle movement
   --  according to its position (based on a 3D noise pattern). In 3D, GPUParticlesAttractorVectorField3D with
   --  NoiseTexture3D can be used as an alternative to turbulence that works in world space and with multiple
   --  particle systems reacting in the same way.
   --  Note: Enabling turbulence has a high performance cost on the GPU. Only enable turbulence on a few particle
   --  systems at once at most, and consider disabling it when targeting mobile/web platforms.
   procedure Set_Turbulence_Enabled
     (Self               : Godot.ParticleProcessMaterial.ParticleProcessMaterial;
      Turbulence_Enabled : Boolean);

   --  The turbulence noise strength. Increasing this will result in a stronger, more contrasting, flow pattern.
   function Get_Turbulence_Noise_Strength (Self : Godot.ParticleProcessMaterial.ParticleProcessMaterial) return Float;

   --  The turbulence noise strength. Increasing this will result in a stronger, more contrasting, flow pattern.
   procedure Set_Turbulence_Noise_Strength
     (Self                      : Godot.ParticleProcessMaterial.ParticleProcessMaterial;
      Turbulence_Noise_Strength : Float);

   --  This value controls the overall scale/frequency of the turbulence noise pattern.
   --  A small scale will result in smaller features with more detail while a high scale will result in smoother
   --  noise with larger features.
   function Get_Turbulence_Noise_Scale (Self : Godot.ParticleProcessMaterial.ParticleProcessMaterial) return Float;

   --  This value controls the overall scale/frequency of the turbulence noise pattern.
   --  A small scale will result in smaller features with more detail while a high scale will result in smoother
   --  noise with larger features.
   procedure Set_Turbulence_Noise_Scale
     (Self                   : Godot.ParticleProcessMaterial.ParticleProcessMaterial;
      Turbulence_Noise_Scale : Float);

   --  The in-place rate of change of the turbulence field. This defines how quickly the noise pattern varies
   --  over time.
   --  A value of 0.0 will result in a fixed pattern.
   function Get_Turbulence_Noise_Speed_Random
     (Self : Godot.ParticleProcessMaterial.ParticleProcessMaterial) return Float;

   --  The in-place rate of change of the turbulence field. This defines how quickly the noise pattern varies
   --  over time.
   --  A value of 0.0 will result in a fixed pattern.
   procedure Set_Turbulence_Noise_Speed_Random
     (Self                          : Godot.ParticleProcessMaterial.ParticleProcessMaterial;
      Turbulence_Noise_Speed_Random : Float);

   --  A scrolling velocity for the turbulence field. This sets a directional trend for the pattern to move in
   --  over time.
   --  The default value of Vector3(0, 0, 0) turns off the scrolling.
   function Get_Turbulence_Noise_Speed
     (Self : Godot.ParticleProcessMaterial.ParticleProcessMaterial) return Godot.Vector3;

   --  A scrolling velocity for the turbulence field. This sets a directional trend for the pattern to move in
   --  over time.
   --  The default value of Vector3(0, 0, 0) turns off the scrolling.
   procedure Set_Turbulence_Noise_Speed
     (Self                   : Godot.ParticleProcessMaterial.ParticleProcessMaterial;
      Turbulence_Noise_Speed : Godot.Vector3);

   --  Gravity applied to every particle.
   function Get_Gravity (Self : Godot.ParticleProcessMaterial.ParticleProcessMaterial) return Godot.Vector3;

   --  Gravity applied to every particle.
   procedure Set_Gravity (Self : Godot.ParticleProcessMaterial.ParticleProcessMaterial; Accel_Vec : Godot.Vector3);

   --  Particle lifetime randomness ratio. The equation for the lifetime of a particle is lifetime * (1.0 -
   --  randf() * lifetime_randomness). For example, a lifetime_randomness of 0.4 scales the lifetime between 0.6
   --  to 1.0 of its original value.
   procedure Set_Lifetime_Randomness
     (Self       : Godot.ParticleProcessMaterial.ParticleProcessMaterial;
      Randomness : Long_Float);

   --  Particle lifetime randomness ratio. The equation for the lifetime of a particle is lifetime * (1.0 -
   --  randf() * lifetime_randomness). For example, a lifetime_randomness of 0.4 scales the lifetime between 0.6
   --  to 1.0 of its original value.
   function Get_Lifetime_Randomness (Self : Godot.ParticleProcessMaterial.ParticleProcessMaterial) return Long_Float;

   --  The particle subemitter mode (see GPUParticles2D.sub_emitter and GPUParticles3D.sub_emitter).
   function Get_Sub_Emitter_Mode
     (Self : Godot.ParticleProcessMaterial.ParticleProcessMaterial)
     return Godot.ParticleProcessMaterial.SubEmitterMode;

   --  The particle subemitter mode (see GPUParticles2D.sub_emitter and GPUParticles3D.sub_emitter).
   procedure Set_Sub_Emitter_Mode
     (Self : Godot.ParticleProcessMaterial.ParticleProcessMaterial;
      Mode : Godot.ParticleProcessMaterial.SubEmitterMode);

   --  The frequency at which particles should be emitted from the subemitter node. One particle will be spawned
   --  every sub_emitter_frequency seconds.
   --  Note: This value shouldn't exceed GPUParticles2D.amount or GPUParticles3D.amount defined on the subemitter
   --  node (not the main node), relative to the subemitter's particle lifetime. If the number of particles is
   --  exceeded, no new particles will spawn from the subemitter until enough particles have expired.
   function Get_Sub_Emitter_Frequency
     (Self : Godot.ParticleProcessMaterial.ParticleProcessMaterial) return Long_Float;

   --  The frequency at which particles should be emitted from the subemitter node. One particle will be spawned
   --  every sub_emitter_frequency seconds.
   --  Note: This value shouldn't exceed GPUParticles2D.amount or GPUParticles3D.amount defined on the subemitter
   --  node (not the main node), relative to the subemitter's particle lifetime. If the number of particles is
   --  exceeded, no new particles will spawn from the subemitter until enough particles have expired.
   procedure Set_Sub_Emitter_Frequency
     (Self : Godot.ParticleProcessMaterial.ParticleProcessMaterial;
      Hz   : Long_Float);

   --  The amount of particles to spawn from the subemitter node when the particle expires.
   --  Note: This value shouldn't exceed GPUParticles2D.amount or GPUParticles3D.amount defined on the subemitter
   --  node (not the main node), relative to the subemitter's particle lifetime. If the number of particles is
   --  exceeded, no new particles will spawn from the subemitter until enough particles have expired.
   function Get_Sub_Emitter_Amount_At_End
     (Self : Godot.ParticleProcessMaterial.ParticleProcessMaterial) return Integer;

   --  The amount of particles to spawn from the subemitter node when the particle expires.
   --  Note: This value shouldn't exceed GPUParticles2D.amount or GPUParticles3D.amount defined on the subemitter
   --  node (not the main node), relative to the subemitter's particle lifetime. If the number of particles is
   --  exceeded, no new particles will spawn from the subemitter until enough particles have expired.
   procedure Set_Sub_Emitter_Amount_At_End
     (Self   : Godot.ParticleProcessMaterial.ParticleProcessMaterial;
      Amount : Integer);

   --  The amount of particles to spawn from the subemitter node when a collision occurs. When combined with
   --  COLLISION_HIDE_ON_CONTACT on the main particles material, this can be used to achieve effects such as
   --  raindrops hitting the ground.
   --  Note: This value shouldn't exceed GPUParticles2D.amount or GPUParticles3D.amount defined on the subemitter
   --  node (not the main node), relative to the subemitter's particle lifetime. If the number of particles is
   --  exceeded, no new particles will spawn from the subemitter until enough particles have expired.
   function Get_Sub_Emitter_Amount_At_Collision
     (Self : Godot.ParticleProcessMaterial.ParticleProcessMaterial) return Integer;

   --  The amount of particles to spawn from the subemitter node when a collision occurs. When combined with
   --  COLLISION_HIDE_ON_CONTACT on the main particles material, this can be used to achieve effects such as
   --  raindrops hitting the ground.
   --  Note: This value shouldn't exceed GPUParticles2D.amount or GPUParticles3D.amount defined on the subemitter
   --  node (not the main node), relative to the subemitter's particle lifetime. If the number of particles is
   --  exceeded, no new particles will spawn from the subemitter until enough particles have expired.
   procedure Set_Sub_Emitter_Amount_At_Collision
     (Self   : Godot.ParticleProcessMaterial.ParticleProcessMaterial;
      Amount : Integer);

   --  The amount of particles to spawn from the subemitter node when the particle spawns.
   --  Note: This value shouldn't exceed GPUParticles2D.amount or GPUParticles3D.amount defined on the subemitter
   --  node (not the main node), relative to the subemitter's particle lifetime. If the number of particles is
   --  exceeded, no new particles will spawn from the subemitter until enough particles have expired.
   function Get_Sub_Emitter_Amount_At_Start
     (Self : Godot.ParticleProcessMaterial.ParticleProcessMaterial) return Integer;

   --  The amount of particles to spawn from the subemitter node when the particle spawns.
   --  Note: This value shouldn't exceed GPUParticles2D.amount or GPUParticles3D.amount defined on the subemitter
   --  node (not the main node), relative to the subemitter's particle lifetime. If the number of particles is
   --  exceeded, no new particles will spawn from the subemitter until enough particles have expired.
   procedure Set_Sub_Emitter_Amount_At_Start
     (Self   : Godot.ParticleProcessMaterial.ParticleProcessMaterial;
      Amount : Integer);

   --  If true, the subemitter inherits the parent particle's velocity when it spawns.
   function Get_Sub_Emitter_Keep_Velocity
     (Self : Godot.ParticleProcessMaterial.ParticleProcessMaterial) return Boolean;

   --  If true, the subemitter inherits the parent particle's velocity when it spawns.
   procedure Set_Sub_Emitter_Keep_Velocity
     (Self   : Godot.ParticleProcessMaterial.ParticleProcessMaterial;
      Enable : Boolean);

   --  If true, interaction with particle attractors is enabled. In 3D, attraction only occurs within the area
   --  defined by the GPUParticles3D node's GPUParticles3D.visibility_aabb.
   procedure Set_Attractor_Interaction_Enabled
     (Self    : Godot.ParticleProcessMaterial.ParticleProcessMaterial;
      Enabled : Boolean);

   --  If true, interaction with particle attractors is enabled. In 3D, attraction only occurs within the area
   --  defined by the GPUParticles3D node's GPUParticles3D.visibility_aabb.
   function Is_Attractor_Interaction_Enabled
     (Self : Godot.ParticleProcessMaterial.ParticleProcessMaterial) return Boolean;

   --  The particles' collision mode.
   --  Note: 3D Particles can only collide with GPUParticlesCollision3D nodes, not PhysicsBody3D nodes. To make
   --  particles collide with various objects, you can add GPUParticlesCollision3D nodes as children of
   --  PhysicsBody3D nodes. In 3D, collisions only occur within the area defined by the GPUParticles3D node's
   --  GPUParticles3D.visibility_aabb.
   --  Note: 2D Particles can only collide with LightOccluder2D nodes, not PhysicsBody2D nodes.
   procedure Set_Collision_Mode
     (Self : Godot.ParticleProcessMaterial.ParticleProcessMaterial;
      Mode : Godot.ParticleProcessMaterial.CollisionMode);

   --  The particles' collision mode.
   --  Note: 3D Particles can only collide with GPUParticlesCollision3D nodes, not PhysicsBody3D nodes. To make
   --  particles collide with various objects, you can add GPUParticlesCollision3D nodes as children of
   --  PhysicsBody3D nodes. In 3D, collisions only occur within the area defined by the GPUParticles3D node's
   --  GPUParticles3D.visibility_aabb.
   --  Note: 2D Particles can only collide with LightOccluder2D nodes, not PhysicsBody2D nodes.
   function Get_Collision_Mode
     (Self : Godot.ParticleProcessMaterial.ParticleProcessMaterial)
     return Godot.ParticleProcessMaterial.CollisionMode;

   --  If true, GPUParticles3D.collision_base_size is multiplied by the particle's effective scale (see
   --  scale_min, scale_max, scale_curve, and scale_over_velocity_curve).
   procedure Set_Collision_Use_Scale (Self : Godot.ParticleProcessMaterial.ParticleProcessMaterial; Radius : Boolean);

   --  If true, GPUParticles3D.collision_base_size is multiplied by the particle's effective scale (see
   --  scale_min, scale_max, scale_curve, and scale_over_velocity_curve).
   function Is_Collision_Using_Scale (Self : Godot.ParticleProcessMaterial.ParticleProcessMaterial) return Boolean;

   --  The particles' friction. Values range from 0 (frictionless) to 1 (maximum friction). Only effective if
   --  collision_mode is COLLISION_RIGID.
   procedure Set_Collision_Friction (Self : Godot.ParticleProcessMaterial.ParticleProcessMaterial; Friction : Float);

   --  The particles' friction. Values range from 0 (frictionless) to 1 (maximum friction). Only effective if
   --  collision_mode is COLLISION_RIGID.
   function Get_Collision_Friction (Self : Godot.ParticleProcessMaterial.ParticleProcessMaterial) return Float;

   --  The particles' bounciness. Values range from 0 (no bounce) to 1 (full bounciness). Only effective if
   --  collision_mode is COLLISION_RIGID.
   procedure Set_Collision_Bounce (Self : Godot.ParticleProcessMaterial.ParticleProcessMaterial; Bounce : Float);

   --  The particles' bounciness. Values range from 0 (no bounce) to 1 (full bounciness). Only effective if
   --  collision_mode is COLLISION_RIGID.
   function Get_Collision_Bounce (Self : Godot.ParticleProcessMaterial.ParticleProcessMaterial) return Float;

   --  Enable 3D rotation velocity.
   procedure Set_Using_Rotation_Velocity_3d
     (Self                     : Godot.ParticleProcessMaterial.ParticleProcessMaterial;
      Use_Rotation_Velocity_3d : Boolean);

   --  Enable 3D rotation velocity.
   function Is_Using_Rotation_Velocity_3d
     (Self : Godot.ParticleProcessMaterial.ParticleProcessMaterial) return Boolean;

   --  Maximum 3D rotation velocity on the particle's local axis. Enable use_rotation_velocity_3d to use this.
   procedure Set_Rotation_Velocity_3d_Max
     (Self                     : Godot.ParticleProcessMaterial.ParticleProcessMaterial;
      Rotation_Velocity_3d_Max : Godot.Vector3);

   --  Maximum 3D rotation velocity on the particle's local axis. Enable use_rotation_velocity_3d to use this.
   function Get_Rotation_Velocity_3d_Max
     (Self : Godot.ParticleProcessMaterial.ParticleProcessMaterial) return Godot.Vector3;

   --  Minimum 3D rotation velocity on the particle's local axis. Enable use_rotation_velocity_3d to use this.
   procedure Set_Rotation_Velocity_3d_Min
     (Self                     : Godot.ParticleProcessMaterial.ParticleProcessMaterial;
      Rotation_Velocity_3d_Min : Godot.Vector3);

   --  Minimum 3D rotation velocity on the particle's local axis. Enable use_rotation_velocity_3d to use this.
   function Get_Rotation_Velocity_3d_Min
     (Self : Godot.ParticleProcessMaterial.ParticleProcessMaterial) return Godot.Vector3;

   --  Rotation velocity curve over lifetime, per-axis. Enable use_rotation_velocity_3d to use this.
   procedure Set_Rotation_Velocity_3d_Curve
     (Self                       : Godot.ParticleProcessMaterial.ParticleProcessMaterial;
      Rotation_Velocity_3d_Curve : Godot.Texture2D.Texture2D'Class);

   --  Rotation velocity curve over lifetime, per-axis. Enable use_rotation_velocity_3d to use this.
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
      --  Only exposed for the purpose of overriding. You cannot call this function directly. Used internally
      --  by various editor tools. Used to access the RID of the Material's Shader. (Godot's _get_shader_rid;
      --  in full: Godot.Material.Extension)
      Get_Shader_Rid :
        access function
          (Self : in out Extended)
          return Godot.RID := null;
      --  Only exposed for the purpose of overriding. You cannot call this function directly. Used internally
      --  by various editor tools. (Godot's _get_shader_mode; in full: Godot.Material.Extension)
      Get_Shader_Mode :
        access function
          (Self : in out Extended)
          return Godot.Shader.Mode := null;
      --  Only exposed for the purpose of overriding. You cannot call this function directly. Used internally
      --  to determine if next_pass should be shown in the editor or not. (Godot's _can_do_next_pass; in full:
      --  Godot.Material.Extension)
      Can_Do_Next_Pass :
        access function
          (Self : in out Extended)
          return Boolean := null;
      --  Only exposed for the purpose of overriding. You cannot call this function directly. Used internally
      --  to determine if render_priority should be shown in the editor or not. (Godot's
      --  _can_use_render_priority; in full: Godot.Material.Extension)
      Can_Use_Render_Priority :
        access function
          (Self : in out Extended)
          return Boolean := null;
      --  Override this method to customize the newly duplicated resource created from
      --  PackedScene.Instantiate, if the original's resource_local_to_scene is set to true. (Godot's
      --  _setup_local_to_scene; in full: Godot.Resource.Extension)
      Setup_Local_To_Scene :
        access procedure
          (Self : in out Extended) := null;
      --  Override this method to return a custom RID when Get_Rid is called. (Godot's _get_rid; in full:
      --  Godot.Resource.Extension)
      Get_Rid :
        access function
          (Self : in out Extended)
          return Godot.RID := null;
      --  For resources that store state in non-exported properties, such as via Object.Validate_Property or
      --  Object.Get_Property_List, this method must be implemented to clear them. (Godot's _reset_state; in
      --  full: Godot.Resource.Extension)
      Reset_State :
        access procedure
          (Self : in out Extended) := null;
      --  Override this method to execute additional logic after Set_Path_Cache is called on this object.
      --  (Godot's _set_path_cache; in full: Godot.Resource.Extension)
      Set_Path_Cache :
        access procedure
          (Self : in out Extended;
           Path : Godot.GString) := null;
   package Extension is

      package Shared is new Godot.Classes
        (Extended, Name, "ParticleProcessMaterial", Runs_In_Editor, Notification, Is_Abstract, Is_Virtual, Icon, Image,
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

end Godot.ParticleProcessMaterial;
