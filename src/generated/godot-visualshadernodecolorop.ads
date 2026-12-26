--  GENERATED from extension_api.json by tools/generate.py. DO NOT EDIT.
--  Regenerate with: make generate

with Godot.VisualShaderNode;

package Godot.VisualShaderNodeColorOp is

   type VisualShaderNodeColorOp is new Godot.VisualShaderNode.VisualShaderNode with null record;

   type Operator is
     (OP_SCREEN,
      OP_DIFFERENCE,
      OP_DARKEN,
      OP_LIGHTEN,
      OP_OVERLAY,
      OP_DODGE,
      OP_BURN,
      OP_SOFT_LIGHT,
      OP_HARD_LIGHT,
      OP_MAX);
   for Operator use
     (OP_SCREEN => 0,
      OP_DIFFERENCE => 1,
      OP_DARKEN => 2,
      OP_LIGHTEN => 3,
      OP_OVERLAY => 4,
      OP_DODGE => 5,
      OP_BURN => 6,
      OP_SOFT_LIGHT => 7,
      OP_HARD_LIGHT => 8,
      OP_MAX => 9);
   for Operator'Size use 64;

   --  A new VisualShaderNodeColorOp, like VisualShaderNodeColorOp.new () in GDScript.
   function Create return VisualShaderNodeColorOp'Class;

   procedure Set_Operator
     (Self : Godot.VisualShaderNodeColorOp.VisualShaderNodeColorOp;
      Op   : Godot.VisualShaderNodeColorOp.Operator);

   function Get_Operator
     (Self : Godot.VisualShaderNodeColorOp.VisualShaderNodeColorOp) return Godot.VisualShaderNodeColorOp.Operator;

   --  Make Extended, an Ada type derived from VisualShaderNodeColorOp, a new Godot class named Name. Give the
   --  procedures that override Godot's virtual methods (Ready => My_Ready'Access...); leave out the others.
   --  Instantiate at library level, and call Register when your library initializes at the Scene level.
   --  Runs_In_Editor: run the class's code in the editor too, as GDScript's @tool does.
   generic
      type Extended is new Godot.VisualShaderNodeColorOp.VisualShaderNodeColorOp with private;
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

end Godot.VisualShaderNodeColorOp;
