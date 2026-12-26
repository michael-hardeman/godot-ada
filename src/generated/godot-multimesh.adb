--  GENERATED from extension_api.json by tools/generate.py. DO NOT EDIT.
--  Regenerate with: make generate

with Godot.Mesh;
with Godot.Runtime;
with Godot.Virtuals;
with Interfaces;
with System;
with Ada.Unchecked_Deallocation;
with System.Address_To_Access_Conversions;
with Godot.Registry;
with Godot.Virtuals.Resource;

package body Godot.MultiMesh is

   pragma Warnings (Off, "use clause for type*");
   use type Interfaces.Integer_64;
   use type Interfaces.Unsigned_8;
   pragma Warnings (On, "use clause for type*");

   function Make (Handle : System.Address; Counted : Boolean) return Godot.Wrapper'Class is
   begin
      return Result : Godot.MultiMesh.MultiMesh do
         Godot.Wrapper (Result).Handle := Handle;
         Godot.Wrapper (Result).Counted := Counted;
      end return;
   end Make;

   function Create return MultiMesh'Class is
   begin
      return MultiMesh'Class (Runtime.Construct_Object ("MultiMesh", MultiMesh'Tag, Counted => True));
   end Create;

   Set_Mesh_Bind : Runtime.Method_Cache;

   procedure Set_Mesh (Self : Godot.MultiMesh.MultiMesh; Mesh_Value : Godot.Mesh.Mesh'Class) is
      Mesh_Value_Argument : aliased constant System.Address := Godot.Handle (Mesh_Value);
   begin
      Runtime.Call (Set_Mesh_Bind, "MultiMesh", "set_mesh", 194775623, Godot.Handle (Self),
         [Mesh_Value_Argument'Address], System.Null_Address);
   end Set_Mesh;

   Get_Mesh_Bind : Runtime.Method_Cache;

   function Get_Mesh (Self : Godot.MultiMesh.MultiMesh) return Godot.Mesh.Mesh'Class is
      Result : aliased System.Address := System.Null_Address;
   begin
      Runtime.Call (Get_Mesh_Bind, "MultiMesh", "get_mesh", 1808005922, Godot.Handle (Self), Runtime.NO_ARGUMENTS,
         Result'Address);
      return Godot.Mesh.Mesh'Class (Runtime.Wrap (Result, Godot.Mesh.Mesh'Tag, Counted => True, Owned => True));
   end Get_Mesh;

   Set_Use_Colors_Bind : Runtime.Method_Cache;

   procedure Set_Use_Colors (Self : Godot.MultiMesh.MultiMesh; Enable : Boolean) is
      Enable_Argument : aliased constant Interfaces.Unsigned_8 := Boolean'Pos (Enable);
   begin
      Runtime.Call (Set_Use_Colors_Bind, "MultiMesh", "set_use_colors", 2586408642, Godot.Handle (Self),
         [Enable_Argument'Address], System.Null_Address);
   end Set_Use_Colors;

   Is_Using_Colors_Bind : Runtime.Method_Cache;

   function Is_Using_Colors (Self : Godot.MultiMesh.MultiMesh) return Boolean is
      Result : aliased Interfaces.Unsigned_8 := 0;
   begin
      Runtime.Call (Is_Using_Colors_Bind, "MultiMesh", "is_using_colors", 36873697, Godot.Handle (Self),
         Runtime.NO_ARGUMENTS, Result'Address);
      return Result /= 0;
   end Is_Using_Colors;

   Set_Use_Custom_Data_Bind : Runtime.Method_Cache;

   procedure Set_Use_Custom_Data (Self : Godot.MultiMesh.MultiMesh; Enable : Boolean) is
      Enable_Argument : aliased constant Interfaces.Unsigned_8 := Boolean'Pos (Enable);
   begin
      Runtime.Call (Set_Use_Custom_Data_Bind, "MultiMesh", "set_use_custom_data", 2586408642, Godot.Handle (Self),
         [Enable_Argument'Address], System.Null_Address);
   end Set_Use_Custom_Data;

   Is_Using_Custom_Data_Bind : Runtime.Method_Cache;

   function Is_Using_Custom_Data (Self : Godot.MultiMesh.MultiMesh) return Boolean is
      Result : aliased Interfaces.Unsigned_8 := 0;
   begin
      Runtime.Call (Is_Using_Custom_Data_Bind, "MultiMesh", "is_using_custom_data", 36873697, Godot.Handle (Self),
         Runtime.NO_ARGUMENTS, Result'Address);
      return Result /= 0;
   end Is_Using_Custom_Data;

   Set_Transform_Format_Bind : Runtime.Method_Cache;

   procedure Set_Transform_Format (Self : Godot.MultiMesh.MultiMesh; Format : Godot.MultiMesh.TransformFormat) is
      Format_Argument : aliased constant Interfaces.Integer_64 := Godot.MultiMesh.TransformFormat'Enum_Rep (Format);
   begin
      Runtime.Call (Set_Transform_Format_Bind, "MultiMesh", "set_transform_format", 2404750322, Godot.Handle (Self),
         [Format_Argument'Address], System.Null_Address);
   end Set_Transform_Format;

   Get_Transform_Format_Bind : Runtime.Method_Cache;

   function Get_Transform_Format (Self : Godot.MultiMesh.MultiMesh) return Godot.MultiMesh.TransformFormat is
      Result : aliased Interfaces.Integer_64 := 0;
   begin
      Runtime.Call (Get_Transform_Format_Bind, "MultiMesh", "get_transform_format", 2444156481, Godot.Handle (Self),
         Runtime.NO_ARGUMENTS, Result'Address);
      return Godot.MultiMesh.TransformFormat'Enum_Val (Result);
   end Get_Transform_Format;

   Set_Instance_Count_Bind : Runtime.Method_Cache;

   procedure Set_Instance_Count (Self : Godot.MultiMesh.MultiMesh; Count : Integer) is
      Count_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Count);
   begin
      Runtime.Call (Set_Instance_Count_Bind, "MultiMesh", "set_instance_count", 1286410249, Godot.Handle (Self),
         [Count_Argument'Address], System.Null_Address);
   end Set_Instance_Count;

   Get_Instance_Count_Bind : Runtime.Method_Cache;

   function Get_Instance_Count (Self : Godot.MultiMesh.MultiMesh) return Integer is
      Result : aliased Interfaces.Integer_64 := 0;
   begin
      Runtime.Call (Get_Instance_Count_Bind, "MultiMesh", "get_instance_count", 3905245786, Godot.Handle (Self),
         Runtime.NO_ARGUMENTS, Result'Address);
      return Integer (Result);
   end Get_Instance_Count;

   Set_Visible_Instance_Count_Bind : Runtime.Method_Cache;

   procedure Set_Visible_Instance_Count (Self : Godot.MultiMesh.MultiMesh; Count : Integer) is
      Count_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Count);
   begin
      Runtime.Call (Set_Visible_Instance_Count_Bind, "MultiMesh", "set_visible_instance_count", 1286410249,
         Godot.Handle (Self), [Count_Argument'Address], System.Null_Address);
   end Set_Visible_Instance_Count;

   Get_Visible_Instance_Count_Bind : Runtime.Method_Cache;

   function Get_Visible_Instance_Count (Self : Godot.MultiMesh.MultiMesh) return Integer is
      Result : aliased Interfaces.Integer_64 := 0;
   begin
      Runtime.Call (Get_Visible_Instance_Count_Bind, "MultiMesh", "get_visible_instance_count", 3905245786,
         Godot.Handle (Self), Runtime.NO_ARGUMENTS, Result'Address);
      return Integer (Result);
   end Get_Visible_Instance_Count;

   Set_Physics_Interpolation_Quality_Bind : Runtime.Method_Cache;

   procedure Set_Physics_Interpolation_Quality
     (Self    : Godot.MultiMesh.MultiMesh;
      Quality : Godot.MultiMesh.PhysicsInterpolationQuality) is
      Quality_Argument : aliased constant Interfaces.Integer_64 :=
        Godot.MultiMesh.PhysicsInterpolationQuality'Enum_Rep (Quality);
   begin
      Runtime.Call (Set_Physics_Interpolation_Quality_Bind, "MultiMesh", "set_physics_interpolation_quality",
         1819488408, Godot.Handle (Self), [Quality_Argument'Address], System.Null_Address);
   end Set_Physics_Interpolation_Quality;

   Get_Physics_Interpolation_Quality_Bind : Runtime.Method_Cache;

   function Get_Physics_Interpolation_Quality
     (Self : Godot.MultiMesh.MultiMesh) return Godot.MultiMesh.PhysicsInterpolationQuality is
      Result : aliased Interfaces.Integer_64 := 0;
   begin
      Runtime.Call (Get_Physics_Interpolation_Quality_Bind, "MultiMesh", "get_physics_interpolation_quality",
         1465701882, Godot.Handle (Self), Runtime.NO_ARGUMENTS, Result'Address);
      return Godot.MultiMesh.PhysicsInterpolationQuality'Enum_Val (Result);
   end Get_Physics_Interpolation_Quality;

   Set_Instance_Transform_Bind : Runtime.Method_Cache;

   procedure Set_Instance_Transform
     (Self      : Godot.MultiMesh.MultiMesh;
      Instance  : Integer;
      Transform : Godot.Transform3D) is
      Instance_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Instance);
      Transform_Argument : aliased constant Godot.Transform3D := Transform;
   begin
      Runtime.Call (Set_Instance_Transform_Bind, "MultiMesh", "set_instance_transform", 3616898986,
         Godot.Handle (Self), [Instance_Argument'Address, Transform_Argument'Address], System.Null_Address);
   end Set_Instance_Transform;

   Set_Instance_Transform_2d_Bind : Runtime.Method_Cache;

   procedure Set_Instance_Transform_2d
     (Self      : Godot.MultiMesh.MultiMesh;
      Instance  : Integer;
      Transform : Godot.Transform2D) is
      Instance_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Instance);
      Transform_Argument : aliased constant Godot.Transform2D := Transform;
   begin
      Runtime.Call (Set_Instance_Transform_2d_Bind, "MultiMesh", "set_instance_transform_2d", 30160968,
         Godot.Handle (Self), [Instance_Argument'Address, Transform_Argument'Address], System.Null_Address);
   end Set_Instance_Transform_2d;

   Get_Instance_Transform_Bind : Runtime.Method_Cache;

   function Get_Instance_Transform (Self : Godot.MultiMesh.MultiMesh; Instance : Integer) return Godot.Transform3D is
      Instance_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Instance);
      Result : aliased Godot.Transform3D;
   begin
      Runtime.Call (Get_Instance_Transform_Bind, "MultiMesh", "get_instance_transform", 1965739696,
         Godot.Handle (Self), [Instance_Argument'Address], Result'Address);
      return Result;
   end Get_Instance_Transform;

   Get_Instance_Transform_2d_Bind : Runtime.Method_Cache;

   function Get_Instance_Transform_2d (Self : Godot.MultiMesh.MultiMesh; Instance : Integer) return Godot.Transform2D is
      Instance_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Instance);
      Result : aliased Godot.Transform2D;
   begin
      Runtime.Call (Get_Instance_Transform_2d_Bind, "MultiMesh", "get_instance_transform_2d", 3836996910,
         Godot.Handle (Self), [Instance_Argument'Address], Result'Address);
      return Result;
   end Get_Instance_Transform_2d;

   Set_Instance_Color_Bind : Runtime.Method_Cache;

   procedure Set_Instance_Color
     (Self        : Godot.MultiMesh.MultiMesh;
      Instance    : Integer;
      Color_Value : Godot.Color) is
      Instance_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Instance);
      Color_Value_Argument : aliased constant Godot.Color := Color_Value;
   begin
      Runtime.Call (Set_Instance_Color_Bind, "MultiMesh", "set_instance_color", 2878471219, Godot.Handle (Self),
         [Instance_Argument'Address, Color_Value_Argument'Address], System.Null_Address);
   end Set_Instance_Color;

   Get_Instance_Color_Bind : Runtime.Method_Cache;

   function Get_Instance_Color (Self : Godot.MultiMesh.MultiMesh; Instance : Integer) return Godot.Color is
      Instance_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Instance);
      Result : aliased Godot.Color;
   begin
      Runtime.Call (Get_Instance_Color_Bind, "MultiMesh", "get_instance_color", 3457211756, Godot.Handle (Self),
         [Instance_Argument'Address], Result'Address);
      return Result;
   end Get_Instance_Color;

   Set_Instance_Custom_Data_Bind : Runtime.Method_Cache;

   procedure Set_Instance_Custom_Data
     (Self        : Godot.MultiMesh.MultiMesh;
      Instance    : Integer;
      Custom_Data : Godot.Color) is
      Instance_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Instance);
      Custom_Data_Argument : aliased constant Godot.Color := Custom_Data;
   begin
      Runtime.Call (Set_Instance_Custom_Data_Bind, "MultiMesh", "set_instance_custom_data", 2878471219,
         Godot.Handle (Self), [Instance_Argument'Address, Custom_Data_Argument'Address], System.Null_Address);
   end Set_Instance_Custom_Data;

   Get_Instance_Custom_Data_Bind : Runtime.Method_Cache;

   function Get_Instance_Custom_Data (Self : Godot.MultiMesh.MultiMesh; Instance : Integer) return Godot.Color is
      Instance_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Instance);
      Result : aliased Godot.Color;
   begin
      Runtime.Call (Get_Instance_Custom_Data_Bind, "MultiMesh", "get_instance_custom_data", 3457211756,
         Godot.Handle (Self), [Instance_Argument'Address], Result'Address);
      return Result;
   end Get_Instance_Custom_Data;

   Reset_Instance_Physics_Interpolation_Bind : Runtime.Method_Cache;

   procedure Reset_Instance_Physics_Interpolation (Self : Godot.MultiMesh.MultiMesh; Instance : Integer) is
      Instance_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Instance);
   begin
      Runtime.Call (Reset_Instance_Physics_Interpolation_Bind, "MultiMesh", "reset_instance_physics_interpolation",
         1286410249, Godot.Handle (Self), [Instance_Argument'Address], System.Null_Address);
   end Reset_Instance_Physics_Interpolation;

   Reset_Instances_Physics_Interpolation_Bind : Runtime.Method_Cache;

   procedure Reset_Instances_Physics_Interpolation (Self : Godot.MultiMesh.MultiMesh) is
   begin
      Runtime.Call (Reset_Instances_Physics_Interpolation_Bind, "MultiMesh", "reset_instances_physics_interpolation",
         3218959716, Godot.Handle (Self), Runtime.NO_ARGUMENTS, System.Null_Address);
   end Reset_Instances_Physics_Interpolation;

   Set_Custom_Aabb_Bind : Runtime.Method_Cache;

   procedure Set_Custom_Aabb (Self : Godot.MultiMesh.MultiMesh; Aabb_Value : Godot.AABB) is
      Aabb_Value_Argument : aliased constant Godot.AABB := Aabb_Value;
   begin
      Runtime.Call (Set_Custom_Aabb_Bind, "MultiMesh", "set_custom_aabb", 259215842, Godot.Handle (Self),
         [Aabb_Value_Argument'Address], System.Null_Address);
   end Set_Custom_Aabb;

   Get_Custom_Aabb_Bind : Runtime.Method_Cache;

   function Get_Custom_Aabb (Self : Godot.MultiMesh.MultiMesh) return Godot.AABB is
      Result : aliased Godot.AABB;
   begin
      Runtime.Call (Get_Custom_Aabb_Bind, "MultiMesh", "get_custom_aabb", 1068685055, Godot.Handle (Self),
         Runtime.NO_ARGUMENTS, Result'Address);
      return Result;
   end Get_Custom_Aabb;

   Get_Aabb_Bind : Runtime.Method_Cache;

   function Get_Aabb (Self : Godot.MultiMesh.MultiMesh) return Godot.AABB is
      Result : aliased Godot.AABB;
   begin
      Runtime.Call (Get_Aabb_Bind, "MultiMesh", "get_aabb", 1068685055, Godot.Handle (Self), Runtime.NO_ARGUMENTS,
         Result'Address);
      return Result;
   end Get_Aabb;

   Get_Buffer_Bind : Runtime.Method_Cache;

   function Get_Buffer (Self : Godot.MultiMesh.MultiMesh) return Godot.PackedFloat32Array is
      Result : aliased Godot.PackedFloat32Array;
   begin
      Runtime.Call (Get_Buffer_Bind, "MultiMesh", "get_buffer", 675695659, Godot.Handle (Self), Runtime.NO_ARGUMENTS,
         Result.Value.Native'Address);
      return Result;
   end Get_Buffer;

   Set_Buffer_Bind : Runtime.Method_Cache;

   procedure Set_Buffer (Self : Godot.MultiMesh.MultiMesh; Buffer : Godot.PackedFloat32Array) is
   begin
      Runtime.Call (Set_Buffer_Bind, "MultiMesh", "set_buffer", 2899603908, Godot.Handle (Self),
         [Buffer.Value.Native'Address], System.Null_Address);
   end Set_Buffer;

   Set_Buffer_Interpolated_Bind : Runtime.Method_Cache;

   procedure Set_Buffer_Interpolated
     (Self        : Godot.MultiMesh.MultiMesh;
      Buffer_Curr : Godot.PackedFloat32Array;
      Buffer_Prev : Godot.PackedFloat32Array) is
   begin
      Runtime.Call (Set_Buffer_Interpolated_Bind, "MultiMesh", "set_buffer_interpolated", 3514430332,
         Godot.Handle (Self), [Buffer_Curr.Value.Native'Address, Buffer_Prev.Value.Native'Address],
         System.Null_Address);
   end Set_Buffer_Interpolated;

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
      Setup_Local_To_Scene_Callback :
        access procedure
          (Self : in out Extended) := Setup_Local_To_Scene;
      procedure Setup_Local_To_Scene_Thunk
        is new Godot.Virtuals.Resource.Setup_Local_To_Scene
          (Extended, Setup_Local_To_Scene_Callback);
      Get_Rid_Callback :
        access function
          (Self : in out Extended)
          return Godot.RID := Get_Rid;
      procedure Get_Rid_Thunk
        is new Godot.Virtuals.Resource.Get_Rid
          (Extended, Get_Rid_Callback);
      Reset_State_Callback :
        access procedure
          (Self : in out Extended) := Reset_State;
      procedure Reset_State_Thunk
        is new Godot.Virtuals.Resource.Reset_State
          (Extended, Reset_State_Callback);
      Set_Path_Cache_Callback :
        access procedure
          (Self : in out Extended;
           Path : Godot.GString) := Set_Path_Cache;
      procedure Set_Path_Cache_Thunk
        is new Godot.Virtuals.Resource.Set_Path_Cache
          (Extended, Set_Path_Cache_Callback);
      pragma Warnings (On, "*is not modified, could be declared constant");

      procedure Register is
      begin
         Class := Registry.New_Class (Name, "MultiMesh", New_Instance'Unrestricted_Access,
           Free_Instance'Unrestricted_Access, Runs_In_Editor);
         if Setup_Local_To_Scene /= null then
            Registry.Add_Virtual (Class, "_setup_local_to_scene", Setup_Local_To_Scene_Thunk'Unrestricted_Access);
         end if;
         if Get_Rid /= null then
            Registry.Add_Virtual (Class, "_get_rid", Get_Rid_Thunk'Unrestricted_Access);
         end if;
         if Reset_State /= null then
            Registry.Add_Virtual (Class, "_reset_state", Reset_State_Thunk'Unrestricted_Access);
         end if;
         if Set_Path_Cache /= null then
            Registry.Add_Virtual (Class, "_set_path_cache", Set_Path_Cache_Thunk'Unrestricted_Access);
         end if;
         Registry.Register (Class);
      end Register;

      function Get (Item : Godot.Wrapper'Class) return access Extended is
        (Conversions.To_Pointer (Registry.Instance_Of (Godot.Handle (Item), Class)));

   end Extension;

   procedure Register is
   begin
      Runtime.Register_Class ("MultiMesh", Godot.MultiMesh.MultiMesh'Tag, Make'Access);
   end Register;

begin
   Register;
end Godot.MultiMesh;
