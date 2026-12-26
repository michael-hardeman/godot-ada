--  GENERATED from extension_api.json by tools/generate.py. DO NOT EDIT.
--  Regenerate with: make generate

with Godot.RenderSceneBuffers;
with Godot.RenderSceneData;
with Godot.Runtime;
with Godot.Virtuals;
with Interfaces;
with System;
with Godot.Virtuals.RenderDataExtension;

package body Godot.RenderDataExtension is

   pragma Warnings (Off, "use clause for type*");
   use type Interfaces.Integer_64;
   use type Interfaces.Unsigned_8;
   pragma Warnings (On, "use clause for type*");

   function Make (Handle : System.Address; Counted : Boolean) return Godot.Wrapper'Class is
   begin
      return Result : Godot.RenderDataExtension.RenderDataExtension do
         Godot.Wrapper (Result).Handle := Handle;
         Godot.Wrapper (Result).Counted := Counted;
      end return;
   end Make;

   function Create return RenderDataExtension'Class is
   begin
      return RenderDataExtension'Class (Runtime.Construct_Object ("RenderDataExtension", RenderDataExtension'Tag));
   end Create;

   package body Extension is

      pragma Warnings (Off, "*is not modified, could be declared constant");
      Get_Render_Scene_Buffers_Callback :
        access function
          (Self : in out Extended)
          return Godot.RenderSceneBuffers.RenderSceneBuffers'Class := Get_Render_Scene_Buffers;
      procedure Get_Render_Scene_Buffers_Thunk
        is new Godot.Virtuals.RenderDataExtension.Get_Render_Scene_Buffers
          (Extended, Get_Render_Scene_Buffers_Callback);
      Get_Render_Scene_Data_Callback :
        access function
          (Self : in out Extended)
          return Godot.RenderSceneData.RenderSceneData'Class := Get_Render_Scene_Data;
      procedure Get_Render_Scene_Data_Thunk
        is new Godot.Virtuals.RenderDataExtension.Get_Render_Scene_Data
          (Extended, Get_Render_Scene_Data_Callback);
      Get_Environment_Callback :
        access function
          (Self : in out Extended)
          return Godot.RID := Get_Environment;
      procedure Get_Environment_Thunk
        is new Godot.Virtuals.RenderDataExtension.Get_Environment
          (Extended, Get_Environment_Callback);
      Get_Camera_Attributes_Callback :
        access function
          (Self : in out Extended)
          return Godot.RID := Get_Camera_Attributes;
      procedure Get_Camera_Attributes_Thunk
        is new Godot.Virtuals.RenderDataExtension.Get_Camera_Attributes
          (Extended, Get_Camera_Attributes_Callback);
      pragma Warnings (On, "*is not modified, could be declared constant");

      procedure Register is
      begin
         Shared.Start_Class;
         if Get_Render_Scene_Buffers /= null then
            Shared.Add_Virtual ("_get_render_scene_buffers", Get_Render_Scene_Buffers_Thunk'Unrestricted_Access);
         end if;
         if Get_Render_Scene_Data /= null then
            Shared.Add_Virtual ("_get_render_scene_data", Get_Render_Scene_Data_Thunk'Unrestricted_Access);
         end if;
         if Get_Environment /= null then
            Shared.Add_Virtual ("_get_environment", Get_Environment_Thunk'Unrestricted_Access);
         end if;
         if Get_Camera_Attributes /= null then
            Shared.Add_Virtual ("_get_camera_attributes", Get_Camera_Attributes_Thunk'Unrestricted_Access);
         end if;
         Shared.Finish_Class;
      end Register;

   end Extension;

   procedure Register is
   begin
      Runtime.Register_Class ("RenderDataExtension", Godot.RenderDataExtension.RenderDataExtension'Tag, Make'Access,
        Counted => False);
   end Register;

begin
   Register;
end Godot.RenderDataExtension;
