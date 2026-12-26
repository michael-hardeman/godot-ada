--  GENERATED from extension_api.json by tools/generate.py. DO NOT EDIT.
--  Regenerate with: make generate

with Godot.VisualShaderNode;

package Godot.VisualShaderNodeCompare is

   type VisualShaderNodeCompare is new Godot.VisualShaderNode.VisualShaderNode with null record;

   type ComparisonType is
     (CTYPE_SCALAR,
      CTYPE_SCALAR_INT,
      CTYPE_SCALAR_UINT,
      CTYPE_VECTOR_2D,
      CTYPE_VECTOR_3D,
      CTYPE_VECTOR_4D,
      CTYPE_BOOLEAN,
      CTYPE_TRANSFORM,
      CTYPE_MAX);
   for ComparisonType use
     (CTYPE_SCALAR => 0,
      CTYPE_SCALAR_INT => 1,
      CTYPE_SCALAR_UINT => 2,
      CTYPE_VECTOR_2D => 3,
      CTYPE_VECTOR_3D => 4,
      CTYPE_VECTOR_4D => 5,
      CTYPE_BOOLEAN => 6,
      CTYPE_TRANSFORM => 7,
      CTYPE_MAX => 8);
   for ComparisonType'Size use 64;

   type Function_Kind is
     (FUNC_EQUAL,
      FUNC_NOT_EQUAL,
      FUNC_GREATER_THAN,
      FUNC_GREATER_THAN_EQUAL,
      FUNC_LESS_THAN,
      FUNC_LESS_THAN_EQUAL,
      FUNC_MAX);
   for Function_Kind use
     (FUNC_EQUAL => 0,
      FUNC_NOT_EQUAL => 1,
      FUNC_GREATER_THAN => 2,
      FUNC_GREATER_THAN_EQUAL => 3,
      FUNC_LESS_THAN => 4,
      FUNC_LESS_THAN_EQUAL => 5,
      FUNC_MAX => 6);
   for Function_Kind'Size use 64;

   type Condition is
     (COND_ALL,
      COND_ANY,
      COND_MAX);
   for Condition use
     (COND_ALL => 0,
      COND_ANY => 1,
      COND_MAX => 2);
   for Condition'Size use 64;

   --  A new VisualShaderNodeCompare, like VisualShaderNodeCompare.new () in GDScript.
   function Create return VisualShaderNodeCompare'Class;

   procedure Set_Comparison_Type
     (Self       : Godot.VisualShaderNodeCompare.VisualShaderNodeCompare;
      Type_Value : Godot.VisualShaderNodeCompare.ComparisonType);

   function Get_Comparison_Type
     (Self : Godot.VisualShaderNodeCompare.VisualShaderNodeCompare)
     return Godot.VisualShaderNodeCompare.ComparisonType;

   procedure Set_Function
     (Self : Godot.VisualShaderNodeCompare.VisualShaderNodeCompare;
      Func : Godot.VisualShaderNodeCompare.Function_Kind);

   function Get_Function
     (Self : Godot.VisualShaderNodeCompare.VisualShaderNodeCompare)
     return Godot.VisualShaderNodeCompare.Function_Kind;

   procedure Set_Condition
     (Self            : Godot.VisualShaderNodeCompare.VisualShaderNodeCompare;
      Condition_Value : Godot.VisualShaderNodeCompare.Condition);

   function Get_Condition
     (Self : Godot.VisualShaderNodeCompare.VisualShaderNodeCompare) return Godot.VisualShaderNodeCompare.Condition;

   --  Make Extended, an Ada type derived from VisualShaderNodeCompare, a new Godot class named Name. Give the
   --  procedures that override Godot's virtual methods (Ready => My_Ready'Access...); leave out the others.
   --  Instantiate at library level, and call Register when your library initializes at the Scene level.
   --  Runs_In_Editor: run the class's code in the editor too, as GDScript's @tool does.
   generic
      type Extended is new Godot.VisualShaderNodeCompare.VisualShaderNodeCompare with private;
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

end Godot.VisualShaderNodeCompare;
