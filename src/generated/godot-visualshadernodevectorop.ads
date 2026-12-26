--  GENERATED from extension_api.json by tools/generate.py. DO NOT EDIT.
--  Regenerate with: make generate

with Godot.VisualShaderNodeVectorBase;

package Godot.VisualShaderNodeVectorOp is

   type VisualShaderNodeVectorOp is new Godot.VisualShaderNodeVectorBase.VisualShaderNodeVectorBase with null record;

   type Operator is
     (OP_ADD,
      OP_SUB,
      OP_MUL,
      OP_DIV,
      OP_MOD,
      OP_POW,
      OP_MAX,
      OP_MIN,
      OP_CROSS,
      OP_ATAN2,
      OP_REFLECT,
      OP_STEP,
      OP_ENUM_SIZE);
   for Operator use
     (OP_ADD => 0,
      OP_SUB => 1,
      OP_MUL => 2,
      OP_DIV => 3,
      OP_MOD => 4,
      OP_POW => 5,
      OP_MAX => 6,
      OP_MIN => 7,
      OP_CROSS => 8,
      OP_ATAN2 => 9,
      OP_REFLECT => 10,
      OP_STEP => 11,
      OP_ENUM_SIZE => 12);
   for Operator'Size use 64;

   --  A new VisualShaderNodeVectorOp, like VisualShaderNodeVectorOp.new () in GDScript.
   function Create return VisualShaderNodeVectorOp'Class;

   procedure Set_Operator
     (Self : Godot.VisualShaderNodeVectorOp.VisualShaderNodeVectorOp;
      Op   : Godot.VisualShaderNodeVectorOp.Operator);

   function Get_Operator
     (Self : Godot.VisualShaderNodeVectorOp.VisualShaderNodeVectorOp) return Godot.VisualShaderNodeVectorOp.Operator;

   --  Make Extended, an Ada type derived from VisualShaderNodeVectorOp, a new Godot class named Name. Give the
   --  procedures that override Godot's virtual methods (Ready => My_Ready'Access...); leave out the others.
   --  Instantiate at library level, and call Register when your library initializes at the Scene level.
   --  Runs_In_Editor: run the class's code in the editor too, as GDScript's @tool does.
   generic
      type Extended is new Godot.VisualShaderNodeVectorOp.VisualShaderNodeVectorOp with private;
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

end Godot.VisualShaderNodeVectorOp;
