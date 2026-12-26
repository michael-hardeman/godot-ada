--  GENERATED from extension_api.json by tools/generate.py. DO NOT EDIT.
--  Regenerate with: make generate

with Godot.Global_Scope;
with Godot.Object;
with Godot.Signals;
with Interfaces;
limited with Godot.PhysicsDirectSpaceState2D;

package Godot.PhysicsDirectBodyState2D is

   type PhysicsDirectBodyState2D is new Godot.Object.Object with null record;

   function Get_Total_Gravity (Self : Godot.PhysicsDirectBodyState2D.PhysicsDirectBodyState2D) return Godot.Vector2;

   function Get_Total_Linear_Damp (Self : Godot.PhysicsDirectBodyState2D.PhysicsDirectBodyState2D) return Float;

   function Get_Total_Angular_Damp (Self : Godot.PhysicsDirectBodyState2D.PhysicsDirectBodyState2D) return Float;

   function Get_Center_Of_Mass (Self : Godot.PhysicsDirectBodyState2D.PhysicsDirectBodyState2D) return Godot.Vector2;

   function Get_Center_Of_Mass_Local
     (Self : Godot.PhysicsDirectBodyState2D.PhysicsDirectBodyState2D) return Godot.Vector2;

   function Get_Inverse_Mass (Self : Godot.PhysicsDirectBodyState2D.PhysicsDirectBodyState2D) return Float;

   function Get_Inverse_Inertia (Self : Godot.PhysicsDirectBodyState2D.PhysicsDirectBodyState2D) return Float;

   procedure Set_Linear_Velocity
     (Self     : Godot.PhysicsDirectBodyState2D.PhysicsDirectBodyState2D;
      Velocity : Godot.Vector2);

   function Get_Linear_Velocity (Self : Godot.PhysicsDirectBodyState2D.PhysicsDirectBodyState2D) return Godot.Vector2;

   procedure Set_Angular_Velocity (Self : Godot.PhysicsDirectBodyState2D.PhysicsDirectBodyState2D; Velocity : Float);

   function Get_Angular_Velocity (Self : Godot.PhysicsDirectBodyState2D.PhysicsDirectBodyState2D) return Float;

   procedure Set_Transform
     (Self      : Godot.PhysicsDirectBodyState2D.PhysicsDirectBodyState2D;
      Transform : Godot.Transform2D);

   function Get_Transform (Self : Godot.PhysicsDirectBodyState2D.PhysicsDirectBodyState2D) return Godot.Transform2D;

   function Get_Velocity_At_Local_Position
     (Self           : Godot.PhysicsDirectBodyState2D.PhysicsDirectBodyState2D;
      Local_Position : Godot.Vector2) return Godot.Vector2;

   procedure Apply_Central_Impulse
     (Self    : Godot.PhysicsDirectBodyState2D.PhysicsDirectBodyState2D;
      Impulse : Godot.Vector2);

   procedure Apply_Torque_Impulse (Self : Godot.PhysicsDirectBodyState2D.PhysicsDirectBodyState2D; Impulse : Float);

   procedure Apply_Impulse
     (Self     : Godot.PhysicsDirectBodyState2D.PhysicsDirectBodyState2D;
      Impulse  : Godot.Vector2;
      Position : Godot.Vector2 := Godot.Vector2'(0.0, 0.0));

   procedure Apply_Central_Force
     (Self  : Godot.PhysicsDirectBodyState2D.PhysicsDirectBodyState2D;
      Force : Godot.Vector2 := Godot.Vector2'(0.0, 0.0));

   procedure Apply_Force
     (Self     : Godot.PhysicsDirectBodyState2D.PhysicsDirectBodyState2D;
      Force    : Godot.Vector2;
      Position : Godot.Vector2 := Godot.Vector2'(0.0, 0.0));

   procedure Apply_Torque (Self : Godot.PhysicsDirectBodyState2D.PhysicsDirectBodyState2D; Torque : Float);

   procedure Add_Constant_Central_Force
     (Self  : Godot.PhysicsDirectBodyState2D.PhysicsDirectBodyState2D;
      Force : Godot.Vector2 := Godot.Vector2'(0.0, 0.0));

   procedure Add_Constant_Force
     (Self     : Godot.PhysicsDirectBodyState2D.PhysicsDirectBodyState2D;
      Force    : Godot.Vector2;
      Position : Godot.Vector2 := Godot.Vector2'(0.0, 0.0));

   procedure Add_Constant_Torque (Self : Godot.PhysicsDirectBodyState2D.PhysicsDirectBodyState2D; Torque : Float);

   procedure Set_Constant_Force
     (Self  : Godot.PhysicsDirectBodyState2D.PhysicsDirectBodyState2D;
      Force : Godot.Vector2);

   function Get_Constant_Force (Self : Godot.PhysicsDirectBodyState2D.PhysicsDirectBodyState2D) return Godot.Vector2;

   procedure Set_Constant_Torque (Self : Godot.PhysicsDirectBodyState2D.PhysicsDirectBodyState2D; Torque : Float);

   function Get_Constant_Torque (Self : Godot.PhysicsDirectBodyState2D.PhysicsDirectBodyState2D) return Float;

   procedure Set_Sleep_State (Self : Godot.PhysicsDirectBodyState2D.PhysicsDirectBodyState2D; Enabled : Boolean);

   function Is_Sleeping (Self : Godot.PhysicsDirectBodyState2D.PhysicsDirectBodyState2D) return Boolean;

   procedure Set_Collision_Layer
     (Self  : Godot.PhysicsDirectBodyState2D.PhysicsDirectBodyState2D;
      Layer : Interfaces.Unsigned_32);

   function Get_Collision_Layer
     (Self : Godot.PhysicsDirectBodyState2D.PhysicsDirectBodyState2D) return Interfaces.Unsigned_32;

   procedure Set_Collision_Mask
     (Self : Godot.PhysicsDirectBodyState2D.PhysicsDirectBodyState2D;
      Mask : Interfaces.Unsigned_32);

   function Get_Collision_Mask
     (Self : Godot.PhysicsDirectBodyState2D.PhysicsDirectBodyState2D) return Interfaces.Unsigned_32;

   function Get_Contact_Count (Self : Godot.PhysicsDirectBodyState2D.PhysicsDirectBodyState2D) return Integer;

   function Get_Contact_Local_Position
     (Self        : Godot.PhysicsDirectBodyState2D.PhysicsDirectBodyState2D;
      Contact_Idx : Integer) return Godot.Vector2;

   function Get_Contact_Local_Normal
     (Self        : Godot.PhysicsDirectBodyState2D.PhysicsDirectBodyState2D;
      Contact_Idx : Integer) return Godot.Vector2;

   function Get_Contact_Local_Shape
     (Self        : Godot.PhysicsDirectBodyState2D.PhysicsDirectBodyState2D;
      Contact_Idx : Integer) return Integer;

   function Get_Contact_Local_Velocity_At_Position
     (Self        : Godot.PhysicsDirectBodyState2D.PhysicsDirectBodyState2D;
      Contact_Idx : Integer) return Godot.Vector2;

   function Get_Contact_Collider
     (Self        : Godot.PhysicsDirectBodyState2D.PhysicsDirectBodyState2D;
      Contact_Idx : Integer) return Godot.RID;

   function Get_Contact_Collider_Position
     (Self        : Godot.PhysicsDirectBodyState2D.PhysicsDirectBodyState2D;
      Contact_Idx : Integer) return Godot.Vector2;

   function Get_Contact_Collider_Id
     (Self        : Godot.PhysicsDirectBodyState2D.PhysicsDirectBodyState2D;
      Contact_Idx : Integer) return Interfaces.Unsigned_64;

   function Get_Contact_Collider_Object
     (Self        : Godot.PhysicsDirectBodyState2D.PhysicsDirectBodyState2D;
      Contact_Idx : Integer) return Godot.Object.Object'Class;

   function Get_Contact_Collider_Shape
     (Self        : Godot.PhysicsDirectBodyState2D.PhysicsDirectBodyState2D;
      Contact_Idx : Integer) return Integer;

   function Get_Contact_Collider_Velocity_At_Position
     (Self        : Godot.PhysicsDirectBodyState2D.PhysicsDirectBodyState2D;
      Contact_Idx : Integer) return Godot.Vector2;

   function Get_Contact_Impulse
     (Self        : Godot.PhysicsDirectBodyState2D.PhysicsDirectBodyState2D;
      Contact_Idx : Integer) return Godot.Vector2;

   function Get_Step (Self : Godot.PhysicsDirectBodyState2D.PhysicsDirectBodyState2D) return Float;

   procedure Integrate_Forces (Self : Godot.PhysicsDirectBodyState2D.PhysicsDirectBodyState2D);

   function Get_Space_State
     (Self : Godot.PhysicsDirectBodyState2D.PhysicsDirectBodyState2D)
     return Godot.PhysicsDirectSpaceState2D.PhysicsDirectSpaceState2D'Class;

   --  Make Extended, an Ada type derived from PhysicsDirectBodyState2D, a new Godot class named Name. Give the
   --  procedures that override Godot's virtual methods (Ready => My_Ready'Access...); leave out the others.
   --  Instantiate at library level, and call Register when your library initializes at the Scene level (on the
   --  main thread).
   --  Runs_In_Editor: run the class's code in the editor too, as GDScript's @tool does.
   generic
      type Extended is new Godot.PhysicsDirectBodyState2D.PhysicsDirectBodyState2D with private;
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

end Godot.PhysicsDirectBodyState2D;
