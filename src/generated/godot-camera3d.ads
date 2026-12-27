--  GENERATED from extension_api.json by tools/generate.py. DO NOT EDIT.
--  Regenerate with: make generate

with Godot.Callables;
with Godot.Classes;
with Godot.Global_Scope;
with Godot.Node3D;
with Godot.Properties;
with Godot.Signals;
with Interfaces;
limited with Godot.CameraAttributes;
limited with Godot.Compositor;
limited with Godot.Environment;
limited with Godot.InputEvent;

package Godot.Camera3D is

   --  Camera node, displays from a point of view.
   --
   --  Camera3D is a special node that displays what is visible from its current location. Cameras register
   --  themselves in the nearest Viewport node (when ascending the tree). Only one camera can be active per
   --  viewport. If no viewport is available ascending the tree, the camera will register in the global viewport.
   --  In other words, a camera just provides 3D display capabilities to a Viewport, and, without one, a scene
   --  registered in that Viewport (or higher viewports) can't be displayed.
   type Camera3D is new Godot.Node3D.Node3D with null record;

   type ProjectionType is
      --  Perspective projection. Objects on the screen becomes smaller when they are far away.
     (PROJECTION_PERSPECTIVE,
      --  Orthogonal projection, also known as orthographic projection. Objects remain the same size on the
      --  screen no matter how far away they are.
      PROJECTION_ORTHOGONAL,
      --  Frustum projection. This mode allows adjusting frustum_offset to create "tilted frustum" effects.
      PROJECTION_FRUSTUM);
   for ProjectionType use
     (PROJECTION_PERSPECTIVE => 0,
      PROJECTION_ORTHOGONAL => 1,
      PROJECTION_FRUSTUM => 2);
   for ProjectionType'Size use 64;

   type KeepAspect is
      --  Preserves the horizontal aspect ratio; also known as Vert- scaling. This is usually the best option
      --  for projects running in portrait mode, as taller aspect ratios will benefit from a wider vertical
      --  FOV.
     (KEEP_WIDTH,
      --  Preserves the vertical aspect ratio; also known as Hor+ scaling. This is usually the best option for
      --  projects running in landscape mode, as wider aspect ratios will automatically benefit from a wider
      --  horizontal FOV.
      KEEP_HEIGHT);
   for KeepAspect use
     (KEEP_WIDTH => 0,
      KEEP_HEIGHT => 1);
   for KeepAspect'Size use 64;

   type DopplerTracking is
      --  Disables Doppler effect (https://en.wikipedia.org/wiki/Doppler_effect) simulation (default).
     (DOPPLER_TRACKING_DISABLED,
      --  Simulate Doppler effect (https://en.wikipedia.org/wiki/Doppler_effect) by tracking positions of
      --  objects that are changed in _process. Changes in the relative velocity of this camera compared to
      --  those objects affect how audio is perceived (changing the audio's AudioStreamPlayer3D.pitch_scale).
      DOPPLER_TRACKING_IDLE_STEP,
      --  Simulate Doppler effect (https://en.wikipedia.org/wiki/Doppler_effect) by tracking positions of
      --  objects that are changed in _physics_process. Changes in the relative velocity of this camera
      --  compared to those objects affect how audio is perceived (changing the audio's
      --  AudioStreamPlayer3D.pitch_scale).
      DOPPLER_TRACKING_PHYSICS_STEP);
   for DopplerTracking use
     (DOPPLER_TRACKING_DISABLED => 0,
      DOPPLER_TRACKING_IDLE_STEP => 1,
      DOPPLER_TRACKING_PHYSICS_STEP => 2);
   for DopplerTracking'Size use 64;

   --  A new Camera3D, like Camera3D.new () in GDScript.
   function Create return Camera3D'Class;

   --  Returns a normal vector in world space, that is the result of projecting a point on the Viewport rectangle
   --  by the inverse camera projection. This is useful for casting rays in the form of (origin, normal) for
   --  object intersection or picking.
   function Project_Ray_Normal (Self : Godot.Camera3D.Camera3D; Screen_Point : Godot.Vector2) return Godot.Vector3;

   --  Returns a normal vector from the screen point location directed along the camera. Orthogonal cameras are
   --  normalized. Perspective cameras account for perspective, screen width/height, etc.
   function Project_Local_Ray_Normal
     (Self         : Godot.Camera3D.Camera3D;
      Screen_Point : Godot.Vector2) return Godot.Vector3;

   --  Returns a 3D position in world space, that is the result of projecting a point on the Viewport rectangle
   --  by the inverse camera projection. This is useful for casting rays in the form of (origin, normal) for
   --  object intersection or picking.
   function Project_Ray_Origin (Self : Godot.Camera3D.Camera3D; Screen_Point : Godot.Vector2) return Godot.Vector3;

   --  Returns the 2D coordinate in the Viewport rectangle that maps to the given 3D point in world space.
   --  Note: When using this to position GUI elements over a 3D viewport, use Is_Position_Behind to prevent them
   --  from appearing if the 3D point is behind the camera:
   --
   --    # This code block is part of a script that inherits from Node3D.
   --    # `control` is a reference to a node inheriting from Control.
   --    control.visible = not get_viewport().get_camera_3d().is_position_behind(global_transform.origin)
   --    control.position = get_viewport().get_camera_3d().unproject_position(global_transform.origin)
   function Unproject_Position (Self : Godot.Camera3D.Camera3D; World_Point : Godot.Vector3) return Godot.Vector2;

   --  Returns true if the given position is behind the camera (the blue part of the linked diagram). See this
   --  diagram
   --  (https://raw.githubusercontent.com/godotengine/godot-docs/master/img/camera3d_position_frustum.png) for an
   --  overview of position query methods.
   --  Note: A position which returns false may still be outside the camera's field of view.
   function Is_Position_Behind (Self : Godot.Camera3D.Camera3D; World_Point : Godot.Vector3) return Boolean;

   --  Returns the 3D point in world space that maps to the given 2D coordinate in the Viewport rectangle on a
   --  plane that is the given Z_Depth distance into the scene away from the camera.
   function Project_Position
     (Self         : Godot.Camera3D.Camera3D;
      Screen_Point : Godot.Vector2;
      Z_Depth      : Float) return Godot.Vector3;

   --  Sets the camera projection to perspective mode (see PROJECTION_PERSPECTIVE), by specifying a Fov (field of
   --  view) angle in degrees, and the Z_Near and Z_Far clip planes in world space units.
   procedure Set_Perspective
     (Self   : Godot.Camera3D.Camera3D;
      Fov    : Float;
      Z_Near : Float;
      Z_Far  : Float);

   --  Sets the camera projection to orthogonal mode (see PROJECTION_ORTHOGONAL), by specifying a Size, and the
   --  Z_Near and Z_Far clip planes in world space units.
   --  As a hint, 3D games that look 2D often use this projection, with Size specified in pixels.
   procedure Set_Orthogonal
     (Self   : Godot.Camera3D.Camera3D;
      Size   : Float;
      Z_Near : Float;
      Z_Far  : Float);

   --  Sets the camera projection to frustum mode (see PROJECTION_FRUSTUM), by specifying a Size, an Offset, and
   --  the Z_Near and Z_Far clip planes in world space units. The Size parameter represents the size of the near
   --  plane, either its width or height depending on the value of keep_aspect. See also frustum_offset.
   procedure Set_Frustum
     (Self   : Godot.Camera3D.Camera3D;
      Size   : Float;
      Offset : Godot.Vector2;
      Z_Near : Float;
      Z_Far  : Float);

   --  Makes this camera the current camera for the Viewport (see class description). If the camera node is
   --  outside the scene tree, it will attempt to become current once it's added.
   procedure Make_Current (Self : Godot.Camera3D.Camera3D);

   --  If this is the current camera, remove it from being current. If Enable_Next is true, request to make the
   --  next camera current, if any.
   procedure Clear_Current (Self : Godot.Camera3D.Camera3D; Enable_Next : Boolean := True);

   --  If true, the ancestor Viewport is currently using this camera.
   --  If multiple cameras are in the scene, one will always be made current. For example, if two Camera3D nodes
   --  are present in the scene and only one is current, setting one camera's current to false will cause the
   --  other camera to be made current.
   procedure Set_Current (Self : Godot.Camera3D.Camera3D; Enabled : Boolean);

   --  If true, the ancestor Viewport is currently using this camera.
   --  If multiple cameras are in the scene, one will always be made current. For example, if two Camera3D nodes
   --  are present in the scene and only one is current, setting one camera's current to false will cause the
   --  other camera to be made current.
   function Is_Current (Self : Godot.Camera3D.Camera3D) return Boolean;

   --  Returns the transform of the camera plus the vertical (v_offset) and horizontal (h_offset) offsets; and
   --  any other adjustments made to the position and orientation of the camera by subclassed cameras such as
   --  XRCamera3D.
   function Get_Camera_Transform (Self : Godot.Camera3D.Camera3D) return Godot.Transform3D;

   --  Returns the projection matrix that this camera uses to render to its associated viewport. The camera must
   --  be part of the scene tree to function.
   function Get_Camera_Projection (Self : Godot.Camera3D.Camera3D) return Godot.Projection;

   --  The camera's field of view (also known as FOV), as an angle in degrees. Only applicable in perspective
   --  mode. Since keep_aspect locks one axis, this property sets the field of view on the other axis.
   --  For reference, the default angle for the vertical FOV (75.0) is equivalent to a horizontal FOV of:
   --  - ~91.31 degrees in a 4:3 viewport
   --  - ~101.67 degrees in a 16:10 viewport
   --  - ~107.51 degrees in a 16:9 viewport
   --  - ~121.63 degrees in a 21:9 viewport
   function Get_Fov (Self : Godot.Camera3D.Camera3D) return Float;

   --  The camera's frustum offset. This can be changed from the default to create "tilted frustum" effects such
   --  as Y-shearing (https://zdoom.org/wiki/Y-shearing).
   --  Note: Only effective if projection is PROJECTION_FRUSTUM.
   function Get_Frustum_Offset (Self : Godot.Camera3D.Camera3D) return Godot.Vector2;

   --  The camera's size in meters measured as the diameter of the width or height, depending on keep_aspect.
   --  Only applicable in orthogonal and frustum modes.
   function Get_Size (Self : Godot.Camera3D.Camera3D) return Float;

   --  The distance to the far culling boundary for this camera relative to its local Z axis. Higher values allow
   --  the camera to see further away, while decreasing far can improve performance if it results in objects
   --  being partially or fully culled.
   function Get_Far (Self : Godot.Camera3D.Camera3D) return Float;

   --  The distance to the near culling boundary for this camera relative to its local Z axis. Lower values allow
   --  the camera to see objects more up close to its origin, at the cost of lower precision across the entire
   --  range. Values lower than the default can lead to increased Z-fighting.
   function Get_Near (Self : Godot.Camera3D.Camera3D) return Float;

   --  The camera's field of view (also known as FOV), as an angle in degrees. Only applicable in perspective
   --  mode. Since keep_aspect locks one axis, this property sets the field of view on the other axis.
   --  For reference, the default angle for the vertical FOV (75.0) is equivalent to a horizontal FOV of:
   --  - ~91.31 degrees in a 4:3 viewport
   --  - ~101.67 degrees in a 16:10 viewport
   --  - ~107.51 degrees in a 16:9 viewport
   --  - ~121.63 degrees in a 21:9 viewport
   procedure Set_Fov (Self : Godot.Camera3D.Camera3D; Fov : Float);

   --  The camera's frustum offset. This can be changed from the default to create "tilted frustum" effects such
   --  as Y-shearing (https://zdoom.org/wiki/Y-shearing).
   --  Note: Only effective if projection is PROJECTION_FRUSTUM.
   procedure Set_Frustum_Offset (Self : Godot.Camera3D.Camera3D; Offset : Godot.Vector2);

   --  The camera's size in meters measured as the diameter of the width or height, depending on keep_aspect.
   --  Only applicable in orthogonal and frustum modes.
   procedure Set_Size (Self : Godot.Camera3D.Camera3D; Size : Float);

   --  The distance to the far culling boundary for this camera relative to its local Z axis. Higher values allow
   --  the camera to see further away, while decreasing far can improve performance if it results in objects
   --  being partially or fully culled.
   procedure Set_Far (Self : Godot.Camera3D.Camera3D; Far : Float);

   --  The distance to the near culling boundary for this camera relative to its local Z axis. Lower values allow
   --  the camera to see objects more up close to its origin, at the cost of lower precision across the entire
   --  range. Values lower than the default can lead to increased Z-fighting.
   procedure Set_Near (Self : Godot.Camera3D.Camera3D; Near : Float);

   --  The camera's projection mode. In PROJECTION_PERSPECTIVE mode, objects' Z distance from the camera's local
   --  space scales their perceived size.
   function Get_Projection (Self : Godot.Camera3D.Camera3D) return Godot.Camera3D.ProjectionType;

   --  The camera's projection mode. In PROJECTION_PERSPECTIVE mode, objects' Z distance from the camera's local
   --  space scales their perceived size.
   procedure Set_Projection (Self : Godot.Camera3D.Camera3D; Mode : Godot.Camera3D.ProjectionType);

   --  The horizontal (X) offset of the camera viewport.
   procedure Set_H_Offset (Self : Godot.Camera3D.Camera3D; Offset : Float);

   --  The horizontal (X) offset of the camera viewport.
   function Get_H_Offset (Self : Godot.Camera3D.Camera3D) return Float;

   --  The vertical (Y) offset of the camera viewport.
   procedure Set_V_Offset (Self : Godot.Camera3D.Camera3D; Offset : Float);

   --  The vertical (Y) offset of the camera viewport.
   function Get_V_Offset (Self : Godot.Camera3D.Camera3D) return Float;

   --  The culling mask that describes which VisualInstance3D.layers are rendered by this camera. By default, all
   --  20 user-visible layers are rendered.
   --  Note: Since the cull_mask allows for 32 layers to be stored in total, there are an additional 12 layers
   --  that are only used internally by the engine and aren't exposed in the editor. Setting cull_mask using a
   --  script allows you to toggle those reserved layers, which can be useful for editor plugins.
   --  To adjust cull_mask more easily using a script, use Get_Cull_Mask_Value and Set_Cull_Mask_Value.
   --  Note: VoxelGI, SDFGI and LightmapGI will always take all layers into account to determine what contributes
   --  to global illumination. If this is an issue, set GeometryInstance3D.gi_mode to
   --  GeometryInstance3D.GI_MODE_DISABLED for meshes and Light3D.light_bake_mode to Light3D.BAKE_DISABLED for
   --  lights to exclude them from global illumination.
   procedure Set_Cull_Mask (Self : Godot.Camera3D.Camera3D; Mask : Interfaces.Unsigned_32);

   --  The culling mask that describes which VisualInstance3D.layers are rendered by this camera. By default, all
   --  20 user-visible layers are rendered.
   --  Note: Since the cull_mask allows for 32 layers to be stored in total, there are an additional 12 layers
   --  that are only used internally by the engine and aren't exposed in the editor. Setting cull_mask using a
   --  script allows you to toggle those reserved layers, which can be useful for editor plugins.
   --  To adjust cull_mask more easily using a script, use Get_Cull_Mask_Value and Set_Cull_Mask_Value.
   --  Note: VoxelGI, SDFGI and LightmapGI will always take all layers into account to determine what contributes
   --  to global illumination. If this is an issue, set GeometryInstance3D.gi_mode to
   --  GeometryInstance3D.GI_MODE_DISABLED for meshes and Light3D.light_bake_mode to Light3D.BAKE_DISABLED for
   --  lights to exclude them from global illumination.
   function Get_Cull_Mask (Self : Godot.Camera3D.Camera3D) return Interfaces.Unsigned_32;

   --  The Environment to use for this camera.
   procedure Set_Environment (Self : Godot.Camera3D.Camera3D; Env : Godot.Environment.Environment'Class);

   --  The Environment to use for this camera.
   function Get_Environment (Self : Godot.Camera3D.Camera3D) return Godot.Environment.Environment'Class;

   --  The CameraAttributes to use for this camera.
   procedure Set_Attributes (Self : Godot.Camera3D.Camera3D; Env : Godot.CameraAttributes.CameraAttributes'Class);

   --  The CameraAttributes to use for this camera.
   function Get_Attributes (Self : Godot.Camera3D.Camera3D) return Godot.CameraAttributes.CameraAttributes'Class;

   --  The Compositor to use for this camera.
   procedure Set_Compositor (Self : Godot.Camera3D.Camera3D; Compositor_Value : Godot.Compositor.Compositor'Class);

   --  The Compositor to use for this camera.
   function Get_Compositor (Self : Godot.Camera3D.Camera3D) return Godot.Compositor.Compositor'Class;

   --  The axis to lock during fov/size adjustments. Can be either KEEP_WIDTH or KEEP_HEIGHT.
   procedure Set_Keep_Aspect_Mode (Self : Godot.Camera3D.Camera3D; Mode : Godot.Camera3D.KeepAspect);

   --  The axis to lock during fov/size adjustments. Can be either KEEP_WIDTH or KEEP_HEIGHT.
   function Get_Keep_Aspect_Mode (Self : Godot.Camera3D.Camera3D) return Godot.Camera3D.KeepAspect;

   --  If not DOPPLER_TRACKING_DISABLED, this camera will simulate the Doppler effect
   --  (https://en.wikipedia.org/wiki/Doppler_effect) for objects changed in particular _process methods.
   --  Note: The Doppler effect will only be heard on AudioStreamPlayer3Ds if
   --  AudioStreamPlayer3D.doppler_tracking is not set to AudioStreamPlayer3D.DOPPLER_TRACKING_DISABLED.
   procedure Set_Doppler_Tracking (Self : Godot.Camera3D.Camera3D; Mode : Godot.Camera3D.DopplerTracking);

   --  If not DOPPLER_TRACKING_DISABLED, this camera will simulate the Doppler effect
   --  (https://en.wikipedia.org/wiki/Doppler_effect) for objects changed in particular _process methods.
   --  Note: The Doppler effect will only be heard on AudioStreamPlayer3Ds if
   --  AudioStreamPlayer3D.doppler_tracking is not set to AudioStreamPlayer3D.DOPPLER_TRACKING_DISABLED.
   function Get_Doppler_Tracking (Self : Godot.Camera3D.Camera3D) return Godot.Camera3D.DopplerTracking;

   --  Returns the camera's frustum planes in world space units as an array of Planes in the following order:
   --  near, far, left, top, right, bottom. Not to be confused with frustum_offset.
   --  Godot types: the result is Array[Plane].
   function Get_Frustum (Self : Godot.Camera3D.Camera3D) return Godot.GArray;

   --  Returns true if the given position is inside the camera's frustum (the green part of the linked diagram).
   --  See this diagram
   --  (https://raw.githubusercontent.com/godotengine/godot-docs/master/img/camera3d_position_frustum.png) for an
   --  overview of position query methods.
   function Is_Position_In_Frustum (Self : Godot.Camera3D.Camera3D; World_Point : Godot.Vector3) return Boolean;

   --  Returns the camera's RID from the RenderingServer.
   function Get_Camera_Rid (Self : Godot.Camera3D.Camera3D) return Godot.RID;

   --  Returns the RID of a pyramid shape encompassing the camera's view frustum, ignoring the camera's near
   --  plane. The tip of the pyramid represents the position of the camera.
   function Get_Pyramid_Shape_Rid (Self : Godot.Camera3D.Camera3D) return Godot.RID;

   --  Based on Value, enables or disables the specified layer in the cull_mask, given a Layer_Number between 1
   --  and 20.
   procedure Set_Cull_Mask_Value
     (Self         : Godot.Camera3D.Camera3D;
      Layer_Number : Integer;
      Value        : Boolean);

   --  Returns whether or not the specified layer of the cull_mask is enabled, given a Layer_Number between 1 and
   --  20.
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
        (Extended, Name, "Camera3D", Runs_In_Editor, Notification, Is_Abstract, Is_Virtual, Icon, Image,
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

end Godot.Camera3D;
