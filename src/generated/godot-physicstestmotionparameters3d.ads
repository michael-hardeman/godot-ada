--  GENERATED from extension_api.json by tools/generate.py. DO NOT EDIT.
--  Regenerate with: make generate

with Godot.Callables;
with Godot.Classes;
with Godot.Global_Scope;
with Godot.Properties;
with Godot.RefCounted;
with Godot.Signals;

package Godot.PhysicsTestMotionParameters3D is

   --  Provides parameters for PhysicsServer3D.Body_Test_Motion.
   --
   --  By changing various properties of this object, such as the motion, you can configure the parameters for
   --  PhysicsServer3D.Body_Test_Motion.
   --  Note: For optimal performance results, it is recommended to create this object in advance, store it, and
   --  reuse it for every subsequent query.
   type PhysicsTestMotionParameters3D is new Godot.RefCounted.RefCounted with null record;

   --  A new PhysicsTestMotionParameters3D, like PhysicsTestMotionParameters3D.new () in GDScript.
   function Create return PhysicsTestMotionParameters3D'Class;

   --  Transform in global space where the motion should start. Usually set to Node3D.global_transform for the
   --  current body's transform.
   function Get_From
     (Self : Godot.PhysicsTestMotionParameters3D.PhysicsTestMotionParameters3D) return Godot.Transform3D;

   --  Transform in global space where the motion should start. Usually set to Node3D.global_transform for the
   --  current body's transform.
   procedure Set_From
     (Self : Godot.PhysicsTestMotionParameters3D.PhysicsTestMotionParameters3D;
      From : Godot.Transform3D);

   --  Motion vector to define the length and direction of the motion to test.
   function Get_Motion
     (Self : Godot.PhysicsTestMotionParameters3D.PhysicsTestMotionParameters3D) return Godot.Vector3;

   --  Motion vector to define the length and direction of the motion to test.
   procedure Set_Motion
     (Self   : Godot.PhysicsTestMotionParameters3D.PhysicsTestMotionParameters3D;
      Motion : Godot.Vector3);

   --  Increases the size of the shapes involved in the collision detection.
   function Get_Margin (Self : Godot.PhysicsTestMotionParameters3D.PhysicsTestMotionParameters3D) return Float;

   --  Increases the size of the shapes involved in the collision detection.
   procedure Set_Margin (Self : Godot.PhysicsTestMotionParameters3D.PhysicsTestMotionParameters3D; Margin : Float);

   --  Maximum number of returned collisions, between 1 and 32. Always returns the deepest detected collisions.
   function Get_Max_Collisions
     (Self : Godot.PhysicsTestMotionParameters3D.PhysicsTestMotionParameters3D) return Integer;

   --  Maximum number of returned collisions, between 1 and 32. Always returns the deepest detected collisions.
   procedure Set_Max_Collisions
     (Self           : Godot.PhysicsTestMotionParameters3D.PhysicsTestMotionParameters3D;
      Max_Collisions : Integer);

   --  If set to true, shapes of type PhysicsServer3D.SHAPE_SEPARATION_RAY are used to detect collisions and can
   --  stop the motion. Can be useful when snapping to the ground.
   --  If set to false, shapes of type PhysicsServer3D.SHAPE_SEPARATION_RAY are only used for separation when
   --  overlapping with other bodies. That's the main use for separation ray shapes.
   function Is_Collide_Separation_Ray_Enabled
     (Self : Godot.PhysicsTestMotionParameters3D.PhysicsTestMotionParameters3D) return Boolean;

   --  If set to true, shapes of type PhysicsServer3D.SHAPE_SEPARATION_RAY are used to detect collisions and can
   --  stop the motion. Can be useful when snapping to the ground.
   --  If set to false, shapes of type PhysicsServer3D.SHAPE_SEPARATION_RAY are only used for separation when
   --  overlapping with other bodies. That's the main use for separation ray shapes.
   procedure Set_Collide_Separation_Ray_Enabled
     (Self    : Godot.PhysicsTestMotionParameters3D.PhysicsTestMotionParameters3D;
      Enabled : Boolean);

   --  Optional array of body RID to exclude from collision. Use CollisionObject3D.Get_Rid to get the RID
   --  associated with a CollisionObject3D-derived node.
   --  Godot types: the result is Array[RID].
   function Get_Exclude_Bodies
     (Self : Godot.PhysicsTestMotionParameters3D.PhysicsTestMotionParameters3D) return Godot.GArray;

   --  Optional array of body RID to exclude from collision. Use CollisionObject3D.Get_Rid to get the RID
   --  associated with a CollisionObject3D-derived node.
   --  Godot types: Exclude_List is Array[RID].
   procedure Set_Exclude_Bodies
     (Self         : Godot.PhysicsTestMotionParameters3D.PhysicsTestMotionParameters3D;
      Exclude_List : Godot.GArray);

   --  Optional array of object unique instance ID to exclude from collision. See Object.Get_Instance_Id.
   --  Godot types: the result is Array[int].
   function Get_Exclude_Objects
     (Self : Godot.PhysicsTestMotionParameters3D.PhysicsTestMotionParameters3D) return Godot.GArray;

   --  Optional array of object unique instance ID to exclude from collision. See Object.Get_Instance_Id.
   --  Godot types: Exclude_List is Array[int].
   procedure Set_Exclude_Objects
     (Self         : Godot.PhysicsTestMotionParameters3D.PhysicsTestMotionParameters3D;
      Exclude_List : Godot.GArray);

   --  If set to true, any depenetration from the recovery phase is reported as a collision; this is used e.g. by
   --  CharacterBody3D for improving floor detection during floor snapping.
   --  If set to false, only collisions resulting from the motion are reported, which is generally the desired
   --  behavior.
   function Is_Recovery_As_Collision_Enabled
     (Self : Godot.PhysicsTestMotionParameters3D.PhysicsTestMotionParameters3D) return Boolean;

   --  If set to true, any depenetration from the recovery phase is reported as a collision; this is used e.g. by
   --  CharacterBody3D for improving floor detection during floor snapping.
   --  If set to false, only collisions resulting from the motion are reported, which is generally the desired
   --  behavior.
   procedure Set_Recovery_As_Collision_Enabled
     (Self    : Godot.PhysicsTestMotionParameters3D.PhysicsTestMotionParameters3D;
      Enabled : Boolean);

   --  Make Extended, an Ada type derived from PhysicsTestMotionParameters3D, a new Godot class named Name. Give
   --  the procedures that override Godot's virtual methods (Ready => My_Ready'Access...); leave out the others.
   --  Instantiate at library level, and call Register when your library initializes at the Scene level (on the
   --  main thread).
   --  Runs_In_Editor: run the class's code in the editor too, as GDScript's @tool does.
   generic
      type Extended is new Godot.PhysicsTestMotionParameters3D.PhysicsTestMotionParameters3D with private;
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
        (Extended, Name, "PhysicsTestMotionParameters3D", Runs_In_Editor, Notification, Is_Abstract, Is_Virtual, Icon,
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

end Godot.PhysicsTestMotionParameters3D;
