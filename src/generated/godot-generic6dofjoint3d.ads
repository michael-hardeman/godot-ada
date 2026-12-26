--  GENERATED from extension_api.json by tools/generate.py. DO NOT EDIT.
--  Regenerate with: make generate

with Godot.Callables;
with Godot.Global_Scope;
with Godot.Joint3D;
with Godot.Signals;
limited with Godot.InputEvent;

package Godot.Generic6DOFJoint3D is

   type Generic6DOFJoint3D is new Godot.Joint3D.Joint3D with null record;

   type Param is
     (PARAM_LINEAR_LOWER_LIMIT,
      PARAM_LINEAR_UPPER_LIMIT,
      PARAM_LINEAR_LIMIT_SOFTNESS,
      PARAM_LINEAR_RESTITUTION,
      PARAM_LINEAR_DAMPING,
      PARAM_LINEAR_MOTOR_TARGET_VELOCITY,
      PARAM_LINEAR_MOTOR_FORCE_LIMIT,
      PARAM_LINEAR_SPRING_STIFFNESS,
      PARAM_LINEAR_SPRING_DAMPING,
      PARAM_LINEAR_SPRING_EQUILIBRIUM_POINT,
      PARAM_ANGULAR_LOWER_LIMIT,
      PARAM_ANGULAR_UPPER_LIMIT,
      PARAM_ANGULAR_LIMIT_SOFTNESS,
      PARAM_ANGULAR_DAMPING,
      PARAM_ANGULAR_RESTITUTION,
      PARAM_ANGULAR_FORCE_LIMIT,
      PARAM_ANGULAR_ERP,
      PARAM_ANGULAR_MOTOR_TARGET_VELOCITY,
      PARAM_ANGULAR_MOTOR_FORCE_LIMIT,
      PARAM_ANGULAR_SPRING_STIFFNESS,
      PARAM_ANGULAR_SPRING_DAMPING,
      PARAM_ANGULAR_SPRING_EQUILIBRIUM_POINT,
      PARAM_LINEAR_DRIVE_FORCE_LIMIT,
      PARAM_ANGULAR_DRIVE_TORQUE_LIMIT,
      PARAM_MAX);
   for Param use
     (PARAM_LINEAR_LOWER_LIMIT => 0,
      PARAM_LINEAR_UPPER_LIMIT => 1,
      PARAM_LINEAR_LIMIT_SOFTNESS => 2,
      PARAM_LINEAR_RESTITUTION => 3,
      PARAM_LINEAR_DAMPING => 4,
      PARAM_LINEAR_MOTOR_TARGET_VELOCITY => 5,
      PARAM_LINEAR_MOTOR_FORCE_LIMIT => 6,
      PARAM_LINEAR_SPRING_STIFFNESS => 7,
      PARAM_LINEAR_SPRING_DAMPING => 8,
      PARAM_LINEAR_SPRING_EQUILIBRIUM_POINT => 9,
      PARAM_ANGULAR_LOWER_LIMIT => 10,
      PARAM_ANGULAR_UPPER_LIMIT => 11,
      PARAM_ANGULAR_LIMIT_SOFTNESS => 12,
      PARAM_ANGULAR_DAMPING => 13,
      PARAM_ANGULAR_RESTITUTION => 14,
      PARAM_ANGULAR_FORCE_LIMIT => 15,
      PARAM_ANGULAR_ERP => 16,
      PARAM_ANGULAR_MOTOR_TARGET_VELOCITY => 17,
      PARAM_ANGULAR_MOTOR_FORCE_LIMIT => 18,
      PARAM_ANGULAR_SPRING_STIFFNESS => 19,
      PARAM_ANGULAR_SPRING_DAMPING => 20,
      PARAM_ANGULAR_SPRING_EQUILIBRIUM_POINT => 21,
      PARAM_LINEAR_DRIVE_FORCE_LIMIT => 22,
      PARAM_ANGULAR_DRIVE_TORQUE_LIMIT => 23,
      PARAM_MAX => 24);
   for Param'Size use 64;

   type Flag is
     (FLAG_ENABLE_LINEAR_LIMIT,
      FLAG_ENABLE_ANGULAR_LIMIT,
      FLAG_ENABLE_ANGULAR_SPRING,
      FLAG_ENABLE_LINEAR_SPRING,
      FLAG_ENABLE_ANGULAR_MOTOR,
      FLAG_ENABLE_LINEAR_MOTOR,
      FLAG_MAX);
   for Flag use
     (FLAG_ENABLE_LINEAR_LIMIT => 0,
      FLAG_ENABLE_ANGULAR_LIMIT => 1,
      FLAG_ENABLE_ANGULAR_SPRING => 2,
      FLAG_ENABLE_LINEAR_SPRING => 3,
      FLAG_ENABLE_ANGULAR_MOTOR => 4,
      FLAG_ENABLE_LINEAR_MOTOR => 5,
      FLAG_MAX => 6);
   for Flag'Size use 64;
   FLAG_ENABLE_MOTOR : constant Flag := FLAG_ENABLE_ANGULAR_MOTOR;

   --  A new Generic6DOFJoint3D, like Generic6DOFJoint3D.new () in GDScript.
   function Create return Generic6DOFJoint3D'Class;

   procedure Set_Param_X
     (Self        : Godot.Generic6DOFJoint3D.Generic6DOFJoint3D;
      Param_Value : Godot.Generic6DOFJoint3D.Param;
      Value       : Float);

   function Get_Param_X
     (Self        : Godot.Generic6DOFJoint3D.Generic6DOFJoint3D;
      Param_Value : Godot.Generic6DOFJoint3D.Param) return Float;

   procedure Set_Param_Y
     (Self        : Godot.Generic6DOFJoint3D.Generic6DOFJoint3D;
      Param_Value : Godot.Generic6DOFJoint3D.Param;
      Value       : Float);

   function Get_Param_Y
     (Self        : Godot.Generic6DOFJoint3D.Generic6DOFJoint3D;
      Param_Value : Godot.Generic6DOFJoint3D.Param) return Float;

   procedure Set_Param_Z
     (Self        : Godot.Generic6DOFJoint3D.Generic6DOFJoint3D;
      Param_Value : Godot.Generic6DOFJoint3D.Param;
      Value       : Float);

   function Get_Param_Z
     (Self        : Godot.Generic6DOFJoint3D.Generic6DOFJoint3D;
      Param_Value : Godot.Generic6DOFJoint3D.Param) return Float;

   procedure Set_Flag_X
     (Self       : Godot.Generic6DOFJoint3D.Generic6DOFJoint3D;
      Flag_Value : Godot.Generic6DOFJoint3D.Flag;
      Value      : Boolean);

   function Get_Flag_X
     (Self       : Godot.Generic6DOFJoint3D.Generic6DOFJoint3D;
      Flag_Value : Godot.Generic6DOFJoint3D.Flag) return Boolean;

   procedure Set_Flag_Y
     (Self       : Godot.Generic6DOFJoint3D.Generic6DOFJoint3D;
      Flag_Value : Godot.Generic6DOFJoint3D.Flag;
      Value      : Boolean);

   function Get_Flag_Y
     (Self       : Godot.Generic6DOFJoint3D.Generic6DOFJoint3D;
      Flag_Value : Godot.Generic6DOFJoint3D.Flag) return Boolean;

   procedure Set_Flag_Z
     (Self       : Godot.Generic6DOFJoint3D.Generic6DOFJoint3D;
      Flag_Value : Godot.Generic6DOFJoint3D.Flag;
      Value      : Boolean);

   function Get_Flag_Z
     (Self       : Godot.Generic6DOFJoint3D.Generic6DOFJoint3D;
      Flag_Value : Godot.Generic6DOFJoint3D.Flag) return Boolean;

   procedure Set_Angular_Target_Rotation
     (Self            : Godot.Generic6DOFJoint3D.Generic6DOFJoint3D;
      Target_Rotation : Godot.Quaternion);

   function Get_Angular_Target_Rotation (Self : Godot.Generic6DOFJoint3D.Generic6DOFJoint3D) return Godot.Quaternion;

   function Has_Target_Rotation (Self : Godot.Generic6DOFJoint3D.Generic6DOFJoint3D) return Boolean;

   procedure Clear_Angular_Target_Rotation (Self : Godot.Generic6DOFJoint3D.Generic6DOFJoint3D);

   --  Make Extended, an Ada type derived from Generic6DOFJoint3D, a new Godot class named Name. Give the
   --  procedures that override Godot's virtual methods (Ready => My_Ready'Access...); leave out the others.
   --  Instantiate at library level, and call Register when your library initializes at the Scene level (on the
   --  main thread).
   --  Runs_In_Editor: run the class's code in the editor too, as GDScript's @tool does.
   generic
      type Extended is new Godot.Generic6DOFJoint3D.Generic6DOFJoint3D with private;
      Name : Standard.String;
      Runs_In_Editor : Boolean := False;
      --  Every notification the object receives, as _notification in GDScript: What is one of the
      --  NOTIFICATION_ constants of this class and its ancestors, such as NOTIFICATION_READY.
      Notification : access procedure (Self : in out Extended; What : Integer) := null;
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

      --  Typed forms of Add_Property and Add_Method, for Ada values instead of Variants. A Value, Argument_N
      --  or Result_Type needs To_Variant and From_Variant, which default to the ones visible where you
      --  instantiate (Godot has them for Boolean, Long_Long_Integer, Long_Float, String, Wrapper'Class and
      --  the built-ins); Kind, Kind_N and Result_Kind are their Variant_Type. Instantiate at library level:
      --
      --     function Speed (Self : Player) return Long_Float is (Self.Speed);
      --     procedure Set_Speed (Self : in out Player; Value : Long_Float);
      --     package Speed_Property is new Player_Class.Typed_Property
      --       (Long_Float, TYPE_FLOAT, Speed, Set_Speed);
      --     function Jump (Self : in out Player; Height : Long_Float) return Boolean;
      --     package Jump_Method is new Player_Class.Function_1
      --       (Long_Float, TYPE_FLOAT, Boolean, TYPE_BOOL, Jump);
      --     ...  after Register: Speed_Property.Add ("speed"); Jump_Method.Add ("jump", "height");
      --
      --  More arguments, defaults and static methods take the Variant forms.
      generic
         type Value (<>) is private;
         Kind : Godot.Variant_Type;
         with function Get (Self : Extended) return Value;
         with procedure Set (Self : in out Extended; Item : Value);
         with function To_Variant (Item : Value) return Godot.Variant is <>;
         with function From_Variant (Item : Godot.Variant) return Value is <>;
      package Typed_Property is
         procedure Add
           (Property    : Standard.String;
            Hint        : Godot.Global_Scope.PropertyHint := Godot.Global_Scope.PROPERTY_HINT_NONE;
            Hint_String : Standard.String := "";
            Usage       : Godot.Global_Scope.PropertyUsageFlags := Godot.Global_Scope.PROPERTY_USAGE_DEFAULT);
      end Typed_Property;

      generic
         type Result_Type (<>) is private;
         Result_Kind : Godot.Variant_Type;
         with function Call (Self : in out Extended) return Result_Type;
         with function To_Variant (Item : Result_Type) return Godot.Variant is <>;
      package Function_0 is
         procedure Add (Method_Name : Standard.String);
      end Function_0;

      generic
         type Argument_1 (<>) is private;
         Kind_1 : Godot.Variant_Type;
         type Result_Type (<>) is private;
         Result_Kind : Godot.Variant_Type;
         with function Call (Self : in out Extended; Item_1 : Argument_1) return Result_Type;
         with function From_Variant (Item : Godot.Variant) return Argument_1 is <>;
         with function To_Variant (Item : Result_Type) return Godot.Variant is <>;
      package Function_1 is
         procedure Add (Method_Name : Standard.String; Name_1 : Standard.String := "arg_1");
      end Function_1;

      generic
         type Argument_1 (<>) is private;
         Kind_1 : Godot.Variant_Type;
         type Argument_2 (<>) is private;
         Kind_2 : Godot.Variant_Type;
         type Result_Type (<>) is private;
         Result_Kind : Godot.Variant_Type;
         with function Call (Self : in out Extended; Item_1 : Argument_1; Item_2 : Argument_2) return Result_Type;
         with function From_Variant (Item : Godot.Variant) return Argument_1 is <>;
         with function From_Variant (Item : Godot.Variant) return Argument_2 is <>;
         with function To_Variant (Item : Result_Type) return Godot.Variant is <>;
      package Function_2 is
         procedure Add (Method_Name : Standard.String; Name_1 : Standard.String := "arg_1"; Name_2 : Standard.String :=
           "arg_2");
      end Function_2;

      generic
         with procedure Call (Self : in out Extended);
      package Procedure_0 is
         procedure Add (Method_Name : Standard.String);
      end Procedure_0;

      generic
         type Argument_1 (<>) is private;
         Kind_1 : Godot.Variant_Type;
         with procedure Call (Self : in out Extended; Item_1 : Argument_1);
         with function From_Variant (Item : Godot.Variant) return Argument_1 is <>;
      package Procedure_1 is
         procedure Add (Method_Name : Standard.String; Name_1 : Standard.String := "arg_1");
      end Procedure_1;

      generic
         type Argument_1 (<>) is private;
         Kind_1 : Godot.Variant_Type;
         type Argument_2 (<>) is private;
         Kind_2 : Godot.Variant_Type;
         with procedure Call (Self : in out Extended; Item_1 : Argument_1; Item_2 : Argument_2);
         with function From_Variant (Item : Godot.Variant) return Argument_1 is <>;
         with function From_Variant (Item : Godot.Variant) return Argument_2 is <>;
      package Procedure_2 is
         procedure Add (Method_Name : Standard.String; Name_1 : Standard.String := "arg_1"; Name_2 : Standard.String :=
           "arg_2");
      end Procedure_2;

   end Extension;

private

   --  Tell the runtime about this class, as the package elaborates.
   procedure Register;

end Godot.Generic6DOFJoint3D;
