--  GENERATED from extension_api.json by tools/generate.py. DO NOT EDIT.
--  Regenerate with: make generate

with Godot.VisualShaderNodeParticleEmitter;
limited with Godot.Mesh;

package Godot.VisualShaderNodeParticleMeshEmitter is

   type VisualShaderNodeParticleMeshEmitter is new Godot.VisualShaderNodeParticleEmitter.VisualShaderNodeParticleEmitter
     with null record;

   --  A new VisualShaderNodeParticleMeshEmitter, like VisualShaderNodeParticleMeshEmitter.new () in GDScript.
   function Create return VisualShaderNodeParticleMeshEmitter'Class;

   procedure Set_Mesh
     (Self       : Godot.VisualShaderNodeParticleMeshEmitter.VisualShaderNodeParticleMeshEmitter;
      Mesh_Value : Godot.Mesh.Mesh'Class);

   function Get_Mesh
     (Self : Godot.VisualShaderNodeParticleMeshEmitter.VisualShaderNodeParticleMeshEmitter)
     return Godot.Mesh.Mesh'Class;

   procedure Set_Use_All_Surfaces
     (Self    : Godot.VisualShaderNodeParticleMeshEmitter.VisualShaderNodeParticleMeshEmitter;
      Enabled : Boolean);

   function Is_Use_All_Surfaces
     (Self : Godot.VisualShaderNodeParticleMeshEmitter.VisualShaderNodeParticleMeshEmitter) return Boolean;

   procedure Set_Surface_Index
     (Self          : Godot.VisualShaderNodeParticleMeshEmitter.VisualShaderNodeParticleMeshEmitter;
      Surface_Index : Integer);

   function Get_Surface_Index
     (Self : Godot.VisualShaderNodeParticleMeshEmitter.VisualShaderNodeParticleMeshEmitter) return Integer;

   --  Make Extended, an Ada type derived from VisualShaderNodeParticleMeshEmitter, a new Godot class named Name.
   --  Give the procedures that override Godot's virtual methods (Ready => My_Ready'Access...); leave out the
   --  others. Instantiate at library level, and call Register when your library initializes at the Scene level.
   --  Runs_In_Editor: run the class's code in the editor too, as GDScript's @tool does.
   generic
      type Extended is new Godot.VisualShaderNodeParticleMeshEmitter.VisualShaderNodeParticleMeshEmitter with private;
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

end Godot.VisualShaderNodeParticleMeshEmitter;
