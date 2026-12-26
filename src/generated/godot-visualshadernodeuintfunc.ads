--  GENERATED from extension_api.json by tools/generate.py. DO NOT EDIT.
--  Regenerate with: make generate

with Godot.VisualShaderNode;

package Godot.VisualShaderNodeUIntFunc is

   type VisualShaderNodeUIntFunc is new Godot.VisualShaderNode.VisualShaderNode with null record;

   type Function_Kind is
     (FUNC_NEGATE,
      FUNC_BITWISE_NOT,
      FUNC_MAX);
   for Function_Kind use
     (FUNC_NEGATE => 0,
      FUNC_BITWISE_NOT => 1,
      FUNC_MAX => 2);
   for Function_Kind'Size use 64;

   --  A new VisualShaderNodeUIntFunc, like VisualShaderNodeUIntFunc.new () in GDScript.
   function Create return VisualShaderNodeUIntFunc'Class;

   procedure Set_Function
     (Self : Godot.VisualShaderNodeUIntFunc.VisualShaderNodeUIntFunc;
      Func : Godot.VisualShaderNodeUIntFunc.Function_Kind);

   function Get_Function
     (Self : Godot.VisualShaderNodeUIntFunc.VisualShaderNodeUIntFunc)
     return Godot.VisualShaderNodeUIntFunc.Function_Kind;

   --  Make Extended, an Ada type derived from VisualShaderNodeUIntFunc, a new Godot class named Name. Give the
   --  procedures that override Godot's virtual methods (Ready => My_Ready'Access...); leave out the others.
   --  Instantiate at library level, and call Register when your library initializes at the Scene level.
   --  Runs_In_Editor: run the class's code in the editor too, as GDScript's @tool does.
   generic
      type Extended is new Godot.VisualShaderNodeUIntFunc.VisualShaderNodeUIntFunc with private;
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

end Godot.VisualShaderNodeUIntFunc;
