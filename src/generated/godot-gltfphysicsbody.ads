--  GENERATED from extension_api.json by tools/generate.py. DO NOT EDIT.
--  Regenerate with: make generate

with Godot.Callables;
with Godot.Classes;
with Godot.Global_Scope;
with Godot.Properties;
with Godot.Resource;
with Godot.Signals;
limited with Godot.CollisionObject3D;

package Godot.GLTFPhysicsBody is

   --  Represents a glTF physics body.
   --
   --  Represents a physics body as an intermediary between the OMI_physics_body glTF data and Godot's nodes, and
   --  it's abstracted in a way that allows adding support for different glTF physics extensions in the future.
   type GLTFPhysicsBody is new Godot.Resource.Resource with null record;

   --  A new GLTFPhysicsBody, like GLTFPhysicsBody.new () in GDScript.
   function Create return GLTFPhysicsBody'Class;

   --  Creates a new GLTFPhysicsBody instance from the given Godot CollisionObject3D node.
   function From_Node
     (Body_Node : Godot.CollisionObject3D.CollisionObject3D'Class) return Godot.GLTFPhysicsBody.GLTFPhysicsBody'Class;

   --  Converts this GLTFPhysicsBody instance into a Godot CollisionObject3D node.
   function To_Node
     (Self : Godot.GLTFPhysicsBody.GLTFPhysicsBody) return Godot.CollisionObject3D.CollisionObject3D'Class;

   --  Creates a new GLTFPhysicsBody instance by parsing the given Dictionary in the OMI_physics_body glTF
   --  extension format.
   function From_Dictionary (Dictionary_Value : Godot.Dictionary) return Godot.GLTFPhysicsBody.GLTFPhysicsBody'Class;

   --  Serializes this GLTFPhysicsBody instance into a Dictionary. It will be in the format expected by the
   --  OMI_physics_body glTF extension.
   function To_Dictionary (Self : Godot.GLTFPhysicsBody.GLTFPhysicsBody) return Godot.Dictionary;

   --  The type of the body.
   --  When importing, this controls what type of CollisionObject3D node Godot should generate. Valid values are
   --  "static", "animatable", "character", "rigid", "vehicle", and "trigger".
   --  When exporting, this will be squashed down to one of "static", "kinematic", or "dynamic" motion types, or
   --  the "trigger" property.
   function Get_Body_Type (Self : Godot.GLTFPhysicsBody.GLTFPhysicsBody) return Godot.GString;

   --  The type of the body.
   --  When importing, this controls what type of CollisionObject3D node Godot should generate. Valid values are
   --  "static", "animatable", "character", "rigid", "vehicle", and "trigger".
   --  When exporting, this will be squashed down to one of "static", "kinematic", or "dynamic" motion types, or
   --  the "trigger" property.
   procedure Set_Body_Type (Self : Godot.GLTFPhysicsBody.GLTFPhysicsBody; Body_Type : Godot.GString);

   --  The mass of the physics body, in kilograms. This is only used when the body type is "rigid" or "vehicle".
   function Get_Mass (Self : Godot.GLTFPhysicsBody.GLTFPhysicsBody) return Float;

   --  The mass of the physics body, in kilograms. This is only used when the body type is "rigid" or "vehicle".
   procedure Set_Mass (Self : Godot.GLTFPhysicsBody.GLTFPhysicsBody; Mass : Float);

   --  The linear velocity of the physics body, in meters per second. This is only used when the body type is
   --  "rigid" or "vehicle".
   function Get_Linear_Velocity (Self : Godot.GLTFPhysicsBody.GLTFPhysicsBody) return Godot.Vector3;

   --  The linear velocity of the physics body, in meters per second. This is only used when the body type is
   --  "rigid" or "vehicle".
   procedure Set_Linear_Velocity (Self : Godot.GLTFPhysicsBody.GLTFPhysicsBody; Linear_Velocity : Godot.Vector3);

   --  The angular velocity of the physics body, in radians per second. This is only used when the body type is
   --  "rigid" or "vehicle".
   function Get_Angular_Velocity (Self : Godot.GLTFPhysicsBody.GLTFPhysicsBody) return Godot.Vector3;

   --  The angular velocity of the physics body, in radians per second. This is only used when the body type is
   --  "rigid" or "vehicle".
   procedure Set_Angular_Velocity (Self : Godot.GLTFPhysicsBody.GLTFPhysicsBody; Angular_Velocity : Godot.Vector3);

   --  The center of mass of the body, in meters. This is in local space relative to the body. By default, the
   --  center of the mass is the body's origin.
   function Get_Center_Of_Mass (Self : Godot.GLTFPhysicsBody.GLTFPhysicsBody) return Godot.Vector3;

   --  The center of mass of the body, in meters. This is in local space relative to the body. By default, the
   --  center of the mass is the body's origin.
   procedure Set_Center_Of_Mass (Self : Godot.GLTFPhysicsBody.GLTFPhysicsBody; Center_Of_Mass : Godot.Vector3);

   --  The inertia strength of the physics body, in kilogram meter squared (kg*m2). This represents the inertia
   --  around the principle axes, the diagonal of the inertia tensor matrix. This is only used when the body type
   --  is "rigid" or "vehicle".
   --  When converted to a Godot RigidBody3D node, if this value is zero, then the inertia will be calculated
   --  automatically.
   function Get_Inertia_Diagonal (Self : Godot.GLTFPhysicsBody.GLTFPhysicsBody) return Godot.Vector3;

   --  The inertia strength of the physics body, in kilogram meter squared (kg*m2). This represents the inertia
   --  around the principle axes, the diagonal of the inertia tensor matrix. This is only used when the body type
   --  is "rigid" or "vehicle".
   --  When converted to a Godot RigidBody3D node, if this value is zero, then the inertia will be calculated
   --  automatically.
   procedure Set_Inertia_Diagonal (Self : Godot.GLTFPhysicsBody.GLTFPhysicsBody; Inertia_Diagonal : Godot.Vector3);

   --  The inertia orientation of the physics body. This defines the rotation of the inertia's principle axes
   --  relative to the object's local axes. This is only used when the body type is "rigid" or "vehicle" and
   --  inertia_diagonal is set to a non-zero value.
   function Get_Inertia_Orientation (Self : Godot.GLTFPhysicsBody.GLTFPhysicsBody) return Godot.Quaternion;

   --  The inertia orientation of the physics body. This defines the rotation of the inertia's principle axes
   --  relative to the object's local axes. This is only used when the body type is "rigid" or "vehicle" and
   --  inertia_diagonal is set to a non-zero value.
   procedure Set_Inertia_Orientation
     (Self                : Godot.GLTFPhysicsBody.GLTFPhysicsBody;
      Inertia_Orientation : Godot.Quaternion);

   --  The inertia tensor of the physics body, in kilogram meter squared (kg*m2). This is only used when the body
   --  type is "rigid" or "vehicle".
   --  When converted to a Godot RigidBody3D node, if this value is zero, then the inertia will be calculated
   --  automatically.
   function Get_Inertia_Tensor (Self : Godot.GLTFPhysicsBody.GLTFPhysicsBody) return Godot.Basis;

   --  The inertia tensor of the physics body, in kilogram meter squared (kg*m2). This is only used when the body
   --  type is "rigid" or "vehicle".
   --  When converted to a Godot RigidBody3D node, if this value is zero, then the inertia will be calculated
   --  automatically.
   procedure Set_Inertia_Tensor (Self : Godot.GLTFPhysicsBody.GLTFPhysicsBody; Inertia_Tensor : Godot.Basis);

   --  Make Extended, an Ada type derived from GLTFPhysicsBody, a new Godot class named Name. Give the procedures
   --  that override Godot's virtual methods (Ready => My_Ready'Access...); leave out the others. Instantiate at
   --  library level, and call Register when your library initializes at the Scene level (on the main thread).
   --  Runs_In_Editor: run the class's code in the editor too, as GDScript's @tool does.
   generic
      type Extended is new Godot.GLTFPhysicsBody.GLTFPhysicsBody with private;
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
      --  Override this method to customize the newly duplicated resource created from
      --  PackedScene.Instantiate, if the original's resource_local_to_scene is set to true. (Godot's
      --  _setup_local_to_scene; in full: Godot.Resource.Extension)
      Setup_Local_To_Scene :
        access procedure
          (Self : in out Extended) := null;
      --  Override this method to return a custom RID when Get_Rid is called. (Godot's _get_rid; in full:
      --  Godot.Resource.Extension)
      Get_Rid :
        access function
          (Self : in out Extended)
          return Godot.RID := null;
      --  For resources that store state in non-exported properties, such as via Object.Validate_Property or
      --  Object.Get_Property_List, this method must be implemented to clear them. (Godot's _reset_state; in
      --  full: Godot.Resource.Extension)
      Reset_State :
        access procedure
          (Self : in out Extended) := null;
      --  Override this method to execute additional logic after Set_Path_Cache is called on this object.
      --  (Godot's _set_path_cache; in full: Godot.Resource.Extension)
      Set_Path_Cache :
        access procedure
          (Self : in out Extended;
           Path : Godot.GString) := null;
   package Extension is

      package Shared is new Godot.Classes
        (Extended, Name, "GLTFPhysicsBody", Runs_In_Editor, Notification, Is_Abstract, Is_Virtual, Icon, Image,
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

end Godot.GLTFPhysicsBody;
