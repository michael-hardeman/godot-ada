--  GENERATED from extension_api.json by tools/generate.py. DO NOT EDIT.
--  Regenerate with: make generate

with Godot.Global_Scope;
with Godot.Object;
with Godot.PhysicsDirectBodyState3D;
with Godot.Signals;
with Interfaces;
limited with Godot.PhysicsDirectSpaceState3D;

package Godot.PhysicsDirectBodyState3DExtension is

   type PhysicsDirectBodyState3DExtension is new Godot.PhysicsDirectBodyState3D.PhysicsDirectBodyState3D
     with null record;

   --  A new PhysicsDirectBodyState3DExtension, like PhysicsDirectBodyState3DExtension.new () in GDScript.
   function Create return PhysicsDirectBodyState3DExtension'Class;

   --  Make Extended, an Ada type derived from PhysicsDirectBodyState3DExtension, a new Godot class named Name.
   --  Give the procedures that override Godot's virtual methods (Ready => My_Ready'Access...); leave out the
   --  others. Instantiate at library level, and call Register when your library initializes at the Scene level
   --  (on the main thread).
   --  Runs_In_Editor: run the class's code in the editor too, as GDScript's @tool does.
   generic
      type Extended is new Godot.PhysicsDirectBodyState3DExtension.PhysicsDirectBodyState3DExtension with private;
      Name : Standard.String;
      Runs_In_Editor : Boolean := False;
      --  Every notification the object receives, as _notification in GDScript: What is one of the
      --  NOTIFICATION_ constants of this class and its ancestors, such as NOTIFICATION_READY.
      Notification : access procedure (Self : in out Extended; What : Integer) := null;
      Get_Total_Gravity :
        access function
          (Self : in out Extended)
          return Godot.Vector3 := null;
      Get_Total_Linear_Damp :
        access function
          (Self : in out Extended)
          return Float := null;
      Get_Total_Angular_Damp :
        access function
          (Self : in out Extended)
          return Float := null;
      Get_Center_Of_Mass :
        access function
          (Self : in out Extended)
          return Godot.Vector3 := null;
      Get_Center_Of_Mass_Local :
        access function
          (Self : in out Extended)
          return Godot.Vector3 := null;
      Get_Principal_Inertia_Axes :
        access function
          (Self : in out Extended)
          return Godot.Basis := null;
      Get_Inverse_Mass :
        access function
          (Self : in out Extended)
          return Float := null;
      Get_Inverse_Inertia :
        access function
          (Self : in out Extended)
          return Godot.Vector3 := null;
      Get_Inverse_Inertia_Tensor :
        access function
          (Self : in out Extended)
          return Godot.Basis := null;
      Set_Linear_Velocity :
        access procedure
          (Self     : in out Extended;
           Velocity : Godot.Vector3) := null;
      Get_Linear_Velocity :
        access function
          (Self : in out Extended)
          return Godot.Vector3 := null;
      Set_Angular_Velocity :
        access procedure
          (Self     : in out Extended;
           Velocity : Godot.Vector3) := null;
      Get_Angular_Velocity :
        access function
          (Self : in out Extended)
          return Godot.Vector3 := null;
      Set_Transform :
        access procedure
          (Self      : in out Extended;
           Transform : Godot.Transform3D) := null;
      Get_Transform :
        access function
          (Self : in out Extended)
          return Godot.Transform3D := null;
      Get_Velocity_At_Local_Position :
        access function
          (Self           : in out Extended;
           Local_Position : Godot.Vector3)
          return Godot.Vector3 := null;
      Apply_Central_Impulse :
        access procedure
          (Self    : in out Extended;
           Impulse : Godot.Vector3) := null;
      Apply_Impulse :
        access procedure
          (Self     : in out Extended;
           Impulse  : Godot.Vector3;
           Position : Godot.Vector3) := null;
      Apply_Torque_Impulse :
        access procedure
          (Self    : in out Extended;
           Impulse : Godot.Vector3) := null;
      Apply_Central_Force :
        access procedure
          (Self  : in out Extended;
           Force : Godot.Vector3) := null;
      Apply_Force :
        access procedure
          (Self     : in out Extended;
           Force    : Godot.Vector3;
           Position : Godot.Vector3) := null;
      Apply_Torque :
        access procedure
          (Self   : in out Extended;
           Torque : Godot.Vector3) := null;
      Add_Constant_Central_Force :
        access procedure
          (Self  : in out Extended;
           Force : Godot.Vector3) := null;
      Add_Constant_Force :
        access procedure
          (Self     : in out Extended;
           Force    : Godot.Vector3;
           Position : Godot.Vector3) := null;
      Add_Constant_Torque :
        access procedure
          (Self   : in out Extended;
           Torque : Godot.Vector3) := null;
      Set_Constant_Force :
        access procedure
          (Self  : in out Extended;
           Force : Godot.Vector3) := null;
      Get_Constant_Force :
        access function
          (Self : in out Extended)
          return Godot.Vector3 := null;
      Set_Constant_Torque :
        access procedure
          (Self   : in out Extended;
           Torque : Godot.Vector3) := null;
      Get_Constant_Torque :
        access function
          (Self : in out Extended)
          return Godot.Vector3 := null;
      Set_Sleep_State :
        access procedure
          (Self    : in out Extended;
           Enabled : Boolean) := null;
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
      Get_Contact_Count :
        access function
          (Self : in out Extended)
          return Integer := null;
      Get_Contact_Local_Position :
        access function
          (Self        : in out Extended;
           Contact_Idx : Integer)
          return Godot.Vector3 := null;
      Get_Contact_Local_Normal :
        access function
          (Self        : in out Extended;
           Contact_Idx : Integer)
          return Godot.Vector3 := null;
      Get_Contact_Impulse :
        access function
          (Self        : in out Extended;
           Contact_Idx : Integer)
          return Godot.Vector3 := null;
      Get_Contact_Local_Shape :
        access function
          (Self        : in out Extended;
           Contact_Idx : Integer)
          return Integer := null;
      Get_Contact_Local_Velocity_At_Position :
        access function
          (Self        : in out Extended;
           Contact_Idx : Integer)
          return Godot.Vector3 := null;
      Get_Contact_Collider :
        access function
          (Self        : in out Extended;
           Contact_Idx : Integer)
          return Godot.RID := null;
      Get_Contact_Collider_Position :
        access function
          (Self        : in out Extended;
           Contact_Idx : Integer)
          return Godot.Vector3 := null;
      Get_Contact_Collider_Id :
        access function
          (Self        : in out Extended;
           Contact_Idx : Integer)
          return Interfaces.Unsigned_64 := null;
      Get_Contact_Collider_Object :
        access function
          (Self        : in out Extended;
           Contact_Idx : Integer)
          return Godot.Object.Object'Class := null;
      Get_Contact_Collider_Shape :
        access function
          (Self        : in out Extended;
           Contact_Idx : Integer)
          return Integer := null;
      Get_Contact_Collider_Velocity_At_Position :
        access function
          (Self        : in out Extended;
           Contact_Idx : Integer)
          return Godot.Vector3 := null;
      Get_Step :
        access function
          (Self : in out Extended)
          return Float := null;
      Integrate_Forces :
        access procedure
          (Self : in out Extended) := null;
      Get_Space_State :
        access function
          (Self : in out Extended)
          return Godot.PhysicsDirectSpaceState3D.PhysicsDirectSpaceState3D'Class := null;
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

end Godot.PhysicsDirectBodyState3DExtension;
