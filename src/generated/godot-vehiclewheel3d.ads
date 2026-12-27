--  GENERATED from extension_api.json by tools/generate.py. DO NOT EDIT.
--  Regenerate with: make generate

with Godot.Callables;
with Godot.Classes;
with Godot.Global_Scope;
with Godot.Node3D;
with Godot.Properties;
with Godot.Signals;
limited with Godot.InputEvent;

package Godot.VehicleWheel3D is

   --  A 3D physics body for a VehicleBody3D that simulates the behavior of a wheel.
   --
   --  A node used as a child of a VehicleBody3D parent to simulate the behavior of one of its wheels. This node
   --  also acts as a collider to detect if the wheel is touching a surface.
   --  Note: This class has known issues and isn't designed to provide realistic 3D vehicle physics. If you want
   --  advanced vehicle physics, you may need to write your own physics integration using another PhysicsBody3D
   --  class.
   type VehicleWheel3D is new Godot.Node3D.Node3D with null record;

   --  A new VehicleWheel3D, like VehicleWheel3D.new () in GDScript.
   function Create return VehicleWheel3D'Class;

   --  The radius of the wheel in meters.
   procedure Set_Radius (Self : Godot.VehicleWheel3D.VehicleWheel3D; Length : Float);

   --  The radius of the wheel in meters.
   function Get_Radius (Self : Godot.VehicleWheel3D.VehicleWheel3D) return Float;

   --  This is the distance in meters the wheel is lowered from its origin point. Don't set this to 0.0 and move
   --  the wheel into position, instead move the origin point of your wheel (the gizmo in Godot) to the position
   --  the wheel will take when bottoming out, then use the rest length to move the wheel down to the position it
   --  should be in when the car is in rest.
   procedure Set_Suspension_Rest_Length (Self : Godot.VehicleWheel3D.VehicleWheel3D; Length : Float);

   --  This is the distance in meters the wheel is lowered from its origin point. Don't set this to 0.0 and move
   --  the wheel into position, instead move the origin point of your wheel (the gizmo in Godot) to the position
   --  the wheel will take when bottoming out, then use the rest length to move the wheel down to the position it
   --  should be in when the car is in rest.
   function Get_Suspension_Rest_Length (Self : Godot.VehicleWheel3D.VehicleWheel3D) return Float;

   --  This is the distance the suspension can travel. As Godot units are equivalent to meters, keep this setting
   --  relatively low. Try a value between 0.1 and 0.3 depending on the type of car.
   procedure Set_Suspension_Travel (Self : Godot.VehicleWheel3D.VehicleWheel3D; Length : Float);

   --  This is the distance the suspension can travel. As Godot units are equivalent to meters, keep this setting
   --  relatively low. Try a value between 0.1 and 0.3 depending on the type of car.
   function Get_Suspension_Travel (Self : Godot.VehicleWheel3D.VehicleWheel3D) return Float;

   --  The stiffness of the suspension, measured in Newtons per millimeter (N/mm), or megagrams per second
   --  squared (Mg/s2). Use a value lower than 50 for an off-road car, a value between 50 and 100 for a race car
   --  and try something around 200 for something like a Formula 1 car.
   procedure Set_Suspension_Stiffness (Self : Godot.VehicleWheel3D.VehicleWheel3D; Length : Float);

   --  The stiffness of the suspension, measured in Newtons per millimeter (N/mm), or megagrams per second
   --  squared (Mg/s2). Use a value lower than 50 for an off-road car, a value between 50 and 100 for a race car
   --  and try something around 200 for something like a Formula 1 car.
   function Get_Suspension_Stiffness (Self : Godot.VehicleWheel3D.VehicleWheel3D) return Float;

   --  The maximum force the spring can resist. This value should be higher than a quarter of the
   --  RigidBody3D.mass of the VehicleBody3D or the spring will not carry the weight of the vehicle. Good results
   --  are often obtained by a value that is about 3x to 4x this number.
   procedure Set_Suspension_Max_Force (Self : Godot.VehicleWheel3D.VehicleWheel3D; Length : Float);

   --  The maximum force the spring can resist. This value should be higher than a quarter of the
   --  RigidBody3D.mass of the VehicleBody3D or the spring will not carry the weight of the vehicle. Good results
   --  are often obtained by a value that is about 3x to 4x this number.
   function Get_Suspension_Max_Force (Self : Godot.VehicleWheel3D.VehicleWheel3D) return Float;

   --  The damping applied to the suspension spring when being compressed, meaning when the wheel is moving up
   --  relative to the vehicle. It is measured in Newton-seconds per millimeter (N*s/mm), or megagrams per second
   --  (Mg/s). This value should be between 0.0 (no damping) and 1.0, but may be more. A value of 0.0 means the
   --  car will keep bouncing as the spring keeps its energy. A good value for this is around 0.3 for a normal
   --  car, 0.5 for a race car.
   procedure Set_Damping_Compression (Self : Godot.VehicleWheel3D.VehicleWheel3D; Length : Float);

   --  The damping applied to the suspension spring when being compressed, meaning when the wheel is moving up
   --  relative to the vehicle. It is measured in Newton-seconds per millimeter (N*s/mm), or megagrams per second
   --  (Mg/s). This value should be between 0.0 (no damping) and 1.0, but may be more. A value of 0.0 means the
   --  car will keep bouncing as the spring keeps its energy. A good value for this is around 0.3 for a normal
   --  car, 0.5 for a race car.
   function Get_Damping_Compression (Self : Godot.VehicleWheel3D.VehicleWheel3D) return Float;

   --  The damping applied to the suspension spring when rebounding or extending, meaning when the wheel is
   --  moving down relative to the vehicle. It is measured in Newton-seconds per millimeter (N*s/mm), or
   --  megagrams per second (Mg/s). This value should be between 0.0 (no damping) and 1.0, but may be more. This
   --  value should always be slightly higher than the damping_compression property. For a damping_compression
   --  value of 0.3, try a relaxation value of 0.5.
   procedure Set_Damping_Relaxation (Self : Godot.VehicleWheel3D.VehicleWheel3D; Length : Float);

   --  The damping applied to the suspension spring when rebounding or extending, meaning when the wheel is
   --  moving down relative to the vehicle. It is measured in Newton-seconds per millimeter (N*s/mm), or
   --  megagrams per second (Mg/s). This value should be between 0.0 (no damping) and 1.0, but may be more. This
   --  value should always be slightly higher than the damping_compression property. For a damping_compression
   --  value of 0.3, try a relaxation value of 0.5.
   function Get_Damping_Relaxation (Self : Godot.VehicleWheel3D.VehicleWheel3D) return Float;

   --  If true, this wheel transfers engine force to the ground to propel the vehicle forward. This value is used
   --  in conjunction with VehicleBody3D.engine_force and ignored if you are using the per-wheel engine_force
   --  value instead.
   procedure Set_Use_As_Traction (Self : Godot.VehicleWheel3D.VehicleWheel3D; Enable : Boolean);

   --  If true, this wheel transfers engine force to the ground to propel the vehicle forward. This value is used
   --  in conjunction with VehicleBody3D.engine_force and ignored if you are using the per-wheel engine_force
   --  value instead.
   function Is_Used_As_Traction (Self : Godot.VehicleWheel3D.VehicleWheel3D) return Boolean;

   --  If true, this wheel will be turned when the car steers. This value is used in conjunction with
   --  VehicleBody3D.steering and ignored if you are using the per-wheel steering value instead.
   procedure Set_Use_As_Steering (Self : Godot.VehicleWheel3D.VehicleWheel3D; Enable : Boolean);

   --  If true, this wheel will be turned when the car steers. This value is used in conjunction with
   --  VehicleBody3D.steering and ignored if you are using the per-wheel steering value instead.
   function Is_Used_As_Steering (Self : Godot.VehicleWheel3D.VehicleWheel3D) return Boolean;

   --  This determines how much grip this wheel has. It is combined with the friction setting of the surface the
   --  wheel is in contact with. 0.0 means no grip, 1.0 is normal grip. For a drift car setup, try setting the
   --  grip of the rear wheels slightly lower than the front wheels, or use a lower value to simulate tire wear.
   --  It's best to set this to 1.0 when starting out.
   procedure Set_Friction_Slip (Self : Godot.VehicleWheel3D.VehicleWheel3D; Length : Float);

   --  This determines how much grip this wheel has. It is combined with the friction setting of the surface the
   --  wheel is in contact with. 0.0 means no grip, 1.0 is normal grip. For a drift car setup, try setting the
   --  grip of the rear wheels slightly lower than the front wheels, or use a lower value to simulate tire wear.
   --  It's best to set this to 1.0 when starting out.
   function Get_Friction_Slip (Self : Godot.VehicleWheel3D.VehicleWheel3D) return Float;

   --  Returns true if this wheel is in contact with a surface.
   function Is_In_Contact (Self : Godot.VehicleWheel3D.VehicleWheel3D) return Boolean;

   --  Returns the contacting body node if valid in the tree, as Node3D. At the moment, GridMap is not supported
   --  so the node will be always of type PhysicsBody3D.
   --  Returns null if the wheel is not in contact with a surface, or the contact body is not a PhysicsBody3D.
   function Get_Contact_Body (Self : Godot.VehicleWheel3D.VehicleWheel3D) return Godot.Node3D.Node3D'Class;

   --  Returns the point of the suspension's collision in world space if the wheel is in contact. If the wheel
   --  isn't in contact with anything, returns the maximum point of the wheel's ray cast in world space, which is
   --  defined by wheel_rest_length + wheel_radius.
   function Get_Contact_Point (Self : Godot.VehicleWheel3D.VehicleWheel3D) return Godot.Vector3;

   --  Returns the normal of the suspension's collision in world space if the wheel is in contact. If the wheel
   --  isn't in contact with anything, returns a vector pointing directly along the suspension axis toward the
   --  vehicle in world space.
   function Get_Contact_Normal (Self : Godot.VehicleWheel3D.VehicleWheel3D) return Godot.Vector3;

   --  This value affects the roll of your vehicle. If set to 1.0 for all wheels, your vehicle will resist body
   --  roll, while a value of 0.0 will be prone to rolling over.
   procedure Set_Roll_Influence (Self : Godot.VehicleWheel3D.VehicleWheel3D; Roll_Influence : Float);

   --  This value affects the roll of your vehicle. If set to 1.0 for all wheels, your vehicle will resist body
   --  roll, while a value of 0.0 will be prone to rolling over.
   function Get_Roll_Influence (Self : Godot.VehicleWheel3D.VehicleWheel3D) return Float;

   --  Returns a value between 0.0 and 1.0 that indicates whether this wheel is skidding. 0.0 is skidding (the
   --  wheel has lost grip, e.g. icy terrain), 1.0 means not skidding (the wheel has full grip, e.g. dry asphalt
   --  road).
   function Get_Skidinfo (Self : Godot.VehicleWheel3D.VehicleWheel3D) return Float;

   --  Returns the rotational speed of the wheel in revolutions per minute.
   function Get_Rpm (Self : Godot.VehicleWheel3D.VehicleWheel3D) return Float;

   --  Accelerates the wheel by applying an engine force. The wheel is only sped up if it is in contact with a
   --  surface. The RigidBody3D.mass of the vehicle has an effect on the acceleration of the vehicle. For a
   --  vehicle with a mass set to 1000, try a value in the 25 - 50 range for acceleration.
   --  Note: The simulation does not take the effect of gears into account, you will need to add logic for this
   --  if you wish to simulate gears.
   --  A negative value will result in the wheel reversing.
   procedure Set_Engine_Force (Self : Godot.VehicleWheel3D.VehicleWheel3D; Engine_Force : Float);

   --  Accelerates the wheel by applying an engine force. The wheel is only sped up if it is in contact with a
   --  surface. The RigidBody3D.mass of the vehicle has an effect on the acceleration of the vehicle. For a
   --  vehicle with a mass set to 1000, try a value in the 25 - 50 range for acceleration.
   --  Note: The simulation does not take the effect of gears into account, you will need to add logic for this
   --  if you wish to simulate gears.
   --  A negative value will result in the wheel reversing.
   function Get_Engine_Force (Self : Godot.VehicleWheel3D.VehicleWheel3D) return Float;

   --  Slows down the wheel by applying a braking force. The wheel is only slowed down if it is in contact with a
   --  surface. The force you need to apply to adequately slow down your vehicle depends on the RigidBody3D.mass
   --  of the vehicle. For a vehicle with a mass set to 1000, try a value in the 25 - 30 range for hard braking.
   procedure Set_Brake (Self : Godot.VehicleWheel3D.VehicleWheel3D; Brake : Float);

   --  Slows down the wheel by applying a braking force. The wheel is only slowed down if it is in contact with a
   --  surface. The force you need to apply to adequately slow down your vehicle depends on the RigidBody3D.mass
   --  of the vehicle. For a vehicle with a mass set to 1000, try a value in the 25 - 30 range for hard braking.
   function Get_Brake (Self : Godot.VehicleWheel3D.VehicleWheel3D) return Float;

   --  The steering angle for the wheel, in radians. Setting this to a non-zero value will result in the vehicle
   --  turning when it's moving.
   procedure Set_Steering (Self : Godot.VehicleWheel3D.VehicleWheel3D; Steering : Float);

   --  The steering angle for the wheel, in radians. Setting this to a non-zero value will result in the vehicle
   --  turning when it's moving.
   function Get_Steering (Self : Godot.VehicleWheel3D.VehicleWheel3D) return Float;

   --  Make Extended, an Ada type derived from VehicleWheel3D, a new Godot class named Name. Give the procedures
   --  that override Godot's virtual methods (Ready => My_Ready'Access...); leave out the others. Instantiate at
   --  library level, and call Register when your library initializes at the Scene level (on the main thread).
   --  Runs_In_Editor: run the class's code in the editor too, as GDScript's @tool does.
   generic
      type Extended is new Godot.VehicleWheel3D.VehicleWheel3D with private;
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
        (Extended, Name, "VehicleWheel3D", Runs_In_Editor, Notification, Is_Abstract, Is_Virtual, Icon, Image,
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

end Godot.VehicleWheel3D;
