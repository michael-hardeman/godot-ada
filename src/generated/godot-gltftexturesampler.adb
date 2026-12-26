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

package body Godot.GLTFTextureSampler is

   pragma Warnings (Off, "use clause for type*");
   use type Interfaces.Integer_64;
   use type Interfaces.Unsigned_8;
   pragma Warnings (On, "use clause for type*");

   function Make (Handle : System.Address; Counted : Boolean) return Godot.Wrapper'Class is
   begin
      return Result : Godot.GLTFTextureSampler.GLTFTextureSampler do
         Godot.Wrapper (Result).Handle := Handle;
         Godot.Wrapper (Result).Counted := Counted;
      end return;
   end Make;

   function Create return GLTFTextureSampler'Class is
   begin
      return GLTFTextureSampler'Class (Runtime.Construct_Object ("GLTFTextureSampler", GLTFTextureSampler'Tag,
        Counted => True));
   end Create;

   Get_Mag_Filter_Bind : Runtime.Method_Cache;

   function Get_Mag_Filter (Self : Godot.GLTFTextureSampler.GLTFTextureSampler) return Integer is
      Result : aliased Interfaces.Integer_64 := 0;
   begin
      Runtime.Call (Get_Mag_Filter_Bind, "GLTFTextureSampler", "get_mag_filter", 3905245786, Godot.Handle (Self),
         Runtime.NO_ARGUMENTS, Result'Address);
      return Integer (Result);
   end Get_Mag_Filter;

   Set_Mag_Filter_Bind : Runtime.Method_Cache;

   procedure Set_Mag_Filter (Self : Godot.GLTFTextureSampler.GLTFTextureSampler; Filter_Mode : Integer) is
      Filter_Mode_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Filter_Mode);
   begin
      Runtime.Call (Set_Mag_Filter_Bind, "GLTFTextureSampler", "set_mag_filter", 1286410249, Godot.Handle (Self),
         [Filter_Mode_Argument'Address], System.Null_Address);
   end Set_Mag_Filter;

   Get_Min_Filter_Bind : Runtime.Method_Cache;

   function Get_Min_Filter (Self : Godot.GLTFTextureSampler.GLTFTextureSampler) return Integer is
      Result : aliased Interfaces.Integer_64 := 0;
   begin
      Runtime.Call (Get_Min_Filter_Bind, "GLTFTextureSampler", "get_min_filter", 3905245786, Godot.Handle (Self),
         Runtime.NO_ARGUMENTS, Result'Address);
      return Integer (Result);
   end Get_Min_Filter;

   Set_Min_Filter_Bind : Runtime.Method_Cache;

   procedure Set_Min_Filter (Self : Godot.GLTFTextureSampler.GLTFTextureSampler; Filter_Mode : Integer) is
      Filter_Mode_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Filter_Mode);
   begin
      Runtime.Call (Set_Min_Filter_Bind, "GLTFTextureSampler", "set_min_filter", 1286410249, Godot.Handle (Self),
         [Filter_Mode_Argument'Address], System.Null_Address);
   end Set_Min_Filter;

   Get_Wrap_S_Bind : Runtime.Method_Cache;

   function Get_Wrap_S (Self : Godot.GLTFTextureSampler.GLTFTextureSampler) return Integer is
      Result : aliased Interfaces.Integer_64 := 0;
   begin
      Runtime.Call (Get_Wrap_S_Bind, "GLTFTextureSampler", "get_wrap_s", 3905245786, Godot.Handle (Self),
         Runtime.NO_ARGUMENTS, Result'Address);
      return Integer (Result);
   end Get_Wrap_S;

   Set_Wrap_S_Bind : Runtime.Method_Cache;

   procedure Set_Wrap_S (Self : Godot.GLTFTextureSampler.GLTFTextureSampler; Wrap_Mode : Integer) is
      Wrap_Mode_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Wrap_Mode);
   begin
      Runtime.Call (Set_Wrap_S_Bind, "GLTFTextureSampler", "set_wrap_s", 1286410249, Godot.Handle (Self),
         [Wrap_Mode_Argument'Address], System.Null_Address);
   end Set_Wrap_S;

   Get_Wrap_T_Bind : Runtime.Method_Cache;

   function Get_Wrap_T (Self : Godot.GLTFTextureSampler.GLTFTextureSampler) return Integer is
      Result : aliased Interfaces.Integer_64 := 0;
   begin
      Runtime.Call (Get_Wrap_T_Bind, "GLTFTextureSampler", "get_wrap_t", 3905245786, Godot.Handle (Self),
         Runtime.NO_ARGUMENTS, Result'Address);
      return Integer (Result);
   end Get_Wrap_T;

   Set_Wrap_T_Bind : Runtime.Method_Cache;

   procedure Set_Wrap_T (Self : Godot.GLTFTextureSampler.GLTFTextureSampler; Wrap_Mode : Integer) is
      Wrap_Mode_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Wrap_Mode);
   begin
      Runtime.Call (Set_Wrap_T_Bind, "GLTFTextureSampler", "set_wrap_t", 1286410249, Godot.Handle (Self),
         [Wrap_Mode_Argument'Address], System.Null_Address);
   end Set_Wrap_T;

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
         Class := Registry.New_Class (Name, "GLTFTextureSampler", New_Instance'Unrestricted_Access,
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
      Runtime.Register_Class ("GLTFTextureSampler", Godot.GLTFTextureSampler.GLTFTextureSampler'Tag, Make'Access);
   end Register;

begin
   Register;
end Godot.GLTFTextureSampler;
