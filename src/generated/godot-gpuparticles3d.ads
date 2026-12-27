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
limited with Godot.InputEvent;
limited with Godot.Material;
limited with Godot.Mesh;
limited with Godot.RenderingServer;
limited with Godot.Skin;

package Godot.GPUParticles3D is

   --  A 3D particle emitter.
   --
   --  3D particle node used to create a variety of particle systems and effects. GPUParticles3D features an
   --  emitter that generates some number of particles at a given rate.
   --  Use process_material to add a ParticleProcessMaterial to configure particle appearance and behavior.
   --  Alternatively, you can add a ShaderMaterial which will be applied to all particles.
   type GPUParticles3D is new Godot.GeometryInstance3D.GeometryInstance3D with null record;

   --  Maximum number of draw passes supported.
   MAX_DRAW_PASSES : constant := 4;

   type DrawOrder is
      --  Particles are drawn in the order emitted.
     (DRAW_ORDER_INDEX,
      --  Particles are drawn in order of remaining lifetime. In other words, the particle with the highest
      --  lifetime is drawn at the front.
      DRAW_ORDER_LIFETIME,
      --  Particles are drawn in reverse order of remaining lifetime. In other words, the particle with the
      --  lowest lifetime is drawn at the front.
      DRAW_ORDER_REVERSE_LIFETIME,
      --  Particles are drawn in order of depth.
      DRAW_ORDER_VIEW_DEPTH);
   for DrawOrder use
     (DRAW_ORDER_INDEX => 0,
      DRAW_ORDER_LIFETIME => 1,
      DRAW_ORDER_REVERSE_LIFETIME => 2,
      DRAW_ORDER_VIEW_DEPTH => 3);
   for DrawOrder'Size use 64;

   type EmitFlags is
      --  Particle starts at the specified position.
     (EMIT_FLAG_POSITION,
      --  Particle starts with specified rotation and scale.
      EMIT_FLAG_ROTATION_SCALE,
      --  Particle starts with the specified velocity vector, which defines the emission direction and speed.
      EMIT_FLAG_VELOCITY,
      --  Particle starts with specified color.
      EMIT_FLAG_COLOR,
      --  Particle starts with specified CUSTOM data.
      EMIT_FLAG_CUSTOM);
   for EmitFlags use
     (EMIT_FLAG_POSITION => 1,
      EMIT_FLAG_ROTATION_SCALE => 2,
      EMIT_FLAG_VELOCITY => 4,
      EMIT_FLAG_COLOR => 8,
      EMIT_FLAG_CUSTOM => 16);
   for EmitFlags'Size use 64;

   type TransformAlign is
      --  Do not align particle transforms relative to the camera or velocity.
     (TRANSFORM_ALIGN_DISABLED,
      --  Align each particle's Z axis to face the camera.
      TRANSFORM_ALIGN_Z_BILLBOARD,
      --  Align each particle's Y axis to the velocity vector.
      TRANSFORM_ALIGN_Y_TO_VELOCITY,
      --  Align each particle's Z axis to face the camera and Y axis to the velocity vector.
      TRANSFORM_ALIGN_Z_BILLBOARD_Y_TO_VELOCITY,
      --  Align each particle's Z axis to face the camera, while preserving a given axis (X or Y).
      TRANSFORM_ALIGN_LOCAL_BILLBOARD);
   for TransformAlign use
     (TRANSFORM_ALIGN_DISABLED => 0,
      TRANSFORM_ALIGN_Z_BILLBOARD => 1,
      TRANSFORM_ALIGN_Y_TO_VELOCITY => 2,
      TRANSFORM_ALIGN_Z_BILLBOARD_Y_TO_VELOCITY => 3,
      TRANSFORM_ALIGN_LOCAL_BILLBOARD => 4);
   for TransformAlign'Size use 64;

   --  A new GPUParticles3D, like GPUParticles3D.new () in GDScript.
   function Create return GPUParticles3D'Class;

   --  If true, particles are being emitted. emitting can be used to start and stop particles from emitting.
   --  However, if one_shot is true setting emitting to true will not restart the emission cycle unless all
   --  active particles have finished processing. Use the finished signal to be notified once all active
   --  particles finish processing.
   --  Note: For one_shot emitters, due to the particles being computed on the GPU, there may be a short period
   --  after receiving the finished signal during which setting this to true will not restart the emission cycle.
   --  Tip: If your one_shot emitter needs to immediately restart emitting particles once finished signal is
   --  received, consider calling Restart instead of setting emitting.
   procedure Set_Emitting (Self : Godot.GPUParticles3D.GPUParticles3D; Emitting : Boolean);

   --  The number of particles to emit in one emission cycle. The effective emission rate is (amount *
   --  amount_ratio) / lifetime particles per second. Higher values will increase GPU requirements, even if not
   --  all particles are visible at a given time or if amount_ratio is decreased.
   --  Note: Changing this value will cause the particle system to restart. To avoid this, change amount_ratio
   --  instead.
   procedure Set_Amount (Self : Godot.GPUParticles3D.GPUParticles3D; Amount : Integer);

   --  The amount of time each particle will exist (in seconds). The effective emission rate is (amount *
   --  amount_ratio) / lifetime particles per second.
   procedure Set_Lifetime (Self : Godot.GPUParticles3D.GPUParticles3D; Secs : Long_Float);

   --  If true, only the number of particles equal to amount will be emitted.
   procedure Set_One_Shot (Self : Godot.GPUParticles3D.GPUParticles3D; Enable : Boolean);

   --  Amount of time to preprocess the particles before animation starts. Lets you start the animation some time
   --  after particles have started emitting.
   --  Note: This can be very expensive if set to a high number as it requires running the particle shader a
   --  number of times equal to the fixed_fps (or 30, if fixed_fps is 0) for every second. In extreme cases it
   --  can even lead to a GPU crash due to the volume of work done in a single frame.
   procedure Set_Pre_Process_Time (Self : Godot.GPUParticles3D.GPUParticles3D; Secs : Long_Float);

   --  Time ratio between each emission. If 0, particles are emitted continuously. If 1, all particles are
   --  emitted simultaneously.
   procedure Set_Explosiveness_Ratio (Self : Godot.GPUParticles3D.GPUParticles3D; Ratio : Float);

   --  Emission randomness ratio.
   procedure Set_Randomness_Ratio (Self : Godot.GPUParticles3D.GPUParticles3D; Ratio : Float);

   --  The AABB that determines the node's region which needs to be visible on screen for the particle system to
   --  be active. GeometryInstance3D.extra_cull_margin is added on each of the AABB's axes. Particle collisions
   --  and attraction will only occur within this area.
   --  Grow the box if particles suddenly appear/disappear when the node enters/exits the screen. The AABB can be
   --  grown via code or with the Particles -> Generate AABB editor tool.
   --  Note: visibility_aabb is overridden by GeometryInstance3D.custom_aabb if that property is set to a
   --  non-default value.
   procedure Set_Visibility_Aabb (Self : Godot.GPUParticles3D.GPUParticles3D; Aabb_Value : Godot.AABB);

   --  If true, particles use the parent node's coordinate space (known as local coordinates). This will cause
   --  particles to move and rotate along the GPUParticles3D node (and its parents) when it is moved or rotated.
   --  If false, particles use global coordinates; they will not move or rotate along the GPUParticles3D node
   --  (and its parents) when it is moved or rotated.
   procedure Set_Use_Local_Coordinates (Self : Godot.GPUParticles3D.GPUParticles3D; Enable : Boolean);

   --  The particle system's frame rate is fixed to a value. For example, changing the value to 2 will make the
   --  particles render at 2 frames per second. Note this does not slow down the simulation of the particle
   --  system itself.
   procedure Set_Fixed_Fps (Self : Godot.GPUParticles3D.GPUParticles3D; Fps : Integer);

   --  If true, results in fractional delta calculation which has a smoother particles display effect.
   procedure Set_Fractional_Delta (Self : Godot.GPUParticles3D.GPUParticles3D; Enable : Boolean);

   --  Enables particle interpolation, which makes the particle movement smoother when their fixed_fps is lower
   --  than the screen refresh rate.
   procedure Set_Interpolate (Self : Godot.GPUParticles3D.GPUParticles3D; Enable : Boolean);

   --  Material for processing particles. Can be a ParticleProcessMaterial or a ShaderMaterial.
   procedure Set_Process_Material
     (Self           : Godot.GPUParticles3D.GPUParticles3D;
      Material_Value : Godot.Material.Material'Class);

   --  Speed scaling ratio. A value of 0 can be used to pause the particles.
   procedure Set_Speed_Scale (Self : Godot.GPUParticles3D.GPUParticles3D; Scale : Long_Float);

   --  The base diameter for particle collision in meters. If particles appear to sink into the ground when
   --  colliding, increase this value. If particles appear to float when colliding, decrease this value. Only
   --  effective if ParticleProcessMaterial.collision_mode is ParticleProcessMaterial.COLLISION_RIGID or
   --  ParticleProcessMaterial.COLLISION_HIDE_ON_CONTACT.
   --  Note: Particles always have a spherical collision shape.
   procedure Set_Collision_Base_Size (Self : Godot.GPUParticles3D.GPUParticles3D; Size : Float);

   --  Causes all the particles in this node to interpolate towards the end of their lifetime.
   --  Note: This only works when used with a ParticleProcessMaterial. It needs to be manually implemented for
   --  custom process shaders.
   procedure Set_Interp_To_End (Self : Godot.GPUParticles3D.GPUParticles3D; Interp : Float);

   --  If true, particles are being emitted. emitting can be used to start and stop particles from emitting.
   --  However, if one_shot is true setting emitting to true will not restart the emission cycle unless all
   --  active particles have finished processing. Use the finished signal to be notified once all active
   --  particles finish processing.
   --  Note: For one_shot emitters, due to the particles being computed on the GPU, there may be a short period
   --  after receiving the finished signal during which setting this to true will not restart the emission cycle.
   --  Tip: If your one_shot emitter needs to immediately restart emitting particles once finished signal is
   --  received, consider calling Restart instead of setting emitting.
   function Is_Emitting (Self : Godot.GPUParticles3D.GPUParticles3D) return Boolean;

   --  The number of particles to emit in one emission cycle. The effective emission rate is (amount *
   --  amount_ratio) / lifetime particles per second. Higher values will increase GPU requirements, even if not
   --  all particles are visible at a given time or if amount_ratio is decreased.
   --  Note: Changing this value will cause the particle system to restart. To avoid this, change amount_ratio
   --  instead.
   function Get_Amount (Self : Godot.GPUParticles3D.GPUParticles3D) return Integer;

   --  The amount of time each particle will exist (in seconds). The effective emission rate is (amount *
   --  amount_ratio) / lifetime particles per second.
   function Get_Lifetime (Self : Godot.GPUParticles3D.GPUParticles3D) return Long_Float;

   --  If true, only the number of particles equal to amount will be emitted.
   function Get_One_Shot (Self : Godot.GPUParticles3D.GPUParticles3D) return Boolean;

   --  Amount of time to preprocess the particles before animation starts. Lets you start the animation some time
   --  after particles have started emitting.
   --  Note: This can be very expensive if set to a high number as it requires running the particle shader a
   --  number of times equal to the fixed_fps (or 30, if fixed_fps is 0) for every second. In extreme cases it
   --  can even lead to a GPU crash due to the volume of work done in a single frame.
   function Get_Pre_Process_Time (Self : Godot.GPUParticles3D.GPUParticles3D) return Long_Float;

   --  Time ratio between each emission. If 0, particles are emitted continuously. If 1, all particles are
   --  emitted simultaneously.
   function Get_Explosiveness_Ratio (Self : Godot.GPUParticles3D.GPUParticles3D) return Float;

   --  Emission randomness ratio.
   function Get_Randomness_Ratio (Self : Godot.GPUParticles3D.GPUParticles3D) return Float;

   --  The AABB that determines the node's region which needs to be visible on screen for the particle system to
   --  be active. GeometryInstance3D.extra_cull_margin is added on each of the AABB's axes. Particle collisions
   --  and attraction will only occur within this area.
   --  Grow the box if particles suddenly appear/disappear when the node enters/exits the screen. The AABB can be
   --  grown via code or with the Particles -> Generate AABB editor tool.
   --  Note: visibility_aabb is overridden by GeometryInstance3D.custom_aabb if that property is set to a
   --  non-default value.
   function Get_Visibility_Aabb (Self : Godot.GPUParticles3D.GPUParticles3D) return Godot.AABB;

   --  If true, particles use the parent node's coordinate space (known as local coordinates). This will cause
   --  particles to move and rotate along the GPUParticles3D node (and its parents) when it is moved or rotated.
   --  If false, particles use global coordinates; they will not move or rotate along the GPUParticles3D node
   --  (and its parents) when it is moved or rotated.
   function Get_Use_Local_Coordinates (Self : Godot.GPUParticles3D.GPUParticles3D) return Boolean;

   --  The particle system's frame rate is fixed to a value. For example, changing the value to 2 will make the
   --  particles render at 2 frames per second. Note this does not slow down the simulation of the particle
   --  system itself.
   function Get_Fixed_Fps (Self : Godot.GPUParticles3D.GPUParticles3D) return Integer;

   --  If true, results in fractional delta calculation which has a smoother particles display effect.
   function Get_Fractional_Delta (Self : Godot.GPUParticles3D.GPUParticles3D) return Boolean;

   --  Enables particle interpolation, which makes the particle movement smoother when their fixed_fps is lower
   --  than the screen refresh rate.
   function Get_Interpolate (Self : Godot.GPUParticles3D.GPUParticles3D) return Boolean;

   --  Material for processing particles. Can be a ParticleProcessMaterial or a ShaderMaterial.
   function Get_Process_Material (Self : Godot.GPUParticles3D.GPUParticles3D) return Godot.Material.Material'Class;

   --  Speed scaling ratio. A value of 0 can be used to pause the particles.
   function Get_Speed_Scale (Self : Godot.GPUParticles3D.GPUParticles3D) return Long_Float;

   --  The base diameter for particle collision in meters. If particles appear to sink into the ground when
   --  colliding, increase this value. If particles appear to float when colliding, decrease this value. Only
   --  effective if ParticleProcessMaterial.collision_mode is ParticleProcessMaterial.COLLISION_RIGID or
   --  ParticleProcessMaterial.COLLISION_HIDE_ON_CONTACT.
   --  Note: Particles always have a spherical collision shape.
   function Get_Collision_Base_Size (Self : Godot.GPUParticles3D.GPUParticles3D) return Float;

   --  Causes all the particles in this node to interpolate towards the end of their lifetime.
   --  Note: This only works when used with a ParticleProcessMaterial. It needs to be manually implemented for
   --  custom process shaders.
   function Get_Interp_To_End (Self : Godot.GPUParticles3D.GPUParticles3D) return Float;

   --  If true, particles will use the same seed for every simulation using the seed defined in seed. This is
   --  useful for situations where the visual outcome should be consistent across replays, for example when using
   --  Movie Maker mode.
   procedure Set_Use_Fixed_Seed (Self : Godot.GPUParticles3D.GPUParticles3D; Use_Fixed_Seed : Boolean);

   --  If true, particles will use the same seed for every simulation using the seed defined in seed. This is
   --  useful for situations where the visual outcome should be consistent across replays, for example when using
   --  Movie Maker mode.
   function Get_Use_Fixed_Seed (Self : Godot.GPUParticles3D.GPUParticles3D) return Boolean;

   --  Sets the random seed used by the particle system. Only effective if use_fixed_seed is true.
   procedure Set_Seed (Self : Godot.GPUParticles3D.GPUParticles3D; Seed : Interfaces.Unsigned_32);

   --  Sets the random seed used by the particle system. Only effective if use_fixed_seed is true.
   function Get_Seed (Self : Godot.GPUParticles3D.GPUParticles3D) return Interfaces.Unsigned_32;

   --  Particle draw order.
   --  Note: DRAW_ORDER_INDEX is the only option that supports motion vectors for effects like TAA. It is
   --  suggested to use this draw order if the particles are opaque to fix ghosting artifacts.
   procedure Set_Draw_Order (Self : Godot.GPUParticles3D.GPUParticles3D; Order : Godot.GPUParticles3D.DrawOrder);

   --  Particle draw order.
   --  Note: DRAW_ORDER_INDEX is the only option that supports motion vectors for effects like TAA. It is
   --  suggested to use this draw order if the particles are opaque to fix ghosting artifacts.
   function Get_Draw_Order (Self : Godot.GPUParticles3D.GPUParticles3D) return Godot.GPUParticles3D.DrawOrder;

   --  The number of draw passes when rendering particles.
   procedure Set_Draw_Passes (Self : Godot.GPUParticles3D.GPUParticles3D; Passes : Integer);

   --  Sets the Mesh that is drawn at index Pass.
   procedure Set_Draw_Pass_Mesh
     (Self       : Godot.GPUParticles3D.GPUParticles3D;
      Pass       : Integer;
      Mesh_Value : Godot.Mesh.Mesh'Class);

   --  The number of draw passes when rendering particles.
   function Get_Draw_Passes (Self : Godot.GPUParticles3D.GPUParticles3D) return Integer;

   --  Returns the Mesh that is drawn at index Pass.
   function Get_Draw_Pass_Mesh
     (Self : Godot.GPUParticles3D.GPUParticles3D;
      Pass : Integer) return Godot.Mesh.Mesh'Class;

   --  Defines a skin to use with particle trails when trail_enabled is enabled. It will apply this skin to a
   --  skinned mesh assigned as a draw pass. This should be left empty if using RibbonTrailMesh or TubeTrailMesh.
   --  Note: Bones will be positioned in the trail in order based on the ID of the bone, no matter their position
   --  in the skeleton. Bone 0, followed by Bone 1, followed by Bone 2, etc. When making a skinned mesh for this
   --  purpose, care should be taken that the bones are evenly spaced and facing away from the following bone, or
   --  the result will look incorrect. This means that if each parent bone points toward its child, that is 180
   --  degrees off from what it should be, and could result in a trail that looks "inside-out."
   procedure Set_Skin (Self : Godot.GPUParticles3D.GPUParticles3D; Skin_Value : Godot.Skin.Skin'Class);

   --  Defines a skin to use with particle trails when trail_enabled is enabled. It will apply this skin to a
   --  skinned mesh assigned as a draw pass. This should be left empty if using RibbonTrailMesh or TubeTrailMesh.
   --  Note: Bones will be positioned in the trail in order based on the ID of the bone, no matter their position
   --  in the skeleton. Bone 0, followed by Bone 1, followed by Bone 2, etc. When making a skinned mesh for this
   --  purpose, care should be taken that the bones are evenly spaced and facing away from the following bone, or
   --  the result will look incorrect. This means that if each parent bone points toward its child, that is 180
   --  degrees off from what it should be, and could result in a trail that looks "inside-out."
   function Get_Skin (Self : Godot.GPUParticles3D.GPUParticles3D) return Godot.Skin.Skin'Class;

   --  Restarts the particle emission cycle, clearing existing particles. To avoid particles vanishing from the
   --  viewport, wait for the finished signal before calling.
   --  Note: The finished signal is only emitted by one_shot emitters.
   --  If Keep_Seed is true, the current random seed will be preserved. Useful for seeking and playback.
   procedure Restart (Self : Godot.GPUParticles3D.GPUParticles3D; Keep_Seed : Boolean := False);

   --  Returns the axis-aligned bounding box that contains all the particles that are active in the current
   --  frame.
   function Capture_Aabb (Self : Godot.GPUParticles3D.GPUParticles3D) return Godot.AABB;

   --  Path to another GPUParticles3D node that will be used as a subemitter (see
   --  ParticleProcessMaterial.sub_emitter_mode). Subemitters can be used to achieve effects such as fireworks,
   --  sparks on collision, bubbles popping into water drops, and more.
   --  Note: When sub_emitter is set, the target GPUParticles3D node will no longer emit particles on its own.
   procedure Set_Sub_Emitter (Self : Godot.GPUParticles3D.GPUParticles3D; Path : Godot.NodePath);

   --  Path to another GPUParticles3D node that will be used as a subemitter (see
   --  ParticleProcessMaterial.sub_emitter_mode). Subemitters can be used to achieve effects such as fireworks,
   --  sparks on collision, bubbles popping into water drops, and more.
   --  Note: When sub_emitter is set, the target GPUParticles3D node will no longer emit particles on its own.
   function Get_Sub_Emitter (Self : Godot.GPUParticles3D.GPUParticles3D) return Godot.NodePath;

   --  Emits a single particle. Whether Xform, Velocity, Color and Custom are applied depends on the value of
   --  Flags. See EmitFlags.
   --  The default ParticleProcessMaterial needs to have ParticleProcessMaterial.particle_flag_preserve_color set
   --  to true to correctly use the color given from this function.
   --  Additionally, it will use the contents of Custom as (rotation, lifetime, animation, lifetime randomness).
   --  Note: Emit_Particle is only supported on the Forward+ and Mobile rendering methods, not Compatibility.
   procedure Emit_Particle
     (Self        : Godot.GPUParticles3D.GPUParticles3D;
      Xform       : Godot.Transform3D;
      Velocity    : Godot.Vector3;
      Color_Value : Godot.Color;
      Custom      : Godot.Color;
      Flags       : Interfaces.Unsigned_32);

   --  If true, enables particle trails using a mesh skinning system. Designed to work with RibbonTrailMesh and
   --  TubeTrailMesh or with a custom skinned mesh if draw_skin is set.
   --  Note: BaseMaterial3D.use_particle_trails must also be enabled on the particle mesh's material. Otherwise,
   --  setting trail_enabled to true will have no effect.
   --  Note: Unlike GPUParticles2D, the number of trail sections and subdivisions is set in the RibbonTrailMesh
   --  or the TubeTrailMesh's properties. If draw_skin is set, the number of trail sections will be based on the
   --  number of bones in the skin.
   procedure Set_Trail_Enabled (Self : Godot.GPUParticles3D.GPUParticles3D; Enabled : Boolean);

   --  The amount of time the particle's trail should represent (in seconds). Only effective if trail_enabled is
   --  true.
   procedure Set_Trail_Lifetime (Self : Godot.GPUParticles3D.GPUParticles3D; Secs : Long_Float);

   --  If true, enables particle trails using a mesh skinning system. Designed to work with RibbonTrailMesh and
   --  TubeTrailMesh or with a custom skinned mesh if draw_skin is set.
   --  Note: BaseMaterial3D.use_particle_trails must also be enabled on the particle mesh's material. Otherwise,
   --  setting trail_enabled to true will have no effect.
   --  Note: Unlike GPUParticles2D, the number of trail sections and subdivisions is set in the RibbonTrailMesh
   --  or the TubeTrailMesh's properties. If draw_skin is set, the number of trail sections will be based on the
   --  number of bones in the skin.
   function Is_Trail_Enabled (Self : Godot.GPUParticles3D.GPUParticles3D) return Boolean;

   --  The amount of time the particle's trail should represent (in seconds). Only effective if trail_enabled is
   --  true.
   function Get_Trail_Lifetime (Self : Godot.GPUParticles3D.GPUParticles3D) return Long_Float;

   --  The alignment of particles. Use this for billboarding and aligning to velocity.
   procedure Set_Transform_Align
     (Self  : Godot.GPUParticles3D.GPUParticles3D;
      Align : Godot.GPUParticles3D.TransformAlign);

   --  The alignment of particles. Use this for billboarding and aligning to velocity.
   function Get_Transform_Align
     (Self : Godot.GPUParticles3D.GPUParticles3D) return Godot.GPUParticles3D.TransformAlign;

   --  In the case of billboarded particles, which custom channel to read from to calculate their angle.
   procedure Set_Transform_Align_Channel_Filter
     (Self           : Godot.GPUParticles3D.GPUParticles3D;
      Channel_Filter : Godot.RenderingServer.ParticlesTransformAlignCustomSrc);

   --  In the case of billboarded particles, which custom channel to read from to calculate their angle.
   function Get_Transform_Align_Channel_Filter
     (Self : Godot.GPUParticles3D.GPUParticles3D) return Godot.RenderingServer.ParticlesTransformAlignCustomSrc;

   --  When using transform align local billboard, which axis to use for the billboarding. Supports only X or Y.
   procedure Set_Transform_Align_Axis
     (Self  : Godot.GPUParticles3D.GPUParticles3D;
      Align : Godot.RenderingServer.ParticlesTransformAlignAxis);

   --  When using transform align local billboard, which axis to use for the billboarding. Supports only X or Y.
   function Get_Transform_Align_Axis
     (Self : Godot.GPUParticles3D.GPUParticles3D) return Godot.RenderingServer.ParticlesTransformAlignAxis;

   --  Sets this node's properties to match a given CPUParticles3D node.
   procedure Convert_From_Particles (Self : Godot.GPUParticles3D.GPUParticles3D; Particles : Godot.Node.Node'Class);

   --  The ratio of particles that should actually be emitted. If set to a value lower than 1.0, this will set
   --  the amount of emitted particles throughout the lifetime to amount * amount_ratio. Unlike changing amount,
   --  changing amount_ratio while emitting does not affect already-emitted particles and doesn't cause the
   --  particle system to restart. amount_ratio can be used to create effects that make the number of emitted
   --  particles vary over time.
   --  Note: Reducing the amount_ratio has no performance benefit, since resources need to be allocated and
   --  processed for the total amount of particles regardless of the amount_ratio. If you don't intend to change
   --  the number of particles emitted while the particles are emitting, make sure amount_ratio is set to 1 and
   --  change amount to your liking instead.
   procedure Set_Amount_Ratio (Self : Godot.GPUParticles3D.GPUParticles3D; Ratio : Float);

   --  The ratio of particles that should actually be emitted. If set to a value lower than 1.0, this will set
   --  the amount of emitted particles throughout the lifetime to amount * amount_ratio. Unlike changing amount,
   --  changing amount_ratio while emitting does not affect already-emitted particles and doesn't cause the
   --  particle system to restart. amount_ratio can be used to create effects that make the number of emitted
   --  particles vary over time.
   --  Note: Reducing the amount_ratio has no performance benefit, since resources need to be allocated and
   --  processed for the total amount of particles regardless of the amount_ratio. If you don't intend to change
   --  the number of particles emitted while the particles are emitting, make sure amount_ratio is set to 1 and
   --  change amount to your liking instead.
   function Get_Amount_Ratio (Self : Godot.GPUParticles3D.GPUParticles3D) return Float;

   --  Requests the particles to process for extra process time during a single frame.
   --  Process_Time defines the time that the particles will process while emitting is on. Process_Time_Residual
   --  defines the time that particles will process with emitting turned off for the simulation. When combined
   --  with speed_scale set to 0.0, this is useful to be able to seek a particle system timeline.
   procedure Request_Particles_Process
     (Self                  : Godot.GPUParticles3D.GPUParticles3D;
      Process_Time          : Float;
      Process_Time_Residual : Float := 0.0);

   --  Make Extended, an Ada type derived from GPUParticles3D, a new Godot class named Name. Give the procedures
   --  that override Godot's virtual methods (Ready => My_Ready'Access...); leave out the others. Instantiate at
   --  library level, and call Register when your library initializes at the Scene level (on the main thread).
   --  Runs_In_Editor: run the class's code in the editor too, as GDScript's @tool does.
   generic
      type Extended is new Godot.GPUParticles3D.GPUParticles3D with private;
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
        (Extended, Name, "GPUParticles3D", Runs_In_Editor, Notification, Is_Abstract, Is_Virtual, Icon, Image,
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

end Godot.GPUParticles3D;
