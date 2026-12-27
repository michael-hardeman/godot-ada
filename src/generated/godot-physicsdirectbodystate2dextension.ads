--  GENERATED from extension_api.json by tools/generate.py. DO NOT EDIT.
--  Regenerate with: make generate

with Godot.Callables;
with Godot.Classes;
with Godot.Global_Scope;
with Godot.Object;
with Godot.PhysicsDirectBodyState2D;
with Godot.Properties;
with Godot.Signals;
with Interfaces;
limited with Godot.PhysicsDirectSpaceState2D;

package Godot.PhysicsDirectBodyState2DExtension is

   --  Provides virtual methods that can be overridden to create custom PhysicsDirectBodyState2D implementations.
   --
   --  This class extends PhysicsDirectBodyState2D by providing additional virtual methods that can be
   --  overridden. When these methods are overridden, they will be called instead of the internal methods of the
   --  physics server.
   --  Intended for use with GDExtension to create custom implementations of PhysicsDirectBodyState2D.
   type PhysicsDirectBodyState2DExtension is new Godot.PhysicsDirectBodyState2D.PhysicsDirectBodyState2D
     with null record;

   --  A new PhysicsDirectBodyState2DExtension, like PhysicsDirectBodyState2DExtension.new () in GDScript.
   function Create return PhysicsDirectBodyState2DExtension'Class;

   --  Make Extended, an Ada type derived from PhysicsDirectBodyState2DExtension, a new Godot class named Name.
   --  Give the procedures that override Godot's virtual methods (Ready => My_Ready'Access...); leave out the
   --  others. Instantiate at library level, and call Register when your library initializes at the Scene level
   --  (on the main thread).
   --  Runs_In_Editor: run the class's code in the editor too, as GDScript's @tool does.
   generic
      type Extended is new Godot.PhysicsDirectBodyState2DExtension.PhysicsDirectBodyState2DExtension with private;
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
      --  Implement to override the behavior of PhysicsDirectBodyState2D.total_gravity and its respective
      --  getter.
      Get_Total_Gravity :
        access function
          (Self : in out Extended)
          return Godot.Vector2 := null;
      --  Implement to override the behavior of PhysicsDirectBodyState2D.total_linear_damp and its respective
      --  getter.
      Get_Total_Linear_Damp :
        access function
          (Self : in out Extended)
          return Float := null;
      --  Implement to override the behavior of PhysicsDirectBodyState2D.total_angular_damp and its respective
      --  getter.
      Get_Total_Angular_Damp :
        access function
          (Self : in out Extended)
          return Float := null;
      --  Implement to override the behavior of PhysicsDirectBodyState2D.center_of_mass and its respective
      --  getter.
      Get_Center_Of_Mass :
        access function
          (Self : in out Extended)
          return Godot.Vector2 := null;
      --  Implement to override the behavior of PhysicsDirectBodyState2D.center_of_mass_local and its
      --  respective getter.
      Get_Center_Of_Mass_Local :
        access function
          (Self : in out Extended)
          return Godot.Vector2 := null;
      --  Implement to override the behavior of PhysicsDirectBodyState2D.inverse_mass and its respective
      --  getter.
      Get_Inverse_Mass :
        access function
          (Self : in out Extended)
          return Float := null;
      --  Implement to override the behavior of PhysicsDirectBodyState2D.inverse_inertia and its respective
      --  getter.
      Get_Inverse_Inertia :
        access function
          (Self : in out Extended)
          return Float := null;
      --  Implement to override the behavior of PhysicsDirectBodyState2D.linear_velocity and its respective
      --  setter.
      Set_Linear_Velocity :
        access procedure
          (Self     : in out Extended;
           Velocity : Godot.Vector2) := null;
      --  Implement to override the behavior of PhysicsDirectBodyState2D.linear_velocity and its respective
      --  getter.
      Get_Linear_Velocity :
        access function
          (Self : in out Extended)
          return Godot.Vector2 := null;
      --  Implement to override the behavior of PhysicsDirectBodyState2D.angular_velocity and its respective
      --  setter.
      Set_Angular_Velocity :
        access procedure
          (Self     : in out Extended;
           Velocity : Float) := null;
      --  Implement to override the behavior of PhysicsDirectBodyState2D.angular_velocity and its respective
      --  getter.
      Get_Angular_Velocity :
        access function
          (Self : in out Extended)
          return Float := null;
      --  Implement to override the behavior of PhysicsDirectBodyState2D.transform and its respective setter.
      Set_Transform :
        access procedure
          (Self      : in out Extended;
           Transform : Godot.Transform2D) := null;
      --  Implement to override the behavior of PhysicsDirectBodyState2D.transform and its respective getter.
      Get_Transform :
        access function
          (Self : in out Extended)
          return Godot.Transform2D := null;
      --  Overridable version of PhysicsDirectBodyState2D.Get_Velocity_At_Local_Position.
      Get_Velocity_At_Local_Position :
        access function
          (Self           : in out Extended;
           Local_Position : Godot.Vector2)
          return Godot.Vector2 := null;
      --  Overridable version of PhysicsDirectBodyState2D.Apply_Central_Impulse.
      Apply_Central_Impulse :
        access procedure
          (Self    : in out Extended;
           Impulse : Godot.Vector2) := null;
      --  Overridable version of PhysicsDirectBodyState2D.Apply_Impulse.
      Apply_Impulse :
        access procedure
          (Self     : in out Extended;
           Impulse  : Godot.Vector2;
           Position : Godot.Vector2) := null;
      --  Overridable version of PhysicsDirectBodyState2D.Apply_Torque_Impulse.
      Apply_Torque_Impulse :
        access procedure
          (Self    : in out Extended;
           Impulse : Float) := null;
      --  Overridable version of PhysicsDirectBodyState2D.Apply_Central_Force.
      Apply_Central_Force :
        access procedure
          (Self  : in out Extended;
           Force : Godot.Vector2) := null;
      --  Overridable version of PhysicsDirectBodyState2D.Apply_Force.
      Apply_Force :
        access procedure
          (Self     : in out Extended;
           Force    : Godot.Vector2;
           Position : Godot.Vector2) := null;
      --  Overridable version of PhysicsDirectBodyState2D.Apply_Torque.
      Apply_Torque :
        access procedure
          (Self   : in out Extended;
           Torque : Float) := null;
      --  Overridable version of PhysicsDirectBodyState2D.Add_Constant_Central_Force.
      Add_Constant_Central_Force :
        access procedure
          (Self  : in out Extended;
           Force : Godot.Vector2) := null;
      --  Overridable version of PhysicsDirectBodyState2D.Add_Constant_Force.
      Add_Constant_Force :
        access procedure
          (Self     : in out Extended;
           Force    : Godot.Vector2;
           Position : Godot.Vector2) := null;
      --  Overridable version of PhysicsDirectBodyState2D.Add_Constant_Torque.
      Add_Constant_Torque :
        access procedure
          (Self   : in out Extended;
           Torque : Float) := null;
      --  Overridable version of PhysicsDirectBodyState2D.Set_Constant_Force.
      Set_Constant_Force :
        access procedure
          (Self  : in out Extended;
           Force : Godot.Vector2) := null;
      --  Overridable version of PhysicsDirectBodyState2D.Get_Constant_Force.
      Get_Constant_Force :
        access function
          (Self : in out Extended)
          return Godot.Vector2 := null;
      --  Overridable version of PhysicsDirectBodyState2D.Set_Constant_Torque.
      Set_Constant_Torque :
        access procedure
          (Self   : in out Extended;
           Torque : Float) := null;
      --  Overridable version of PhysicsDirectBodyState2D.Get_Constant_Torque.
      Get_Constant_Torque :
        access function
          (Self : in out Extended)
          return Float := null;
      --  Implement to override the behavior of PhysicsDirectBodyState2D.sleeping and its respective setter.
      Set_Sleep_State :
        access procedure
          (Self    : in out Extended;
           Enabled : Boolean) := null;
      --  Implement to override the behavior of PhysicsDirectBodyState2D.sleeping and its respective getter.
      Is_Sleeping :
        access function
          (Self : in out Extended)
          return Boolean := null;
      Set_Collision_Layer :
        access procedure
          (Self  : in out Extended;
           Layer : Interfaces.Unsigned_32) := null;
      Get_Collision_Layer :
        access function
          (Self : in out Extended)
          return Interfaces.Unsigned_32 := null;
      Set_Collision_Mask :
        access procedure
          (Self : in out Extended;
           Mask : Interfaces.Unsigned_32) := null;
      Get_Collision_Mask :
        access function
          (Self : in out Extended)
          return Interfaces.Unsigned_32 := null;
      --  Overridable version of PhysicsDirectBodyState2D.Get_Contact_Count.
      Get_Contact_Count :
        access function
          (Self : in out Extended)
          return Integer := null;
      --  Overridable version of PhysicsDirectBodyState2D.Get_Contact_Local_Position.
      Get_Contact_Local_Position :
        access function
          (Self        : in out Extended;
           Contact_Idx : Integer)
          return Godot.Vector2 := null;
      --  Overridable version of PhysicsDirectBodyState2D.Get_Contact_Local_Normal.
      Get_Contact_Local_Normal :
        access function
          (Self        : in out Extended;
           Contact_Idx : Integer)
          return Godot.Vector2 := null;
      --  Overridable version of PhysicsDirectBodyState2D.Get_Contact_Local_Shape.
      Get_Contact_Local_Shape :
        access function
          (Self        : in out Extended;
           Contact_Idx : Integer)
          return Integer := null;
      --  Overridable version of PhysicsDirectBodyState2D.Get_Contact_Local_Velocity_At_Position.
      Get_Contact_Local_Velocity_At_Position :
        access function
          (Self        : in out Extended;
           Contact_Idx : Integer)
          return Godot.Vector2 := null;
      --  Overridable version of PhysicsDirectBodyState2D.Get_Contact_Collider.
      Get_Contact_Collider :
        access function
          (Self        : in out Extended;
           Contact_Idx : Integer)
          return Godot.RID := null;
      --  Overridable version of PhysicsDirectBodyState2D.Get_Contact_Collider_Position.
      Get_Contact_Collider_Position :
        access function
          (Self        : in out Extended;
           Contact_Idx : Integer)
          return Godot.Vector2 := null;
      --  Overridable version of PhysicsDirectBodyState2D.Get_Contact_Collider_Id.
      Get_Contact_Collider_Id :
        access function
          (Self        : in out Extended;
           Contact_Idx : Integer)
          return Interfaces.Unsigned_64 := null;
      --  Overridable version of PhysicsDirectBodyState2D.Get_Contact_Collider_Object.
      Get_Contact_Collider_Object :
        access function
          (Self        : in out Extended;
           Contact_Idx : Integer)
          return Godot.Object.Object'Class := null;
      --  Overridable version of PhysicsDirectBodyState2D.Get_Contact_Collider_Shape.
      Get_Contact_Collider_Shape :
        access function
          (Self        : in out Extended;
           Contact_Idx : Integer)
          return Integer := null;
      --  Overridable version of PhysicsDirectBodyState2D.Get_Contact_Collider_Velocity_At_Position.
      Get_Contact_Collider_Velocity_At_Position :
        access function
          (Self        : in out Extended;
           Contact_Idx : Integer)
          return Godot.Vector2 := null;
      --  Overridable version of PhysicsDirectBodyState2D.Get_Contact_Impulse.
      Get_Contact_Impulse :
        access function
          (Self        : in out Extended;
           Contact_Idx : Integer)
          return Godot.Vector2 := null;
      --  Implement to override the behavior of PhysicsDirectBodyState2D.step and its respective getter.
      Get_Step :
        access function
          (Self : in out Extended)
          return Float := null;
      --  Overridable version of PhysicsDirectBodyState2D.Integrate_Forces.
      Integrate_Forces :
        access procedure
          (Self : in out Extended) := null;
      --  Overridable version of PhysicsDirectBodyState2D.Get_Space_State.
      Get_Space_State :
        access function
          (Self : in out Extended)
          return Godot.PhysicsDirectSpaceState2D.PhysicsDirectSpaceState2D'Class := null;
   package Extension is

      package Shared is new Godot.Classes
        (Extended, Name, "PhysicsDirectBodyState2DExtension", Runs_In_Editor, Notification, Is_Abstract, Is_Virtual,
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

end Godot.PhysicsDirectBodyState2DExtension;
