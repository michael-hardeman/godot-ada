--  GENERATED from extension_api.json by tools/generate.py. DO NOT EDIT.
--  Regenerate with: make generate

with Godot.Callables;
with Godot.Global_Scope;
with Godot.PhysicsBody2D;
with Godot.Signals;
limited with Godot.InputEvent;
limited with Godot.PhysicsDirectBodyState2D;
limited with Godot.PhysicsMaterial;
limited with Godot.Viewport;

package Godot.RigidBody2D is

   type RigidBody2D is new Godot.PhysicsBody2D.PhysicsBody2D with null record;

   type FreezeMode is
     (FREEZE_MODE_STATIC,
      FREEZE_MODE_KINEMATIC);
   for FreezeMode use
     (FREEZE_MODE_STATIC => 0,
      FREEZE_MODE_KINEMATIC => 1);
   for FreezeMode'Size use 64;

   type CenterOfMassMode is
     (CENTER_OF_MASS_MODE_AUTO,
      CENTER_OF_MASS_MODE_CUSTOM);
   for CenterOfMassMode use
     (CENTER_OF_MASS_MODE_AUTO => 0,
      CENTER_OF_MASS_MODE_CUSTOM => 1);
   for CenterOfMassMode'Size use 64;

   type DampMode is
     (DAMP_MODE_COMBINE,
      DAMP_MODE_REPLACE);
   for DampMode use
     (DAMP_MODE_COMBINE => 0,
      DAMP_MODE_REPLACE => 1);
   for DampMode'Size use 64;

   type CCDMode is
     (CCD_MODE_DISABLED,
      CCD_MODE_CAST_RAY,
      CCD_MODE_CAST_SHAPE);
   for CCDMode use
     (CCD_MODE_DISABLED => 0,
      CCD_MODE_CAST_RAY => 1,
      CCD_MODE_CAST_SHAPE => 2);
   for CCDMode'Size use 64;

   --  A new RigidBody2D, like RigidBody2D.new () in GDScript.
   function Create return RigidBody2D'Class;

   procedure Set_Mass (Self : Godot.RigidBody2D.RigidBody2D; Mass : Float);

   function Get_Mass (Self : Godot.RigidBody2D.RigidBody2D) return Float;

   function Get_Inertia (Self : Godot.RigidBody2D.RigidBody2D) return Float;

   procedure Set_Inertia (Self : Godot.RigidBody2D.RigidBody2D; Inertia : Float);

   procedure Set_Center_Of_Mass_Mode
     (Self : Godot.RigidBody2D.RigidBody2D;
      Mode : Godot.RigidBody2D.CenterOfMassMode);

   function Get_Center_Of_Mass_Mode (Self : Godot.RigidBody2D.RigidBody2D) return Godot.RigidBody2D.CenterOfMassMode;

   procedure Set_Center_Of_Mass (Self : Godot.RigidBody2D.RigidBody2D; Center_Of_Mass : Godot.Vector2);

   function Get_Center_Of_Mass (Self : Godot.RigidBody2D.RigidBody2D) return Godot.Vector2;

   procedure Set_Physics_Material_Override
     (Self                      : Godot.RigidBody2D.RigidBody2D;
      Physics_Material_Override : Godot.PhysicsMaterial.PhysicsMaterial'Class);

   function Get_Physics_Material_Override
     (Self : Godot.RigidBody2D.RigidBody2D) return Godot.PhysicsMaterial.PhysicsMaterial'Class;

   procedure Set_Gravity_Scale (Self : Godot.RigidBody2D.RigidBody2D; Gravity_Scale : Float);

   function Get_Gravity_Scale (Self : Godot.RigidBody2D.RigidBody2D) return Float;

   procedure Set_Linear_Damp_Mode
     (Self             : Godot.RigidBody2D.RigidBody2D;
      Linear_Damp_Mode : Godot.RigidBody2D.DampMode);

   function Get_Linear_Damp_Mode (Self : Godot.RigidBody2D.RigidBody2D) return Godot.RigidBody2D.DampMode;

   procedure Set_Angular_Damp_Mode
     (Self              : Godot.RigidBody2D.RigidBody2D;
      Angular_Damp_Mode : Godot.RigidBody2D.DampMode);

   function Get_Angular_Damp_Mode (Self : Godot.RigidBody2D.RigidBody2D) return Godot.RigidBody2D.DampMode;

   procedure Set_Linear_Damp (Self : Godot.RigidBody2D.RigidBody2D; Linear_Damp : Float);

   function Get_Linear_Damp (Self : Godot.RigidBody2D.RigidBody2D) return Float;

   procedure Set_Angular_Damp (Self : Godot.RigidBody2D.RigidBody2D; Angular_Damp : Float);

   function Get_Angular_Damp (Self : Godot.RigidBody2D.RigidBody2D) return Float;

   procedure Set_Linear_Velocity (Self : Godot.RigidBody2D.RigidBody2D; Linear_Velocity : Godot.Vector2);

   function Get_Linear_Velocity (Self : Godot.RigidBody2D.RigidBody2D) return Godot.Vector2;

   procedure Set_Angular_Velocity (Self : Godot.RigidBody2D.RigidBody2D; Angular_Velocity : Float);

   function Get_Angular_Velocity (Self : Godot.RigidBody2D.RigidBody2D) return Float;

   procedure Set_Max_Contacts_Reported (Self : Godot.RigidBody2D.RigidBody2D; Amount : Integer);

   function Get_Max_Contacts_Reported (Self : Godot.RigidBody2D.RigidBody2D) return Integer;

   function Get_Contact_Count (Self : Godot.RigidBody2D.RigidBody2D) return Integer;

   procedure Set_Use_Custom_Integrator (Self : Godot.RigidBody2D.RigidBody2D; Enable : Boolean);

   function Is_Using_Custom_Integrator (Self : Godot.RigidBody2D.RigidBody2D) return Boolean;

   procedure Set_Contact_Monitor (Self : Godot.RigidBody2D.RigidBody2D; Enabled : Boolean);

   function Is_Contact_Monitor_Enabled (Self : Godot.RigidBody2D.RigidBody2D) return Boolean;

   procedure Set_Continuous_Collision_Detection_Mode
     (Self : Godot.RigidBody2D.RigidBody2D;
      Mode : Godot.RigidBody2D.CCDMode);

   function Get_Continuous_Collision_Detection_Mode
     (Self : Godot.RigidBody2D.RigidBody2D) return Godot.RigidBody2D.CCDMode;

   function Get_Velocity_At_Local_Position
     (Self           : Godot.RigidBody2D.RigidBody2D;
      Local_Position : Godot.Vector2) return Godot.Vector2;

   function Get_Velocity_At_Position
     (Self         : Godot.RigidBody2D.RigidBody2D;
      Global_Point : Godot.Vector2) return Godot.Vector2;

   procedure Set_Axis_Velocity (Self : Godot.RigidBody2D.RigidBody2D; Axis_Velocity : Godot.Vector2);

   procedure Apply_Central_Impulse
     (Self    : Godot.RigidBody2D.RigidBody2D;
      Impulse : Godot.Vector2 := Godot.Vector2'(0.0, 0.0));

   procedure Apply_Impulse
     (Self     : Godot.RigidBody2D.RigidBody2D;
      Impulse  : Godot.Vector2;
      Position : Godot.Vector2 := Godot.Vector2'(0.0, 0.0));

   procedure Apply_Torque_Impulse (Self : Godot.RigidBody2D.RigidBody2D; Torque : Float);

   procedure Apply_Central_Force (Self : Godot.RigidBody2D.RigidBody2D; Force : Godot.Vector2);

   procedure Apply_Force
     (Self     : Godot.RigidBody2D.RigidBody2D;
      Force    : Godot.Vector2;
      Position : Godot.Vector2 := Godot.Vector2'(0.0, 0.0));

   procedure Apply_Torque (Self : Godot.RigidBody2D.RigidBody2D; Torque : Float);

   procedure Add_Constant_Central_Force (Self : Godot.RigidBody2D.RigidBody2D; Force : Godot.Vector2);

   procedure Add_Constant_Force
     (Self     : Godot.RigidBody2D.RigidBody2D;
      Force    : Godot.Vector2;
      Position : Godot.Vector2 := Godot.Vector2'(0.0, 0.0));

   procedure Add_Constant_Torque (Self : Godot.RigidBody2D.RigidBody2D; Torque : Float);

   procedure Set_Constant_Force (Self : Godot.RigidBody2D.RigidBody2D; Force : Godot.Vector2);

   function Get_Constant_Force (Self : Godot.RigidBody2D.RigidBody2D) return Godot.Vector2;

   procedure Set_Constant_Torque (Self : Godot.RigidBody2D.RigidBody2D; Torque : Float);

   function Get_Constant_Torque (Self : Godot.RigidBody2D.RigidBody2D) return Float;

   procedure Set_Sleeping (Self : Godot.RigidBody2D.RigidBody2D; Sleeping : Boolean);

   function Is_Sleeping (Self : Godot.RigidBody2D.RigidBody2D) return Boolean;

   procedure Set_Can_Sleep (Self : Godot.RigidBody2D.RigidBody2D; Able_To_Sleep : Boolean);

   function Is_Able_To_Sleep (Self : Godot.RigidBody2D.RigidBody2D) return Boolean;

   procedure Set_Lock_Rotation_Enabled (Self : Godot.RigidBody2D.RigidBody2D; Lock_Rotation : Boolean);

   function Is_Lock_Rotation_Enabled (Self : Godot.RigidBody2D.RigidBody2D) return Boolean;

   procedure Set_Freeze_Enabled (Self : Godot.RigidBody2D.RigidBody2D; Freeze_Mode : Boolean);

   function Is_Freeze_Enabled (Self : Godot.RigidBody2D.RigidBody2D) return Boolean;

   procedure Set_Freeze_Mode (Self : Godot.RigidBody2D.RigidBody2D; Freeze_Mode : Godot.RigidBody2D.FreezeMode);

   function Get_Freeze_Mode (Self : Godot.RigidBody2D.RigidBody2D) return Godot.RigidBody2D.FreezeMode;

   --  Godot types: the result is Array[Node2D].
   function Get_Colliding_Bodies (Self : Godot.RigidBody2D.RigidBody2D) return Godot.GArray;

   --  Make Extended, an Ada type derived from RigidBody2D, a new Godot class named Name. Give the procedures
   --  that override Godot's virtual methods (Ready => My_Ready'Access...); leave out the others. Instantiate at
   --  library level, and call Register when your library initializes at the Scene level (on the main thread).
   --  Runs_In_Editor: run the class's code in the editor too, as GDScript's @tool does.
   generic
      type Extended is new Godot.RigidBody2D.RigidBody2D with private;
      Name : Standard.String;
      Runs_In_Editor : Boolean := False;
      --  Every notification the object receives, as _notification in GDScript: What is one of the
      --  NOTIFICATION_ constants of this class and its ancestors, such as NOTIFICATION_READY.
      Notification : access procedure (Self : in out Extended; What : Integer) := null;
      Integrate_Forces :
        access procedure
          (Self  : in out Extended;
           State : Godot.PhysicsDirectBodyState2D.PhysicsDirectBodyState2D'Class) := null;
      Input_Event :
        access procedure
          (Self           : in out Extended;
           Viewport_Value : Godot.Viewport.Viewport'Class;
           Event          : Godot.InputEvent.InputEvent'Class;
           Shape_Idx      : Integer) := null;
      Mouse_Enter :
        access procedure
          (Self : in out Extended) := null;
      Mouse_Exit :
        access procedure
          (Self : in out Extended) := null;
      Mouse_Shape_Enter :
        access procedure
          (Self      : in out Extended;
           Shape_Idx : Integer) := null;
      Mouse_Shape_Exit :
        access procedure
          (Self      : in out Extended;
           Shape_Idx : Integer) := null;
      Draw :
        access procedure
          (Self : in out Extended) := null;
      Process :
        access procedure
          (Self        : in out Extended;
           Delta_Value : Long_Float) := null;
      Physics_Process :
        access procedure
          (Self        : in out Extended;
           Delta_Value : Long_Float) := null;
      Enter_Tree :
        access procedure
          (Self : in out Extended) := null;
      Exit_Tree :
        access procedure
          (Self : in out Extended) := null;
      Ready :
        access procedure
          (Self : in out Extended) := null;
      Get_Configuration_Warnings :
        access function
          (Self : in out Extended)
          return Godot.PackedStringArray := null;
      Get_Accessibility_Configuration_Warnings :
        access function
          (Self : in out Extended)
          return Godot.PackedStringArray := null;
      Input :
        access procedure
          (Self  : in out Extended;
           Event : Godot.InputEvent.InputEvent'Class) := null;
      Shortcut_Input :
        access procedure
          (Self  : in out Extended;
           Event : Godot.InputEvent.InputEvent'Class) := null;
      Unhandled_Input :
        access procedure
          (Self  : in out Extended;
           Event : Godot.InputEvent.InputEvent'Class) := null;
      Unhandled_Key_Input :
        access procedure
          (Self  : in out Extended;
           Event : Godot.InputEvent.InputEvent'Class) := null;
      Get_Focused_Accessibility_Element :
        access function
          (Self : in out Extended)
          return Godot.RID := null;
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
      --  the declared type. Defaults are the values of the last Defaults'Length arguments when a call leaves
      --  them out, as in GDScript's func jump (height := 2.0). Call after Register.
      procedure Add_Method
        (Method_Name : Standard.String;
         Call        : not null Method;
         Arguments   : Godot.Signals.Argument_List := Godot.Signals.NO_ARGUMENTS;
         Defaults    : Godot.Variant_Array := Godot.NO_VARIANTS);

      type Function_Method is access procedure
        (Self : in out Extended; Arguments : Godot.Variant_Array; Result : in out Godot.Variant);

      --  The same for a method giving a value of type Result (TYPE_NIL: any Variant), which Call sets.
      procedure Add_Method
        (Method_Name : Standard.String;
         Call        : not null Function_Method;
         Arguments   : Godot.Signals.Argument_List := Godot.Signals.NO_ARGUMENTS;
         Result      : Godot.Variant_Type := Godot.TYPE_NIL;
         Defaults    : Godot.Variant_Array := Godot.NO_VARIANTS);

      --  Static methods, as static func in GDScript: called on the class (AdaPlayer.make ()), with no object.
      procedure Add_Static_Method
        (Method_Name : Standard.String;
         Call        : not null Godot.Callables.Procedure_Access;
         Arguments   : Godot.Signals.Argument_List := Godot.Signals.NO_ARGUMENTS;
         Defaults    : Godot.Variant_Array := Godot.NO_VARIANTS);

      procedure Add_Static_Method
        (Method_Name : Standard.String;
         Call        : not null Godot.Callables.Function_Access;
         Arguments   : Godot.Signals.Argument_List := Godot.Signals.NO_ARGUMENTS;
         Result      : Godot.Variant_Type := Godot.TYPE_NIL;
         Defaults    : Godot.Variant_Array := Godot.NO_VARIANTS);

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

      --  Typed methods, properties and signals: Ada values instead of Variants, named once, where you
      --  instantiate. Instantiate at library level, before Register runs (as the package elaborates):
      --  Register adds every one to the class, in the order they were instantiated. Nothing else need name
      --  the instance: with Unreferenced says so, and keeps GNAT from warning that it is not referenced.
      --
      --     function Jump (Self : in out Player; Height : Long_Float) return Boolean;
      --     package Jump_Method is new Player_Class.Function_1
      --       (Long_Float, Boolean, Jump, "jump", "height") with Unreferenced;
      --     function Speed (Self : Player) return Long_Float is (Self.Speed);
      --     procedure Set_Speed (Self : in out Player; Value : Long_Float);
      --     package Speed_Property is new Player_Class.Property
      --       (Long_Float, Speed, Set_Speed, "speed") with Unreferenced;
      --     package Landed is new Player_Class.Signal_1 (Long_Float, "landed", "speed");
      --     ...  Landed.Emit (Self, 3.5);
      --
      --  Each Ada type needs From_Variant, To_Variant and Kind_Of (its Variant_Type), which default to the ones
      --  visible where you instantiate: Godot has them for Boolean, Long_Long_Integer, Long_Float, String,
      --  Variant (any value) and every built-in; instantiate Godot.Object_Values for an engine class.
      --  More than 4 arguments, defaults and static methods take Add_Method and its kin.

      --  The property Property_Name, read by Get and written by Set, as @export does in GDScript; Hint and
      --  Hint_String refine how the editor edits it (PROPERTY_HINT_RANGE with "0,100,1").
      generic
         type Value (<>) is private;
         with function Get (Self : Extended) return Value;
         with procedure Set (Self : in out Extended; Item : Value);
         Property_Name : Standard.String;
         Hint          : Godot.Global_Scope.PropertyHint := Godot.Global_Scope.PROPERTY_HINT_NONE;
         Hint_String   : Standard.String := "";
         Usage         : Godot.Global_Scope.PropertyUsageFlags := Godot.Global_Scope.PROPERTY_USAGE_DEFAULT;
         with function To_Variant (Item : Value) return Godot.Variant is <>;
         with function From_Variant (Item : Godot.Variant) return Value is <>;
         with function Kind_Of (Item : access Value) return Godot.Variant_Type is <>;
      package Property is
      private
         procedure Add_To_Class;
      end Property;

      --  The property Property_Name, read by Get, shown read-only in the inspector, as @export does in GDScript; Hint
      --  and
      --  Hint_String refine how the editor edits it (PROPERTY_HINT_RANGE with "0,100,1").
      generic
         type Value (<>) is private;
         with function Get (Self : Extended) return Value;
         Property_Name : Standard.String;
         Hint          : Godot.Global_Scope.PropertyHint := Godot.Global_Scope.PROPERTY_HINT_NONE;
         Hint_String   : Standard.String := "";
         Usage         : Godot.Global_Scope.PropertyUsageFlags :=
           Godot.Global_Scope."or" (Godot.Global_Scope.PROPERTY_USAGE_EDITOR,
           Godot.Global_Scope.PROPERTY_USAGE_READ_ONLY);
         with function To_Variant (Item : Value) return Godot.Variant is <>;
         with function Kind_Of (Item : access Value) return Godot.Variant_Type is <>;
      package Read_Only_Property is
      private
         procedure Add_To_Class;
      end Read_Only_Property;

      generic
         type Result_Type (<>) is private;
         with function Call (Self : in out Extended) return Result_Type;
         Method_Name : Standard.String;
         with function To_Variant (Item : Result_Type) return Godot.Variant is <>;
         with function Kind_Of (Item : access Result_Type) return Godot.Variant_Type is <>;
      package Function_0 is
      private
         procedure Add_To_Class;
      end Function_0;

      generic
         type Argument_1 (<>) is private;
         type Result_Type (<>) is private;
         with function Call (Self : in out Extended; Item_1 : Argument_1) return Result_Type;
         Method_Name : Standard.String;
         Name_1 : Standard.String := "arg_1";
         with function From_Variant (Item : Godot.Variant) return Argument_1 is <>;
         with function Kind_Of (Item : access Argument_1) return Godot.Variant_Type is <>;
         with function To_Variant (Item : Result_Type) return Godot.Variant is <>;
         with function Kind_Of (Item : access Result_Type) return Godot.Variant_Type is <>;
      package Function_1 is
      private
         procedure Add_To_Class;
      end Function_1;

      generic
         type Argument_1 (<>) is private;
         type Argument_2 (<>) is private;
         type Result_Type (<>) is private;
         with function Call (Self : in out Extended; Item_1 : Argument_1; Item_2 : Argument_2) return Result_Type;
         Method_Name : Standard.String;
         Name_1 : Standard.String := "arg_1";
         Name_2 : Standard.String := "arg_2";
         with function From_Variant (Item : Godot.Variant) return Argument_1 is <>;
         with function Kind_Of (Item : access Argument_1) return Godot.Variant_Type is <>;
         with function From_Variant (Item : Godot.Variant) return Argument_2 is <>;
         with function Kind_Of (Item : access Argument_2) return Godot.Variant_Type is <>;
         with function To_Variant (Item : Result_Type) return Godot.Variant is <>;
         with function Kind_Of (Item : access Result_Type) return Godot.Variant_Type is <>;
      package Function_2 is
      private
         procedure Add_To_Class;
      end Function_2;

      generic
         type Argument_1 (<>) is private;
         type Argument_2 (<>) is private;
         type Argument_3 (<>) is private;
         type Result_Type (<>) is private;
         with function Call
           (Self : in out Extended; Item_1 : Argument_1; Item_2 : Argument_2; Item_3 : Argument_3) return Result_Type;
         Method_Name : Standard.String;
         Name_1 : Standard.String := "arg_1";
         Name_2 : Standard.String := "arg_2";
         Name_3 : Standard.String := "arg_3";
         with function From_Variant (Item : Godot.Variant) return Argument_1 is <>;
         with function Kind_Of (Item : access Argument_1) return Godot.Variant_Type is <>;
         with function From_Variant (Item : Godot.Variant) return Argument_2 is <>;
         with function Kind_Of (Item : access Argument_2) return Godot.Variant_Type is <>;
         with function From_Variant (Item : Godot.Variant) return Argument_3 is <>;
         with function Kind_Of (Item : access Argument_3) return Godot.Variant_Type is <>;
         with function To_Variant (Item : Result_Type) return Godot.Variant is <>;
         with function Kind_Of (Item : access Result_Type) return Godot.Variant_Type is <>;
      package Function_3 is
      private
         procedure Add_To_Class;
      end Function_3;

      generic
         type Argument_1 (<>) is private;
         type Argument_2 (<>) is private;
         type Argument_3 (<>) is private;
         type Argument_4 (<>) is private;
         type Result_Type (<>) is private;
         with function Call
           (Self :
             in out Extended; Item_1 :
             Argument_1; Item_2 : Argument_2; Item_3 : Argument_3; Item_4 : Argument_4) return Result_Type;
         Method_Name : Standard.String;
         Name_1 : Standard.String := "arg_1";
         Name_2 : Standard.String := "arg_2";
         Name_3 : Standard.String := "arg_3";
         Name_4 : Standard.String := "arg_4";
         with function From_Variant (Item : Godot.Variant) return Argument_1 is <>;
         with function Kind_Of (Item : access Argument_1) return Godot.Variant_Type is <>;
         with function From_Variant (Item : Godot.Variant) return Argument_2 is <>;
         with function Kind_Of (Item : access Argument_2) return Godot.Variant_Type is <>;
         with function From_Variant (Item : Godot.Variant) return Argument_3 is <>;
         with function Kind_Of (Item : access Argument_3) return Godot.Variant_Type is <>;
         with function From_Variant (Item : Godot.Variant) return Argument_4 is <>;
         with function Kind_Of (Item : access Argument_4) return Godot.Variant_Type is <>;
         with function To_Variant (Item : Result_Type) return Godot.Variant is <>;
         with function Kind_Of (Item : access Result_Type) return Godot.Variant_Type is <>;
      package Function_4 is
      private
         procedure Add_To_Class;
      end Function_4;

      generic
         with procedure Call (Self : in out Extended);
         Method_Name : Standard.String;
      package Procedure_0 is
      private
         procedure Add_To_Class;
      end Procedure_0;

      generic
         type Argument_1 (<>) is private;
         with procedure Call (Self : in out Extended; Item_1 : Argument_1);
         Method_Name : Standard.String;
         Name_1 : Standard.String := "arg_1";
         with function From_Variant (Item : Godot.Variant) return Argument_1 is <>;
         with function Kind_Of (Item : access Argument_1) return Godot.Variant_Type is <>;
      package Procedure_1 is
      private
         procedure Add_To_Class;
      end Procedure_1;

      generic
         type Argument_1 (<>) is private;
         type Argument_2 (<>) is private;
         with procedure Call (Self : in out Extended; Item_1 : Argument_1; Item_2 : Argument_2);
         Method_Name : Standard.String;
         Name_1 : Standard.String := "arg_1";
         Name_2 : Standard.String := "arg_2";
         with function From_Variant (Item : Godot.Variant) return Argument_1 is <>;
         with function Kind_Of (Item : access Argument_1) return Godot.Variant_Type is <>;
         with function From_Variant (Item : Godot.Variant) return Argument_2 is <>;
         with function Kind_Of (Item : access Argument_2) return Godot.Variant_Type is <>;
      package Procedure_2 is
      private
         procedure Add_To_Class;
      end Procedure_2;

      generic
         type Argument_1 (<>) is private;
         type Argument_2 (<>) is private;
         type Argument_3 (<>) is private;
         with procedure Call (Self : in out Extended; Item_1 : Argument_1; Item_2 : Argument_2; Item_3 : Argument_3);
         Method_Name : Standard.String;
         Name_1 : Standard.String := "arg_1";
         Name_2 : Standard.String := "arg_2";
         Name_3 : Standard.String := "arg_3";
         with function From_Variant (Item : Godot.Variant) return Argument_1 is <>;
         with function Kind_Of (Item : access Argument_1) return Godot.Variant_Type is <>;
         with function From_Variant (Item : Godot.Variant) return Argument_2 is <>;
         with function Kind_Of (Item : access Argument_2) return Godot.Variant_Type is <>;
         with function From_Variant (Item : Godot.Variant) return Argument_3 is <>;
         with function Kind_Of (Item : access Argument_3) return Godot.Variant_Type is <>;
      package Procedure_3 is
      private
         procedure Add_To_Class;
      end Procedure_3;

      generic
         type Argument_1 (<>) is private;
         type Argument_2 (<>) is private;
         type Argument_3 (<>) is private;
         type Argument_4 (<>) is private;
         with procedure Call
           (Self : in out Extended; Item_1 : Argument_1; Item_2 : Argument_2; Item_3 : Argument_3; Item_4 : Argument_4);
         Method_Name : Standard.String;
         Name_1 : Standard.String := "arg_1";
         Name_2 : Standard.String := "arg_2";
         Name_3 : Standard.String := "arg_3";
         Name_4 : Standard.String := "arg_4";
         with function From_Variant (Item : Godot.Variant) return Argument_1 is <>;
         with function Kind_Of (Item : access Argument_1) return Godot.Variant_Type is <>;
         with function From_Variant (Item : Godot.Variant) return Argument_2 is <>;
         with function Kind_Of (Item : access Argument_2) return Godot.Variant_Type is <>;
         with function From_Variant (Item : Godot.Variant) return Argument_3 is <>;
         with function Kind_Of (Item : access Argument_3) return Godot.Variant_Type is <>;
         with function From_Variant (Item : Godot.Variant) return Argument_4 is <>;
         with function Kind_Of (Item : access Argument_4) return Godot.Variant_Type is <>;
      package Procedure_4 is
      private
         procedure Add_To_Class;
      end Procedure_4;

      --  A signal of the class, as the signal keyword in GDScript. Emit raises Godot_Error if Godot
      --  refuses it (connecting and emitting is Godot.Object's Connect and so on).

      generic
         Signal_Name : Standard.String;
      package Signal_0 is
         procedure Emit (Self : Extended);
      private
         procedure Add_To_Class;
      end Signal_0;

      generic
         type Argument_1 (<>) is private;
         Signal_Name : Standard.String;
         Name_1 : Standard.String := "arg_1";
         with function To_Variant (Item : Argument_1) return Godot.Variant is <>;
         with function Kind_Of (Item : access Argument_1) return Godot.Variant_Type is <>;
      package Signal_1 is
         procedure Emit (Self : Extended; Item_1 : Argument_1);
      private
         procedure Add_To_Class;
      end Signal_1;

      generic
         type Argument_1 (<>) is private;
         type Argument_2 (<>) is private;
         Signal_Name : Standard.String;
         Name_1 : Standard.String := "arg_1";
         Name_2 : Standard.String := "arg_2";
         with function To_Variant (Item : Argument_1) return Godot.Variant is <>;
         with function Kind_Of (Item : access Argument_1) return Godot.Variant_Type is <>;
         with function To_Variant (Item : Argument_2) return Godot.Variant is <>;
         with function Kind_Of (Item : access Argument_2) return Godot.Variant_Type is <>;
      package Signal_2 is
         procedure Emit (Self : Extended; Item_1 : Argument_1; Item_2 : Argument_2);
      private
         procedure Add_To_Class;
      end Signal_2;

      generic
         type Argument_1 (<>) is private;
         type Argument_2 (<>) is private;
         type Argument_3 (<>) is private;
         Signal_Name : Standard.String;
         Name_1 : Standard.String := "arg_1";
         Name_2 : Standard.String := "arg_2";
         Name_3 : Standard.String := "arg_3";
         with function To_Variant (Item : Argument_1) return Godot.Variant is <>;
         with function Kind_Of (Item : access Argument_1) return Godot.Variant_Type is <>;
         with function To_Variant (Item : Argument_2) return Godot.Variant is <>;
         with function Kind_Of (Item : access Argument_2) return Godot.Variant_Type is <>;
         with function To_Variant (Item : Argument_3) return Godot.Variant is <>;
         with function Kind_Of (Item : access Argument_3) return Godot.Variant_Type is <>;
      package Signal_3 is
         procedure Emit (Self : Extended; Item_1 : Argument_1; Item_2 : Argument_2; Item_3 : Argument_3);
      private
         procedure Add_To_Class;
      end Signal_3;

      generic
         type Argument_1 (<>) is private;
         type Argument_2 (<>) is private;
         type Argument_3 (<>) is private;
         type Argument_4 (<>) is private;
         Signal_Name : Standard.String;
         Name_1 : Standard.String := "arg_1";
         Name_2 : Standard.String := "arg_2";
         Name_3 : Standard.String := "arg_3";
         Name_4 : Standard.String := "arg_4";
         with function To_Variant (Item : Argument_1) return Godot.Variant is <>;
         with function Kind_Of (Item : access Argument_1) return Godot.Variant_Type is <>;
         with function To_Variant (Item : Argument_2) return Godot.Variant is <>;
         with function Kind_Of (Item : access Argument_2) return Godot.Variant_Type is <>;
         with function To_Variant (Item : Argument_3) return Godot.Variant is <>;
         with function Kind_Of (Item : access Argument_3) return Godot.Variant_Type is <>;
         with function To_Variant (Item : Argument_4) return Godot.Variant is <>;
         with function Kind_Of (Item : access Argument_4) return Godot.Variant_Type is <>;
      package Signal_4 is
         procedure Emit
           (Self : Extended; Item_1 : Argument_1; Item_2 : Argument_2; Item_3 : Argument_3; Item_4 : Argument_4);
      private
         procedure Add_To_Class;
      end Signal_4;
   end Extension;

private

   --  Tell the runtime about this class, as the package elaborates.
   procedure Register;

end Godot.RigidBody2D;
