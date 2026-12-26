--  GENERATED from extension_api.json by tools/generate.py. DO NOT EDIT.
--  Regenerate with: make generate

with Godot.VisualShaderNode;

package Godot.VisualShaderNodeParticleEmit is

   type VisualShaderNodeParticleEmit is new Godot.VisualShaderNode.VisualShaderNode with null record;

   type EmitFlags is
     (EMIT_FLAG_POSITION,
      EMIT_FLAG_ROT_SCALE,
      EMIT_FLAG_VELOCITY,
      EMIT_FLAG_COLOR,
      EMIT_FLAG_CUSTOM);
   for EmitFlags use
     (EMIT_FLAG_POSITION => 1,
      EMIT_FLAG_ROT_SCALE => 2,
      EMIT_FLAG_VELOCITY => 4,
      EMIT_FLAG_COLOR => 8,
      EMIT_FLAG_CUSTOM => 16);
   for EmitFlags'Size use 64;

   --  A new VisualShaderNodeParticleEmit, like VisualShaderNodeParticleEmit.new () in GDScript.
   function Create return VisualShaderNodeParticleEmit'Class;

   procedure Set_Flags
     (Self  : Godot.VisualShaderNodeParticleEmit.VisualShaderNodeParticleEmit;
      Flags : Godot.VisualShaderNodeParticleEmit.EmitFlags);

   function Get_Flags
     (Self : Godot.VisualShaderNodeParticleEmit.VisualShaderNodeParticleEmit)
     return Godot.VisualShaderNodeParticleEmit.EmitFlags;

   --  Make Extended, an Ada type derived from VisualShaderNodeParticleEmit, a new Godot class named Name. Give
   --  the procedures that override Godot's virtual methods (Ready => My_Ready'Access...); leave out the others.
   --  Instantiate at library level, and call Register when your library initializes at the Scene level.
   --  Runs_In_Editor: run the class's code in the editor too, as GDScript's @tool does.
   generic
      type Extended is new Godot.VisualShaderNodeParticleEmit.VisualShaderNodeParticleEmit with private;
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

end Godot.VisualShaderNodeParticleEmit;
