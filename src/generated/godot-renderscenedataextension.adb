--  GENERATED from extension_api.json by tools/generate.py. DO NOT EDIT.
--  Regenerate with: make generate

with Godot.Runtime;
with Godot.Virtuals;
with System;
with Ada.Unchecked_Deallocation;
with System.Address_To_Access_Conversions;
with Godot.Registry;
with Godot.Virtuals.RenderSceneDataExtension;

package body Godot.RenderSceneDataExtension is

   pragma Warnings (Off, "use clause for type*");
   use type Interfaces.Integer_64;
   use type Interfaces.Unsigned_8;
   pragma Warnings (On, "use clause for type*");

   function Make (Handle : System.Address; Counted : Boolean) return Godot.Wrapper'Class is
   begin
      return Result : Godot.RenderSceneDataExtension.RenderSceneDataExtension do
         Godot.Wrapper (Result).Handle := Handle;
         Godot.Wrapper (Result).Counted := Counted;
      end return;
   end Make;

   function Create return RenderSceneDataExtension'Class is
   begin
      return RenderSceneDataExtension'Class (Runtime.Construct_Object ("RenderSceneDataExtension",
        RenderSceneDataExtension'Tag, Counted => False));
   end Create;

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

      pragma Warnings (Off, "*is not modified, could be declared constant");
      Get_Cam_Transform_Callback :
        access function
          (Self : in out Extended)
          return Godot.Transform3D := Get_Cam_Transform;
      procedure Get_Cam_Transform_Thunk
        is new Godot.Virtuals.RenderSceneDataExtension.Get_Cam_Transform
          (Extended, Get_Cam_Transform_Callback);
      Get_Cam_Projection_Callback :
        access function
          (Self : in out Extended)
          return Godot.Projection := Get_Cam_Projection;
      procedure Get_Cam_Projection_Thunk
        is new Godot.Virtuals.RenderSceneDataExtension.Get_Cam_Projection
          (Extended, Get_Cam_Projection_Callback);
      Get_View_Count_Callback :
        access function
          (Self : in out Extended)
          return Interfaces.Unsigned_32 := Get_View_Count;
      procedure Get_View_Count_Thunk
        is new Godot.Virtuals.RenderSceneDataExtension.Get_View_Count
          (Extended, Get_View_Count_Callback);
      Get_View_Eye_Offset_Callback :
        access function
          (Self : in out Extended;
           View : Interfaces.Unsigned_32)
          return Godot.Vector3 := Get_View_Eye_Offset;
      procedure Get_View_Eye_Offset_Thunk
        is new Godot.Virtuals.RenderSceneDataExtension.Get_View_Eye_Offset
          (Extended, Get_View_Eye_Offset_Callback);
      Get_View_Projection_Callback :
        access function
          (Self : in out Extended;
           View : Interfaces.Unsigned_32)
          return Godot.Projection := Get_View_Projection;
      procedure Get_View_Projection_Thunk
        is new Godot.Virtuals.RenderSceneDataExtension.Get_View_Projection
          (Extended, Get_View_Projection_Callback);
      Get_Uniform_Buffer_Callback :
        access function
          (Self : in out Extended)
          return Godot.RID := Get_Uniform_Buffer;
      procedure Get_Uniform_Buffer_Thunk
        is new Godot.Virtuals.RenderSceneDataExtension.Get_Uniform_Buffer
          (Extended, Get_Uniform_Buffer_Callback);
      pragma Warnings (On, "*is not modified, could be declared constant");

      procedure Register is
      begin
         Class := Registry.New_Class (Name, "RenderSceneDataExtension", New_Instance'Unrestricted_Access,
           Free_Instance'Unrestricted_Access, Runs_In_Editor);
         if Get_Cam_Transform /= null then
            Registry.Add_Virtual (Class, "_get_cam_transform", Get_Cam_Transform_Thunk'Unrestricted_Access);
         end if;
         if Get_Cam_Projection /= null then
            Registry.Add_Virtual (Class, "_get_cam_projection", Get_Cam_Projection_Thunk'Unrestricted_Access);
         end if;
         if Get_View_Count /= null then
            Registry.Add_Virtual (Class, "_get_view_count", Get_View_Count_Thunk'Unrestricted_Access);
         end if;
         if Get_View_Eye_Offset /= null then
            Registry.Add_Virtual (Class, "_get_view_eye_offset", Get_View_Eye_Offset_Thunk'Unrestricted_Access);
         end if;
         if Get_View_Projection /= null then
            Registry.Add_Virtual (Class, "_get_view_projection", Get_View_Projection_Thunk'Unrestricted_Access);
         end if;
         if Get_Uniform_Buffer /= null then
            Registry.Add_Virtual (Class, "_get_uniform_buffer", Get_Uniform_Buffer_Thunk'Unrestricted_Access);
         end if;
         Registry.Register (Class);
      end Register;

      function Get (Item : Godot.Wrapper'Class) return access Extended is
        (Conversions.To_Pointer (Registry.Instance_Of (Godot.Handle (Item), Class)));

   end Extension;

   procedure Register is
   begin
      Runtime.Register_Class ("RenderSceneDataExtension", Godot.RenderSceneDataExtension.RenderSceneDataExtension'Tag,
        Make'Access);
   end Register;

begin
   Register;
end Godot.RenderSceneDataExtension;
