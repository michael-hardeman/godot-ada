--  GENERATED from extension_api.json by tools/generate.py. DO NOT EDIT.
--  Regenerate with: make generate

with Godot.Callables;
with Godot.Classes;
with Godot.Global_Scope;
with Godot.Object;
with Godot.Properties;
with Godot.Signals;
limited with Godot.PhysicsCastMotionResult3D;
limited with Godot.PhysicsCollideShapeResult3D;
limited with Godot.PhysicsGetRestInfoResult3D;
limited with Godot.PhysicsIntersectPointResult3D;
limited with Godot.PhysicsIntersectRayResult3D;
limited with Godot.PhysicsIntersectShapeResult3D;
limited with Godot.PhysicsPointQueryParameters3D;
limited with Godot.PhysicsRayQueryParameters3D;
limited with Godot.PhysicsShapeQueryParameters3D;

package Godot.PhysicsDirectSpaceState3D is

   --  Provides direct access to a physics space in the PhysicsServer3D.
   --
   --  Provides direct access to a physics space in the PhysicsServer3D. It's used mainly to do queries against
   --  objects and areas residing in a given space.
   --  Note: This class is not meant to be instantiated directly. Use World3D.direct_space_state to get the
   --  world's physics 3D space state.
   type PhysicsDirectSpaceState3D is new Godot.Object.Object with null record;

   --  Intersects a ray in a given space. Ray position and other parameters are defined through
   --  PhysicsRayQueryParameters3D. The returned object is a dictionary with the following fields:
   --  collider: The colliding object.
   --  collider_id: The colliding object's ID.
   --  normal: The object's surface normal at the intersection point, or Vector3(0, 0, 0) if the ray starts
   --  inside the shape and PhysicsRayQueryParameters3D.hit_from_inside is true.
   --  position: The intersection point.
   --  face_index: The face index at the intersection point.
   --  Note: Returns a valid number only if the intersected shape is a ConcavePolygonShape3D. Otherwise, -1 is
   --  returned.
   --  rid: The intersecting object's RID.
   --  shape: The shape index of the colliding shape.
   --  If the ray did not intersect anything, then an empty dictionary is returned instead.
   function Intersect_Ray
     (Self       : Godot.PhysicsDirectSpaceState3D.PhysicsDirectSpaceState3D;
      Parameters : Godot.PhysicsRayQueryParameters3D.PhysicsRayQueryParameters3D'Class) return Godot.Dictionary;

   --  Checks whether a point is inside any solid shape. Position and other parameters are defined through
   --  PhysicsPointQueryParameters3D. The shapes the point is inside of are returned in an array containing
   --  dictionaries with the following fields:
   --  collider: The colliding object.
   --  collider_id: The colliding object's ID.
   --  rid: The intersecting object's RID.
   --  shape: The shape index of the colliding shape.
   --  The number of intersections can be limited with the Max_Results parameter, to reduce the processing time.
   --  Godot types: the result is Array[Dictionary].
   function Intersect_Point
     (Self        : Godot.PhysicsDirectSpaceState3D.PhysicsDirectSpaceState3D;
      Parameters  : Godot.PhysicsPointQueryParameters3D.PhysicsPointQueryParameters3D'Class;
      Max_Results : Integer := 32) return Godot.GArray;

   --  Checks the intersections of a shape, given through a PhysicsShapeQueryParameters3D object, against the
   --  space. The intersected shapes are returned in an array containing dictionaries with the following fields:
   --  collider: The colliding object.
   --  collider_id: The colliding object's ID.
   --  rid: The intersecting object's RID.
   --  shape: The shape index of the colliding shape.
   --  The number of intersections can be limited with the Max_Results parameter, to reduce the processing time.
   --  Note: This method does not take into account the motion property of the object.
   --  Godot types: the result is Array[Dictionary].
   function Intersect_Shape
     (Self        : Godot.PhysicsDirectSpaceState3D.PhysicsDirectSpaceState3D;
      Parameters  : Godot.PhysicsShapeQueryParameters3D.PhysicsShapeQueryParameters3D'Class;
      Max_Results : Integer := 32) return Godot.GArray;

   --  Checks how far a Shape3D can move without colliding. All the parameters for the query, including the shape
   --  and the motion, are supplied through a PhysicsShapeQueryParameters3D object.
   --  Returns an array with the safe and unsafe proportions (between 0 and 1) of the motion. The safe proportion
   --  is the maximum fraction of the motion that can be made without a collision. The unsafe proportion is the
   --  minimum fraction of the distance that must be moved for a collision. If no collision is detected a result
   --  of [1.0, 1.0] will be returned.
   --  Note: Any Shape3Ds that the shape is already colliding with e.g. inside of, will be ignored. Use
   --  Collide_Shape to determine the Shape3Ds that the shape is already colliding with.
   function Cast_Motion
     (Self       : Godot.PhysicsDirectSpaceState3D.PhysicsDirectSpaceState3D;
      Parameters : Godot.PhysicsShapeQueryParameters3D.PhysicsShapeQueryParameters3D'Class)
     return Godot.PackedFloat32Array;

   --  Checks the intersections of a shape, given through a PhysicsShapeQueryParameters3D object, against the
   --  space. The resulting array contains a list of points where the shape intersects another. Like with
   --  Intersect_Shape, the number of returned results can be limited to save processing time.
   --  Returned points are a list of pairs of contact points. For each pair the first one is in the shape passed
   --  in PhysicsShapeQueryParameters3D object, second one is in the collided shape from the physics space.
   --  Note: This method does not take into account the motion property of the object.
   --  Godot types: the result is Array[Vector3].
   function Collide_Shape
     (Self        : Godot.PhysicsDirectSpaceState3D.PhysicsDirectSpaceState3D;
      Parameters  : Godot.PhysicsShapeQueryParameters3D.PhysicsShapeQueryParameters3D'Class;
      Max_Results : Integer := 32) return Godot.GArray;

   --  Checks the intersections of a shape, given through a PhysicsShapeQueryParameters3D object, against the
   --  space. If it collides with more than one shape, the nearest one is selected. The returned object is a
   --  dictionary containing the following fields:
   --  collider_id: The colliding object's ID.
   --  linear_velocity: The colliding object's velocity Vector3. If the object is an Area3D, the result is (0, 0,
   --  0).
   --  normal: The collision normal of the query shape at the intersection point, pointing away from the
   --  intersecting object.
   --  point: The intersection point.
   --  rid: The intersecting object's RID.
   --  shape: The shape index of the colliding shape.
   --  If the shape did not intersect anything, then an empty dictionary is returned instead.
   --  Note: This method does not take into account the motion property of the object.
   function Get_Rest_Info
     (Self       : Godot.PhysicsDirectSpaceState3D.PhysicsDirectSpaceState3D;
      Parameters : Godot.PhysicsShapeQueryParameters3D.PhysicsShapeQueryParameters3D'Class) return Godot.Dictionary;

   --  Intersects a ray in a given space. Ray position and other parameters are defined through
   --  PhysicsRayQueryParameters3D.
   --  If the ray hits a shape, this method returns true and writes the intersection information into the
   --  PhysicsIntersectRayResult3D object passed in Result_Value. If nothing is hit, it returns false.
   function Intersect_Ray_Into
     (Self         : Godot.PhysicsDirectSpaceState3D.PhysicsDirectSpaceState3D;
      Parameters   : Godot.PhysicsRayQueryParameters3D.PhysicsRayQueryParameters3D'Class;
      Result_Value : Godot.PhysicsIntersectRayResult3D.PhysicsIntersectRayResult3D'Class) return Boolean;

   --  Checks whether a point is inside any solid shape. Position and other parameters are defined through
   --  PhysicsPointQueryParameters3D.
   --  If one or more shapes overlap the point, this method returns true and writes the intersection data into
   --  the PhysicsIntersectPointResult3D object passed in Result_Value. If no intersections are found, it returns
   --  false.
   --  The number of intersections can be limited using PhysicsIntersectPointResult3D.max_intersections, to
   --  reduce the processing time.
   function Intersect_Point_Into
     (Self         : Godot.PhysicsDirectSpaceState3D.PhysicsDirectSpaceState3D;
      Parameters   : Godot.PhysicsPointQueryParameters3D.PhysicsPointQueryParameters3D'Class;
      Result_Value : Godot.PhysicsIntersectPointResult3D.PhysicsIntersectPointResult3D'Class) return Boolean;

   --  Checks the intersections of a shape, given through a PhysicsShapeQueryParameters3D object, against the
   --  space.
   --  If one or more shapes are found to intersect, this method returns true and writes the intersection data
   --  into the PhysicsIntersectShapeResult3D object passed in Result_Value. If no shapes are found to intersect,
   --  it returns false.
   --  The number of intersections can be limited using PhysicsIntersectShapeResult3D.max_intersections, to
   --  reduce the processing time.
   --  Note: This method does not take into account the motion property of the object.
   function Intersect_Shape_Into
     (Self         : Godot.PhysicsDirectSpaceState3D.PhysicsDirectSpaceState3D;
      Parameters   : Godot.PhysicsShapeQueryParameters3D.PhysicsShapeQueryParameters3D'Class;
      Result_Value : Godot.PhysicsIntersectShapeResult3D.PhysicsIntersectShapeResult3D'Class) return Boolean;

   --  Checks how far a Shape3D can move without colliding. All the parameters for the query, including the shape
   --  and the motion, are supplied through a PhysicsShapeQueryParameters3D object.
   --  If the query is successful, this method returns true and writes the motion results into the
   --  PhysicsCastMotionResult3D object passed in Result_Value. If no collision occurs, it returns false.
   --  Note: Any Shape3Ds that the shape is already colliding with e.g. inside of, will be ignored. Use
   --  Collide_Shape_Into to determine the Shape3Ds that the shape is already colliding with.
   function Cast_Motion_Into
     (Self         : Godot.PhysicsDirectSpaceState3D.PhysicsDirectSpaceState3D;
      Parameters   : Godot.PhysicsShapeQueryParameters3D.PhysicsShapeQueryParameters3D'Class;
      Result_Value : Godot.PhysicsCastMotionResult3D.PhysicsCastMotionResult3D'Class) return Boolean;

   --  Checks the intersections of a shape, given through a PhysicsShapeQueryParameters3D object, against the
   --  space.
   --  If intersections are found, this method returns true and writes the collision points into the
   --  PhysicsCollideShapeResult3D object passed in Result_Value. If no intersections are found, it returns
   --  false.
   --  The number of returned results can be limited using PhysicsCollideShapeResult3D.max_collisions, to reduce
   --  the processing time.
   --  Note: This method does not take into account the motion property of the object.
   function Collide_Shape_Into
     (Self         : Godot.PhysicsDirectSpaceState3D.PhysicsDirectSpaceState3D;
      Parameters   : Godot.PhysicsShapeQueryParameters3D.PhysicsShapeQueryParameters3D'Class;
      Result_Value : Godot.PhysicsCollideShapeResult3D.PhysicsCollideShapeResult3D'Class) return Boolean;

   --  Checks the intersections of a shape, given through a PhysicsShapeQueryParameters3D object, against the
   --  space.
   --  If the shape collides with one or more shapes, this method returns true and writes the nearest collision
   --  information into the PhysicsGetRestInfoResult3D object passed in Result_Value. If no collisions occur, it
   --  returns false.
   --  Note: This method does not take into account the motion property of the object.
   function Get_Rest_Info_Into
     (Self         : Godot.PhysicsDirectSpaceState3D.PhysicsDirectSpaceState3D;
      Parameters   : Godot.PhysicsShapeQueryParameters3D.PhysicsShapeQueryParameters3D'Class;
      Result_Value : Godot.PhysicsGetRestInfoResult3D.PhysicsGetRestInfoResult3D'Class) return Boolean;

   --  Make Extended, an Ada type derived from PhysicsDirectSpaceState3D, a new Godot class named Name. Give the
   --  procedures that override Godot's virtual methods (Ready => My_Ready'Access...); leave out the others.
   --  Instantiate at library level, and call Register when your library initializes at the Scene level (on the
   --  main thread).
   --  Runs_In_Editor: run the class's code in the editor too, as GDScript's @tool does.
   generic
      type Extended is new Godot.PhysicsDirectSpaceState3D.PhysicsDirectSpaceState3D with private;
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
        (Extended, Name, "PhysicsDirectSpaceState3D", Runs_In_Editor, Notification, Is_Abstract, Is_Virtual, Icon,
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

end Godot.PhysicsDirectSpaceState3D;
