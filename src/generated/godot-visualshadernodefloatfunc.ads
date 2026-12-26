--  GENERATED from extension_api.json by tools/generate.py. DO NOT EDIT.
--  Regenerate with: make generate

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
   --  Instantiate at library level, and call Register when your library initializes at the Scene level.
   --  Runs_In_Editor: run the class's code in the editor too, as GDScript's @tool does.
   generic
      type Extended is new Godot.VisualShaderNodeFloatFunc.VisualShaderNodeFloatFunc with private;
      Name : Standard.String;
      Runs_In_Editor : Boolean := False;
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

      --  The Ada object of Item, or null if Item is not an instance of this class.
      function Get (Item : Godot.Wrapper'Class) return access Extended;

   end Extension;

private

   --  Tell the runtime about this class, as the package elaborates.
   procedure Register;

end Godot.VisualShaderNodeFloatFunc;
