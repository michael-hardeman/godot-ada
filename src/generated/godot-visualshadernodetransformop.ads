--  GENERATED from extension_api.json by tools/generate.py. DO NOT EDIT.
--  Regenerate with: make generate

with Godot.VisualShaderNode;

package Godot.VisualShaderNodeTransformOp is

   type VisualShaderNodeTransformOp is new Godot.VisualShaderNode.VisualShaderNode with null record;

   type Operator is
     (OP_AxB,
      OP_BxA,
      OP_AxB_COMP,
      OP_BxA_COMP,
      OP_ADD,
      OP_A_MINUS_B,
      OP_B_MINUS_A,
      OP_A_DIV_B,
      OP_B_DIV_A,
      OP_MAX);
   for Operator use
     (OP_AxB => 0,
      OP_BxA => 1,
      OP_AxB_COMP => 2,
      OP_BxA_COMP => 3,
      OP_ADD => 4,
      OP_A_MINUS_B => 5,
      OP_B_MINUS_A => 6,
      OP_A_DIV_B => 7,
      OP_B_DIV_A => 8,
      OP_MAX => 9);
   for Operator'Size use 64;

   --  A new VisualShaderNodeTransformOp, like VisualShaderNodeTransformOp.new () in GDScript.
   function Create return VisualShaderNodeTransformOp'Class;

   procedure Set_Operator
     (Self : Godot.VisualShaderNodeTransformOp.VisualShaderNodeTransformOp;
      Op   : Godot.VisualShaderNodeTransformOp.Operator);

   function Get_Operator
     (Self : Godot.VisualShaderNodeTransformOp.VisualShaderNodeTransformOp)
     return Godot.VisualShaderNodeTransformOp.Operator;

   --  Make Extended, an Ada type derived from VisualShaderNodeTransformOp, a new Godot class named Name. Give
   --  the procedures that override Godot's virtual methods (Ready => My_Ready'Access...); leave out the others.
   --  Instantiate at library level, and call Register when your library initializes at the Scene level.
   --  Runs_In_Editor: run the class's code in the editor too, as GDScript's @tool does.
   generic
      type Extended is new Godot.VisualShaderNodeTransformOp.VisualShaderNodeTransformOp with private;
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

end Godot.VisualShaderNodeTransformOp;
