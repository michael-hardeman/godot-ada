--  GENERATED from extension_api.json by tools/generate.py. DO NOT EDIT.
--  Regenerate with: make generate

with Godot.Callables;
with Godot.Classes;
with Godot.Global_Scope;
with Godot.Node3D;
with Godot.Properties;
with Godot.Signals;
limited with Godot.InputEvent;
limited with Godot.JavaObject;
limited with Godot.SubViewport;

package Godot.OpenXRCompositionLayer is

   --  The parent class of all OpenXR composition layer nodes.
   --
   --  Composition layers allow 2D viewports to be displayed inside of the headset by the XR compositor through
   --  special projections that retain their quality. This allows for rendering clear text while keeping the
   --  layer at a native resolution.
   --  Note: If the OpenXR runtime doesn't support the given composition layer type, a fallback mesh can be
   --  generated with a ViewportTexture, in order to emulate the composition layer.
   type OpenXRCompositionLayer is new Godot.Node3D.Node3D with null record;

   type Filter is
      --  Perform nearest-neighbor filtering when sampling the texture.
     (FILTER_NEAREST,
      --  Perform linear filtering when sampling the texture.
      FILTER_LINEAR,
      --  Perform cubic filtering when sampling the texture.
      FILTER_CUBIC);
   for Filter use
     (FILTER_NEAREST => 0,
      FILTER_LINEAR => 1,
      FILTER_CUBIC => 2);
   for Filter'Size use 64;

   type MipmapMode is
      --  Disable mipmapping.
      --  Note: Mipmapping can only be disabled in the Compatibility renderer.
     (MIPMAP_MODE_DISABLED,
      --  Use the mipmap of the nearest resolution.
      MIPMAP_MODE_NEAREST,
      --  Use linear interpolation of the two mipmaps of the nearest resolution.
      MIPMAP_MODE_LINEAR);
   for MipmapMode use
     (MIPMAP_MODE_DISABLED => 0,
      MIPMAP_MODE_NEAREST => 1,
      MIPMAP_MODE_LINEAR => 2);
   for MipmapMode'Size use 64;

   type Wrap is
      --  Clamp the texture to its specified border color.
     (WRAP_CLAMP_TO_BORDER,
      --  Clamp the texture to its edge color.
      WRAP_CLAMP_TO_EDGE,
      --  Repeat the texture infinitely.
      WRAP_REPEAT,
      --  Repeat the texture infinitely, mirroring it on each repeat.
      WRAP_MIRRORED_REPEAT,
      --  Mirror the texture once and then clamp the texture to its edge color.
      --  Note: This wrap mode is not available in the Compatibility renderer.
      WRAP_MIRROR_CLAMP_TO_EDGE);
   for Wrap use
     (WRAP_CLAMP_TO_BORDER => 0,
      WRAP_CLAMP_TO_EDGE => 1,
      WRAP_REPEAT => 2,
      WRAP_MIRRORED_REPEAT => 3,
      WRAP_MIRROR_CLAMP_TO_EDGE => 4);
   for Wrap'Size use 64;

   type Swizzle is
      --  Maps a color channel to the value of the red channel.
     (SWIZZLE_RED,
      --  Maps a color channel to the value of the green channel.
      SWIZZLE_GREEN,
      --  Maps a color channel to the value of the blue channel.
      SWIZZLE_BLUE,
      --  Maps a color channel to the value of the alpha channel.
      SWIZZLE_ALPHA,
      --  Maps a color channel to the value of zero.
      SWIZZLE_ZERO,
      --  Maps a color channel to the value of one.
      SWIZZLE_ONE);
   for Swizzle use
     (SWIZZLE_RED => 0,
      SWIZZLE_GREEN => 1,
      SWIZZLE_BLUE => 2,
      SWIZZLE_ALPHA => 3,
      SWIZZLE_ZERO => 4,
      SWIZZLE_ONE => 5);
   for Swizzle'Size use 64;

   type EyeVisibility is
      --  The layer is visible to both the left and right eyes.
     (EYE_VISIBILITY_BOTH,
      --  The layer is visible only to the left eye.
      EYE_VISIBILITY_LEFT,
      --  The layer is visible only to the right eye.
      EYE_VISIBILITY_RIGHT);
   for EyeVisibility use
     (EYE_VISIBILITY_BOTH => 0,
      EYE_VISIBILITY_LEFT => 1,
      EYE_VISIBILITY_RIGHT => 2);
   for EyeVisibility'Size use 64;

   --  The SubViewport to render on the composition layer.
   procedure Set_Layer_Viewport
     (Self     : Godot.OpenXRCompositionLayer.OpenXRCompositionLayer;
      Viewport : Godot.SubViewport.SubViewport'Class);

   --  The SubViewport to render on the composition layer.
   function Get_Layer_Viewport
     (Self : Godot.OpenXRCompositionLayer.OpenXRCompositionLayer) return Godot.SubViewport.SubViewport'Class;

   --  If enabled, an Android surface will be created (with the dimensions from android_surface_size) which will
   --  provide the 2D content for the composition layer, rather than using layer_viewport.
   --  See Get_Android_Surface for information about how to get the surface so that your application can draw to
   --  it.
   --  Note: This will only work in Android builds.
   procedure Set_Use_Android_Surface (Self : Godot.OpenXRCompositionLayer.OpenXRCompositionLayer; Enable : Boolean);

   --  If enabled, an Android surface will be created (with the dimensions from android_surface_size) which will
   --  provide the 2D content for the composition layer, rather than using layer_viewport.
   --  See Get_Android_Surface for information about how to get the surface so that your application can draw to
   --  it.
   --  Note: This will only work in Android builds.
   function Get_Use_Android_Surface (Self : Godot.OpenXRCompositionLayer.OpenXRCompositionLayer) return Boolean;

   --  The size of the Android surface to create if use_android_surface is enabled.
   procedure Set_Android_Surface_Size
     (Self : Godot.OpenXRCompositionLayer.OpenXRCompositionLayer;
      Size : Godot.Vector2i);

   --  The size of the Android surface to create if use_android_surface is enabled.
   function Get_Android_Surface_Size
     (Self : Godot.OpenXRCompositionLayer.OpenXRCompositionLayer) return Godot.Vector2i;

   --  Enables a technique called "hole punching", which allows putting the composition layer behind the main
   --  projection layer (i.e. setting sort_order to a negative value) while "punching a hole" through everything
   --  rendered by Godot so that the layer is still visible.
   --  This can be used to create the illusion that the composition layer exists in the same 3D space as
   --  everything rendered by Godot, allowing objects to appear to pass both behind or in front of the
   --  composition layer.
   procedure Set_Enable_Hole_Punch (Self : Godot.OpenXRCompositionLayer.OpenXRCompositionLayer; Enable : Boolean);

   --  Enables a technique called "hole punching", which allows putting the composition layer behind the main
   --  projection layer (i.e. setting sort_order to a negative value) while "punching a hole" through everything
   --  rendered by Godot so that the layer is still visible.
   --  This can be used to create the illusion that the composition layer exists in the same 3D space as
   --  everything rendered by Godot, allowing objects to appear to pass both behind or in front of the
   --  composition layer.
   function Get_Enable_Hole_Punch (Self : Godot.OpenXRCompositionLayer.OpenXRCompositionLayer) return Boolean;

   --  The sort order for this composition layer. Higher numbers will be shown in front of lower numbers.
   --  Note: This will have no effect if a fallback mesh is being used.
   procedure Set_Sort_Order (Self : Godot.OpenXRCompositionLayer.OpenXRCompositionLayer; Order : Integer);

   --  The sort order for this composition layer. Higher numbers will be shown in front of lower numbers.
   --  Note: This will have no effect if a fallback mesh is being used.
   function Get_Sort_Order (Self : Godot.OpenXRCompositionLayer.OpenXRCompositionLayer) return Integer;

   --  Enables the blending the layer using its alpha channel.
   --  Can be combined with Viewport.transparent_bg to give the layer a transparent background.
   procedure Set_Alpha_Blend (Self : Godot.OpenXRCompositionLayer.OpenXRCompositionLayer; Enabled : Boolean);

   --  Enables the blending the layer using its alpha channel.
   --  Can be combined with Viewport.transparent_bg to give the layer a transparent background.
   function Get_Alpha_Blend (Self : Godot.OpenXRCompositionLayer.OpenXRCompositionLayer) return Boolean;

   --  Returns a JavaObject representing an android.view.Surface if use_android_surface is enabled and OpenXR has
   --  created the surface. Otherwise, this will return null.
   --  Note: The surface can only be created during an active OpenXR session. So, if use_android_surface is
   --  enabled outside of an OpenXR session, it won't be created until a new session fully starts.
   function Get_Android_Surface
     (Self : Godot.OpenXRCompositionLayer.OpenXRCompositionLayer) return Godot.JavaObject.JavaObject'Class;

   --  Returns true if the OpenXR runtime natively supports this composition layer type.
   --  Note: This will only return an accurate result after the OpenXR session has started.
   function Is_Natively_Supported (Self : Godot.OpenXRCompositionLayer.OpenXRCompositionLayer) return Boolean;

   --  If enabled, the OpenXR swapchain will be created with the XR_SWAPCHAIN_CREATE_PROTECTED_CONTENT_BIT flag,
   --  which will protect its contents from CPU access.
   --  When used with an Android Surface, this may allow DRM content to be presented, and will only take effect
   --  when the Surface is first created; later changes to this property will have no effect.
   function Is_Protected_Content (Self : Godot.OpenXRCompositionLayer.OpenXRCompositionLayer) return Boolean;

   --  If enabled, the OpenXR swapchain will be created with the XR_SWAPCHAIN_CREATE_PROTECTED_CONTENT_BIT flag,
   --  which will protect its contents from CPU access.
   --  When used with an Android Surface, this may allow DRM content to be presented, and will only take effect
   --  when the Surface is first created; later changes to this property will have no effect.
   procedure Set_Protected_Content
     (Self              : Godot.OpenXRCompositionLayer.OpenXRCompositionLayer;
      Protected_Content : Boolean);

   --  The minification filter of the swapchain state.
   --  Note: This property only has an effect on devices that support the OpenXR XR_FB_swapchain_update_state
   --  OpenGLES/Vulkan extensions.
   procedure Set_Min_Filter
     (Self : Godot.OpenXRCompositionLayer.OpenXRCompositionLayer;
      Mode : Godot.OpenXRCompositionLayer.Filter);

   --  The minification filter of the swapchain state.
   --  Note: This property only has an effect on devices that support the OpenXR XR_FB_swapchain_update_state
   --  OpenGLES/Vulkan extensions.
   function Get_Min_Filter
     (Self : Godot.OpenXRCompositionLayer.OpenXRCompositionLayer) return Godot.OpenXRCompositionLayer.Filter;

   --  The magnification filter of the swapchain state.
   --  Note: This property only has an effect on devices that support the OpenXR XR_FB_swapchain_update_state
   --  OpenGLES/Vulkan extensions.
   procedure Set_Mag_Filter
     (Self : Godot.OpenXRCompositionLayer.OpenXRCompositionLayer;
      Mode : Godot.OpenXRCompositionLayer.Filter);

   --  The magnification filter of the swapchain state.
   --  Note: This property only has an effect on devices that support the OpenXR XR_FB_swapchain_update_state
   --  OpenGLES/Vulkan extensions.
   function Get_Mag_Filter
     (Self : Godot.OpenXRCompositionLayer.OpenXRCompositionLayer) return Godot.OpenXRCompositionLayer.Filter;

   --  The mipmap mode of the swapchain state.
   --  Note: This property only has an effect on devices that support the OpenXR XR_FB_swapchain_update_state
   --  OpenGLES/Vulkan extensions.
   procedure Set_Mipmap_Mode
     (Self : Godot.OpenXRCompositionLayer.OpenXRCompositionLayer;
      Mode : Godot.OpenXRCompositionLayer.MipmapMode);

   --  The mipmap mode of the swapchain state.
   --  Note: This property only has an effect on devices that support the OpenXR XR_FB_swapchain_update_state
   --  OpenGLES/Vulkan extensions.
   function Get_Mipmap_Mode
     (Self : Godot.OpenXRCompositionLayer.OpenXRCompositionLayer) return Godot.OpenXRCompositionLayer.MipmapMode;

   --  The horizontal wrap mode of the swapchain state.
   --  Note: This property only has an effect on devices that support the OpenXR XR_FB_swapchain_update_state
   --  OpenGLES/Vulkan extensions.
   procedure Set_Horizontal_Wrap
     (Self : Godot.OpenXRCompositionLayer.OpenXRCompositionLayer;
      Mode : Godot.OpenXRCompositionLayer.Wrap);

   --  The horizontal wrap mode of the swapchain state.
   --  Note: This property only has an effect on devices that support the OpenXR XR_FB_swapchain_update_state
   --  OpenGLES/Vulkan extensions.
   function Get_Horizontal_Wrap
     (Self : Godot.OpenXRCompositionLayer.OpenXRCompositionLayer) return Godot.OpenXRCompositionLayer.Wrap;

   --  The vertical wrap mode of the swapchain state.
   --  Note: This property only has an effect on devices that support the OpenXR XR_FB_swapchain_update_state
   --  OpenGLES/Vulkan extensions.
   procedure Set_Vertical_Wrap
     (Self : Godot.OpenXRCompositionLayer.OpenXRCompositionLayer;
      Mode : Godot.OpenXRCompositionLayer.Wrap);

   --  The vertical wrap mode of the swapchain state.
   --  Note: This property only has an effect on devices that support the OpenXR XR_FB_swapchain_update_state
   --  OpenGLES/Vulkan extensions.
   function Get_Vertical_Wrap
     (Self : Godot.OpenXRCompositionLayer.OpenXRCompositionLayer) return Godot.OpenXRCompositionLayer.Wrap;

   --  The swizzle value for the red channel of the swapchain state.
   --  Note: This property only has an effect on devices that support the OpenXR XR_FB_swapchain_update_state
   --  OpenGLES/Vulkan extensions.
   procedure Set_Red_Swizzle
     (Self : Godot.OpenXRCompositionLayer.OpenXRCompositionLayer;
      Mode : Godot.OpenXRCompositionLayer.Swizzle);

   --  The swizzle value for the red channel of the swapchain state.
   --  Note: This property only has an effect on devices that support the OpenXR XR_FB_swapchain_update_state
   --  OpenGLES/Vulkan extensions.
   function Get_Red_Swizzle
     (Self : Godot.OpenXRCompositionLayer.OpenXRCompositionLayer) return Godot.OpenXRCompositionLayer.Swizzle;

   --  The swizzle value for the green channel of the swapchain state.
   --  Note: This property only has an effect on devices that support the OpenXR XR_FB_swapchain_update_state
   --  OpenGLES/Vulkan extensions.
   procedure Set_Green_Swizzle
     (Self : Godot.OpenXRCompositionLayer.OpenXRCompositionLayer;
      Mode : Godot.OpenXRCompositionLayer.Swizzle);

   --  The swizzle value for the green channel of the swapchain state.
   --  Note: This property only has an effect on devices that support the OpenXR XR_FB_swapchain_update_state
   --  OpenGLES/Vulkan extensions.
   function Get_Green_Swizzle
     (Self : Godot.OpenXRCompositionLayer.OpenXRCompositionLayer) return Godot.OpenXRCompositionLayer.Swizzle;

   --  The swizzle value for the blue channel of the swapchain state.
   --  Note: This property only has an effect on devices that support the OpenXR XR_FB_swapchain_update_state
   --  OpenGLES/Vulkan extensions.
   procedure Set_Blue_Swizzle
     (Self : Godot.OpenXRCompositionLayer.OpenXRCompositionLayer;
      Mode : Godot.OpenXRCompositionLayer.Swizzle);

   --  The swizzle value for the blue channel of the swapchain state.
   --  Note: This property only has an effect on devices that support the OpenXR XR_FB_swapchain_update_state
   --  OpenGLES/Vulkan extensions.
   function Get_Blue_Swizzle
     (Self : Godot.OpenXRCompositionLayer.OpenXRCompositionLayer) return Godot.OpenXRCompositionLayer.Swizzle;

   --  The swizzle value for the alpha channel of the swapchain state.
   --  Note: This property only has an effect on devices that support the OpenXR XR_FB_swapchain_update_state
   --  OpenGLES/Vulkan extensions.
   procedure Set_Alpha_Swizzle
     (Self : Godot.OpenXRCompositionLayer.OpenXRCompositionLayer;
      Mode : Godot.OpenXRCompositionLayer.Swizzle);

   --  The swizzle value for the alpha channel of the swapchain state.
   --  Note: This property only has an effect on devices that support the OpenXR XR_FB_swapchain_update_state
   --  OpenGLES/Vulkan extensions.
   function Get_Alpha_Swizzle
     (Self : Godot.OpenXRCompositionLayer.OpenXRCompositionLayer) return Godot.OpenXRCompositionLayer.Swizzle;

   --  The max anisotropy of the swapchain state.
   --  Note: This property only has an effect on devices that support the OpenXR XR_FB_swapchain_update_state
   --  OpenGLES/Vulkan extensions.
   procedure Set_Max_Anisotropy (Self : Godot.OpenXRCompositionLayer.OpenXRCompositionLayer; Value : Float);

   --  The max anisotropy of the swapchain state.
   --  Note: This property only has an effect on devices that support the OpenXR XR_FB_swapchain_update_state
   --  OpenGLES/Vulkan extensions.
   function Get_Max_Anisotropy (Self : Godot.OpenXRCompositionLayer.OpenXRCompositionLayer) return Float;

   --  The border color of the swapchain state that is used when the wrap mode clamps to the border.
   --  Note: This property only has an effect on devices that support the OpenXR XR_FB_swapchain_update_state
   --  OpenGLES/Vulkan extensions.
   procedure Set_Border_Color (Self : Godot.OpenXRCompositionLayer.OpenXRCompositionLayer; Color_Value : Godot.Color);

   --  The border color of the swapchain state that is used when the wrap mode clamps to the border.
   --  Note: This property only has an effect on devices that support the OpenXR XR_FB_swapchain_update_state
   --  OpenGLES/Vulkan extensions.
   function Get_Border_Color (Self : Godot.OpenXRCompositionLayer.OpenXRCompositionLayer) return Godot.Color;

   --  The eye(s) the composition layer is visible to.
   --  Note: Not all composition layer types or runtimes support restricting visibility to a single eye.
   procedure Set_Eye_Visibility
     (Self           : Godot.OpenXRCompositionLayer.OpenXRCompositionLayer;
      Eye_Visibility : Godot.OpenXRCompositionLayer.EyeVisibility);

   --  The eye(s) the composition layer is visible to.
   --  Note: Not all composition layer types or runtimes support restricting visibility to a single eye.
   function Get_Eye_Visibility
     (Self : Godot.OpenXRCompositionLayer.OpenXRCompositionLayer) return Godot.OpenXRCompositionLayer.EyeVisibility;

   --  Returns UV coordinates where the given ray intersects with the composition layer. Origin and Direction
   --  must be in global space.
   --  Returns Vector2(-1.0, -1.0) if the ray doesn't intersect.
   function Intersects_Ray
     (Self      : Godot.OpenXRCompositionLayer.OpenXRCompositionLayer;
      Origin    : Godot.Vector3;
      Direction : Godot.Vector3) return Godot.Vector2;

   --  Make Extended, an Ada type derived from OpenXRCompositionLayer, a new Godot class named Name. Give the
   --  procedures that override Godot's virtual methods (Ready => My_Ready'Access...); leave out the others.
   --  Instantiate at library level, and call Register when your library initializes at the Scene level (on the
   --  main thread).
   --  Runs_In_Editor: run the class's code in the editor too, as GDScript's @tool does.
   generic
      type Extended is new Godot.OpenXRCompositionLayer.OpenXRCompositionLayer with private;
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
        (Extended, Name, "OpenXRCompositionLayer", Runs_In_Editor, Notification, Is_Abstract, Is_Virtual, Icon, Image,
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

end Godot.OpenXRCompositionLayer;
