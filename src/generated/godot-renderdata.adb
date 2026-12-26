--  GENERATED from extension_api.json by tools/generate.py. DO NOT EDIT.
--  Regenerate with: make generate

with Godot.RenderSceneBuffers;
with Godot.RenderSceneData;
with Godot.Runtime;
with Interfaces;
with System;
with Ada.Unchecked_Deallocation;
with System.Address_To_Access_Conversions;
with Godot.Registry;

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
         Godot.Handle (Self), Runtime.NO_ARGUMENTS, Result'Address);
      return Godot.RenderSceneBuffers.RenderSceneBuffers'Class (Runtime.Wrap (Result,
         Godot.RenderSceneBuffers.RenderSceneBuffers'Tag, Counted => True, Owned => True));
   end Get_Render_Scene_Buffers;

   Get_Render_Scene_Data_Bind : Runtime.Method_Cache;

   function Get_Render_Scene_Data
     (Self : Godot.RenderData.RenderData) return Godot.RenderSceneData.RenderSceneData'Class is
      Result : aliased System.Address := System.Null_Address;
   begin
      Runtime.Call (Get_Render_Scene_Data_Bind, "RenderData", "get_render_scene_data", 1288715698,
         Godot.Handle (Self), Runtime.NO_ARGUMENTS, Result'Address);
      return Godot.RenderSceneData.RenderSceneData'Class (Runtime.Wrap (Result,
         Godot.RenderSceneData.RenderSceneData'Tag, Counted => False, Owned => True));
   end Get_Render_Scene_Data;

   Get_Environment_Bind : Runtime.Method_Cache;

   function Get_Environment (Self : Godot.RenderData.RenderData) return Godot.RID is
      Result : aliased Godot.RID;
   begin
      Runtime.Call (Get_Environment_Bind, "RenderData", "get_environment", 2944877500, Godot.Handle (Self),
         Runtime.NO_ARGUMENTS, Result'Address);
      return Result;
   end Get_Environment;

   Get_Camera_Attributes_Bind : Runtime.Method_Cache;

   function Get_Camera_Attributes (Self : Godot.RenderData.RenderData) return Godot.RID is
      Result : aliased Godot.RID;
   begin
      Runtime.Call (Get_Camera_Attributes_Bind, "RenderData", "get_camera_attributes", 2944877500,
         Godot.Handle (Self), Runtime.NO_ARGUMENTS, Result'Address);
      return Result;
   end Get_Camera_Attributes;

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
         Class := Registry.New_Class (Name, "RenderData", New_Instance'Unrestricted_Access,
           Free_Instance'Unrestricted_Access, Runs_In_Editor);
         Registry.Register (Class);
      end Register;

      function Get (Item : Godot.Wrapper'Class) return access Extended is
        (Conversions.To_Pointer (Registry.Instance_Of (Godot.Handle (Item), Class)));

   end Extension;

   procedure Register is
   begin
      Runtime.Register_Class ("RenderData", Godot.RenderData.RenderData'Tag, Make'Access);
   end Register;

begin
   Register;
end Godot.RenderData;
