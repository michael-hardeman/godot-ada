--  GENERATED from extension_api.json by tools/generate.py. DO NOT EDIT.
--  Regenerate with: make generate

with Godot.RenderSceneBuffersConfiguration;
with Godot.RenderSceneBuffersExtension;
with System;

--  Calls from the engine to the Ada procedures overriding the virtual methods of RenderSceneBuffersExtension.
package Godot.Virtuals.RenderSceneBuffersExtension is

   pragma Warnings (Off, "unit*is not referenced");

   generic
      type Extended is new Godot.RenderSceneBuffersExtension.RenderSceneBuffersExtension with private;
      Callback :
        access procedure
          (Self   : in out Extended;
           Config : Godot.RenderSceneBuffersConfiguration.RenderSceneBuffersConfiguration'Class);
   procedure Configure (Instance, Arguments, Result : System.Address);

   generic
      type Extended is new Godot.RenderSceneBuffersExtension.RenderSceneBuffersExtension with private;
      Callback :
        access procedure
          (Self          : in out Extended;
           Fsr_Sharpness : Float);
   procedure Set_Fsr_Sharpness (Instance, Arguments, Result : System.Address);

   generic
      type Extended is new Godot.RenderSceneBuffersExtension.RenderSceneBuffersExtension with private;
      Callback :
        access procedure
          (Self                : in out Extended;
           Texture_Mipmap_Bias : Float);
   procedure Set_Texture_Mipmap_Bias (Instance, Arguments, Result : System.Address);

   generic
      type Extended is new Godot.RenderSceneBuffersExtension.RenderSceneBuffersExtension with private;
      Callback :
        access procedure
          (Self                        : in out Extended;
           Anisotropic_Filtering_Level : Integer);
   procedure Set_Anisotropic_Filtering_Level (Instance, Arguments, Result : System.Address);

   generic
      type Extended is new Godot.RenderSceneBuffersExtension.RenderSceneBuffersExtension with private;
      Callback :
        access procedure
          (Self          : in out Extended;
           Use_Debanding : Boolean);
   procedure Set_Use_Debanding (Instance, Arguments, Result : System.Address);

end Godot.Virtuals.RenderSceneBuffersExtension;
