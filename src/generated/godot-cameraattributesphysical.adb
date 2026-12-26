--  GENERATED from extension_api.json by tools/generate.py. DO NOT EDIT.
--  Regenerate with: make generate

with Godot.Runtime;
with Godot.Virtuals;
with Interfaces;
with System;
with Ada.Unchecked_Deallocation;
with System.Address_To_Access_Conversions;
with Godot.Registry;
with Godot.Virtuals.Resource;

package body Godot.CameraAttributesPhysical is

   pragma Warnings (Off, "use clause for type*");
   use type Interfaces.Integer_64;
   use type Interfaces.Unsigned_8;
   pragma Warnings (On, "use clause for type*");

   function Make (Handle : System.Address; Counted : Boolean) return Godot.Wrapper'Class is
   begin
      return Result : Godot.CameraAttributesPhysical.CameraAttributesPhysical do
         Godot.Wrapper (Result).Handle := Handle;
         Godot.Wrapper (Result).Counted := Counted;
      end return;
   end Make;

   function Create return CameraAttributesPhysical'Class is
   begin
      return CameraAttributesPhysical'Class (Runtime.Construct_Object ("CameraAttributesPhysical",
        CameraAttributesPhysical'Tag, Counted => True));
   end Create;

   Set_Aperture_Bind : Runtime.Method_Cache;

   procedure Set_Aperture (Self : Godot.CameraAttributesPhysical.CameraAttributesPhysical; Aperture : Float) is
      Aperture_Argument : aliased constant Long_Float := Long_Float (Aperture);
   begin
      Runtime.Call (Set_Aperture_Bind, "CameraAttributesPhysical", "set_aperture", 373806689, Godot.Handle (Self),
         [Aperture_Argument'Address], System.Null_Address);
   end Set_Aperture;

   Get_Aperture_Bind : Runtime.Method_Cache;

   function Get_Aperture (Self : Godot.CameraAttributesPhysical.CameraAttributesPhysical) return Float is
      Result : aliased Long_Float := 0.0;
   begin
      Runtime.Call (Get_Aperture_Bind, "CameraAttributesPhysical", "get_aperture", 1740695150, Godot.Handle (Self),
         Runtime.NO_ARGUMENTS, Result'Address);
      return Float (Result);
   end Get_Aperture;

   Set_Shutter_Speed_Bind : Runtime.Method_Cache;

   procedure Set_Shutter_Speed
     (Self          : Godot.CameraAttributesPhysical.CameraAttributesPhysical;
      Shutter_Speed : Float) is
      Shutter_Speed_Argument : aliased constant Long_Float := Long_Float (Shutter_Speed);
   begin
      Runtime.Call (Set_Shutter_Speed_Bind, "CameraAttributesPhysical", "set_shutter_speed", 373806689,
         Godot.Handle (Self), [Shutter_Speed_Argument'Address], System.Null_Address);
   end Set_Shutter_Speed;

   Get_Shutter_Speed_Bind : Runtime.Method_Cache;

   function Get_Shutter_Speed (Self : Godot.CameraAttributesPhysical.CameraAttributesPhysical) return Float is
      Result : aliased Long_Float := 0.0;
   begin
      Runtime.Call (Get_Shutter_Speed_Bind, "CameraAttributesPhysical", "get_shutter_speed", 1740695150,
         Godot.Handle (Self), Runtime.NO_ARGUMENTS, Result'Address);
      return Float (Result);
   end Get_Shutter_Speed;

   Set_Focal_Length_Bind : Runtime.Method_Cache;

   procedure Set_Focal_Length (Self : Godot.CameraAttributesPhysical.CameraAttributesPhysical; Focal_Length : Float) is
      Focal_Length_Argument : aliased constant Long_Float := Long_Float (Focal_Length);
   begin
      Runtime.Call (Set_Focal_Length_Bind, "CameraAttributesPhysical", "set_focal_length", 373806689,
         Godot.Handle (Self), [Focal_Length_Argument'Address], System.Null_Address);
   end Set_Focal_Length;

   Get_Focal_Length_Bind : Runtime.Method_Cache;

   function Get_Focal_Length (Self : Godot.CameraAttributesPhysical.CameraAttributesPhysical) return Float is
      Result : aliased Long_Float := 0.0;
   begin
      Runtime.Call (Get_Focal_Length_Bind, "CameraAttributesPhysical", "get_focal_length", 1740695150,
         Godot.Handle (Self), Runtime.NO_ARGUMENTS, Result'Address);
      return Float (Result);
   end Get_Focal_Length;

   Set_Focus_Distance_Bind : Runtime.Method_Cache;

   procedure Set_Focus_Distance
     (Self           : Godot.CameraAttributesPhysical.CameraAttributesPhysical;
      Focus_Distance : Float) is
      Focus_Distance_Argument : aliased constant Long_Float := Long_Float (Focus_Distance);
   begin
      Runtime.Call (Set_Focus_Distance_Bind, "CameraAttributesPhysical", "set_focus_distance", 373806689,
         Godot.Handle (Self), [Focus_Distance_Argument'Address], System.Null_Address);
   end Set_Focus_Distance;

   Get_Focus_Distance_Bind : Runtime.Method_Cache;

   function Get_Focus_Distance (Self : Godot.CameraAttributesPhysical.CameraAttributesPhysical) return Float is
      Result : aliased Long_Float := 0.0;
   begin
      Runtime.Call (Get_Focus_Distance_Bind, "CameraAttributesPhysical", "get_focus_distance", 1740695150,
         Godot.Handle (Self), Runtime.NO_ARGUMENTS, Result'Address);
      return Float (Result);
   end Get_Focus_Distance;

   Set_Near_Bind : Runtime.Method_Cache;

   procedure Set_Near (Self : Godot.CameraAttributesPhysical.CameraAttributesPhysical; Near : Float) is
      Near_Argument : aliased constant Long_Float := Long_Float (Near);
   begin
      Runtime.Call (Set_Near_Bind, "CameraAttributesPhysical", "set_near", 373806689, Godot.Handle (Self),
         [Near_Argument'Address], System.Null_Address);
   end Set_Near;

   Get_Near_Bind : Runtime.Method_Cache;

   function Get_Near (Self : Godot.CameraAttributesPhysical.CameraAttributesPhysical) return Float is
      Result : aliased Long_Float := 0.0;
   begin
      Runtime.Call (Get_Near_Bind, "CameraAttributesPhysical", "get_near", 1740695150, Godot.Handle (Self),
         Runtime.NO_ARGUMENTS, Result'Address);
      return Float (Result);
   end Get_Near;

   Set_Far_Bind : Runtime.Method_Cache;

   procedure Set_Far (Self : Godot.CameraAttributesPhysical.CameraAttributesPhysical; Far : Float) is
      Far_Argument : aliased constant Long_Float := Long_Float (Far);
   begin
      Runtime.Call (Set_Far_Bind, "CameraAttributesPhysical", "set_far", 373806689, Godot.Handle (Self),
         [Far_Argument'Address], System.Null_Address);
   end Set_Far;

   Get_Far_Bind : Runtime.Method_Cache;

   function Get_Far (Self : Godot.CameraAttributesPhysical.CameraAttributesPhysical) return Float is
      Result : aliased Long_Float := 0.0;
   begin
      Runtime.Call (Get_Far_Bind, "CameraAttributesPhysical", "get_far", 1740695150, Godot.Handle (Self),
         Runtime.NO_ARGUMENTS, Result'Address);
      return Float (Result);
   end Get_Far;

   Get_Fov_Bind : Runtime.Method_Cache;

   function Get_Fov (Self : Godot.CameraAttributesPhysical.CameraAttributesPhysical) return Float is
      Result : aliased Long_Float := 0.0;
   begin
      Runtime.Call (Get_Fov_Bind, "CameraAttributesPhysical", "get_fov", 1740695150, Godot.Handle (Self),
         Runtime.NO_ARGUMENTS, Result'Address);
      return Float (Result);
   end Get_Fov;

   Set_Auto_Exposure_Max_Exposure_Value_Bind : Runtime.Method_Cache;

   procedure Set_Auto_Exposure_Max_Exposure_Value
     (Self               : Godot.CameraAttributesPhysical.CameraAttributesPhysical;
      Exposure_Value_Max : Float) is
      Exposure_Value_Max_Argument : aliased constant Long_Float := Long_Float (Exposure_Value_Max);
   begin
      Runtime.Call (Set_Auto_Exposure_Max_Exposure_Value_Bind, "CameraAttributesPhysical",
         "set_auto_exposure_max_exposure_value", 373806689, Godot.Handle (Self),
         [Exposure_Value_Max_Argument'Address], System.Null_Address);
   end Set_Auto_Exposure_Max_Exposure_Value;

   Get_Auto_Exposure_Max_Exposure_Value_Bind : Runtime.Method_Cache;

   function Get_Auto_Exposure_Max_Exposure_Value
     (Self : Godot.CameraAttributesPhysical.CameraAttributesPhysical) return Float is
      Result : aliased Long_Float := 0.0;
   begin
      Runtime.Call (Get_Auto_Exposure_Max_Exposure_Value_Bind, "CameraAttributesPhysical",
         "get_auto_exposure_max_exposure_value", 1740695150, Godot.Handle (Self), Runtime.NO_ARGUMENTS, Result'Address);
      return Float (Result);
   end Get_Auto_Exposure_Max_Exposure_Value;

   Set_Auto_Exposure_Min_Exposure_Value_Bind : Runtime.Method_Cache;

   procedure Set_Auto_Exposure_Min_Exposure_Value
     (Self               : Godot.CameraAttributesPhysical.CameraAttributesPhysical;
      Exposure_Value_Min : Float) is
      Exposure_Value_Min_Argument : aliased constant Long_Float := Long_Float (Exposure_Value_Min);
   begin
      Runtime.Call (Set_Auto_Exposure_Min_Exposure_Value_Bind, "CameraAttributesPhysical",
         "set_auto_exposure_min_exposure_value", 373806689, Godot.Handle (Self),
         [Exposure_Value_Min_Argument'Address], System.Null_Address);
   end Set_Auto_Exposure_Min_Exposure_Value;

   Get_Auto_Exposure_Min_Exposure_Value_Bind : Runtime.Method_Cache;

   function Get_Auto_Exposure_Min_Exposure_Value
     (Self : Godot.CameraAttributesPhysical.CameraAttributesPhysical) return Float is
      Result : aliased Long_Float := 0.0;
   begin
      Runtime.Call (Get_Auto_Exposure_Min_Exposure_Value_Bind, "CameraAttributesPhysical",
         "get_auto_exposure_min_exposure_value", 1740695150, Godot.Handle (Self), Runtime.NO_ARGUMENTS, Result'Address);
      return Float (Result);
   end Get_Auto_Exposure_Min_Exposure_Value;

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
         Class := Registry.New_Class (Name, "CameraAttributesPhysical", New_Instance'Unrestricted_Access,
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
      Runtime.Register_Class ("CameraAttributesPhysical", Godot.CameraAttributesPhysical.CameraAttributesPhysical'Tag,
        Make'Access);
   end Register;

begin
   Register;
end Godot.CameraAttributesPhysical;
