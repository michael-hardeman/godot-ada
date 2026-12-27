--  GENERATED from extension_api.json by tools/generate.py. DO NOT EDIT.
--  Regenerate with: make generate

with Godot.Callables;
with Godot.Classes;
with Godot.Global_Scope;
with Godot.Properties;
with Godot.Signals;
with Godot.VisualInstance3D;
with Interfaces;
limited with Godot.InputEvent;
limited with Godot.Texture2D;

package Godot.Light3D is

   --  Provides a base class for different kinds of light nodes.
   --
   --  Light3D is the abstract base class for light nodes. As it can't be instantiated, it shouldn't be used
   --  directly. Other types of light nodes inherit from it. Light3D contains the common variables and parameters
   --  used for lighting.
   type Light3D is new Godot.VisualInstance3D.VisualInstance3D with null record;

   type Param is
      --  Constant for accessing light_energy.
     (PARAM_ENERGY,
      --  Constant for accessing light_indirect_energy.
      PARAM_INDIRECT_ENERGY,
      --  Constant for accessing light_volumetric_fog_energy.
      PARAM_VOLUMETRIC_FOG_ENERGY,
      --  Constant for accessing light_specular.
      PARAM_SPECULAR,
      --  Constant for accessing OmniLight3D.omni_range or SpotLight3D.spot_range.
      PARAM_RANGE,
      --  Constant for accessing light_size.
      PARAM_SIZE,
      --  Constant for accessing OmniLight3D.omni_attenuation or SpotLight3D.spot_attenuation.
      PARAM_ATTENUATION,
      --  Constant for accessing SpotLight3D.spot_angle.
      PARAM_SPOT_ANGLE,
      --  Constant for accessing SpotLight3D.spot_angle_attenuation.
      PARAM_SPOT_ATTENUATION,
      --  Constant for accessing DirectionalLight3D.directional_shadow_max_distance.
      PARAM_SHADOW_MAX_DISTANCE,
      --  Constant for accessing DirectionalLight3D.directional_shadow_split_1.
      PARAM_SHADOW_SPLIT_1_OFFSET,
      --  Constant for accessing DirectionalLight3D.directional_shadow_split_2.
      PARAM_SHADOW_SPLIT_2_OFFSET,
      --  Constant for accessing DirectionalLight3D.directional_shadow_split_3.
      PARAM_SHADOW_SPLIT_3_OFFSET,
      --  Constant for accessing DirectionalLight3D.directional_shadow_fade_start.
      PARAM_SHADOW_FADE_START,
      --  Constant for accessing shadow_normal_bias.
      PARAM_SHADOW_NORMAL_BIAS,
      --  Constant for accessing shadow_bias.
      PARAM_SHADOW_BIAS,
      --  Constant for accessing DirectionalLight3D.directional_shadow_pancake_size.
      PARAM_SHADOW_PANCAKE_SIZE,
      --  Constant for accessing shadow_opacity.
      PARAM_SHADOW_OPACITY,
      --  Constant for accessing shadow_blur.
      PARAM_SHADOW_BLUR,
      --  Constant for accessing shadow_transmittance_bias.
      PARAM_TRANSMITTANCE_BIAS,
      --  Constant for accessing light_intensity_lumens and light_intensity_lux. Only used when
      --  ProjectSettings.rendering/lights_and_shadows/use_physical_light_units is true.
      PARAM_INTENSITY,
      --  Constant for accessing shadow_contact_shadows_blur.
      PARAM_CONTACT_SHADOW_BLUR,
      --  Represents the size of the Param enum.
      PARAM_MAX);
   for Param use
     (PARAM_ENERGY => 0,
      PARAM_INDIRECT_ENERGY => 1,
      PARAM_VOLUMETRIC_FOG_ENERGY => 2,
      PARAM_SPECULAR => 3,
      PARAM_RANGE => 4,
      PARAM_SIZE => 5,
      PARAM_ATTENUATION => 6,
      PARAM_SPOT_ANGLE => 7,
      PARAM_SPOT_ATTENUATION => 8,
      PARAM_SHADOW_MAX_DISTANCE => 9,
      PARAM_SHADOW_SPLIT_1_OFFSET => 10,
      PARAM_SHADOW_SPLIT_2_OFFSET => 11,
      PARAM_SHADOW_SPLIT_3_OFFSET => 12,
      PARAM_SHADOW_FADE_START => 13,
      PARAM_SHADOW_NORMAL_BIAS => 14,
      PARAM_SHADOW_BIAS => 15,
      PARAM_SHADOW_PANCAKE_SIZE => 16,
      PARAM_SHADOW_OPACITY => 17,
      PARAM_SHADOW_BLUR => 18,
      PARAM_TRANSMITTANCE_BIAS => 19,
      PARAM_INTENSITY => 20,
      PARAM_CONTACT_SHADOW_BLUR => 21,
      PARAM_MAX => 22);
   for Param'Size use 64;

   type BakeMode is
      --  Light is ignored when baking. This is the fastest mode, but the light will not be taken into account
      --  when baking global illumination. This mode should generally be used for dynamic lights that change
      --  quickly, as the effect of global illumination is less noticeable on those lights.
      --  Note: Hiding a light does not affect baking LightmapGI. Hiding a light will still affect baking
      --  VoxelGI and SDFGI (see Environment.sdfgi_enabled).
     (BAKE_DISABLED,
      --  Light is taken into account in static baking (VoxelGI, LightmapGI, SDFGI
      --  (Environment.sdfgi_enabled)). The light can be moved around or modified, but its global illumination
      --  will not update in real-time.
      --  Note: The light is not baked in LightmapGI if editor_only is true.
      --  Note: When using LightmapGI, both the direct and indirect light are baked. Since direct light is
      --  baked, the light doesn't display a specular lobe by default on static lightmapped meshes
      --  (LightmapGI.specular_intensity can be enabled to get an approximation). The light will also not be
      --  able to cast shadows for dynamic objects onto static objects, although dynamic objects can still
      --  receive real-time shadows from other static or dynamic objects. Since real-time light computations
      --  are skipped on static lightmapped meshes, this bake mode improves runtime performance compared to
      --  BAKE_DYNAMIC and BAKE_DISABLED.
      BAKE_STATIC,
      --  Light is taken into account in dynamic baking (VoxelGI and SDFGI (Environment.sdfgi_enabled)). The
      --  light can be moved around or modified with global illumination updating in real-time. The light's
      --  global illumination appearance will be slightly different compared to BAKE_STATIC. This has a
      --  greater performance cost compared to BAKE_STATIC. When using SDFGI, the update speed of dynamic
      --  lights is affected by ProjectSettings.rendering/global_illumination/sdfgi/frames_to_update_lights.
      --  Note: When using LightmapGI, the light's indirect light is baked, but direct light and shadows
      --  remain real-time. This mode allows performing subtle changes to a light's color, energy, and
      --  position while still looking fairly correct. For example, you can use this to create flickering
      --  static torches that have their indirect light baked.
      BAKE_DYNAMIC);
   for BakeMode use
     (BAKE_DISABLED => 0,
      BAKE_STATIC => 1,
      BAKE_DYNAMIC => 2);
   for BakeMode'Size use 64;

   --  If true, the light only appears in the editor and will not be visible at runtime. If true, the light will
   --  never be baked in LightmapGI regardless of its light_bake_mode.
   procedure Set_Editor_Only (Self : Godot.Light3D.Light3D; Editor_Only : Boolean);

   --  If true, the light only appears in the editor and will not be visible at runtime. If true, the light will
   --  never be baked in LightmapGI regardless of its light_bake_mode.
   function Is_Editor_Only (Self : Godot.Light3D.Light3D) return Boolean;

   --  Sets the value of the specified Light3D.Param parameter.
   procedure Set_Param
     (Self        : Godot.Light3D.Light3D;
      Param_Value : Godot.Light3D.Param;
      Value       : Float);

   --  Returns the value of the specified Light3D.Param parameter.
   function Get_Param (Self : Godot.Light3D.Light3D; Param_Value : Godot.Light3D.Param) return Float;

   --  If true, the light will cast real-time shadows. This has a significant performance cost. Only enable
   --  shadow rendering when it makes a noticeable difference in the scene's appearance, and consider using
   --  distance_fade_enabled to hide the light when far away from the Camera3D.
   procedure Set_Shadow (Self : Godot.Light3D.Light3D; Enabled : Boolean);

   --  If true, the light will cast real-time shadows. This has a significant performance cost. Only enable
   --  shadow rendering when it makes a noticeable difference in the scene's appearance, and consider using
   --  distance_fade_enabled to hide the light when far away from the Camera3D.
   function Has_Shadow (Self : Godot.Light3D.Light3D) return Boolean;

   --  If true, the light's effect is reversed, darkening areas and casting bright shadows.
   procedure Set_Negative (Self : Godot.Light3D.Light3D; Enabled : Boolean);

   --  If true, the light's effect is reversed, darkening areas and casting bright shadows.
   function Is_Negative (Self : Godot.Light3D.Light3D) return Boolean;

   --  The light will affect objects in the selected layers.
   --  Note: The light cull mask is ignored by VoxelGI, SDFGI, LightmapGI, and volumetric fog. These will always
   --  render lights in a way that ignores the cull mask. See also VisualInstance3D.layers.
   procedure Set_Cull_Mask (Self : Godot.Light3D.Light3D; Cull_Mask : Interfaces.Unsigned_32);

   --  The light will affect objects in the selected layers.
   --  Note: The light cull mask is ignored by VoxelGI, SDFGI, LightmapGI, and volumetric fog. These will always
   --  render lights in a way that ignores the cull mask. See also VisualInstance3D.layers.
   function Get_Cull_Mask (Self : Godot.Light3D.Light3D) return Interfaces.Unsigned_32;

   --  If true, the light will smoothly fade away when far from the active Camera3D starting at
   --  distance_fade_begin. This acts as a form of level of detail (LOD). The light will fade out over
   --  distance_fade_begin + distance_fade_length, after which it will be culled and not sent to the shader at
   --  all. Use this to reduce the number of active lights in a scene and thus improve performance.
   --  Note: Only effective for OmniLight3D and SpotLight3D.
   procedure Set_Enable_Distance_Fade (Self : Godot.Light3D.Light3D; Enable : Boolean);

   --  If true, the light will smoothly fade away when far from the active Camera3D starting at
   --  distance_fade_begin. This acts as a form of level of detail (LOD). The light will fade out over
   --  distance_fade_begin + distance_fade_length, after which it will be culled and not sent to the shader at
   --  all. Use this to reduce the number of active lights in a scene and thus improve performance.
   --  Note: Only effective for OmniLight3D and SpotLight3D.
   function Is_Distance_Fade_Enabled (Self : Godot.Light3D.Light3D) return Boolean;

   --  The distance from the camera at which the light begins to fade away (in 3D units).
   --  Note: Only effective for OmniLight3D and SpotLight3D.
   procedure Set_Distance_Fade_Begin (Self : Godot.Light3D.Light3D; Distance : Float);

   --  The distance from the camera at which the light begins to fade away (in 3D units).
   --  Note: Only effective for OmniLight3D and SpotLight3D.
   function Get_Distance_Fade_Begin (Self : Godot.Light3D.Light3D) return Float;

   --  The distance from the camera at which the light's shadow cuts off (in 3D units). Set this to a value lower
   --  than distance_fade_begin + distance_fade_length to further improve performance, as shadow rendering is
   --  often more expensive than light rendering itself.
   --  Note: Only effective for OmniLight3D and SpotLight3D, and only when shadow_enabled is true.
   procedure Set_Distance_Fade_Shadow (Self : Godot.Light3D.Light3D; Distance : Float);

   --  The distance from the camera at which the light's shadow cuts off (in 3D units). Set this to a value lower
   --  than distance_fade_begin + distance_fade_length to further improve performance, as shadow rendering is
   --  often more expensive than light rendering itself.
   --  Note: Only effective for OmniLight3D and SpotLight3D, and only when shadow_enabled is true.
   function Get_Distance_Fade_Shadow (Self : Godot.Light3D.Light3D) return Float;

   --  Distance over which the light and its shadow fades. The light's energy and shadow's opacity is
   --  progressively reduced over this distance and is completely invisible at the end.
   --  Note: Only effective for OmniLight3D and SpotLight3D.
   procedure Set_Distance_Fade_Length (Self : Godot.Light3D.Light3D; Distance : Float);

   --  Distance over which the light and its shadow fades. The light's energy and shadow's opacity is
   --  progressively reduced over this distance and is completely invisible at the end.
   --  Note: Only effective for OmniLight3D and SpotLight3D.
   function Get_Distance_Fade_Length (Self : Godot.Light3D.Light3D) return Float;

   --  The light's color in nonlinear sRGB encoding. An overbright color can be used to achieve a result
   --  equivalent to increasing the light's light_energy.
   procedure Set_Color (Self : Godot.Light3D.Light3D; Color_Value : Godot.Color);

   --  The light's color in nonlinear sRGB encoding. An overbright color can be used to achieve a result
   --  equivalent to increasing the light's light_energy.
   function Get_Color (Self : Godot.Light3D.Light3D) return Godot.Color;

   --  If true, reverses the backface culling of the mesh. This can be useful when you have a flat mesh that has
   --  a light behind it. If you need to cast a shadow on both sides of the mesh, set the mesh to use
   --  double-sided shadows with GeometryInstance3D.SHADOW_CASTING_SETTING_DOUBLE_SIDED.
   procedure Set_Shadow_Reverse_Cull_Face (Self : Godot.Light3D.Light3D; Enable : Boolean);

   --  If true, reverses the backface culling of the mesh. This can be useful when you have a flat mesh that has
   --  a light behind it. If you need to cast a shadow on both sides of the mesh, set the mesh to use
   --  double-sided shadows with GeometryInstance3D.SHADOW_CASTING_SETTING_DOUBLE_SIDED.
   function Get_Shadow_Reverse_Cull_Face (Self : Godot.Light3D.Light3D) return Boolean;

   --  The light will only cast shadows using objects in the selected layers.
   procedure Set_Shadow_Caster_Mask (Self : Godot.Light3D.Light3D; Caster_Mask : Interfaces.Unsigned_32);

   --  The light will only cast shadows using objects in the selected layers.
   function Get_Shadow_Caster_Mask (Self : Godot.Light3D.Light3D) return Interfaces.Unsigned_32;

   --  Enables screen-space contact shadows for this light. Only used when
   --  ProjectSettings.rendering/lights_and_shadows/contact_shadow/enabled is enabled.
   procedure Set_Allow_Contact_Shadows (Self : Godot.Light3D.Light3D; Enabled : Boolean);

   --  Enables screen-space contact shadows for this light. Only used when
   --  ProjectSettings.rendering/lights_and_shadows/contact_shadow/enabled is enabled.
   function Get_Allow_Contact_Shadows (Self : Godot.Light3D.Light3D) return Boolean;

   --  The light's bake mode. This will affect the global illumination techniques that have an effect on the
   --  light's rendering.
   --  Note: Meshes' global illumination mode will also affect the global illumination rendering. See
   --  GeometryInstance3D.gi_mode.
   procedure Set_Bake_Mode (Self : Godot.Light3D.Light3D; Bake_Mode : Godot.Light3D.BakeMode);

   --  The light's bake mode. This will affect the global illumination techniques that have an effect on the
   --  light's rendering.
   --  Note: Meshes' global illumination mode will also affect the global illumination rendering. See
   --  GeometryInstance3D.gi_mode.
   function Get_Bake_Mode (Self : Godot.Light3D.Light3D) return Godot.Light3D.BakeMode;

   --  Texture2D projected by light. shadow_enabled must be on for the projector to work. Light projectors make
   --  the light appear as if it is shining through a colored but transparent object, almost like light shining
   --  through stained-glass.
   --  Note: Unlike BaseMaterial3D whose filter mode can be adjusted on a per-material basis, the filter mode for
   --  light projector textures is set globally with ProjectSettings.rendering/textures/light_projectors/filter.
   --  Note: Light projector textures are only supported in the Forward+ and Mobile rendering methods, not
   --  Compatibility.
   procedure Set_Projector (Self : Godot.Light3D.Light3D; Projector : Godot.Texture2D.Texture2D'Class);

   --  Texture2D projected by light. shadow_enabled must be on for the projector to work. Light projectors make
   --  the light appear as if it is shining through a colored but transparent object, almost like light shining
   --  through stained-glass.
   --  Note: Unlike BaseMaterial3D whose filter mode can be adjusted on a per-material basis, the filter mode for
   --  light projector textures is set globally with ProjectSettings.rendering/textures/light_projectors/filter.
   --  Note: Light projector textures are only supported in the Forward+ and Mobile rendering methods, not
   --  Compatibility.
   function Get_Projector (Self : Godot.Light3D.Light3D) return Godot.Texture2D.Texture2D'Class;

   --  Sets the color temperature of the light source, measured in Kelvin. This is used to calculate a correlated
   --  color temperature which tints the light_color.
   --  The sun on a cloudy day is approximately 6500 Kelvin, on a clear day it is between 5500 to 6000 Kelvin,
   --  and on a clear day at sunrise or sunset it ranges to around 1850 Kelvin.
   procedure Set_Temperature (Self : Godot.Light3D.Light3D; Temperature : Float);

   --  Sets the color temperature of the light source, measured in Kelvin. This is used to calculate a correlated
   --  color temperature which tints the light_color.
   --  The sun on a cloudy day is approximately 6500 Kelvin, on a clear day it is between 5500 to 6000 Kelvin,
   --  and on a clear day at sunrise or sunset it ranges to around 1850 Kelvin.
   function Get_Temperature (Self : Godot.Light3D.Light3D) return Float;

   --  Returns the Color of an idealized blackbody at the given light_temperature. This value is calculated
   --  internally based on the light_temperature. This Color is multiplied by light_color before being sent to
   --  the RenderingServer.
   function Get_Correlated_Color (Self : Godot.Light3D.Light3D) return Godot.Color;

   --  Make Extended, an Ada type derived from Light3D, a new Godot class named Name. Give the procedures that
   --  override Godot's virtual methods (Ready => My_Ready'Access...); leave out the others. Instantiate at
   --  library level, and call Register when your library initializes at the Scene level (on the main thread).
   --  Runs_In_Editor: run the class's code in the editor too, as GDScript's @tool does.
   generic
      type Extended is new Godot.Light3D.Light3D with private;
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
        (Extended, Name, "Light3D", Runs_In_Editor, Notification, Is_Abstract, Is_Virtual, Icon, Image,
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

end Godot.Light3D;
