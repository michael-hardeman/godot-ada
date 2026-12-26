--  GENERATED from extension_api.json by tools/generate.py. DO NOT EDIT.
--  Regenerate with: make generate

with Godot.VisualShaderNode;

package Godot.VisualShaderNodeParticleRandomness is

   type VisualShaderNodeParticleRandomness is new Godot.VisualShaderNode.VisualShaderNode with null record;

   type OpType is
     (OP_TYPE_SCALAR,
      OP_TYPE_VECTOR_2D,
      OP_TYPE_VECTOR_3D,
      OP_TYPE_VECTOR_4D,
      OP_TYPE_MAX);
   for OpType use
     (OP_TYPE_SCALAR => 0,
      OP_TYPE_VECTOR_2D => 1,
      OP_TYPE_VECTOR_3D => 2,
      OP_TYPE_VECTOR_4D => 3,
      OP_TYPE_MAX => 4);
   for OpType'Size use 64;

   --  A new VisualShaderNodeParticleRandomness, like VisualShaderNodeParticleRandomness.new () in GDScript.
   function Create return VisualShaderNodeParticleRandomness'Class;

   procedure Set_Op_Type
     (Self       : Godot.VisualShaderNodeParticleRandomness.VisualShaderNodeParticleRandomness;
      Type_Value : Godot.VisualShaderNodeParticleRandomness.OpType);

   function Get_Op_Type
     (Self : Godot.VisualShaderNodeParticleRandomness.VisualShaderNodeParticleRandomness)
     return Godot.VisualShaderNodeParticleRandomness.OpType;

   --  Make Extended, an Ada type derived from VisualShaderNodeParticleRandomness, a new Godot class named Name.
   --  Give the procedures that override Godot's virtual methods (Ready => My_Ready'Access...); leave out the
   --  others. Instantiate at library level, and call Register when your library initializes at the Scene level.
   --  Runs_In_Editor: run the class's code in the editor too, as GDScript's @tool does.
   generic
      type Extended is new Godot.VisualShaderNodeParticleRandomness.VisualShaderNodeParticleRandomness with private;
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

end Godot.VisualShaderNodeParticleRandomness;
