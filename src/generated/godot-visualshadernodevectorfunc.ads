--  GENERATED from extension_api.json by tools/generate.py. DO NOT EDIT.
--  Regenerate with: make generate

with Godot.Callables;
with Godot.Classes;
with Godot.Global_Scope;
with Godot.Signals;
with Godot.VisualShaderNodeVectorBase;

package Godot.VisualShaderNodeVectorFunc is

   type VisualShaderNodeVectorFunc is new Godot.VisualShaderNodeVectorBase.VisualShaderNodeVectorBase with null record;

   type Function_Kind is
     (FUNC_NORMALIZE,
      FUNC_SATURATE,
      FUNC_NEGATE,
      FUNC_RECIPROCAL,
      FUNC_ABS,
      FUNC_ACOS,
      FUNC_ACOSH,
      FUNC_ASIN,
      FUNC_ASINH,
      FUNC_ATAN,
      FUNC_ATANH,
      FUNC_CEIL,
      FUNC_COS,
      FUNC_COSH,
      FUNC_DEGREES,
      FUNC_EXP,
      FUNC_EXP2,
      FUNC_FLOOR,
      FUNC_FRACT,
      FUNC_INVERSE_SQRT,
      FUNC_LOG,
      FUNC_LOG2,
      FUNC_RADIANS,
      FUNC_ROUND,
      FUNC_ROUNDEVEN,
      FUNC_SIGN,
      FUNC_SIN,
      FUNC_SINH,
      FUNC_SQRT,
      FUNC_TAN,
      FUNC_TANH,
      FUNC_TRUNC,
      FUNC_ONEMINUS,
      FUNC_MAX);
   for Function_Kind use
     (FUNC_NORMALIZE => 0,
      FUNC_SATURATE => 1,
      FUNC_NEGATE => 2,
      FUNC_RECIPROCAL => 3,
      FUNC_ABS => 4,
      FUNC_ACOS => 5,
      FUNC_ACOSH => 6,
      FUNC_ASIN => 7,
      FUNC_ASINH => 8,
      FUNC_ATAN => 9,
      FUNC_ATANH => 10,
      FUNC_CEIL => 11,
      FUNC_COS => 12,
      FUNC_COSH => 13,
      FUNC_DEGREES => 14,
      FUNC_EXP => 15,
      FUNC_EXP2 => 16,
      FUNC_FLOOR => 17,
      FUNC_FRACT => 18,
      FUNC_INVERSE_SQRT => 19,
      FUNC_LOG => 20,
      FUNC_LOG2 => 21,
      FUNC_RADIANS => 22,
      FUNC_ROUND => 23,
      FUNC_ROUNDEVEN => 24,
      FUNC_SIGN => 25,
      FUNC_SIN => 26,
      FUNC_SINH => 27,
      FUNC_SQRT => 28,
      FUNC_TAN => 29,
      FUNC_TANH => 30,
      FUNC_TRUNC => 31,
      FUNC_ONEMINUS => 32,
      FUNC_MAX => 33);
   for Function_Kind'Size use 64;

   --  A new VisualShaderNodeVectorFunc, like VisualShaderNodeVectorFunc.new () in GDScript.
   function Create return VisualShaderNodeVectorFunc'Class;

   procedure Set_Function
     (Self : Godot.VisualShaderNodeVectorFunc.VisualShaderNodeVectorFunc;
      Func : Godot.VisualShaderNodeVectorFunc.Function_Kind);

   function Get_Function
     (Self : Godot.VisualShaderNodeVectorFunc.VisualShaderNodeVectorFunc)
     return Godot.VisualShaderNodeVectorFunc.Function_Kind;

   --  Make Extended, an Ada type derived from VisualShaderNodeVectorFunc, a new Godot class named Name. Give the
   --  procedures that override Godot's virtual methods (Ready => My_Ready'Access...); leave out the others.
   --  Instantiate at library level, and call Register when your library initializes at the Scene level (on the
   --  main thread).
   --  Runs_In_Editor: run the class's code in the editor too, as GDScript's @tool does.
   generic
      type Extended is new Godot.VisualShaderNodeVectorFunc.VisualShaderNodeVectorFunc with private;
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

      package Shared is new Godot.Classes (Extended, Name, "VisualShaderNodeVectorFunc", Runs_In_Editor, Notification);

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
      generic package Property renames Shared.Property;
      generic package Read_Only_Property renames Shared.Read_Only_Property;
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

   end Extension;

private

   --  Tell the runtime about this class, as the package elaborates.
   procedure Register;

end Godot.VisualShaderNodeVectorFunc;
