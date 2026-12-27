--  GENERATED from extension_api.json by tools/generate.py. DO NOT EDIT.
--  Regenerate with: make generate

with Godot.Callables;
with Godot.Classes;
with Godot.GPUParticlesCollision3D;
with Godot.Global_Scope;
with Godot.Properties;
with Godot.Signals;
with Interfaces;
limited with Godot.InputEvent;

package Godot.GPUParticlesCollisionHeightField3D is

   --  A real-time heightmap-shaped 3D particle collision shape affecting GPUParticles3D nodes.
   --
   --  A real-time heightmap-shaped 3D particle collision shape affecting GPUParticles3D nodes.
   --  Heightmap shapes allow for efficiently representing collisions for convex and concave objects with a
   --  single "floor" (such as terrain). This is less flexible than GPUParticlesCollisionSDF3D, but it doesn't
   --  require a baking step.
   --  GPUParticlesCollisionHeightField3D can also be regenerated in real-time when it is moved, when the camera
   --  moves, or even continuously. This makes GPUParticlesCollisionHeightField3D a good choice for weather
   --  effects such as rain and snow and games with highly dynamic geometry. However, this class is limited since
   --  heightmaps cannot represent overhangs (e.g. indoors or caves).
   --  Note: ParticleProcessMaterial.collision_mode must be true on the GPUParticles3D's process material for
   --  collision to work.
   --  Note: Particle collision only affects GPUParticles3D, not CPUParticles3D.
   type GPUParticlesCollisionHeightField3D is new Godot.GPUParticlesCollision3D.GPUParticlesCollision3D
     with null record;

   type Resolution is
      --  Generate a 256x256 heightmap. Intended for small-scale scenes, or larger scenes with no distant
      --  particles.
     (RESOLUTION_256,
      --  Generate a 512x512 heightmap. Intended for medium-scale scenes, or larger scenes with no distant
      --  particles.
      RESOLUTION_512,
      --  Generate a 1024x1024 heightmap. Intended for large scenes with distant particles.
      RESOLUTION_1024,
      --  Generate a 2048x2048 heightmap. Intended for very large scenes with distant particles.
      RESOLUTION_2048,
      --  Generate a 4096x4096 heightmap. Intended for huge scenes with distant particles.
      RESOLUTION_4096,
      --  Generate a 8192x8192 heightmap. Intended for gigantic scenes with distant particles.
      RESOLUTION_8192,
      --  Represents the size of the Resolution enum.
      RESOLUTION_MAX);
   for Resolution use
     (RESOLUTION_256 => 0,
      RESOLUTION_512 => 1,
      RESOLUTION_1024 => 2,
      RESOLUTION_2048 => 3,
      RESOLUTION_4096 => 4,
      RESOLUTION_8192 => 5,
      RESOLUTION_MAX => 6);
   for Resolution'Size use 64;

   type UpdateMode is
      --  Only update the heightmap when the GPUParticlesCollisionHeightField3D node is moved, or when the
      --  camera moves if follow_camera_enabled is true. An update can be forced by slightly moving the
      --  GPUParticlesCollisionHeightField3D in any direction, or by calling
      --  RenderingServer.Particles_Collision_Height_Field_Update.
     (UPDATE_MODE_WHEN_MOVED,
      --  Update the heightmap every frame. This has a significant performance cost. This update should only
      --  be used when geometry that particles can collide with changes significantly during gameplay.
      UPDATE_MODE_ALWAYS);
   for UpdateMode use
     (UPDATE_MODE_WHEN_MOVED => 0,
      UPDATE_MODE_ALWAYS => 1);
   for UpdateMode'Size use 64;

   --  A new GPUParticlesCollisionHeightField3D, like GPUParticlesCollisionHeightField3D.new () in GDScript.
   function Create return GPUParticlesCollisionHeightField3D'Class;

   --  The collision heightmap's size in 3D units. To improve heightmap quality, size should be set as small as
   --  possible while covering the parts of the scene you need.
   procedure Set_Size
     (Self : Godot.GPUParticlesCollisionHeightField3D.GPUParticlesCollisionHeightField3D;
      Size : Godot.Vector3);

   --  The collision heightmap's size in 3D units. To improve heightmap quality, size should be set as small as
   --  possible while covering the parts of the scene you need.
   function Get_Size
     (Self : Godot.GPUParticlesCollisionHeightField3D.GPUParticlesCollisionHeightField3D) return Godot.Vector3;

   --  Higher resolutions can represent small details more accurately in large scenes, at the cost of lower
   --  performance. If update_mode is UPDATE_MODE_ALWAYS, consider using the lowest resolution possible.
   procedure Set_Resolution
     (Self             : Godot.GPUParticlesCollisionHeightField3D.GPUParticlesCollisionHeightField3D;
      Resolution_Value : Godot.GPUParticlesCollisionHeightField3D.Resolution);

   --  Higher resolutions can represent small details more accurately in large scenes, at the cost of lower
   --  performance. If update_mode is UPDATE_MODE_ALWAYS, consider using the lowest resolution possible.
   function Get_Resolution
     (Self : Godot.GPUParticlesCollisionHeightField3D.GPUParticlesCollisionHeightField3D)
     return Godot.GPUParticlesCollisionHeightField3D.Resolution;

   --  The update policy to use for the generated heightmap.
   procedure Set_Update_Mode
     (Self        : Godot.GPUParticlesCollisionHeightField3D.GPUParticlesCollisionHeightField3D;
      Update_Mode : Godot.GPUParticlesCollisionHeightField3D.UpdateMode);

   --  The update policy to use for the generated heightmap.
   function Get_Update_Mode
     (Self : Godot.GPUParticlesCollisionHeightField3D.GPUParticlesCollisionHeightField3D)
     return Godot.GPUParticlesCollisionHeightField3D.UpdateMode;

   --  The visual layers to account for when updating the heightmap. Only MeshInstance3Ds whose
   --  VisualInstance3D.layers match with this heightfield_mask will be included in the heightmap collision
   --  update. By default, all 20 user-visible layers are taken into account for updating the heightmap
   --  collision.
   --  Note: Since the heightfield_mask allows for 32 layers to be stored in total, there are an additional 12
   --  layers that are only used internally by the engine and aren't exposed in the editor. Setting
   --  heightfield_mask using a script allows you to toggle those reserved layers, which can be useful for editor
   --  plugins.
   --  To adjust heightfield_mask more easily using a script, use Get_Heightfield_Mask_Value and
   --  Set_Heightfield_Mask_Value.
   procedure Set_Heightfield_Mask
     (Self             : Godot.GPUParticlesCollisionHeightField3D.GPUParticlesCollisionHeightField3D;
      Heightfield_Mask : Interfaces.Unsigned_32);

   --  The visual layers to account for when updating the heightmap. Only MeshInstance3Ds whose
   --  VisualInstance3D.layers match with this heightfield_mask will be included in the heightmap collision
   --  update. By default, all 20 user-visible layers are taken into account for updating the heightmap
   --  collision.
   --  Note: Since the heightfield_mask allows for 32 layers to be stored in total, there are an additional 12
   --  layers that are only used internally by the engine and aren't exposed in the editor. Setting
   --  heightfield_mask using a script allows you to toggle those reserved layers, which can be useful for editor
   --  plugins.
   --  To adjust heightfield_mask more easily using a script, use Get_Heightfield_Mask_Value and
   --  Set_Heightfield_Mask_Value.
   function Get_Heightfield_Mask
     (Self : Godot.GPUParticlesCollisionHeightField3D.GPUParticlesCollisionHeightField3D)
     return Interfaces.Unsigned_32;

   --  Based on Value, enables or disables the specified layer in the heightfield_mask, given a Layer_Number
   --  between 1 and 20, inclusive.
   procedure Set_Heightfield_Mask_Value
     (Self         : Godot.GPUParticlesCollisionHeightField3D.GPUParticlesCollisionHeightField3D;
      Layer_Number : Integer;
      Value        : Boolean);

   --  Returns true if the specified layer of the heightfield_mask is enabled, given a Layer_Number between 1 and
   --  20, inclusive.
   function Get_Heightfield_Mask_Value
     (Self         : Godot.GPUParticlesCollisionHeightField3D.GPUParticlesCollisionHeightField3D;
      Layer_Number : Integer) return Boolean;

   --  If true, the GPUParticlesCollisionHeightField3D will follow the current camera in global space. The
   --  GPUParticlesCollisionHeightField3D does not need to be a child of the Camera3D node for this to work.
   --  Following the camera has a performance cost, as it will force the heightmap to update whenever the camera
   --  moves. Consider lowering resolution to improve performance if follow_camera_enabled is true.
   procedure Set_Follow_Camera_Enabled
     (Self    : Godot.GPUParticlesCollisionHeightField3D.GPUParticlesCollisionHeightField3D;
      Enabled : Boolean);

   --  If true, the GPUParticlesCollisionHeightField3D will follow the current camera in global space. The
   --  GPUParticlesCollisionHeightField3D does not need to be a child of the Camera3D node for this to work.
   --  Following the camera has a performance cost, as it will force the heightmap to update whenever the camera
   --  moves. Consider lowering resolution to improve performance if follow_camera_enabled is true.
   function Is_Follow_Camera_Enabled
     (Self : Godot.GPUParticlesCollisionHeightField3D.GPUParticlesCollisionHeightField3D) return Boolean;

   --  Make Extended, an Ada type derived from GPUParticlesCollisionHeightField3D, a new Godot class named Name.
   --  Give the procedures that override Godot's virtual methods (Ready => My_Ready'Access...); leave out the
   --  others. Instantiate at library level, and call Register when your library initializes at the Scene level
   --  (on the main thread).
   --  Runs_In_Editor: run the class's code in the editor too, as GDScript's @tool does.
   generic
      type Extended is new Godot.GPUParticlesCollisionHeightField3D.GPUParticlesCollisionHeightField3D with private;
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
        (Extended, Name, "GPUParticlesCollisionHeightField3D", Runs_In_Editor, Notification, Is_Abstract, Is_Virtual,
          Icon, Image,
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

end Godot.GPUParticlesCollisionHeightField3D;
