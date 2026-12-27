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
limited with Godot.Texture3D;

package Godot.GPUParticlesCollisionSDF3D is

   --  A baked signed distance field 3D particle collision shape affecting GPUParticles3D nodes.
   --
   --  A baked signed distance field 3D particle collision shape affecting GPUParticles3D nodes.
   --  Signed distance fields (SDF) allow for efficiently representing approximate collision shapes for convex
   --  and concave objects of any shape. This is more flexible than GPUParticlesCollisionHeightField3D, but it
   --  requires a baking step.
   --  Baking: The signed distance field texture can be baked by selecting the GPUParticlesCollisionSDF3D node in
   --  the editor, then clicking Bake SDF at the top of the 3D viewport. Any visible MeshInstance3Ds within the
   --  size will be taken into account for baking, regardless of their GeometryInstance3D.gi_mode.
   --  Note: Baking a GPUParticlesCollisionSDF3D's texture is only possible within the editor, as there is no
   --  bake method exposed for use in exported projects. However, it's still possible to load pre-baked
   --  Texture3Ds into its texture property in an exported project.
   --  Note: ParticleProcessMaterial.collision_mode must be ParticleProcessMaterial.COLLISION_RIGID or
   --  ParticleProcessMaterial.COLLISION_HIDE_ON_CONTACT on the GPUParticles3D's process material for collision
   --  to work.
   --  Note: Particle collision only affects GPUParticles3D, not CPUParticles3D.
   type GPUParticlesCollisionSDF3D is new Godot.GPUParticlesCollision3D.GPUParticlesCollision3D with null record;

   type Resolution is
      --  Bake a 16x16x16 signed distance field. This is the fastest option, but also the least precise.
     (RESOLUTION_16,
      --  Bake a 32x32x32 signed distance field.
      RESOLUTION_32,
      --  Bake a 64x64x64 signed distance field.
      RESOLUTION_64,
      --  Bake a 128x128x128 signed distance field.
      RESOLUTION_128,
      --  Bake a 256x256x256 signed distance field.
      RESOLUTION_256,
      --  Bake a 512x512x512 signed distance field. This is the slowest option, but also the most precise.
      RESOLUTION_512,
      --  Represents the size of the Resolution enum.
      RESOLUTION_MAX);
   for Resolution use
     (RESOLUTION_16 => 0,
      RESOLUTION_32 => 1,
      RESOLUTION_64 => 2,
      RESOLUTION_128 => 3,
      RESOLUTION_256 => 4,
      RESOLUTION_512 => 5,
      RESOLUTION_MAX => 6);
   for Resolution'Size use 64;

   --  A new GPUParticlesCollisionSDF3D, like GPUParticlesCollisionSDF3D.new () in GDScript.
   function Create return GPUParticlesCollisionSDF3D'Class;

   --  The collision SDF's size in 3D units. To improve SDF quality, the size should be set as small as possible
   --  while covering the parts of the scene you need.
   procedure Set_Size (Self : Godot.GPUParticlesCollisionSDF3D.GPUParticlesCollisionSDF3D; Size : Godot.Vector3);

   --  The collision SDF's size in 3D units. To improve SDF quality, the size should be set as small as possible
   --  while covering the parts of the scene you need.
   function Get_Size (Self : Godot.GPUParticlesCollisionSDF3D.GPUParticlesCollisionSDF3D) return Godot.Vector3;

   --  The bake resolution to use for the signed distance field texture. The texture must be baked again for
   --  changes to the resolution property to be effective. Higher resolutions have a greater performance cost and
   --  take more time to bake. Higher resolutions also result in larger baked textures, leading to increased VRAM
   --  and storage space requirements. To improve performance and reduce bake times, use the lowest resolution
   --  possible for the object you're representing the collision of.
   procedure Set_Resolution
     (Self             : Godot.GPUParticlesCollisionSDF3D.GPUParticlesCollisionSDF3D;
      Resolution_Value : Godot.GPUParticlesCollisionSDF3D.Resolution);

   --  The bake resolution to use for the signed distance field texture. The texture must be baked again for
   --  changes to the resolution property to be effective. Higher resolutions have a greater performance cost and
   --  take more time to bake. Higher resolutions also result in larger baked textures, leading to increased VRAM
   --  and storage space requirements. To improve performance and reduce bake times, use the lowest resolution
   --  possible for the object you're representing the collision of.
   function Get_Resolution
     (Self : Godot.GPUParticlesCollisionSDF3D.GPUParticlesCollisionSDF3D)
     return Godot.GPUParticlesCollisionSDF3D.Resolution;

   --  The 3D texture representing the signed distance field.
   procedure Set_Texture
     (Self    : Godot.GPUParticlesCollisionSDF3D.GPUParticlesCollisionSDF3D;
      Texture : Godot.Texture3D.Texture3D'Class);

   --  The 3D texture representing the signed distance field.
   function Get_Texture
     (Self : Godot.GPUParticlesCollisionSDF3D.GPUParticlesCollisionSDF3D) return Godot.Texture3D.Texture3D'Class;

   --  The collision shape's thickness. Unlike other particle colliders, GPUParticlesCollisionSDF3D is actually
   --  hollow on the inside. thickness can be increased to prevent particles from tunneling through the collision
   --  shape at high speeds, or when the GPUParticlesCollisionSDF3D is moved.
   procedure Set_Thickness (Self : Godot.GPUParticlesCollisionSDF3D.GPUParticlesCollisionSDF3D; Thickness : Float);

   --  The collision shape's thickness. Unlike other particle colliders, GPUParticlesCollisionSDF3D is actually
   --  hollow on the inside. thickness can be increased to prevent particles from tunneling through the collision
   --  shape at high speeds, or when the GPUParticlesCollisionSDF3D is moved.
   function Get_Thickness (Self : Godot.GPUParticlesCollisionSDF3D.GPUParticlesCollisionSDF3D) return Float;

   --  The visual layers to account for when baking the particle collision SDF. Only MeshInstance3Ds whose
   --  VisualInstance3D.layers match with this bake_mask will be included in the generated particle collision
   --  SDF. By default, all objects are taken into account for the particle collision SDF baking.
   procedure Set_Bake_Mask
     (Self : Godot.GPUParticlesCollisionSDF3D.GPUParticlesCollisionSDF3D;
      Mask : Interfaces.Unsigned_32);

   --  The visual layers to account for when baking the particle collision SDF. Only MeshInstance3Ds whose
   --  VisualInstance3D.layers match with this bake_mask will be included in the generated particle collision
   --  SDF. By default, all objects are taken into account for the particle collision SDF baking.
   function Get_Bake_Mask
     (Self : Godot.GPUParticlesCollisionSDF3D.GPUParticlesCollisionSDF3D) return Interfaces.Unsigned_32;

   --  Based on Value, enables or disables the specified layer in the bake_mask, given a Layer_Number between 1
   --  and 32.
   procedure Set_Bake_Mask_Value
     (Self         : Godot.GPUParticlesCollisionSDF3D.GPUParticlesCollisionSDF3D;
      Layer_Number : Integer;
      Value        : Boolean);

   --  Returns whether or not the specified layer of the bake_mask is enabled, given a Layer_Number between 1 and
   --  32.
   function Get_Bake_Mask_Value
     (Self         : Godot.GPUParticlesCollisionSDF3D.GPUParticlesCollisionSDF3D;
      Layer_Number : Integer) return Boolean;

   --  Make Extended, an Ada type derived from GPUParticlesCollisionSDF3D, a new Godot class named Name. Give the
   --  procedures that override Godot's virtual methods (Ready => My_Ready'Access...); leave out the others.
   --  Instantiate at library level, and call Register when your library initializes at the Scene level (on the
   --  main thread).
   --  Runs_In_Editor: run the class's code in the editor too, as GDScript's @tool does.
   generic
      type Extended is new Godot.GPUParticlesCollisionSDF3D.GPUParticlesCollisionSDF3D with private;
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
        (Extended, Name, "GPUParticlesCollisionSDF3D", Runs_In_Editor, Notification, Is_Abstract, Is_Virtual, Icon,
          Image,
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

end Godot.GPUParticlesCollisionSDF3D;
