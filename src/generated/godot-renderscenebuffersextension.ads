--  GENERATED from extension_api.json by tools/generate.py. DO NOT EDIT.
--  Regenerate with: make generate

with Godot.RenderSceneBuffers;
limited with Godot.RenderSceneBuffersConfiguration;

package Godot.RenderSceneBuffersExtension is

   type RenderSceneBuffersExtension is new Godot.RenderSceneBuffers.RenderSceneBuffers with null record;

   --  A new RenderSceneBuffersExtension, like RenderSceneBuffersExtension.new () in GDScript.
   function Create return RenderSceneBuffersExtension'Class;

   --  Make Extended, an Ada type derived from RenderSceneBuffersExtension, a new Godot class named Name. Give
   --  the procedures that override Godot's virtual methods (Ready => My_Ready'Access...); leave out the others.
   --  Instantiate at library level, and call Register when your library initializes at the Scene level.
   --  Runs_In_Editor: run the class's code in the editor too, as GDScript's @tool does.
   generic
      type Extended is new Godot.RenderSceneBuffersExtension.RenderSceneBuffersExtension with private;
      Name : Standard.String;
      Runs_In_Editor : Boolean := False;
      Configure :
        access procedure
          (Self   : in out Extended;
           Config : Godot.RenderSceneBuffersConfiguration.RenderSceneBuffersConfiguration'Class) := null;
      Set_Fsr_Sharpness :
        access procedure
          (Self          : in out Extended;
           Fsr_Sharpness : Float) := null;
      Set_Texture_Mipmap_Bias :
        access procedure
          (Self                : in out Extended;
           Texture_Mipmap_Bias : Float) := null;
      Set_Anisotropic_Filtering_Level :
        access procedure
          (Self                        : in out Extended;
           Anisotropic_Filtering_Level : Integer) := null;
      Set_Use_Debanding :
        access procedure
          (Self          : in out Extended;
           Use_Debanding : Boolean) := null;
   package Extension is

      procedure Register;

      --  The Ada object of Item, or null if Item is not an instance of this class.
      function Get (Item : Godot.Wrapper'Class) return access Extended;

   end Extension;

private

   --  Tell the runtime about this class, as the package elaborates.
   procedure Register;

end Godot.RenderSceneBuffersExtension;
