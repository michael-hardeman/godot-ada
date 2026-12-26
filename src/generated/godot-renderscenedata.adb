--  GENERATED from extension_api.json by tools/generate.py. DO NOT EDIT.
--  Regenerate with: make generate

with Godot.Runtime;
with System;

package body Godot.RenderSceneData is

   pragma Warnings (Off, "use clause for type*");
   use type Interfaces.Integer_64;
   use type Interfaces.Unsigned_8;
   pragma Warnings (On, "use clause for type*");

   function Make (Handle : System.Address; Counted : Boolean) return Godot.Wrapper'Class is
   begin
      return Result : Godot.RenderSceneData.RenderSceneData do
         Godot.Wrapper (Result).Handle := Handle;
         Godot.Wrapper (Result).Counted := Counted;
      end return;
   end Make;

   Get_Cam_Transform_Bind : Runtime.Method_Cache;

   function Get_Cam_Transform (Self : Godot.RenderSceneData.RenderSceneData) return Godot.Transform3D is
      Result : aliased Godot.Transform3D;
   begin
      Runtime.Call (Get_Cam_Transform_Bind, "RenderSceneData", "get_cam_transform", 3229777777,
         Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, Result'Address);
      return Result;
   end Get_Cam_Transform;

   Get_Cam_Projection_Bind : Runtime.Method_Cache;

   function Get_Cam_Projection (Self : Godot.RenderSceneData.RenderSceneData) return Godot.Projection is
      Result : aliased Godot.Projection;
   begin
      Runtime.Call (Get_Cam_Projection_Bind, "RenderSceneData", "get_cam_projection", 2910717950,
         Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, Result'Address);
      return Result;
   end Get_Cam_Projection;

   Get_View_Count_Bind : Runtime.Method_Cache;

   function Get_View_Count (Self : Godot.RenderSceneData.RenderSceneData) return Interfaces.Unsigned_32 is
      Result : aliased Interfaces.Integer_64 := 0;
   begin
      Runtime.Call (Get_View_Count_Bind, "RenderSceneData", "get_view_count", 3905245786,
         Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, Result'Address);
      return Interfaces.Unsigned_32 (Result);
   end Get_View_Count;

   Get_View_Eye_Offset_Bind : Runtime.Method_Cache;

   function Get_View_Eye_Offset
     (Self : Godot.RenderSceneData.RenderSceneData;
      View : Interfaces.Unsigned_32) return Godot.Vector3 is
      View_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (View);
      Result : aliased Godot.Vector3;
   begin
      Runtime.Call (Get_View_Eye_Offset_Bind, "RenderSceneData", "get_view_eye_offset", 711720468,
         Runtime.Not_Null (Godot.Handle (Self)), [View_Argument'Address], Result'Address);
      return Result;
   end Get_View_Eye_Offset;

   Get_View_Projection_Bind : Runtime.Method_Cache;

   function Get_View_Projection
     (Self : Godot.RenderSceneData.RenderSceneData;
      View : Interfaces.Unsigned_32) return Godot.Projection is
      View_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (View);
      Result : aliased Godot.Projection;
   begin
      Runtime.Call (Get_View_Projection_Bind, "RenderSceneData", "get_view_projection", 3179846605,
         Runtime.Not_Null (Godot.Handle (Self)), [View_Argument'Address], Result'Address);
      return Result;
   end Get_View_Projection;

   Get_Uniform_Buffer_Bind : Runtime.Method_Cache;

   function Get_Uniform_Buffer (Self : Godot.RenderSceneData.RenderSceneData) return Godot.RID is
      Result : aliased Godot.RID;
   begin
      Runtime.Call (Get_Uniform_Buffer_Bind, "RenderSceneData", "get_uniform_buffer", 2944877500,
         Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, Result'Address);
      return Result;
   end Get_Uniform_Buffer;

   package body Extension is


      procedure Register is
      begin
         Shared.Start_Class;
         Shared.Finish_Class;
      end Register;

   end Extension;

   procedure Register is
   begin
      Runtime.Register_Class ("RenderSceneData", Godot.RenderSceneData.RenderSceneData'Tag, Make'Access,
        Counted => False);
   end Register;

begin
   Register;
end Godot.RenderSceneData;
