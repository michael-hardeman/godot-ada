--  GENERATED from extension_api.json by tools/generate.py. DO NOT EDIT.
--  Regenerate with: make generate

with Godot.Callables;
with Godot.Classes;
with Godot.Global_Scope;
with Godot.Object;
with Godot.Properties;
with Godot.RefCounted;
with Godot.Signals;
with Interfaces;

package Godot.PhysicsTestMotionResult3D is

   --  Describes the motion and collision result from PhysicsServer3D.Body_Test_Motion.
   --
   --  Describes the motion and collision result from PhysicsServer3D.Body_Test_Motion.
   --  Note: For optimal performance results, it is recommended to create this object in advance, store it, and
   --  reuse it for every subsequent query.
   type PhysicsTestMotionResult3D is new Godot.RefCounted.RefCounted with null record;

   --  A new PhysicsTestMotionResult3D, like PhysicsTestMotionResult3D.new () in GDScript.
   function Create return PhysicsTestMotionResult3D'Class;

   --  Returns the moving object's travel before collision.
   function Get_Travel (Self : Godot.PhysicsTestMotionResult3D.PhysicsTestMotionResult3D) return Godot.Vector3;

   --  Returns the moving object's remaining movement vector.
   function Get_Remainder (Self : Godot.PhysicsTestMotionResult3D.PhysicsTestMotionResult3D) return Godot.Vector3;

   --  Returns the maximum fraction of the motion that can occur without a collision, between 0 and 1.
   function Get_Collision_Safe_Fraction
     (Self : Godot.PhysicsTestMotionResult3D.PhysicsTestMotionResult3D) return Float;

   --  Returns the minimum fraction of the motion needed to collide, if a collision occurred, between 0 and 1.
   function Get_Collision_Unsafe_Fraction
     (Self : Godot.PhysicsTestMotionResult3D.PhysicsTestMotionResult3D) return Float;

   --  Returns the number of detected collisions.
   function Get_Collision_Count (Self : Godot.PhysicsTestMotionResult3D.PhysicsTestMotionResult3D) return Integer;

   --  Returns the point of collision in global coordinates given a collision index (the deepest collision by
   --  default), if a collision occurred.
   function Get_Collision_Point
     (Self            : Godot.PhysicsTestMotionResult3D.PhysicsTestMotionResult3D;
      Collision_Index : Integer := 0) return Godot.Vector3;

   --  Returns the colliding body's shape's normal at the point of collision given a collision index (the deepest
   --  collision by default), if a collision occurred.
   function Get_Collision_Normal
     (Self            : Godot.PhysicsTestMotionResult3D.PhysicsTestMotionResult3D;
      Collision_Index : Integer := 0) return Godot.Vector3;

   --  Returns the colliding body's velocity given a collision index (the deepest collision by default), if a
   --  collision occurred.
   function Get_Collider_Velocity
     (Self            : Godot.PhysicsTestMotionResult3D.PhysicsTestMotionResult3D;
      Collision_Index : Integer := 0) return Godot.Vector3;

   --  Returns the unique instance ID of the colliding body's attached Object given a collision index (the
   --  deepest collision by default), if a collision occurred. See Object.Get_Instance_Id.
   function Get_Collider_Id
     (Self            : Godot.PhysicsTestMotionResult3D.PhysicsTestMotionResult3D;
      Collision_Index : Integer := 0) return Interfaces.Unsigned_64;

   --  Returns the colliding body's RID used by the PhysicsServer3D given a collision index (the deepest
   --  collision by default), if a collision occurred.
   function Get_Collider_Rid
     (Self            : Godot.PhysicsTestMotionResult3D.PhysicsTestMotionResult3D;
      Collision_Index : Integer := 0) return Godot.RID;

   --  Returns the colliding body's attached Object given a collision index (the deepest collision by default),
   --  if a collision occurred.
   function Get_Collider
     (Self            : Godot.PhysicsTestMotionResult3D.PhysicsTestMotionResult3D;
      Collision_Index : Integer := 0) return Godot.Object.Object'Class;

   --  Returns the colliding body's shape index given a collision index (the deepest collision by default), if a
   --  collision occurred. See CollisionObject3D.
   function Get_Collider_Shape
     (Self            : Godot.PhysicsTestMotionResult3D.PhysicsTestMotionResult3D;
      Collision_Index : Integer := 0) return Integer;

   --  Returns the moving object's colliding shape given a collision index (the deepest collision by default), if
   --  a collision occurred.
   function Get_Collision_Local_Shape
     (Self            : Godot.PhysicsTestMotionResult3D.PhysicsTestMotionResult3D;
      Collision_Index : Integer := 0) return Integer;

   --  Returns the length of overlap along the collision normal given a collision index (the deepest collision by
   --  default), if a collision occurred.
   function Get_Collision_Depth
     (Self            : Godot.PhysicsTestMotionResult3D.PhysicsTestMotionResult3D;
      Collision_Index : Integer := 0) return Float;

   --  Make Extended, an Ada type derived from PhysicsTestMotionResult3D, a new Godot class named Name. Give the
   --  procedures that override Godot's virtual methods (Ready => My_Ready'Access...); leave out the others.
   --  Instantiate at library level, and call Register when your library initializes at the Scene level (on the
   --  main thread).
   --  Runs_In_Editor: run the class's code in the editor too, as GDScript's @tool does.
   generic
      type Extended is new Godot.PhysicsTestMotionResult3D.PhysicsTestMotionResult3D with private;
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
        (Extended, Name, "PhysicsTestMotionResult3D", Runs_In_Editor, Notification, Is_Abstract, Is_Virtual, Icon,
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

end Godot.PhysicsTestMotionResult3D;
