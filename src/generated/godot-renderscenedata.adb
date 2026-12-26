--  GENERATED from extension_api.json by tools/generate.py. DO NOT EDIT.
--  Regenerate with: make generate

with Godot.Runtime;
with System;
with Ada.Unchecked_Deallocation;
with System.Address_To_Access_Conversions;
with Godot.Registry;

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
      Runtime.Call (Get_Cam_Transform_Bind, "RenderSceneData", "get_cam_transform", 3229777777, Godot.Handle (Self),
         Runtime.NO_ARGUMENTS, Result'Address);
      return Result;
   end Get_Cam_Transform;

   Get_Cam_Projection_Bind : Runtime.Method_Cache;

   function Get_Cam_Projection (Self : Godot.RenderSceneData.RenderSceneData) return Godot.Projection is
      Result : aliased Godot.Projection;
   begin
      Runtime.Call (Get_Cam_Projection_Bind, "RenderSceneData", "get_cam_projection", 2910717950, Godot.Handle (Self),
         Runtime.NO_ARGUMENTS, Result'Address);
      return Result;
   end Get_Cam_Projection;

   Get_View_Count_Bind : Runtime.Method_Cache;

   function Get_View_Count (Self : Godot.RenderSceneData.RenderSceneData) return Interfaces.Unsigned_32 is
      Result : aliased Interfaces.Integer_64 := 0;
   begin
      Runtime.Call (Get_View_Count_Bind, "RenderSceneData", "get_view_count", 3905245786, Godot.Handle (Self),
         Runtime.NO_ARGUMENTS, Result'Address);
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
         Godot.Handle (Self), [View_Argument'Address], Result'Address);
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
         Godot.Handle (Self), [View_Argument'Address], Result'Address);
      return Result;
   end Get_View_Projection;

   Get_Uniform_Buffer_Bind : Runtime.Method_Cache;

   function Get_Uniform_Buffer (Self : Godot.RenderSceneData.RenderSceneData) return Godot.RID is
      Result : aliased Godot.RID;
   begin
      Runtime.Call (Get_Uniform_Buffer_Bind, "RenderSceneData", "get_uniform_buffer", 2944877500, Godot.Handle (Self),
         Runtime.NO_ARGUMENTS, Result'Address);
      return Result;
   end Get_Uniform_Buffer;

   package body Extension is

      package Conversions is new System.Address_To_Access_Conversions (Extended);
      procedure Deallocate is new Ada.Unchecked_Deallocation (Extended, Conversions.Object_Pointer);

      Class : Registry.Class_Access;

      function New_Instance (Object : System.Address) return System.Address is
         Instance : constant Conversions.Object_Pointer := new Extended;
      begin
         Godot.Wrapper (Instance.all).Handle := Object;
         return Conversions.To_Address (Instance);
      end New_Instance;

      procedure Free_Instance (Instance : System.Address) is
         Pointer : Conversions.Object_Pointer := Conversions.To_Pointer (Instance);
      begin
         Godot.Wrapper (Pointer.all).Handle := System.Null_Address;
         Deallocate (Pointer);
      end Free_Instance;


      procedure Register is
      begin
         Class := Registry.New_Class (Name, "RenderSceneData", New_Instance'Unrestricted_Access,
           Free_Instance'Unrestricted_Access, Runs_In_Editor);
         Registry.Register (Class);
      end Register;

      function Get (Item : Godot.Wrapper'Class) return access Extended is
        (Conversions.To_Pointer (Registry.Instance_Of (Godot.Handle (Item), Class)));

   end Extension;

   procedure Register is
   begin
      Runtime.Register_Class ("RenderSceneData", Godot.RenderSceneData.RenderSceneData'Tag, Make'Access);
   end Register;

begin
   Register;
end Godot.RenderSceneData;
