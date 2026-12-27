--  GENERATED from extension_api.json by tools/generate.py. DO NOT EDIT.
--  Regenerate with: make generate

with Godot.Callables;
with Godot.Classes;
with Godot.Global_Scope;
with Godot.Object;
with Godot.Properties;
with Godot.Signals;
with Interfaces;
limited with Godot.PhysicsDirectSpaceState3D;

package Godot.PhysicsDirectBodyState3D is

   --  Provides direct access to a physics body in the PhysicsServer3D.
   --
   --  Provides direct access to a physics body in the PhysicsServer3D, allowing safe changes to physics
   --  properties. This object is passed via the direct state callback of RigidBody3D, and is intended for
   --  changing the direct state of that body. See RigidBody3D.Integrate_Forces.
   type PhysicsDirectBodyState3D is new Godot.Object.Object with null record;

   --  The total gravity vector being currently applied to this body.
   function Get_Total_Gravity (Self : Godot.PhysicsDirectBodyState3D.PhysicsDirectBodyState3D) return Godot.Vector3;

   --  The rate at which the body stops moving, if there are not any other forces moving it.
   function Get_Total_Linear_Damp (Self : Godot.PhysicsDirectBodyState3D.PhysicsDirectBodyState3D) return Float;

   --  The rate at which the body stops rotating, if there are not any other forces moving it.
   function Get_Total_Angular_Damp (Self : Godot.PhysicsDirectBodyState3D.PhysicsDirectBodyState3D) return Float;

   --  The body's center of mass position relative to the body's center in the global coordinate system.
   function Get_Center_Of_Mass (Self : Godot.PhysicsDirectBodyState3D.PhysicsDirectBodyState3D) return Godot.Vector3;

   --  The body's center of mass position in the body's local coordinate system.
   function Get_Center_Of_Mass_Local
     (Self : Godot.PhysicsDirectBodyState3D.PhysicsDirectBodyState3D) return Godot.Vector3;

   function Get_Principal_Inertia_Axes
     (Self : Godot.PhysicsDirectBodyState3D.PhysicsDirectBodyState3D) return Godot.Basis;

   --  The inverse of the mass of the body.
   function Get_Inverse_Mass (Self : Godot.PhysicsDirectBodyState3D.PhysicsDirectBodyState3D) return Float;

   --  The inverse of the inertia of the body.
   function Get_Inverse_Inertia (Self : Godot.PhysicsDirectBodyState3D.PhysicsDirectBodyState3D) return Godot.Vector3;

   --  The inverse of the inertia tensor of the body.
   function Get_Inverse_Inertia_Tensor
     (Self : Godot.PhysicsDirectBodyState3D.PhysicsDirectBodyState3D) return Godot.Basis;

   --  The body's linear velocity in units per second.
   procedure Set_Linear_Velocity
     (Self     : Godot.PhysicsDirectBodyState3D.PhysicsDirectBodyState3D;
      Velocity : Godot.Vector3);

   --  The body's linear velocity in units per second.
   function Get_Linear_Velocity (Self : Godot.PhysicsDirectBodyState3D.PhysicsDirectBodyState3D) return Godot.Vector3;

   --  The body's rotational velocity in radians per second.
   procedure Set_Angular_Velocity
     (Self     : Godot.PhysicsDirectBodyState3D.PhysicsDirectBodyState3D;
      Velocity : Godot.Vector3);

   --  The body's rotational velocity in radians per second.
   function Get_Angular_Velocity
     (Self : Godot.PhysicsDirectBodyState3D.PhysicsDirectBodyState3D) return Godot.Vector3;

   --  The body's transformation matrix.
   procedure Set_Transform
     (Self      : Godot.PhysicsDirectBodyState3D.PhysicsDirectBodyState3D;
      Transform : Godot.Transform3D);

   --  The body's transformation matrix.
   function Get_Transform (Self : Godot.PhysicsDirectBodyState3D.PhysicsDirectBodyState3D) return Godot.Transform3D;

   --  Returns the body's velocity at the given relative position.
   --  Local_Position is the offset from the body origin in global coordinates.
   function Get_Velocity_At_Local_Position
     (Self           : Godot.PhysicsDirectBodyState3D.PhysicsDirectBodyState3D;
      Local_Position : Godot.Vector3) return Godot.Vector3;

   --  Applies a directional impulse without affecting rotation.
   --  An impulse is time-independent! Applying an impulse every frame would result in a framerate-dependent
   --  force. For this reason, it should only be used when simulating one-time impacts (use the "_force"
   --  functions otherwise).
   --  This is equivalent to using Apply_Impulse at the body's center of mass.
   procedure Apply_Central_Impulse
     (Self    : Godot.PhysicsDirectBodyState3D.PhysicsDirectBodyState3D;
      Impulse : Godot.Vector3 := Godot.Vector3'(0.0, 0.0, 0.0));

   --  Applies a positioned impulse to the body.
   --  An impulse is time-independent! Applying an impulse every frame would result in a framerate-dependent
   --  force. For this reason, it should only be used when simulating one-time impacts (use the "_force"
   --  functions otherwise).
   --  Position is the offset from the body origin in global coordinates.
   procedure Apply_Impulse
     (Self     : Godot.PhysicsDirectBodyState3D.PhysicsDirectBodyState3D;
      Impulse  : Godot.Vector3;
      Position : Godot.Vector3 := Godot.Vector3'(0.0, 0.0, 0.0));

   --  Applies a rotational impulse to the body without affecting the position.
   --  An impulse is time-independent! Applying an impulse every frame would result in a framerate-dependent
   --  force. For this reason, it should only be used when simulating one-time impacts (use the "_force"
   --  functions otherwise).
   --  Note: inverse_inertia is required for this to work. To have inverse_inertia, an active CollisionShape3D
   --  must be a child of the node, or you can manually set inverse_inertia.
   procedure Apply_Torque_Impulse
     (Self    : Godot.PhysicsDirectBodyState3D.PhysicsDirectBodyState3D;
      Impulse : Godot.Vector3);

   --  Applies a directional force without affecting rotation. A force is time dependent and meant to be applied
   --  every physics update.
   --  This is equivalent to using Apply_Force at the body's center of mass.
   procedure Apply_Central_Force
     (Self  : Godot.PhysicsDirectBodyState3D.PhysicsDirectBodyState3D;
      Force : Godot.Vector3 := Godot.Vector3'(0.0, 0.0, 0.0));

   --  Applies a positioned force to the body. A force is time dependent and meant to be applied every physics
   --  update.
   --  Position is the offset from the body origin in global coordinates.
   procedure Apply_Force
     (Self     : Godot.PhysicsDirectBodyState3D.PhysicsDirectBodyState3D;
      Force    : Godot.Vector3;
      Position : Godot.Vector3 := Godot.Vector3'(0.0, 0.0, 0.0));

   --  Applies a rotational force without affecting position. A force is time dependent and meant to be applied
   --  every physics update.
   --  Note: inverse_inertia is required for this to work. To have inverse_inertia, an active CollisionShape3D
   --  must be a child of the node, or you can manually set inverse_inertia.
   procedure Apply_Torque (Self : Godot.PhysicsDirectBodyState3D.PhysicsDirectBodyState3D; Torque : Godot.Vector3);

   --  Adds a constant directional force without affecting rotation that keeps being applied over time until
   --  cleared with constant_force = Vector3(0, 0, 0).
   --  This is equivalent to using Add_Constant_Force at the body's center of mass.
   procedure Add_Constant_Central_Force
     (Self  : Godot.PhysicsDirectBodyState3D.PhysicsDirectBodyState3D;
      Force : Godot.Vector3 := Godot.Vector3'(0.0, 0.0, 0.0));

   --  Adds a constant positioned force to the body that keeps being applied over time until cleared with
   --  constant_force = Vector3(0, 0, 0).
   --  Position is the offset from the body origin in global coordinates.
   procedure Add_Constant_Force
     (Self     : Godot.PhysicsDirectBodyState3D.PhysicsDirectBodyState3D;
      Force    : Godot.Vector3;
      Position : Godot.Vector3 := Godot.Vector3'(0.0, 0.0, 0.0));

   --  Adds a constant rotational force without affecting position that keeps being applied over time until
   --  cleared with constant_torque = Vector3(0, 0, 0).
   procedure Add_Constant_Torque
     (Self   : Godot.PhysicsDirectBodyState3D.PhysicsDirectBodyState3D;
      Torque : Godot.Vector3);

   --  Sets the body's total constant positional forces applied during each physics update.
   --  See Add_Constant_Force and Add_Constant_Central_Force.
   procedure Set_Constant_Force
     (Self  : Godot.PhysicsDirectBodyState3D.PhysicsDirectBodyState3D;
      Force : Godot.Vector3);

   --  Returns the body's total constant positional forces applied during each physics update.
   --  See Add_Constant_Force and Add_Constant_Central_Force.
   function Get_Constant_Force (Self : Godot.PhysicsDirectBodyState3D.PhysicsDirectBodyState3D) return Godot.Vector3;

   --  Sets the body's total constant rotational forces applied during each physics update.
   --  See Add_Constant_Torque.
   procedure Set_Constant_Torque
     (Self   : Godot.PhysicsDirectBodyState3D.PhysicsDirectBodyState3D;
      Torque : Godot.Vector3);

   --  Returns the body's total constant rotational forces applied during each physics update.
   --  See Add_Constant_Torque.
   function Get_Constant_Torque (Self : Godot.PhysicsDirectBodyState3D.PhysicsDirectBodyState3D) return Godot.Vector3;

   --  If true, this body is currently sleeping (not active).
   procedure Set_Sleep_State (Self : Godot.PhysicsDirectBodyState3D.PhysicsDirectBodyState3D; Enabled : Boolean);

   --  If true, this body is currently sleeping (not active).
   function Is_Sleeping (Self : Godot.PhysicsDirectBodyState3D.PhysicsDirectBodyState3D) return Boolean;

   --  The body's collision layer.
   procedure Set_Collision_Layer
     (Self  : Godot.PhysicsDirectBodyState3D.PhysicsDirectBodyState3D;
      Layer : Interfaces.Unsigned_32);

   --  The body's collision layer.
   function Get_Collision_Layer
     (Self : Godot.PhysicsDirectBodyState3D.PhysicsDirectBodyState3D) return Interfaces.Unsigned_32;

   --  The body's collision mask.
   procedure Set_Collision_Mask
     (Self : Godot.PhysicsDirectBodyState3D.PhysicsDirectBodyState3D;
      Mask : Interfaces.Unsigned_32);

   --  The body's collision mask.
   function Get_Collision_Mask
     (Self : Godot.PhysicsDirectBodyState3D.PhysicsDirectBodyState3D) return Interfaces.Unsigned_32;

   --  Returns the number of contacts this body has with other bodies.
   --  Note: By default, this returns 0 unless bodies are configured to monitor contacts. See
   --  RigidBody3D.contact_monitor.
   function Get_Contact_Count (Self : Godot.PhysicsDirectBodyState3D.PhysicsDirectBodyState3D) return Integer;

   --  Returns the position of the contact point on the body in the global coordinate system.
   function Get_Contact_Local_Position
     (Self        : Godot.PhysicsDirectBodyState3D.PhysicsDirectBodyState3D;
      Contact_Idx : Integer) return Godot.Vector3;

   --  Returns the local normal at the contact point.
   function Get_Contact_Local_Normal
     (Self        : Godot.PhysicsDirectBodyState3D.PhysicsDirectBodyState3D;
      Contact_Idx : Integer) return Godot.Vector3;

   --  Impulse created by the contact.
   function Get_Contact_Impulse
     (Self        : Godot.PhysicsDirectBodyState3D.PhysicsDirectBodyState3D;
      Contact_Idx : Integer) return Godot.Vector3;

   --  Returns the local shape index of the collision.
   function Get_Contact_Local_Shape
     (Self        : Godot.PhysicsDirectBodyState3D.PhysicsDirectBodyState3D;
      Contact_Idx : Integer) return Integer;

   --  Returns the linear velocity vector at the body's contact point.
   function Get_Contact_Local_Velocity_At_Position
     (Self        : Godot.PhysicsDirectBodyState3D.PhysicsDirectBodyState3D;
      Contact_Idx : Integer) return Godot.Vector3;

   --  Returns the collider's RID.
   function Get_Contact_Collider
     (Self        : Godot.PhysicsDirectBodyState3D.PhysicsDirectBodyState3D;
      Contact_Idx : Integer) return Godot.RID;

   --  Returns the position of the contact point on the collider in the global coordinate system.
   function Get_Contact_Collider_Position
     (Self        : Godot.PhysicsDirectBodyState3D.PhysicsDirectBodyState3D;
      Contact_Idx : Integer) return Godot.Vector3;

   --  Returns the collider's object id.
   function Get_Contact_Collider_Id
     (Self        : Godot.PhysicsDirectBodyState3D.PhysicsDirectBodyState3D;
      Contact_Idx : Integer) return Interfaces.Unsigned_64;

   --  Returns the collider object.
   function Get_Contact_Collider_Object
     (Self        : Godot.PhysicsDirectBodyState3D.PhysicsDirectBodyState3D;
      Contact_Idx : Integer) return Godot.Object.Object'Class;

   --  Returns the collider's shape index.
   function Get_Contact_Collider_Shape
     (Self        : Godot.PhysicsDirectBodyState3D.PhysicsDirectBodyState3D;
      Contact_Idx : Integer) return Integer;

   --  Returns the linear velocity vector at the collider's contact point.
   function Get_Contact_Collider_Velocity_At_Position
     (Self        : Godot.PhysicsDirectBodyState3D.PhysicsDirectBodyState3D;
      Contact_Idx : Integer) return Godot.Vector3;

   --  The timestep (delta) used for the simulation.
   function Get_Step (Self : Godot.PhysicsDirectBodyState3D.PhysicsDirectBodyState3D) return Float;

   --  Updates the body's linear and angular velocity by applying gravity and damping for the equivalent of one
   --  physics tick.
   procedure Integrate_Forces (Self : Godot.PhysicsDirectBodyState3D.PhysicsDirectBodyState3D);

   --  Returns the current state of the space, useful for queries.
   function Get_Space_State
     (Self : Godot.PhysicsDirectBodyState3D.PhysicsDirectBodyState3D)
     return Godot.PhysicsDirectSpaceState3D.PhysicsDirectSpaceState3D'Class;

   --  Make Extended, an Ada type derived from PhysicsDirectBodyState3D, a new Godot class named Name. Give the
   --  procedures that override Godot's virtual methods (Ready => My_Ready'Access...); leave out the others.
   --  Instantiate at library level, and call Register when your library initializes at the Scene level (on the
   --  main thread).
   --  Runs_In_Editor: run the class's code in the editor too, as GDScript's @tool does.
   generic
      type Extended is new Godot.PhysicsDirectBodyState3D.PhysicsDirectBodyState3D with private;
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
   package Extension is

      package Shared is new Godot.Classes
        (Extended, Name, "PhysicsDirectBodyState3D", Runs_In_Editor, Notification, Is_Abstract, Is_Virtual, Icon, Image,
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

end Godot.PhysicsDirectBodyState3D;
