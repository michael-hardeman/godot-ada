--  GENERATED from extension_api.json by tools/generate.py. DO NOT EDIT.
--  Regenerate with: make generate

with Godot.RenderDataExtension;
with Godot.RenderSceneBuffers;
with Godot.RenderSceneData;
with System;

--  Calls from the engine to the Ada procedures overriding the virtual methods of RenderDataExtension.
package Godot.Virtuals.RenderDataExtension is

   pragma Warnings (Off, "unit*is not referenced");

   generic
      type Extended is new Godot.RenderDataExtension.RenderDataExtension with private;
      Callback :
        access function
          (Self : in out Extended)
          return Godot.RenderSceneBuffers.RenderSceneBuffers'Class;
   procedure Get_Render_Scene_Buffers (Instance, Arguments, Result : System.Address);

   generic
      type Extended is new Godot.RenderDataExtension.RenderDataExtension with private;
      Callback :
        access function
          (Self : in out Extended)
          return Godot.RenderSceneData.RenderSceneData'Class;
   procedure Get_Render_Scene_Data (Instance, Arguments, Result : System.Address);

   generic
      type Extended is new Godot.RenderDataExtension.RenderDataExtension with private;
      Callback :
        access function
          (Self : in out Extended)
          return Godot.RID;
   procedure Get_Environment (Instance, Arguments, Result : System.Address);

   generic
      type Extended is new Godot.RenderDataExtension.RenderDataExtension with private;
      Callback :
        access function
          (Self : in out Extended)
          return Godot.RID;
   procedure Get_Camera_Attributes (Instance, Arguments, Result : System.Address);

end Godot.Virtuals.RenderDataExtension;
