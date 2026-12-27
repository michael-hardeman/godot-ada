--  GENERATED from extension_api.json by tools/generate.py. DO NOT EDIT.
--  Regenerate with: make generate

with Godot.Callables;
with Godot.Classes;
with Godot.Global_Scope;
with Godot.MeshInstance3D;
with Godot.Node;
with Godot.Properties;
with Godot.Signals;
with Interfaces;
limited with Godot.InputEvent;

package Godot.SoftBody3D is

   --  A deformable 3D physics mesh.
   --
   --  A deformable 3D physics mesh. Used to create elastic or deformable objects such as cloth, rubber, or other
   --  flexible materials.
   --  Additionally, SoftBody3D is subject to wind forces defined in Area3D (see Area3D.wind_source_path,
   --  Area3D.wind_force_magnitude, and Area3D.wind_attenuation_factor).
   --  Note: It's recommended to use Jolt Physics when using SoftBody3D instead of GodotPhysics3D, as Jolt
   --  Physics' soft body implementation is faster and more reliable. Jolt Physics is the default for projects
   --  created with Godot 4.6 or later. For projects created with older Godot versions, you can switch the
   --  physics engine using the ProjectSettings.physics/3d/physics_engine project setting.
   type SoftBody3D is new Godot.MeshInstance3D.MeshInstance3D with null record;

   type DisableMode is
      --  When Node.process_mode is set to Node.PROCESS_MODE_DISABLED, remove from the physics simulation to
      --  stop all physics interactions with this SoftBody3D.
      --  Automatically re-added to the physics simulation when the Node is processed again.
     (DISABLE_MODE_REMOVE,
      --  When Node.process_mode is set to Node.PROCESS_MODE_DISABLED, do not affect the physics simulation.
      DISABLE_MODE_KEEP_ACTIVE);
   for DisableMode use
     (DISABLE_MODE_REMOVE => 0,
      DISABLE_MODE_KEEP_ACTIVE => 1);
   for DisableMode'Size use 64;

   --  A new SoftBody3D, like SoftBody3D.new () in GDScript.
   function Create return SoftBody3D'Class;

   --  Returns the internal RID used by the PhysicsServer3D for this body.
   function Get_Physics_Rid (Self : Godot.SoftBody3D.SoftBody3D) return Godot.RID;

   --  The physics layers this SoftBody3D scans. Collision objects can scan one or more of 32 different layers.
   --  See also collision_layer.
   --  Note: Object A can detect a contact with object B only if object B is in any of the layers that object A
   --  scans. See Collision layers and masks
   --  ($DOCS_URL/tutorials/physics/physics_introduction.html#collision-layers-and-masks) in the documentation
   --  for more information.
   procedure Set_Collision_Mask (Self : Godot.SoftBody3D.SoftBody3D; Collision_Mask : Interfaces.Unsigned_32);

   --  The physics layers this SoftBody3D scans. Collision objects can scan one or more of 32 different layers.
   --  See also collision_layer.
   --  Note: Object A can detect a contact with object B only if object B is in any of the layers that object A
   --  scans. See Collision layers and masks
   --  ($DOCS_URL/tutorials/physics/physics_introduction.html#collision-layers-and-masks) in the documentation
   --  for more information.
   function Get_Collision_Mask (Self : Godot.SoftBody3D.SoftBody3D) return Interfaces.Unsigned_32;

   --  The physics layers this SoftBody3D is in. Collision objects can exist in one or more of 32 different
   --  layers. See also collision_mask.
   --  Note: Object A can detect a contact with object B only if object B is in any of the layers that object A
   --  scans. See Collision layers and masks
   --  ($DOCS_URL/tutorials/physics/physics_introduction.html#collision-layers-and-masks) in the documentation
   --  for more information.
   procedure Set_Collision_Layer (Self : Godot.SoftBody3D.SoftBody3D; Collision_Layer : Interfaces.Unsigned_32);

   --  The physics layers this SoftBody3D is in. Collision objects can exist in one or more of 32 different
   --  layers. See also collision_mask.
   --  Note: Object A can detect a contact with object B only if object B is in any of the layers that object A
   --  scans. See Collision layers and masks
   --  ($DOCS_URL/tutorials/physics/physics_introduction.html#collision-layers-and-masks) in the documentation
   --  for more information.
   function Get_Collision_Layer (Self : Godot.SoftBody3D.SoftBody3D) return Interfaces.Unsigned_32;

   --  Based on Value, enables or disables the specified layer in the collision_mask, given a Layer_Number
   --  between 1 and 32.
   procedure Set_Collision_Mask_Value
     (Self         : Godot.SoftBody3D.SoftBody3D;
      Layer_Number : Integer;
      Value        : Boolean);

   --  Returns whether or not the specified layer of the collision_mask is enabled, given a Layer_Number between
   --  1 and 32.
   function Get_Collision_Mask_Value (Self : Godot.SoftBody3D.SoftBody3D; Layer_Number : Integer) return Boolean;

   --  Based on Value, enables or disables the specified layer in the collision_layer, given a Layer_Number
   --  between 1 and 32.
   procedure Set_Collision_Layer_Value
     (Self         : Godot.SoftBody3D.SoftBody3D;
      Layer_Number : Integer;
      Value        : Boolean);

   --  Returns whether or not the specified layer of the collision_layer is enabled, given a Layer_Number between
   --  1 and 32.
   function Get_Collision_Layer_Value (Self : Godot.SoftBody3D.SoftBody3D; Layer_Number : Integer) return Boolean;

   --  NodePath to a CollisionObject3D this SoftBody3D should avoid clipping.
   procedure Set_Parent_Collision_Ignore
     (Self                    : Godot.SoftBody3D.SoftBody3D;
      Parent_Collision_Ignore : Godot.NodePath);

   --  NodePath to a CollisionObject3D this SoftBody3D should avoid clipping.
   function Get_Parent_Collision_Ignore (Self : Godot.SoftBody3D.SoftBody3D) return Godot.NodePath;

   --  Defines the behavior in physics when Node.process_mode is set to Node.PROCESS_MODE_DISABLED.
   procedure Set_Disable_Mode (Self : Godot.SoftBody3D.SoftBody3D; Mode : Godot.SoftBody3D.DisableMode);

   --  Defines the behavior in physics when Node.process_mode is set to Node.PROCESS_MODE_DISABLED.
   function Get_Disable_Mode (Self : Godot.SoftBody3D.SoftBody3D) return Godot.SoftBody3D.DisableMode;

   --  Returns an array of nodes that were added as collision exceptions for this body.
   --  Godot types: the result is Array[PhysicsBody3D].
   function Get_Collision_Exceptions (Self : Godot.SoftBody3D.SoftBody3D) return Godot.GArray;

   --  Adds a body to the list of bodies that this body can't collide with.
   procedure Add_Collision_Exception_With (Self : Godot.SoftBody3D.SoftBody3D; Body_Value : Godot.Node.Node'Class);

   --  Removes a body from the list of bodies that this body can't collide with.
   procedure Remove_Collision_Exception_With (Self : Godot.SoftBody3D.SoftBody3D; Body_Value : Godot.Node.Node'Class);

   --  Increasing this value will improve the resulting simulation, but can affect performance. Use with care.
   procedure Set_Simulation_Precision (Self : Godot.SoftBody3D.SoftBody3D; Simulation_Precision : Integer);

   --  Increasing this value will improve the resulting simulation, but can affect performance. Use with care.
   function Get_Simulation_Precision (Self : Godot.SoftBody3D.SoftBody3D) return Integer;

   --  The SoftBody3D's mass.
   procedure Set_Total_Mass (Self : Godot.SoftBody3D.SoftBody3D; Mass : Float);

   --  The SoftBody3D's mass.
   function Get_Total_Mass (Self : Godot.SoftBody3D.SoftBody3D) return Float;

   --  Higher values will result in a stiffer body, while lower values will increase the body's ability to bend.
   --  The value can be between 0.0 and 1.0 (inclusive).
   procedure Set_Linear_Stiffness (Self : Godot.SoftBody3D.SoftBody3D; Linear_Stiffness : Float);

   --  Higher values will result in a stiffer body, while lower values will increase the body's ability to bend.
   --  The value can be between 0.0 and 1.0 (inclusive).
   function Get_Linear_Stiffness (Self : Godot.SoftBody3D.SoftBody3D) return Float;

   --  Scales the rest lengths of SoftBody3D's edge constraints. Positive values shrink the mesh, while negative
   --  values expand it. For example, a value of 0.1 shortens the edges of the mesh by 10%, while -0.1 expands
   --  the edges by 10%.
   --  Note: shrinking_factor is best used on surface meshes with pinned points.
   procedure Set_Shrinking_Factor (Self : Godot.SoftBody3D.SoftBody3D; Shrinking_Factor : Float);

   --  Scales the rest lengths of SoftBody3D's edge constraints. Positive values shrink the mesh, while negative
   --  values expand it. For example, a value of 0.1 shortens the edges of the mesh by 10%, while -0.1 expands
   --  the edges by 10%.
   --  Note: shrinking_factor is best used on surface meshes with pinned points.
   function Get_Shrinking_Factor (Self : Godot.SoftBody3D.SoftBody3D) return Float;

   --  The pressure coefficient of this soft body. Simulate pressure build-up from inside this body. Higher
   --  values increase the strength of this effect.
   procedure Set_Pressure_Coefficient (Self : Godot.SoftBody3D.SoftBody3D; Pressure_Coefficient : Float);

   --  The pressure coefficient of this soft body. Simulate pressure build-up from inside this body. Higher
   --  values increase the strength of this effect.
   function Get_Pressure_Coefficient (Self : Godot.SoftBody3D.SoftBody3D) return Float;

   --  The body's damping coefficient. Higher values will slow down the body more noticeably when forces are
   --  applied.
   procedure Set_Damping_Coefficient (Self : Godot.SoftBody3D.SoftBody3D; Damping_Coefficient : Float);

   --  The body's damping coefficient. Higher values will slow down the body more noticeably when forces are
   --  applied.
   function Get_Damping_Coefficient (Self : Godot.SoftBody3D.SoftBody3D) return Float;

   --  The body's drag coefficient. Higher values increase this body's air resistance.
   --  Note: This value is currently unused by Godot's default physics implementation.
   procedure Set_Drag_Coefficient (Self : Godot.SoftBody3D.SoftBody3D; Drag_Coefficient : Float);

   --  The body's drag coefficient. Higher values increase this body's air resistance.
   --  Note: This value is currently unused by Godot's default physics implementation.
   function Get_Drag_Coefficient (Self : Godot.SoftBody3D.SoftBody3D) return Float;

   --  Returns local translation of a vertex in the surface array.
   function Get_Point_Transform (Self : Godot.SoftBody3D.SoftBody3D; Point_Index : Integer) return Godot.Vector3;

   --  Applies an impulse to a point.
   --  An impulse is time-independent! Applying an impulse every frame would result in a framerate-dependent
   --  force. For this reason, it should only be used when simulating one-time impacts (use the "_force"
   --  functions otherwise).
   procedure Apply_Impulse
     (Self        : Godot.SoftBody3D.SoftBody3D;
      Point_Index : Integer;
      Impulse     : Godot.Vector3);

   --  Applies a force to a point. A force is time dependent and meant to be applied every physics update.
   procedure Apply_Force
     (Self        : Godot.SoftBody3D.SoftBody3D;
      Point_Index : Integer;
      Force       : Godot.Vector3);

   --  Distributes and applies an impulse to all points.
   --  An impulse is time-independent! Applying an impulse every frame would result in a framerate-dependent
   --  force. For this reason, it should only be used when simulating one-time impacts (use the "_force"
   --  functions otherwise).
   procedure Apply_Central_Impulse (Self : Godot.SoftBody3D.SoftBody3D; Impulse : Godot.Vector3);

   --  Distributes and applies a force to all points. A force is time dependent and meant to be applied every
   --  physics update.
   procedure Apply_Central_Force (Self : Godot.SoftBody3D.SoftBody3D; Force : Godot.Vector3);

   --  Sets the pinned state of a surface vertex. When set to true, the optional Attachment_Path can define a
   --  Node3D the pinned vertex will be attached to.
   procedure Set_Point_Pinned
     (Self            : Godot.SoftBody3D.SoftBody3D;
      Point_Index     : Integer;
      Pinned          : Boolean;
      Attachment_Path : Godot.NodePath := "";
      Insert_At       : Integer := -1);

   --  Returns true if vertex is set to pinned.
   function Is_Point_Pinned (Self : Godot.SoftBody3D.SoftBody3D; Point_Index : Integer) return Boolean;

   --  The number of vertices (points) on the soft body mesh.
   function Get_Point_Count (Self : Godot.SoftBody3D.SoftBody3D) return Integer;

   --  If true, the SoftBody3D will respond to RayCast3Ds.
   procedure Set_Ray_Pickable (Self : Godot.SoftBody3D.SoftBody3D; Ray_Pickable : Boolean);

   --  If true, the SoftBody3D will respond to RayCast3Ds.
   function Is_Ray_Pickable (Self : Godot.SoftBody3D.SoftBody3D) return Boolean;

   --  Make Extended, an Ada type derived from SoftBody3D, a new Godot class named Name. Give the procedures that
   --  override Godot's virtual methods (Ready => My_Ready'Access...); leave out the others. Instantiate at
   --  library level, and call Register when your library initializes at the Scene level (on the main thread).
   --  Runs_In_Editor: run the class's code in the editor too, as GDScript's @tool does.
   generic
      type Extended is new Godot.SoftBody3D.SoftBody3D with private;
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
        (Extended, Name, "SoftBody3D", Runs_In_Editor, Notification, Is_Abstract, Is_Virtual, Icon, Image,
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

end Godot.SoftBody3D;
