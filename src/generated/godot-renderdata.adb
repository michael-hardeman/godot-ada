--  GENERATED from extension_api.json by tools/generate.py. DO NOT EDIT.
--  Regenerate with: make generate

with Godot.RenderSceneBuffers;
with Godot.RenderSceneData;
with Godot.Runtime;
with Interfaces;
with System;

package body Godot.RenderData is

   pragma Warnings (Off, "use clause for type*");
   use type Interfaces.Integer_64;
   use type Interfaces.Unsigned_8;
   pragma Warnings (On, "use clause for type*");

   function Make (Handle : System.Address; Counted : Boolean) return Godot.Wrapper'Class is
   begin
      return Result : Godot.RenderData.RenderData do
         Godot.Wrapper (Result).Handle := Handle;
         Godot.Wrapper (Result).Counted := Counted;
      end return;
   end Make;

   Get_Render_Scene_Buffers_Bind : Runtime.Method_Cache;

   function Get_Render_Scene_Buffers
     (Self : Godot.RenderData.RenderData) return Godot.RenderSceneBuffers.RenderSceneBuffers'Class is
      Result : aliased System.Address := System.Null_Address;
   begin
      Runtime.Call (Get_Render_Scene_Buffers_Bind, "RenderData", "get_render_scene_buffers", 2793216201,
         Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, Result'Address);
      return Godot.RenderSceneBuffers.RenderSceneBuffers'Class (Runtime.Wrap (Result,
         Godot.RenderSceneBuffers.RenderSceneBuffers'Tag, Owned => True));
   end Get_Render_Scene_Buffers;

   Get_Render_Scene_Data_Bind : Runtime.Method_Cache;

   function Get_Render_Scene_Data
     (Self : Godot.RenderData.RenderData) return Godot.RenderSceneData.RenderSceneData'Class is
      Result : aliased System.Address := System.Null_Address;
   begin
      Runtime.Call (Get_Render_Scene_Data_Bind, "RenderData", "get_render_scene_data", 1288715698,
         Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, Result'Address);
      return Godot.RenderSceneData.RenderSceneData'Class (Runtime.Wrap (Result,
         Godot.RenderSceneData.RenderSceneData'Tag, Owned => False));
   end Get_Render_Scene_Data;

   Get_Environment_Bind : Runtime.Method_Cache;

   function Get_Environment (Self : Godot.RenderData.RenderData) return Godot.RID is
      Result : aliased Godot.RID;
   begin
      Runtime.Call (Get_Environment_Bind, "RenderData", "get_environment", 2944877500,
         Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, Result'Address);
      return Result;
   end Get_Environment;

   Get_Camera_Attributes_Bind : Runtime.Method_Cache;

   function Get_Camera_Attributes (Self : Godot.RenderData.RenderData) return Godot.RID is
      Result : aliased Godot.RID;
   begin
      Runtime.Call (Get_Camera_Attributes_Bind, "RenderData", "get_camera_attributes", 2944877500,
         Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, Result'Address);
      return Result;
   end Get_Camera_Attributes;

   package body Extension is


      procedure Register is
      begin
         Shared.Start_Class;
         Shared.Finish_Class;
      end Register;

   end Extension;

   procedure Register is
   begin
      Runtime.Register_Class ("RenderData", Godot.RenderData.RenderData'Tag, Make'Access, Counted => False);
   end Register;

begin
   Register;
end Godot.RenderData;
