--  GENERATED from extension_api.json by tools/generate.py. DO NOT EDIT.
--  Regenerate with: make generate

with Godot.GPUParticlesAttractor3D;
limited with Godot.InputEvent;
limited with Godot.Texture3D;

package Godot.GPUParticlesAttractorVectorField3D is

   type GPUParticlesAttractorVectorField3D is new Godot.GPUParticlesAttractor3D.GPUParticlesAttractor3D
     with null record;

   --  A new GPUParticlesAttractorVectorField3D, like GPUParticlesAttractorVectorField3D.new () in GDScript.
   function Create return GPUParticlesAttractorVectorField3D'Class;

   procedure Set_Size
     (Self : Godot.GPUParticlesAttractorVectorField3D.GPUParticlesAttractorVectorField3D;
      Size : Godot.Vector3);

   function Get_Size
     (Self : Godot.GPUParticlesAttractorVectorField3D.GPUParticlesAttractorVectorField3D) return Godot.Vector3;

   procedure Set_Texture
     (Self    : Godot.GPUParticlesAttractorVectorField3D.GPUParticlesAttractorVectorField3D;
      Texture : Godot.Texture3D.Texture3D'Class);

   function Get_Texture
     (Self : Godot.GPUParticlesAttractorVectorField3D.GPUParticlesAttractorVectorField3D)
     return Godot.Texture3D.Texture3D'Class;

   --  Make Extended, an Ada type derived from GPUParticlesAttractorVectorField3D, a new Godot class named Name.
   --  Give the procedures that override Godot's virtual methods (Ready => My_Ready'Access...); leave out the
   --  others. Instantiate at library level, and call Register when your library initializes at the Scene level.
   --  Runs_In_Editor: run the class's code in the editor too, as GDScript's @tool does.
   generic
      type Extended is new Godot.GPUParticlesAttractorVectorField3D.GPUParticlesAttractorVectorField3D with private;
      Name : Standard.String;
      Runs_In_Editor : Boolean := False;
      Get_Aabb :
        access function
          (Self : in out Extended)
          return Godot.AABB := null;
      Process :
        access procedure
          (Self        : in out Extended;
           Delta_Value : Long_Float) := null;
      Physics_Process :
        access procedure
          (Self        : in out Extended;
           Delta_Value : Long_Float) := null;
      Enter_Tree :
        access procedure
          (Self : in out Extended) := null;
      Exit_Tree :
        access procedure
          (Self : in out Extended) := null;
      Ready :
        access procedure
          (Self : in out Extended) := null;
      Get_Configuration_Warnings :
        access function
          (Self : in out Extended)
          return Godot.PackedStringArray := null;
      Get_Accessibility_Configuration_Warnings :
        access function
          (Self : in out Extended)
          return Godot.PackedStringArray := null;
      Input :
        access procedure
          (Self  : in out Extended;
           Event : Godot.InputEvent.InputEvent'Class) := null;
      Shortcut_Input :
        access procedure
          (Self  : in out Extended;
           Event : Godot.InputEvent.InputEvent'Class) := null;
      Unhandled_Input :
        access procedure
          (Self  : in out Extended;
           Event : Godot.InputEvent.InputEvent'Class) := null;
      Unhandled_Key_Input :
        access procedure
          (Self  : in out Extended;
           Event : Godot.InputEvent.InputEvent'Class) := null;
      Get_Focused_Accessibility_Element :
        access function
          (Self : in out Extended)
          return Godot.RID := null;
   package Extension is

      procedure Register;

      --  The Ada object of Item, or null if Item is not an instance of this class.
      function Get (Item : Godot.Wrapper'Class) return access Extended;

   end Extension;

private

   --  Tell the runtime about this class, as the package elaborates.
   procedure Register;

end Godot.GPUParticlesAttractorVectorField3D;
