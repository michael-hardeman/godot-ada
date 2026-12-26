--  GENERATED from extension_api.json by tools/generate.py. DO NOT EDIT.
--  Regenerate with: make generate

with Godot.RenderSceneDataExtension;
with System;

--  Calls from the engine to the Ada procedures overriding the virtual methods of RenderSceneDataExtension.
package Godot.Virtuals.RenderSceneDataExtension is

   pragma Warnings (Off, "unit*is not referenced");

   generic
      type Extended is new Godot.RenderSceneDataExtension.RenderSceneDataExtension with private;
      Callback :
        access function
          (Self : in out Extended)
          return Godot.Transform3D;
   procedure Get_Cam_Transform (Instance, Arguments, Result : System.Address);

   generic
      type Extended is new Godot.RenderSceneDataExtension.RenderSceneDataExtension with private;
      Callback :
        access function
          (Self : in out Extended)
          return Godot.Projection;
   procedure Get_Cam_Projection (Instance, Arguments, Result : System.Address);

   generic
      type Extended is new Godot.RenderSceneDataExtension.RenderSceneDataExtension with private;
      Callback :
        access function
          (Self : in out Extended)
          return Interfaces.Unsigned_32;
   procedure Get_View_Count (Instance, Arguments, Result : System.Address);

   generic
      type Extended is new Godot.RenderSceneDataExtension.RenderSceneDataExtension with private;
      Callback :
        access function
          (Self : in out Extended;
           View : Interfaces.Unsigned_32)
          return Godot.Vector3;
   procedure Get_View_Eye_Offset (Instance, Arguments, Result : System.Address);

   generic
      type Extended is new Godot.RenderSceneDataExtension.RenderSceneDataExtension with private;
      Callback :
        access function
          (Self : in out Extended;
           View : Interfaces.Unsigned_32)
          return Godot.Projection;
   procedure Get_View_Projection (Instance, Arguments, Result : System.Address);

   generic
      type Extended is new Godot.RenderSceneDataExtension.RenderSceneDataExtension with private;
      Callback :
        access function
          (Self : in out Extended)
          return Godot.RID;
   procedure Get_Uniform_Buffer (Instance, Arguments, Result : System.Address);

end Godot.Virtuals.RenderSceneDataExtension;
