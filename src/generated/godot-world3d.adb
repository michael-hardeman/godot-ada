--  GENERATED from extension_api.json by tools/generate.py. DO NOT EDIT.
--  Regenerate with: make generate

with Godot.CameraAttributes;
with Godot.Environment;
with Godot.PhysicsDirectSpaceState3D;
with Godot.Runtime;
with Godot.Virtuals;
with Interfaces;
with System;
with Ada.Unchecked_Deallocation;
with System.Address_To_Access_Conversions;
with Godot.Registry;
with Godot.Virtuals.Resource;

package body Godot.World3D is

   pragma Warnings (Off, "use clause for type*");
   use type Interfaces.Integer_64;
   use type Interfaces.Unsigned_8;
   pragma Warnings (On, "use clause for type*");

   function Make (Handle : System.Address; Counted : Boolean) return Godot.Wrapper'Class is
   begin
      return Result : Godot.World3D.World3D do
         Godot.Wrapper (Result).Handle := Handle;
         Godot.Wrapper (Result).Counted := Counted;
      end return;
   end Make;

   function Create return World3D'Class is
   begin
      return World3D'Class (Runtime.Construct_Object ("World3D", World3D'Tag, Counted => True));
   end Create;

   Get_Space_Bind : Runtime.Method_Cache;

   function Get_Space (Self : Godot.World3D.World3D) return Godot.RID is
      Result : aliased Godot.RID;
   begin
      Runtime.Call (Get_Space_Bind, "World3D", "get_space", 2944877500, Godot.Handle (Self), Runtime.NO_ARGUMENTS,
         Result'Address);
      return Result;
   end Get_Space;

   Get_Navigation_Map_Bind : Runtime.Method_Cache;

   function Get_Navigation_Map (Self : Godot.World3D.World3D) return Godot.RID is
      Result : aliased Godot.RID;
   begin
      Runtime.Call (Get_Navigation_Map_Bind, "World3D", "get_navigation_map", 2944877500, Godot.Handle (Self),
         Runtime.NO_ARGUMENTS, Result'Address);
      return Result;
   end Get_Navigation_Map;

   Get_Scenario_Bind : Runtime.Method_Cache;

   function Get_Scenario (Self : Godot.World3D.World3D) return Godot.RID is
      Result : aliased Godot.RID;
   begin
      Runtime.Call (Get_Scenario_Bind, "World3D", "get_scenario", 2944877500, Godot.Handle (Self),
         Runtime.NO_ARGUMENTS, Result'Address);
      return Result;
   end Get_Scenario;

   Set_Environment_Bind : Runtime.Method_Cache;

   procedure Set_Environment (Self : Godot.World3D.World3D; Env : Godot.Environment.Environment'Class) is
      Env_Argument : aliased constant System.Address := Godot.Handle (Env);
   begin
      Runtime.Call (Set_Environment_Bind, "World3D", "set_environment", 4143518816, Godot.Handle (Self),
         [Env_Argument'Address], System.Null_Address);
   end Set_Environment;

   Get_Environment_Bind : Runtime.Method_Cache;

   function Get_Environment (Self : Godot.World3D.World3D) return Godot.Environment.Environment'Class is
      Result : aliased System.Address := System.Null_Address;
   begin
      Runtime.Call (Get_Environment_Bind, "World3D", "get_environment", 3082064660, Godot.Handle (Self),
         Runtime.NO_ARGUMENTS, Result'Address);
      return Godot.Environment.Environment'Class (Runtime.Wrap (Result, Godot.Environment.Environment'Tag,
         Counted => True, Owned => True));
   end Get_Environment;

   Set_Fallback_Environment_Bind : Runtime.Method_Cache;

   procedure Set_Fallback_Environment (Self : Godot.World3D.World3D; Env : Godot.Environment.Environment'Class) is
      Env_Argument : aliased constant System.Address := Godot.Handle (Env);
   begin
      Runtime.Call (Set_Fallback_Environment_Bind, "World3D", "set_fallback_environment", 4143518816,
         Godot.Handle (Self), [Env_Argument'Address], System.Null_Address);
   end Set_Fallback_Environment;

   Get_Fallback_Environment_Bind : Runtime.Method_Cache;

   function Get_Fallback_Environment (Self : Godot.World3D.World3D) return Godot.Environment.Environment'Class is
      Result : aliased System.Address := System.Null_Address;
   begin
      Runtime.Call (Get_Fallback_Environment_Bind, "World3D", "get_fallback_environment", 3082064660,
         Godot.Handle (Self), Runtime.NO_ARGUMENTS, Result'Address);
      return Godot.Environment.Environment'Class (Runtime.Wrap (Result, Godot.Environment.Environment'Tag,
         Counted => True, Owned => True));
   end Get_Fallback_Environment;

   Set_Camera_Attributes_Bind : Runtime.Method_Cache;

   procedure Set_Camera_Attributes
     (Self       : Godot.World3D.World3D;
      Attributes : Godot.CameraAttributes.CameraAttributes'Class) is
      Attributes_Argument : aliased constant System.Address := Godot.Handle (Attributes);
   begin
      Runtime.Call (Set_Camera_Attributes_Bind, "World3D", "set_camera_attributes", 2817810567, Godot.Handle (Self),
         [Attributes_Argument'Address], System.Null_Address);
   end Set_Camera_Attributes;

   Get_Camera_Attributes_Bind : Runtime.Method_Cache;

   function Get_Camera_Attributes (Self : Godot.World3D.World3D) return Godot.CameraAttributes.CameraAttributes'Class is
      Result : aliased System.Address := System.Null_Address;
   begin
      Runtime.Call (Get_Camera_Attributes_Bind, "World3D", "get_camera_attributes", 3921283215, Godot.Handle (Self),
         Runtime.NO_ARGUMENTS, Result'Address);
      return Godot.CameraAttributes.CameraAttributes'Class (Runtime.Wrap (Result,
         Godot.CameraAttributes.CameraAttributes'Tag, Counted => True, Owned => True));
   end Get_Camera_Attributes;

   Get_Direct_Space_State_Bind : Runtime.Method_Cache;

   function Get_Direct_Space_State
     (Self : Godot.World3D.World3D) return Godot.PhysicsDirectSpaceState3D.PhysicsDirectSpaceState3D'Class is
      Result : aliased System.Address := System.Null_Address;
   begin
      Runtime.Call (Get_Direct_Space_State_Bind, "World3D", "get_direct_space_state", 2069328350, Godot.Handle (Self),
         Runtime.NO_ARGUMENTS, Result'Address);
      return Godot.PhysicsDirectSpaceState3D.PhysicsDirectSpaceState3D'Class (Runtime.Wrap (Result,
         Godot.PhysicsDirectSpaceState3D.PhysicsDirectSpaceState3D'Tag, Counted => False, Owned => True));
   end Get_Direct_Space_State;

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
         Class := Registry.New_Class (Name, "World3D", New_Instance'Unrestricted_Access,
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
      Runtime.Register_Class ("World3D", Godot.World3D.World3D'Tag, Make'Access);
   end Register;

begin
   Register;
end Godot.World3D;
