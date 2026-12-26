--  GENERATED from extension_api.json by tools/generate.py. DO NOT EDIT.
--  Regenerate with: make generate

with Godot.Global_Scope;
with Godot.PhysicsDirectSpaceState3D;
with Godot.Signals;
with Interfaces;
with System;

package Godot.PhysicsDirectSpaceState3DExtension is

   type PhysicsDirectSpaceState3DExtension is new Godot.PhysicsDirectSpaceState3D.PhysicsDirectSpaceState3D
     with null record;

   --  A new PhysicsDirectSpaceState3DExtension, like PhysicsDirectSpaceState3DExtension.new () in GDScript.
   function Create return PhysicsDirectSpaceState3DExtension'Class;

   function Is_Body_Excluded_From_Query
     (Self       : Godot.PhysicsDirectSpaceState3DExtension.PhysicsDirectSpaceState3DExtension;
      Body_Value : Godot.RID) return Boolean;

   --  Make Extended, an Ada type derived from PhysicsDirectSpaceState3DExtension, a new Godot class named Name.
   --  Give the procedures that override Godot's virtual methods (Ready => My_Ready'Access...); leave out the
   --  others. Instantiate at library level, and call Register when your library initializes at the Scene level
   --  (on the main thread).
   --  Runs_In_Editor: run the class's code in the editor too, as GDScript's @tool does.
   generic
      type Extended is new Godot.PhysicsDirectSpaceState3DExtension.PhysicsDirectSpaceState3DExtension with private;
      Name : Standard.String;
      Runs_In_Editor : Boolean := False;
      --  Every notification the object receives, as _notification in GDScript: What is one of the
      --  NOTIFICATION_ constants of this class and its ancestors, such as NOTIFICATION_READY.
      Notification : access procedure (Self : in out Extended; What : Integer) := null;
      Intersect_Ray :
        access function
          (Self                : in out Extended;
           From                : Godot.Vector3;
           To                  : Godot.Vector3;
           Collision_Mask      : Interfaces.Unsigned_32;
           Collide_With_Bodies : Boolean;
           Collide_With_Areas  : Boolean;
           Hit_From_Inside     : Boolean;
           Hit_Back_Faces      : Boolean;
           Pick_Ray            : Boolean;
           R_Result            : System.Address)
          return Boolean := null;
      Intersect_Point :
        access function
          (Self                : in out Extended;
           Position            : Godot.Vector3;
           Collision_Mask      : Interfaces.Unsigned_32;
           Collide_With_Bodies : Boolean;
           Collide_With_Areas  : Boolean;
           R_Results           : System.Address;
           Max_Results         : Integer)
          return Integer := null;
      Intersect_Shape :
        access function
          (Self                : in out Extended;
           Shape_Rid           : Godot.RID;
           Transform           : Godot.Transform3D;
           Motion              : Godot.Vector3;
           Margin              : Float;
           Collision_Mask      : Interfaces.Unsigned_32;
           Collide_With_Bodies : Boolean;
           Collide_With_Areas  : Boolean;
           R_Result_Count      : System.Address;
           Max_Results         : Integer)
          return Integer := null;
      Cast_Motion :
        access function
          (Self                : in out Extended;
           Shape_Rid           : Godot.RID;
           Transform           : Godot.Transform3D;
           Motion              : Godot.Vector3;
           Margin              : Float;
           Collision_Mask      : Interfaces.Unsigned_32;
           Collide_With_Bodies : Boolean;
           Collide_With_Areas  : Boolean;
           R_Closest_Safe      : System.Address;
           R_Closest_Unsafe    : System.Address;
           R_Info              : System.Address)
          return Boolean := null;
      Collide_Shape :
        access function
          (Self                : in out Extended;
           Shape_Rid           : Godot.RID;
           Transform           : Godot.Transform3D;
           Motion              : Godot.Vector3;
           Margin              : Float;
           Collision_Mask      : Interfaces.Unsigned_32;
           Collide_With_Bodies : Boolean;
           Collide_With_Areas  : Boolean;
           R_Results           : System.Address;
           Max_Results         : Integer;
           R_Result_Count      : System.Address)
          return Boolean := null;
      Rest_Info :
        access function
          (Self                : in out Extended;
           Shape_Rid           : Godot.RID;
           Transform           : Godot.Transform3D;
           Motion              : Godot.Vector3;
           Margin              : Float;
           Collision_Mask      : Interfaces.Unsigned_32;
           Collide_With_Bodies : Boolean;
           Collide_With_Areas  : Boolean;
           R_Rest_Info         : System.Address)
          return Boolean := null;
      Get_Closest_Point_To_Object_Volume :
        access function
          (Self   : in out Extended;
           Object : Godot.RID;
           Point  : Godot.Vector3)
          return Godot.Vector3 := null;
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

end Godot.PhysicsDirectSpaceState3DExtension;
