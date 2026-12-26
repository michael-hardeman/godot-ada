--  GENERATED from extension_api.json by tools/generate.py. DO NOT EDIT.
--  Regenerate with: make generate

with Godot.Global_Scope;
with Godot.Object;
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

   type PhysicsDirectSpaceState3D is new Godot.Object.Object with null record;

   function Intersect_Ray
     (Self       : Godot.PhysicsDirectSpaceState3D.PhysicsDirectSpaceState3D;
      Parameters : Godot.PhysicsRayQueryParameters3D.PhysicsRayQueryParameters3D'Class) return Godot.Dictionary;

   --  Godot types: the result is Array[Dictionary].
   function Intersect_Point
     (Self        : Godot.PhysicsDirectSpaceState3D.PhysicsDirectSpaceState3D;
      Parameters  : Godot.PhysicsPointQueryParameters3D.PhysicsPointQueryParameters3D'Class;
      Max_Results : Integer := 32) return Godot.GArray;

   --  Godot types: the result is Array[Dictionary].
   function Intersect_Shape
     (Self        : Godot.PhysicsDirectSpaceState3D.PhysicsDirectSpaceState3D;
      Parameters  : Godot.PhysicsShapeQueryParameters3D.PhysicsShapeQueryParameters3D'Class;
      Max_Results : Integer := 32) return Godot.GArray;

   function Cast_Motion
     (Self       : Godot.PhysicsDirectSpaceState3D.PhysicsDirectSpaceState3D;
      Parameters : Godot.PhysicsShapeQueryParameters3D.PhysicsShapeQueryParameters3D'Class)
     return Godot.PackedFloat32Array;

   --  Godot types: the result is Array[Vector3].
   function Collide_Shape
     (Self        : Godot.PhysicsDirectSpaceState3D.PhysicsDirectSpaceState3D;
      Parameters  : Godot.PhysicsShapeQueryParameters3D.PhysicsShapeQueryParameters3D'Class;
      Max_Results : Integer := 32) return Godot.GArray;

   function Get_Rest_Info
     (Self       : Godot.PhysicsDirectSpaceState3D.PhysicsDirectSpaceState3D;
      Parameters : Godot.PhysicsShapeQueryParameters3D.PhysicsShapeQueryParameters3D'Class) return Godot.Dictionary;

   function Intersect_Ray_Into
     (Self         : Godot.PhysicsDirectSpaceState3D.PhysicsDirectSpaceState3D;
      Parameters   : Godot.PhysicsRayQueryParameters3D.PhysicsRayQueryParameters3D'Class;
      Result_Value : Godot.PhysicsIntersectRayResult3D.PhysicsIntersectRayResult3D'Class) return Boolean;

   function Intersect_Point_Into
     (Self         : Godot.PhysicsDirectSpaceState3D.PhysicsDirectSpaceState3D;
      Parameters   : Godot.PhysicsPointQueryParameters3D.PhysicsPointQueryParameters3D'Class;
      Result_Value : Godot.PhysicsIntersectPointResult3D.PhysicsIntersectPointResult3D'Class) return Boolean;

   function Intersect_Shape_Into
     (Self         : Godot.PhysicsDirectSpaceState3D.PhysicsDirectSpaceState3D;
      Parameters   : Godot.PhysicsShapeQueryParameters3D.PhysicsShapeQueryParameters3D'Class;
      Result_Value : Godot.PhysicsIntersectShapeResult3D.PhysicsIntersectShapeResult3D'Class) return Boolean;

   function Cast_Motion_Into
     (Self         : Godot.PhysicsDirectSpaceState3D.PhysicsDirectSpaceState3D;
      Parameters   : Godot.PhysicsShapeQueryParameters3D.PhysicsShapeQueryParameters3D'Class;
      Result_Value : Godot.PhysicsCastMotionResult3D.PhysicsCastMotionResult3D'Class) return Boolean;

   function Collide_Shape_Into
     (Self         : Godot.PhysicsDirectSpaceState3D.PhysicsDirectSpaceState3D;
      Parameters   : Godot.PhysicsShapeQueryParameters3D.PhysicsShapeQueryParameters3D'Class;
      Result_Value : Godot.PhysicsCollideShapeResult3D.PhysicsCollideShapeResult3D'Class) return Boolean;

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
   package Extension is

      procedure Register;

      --  Add a signal to the class, as the signal keyword in GDScript. Call after Register.
      procedure Add_Signal
        (Signal    : Standard.String;
         Arguments : Godot.Signals.Argument_List := Godot.Signals.NO_ARGUMENTS);

      type Method is access procedure (Self : in out Extended; Arguments : Godot.Variant_Array);

      --  A Callable running Call on Self, for Connect and anything else taking a Callable. It is tied to
      --  Self: when Self's engine object is freed, Godot disconnects it from every signal.
      function To_Callable (Self : Extended; Call : not null Method) return Godot.Callable;

      --  Add Call as the method Method_Name of the class, for GDScript, Object.Call, signals connected in the
      --  editor and AnimationPlayer method tracks. Arguments name and type its arguments (TYPE_NIL: any
      --  Variant); Godot refuses a call with another number of arguments, or with one it cannot convert to
      --  the declared type. Call after Register.
      procedure Add_Method
        (Method_Name : Standard.String;
         Call        : not null Method;
         Arguments   : Godot.Signals.Argument_List := Godot.Signals.NO_ARGUMENTS);

      type Function_Method is access procedure
        (Self : in out Extended; Arguments : Godot.Variant_Array; Result : in out Godot.Variant);

      --  The same for a method giving a value of type Result (TYPE_NIL: any Variant), which Call sets.
      procedure Add_Method
        (Method_Name : Standard.String;
         Call        : not null Function_Method;
         Arguments   : Godot.Signals.Argument_List := Godot.Signals.NO_ARGUMENTS;
         Result      : Godot.Variant_Type := Godot.TYPE_NIL);

      type Getter is access function (Self : Extended) return Godot.Variant;
      type Setter is access procedure (Self : in out Extended; Value : Godot.Variant);

      --  Add the property Property of type Kind, read by Get and written by Set (null: read-only), as
      --  @export does in GDScript. It is registered with the methods get_<Property> and set_<Property>. The
      --  inspector shows it and scenes save it, as Usage says; Hint and Hint_String refine how the editor
      --  edits it (PROPERTY_HINT_RANGE with "0,100,1" for @export_range (0, 100, 1)). Call after Register.
      procedure Add_Property
        (Property    : Standard.String;
         Kind        : Godot.Variant_Type;
         Get         : not null Getter;
         Set         : Setter := null;
         Hint        : Godot.Global_Scope.PropertyHint := Godot.Global_Scope.PROPERTY_HINT_NONE;
         Hint_String : Standard.String := "";
         Usage       : Godot.Global_Scope.PropertyUsageFlags := Godot.Global_Scope.PROPERTY_USAGE_DEFAULT);

      --  The Ada object of Item, or null if Item is not an instance of this class. It lives as long as the
      --  engine object: use it only while a wrapper such as Item keeps that alive, and not once another
      --  thread may have freed the object.
      function Get (Item : Godot.Wrapper'Class) return access Extended;

   end Extension;

private

   --  Tell the runtime about this class, as the package elaborates.
   procedure Register;

end Godot.PhysicsDirectSpaceState3D;
