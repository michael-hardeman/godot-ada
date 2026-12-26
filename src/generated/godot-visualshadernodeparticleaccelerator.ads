--  GENERATED from extension_api.json by tools/generate.py. DO NOT EDIT.
--  Regenerate with: make generate

with Godot.VisualShaderNode;

package Godot.VisualShaderNodeParticleAccelerator is

   type VisualShaderNodeParticleAccelerator is new Godot.VisualShaderNode.VisualShaderNode with null record;

   type Mode is
     (MODE_LINEAR,
      MODE_RADIAL,
      MODE_TANGENTIAL,
      MODE_MAX);
   for Mode use
     (MODE_LINEAR => 0,
      MODE_RADIAL => 1,
      MODE_TANGENTIAL => 2,
      MODE_MAX => 3);
   for Mode'Size use 64;

   --  A new VisualShaderNodeParticleAccelerator, like VisualShaderNodeParticleAccelerator.new () in GDScript.
   function Create return VisualShaderNodeParticleAccelerator'Class;

   procedure Set_Mode
     (Self       : Godot.VisualShaderNodeParticleAccelerator.VisualShaderNodeParticleAccelerator;
      Mode_Value : Godot.VisualShaderNodeParticleAccelerator.Mode);

   function Get_Mode
     (Self : Godot.VisualShaderNodeParticleAccelerator.VisualShaderNodeParticleAccelerator)
     return Godot.VisualShaderNodeParticleAccelerator.Mode;

   --  Make Extended, an Ada type derived from VisualShaderNodeParticleAccelerator, a new Godot class named Name.
   --  Give the procedures that override Godot's virtual methods (Ready => My_Ready'Access...); leave out the
   --  others. Instantiate at library level, and call Register when your library initializes at the Scene level.
   --  Runs_In_Editor: run the class's code in the editor too, as GDScript's @tool does.
   generic
      type Extended is new Godot.VisualShaderNodeParticleAccelerator.VisualShaderNodeParticleAccelerator with private;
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

end Godot.VisualShaderNodeParticleAccelerator;
