--  GENERATED from extension_api.json by tools/generate.py. DO NOT EDIT.
--  Regenerate with: make generate

with Godot.Global_Scope;
with Godot.Signals;
with Godot.VisualShaderNode;

package Godot.VisualShaderNodeFloatFunc is

   type VisualShaderNodeFloatFunc is new Godot.VisualShaderNode.VisualShaderNode with null record;

   type Function_Kind is
     (FUNC_SIN,
      FUNC_COS,
      FUNC_TAN,
      FUNC_ASIN,
      FUNC_ACOS,
      FUNC_ATAN,
      FUNC_SINH,
      FUNC_COSH,
      FUNC_TANH,
      FUNC_LOG,
      FUNC_EXP,
      FUNC_SQRT,
      FUNC_ABS,
      FUNC_SIGN,
      FUNC_FLOOR,
      FUNC_ROUND,
      FUNC_CEIL,
      FUNC_FRACT,
      FUNC_SATURATE,
      FUNC_NEGATE,
      FUNC_ACOSH,
      FUNC_ASINH,
      FUNC_ATANH,
      FUNC_DEGREES,
      FUNC_EXP2,
      FUNC_INVERSE_SQRT,
      FUNC_LOG2,
      FUNC_RADIANS,
      FUNC_RECIPROCAL,
      FUNC_ROUNDEVEN,
      FUNC_TRUNC,
      FUNC_ONEMINUS,
      FUNC_MAX);
   for Function_Kind use
     (FUNC_SIN => 0,
      FUNC_COS => 1,
      FUNC_TAN => 2,
      FUNC_ASIN => 3,
      FUNC_ACOS => 4,
      FUNC_ATAN => 5,
      FUNC_SINH => 6,
      FUNC_COSH => 7,
      FUNC_TANH => 8,
      FUNC_LOG => 9,
      FUNC_EXP => 10,
      FUNC_SQRT => 11,
      FUNC_ABS => 12,
      FUNC_SIGN => 13,
      FUNC_FLOOR => 14,
      FUNC_ROUND => 15,
      FUNC_CEIL => 16,
      FUNC_FRACT => 17,
      FUNC_SATURATE => 18,
      FUNC_NEGATE => 19,
      FUNC_ACOSH => 20,
      FUNC_ASINH => 21,
      FUNC_ATANH => 22,
      FUNC_DEGREES => 23,
      FUNC_EXP2 => 24,
      FUNC_INVERSE_SQRT => 25,
      FUNC_LOG2 => 26,
      FUNC_RADIANS => 27,
      FUNC_RECIPROCAL => 28,
      FUNC_ROUNDEVEN => 29,
      FUNC_TRUNC => 30,
      FUNC_ONEMINUS => 31,
      FUNC_MAX => 32);
   for Function_Kind'Size use 64;

   --  A new VisualShaderNodeFloatFunc, like VisualShaderNodeFloatFunc.new () in GDScript.
   function Create return VisualShaderNodeFloatFunc'Class;

   procedure Set_Function
     (Self : Godot.VisualShaderNodeFloatFunc.VisualShaderNodeFloatFunc;
      Func : Godot.VisualShaderNodeFloatFunc.Function_Kind);

   function Get_Function
     (Self : Godot.VisualShaderNodeFloatFunc.VisualShaderNodeFloatFunc)
     return Godot.VisualShaderNodeFloatFunc.Function_Kind;

   --  Make Extended, an Ada type derived from VisualShaderNodeFloatFunc, a new Godot class named Name. Give the
   --  procedures that override Godot's virtual methods (Ready => My_Ready'Access...); leave out the others.
   --  Instantiate at library level, and call Register when your library initializes at the Scene level (on the
   --  main thread).
   --  Runs_In_Editor: run the class's code in the editor too, as GDScript's @tool does.
   generic
      type Extended is new Godot.VisualShaderNodeFloatFunc.VisualShaderNodeFloatFunc with private;
      Name : Standard.String;
      Runs_In_Editor : Boolean := False;
      --  Every notification the object receives, as _notification in GDScript: What is one of the
      --  NOTIFICATION_ constants of this class and its ancestors, such as NOTIFICATION_READY.
      Notification : access procedure (Self : in out Extended; What : Integer) := null;
      Setup_Local_To_Scene :
        access procedure
          (Self : in out Extended) := null;
      Get_Rid :
        access function
          (Self : in out Extended)
          return Godot.RID := null;
      Reset_State :
        access procedure
          (Self : in out Extended) := null;
      Set_Path_Cache :
        access procedure
          (Self : in out Extended;
           Path : Godot.GString) := null;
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

end Godot.VisualShaderNodeFloatFunc;
