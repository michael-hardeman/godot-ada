--  GENERATED from extension_api.json by tools/generate.py. DO NOT EDIT.
--  Regenerate with: make generate

with Godot.VisualShaderNode;

package Godot.VisualShaderNodeUIntOp is

   type VisualShaderNodeUIntOp is new Godot.VisualShaderNode.VisualShaderNode with null record;

   type Operator is
     (OP_ADD,
      OP_SUB,
      OP_MUL,
      OP_DIV,
      OP_MOD,
      OP_MAX,
      OP_MIN,
      OP_BITWISE_AND,
      OP_BITWISE_OR,
      OP_BITWISE_XOR,
      OP_BITWISE_LEFT_SHIFT,
      OP_BITWISE_RIGHT_SHIFT,
      OP_ENUM_SIZE);
   for Operator use
     (OP_ADD => 0,
      OP_SUB => 1,
      OP_MUL => 2,
      OP_DIV => 3,
      OP_MOD => 4,
      OP_MAX => 5,
      OP_MIN => 6,
      OP_BITWISE_AND => 7,
      OP_BITWISE_OR => 8,
      OP_BITWISE_XOR => 9,
      OP_BITWISE_LEFT_SHIFT => 10,
      OP_BITWISE_RIGHT_SHIFT => 11,
      OP_ENUM_SIZE => 12);
   for Operator'Size use 64;

   --  A new VisualShaderNodeUIntOp, like VisualShaderNodeUIntOp.new () in GDScript.
   function Create return VisualShaderNodeUIntOp'Class;

   procedure Set_Operator
     (Self : Godot.VisualShaderNodeUIntOp.VisualShaderNodeUIntOp;
      Op   : Godot.VisualShaderNodeUIntOp.Operator);

   function Get_Operator
     (Self : Godot.VisualShaderNodeUIntOp.VisualShaderNodeUIntOp) return Godot.VisualShaderNodeUIntOp.Operator;

   --  Make Extended, an Ada type derived from VisualShaderNodeUIntOp, a new Godot class named Name. Give the
   --  procedures that override Godot's virtual methods (Ready => My_Ready'Access...); leave out the others.
   --  Instantiate at library level, and call Register when your library initializes at the Scene level.
   --  Runs_In_Editor: run the class's code in the editor too, as GDScript's @tool does.
   generic
      type Extended is new Godot.VisualShaderNodeUIntOp.VisualShaderNodeUIntOp with private;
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

end Godot.VisualShaderNodeUIntOp;
