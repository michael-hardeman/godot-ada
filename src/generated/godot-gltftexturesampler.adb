--  GENERATED from extension_api.json by tools/generate.py. DO NOT EDIT.
--  Regenerate with: make generate

with Godot.Runtime;
with Godot.Virtuals;
with Interfaces;
with System;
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
      return GLTFTextureSampler'Class (Runtime.Construct_Object ("GLTFTextureSampler", GLTFTextureSampler'Tag));
   end Create;

   Get_Mag_Filter_Bind : Runtime.Method_Cache;

   function Get_Mag_Filter (Self : Godot.GLTFTextureSampler.GLTFTextureSampler) return Integer is
      Result : aliased Interfaces.Integer_64 := 0;
   begin
      Runtime.Call (Get_Mag_Filter_Bind, "GLTFTextureSampler", "get_mag_filter", 3905245786,
         Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, Result'Address);
      return Integer (Result);
   end Get_Mag_Filter;

   Set_Mag_Filter_Bind : Runtime.Method_Cache;

   procedure Set_Mag_Filter (Self : Godot.GLTFTextureSampler.GLTFTextureSampler; Filter_Mode : Integer) is
      Filter_Mode_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Filter_Mode);
   begin
      Runtime.Call (Set_Mag_Filter_Bind, "GLTFTextureSampler", "set_mag_filter", 1286410249,
         Runtime.Not_Null (Godot.Handle (Self)), [Filter_Mode_Argument'Address], System.Null_Address);
   end Set_Mag_Filter;

   Get_Min_Filter_Bind : Runtime.Method_Cache;

   function Get_Min_Filter (Self : Godot.GLTFTextureSampler.GLTFTextureSampler) return Integer is
      Result : aliased Interfaces.Integer_64 := 0;
   begin
      Runtime.Call (Get_Min_Filter_Bind, "GLTFTextureSampler", "get_min_filter", 3905245786,
         Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, Result'Address);
      return Integer (Result);
   end Get_Min_Filter;

   Set_Min_Filter_Bind : Runtime.Method_Cache;

   procedure Set_Min_Filter (Self : Godot.GLTFTextureSampler.GLTFTextureSampler; Filter_Mode : Integer) is
      Filter_Mode_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Filter_Mode);
   begin
      Runtime.Call (Set_Min_Filter_Bind, "GLTFTextureSampler", "set_min_filter", 1286410249,
         Runtime.Not_Null (Godot.Handle (Self)), [Filter_Mode_Argument'Address], System.Null_Address);
   end Set_Min_Filter;

   Get_Wrap_S_Bind : Runtime.Method_Cache;

   function Get_Wrap_S (Self : Godot.GLTFTextureSampler.GLTFTextureSampler) return Integer is
      Result : aliased Interfaces.Integer_64 := 0;
   begin
      Runtime.Call (Get_Wrap_S_Bind, "GLTFTextureSampler", "get_wrap_s", 3905245786,
         Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, Result'Address);
      return Integer (Result);
   end Get_Wrap_S;

   Set_Wrap_S_Bind : Runtime.Method_Cache;

   procedure Set_Wrap_S (Self : Godot.GLTFTextureSampler.GLTFTextureSampler; Wrap_Mode : Integer) is
      Wrap_Mode_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Wrap_Mode);
   begin
      Runtime.Call (Set_Wrap_S_Bind, "GLTFTextureSampler", "set_wrap_s", 1286410249,
         Runtime.Not_Null (Godot.Handle (Self)), [Wrap_Mode_Argument'Address], System.Null_Address);
   end Set_Wrap_S;

   Get_Wrap_T_Bind : Runtime.Method_Cache;

   function Get_Wrap_T (Self : Godot.GLTFTextureSampler.GLTFTextureSampler) return Integer is
      Result : aliased Interfaces.Integer_64 := 0;
   begin
      Runtime.Call (Get_Wrap_T_Bind, "GLTFTextureSampler", "get_wrap_t", 3905245786,
         Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, Result'Address);
      return Integer (Result);
   end Get_Wrap_T;

   Set_Wrap_T_Bind : Runtime.Method_Cache;

   procedure Set_Wrap_T (Self : Godot.GLTFTextureSampler.GLTFTextureSampler; Wrap_Mode : Integer) is
      Wrap_Mode_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Wrap_Mode);
   begin
      Runtime.Call (Set_Wrap_T_Bind, "GLTFTextureSampler", "set_wrap_t", 1286410249,
         Runtime.Not_Null (Godot.Handle (Self)), [Wrap_Mode_Argument'Address], System.Null_Address);
   end Set_Wrap_T;

   package body Extension is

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
         Shared.Start_Class;
         if Setup_Local_To_Scene /= null then
            Shared.Add_Virtual ("_setup_local_to_scene", Setup_Local_To_Scene_Thunk'Unrestricted_Access);
         end if;
         if Get_Rid /= null then
            Shared.Add_Virtual ("_get_rid", Get_Rid_Thunk'Unrestricted_Access);
         end if;
         if Reset_State /= null then
            Shared.Add_Virtual ("_reset_state", Reset_State_Thunk'Unrestricted_Access);
         end if;
         if Set_Path_Cache /= null then
            Shared.Add_Virtual ("_set_path_cache", Set_Path_Cache_Thunk'Unrestricted_Access);
         end if;
         Shared.Finish_Class;
      end Register;

   end Extension;

   procedure Register is
   begin
      Runtime.Register_Class ("GLTFTextureSampler", Godot.GLTFTextureSampler.GLTFTextureSampler'Tag, Make'Access,
        Counted => True);
   end Register;

begin
   Register;
end Godot.GLTFTextureSampler;
