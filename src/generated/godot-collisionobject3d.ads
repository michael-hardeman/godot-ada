--  GENERATED from extension_api.json by tools/generate.py. DO NOT EDIT.
--  Regenerate with: make generate

with Godot.Callables;
with Godot.Classes;
with Godot.Global_Scope;
with Godot.Node3D;
with Godot.Object;
with Godot.Properties;
with Godot.Signals;
with Interfaces;
limited with Godot.Camera3D;
limited with Godot.InputEvent;
limited with Godot.Shape3D;

package Godot.CollisionObject3D is

   --  Abstract base class for 3D physics objects.
   --
   --  Abstract base class for 3D physics objects. CollisionObject3D can hold any number of Shape3Ds for
   --  collision. Each shape must be assigned to a shape owner. Shape owners are not nodes and do not appear in
   --  the editor, but are accessible through code using the shape_owner_* methods.
   --  Warning: With a non-uniform scale, this node will likely not behave as expected. It is advised to keep its
   --  scale the same on all axes and adjust its collision shape(s) instead.
   type CollisionObject3D is new Godot.Node3D.Node3D with null record;

   type DisableMode is
      --  When Node.process_mode is set to Node.PROCESS_MODE_DISABLED, remove from the physics simulation to
      --  stop all physics interactions with this CollisionObject3D.
      --  Automatically re-added to the physics simulation when the Node is processed again.
     (DISABLE_MODE_REMOVE,
      --  When Node.process_mode is set to Node.PROCESS_MODE_DISABLED, make the body static. Doesn't affect
      --  Area3D. PhysicsBody3D can't be affected by forces or other bodies while static.
      --  Automatically set PhysicsBody3D back to its original mode when the Node is processed again.
      DISABLE_MODE_MAKE_STATIC,
      --  When Node.process_mode is set to Node.PROCESS_MODE_DISABLED, do not affect the physics simulation.
      DISABLE_MODE_KEEP_ACTIVE);
   for DisableMode use
     (DISABLE_MODE_REMOVE => 0,
      DISABLE_MODE_MAKE_STATIC => 1,
      DISABLE_MODE_KEEP_ACTIVE => 2);
   for DisableMode'Size use 64;

   --  The physics layers this CollisionObject3D is in. Collision objects can exist in one or more of 32
   --  different layers. See also collision_mask. For an easier way to change this value from a script, see
   --  Set_Collision_Layer_Value.
   --  Note: Object A can detect a contact with object B only if object B is in any of the layers that object A
   --  scans. See Collision layers and masks
   --  ($DOCS_URL/tutorials/physics/physics_introduction.html#collision-layers-and-masks) in the documentation
   --  for more information.
   procedure Set_Collision_Layer (Self : Godot.CollisionObject3D.CollisionObject3D; Layer : Interfaces.Unsigned_32);

   --  The physics layers this CollisionObject3D is in. Collision objects can exist in one or more of 32
   --  different layers. See also collision_mask. For an easier way to change this value from a script, see
   --  Set_Collision_Layer_Value.
   --  Note: Object A can detect a contact with object B only if object B is in any of the layers that object A
   --  scans. See Collision layers and masks
   --  ($DOCS_URL/tutorials/physics/physics_introduction.html#collision-layers-and-masks) in the documentation
   --  for more information.
   function Get_Collision_Layer (Self : Godot.CollisionObject3D.CollisionObject3D) return Interfaces.Unsigned_32;

   --  The physics layers this CollisionObject3D scans. Collision objects can scan one or more of 32 different
   --  layers. See also collision_layer. For an easier way to change this value from a script, see
   --  Set_Collision_Mask_Value.
   --  Note: Object A can detect a contact with object B only if object B is in any of the layers that object A
   --  scans. See Collision layers and masks
   --  ($DOCS_URL/tutorials/physics/physics_introduction.html#collision-layers-and-masks) in the documentation
   --  for more information.
   procedure Set_Collision_Mask (Self : Godot.CollisionObject3D.CollisionObject3D; Mask : Interfaces.Unsigned_32);

   --  The physics layers this CollisionObject3D scans. Collision objects can scan one or more of 32 different
   --  layers. See also collision_layer. For an easier way to change this value from a script, see
   --  Set_Collision_Mask_Value.
   --  Note: Object A can detect a contact with object B only if object B is in any of the layers that object A
   --  scans. See Collision layers and masks
   --  ($DOCS_URL/tutorials/physics/physics_introduction.html#collision-layers-and-masks) in the documentation
   --  for more information.
   function Get_Collision_Mask (Self : Godot.CollisionObject3D.CollisionObject3D) return Interfaces.Unsigned_32;

   --  Based on Value, enables or disables the specified layer in the collision_layer, given a Layer_Number
   --  between 1 and 32. This simplifies editing this CollisionObject3D's collision layer compared to assigning
   --  the collision_layer property directly.
   procedure Set_Collision_Layer_Value
     (Self         : Godot.CollisionObject3D.CollisionObject3D;
      Layer_Number : Integer;
      Value        : Boolean);

   --  Returns whether or not the specified layer of the collision_layer is enabled, given a Layer_Number between
   --  1 and 32.
   function Get_Collision_Layer_Value
     (Self         : Godot.CollisionObject3D.CollisionObject3D;
      Layer_Number : Integer) return Boolean;

   --  Based on Value, enables or disables the specified layer in the collision_mask, given a Layer_Number
   --  between 1 and 32. This simplifies editing this CollisionObject3D's collision mask compared to assigning
   --  the collision_mask property directly.
   procedure Set_Collision_Mask_Value
     (Self         : Godot.CollisionObject3D.CollisionObject3D;
      Layer_Number : Integer;
      Value        : Boolean);

   --  Returns whether or not the specified layer of the collision_mask is enabled, given a Layer_Number between
   --  1 and 32.
   function Get_Collision_Mask_Value
     (Self         : Godot.CollisionObject3D.CollisionObject3D;
      Layer_Number : Integer) return Boolean;

   --  The priority used to solve colliding when occurring penetration. The higher the priority is, the lower the
   --  penetration into the object will be. This can for example be used to prevent the player from breaking
   --  through the boundaries of a level.
   procedure Set_Collision_Priority (Self : Godot.CollisionObject3D.CollisionObject3D; Priority : Float);

   --  The priority used to solve colliding when occurring penetration. The higher the priority is, the lower the
   --  penetration into the object will be. This can for example be used to prevent the player from breaking
   --  through the boundaries of a level.
   function Get_Collision_Priority (Self : Godot.CollisionObject3D.CollisionObject3D) return Float;

   --  Defines the behavior in physics when Node.process_mode is set to Node.PROCESS_MODE_DISABLED.
   procedure Set_Disable_Mode
     (Self : Godot.CollisionObject3D.CollisionObject3D;
      Mode : Godot.CollisionObject3D.DisableMode);

   --  Defines the behavior in physics when Node.process_mode is set to Node.PROCESS_MODE_DISABLED.
   function Get_Disable_Mode
     (Self : Godot.CollisionObject3D.CollisionObject3D) return Godot.CollisionObject3D.DisableMode;

   --  If true, this object is pickable. A pickable object can detect the mouse pointer entering/leaving, and if
   --  the mouse is inside it, report input events. Requires at least one collision_layer bit to be set.
   procedure Set_Ray_Pickable (Self : Godot.CollisionObject3D.CollisionObject3D; Ray_Pickable : Boolean);

   --  If true, this object is pickable. A pickable object can detect the mouse pointer entering/leaving, and if
   --  the mouse is inside it, report input events. Requires at least one collision_layer bit to be set.
   function Is_Ray_Pickable (Self : Godot.CollisionObject3D.CollisionObject3D) return Boolean;

   --  If true, the CollisionObject3D will continue to receive input events as the mouse is dragged across its
   --  shapes.
   procedure Set_Capture_Input_On_Drag (Self : Godot.CollisionObject3D.CollisionObject3D; Enable : Boolean);

   --  If true, the CollisionObject3D will continue to receive input events as the mouse is dragged across its
   --  shapes.
   function Get_Capture_Input_On_Drag (Self : Godot.CollisionObject3D.CollisionObject3D) return Boolean;

   --  Returns the object's RID.
   function Get_Rid (Self : Godot.CollisionObject3D.CollisionObject3D) return Godot.RID;

   --  Creates a new shape owner for the given object. Returns owner_id of the new owner for future reference.
   function Create_Shape_Owner
     (Self  : Godot.CollisionObject3D.CollisionObject3D;
      Owner : Godot.Object.Object'Class) return Interfaces.Unsigned_32;

   --  Removes the given shape owner.
   procedure Remove_Shape_Owner (Self : Godot.CollisionObject3D.CollisionObject3D; Owner_Id : Interfaces.Unsigned_32);

   --  Returns an Array of owner_id identifiers. You can use these ids in other methods that take owner_id as an
   --  argument.
   function Get_Shape_Owners (Self : Godot.CollisionObject3D.CollisionObject3D) return Godot.PackedInt32Array;

   --  Sets the Transform3D of the given shape owner.
   procedure Shape_Owner_Set_Transform
     (Self      : Godot.CollisionObject3D.CollisionObject3D;
      Owner_Id  : Interfaces.Unsigned_32;
      Transform : Godot.Transform3D);

   --  Returns the shape owner's Transform3D.
   function Shape_Owner_Get_Transform
     (Self     : Godot.CollisionObject3D.CollisionObject3D;
      Owner_Id : Interfaces.Unsigned_32) return Godot.Transform3D;

   --  Returns the parent object of the given shape owner.
   function Shape_Owner_Get_Owner
     (Self     : Godot.CollisionObject3D.CollisionObject3D;
      Owner_Id : Interfaces.Unsigned_32) return Godot.Object.Object'Class;

   --  If true, disables the given shape owner.
   procedure Shape_Owner_Set_Disabled
     (Self     : Godot.CollisionObject3D.CollisionObject3D;
      Owner_Id : Interfaces.Unsigned_32;
      Disabled : Boolean);

   --  If true, the shape owner and its shapes are disabled.
   function Is_Shape_Owner_Disabled
     (Self     : Godot.CollisionObject3D.CollisionObject3D;
      Owner_Id : Interfaces.Unsigned_32) return Boolean;

   --  Adds a Shape3D to the shape owner.
   procedure Shape_Owner_Add_Shape
     (Self     : Godot.CollisionObject3D.CollisionObject3D;
      Owner_Id : Interfaces.Unsigned_32;
      Shape    : Godot.Shape3D.Shape3D'Class);

   --  Returns the number of shapes the given shape owner contains.
   function Shape_Owner_Get_Shape_Count
     (Self     : Godot.CollisionObject3D.CollisionObject3D;
      Owner_Id : Interfaces.Unsigned_32) return Integer;

   --  Returns the Shape3D with the given ID from the given shape owner.
   function Shape_Owner_Get_Shape
     (Self     : Godot.CollisionObject3D.CollisionObject3D;
      Owner_Id : Interfaces.Unsigned_32;
      Shape_Id : Integer) return Godot.Shape3D.Shape3D'Class;

   --  Returns the child index of the Shape3D with the given ID from the given shape owner.
   function Shape_Owner_Get_Shape_Index
     (Self     : Godot.CollisionObject3D.CollisionObject3D;
      Owner_Id : Interfaces.Unsigned_32;
      Shape_Id : Integer) return Integer;

   --  Removes a shape from the given shape owner.
   procedure Shape_Owner_Remove_Shape
     (Self     : Godot.CollisionObject3D.CollisionObject3D;
      Owner_Id : Interfaces.Unsigned_32;
      Shape_Id : Integer);

   --  Removes all shapes from the shape owner.
   procedure Shape_Owner_Clear_Shapes
     (Self     : Godot.CollisionObject3D.CollisionObject3D;
      Owner_Id : Interfaces.Unsigned_32);

   --  Returns the owner_id of the given shape.
   function Shape_Find_Owner
     (Self        : Godot.CollisionObject3D.CollisionObject3D;
      Shape_Index : Integer) return Interfaces.Unsigned_32;

   --  Make Extended, an Ada type derived from CollisionObject3D, a new Godot class named Name. Give the
   --  procedures that override Godot's virtual methods (Ready => My_Ready'Access...); leave out the others.
   --  Instantiate at library level, and call Register when your library initializes at the Scene level (on the
   --  main thread).
   --  Runs_In_Editor: run the class's code in the editor too, as GDScript's @tool does.
   generic
      type Extended is new Godot.CollisionObject3D.CollisionObject3D with private;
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
      --  Detects unhandled mouse and touch InputEvents through Event when they happen while hovering over the
      --  object. Gesture events are not detected. Camera is the Camera3D that the event originated in (for
      --  cameras inside viewports other than the main one to be detected, the parent
      --  Viewport.physics_object_picking needs to be set to true). Event_Position is the position hit by a
      --  raycast from the camera to the mouse, in global space. Normal is the normal vector of the surface at
      --  that point in world space. Shape_Idx is the index of the detected shape from PhysicsServer3D.
      --  See also Node.Unhandled_Input, Shape_Find_Owner, and Shape_Owner_Get_Owner.
      --  Note: InputEventScreenDrag events are triggered if the drag events started while hovering the
      --  object, or when the object is in the path of the drag event.
      --  Note: Input_Event requires input_ray_pickable to be true and at least one collision_layer bit to be
      --  set.
      Input_Event :
        access procedure
          (Self           : in out Extended;
           Camera         : Godot.Camera3D.Camera3D'Class;
           Event          : Godot.InputEvent.InputEvent'Class;
           Event_Position : Godot.Vector3;
           Normal         : Godot.Vector3;
           Shape_Idx      : Integer) := null;
      --  Called when the mouse pointer enters any of this object's shapes. Requires input_ray_pickable to be
      --  true and at least one collision_layer bit to be set. Note that moving between different shapes
      --  within a single CollisionObject3D won't cause this function to be called.
      Mouse_Enter :
        access procedure
          (Self : in out Extended) := null;
      --  Called when the mouse pointer exits all this object's shapes. Requires input_ray_pickable to be true
      --  and at least one collision_layer bit to be set. Note that moving between different shapes within a
      --  single CollisionObject3D won't cause this function to be called.
      Mouse_Exit :
        access procedure
          (Self : in out Extended) := null;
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
        (Extended, Name, "CollisionObject3D", Runs_In_Editor, Notification, Is_Abstract, Is_Virtual, Icon, Image,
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

end Godot.CollisionObject3D;
