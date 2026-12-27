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

package Godot.ReflectionProbe is

   --  Captures its surroundings to create fast, accurate reflections from a given point.
   --
   --  Captures its surroundings as a cubemap, and stores versions of it with increasing levels of blur to
   --  simulate different material roughnesses.
   --  The ReflectionProbe is used to create high-quality reflections at a low performance cost (when update_mode
   --  is UPDATE_ONCE). ReflectionProbes can be blended together and with the rest of the scene smoothly.
   --  ReflectionProbes can also be combined with VoxelGI, SDFGI (Environment.sdfgi_enabled) and screen-space
   --  reflections (Environment.ssr_enabled) to get more accurate reflections in specific areas. ReflectionProbes
   --  render all objects within their cull_mask, so updating them can be quite expensive. It is best to update
   --  them once with the important static objects and then leave them as-is.
   --  Note: Unlike VoxelGI and SDFGI, ReflectionProbes only source their environment from a WorldEnvironment
   --  node. If you specify an Environment resource within a Camera3D node, it will be ignored by the
   --  ReflectionProbe. This can lead to incorrect lighting within the ReflectionProbe.
   --  Note: When using the Mobile rendering method, only 8 reflection probes can be displayed on each mesh
   --  resource, while the Compatibility rendering method only supports up to 2 reflection probes on each mesh.
   --  Attempting to display more than 8 reflection probes on a single mesh resource using the Mobile renderer
   --  will result in reflection probes flickering in and out as the camera moves, while the Compatibility
   --  renderer will not render any additional probes if more than 2 reflection probes are being used.
   --  Note: When using the Mobile rendering method, reflection probes will only correctly affect meshes whose
   --  visibility AABB intersects with the reflection probe's AABB. If using a shader to deform the mesh in a way
   --  that makes it go outside its AABB, GeometryInstance3D.extra_cull_margin must be increased on the mesh.
   --  Otherwise, the reflection probe may not be visible on the mesh.
   type ReflectionProbe is new Godot.VisualInstance3D.VisualInstance3D with null record;

   type UpdateMode is
      --  Update the probe once on the next frame (recommended for most objects). The corresponding radiance
      --  map will be generated over the following six frames. This takes more time to update than
      --  UPDATE_ALWAYS, but it has a lower performance cost and can result in higher-quality reflections. The
      --  ReflectionProbe is updated when its transform changes, but not when nearby geometry changes. You can
      --  force a ReflectionProbe update by moving the ReflectionProbe slightly in any direction.
     (UPDATE_ONCE,
      --  Update the probe every frame. This provides better results for fast-moving dynamic objects (such as
      --  cars). However, it has a significant performance cost. Due to the cost, it's recommended to only use
      --  one ReflectionProbe with UPDATE_ALWAYS at most per scene. For all other use cases, use UPDATE_ONCE.
      UPDATE_ALWAYS);
   for UpdateMode use
     (UPDATE_ONCE => 0,
      UPDATE_ALWAYS => 1);
   for UpdateMode'Size use 64;

   type AmbientMode is
      --  Do not apply any ambient lighting inside the ReflectionProbe's box defined by its size.
     (AMBIENT_DISABLED,
      --  Apply automatically-sourced environment lighting inside the ReflectionProbe's box defined by its
      --  size.
      AMBIENT_ENVIRONMENT,
      --  Apply custom ambient lighting inside the ReflectionProbe's box defined by its size. See
      --  ambient_color and ambient_color_energy.
      AMBIENT_COLOR);
   for AmbientMode use
     (AMBIENT_DISABLED => 0,
      AMBIENT_ENVIRONMENT => 1,
      AMBIENT_COLOR => 2);
   for AmbientMode'Size use 64;

   --  A new ReflectionProbe, like ReflectionProbe.new () in GDScript.
   function Create return ReflectionProbe'Class;

   --  Defines the reflection intensity. Intensity modulates the strength of the reflection.
   procedure Set_Intensity (Self : Godot.ReflectionProbe.ReflectionProbe; Intensity : Float);

   --  Defines the reflection intensity. Intensity modulates the strength of the reflection.
   function Get_Intensity (Self : Godot.ReflectionProbe.ReflectionProbe) return Float;

   --  Defines the distance in meters over which a probe blends into the scene.
   procedure Set_Blend_Distance (Self : Godot.ReflectionProbe.ReflectionProbe; Blend_Distance : Float);

   --  Defines the distance in meters over which a probe blends into the scene.
   function Get_Blend_Distance (Self : Godot.ReflectionProbe.ReflectionProbe) return Float;

   --  The ambient color to use within the ReflectionProbe's box defined by its size. The ambient color will
   --  smoothly blend with other ReflectionProbes and the rest of the scene (outside the ReflectionProbe's box
   --  defined by its size).
   procedure Set_Ambient_Mode
     (Self    : Godot.ReflectionProbe.ReflectionProbe;
      Ambient : Godot.ReflectionProbe.AmbientMode);

   --  The ambient color to use within the ReflectionProbe's box defined by its size. The ambient color will
   --  smoothly blend with other ReflectionProbes and the rest of the scene (outside the ReflectionProbe's box
   --  defined by its size).
   function Get_Ambient_Mode (Self : Godot.ReflectionProbe.ReflectionProbe) return Godot.ReflectionProbe.AmbientMode;

   --  The custom ambient color to use within the ReflectionProbe's box defined by its size. Only effective if
   --  ambient_mode is AMBIENT_COLOR.
   procedure Set_Ambient_Color (Self : Godot.ReflectionProbe.ReflectionProbe; Ambient : Godot.Color);

   --  The custom ambient color to use within the ReflectionProbe's box defined by its size. Only effective if
   --  ambient_mode is AMBIENT_COLOR.
   function Get_Ambient_Color (Self : Godot.ReflectionProbe.ReflectionProbe) return Godot.Color;

   --  The custom ambient color energy to use within the ReflectionProbe's box defined by its size. Only
   --  effective if ambient_mode is AMBIENT_COLOR.
   procedure Set_Ambient_Color_Energy (Self : Godot.ReflectionProbe.ReflectionProbe; Ambient_Energy : Float);

   --  The custom ambient color energy to use within the ReflectionProbe's box defined by its size. Only
   --  effective if ambient_mode is AMBIENT_COLOR.
   function Get_Ambient_Color_Energy (Self : Godot.ReflectionProbe.ReflectionProbe) return Float;

   --  The maximum distance away from the ReflectionProbe an object can be before it is culled. Decrease this to
   --  improve performance, especially when using the UPDATE_ALWAYS update_mode.
   --  Note: The maximum reflection distance is always at least equal to the probe's extents. This means that
   --  decreasing max_distance will not always cull objects from reflections, especially if the reflection
   --  probe's box defined by its size is already large.
   procedure Set_Max_Distance (Self : Godot.ReflectionProbe.ReflectionProbe; Max_Distance : Float);

   --  The maximum distance away from the ReflectionProbe an object can be before it is culled. Decrease this to
   --  improve performance, especially when using the UPDATE_ALWAYS update_mode.
   --  Note: The maximum reflection distance is always at least equal to the probe's extents. This means that
   --  decreasing max_distance will not always cull objects from reflections, especially if the reflection
   --  probe's box defined by its size is already large.
   function Get_Max_Distance (Self : Godot.ReflectionProbe.ReflectionProbe) return Float;

   --  The automatic LOD bias to use for meshes rendered within the ReflectionProbe (this is analog to
   --  Viewport.mesh_lod_threshold). Higher values will use less detailed versions of meshes that have LOD
   --  variations generated. If set to 0.0, automatic LOD is disabled. Increase mesh_lod_threshold to improve
   --  performance at the cost of geometry detail, especially when using the UPDATE_ALWAYS update_mode.
   --  Note: mesh_lod_threshold does not affect GeometryInstance3D visibility ranges (also known as "manual" LOD
   --  or hierarchical LOD).
   procedure Set_Mesh_Lod_Threshold (Self : Godot.ReflectionProbe.ReflectionProbe; Ratio : Float);

   --  The automatic LOD bias to use for meshes rendered within the ReflectionProbe (this is analog to
   --  Viewport.mesh_lod_threshold). Higher values will use less detailed versions of meshes that have LOD
   --  variations generated. If set to 0.0, automatic LOD is disabled. Increase mesh_lod_threshold to improve
   --  performance at the cost of geometry detail, especially when using the UPDATE_ALWAYS update_mode.
   --  Note: mesh_lod_threshold does not affect GeometryInstance3D visibility ranges (also known as "manual" LOD
   --  or hierarchical LOD).
   function Get_Mesh_Lod_Threshold (Self : Godot.ReflectionProbe.ReflectionProbe) return Float;

   --  The size of the reflection probe. The larger the size, the more space covered by the probe, which will
   --  lower the perceived resolution. It is best to keep the size only as large as you need it.
   --  Note: To better fit areas that are not aligned to the grid, you can rotate the ReflectionProbe node.
   procedure Set_Size (Self : Godot.ReflectionProbe.ReflectionProbe; Size : Godot.Vector3);

   --  The size of the reflection probe. The larger the size, the more space covered by the probe, which will
   --  lower the perceived resolution. It is best to keep the size only as large as you need it.
   --  Note: To better fit areas that are not aligned to the grid, you can rotate the ReflectionProbe node.
   function Get_Size (Self : Godot.ReflectionProbe.ReflectionProbe) return Godot.Vector3;

   --  Sets the origin offset to be used when this ReflectionProbe is in box_projection mode. This can be set to
   --  a non-zero value to ensure a reflection fits a rectangle-shaped room, while reducing the number of objects
   --  that "get in the way" of the reflection.
   procedure Set_Origin_Offset (Self : Godot.ReflectionProbe.ReflectionProbe; Origin_Offset : Godot.Vector3);

   --  Sets the origin offset to be used when this ReflectionProbe is in box_projection mode. This can be set to
   --  a non-zero value to ensure a reflection fits a rectangle-shaped room, while reducing the number of objects
   --  that "get in the way" of the reflection.
   function Get_Origin_Offset (Self : Godot.ReflectionProbe.ReflectionProbe) return Godot.Vector3;

   --  If true, reflections will ignore sky contribution.
   procedure Set_As_Interior (Self : Godot.ReflectionProbe.ReflectionProbe; Enable : Boolean);

   --  If true, reflections will ignore sky contribution.
   function Is_Set_As_Interior (Self : Godot.ReflectionProbe.ReflectionProbe) return Boolean;

   --  If true, enables box projection. This makes reflections look more correct in rectangle-shaped rooms by
   --  offsetting the reflection center depending on the camera's location.
   --  Note: To better fit rectangle-shaped rooms that are not aligned to the grid, you can rotate the
   --  ReflectionProbe node.
   procedure Set_Enable_Box_Projection (Self : Godot.ReflectionProbe.ReflectionProbe; Enable : Boolean);

   --  If true, enables box projection. This makes reflections look more correct in rectangle-shaped rooms by
   --  offsetting the reflection center depending on the camera's location.
   --  Note: To better fit rectangle-shaped rooms that are not aligned to the grid, you can rotate the
   --  ReflectionProbe node.
   function Is_Box_Projection_Enabled (Self : Godot.ReflectionProbe.ReflectionProbe) return Boolean;

   --  If true, computes shadows in the reflection probe. This makes the reflection probe slower to render; you
   --  may want to disable this if using the UPDATE_ALWAYS update_mode.
   procedure Set_Enable_Shadows (Self : Godot.ReflectionProbe.ReflectionProbe; Enable : Boolean);

   --  If true, computes shadows in the reflection probe. This makes the reflection probe slower to render; you
   --  may want to disable this if using the UPDATE_ALWAYS update_mode.
   function Are_Shadows_Enabled (Self : Godot.ReflectionProbe.ReflectionProbe) return Boolean;

   --  Sets the cull mask which determines what objects are drawn by this probe. Every VisualInstance3D with a
   --  layer included in this cull mask will be rendered by the probe. It is best to only include large objects
   --  which are likely to take up a lot of space in the reflection in order to save on rendering cost.
   --  This can also be used to prevent an object from reflecting upon itself (for instance, a ReflectionProbe
   --  centered on a vehicle).
   procedure Set_Cull_Mask (Self : Godot.ReflectionProbe.ReflectionProbe; Layers : Interfaces.Unsigned_32);

   --  Sets the cull mask which determines what objects are drawn by this probe. Every VisualInstance3D with a
   --  layer included in this cull mask will be rendered by the probe. It is best to only include large objects
   --  which are likely to take up a lot of space in the reflection in order to save on rendering cost.
   --  This can also be used to prevent an object from reflecting upon itself (for instance, a ReflectionProbe
   --  centered on a vehicle).
   function Get_Cull_Mask (Self : Godot.ReflectionProbe.ReflectionProbe) return Interfaces.Unsigned_32;

   --  Sets the reflection mask which determines what objects have reflections applied from this probe. Every
   --  VisualInstance3D with a layer included in this reflection mask will have reflections applied from this
   --  probe. See also cull_mask, which can be used to exclude objects from appearing in the reflection while
   --  still making them affected by the ReflectionProbe.
   procedure Set_Reflection_Mask (Self : Godot.ReflectionProbe.ReflectionProbe; Layers : Interfaces.Unsigned_32);

   --  Sets the reflection mask which determines what objects have reflections applied from this probe. Every
   --  VisualInstance3D with a layer included in this reflection mask will have reflections applied from this
   --  probe. See also cull_mask, which can be used to exclude objects from appearing in the reflection while
   --  still making them affected by the ReflectionProbe.
   function Get_Reflection_Mask (Self : Godot.ReflectionProbe.ReflectionProbe) return Interfaces.Unsigned_32;

   --  Sets how frequently the ReflectionProbe is updated. Can be UPDATE_ONCE or UPDATE_ALWAYS.
   procedure Set_Update_Mode (Self : Godot.ReflectionProbe.ReflectionProbe; Mode : Godot.ReflectionProbe.UpdateMode);

   --  Sets how frequently the ReflectionProbe is updated. Can be UPDATE_ONCE or UPDATE_ALWAYS.
   function Get_Update_Mode (Self : Godot.ReflectionProbe.ReflectionProbe) return Godot.ReflectionProbe.UpdateMode;

   --  Make Extended, an Ada type derived from ReflectionProbe, a new Godot class named Name. Give the procedures
   --  that override Godot's virtual methods (Ready => My_Ready'Access...); leave out the others. Instantiate at
   --  library level, and call Register when your library initializes at the Scene level (on the main thread).
   --  Runs_In_Editor: run the class's code in the editor too, as GDScript's @tool does.
   generic
      type Extended is new Godot.ReflectionProbe.ReflectionProbe with private;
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
        (Extended, Name, "ReflectionProbe", Runs_In_Editor, Notification, Is_Abstract, Is_Virtual, Icon, Image,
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

end Godot.ReflectionProbe;
