--  GENERATED from extension_api.json by tools/generate.py. DO NOT EDIT.
--  Regenerate with: make generate

with Godot.Callables;
with Godot.Classes;
with Godot.Global_Scope;
with Godot.Properties;
with Godot.Signals;
with Godot.VisualInstance3D;
limited with Godot.InputEvent;
limited with Godot.Material;

package Godot.GeometryInstance3D is

   --  Base node for geometry-based visual instances.
   --
   --  Base node for geometry-based visual instances. Shares some common functionality like visibility and custom
   --  materials.
   type GeometryInstance3D is new Godot.VisualInstance3D.VisualInstance3D with null record;

   type ShadowCastingSetting is
      --  Will not cast any shadows. Use this to improve performance for small geometry that is unlikely to
      --  cast noticeable shadows (such as debris).
     (SHADOW_CASTING_SETTING_OFF,
      --  Will cast shadows from all visible faces in the GeometryInstance3D.
      --  Will take culling into account, so faces not being rendered will not be taken into account when
      --  shadow casting.
      SHADOW_CASTING_SETTING_ON,
      --  Will cast shadows from all visible faces in the GeometryInstance3D.
      --  Will not take culling into account, so all faces will be taken into account when shadow casting.
      SHADOW_CASTING_SETTING_DOUBLE_SIDED,
      --  Will only show the shadows casted from this object.
      --  In other words, the actual mesh will not be visible, only the shadows casted from the mesh will be.
      SHADOW_CASTING_SETTING_SHADOWS_ONLY);
   for ShadowCastingSetting use
     (SHADOW_CASTING_SETTING_OFF => 0,
      SHADOW_CASTING_SETTING_ON => 1,
      SHADOW_CASTING_SETTING_DOUBLE_SIDED => 2,
      SHADOW_CASTING_SETTING_SHADOWS_ONLY => 3);
   for ShadowCastingSetting'Size use 64;

   type GIMode is
      --  Disabled global illumination mode. Use for dynamic objects that do not contribute to global
      --  illumination (such as characters). When using VoxelGI and SDFGI, the geometry will receive indirect
      --  lighting and reflections but the geometry will not be considered in GI baking.
     (GI_MODE_DISABLED,
      --  Baked global illumination mode. Use for static objects that contribute to global illumination (such
      --  as level geometry). This GI mode is effective when using VoxelGI, SDFGI and LightmapGI.
      GI_MODE_STATIC,
      --  Dynamic global illumination mode. Use for dynamic objects that contribute to global illumination.
      --  This GI mode is only effective when using VoxelGI, but it has a higher performance impact than
      --  GI_MODE_STATIC. When using other GI methods, this will act the same as GI_MODE_DISABLED. When using
      --  LightmapGI, the object will receive indirect lighting using lightmap probes instead of using the
      --  baked lightmap texture.
      GI_MODE_DYNAMIC);
   for GIMode use
     (GI_MODE_DISABLED => 0,
      GI_MODE_STATIC => 1,
      GI_MODE_DYNAMIC => 2);
   for GIMode'Size use 64;

   type LightmapScale is
      --  The standard texel density for lightmapping with LightmapGI.
     (LIGHTMAP_SCALE_1X,
      --  Multiplies texel density by 2x for lightmapping with LightmapGI. To ensure consistency in texel
      --  density, use this when scaling a mesh by a factor between 1.5 and 3.0.
      LIGHTMAP_SCALE_2X,
      --  Multiplies texel density by 4x for lightmapping with LightmapGI. To ensure consistency in texel
      --  density, use this when scaling a mesh by a factor between 3.0 and 6.0.
      LIGHTMAP_SCALE_4X,
      --  Multiplies texel density by 8x for lightmapping with LightmapGI. To ensure consistency in texel
      --  density, use this when scaling a mesh by a factor greater than 6.0.
      LIGHTMAP_SCALE_8X,
      --  Represents the size of the LightmapScale enum.
      LIGHTMAP_SCALE_MAX);
   for LightmapScale use
     (LIGHTMAP_SCALE_1X => 0,
      LIGHTMAP_SCALE_2X => 1,
      LIGHTMAP_SCALE_4X => 2,
      LIGHTMAP_SCALE_8X => 3,
      LIGHTMAP_SCALE_MAX => 4);
   for LightmapScale'Size use 64;

   type VisibilityRangeFadeMode is
      --  Will not fade itself nor its visibility dependencies, hysteresis will be used instead. This is the
      --  fastest approach to manual LOD, but it can result in noticeable LOD transitions depending on how the
      --  LOD meshes are authored. See visibility_range_begin and Node3D.visibility_parent for more
      --  information.
     (VISIBILITY_RANGE_FADE_DISABLED,
      --  Will fade-out itself when reaching the limits of its own visibility range. This is slower than
      --  VISIBILITY_RANGE_FADE_DISABLED, but it can provide smoother transitions. The fading range is
      --  determined by visibility_range_begin_margin and visibility_range_end_margin.
      --  Note: Only supported when using the Forward+ rendering method. When using the Mobile or
      --  Compatibility rendering method, this mode acts like VISIBILITY_RANGE_FADE_DISABLED but with
      --  hysteresis disabled.
      VISIBILITY_RANGE_FADE_SELF,
      --  Will fade-in its visibility dependencies (see Node3D.visibility_parent) when reaching the limits of
      --  its own visibility range. This is slower than VISIBILITY_RANGE_FADE_DISABLED, but it can provide
      --  smoother transitions. The fading range is determined by visibility_range_begin_margin and
      --  visibility_range_end_margin.
      --  Note: Only supported when using the Forward+ rendering method. When using the Mobile or
      --  Compatibility rendering method, this mode acts like VISIBILITY_RANGE_FADE_DISABLED but with
      --  hysteresis disabled.
      VISIBILITY_RANGE_FADE_DEPENDENCIES);
   for VisibilityRangeFadeMode use
     (VISIBILITY_RANGE_FADE_DISABLED => 0,
      VISIBILITY_RANGE_FADE_SELF => 1,
      VISIBILITY_RANGE_FADE_DEPENDENCIES => 2);
   for VisibilityRangeFadeMode'Size use 64;

   --  A new GeometryInstance3D, like GeometryInstance3D.new () in GDScript.
   function Create return GeometryInstance3D'Class;

   --  The material override for the whole geometry.
   --  If a material is assigned to this property, it will be used instead of any material set in any material
   --  slot of the mesh.
   procedure Set_Material_Override
     (Self           : Godot.GeometryInstance3D.GeometryInstance3D;
      Material_Value : Godot.Material.Material'Class);

   --  The material override for the whole geometry.
   --  If a material is assigned to this property, it will be used instead of any material set in any material
   --  slot of the mesh.
   function Get_Material_Override
     (Self : Godot.GeometryInstance3D.GeometryInstance3D) return Godot.Material.Material'Class;

   --  The material overlay for the whole geometry.
   --  If a material is assigned to this property, it will be rendered on top of any other active material for
   --  all the surfaces.
   procedure Set_Material_Overlay
     (Self           : Godot.GeometryInstance3D.GeometryInstance3D;
      Material_Value : Godot.Material.Material'Class);

   --  The material overlay for the whole geometry.
   --  If a material is assigned to this property, it will be rendered on top of any other active material for
   --  all the surfaces.
   function Get_Material_Overlay
     (Self : Godot.GeometryInstance3D.GeometryInstance3D) return Godot.Material.Material'Class;

   --  The mode used to cast shadows from this instance.
   procedure Set_Cast_Shadows_Setting
     (Self                   : Godot.GeometryInstance3D.GeometryInstance3D;
      Shadow_Casting_Setting : Godot.GeometryInstance3D.ShadowCastingSetting);

   --  The mode used to cast shadows from this instance.
   function Get_Cast_Shadows_Setting
     (Self : Godot.GeometryInstance3D.GeometryInstance3D) return Godot.GeometryInstance3D.ShadowCastingSetting;

   --  Changes how quickly the mesh transitions to a lower level of detail. A value of 0 will force the mesh to
   --  its lowest level of detail, a value of 1 will use the default settings, and larger values will keep the
   --  mesh in a higher level of detail at farther distances.
   --  Useful for testing level of detail transitions in the editor.
   procedure Set_Lod_Bias (Self : Godot.GeometryInstance3D.GeometryInstance3D; Bias : Float);

   --  Changes how quickly the mesh transitions to a lower level of detail. A value of 0 will force the mesh to
   --  its lowest level of detail, a value of 1 will use the default settings, and larger values will keep the
   --  mesh in a higher level of detail at farther distances.
   --  Useful for testing level of detail transitions in the editor.
   function Get_Lod_Bias (Self : Godot.GeometryInstance3D.GeometryInstance3D) return Float;

   --  The transparency applied to the whole geometry (as a multiplier of the materials' existing transparency).
   --  0.0 is fully opaque, while 1.0 is fully transparent. Values greater than 0.0 (exclusive) will force the
   --  geometry's materials to go through the transparent pipeline, which is slower to render and can exhibit
   --  rendering issues due to incorrect transparency sorting. However, unlike using a transparent material,
   --  setting transparency to a value greater than 0.0 (exclusive) will not disable shadow rendering.
   --  In spatial shaders, 1.0 - transparency is set as the default value of the ALPHA built-in.
   --  Note: transparency is clamped between 0.0 and 1.0, so this property cannot be used to make transparent
   --  materials more opaque than they originally are.
   --  Note: Only supported when using the Forward+ rendering method. When using the Mobile or Compatibility
   --  rendering method, transparency is ignored and is considered as always being 0.0.
   procedure Set_Transparency (Self : Godot.GeometryInstance3D.GeometryInstance3D; Transparency : Float);

   --  The transparency applied to the whole geometry (as a multiplier of the materials' existing transparency).
   --  0.0 is fully opaque, while 1.0 is fully transparent. Values greater than 0.0 (exclusive) will force the
   --  geometry's materials to go through the transparent pipeline, which is slower to render and can exhibit
   --  rendering issues due to incorrect transparency sorting. However, unlike using a transparent material,
   --  setting transparency to a value greater than 0.0 (exclusive) will not disable shadow rendering.
   --  In spatial shaders, 1.0 - transparency is set as the default value of the ALPHA built-in.
   --  Note: transparency is clamped between 0.0 and 1.0, so this property cannot be used to make transparent
   --  materials more opaque than they originally are.
   --  Note: Only supported when using the Forward+ rendering method. When using the Mobile or Compatibility
   --  rendering method, transparency is ignored and is considered as always being 0.0.
   function Get_Transparency (Self : Godot.GeometryInstance3D.GeometryInstance3D) return Float;

   --  Margin for the visibility_range_end threshold. The GeometryInstance3D will only change its visibility
   --  state when it goes over or under the visibility_range_end threshold by this amount.
   --  If visibility_range_fade_mode is VISIBILITY_RANGE_FADE_DISABLED, this acts as a hysteresis distance. If
   --  visibility_range_fade_mode is VISIBILITY_RANGE_FADE_SELF or VISIBILITY_RANGE_FADE_DEPENDENCIES, this acts
   --  as a fade transition distance and must be set to a value greater than 0.0 for the effect to be noticeable.
   procedure Set_Visibility_Range_End_Margin (Self : Godot.GeometryInstance3D.GeometryInstance3D; Distance : Float);

   --  Margin for the visibility_range_end threshold. The GeometryInstance3D will only change its visibility
   --  state when it goes over or under the visibility_range_end threshold by this amount.
   --  If visibility_range_fade_mode is VISIBILITY_RANGE_FADE_DISABLED, this acts as a hysteresis distance. If
   --  visibility_range_fade_mode is VISIBILITY_RANGE_FADE_SELF or VISIBILITY_RANGE_FADE_DEPENDENCIES, this acts
   --  as a fade transition distance and must be set to a value greater than 0.0 for the effect to be noticeable.
   function Get_Visibility_Range_End_Margin (Self : Godot.GeometryInstance3D.GeometryInstance3D) return Float;

   --  Distance from which the GeometryInstance3D will be hidden, taking visibility_range_end_margin into account
   --  as well. The default value of 0 is used to disable the range check.
   procedure Set_Visibility_Range_End (Self : Godot.GeometryInstance3D.GeometryInstance3D; Distance : Float);

   --  Distance from which the GeometryInstance3D will be hidden, taking visibility_range_end_margin into account
   --  as well. The default value of 0 is used to disable the range check.
   function Get_Visibility_Range_End (Self : Godot.GeometryInstance3D.GeometryInstance3D) return Float;

   --  Margin for the visibility_range_begin threshold. The GeometryInstance3D will only change its visibility
   --  state when it goes over or under the visibility_range_begin threshold by this amount.
   --  If visibility_range_fade_mode is VISIBILITY_RANGE_FADE_DISABLED, this acts as a hysteresis distance. If
   --  visibility_range_fade_mode is VISIBILITY_RANGE_FADE_SELF or VISIBILITY_RANGE_FADE_DEPENDENCIES, this acts
   --  as a fade transition distance and must be set to a value greater than 0.0 for the effect to be noticeable.
   procedure Set_Visibility_Range_Begin_Margin (Self : Godot.GeometryInstance3D.GeometryInstance3D; Distance : Float);

   --  Margin for the visibility_range_begin threshold. The GeometryInstance3D will only change its visibility
   --  state when it goes over or under the visibility_range_begin threshold by this amount.
   --  If visibility_range_fade_mode is VISIBILITY_RANGE_FADE_DISABLED, this acts as a hysteresis distance. If
   --  visibility_range_fade_mode is VISIBILITY_RANGE_FADE_SELF or VISIBILITY_RANGE_FADE_DEPENDENCIES, this acts
   --  as a fade transition distance and must be set to a value greater than 0.0 for the effect to be noticeable.
   function Get_Visibility_Range_Begin_Margin (Self : Godot.GeometryInstance3D.GeometryInstance3D) return Float;

   --  Starting distance from which the GeometryInstance3D will be visible, taking visibility_range_begin_margin
   --  into account as well. The default value of 0 is used to disable the range check.
   procedure Set_Visibility_Range_Begin (Self : Godot.GeometryInstance3D.GeometryInstance3D; Distance : Float);

   --  Starting distance from which the GeometryInstance3D will be visible, taking visibility_range_begin_margin
   --  into account as well. The default value of 0 is used to disable the range check.
   function Get_Visibility_Range_Begin (Self : Godot.GeometryInstance3D.GeometryInstance3D) return Float;

   --  Controls which instances will be faded when approaching the limits of the visibility range.
   procedure Set_Visibility_Range_Fade_Mode
     (Self : Godot.GeometryInstance3D.GeometryInstance3D;
      Mode : Godot.GeometryInstance3D.VisibilityRangeFadeMode);

   --  Controls which instances will be faded when approaching the limits of the visibility range.
   function Get_Visibility_Range_Fade_Mode
     (Self : Godot.GeometryInstance3D.GeometryInstance3D) return Godot.GeometryInstance3D.VisibilityRangeFadeMode;

   --  Set the value of a shader uniform for this instance only (per-instance uniform
   --  ($DOCS_URL/tutorials/shaders/shader_reference/shading_language.html#per-instance-uniforms)). See also
   --  ShaderMaterial.Set_Shader_Parameter to assign a uniform on all instances using the same ShaderMaterial.
   --  Note: For a shader uniform to be assignable on a per-instance basis, it must be defined with instance
   --  uniform ... rather than uniform ... in the shader code.
   --  Note: Name is case-sensitive and must match the name of the uniform in the code exactly (not the
   --  capitalized name in the inspector).
   --  Note: Per-instance shader uniforms are only available in Spatial and CanvasItem shaders, but not for Fog,
   --  Sky, or Particles shaders.
   procedure Set_Instance_Shader_Parameter
     (Self  : Godot.GeometryInstance3D.GeometryInstance3D;
      Name  : Godot.StringName;
      Value : Godot.Variant);

   --  Get the value of a shader parameter as set on this instance.
   function Get_Instance_Shader_Parameter
     (Self : Godot.GeometryInstance3D.GeometryInstance3D;
      Name : Godot.StringName) return Godot.Variant;

   --  The extra distance added to the GeometryInstance3D's bounding box (AABB) to increase its cull box.
   procedure Set_Extra_Cull_Margin (Self : Godot.GeometryInstance3D.GeometryInstance3D; Margin : Float);

   --  The extra distance added to the GeometryInstance3D's bounding box (AABB) to increase its cull box.
   function Get_Extra_Cull_Margin (Self : Godot.GeometryInstance3D.GeometryInstance3D) return Float;

   --  The texel density to use for lightmapping in LightmapGI. Greater scale values provide higher resolution in
   --  the lightmap, which can result in sharper shadows for lights that have both direct and indirect light
   --  baked. However, greater scale values will also increase the space taken by the mesh in the lightmap
   --  texture, which increases the memory, storage, and bake time requirements. When using a single mesh at
   --  different scales, consider adjusting this value to keep the lightmap texel density consistent across
   --  meshes.
   --  For example, doubling gi_lightmap_texel_scale doubles the lightmap texture resolution for this object on
   --  each axis, so it will quadruple the texel count.
   procedure Set_Lightmap_Texel_Scale (Self : Godot.GeometryInstance3D.GeometryInstance3D; Scale : Float);

   --  The texel density to use for lightmapping in LightmapGI. Greater scale values provide higher resolution in
   --  the lightmap, which can result in sharper shadows for lights that have both direct and indirect light
   --  baked. However, greater scale values will also increase the space taken by the mesh in the lightmap
   --  texture, which increases the memory, storage, and bake time requirements. When using a single mesh at
   --  different scales, consider adjusting this value to keep the lightmap texel density consistent across
   --  meshes.
   --  For example, doubling gi_lightmap_texel_scale doubles the lightmap texture resolution for this object on
   --  each axis, so it will quadruple the texel count.
   function Get_Lightmap_Texel_Scale (Self : Godot.GeometryInstance3D.GeometryInstance3D) return Float;

   --  The texel density to use for lightmapping in LightmapGI.
   procedure Set_Lightmap_Scale
     (Self  : Godot.GeometryInstance3D.GeometryInstance3D;
      Scale : Godot.GeometryInstance3D.LightmapScale);

   --  The texel density to use for lightmapping in LightmapGI.
   function Get_Lightmap_Scale
     (Self : Godot.GeometryInstance3D.GeometryInstance3D) return Godot.GeometryInstance3D.LightmapScale;

   --  The global illumination mode to use for the whole geometry. To avoid inconsistent results, use a mode that
   --  matches the purpose of the mesh during gameplay (static/dynamic).
   --  Note: Lights' bake mode will also affect the global illumination rendering. See Light3D.light_bake_mode.
   procedure Set_Gi_Mode (Self : Godot.GeometryInstance3D.GeometryInstance3D; Mode : Godot.GeometryInstance3D.GIMode);

   --  The global illumination mode to use for the whole geometry. To avoid inconsistent results, use a mode that
   --  matches the purpose of the mesh during gameplay (static/dynamic).
   --  Note: Lights' bake mode will also affect the global illumination rendering. See Light3D.light_bake_mode.
   function Get_Gi_Mode (Self : Godot.GeometryInstance3D.GeometryInstance3D) return Godot.GeometryInstance3D.GIMode;

   --  If true, disables occlusion culling for this instance. Useful for gizmos that must be rendered even when
   --  occlusion culling is in use.
   --  Note: ignore_occlusion_culling does not affect frustum culling (which is what happens when an object is
   --  not visible given the camera's angle). To avoid frustum culling, set custom_aabb to a very large AABB that
   --  covers your entire game world such as AABB(-10000, -10000, -10000, 20000, 20000, 20000).
   procedure Set_Ignore_Occlusion_Culling
     (Self           : Godot.GeometryInstance3D.GeometryInstance3D;
      Ignore_Culling : Boolean);

   --  If true, disables occlusion culling for this instance. Useful for gizmos that must be rendered even when
   --  occlusion culling is in use.
   --  Note: ignore_occlusion_culling does not affect frustum culling (which is what happens when an object is
   --  not visible given the camera's angle). To avoid frustum culling, set custom_aabb to a very large AABB that
   --  covers your entire game world such as AABB(-10000, -10000, -10000, 20000, 20000, 20000).
   function Is_Ignoring_Occlusion_Culling (Self : Godot.GeometryInstance3D.GeometryInstance3D) return Boolean;

   --  Overrides the bounding box of this node with a custom one. This can be used to avoid the expensive AABB
   --  recalculation that happens when a skeleton is used with a MeshInstance3D or to have precise control over
   --  the MeshInstance3D's bounding box. To use the default AABB, set value to an AABB with all fields set to
   --  0.0. To avoid frustum culling, set custom_aabb to a very large AABB that covers your entire game world
   --  such as AABB(-10000, -10000, -10000, 20000, 20000, 20000). To disable all forms of culling (including
   --  occlusion and layer culling), call RenderingServer.Instance_Set_Ignore_Culling on the GeometryInstance3D's
   --  RID.
   procedure Set_Custom_Aabb (Self : Godot.GeometryInstance3D.GeometryInstance3D; Aabb_Value : Godot.AABB);

   --  Overrides the bounding box of this node with a custom one. This can be used to avoid the expensive AABB
   --  recalculation that happens when a skeleton is used with a MeshInstance3D or to have precise control over
   --  the MeshInstance3D's bounding box. To use the default AABB, set value to an AABB with all fields set to
   --  0.0. To avoid frustum culling, set custom_aabb to a very large AABB that covers your entire game world
   --  such as AABB(-10000, -10000, -10000, 20000, 20000, 20000). To disable all forms of culling (including
   --  occlusion and layer culling), call RenderingServer.Instance_Set_Ignore_Culling on the GeometryInstance3D's
   --  RID.
   function Get_Custom_Aabb (Self : Godot.GeometryInstance3D.GeometryInstance3D) return Godot.AABB;

   --  Make Extended, an Ada type derived from GeometryInstance3D, a new Godot class named Name. Give the
   --  procedures that override Godot's virtual methods (Ready => My_Ready'Access...); leave out the others.
   --  Instantiate at library level, and call Register when your library initializes at the Scene level (on the
   --  main thread).
   --  Runs_In_Editor: run the class's code in the editor too, as GDScript's @tool does.
   generic
      type Extended is new Godot.GeometryInstance3D.GeometryInstance3D with private;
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
        (Extended, Name, "GeometryInstance3D", Runs_In_Editor, Notification, Is_Abstract, Is_Virtual, Icon, Image,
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

end Godot.GeometryInstance3D;
