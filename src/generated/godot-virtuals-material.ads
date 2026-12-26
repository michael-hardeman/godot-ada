--  GENERATED from extension_api.json by tools/generate.py. DO NOT EDIT.
--  Regenerate with: make generate

with Godot.Material;
with Godot.Shader;
with System;

--  Calls from the engine to the Ada procedures overriding the virtual methods of Material.
package Godot.Virtuals.Material is

   pragma Warnings (Off, "unit*is not referenced");

   generic
      type Extended is new Godot.Material.Material with private;
      Callback :
        access function
          (Self : in out Extended)
          return Godot.RID;
   procedure Get_Shader_Rid (Instance, Arguments, Result : System.Address);

   generic
      type Extended is new Godot.Material.Material with private;
      Callback :
        access function
          (Self : in out Extended)
          return Godot.Shader.Mode;
   procedure Get_Shader_Mode (Instance, Arguments, Result : System.Address);

   generic
      type Extended is new Godot.Material.Material with private;
      Callback :
        access function
          (Self : in out Extended)
          return Boolean;
   procedure Can_Do_Next_Pass (Instance, Arguments, Result : System.Address);

   generic
      type Extended is new Godot.Material.Material with private;
      Callback :
        access function
          (Self : in out Extended)
          return Boolean;
   procedure Can_Use_Render_Priority (Instance, Arguments, Result : System.Address);

end Godot.Virtuals.Material;
