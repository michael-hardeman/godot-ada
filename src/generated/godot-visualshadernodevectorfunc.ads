--  GENERATED from extension_api.json by tools/generate.py. DO NOT EDIT.
--  Regenerate with: make generate

with Godot.Callables;
with Godot.Classes;
with Godot.Global_Scope;
with Godot.Properties;
with Godot.Signals;
with Godot.VisualShaderNodeVectorBase;

package Godot.VisualShaderNodeVectorFunc is

   --  A vector function to be used within the visual shader graph.
   --
   --  A visual shader node able to perform different functions using vectors.
   type VisualShaderNodeVectorFunc is new Godot.VisualShaderNodeVectorBase.VisualShaderNodeVectorBase with null record;

   type Function_Kind is
      --  Normalizes the vector so that it has a length of 1 but points in the same direction.
     (FUNC_NORMALIZE,
      --  Clamps the value between 0.0 and 1.0.
      FUNC_SATURATE,
      --  Returns the opposite value of the parameter.
      FUNC_NEGATE,
      --  Returns 1/vector.
      FUNC_RECIPROCAL,
      --  Returns the absolute value of the parameter.
      FUNC_ABS,
      --  Returns the arc-cosine of the parameter.
      FUNC_ACOS,
      --  Returns the inverse hyperbolic cosine of the parameter.
      FUNC_ACOSH,
      --  Returns the arc-sine of the parameter.
      FUNC_ASIN,
      --  Returns the inverse hyperbolic sine of the parameter.
      FUNC_ASINH,
      --  Returns the arc-tangent of the parameter.
      FUNC_ATAN,
      --  Returns the inverse hyperbolic tangent of the parameter.
      FUNC_ATANH,
      --  Finds the nearest integer that is greater than or equal to the parameter.
      FUNC_CEIL,
      --  Returns the cosine of the parameter.
      FUNC_COS,
      --  Returns the hyperbolic cosine of the parameter.
      FUNC_COSH,
      --  Converts a quantity in radians to degrees.
      FUNC_DEGREES,
      --  Base-e Exponential.
      FUNC_EXP,
      --  Base-2 Exponential.
      FUNC_EXP2,
      --  Finds the nearest integer less than or equal to the parameter.
      FUNC_FLOOR,
      --  Computes the fractional part of the argument.
      FUNC_FRACT,
      --  Returns the inverse of the square root of the parameter.
      FUNC_INVERSE_SQRT,
      --  Natural logarithm.
      FUNC_LOG,
      --  Base-2 logarithm.
      FUNC_LOG2,
      --  Converts a quantity in degrees to radians.
      FUNC_RADIANS,
      --  Finds the nearest integer to the parameter.
      FUNC_ROUND,
      --  Finds the nearest even integer to the parameter.
      FUNC_ROUNDEVEN,
      --  Extracts the sign of the parameter, i.e. returns -1 if the parameter is negative, 1 if it's positive
      --  and 0 otherwise.
      FUNC_SIGN,
      --  Returns the sine of the parameter.
      FUNC_SIN,
      --  Returns the hyperbolic sine of the parameter.
      FUNC_SINH,
      --  Returns the square root of the parameter.
      FUNC_SQRT,
      --  Returns the tangent of the parameter.
      FUNC_TAN,
      --  Returns the hyperbolic tangent of the parameter.
      FUNC_TANH,
      --  Returns a value equal to the nearest integer to the parameter whose absolute value is not larger
      --  than the absolute value of the parameter.
      FUNC_TRUNC,
      --  Returns 1.0 - vector.
      FUNC_ONEMINUS,
      --  Represents the size of the Function enum.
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

   --  The function to be performed.
   procedure Set_Function
     (Self : Godot.VisualShaderNodeVectorFunc.VisualShaderNodeVectorFunc;
      Func : Godot.VisualShaderNodeVectorFunc.Function_Kind);

   --  The function to be performed.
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
      --  Override this method to customize the newly duplicated resource created from
      --  PackedScene.Instantiate, if the original's resource_local_to_scene is set to true. (Godot's
      --  _setup_local_to_scene; in full: Godot.Resource.Extension)
      Setup_Local_To_Scene :
        access procedure
          (Self : in out Extended) := null;
      --  Override this method to return a custom RID when Get_Rid is called. (Godot's _get_rid; in full:
      --  Godot.Resource.Extension)
      Get_Rid :
        access function
          (Self : in out Extended)
          return Godot.RID := null;
      --  For resources that store state in non-exported properties, such as via Object.Validate_Property or
      --  Object.Get_Property_List, this method must be implemented to clear them. (Godot's _reset_state; in
      --  full: Godot.Resource.Extension)
      Reset_State :
        access procedure
          (Self : in out Extended) := null;
      --  Override this method to execute additional logic after Set_Path_Cache is called on this object.
      --  (Godot's _set_path_cache; in full: Godot.Resource.Extension)
      Set_Path_Cache :
        access procedure
          (Self : in out Extended;
           Path : Godot.GString) := null;
   package Extension is

      package Shared is new Godot.Classes
        (Extended, Name, "VisualShaderNodeVectorFunc", Runs_In_Editor, Notification, Is_Abstract, Is_Virtual, Icon,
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

end Godot.VisualShaderNodeVectorFunc;
