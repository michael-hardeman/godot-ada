--  GENERATED from extension_api.json by tools/generate.py. DO NOT EDIT.
--  Regenerate with: make generate

with Godot.Runtime;
with Godot.TextureLayered;
with Godot.Virtuals;
with Interfaces;
with System;
with Godot.Virtuals.Resource;

package body Godot.LightmapGIData is

   pragma Warnings (Off, "use clause for type*");
   use type Interfaces.Integer_64;
   use type Interfaces.Unsigned_8;
   pragma Warnings (On, "use clause for type*");

   function Make (Handle : System.Address; Counted : Boolean) return Godot.Wrapper'Class is
   begin
      return Result : Godot.LightmapGIData.LightmapGIData do
         Godot.Wrapper (Result).Handle := Handle;
         Godot.Wrapper (Result).Counted := Counted;
      end return;
   end Make;

   function Create return LightmapGIData'Class is
   begin
      return LightmapGIData'Class (Runtime.Construct_Object ("LightmapGIData", LightmapGIData'Tag));
   end Create;

   Set_Lightmap_Textures_Bind : Runtime.Method_Cache;

   procedure Set_Lightmap_Textures (Self : Godot.LightmapGIData.LightmapGIData; Light_Textures : Godot.GArray) is
   begin
      Runtime.Call (Set_Lightmap_Textures_Bind, "LightmapGIData", "set_lightmap_textures", 381264803,
         Runtime.Not_Null (Godot.Handle (Self)), [Light_Textures.Value.Native'Address], System.Null_Address);
   end Set_Lightmap_Textures;

   Get_Lightmap_Textures_Bind : Runtime.Method_Cache;

   function Get_Lightmap_Textures (Self : Godot.LightmapGIData.LightmapGIData) return Godot.GArray is
      Result : aliased Godot.GArray;
   begin
      Runtime.Call (Get_Lightmap_Textures_Bind, "LightmapGIData", "get_lightmap_textures", 3995934104,
         Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, Result.Value.Native'Address);
      return Result;
   end Get_Lightmap_Textures;

   Set_Shadowmask_Textures_Bind : Runtime.Method_Cache;

   procedure Set_Shadowmask_Textures (Self : Godot.LightmapGIData.LightmapGIData; Shadowmask_Textures : Godot.GArray) is
   begin
      Runtime.Call (Set_Shadowmask_Textures_Bind, "LightmapGIData", "set_shadowmask_textures", 381264803,
         Runtime.Not_Null (Godot.Handle (Self)), [Shadowmask_Textures.Value.Native'Address], System.Null_Address);
   end Set_Shadowmask_Textures;

   Get_Shadowmask_Textures_Bind : Runtime.Method_Cache;

   function Get_Shadowmask_Textures (Self : Godot.LightmapGIData.LightmapGIData) return Godot.GArray is
      Result : aliased Godot.GArray;
   begin
      Runtime.Call (Get_Shadowmask_Textures_Bind, "LightmapGIData", "get_shadowmask_textures", 3995934104,
         Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, Result.Value.Native'Address);
      return Result;
   end Get_Shadowmask_Textures;

   Set_Uses_Spherical_Harmonics_Bind : Runtime.Method_Cache;

   procedure Set_Uses_Spherical_Harmonics
     (Self                     : Godot.LightmapGIData.LightmapGIData;
      Uses_Spherical_Harmonics : Boolean) is
      Uses_Spherical_Harmonics_Argument : aliased constant Interfaces.Unsigned_8 :=
        Boolean'Pos (Uses_Spherical_Harmonics);
   begin
      Runtime.Call (Set_Uses_Spherical_Harmonics_Bind, "LightmapGIData", "set_uses_spherical_harmonics", 2586408642,
         Runtime.Not_Null (Godot.Handle (Self)), [Uses_Spherical_Harmonics_Argument'Address], System.Null_Address);
   end Set_Uses_Spherical_Harmonics;

   Is_Using_Spherical_Harmonics_Bind : Runtime.Method_Cache;

   function Is_Using_Spherical_Harmonics (Self : Godot.LightmapGIData.LightmapGIData) return Boolean is
      Result : aliased Interfaces.Unsigned_8 := 0;
   begin
      Runtime.Call (Is_Using_Spherical_Harmonics_Bind, "LightmapGIData", "is_using_spherical_harmonics", 36873697,
         Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, Result'Address);
      return Result /= 0;
   end Is_Using_Spherical_Harmonics;

   Add_User_Bind : Runtime.Method_Cache;

   procedure Add_User
     (Self         : Godot.LightmapGIData.LightmapGIData;
      Path         : Godot.NodePath;
      Uv_Scale     : Godot.Rect2;
      Slice_Index  : Integer;
      Sub_Instance : Integer) is
      Uv_Scale_Argument : aliased constant Godot.Rect2 := Uv_Scale;
      Slice_Index_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Slice_Index);
      Sub_Instance_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Sub_Instance);
   begin
      Runtime.Call (Add_User_Bind, "LightmapGIData", "add_user", 4272570515, Runtime.Not_Null (Godot.Handle (Self)),
         [Path.Value.Native'Address, Uv_Scale_Argument'Address, Slice_Index_Argument'Address,
         Sub_Instance_Argument'Address], System.Null_Address);
   end Add_User;

   Get_User_Count_Bind : Runtime.Method_Cache;

   function Get_User_Count (Self : Godot.LightmapGIData.LightmapGIData) return Integer is
      Result : aliased Interfaces.Integer_64 := 0;
   begin
      Runtime.Call (Get_User_Count_Bind, "LightmapGIData", "get_user_count", 3905245786,
         Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, Result'Address);
      return Integer (Result);
   end Get_User_Count;

   Get_User_Path_Bind : Runtime.Method_Cache;

   function Get_User_Path (Self : Godot.LightmapGIData.LightmapGIData; User_Idx : Integer) return Godot.NodePath is
      User_Idx_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (User_Idx);
      Result : aliased Godot.NodePath;
   begin
      Runtime.Call (Get_User_Path_Bind, "LightmapGIData", "get_user_path", 408788394,
         Runtime.Not_Null (Godot.Handle (Self)), [User_Idx_Argument'Address], Result.Value.Native'Address);
      return Result;
   end Get_User_Path;

   Clear_Users_Bind : Runtime.Method_Cache;

   procedure Clear_Users (Self : Godot.LightmapGIData.LightmapGIData) is
   begin
      Runtime.Call (Clear_Users_Bind, "LightmapGIData", "clear_users", 3218959716,
         Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, System.Null_Address);
   end Clear_Users;

   Set_Light_Texture_Bind : Runtime.Method_Cache;

   procedure Set_Light_Texture
     (Self          : Godot.LightmapGIData.LightmapGIData;
      Light_Texture : Godot.TextureLayered.TextureLayered'Class) is
      Light_Texture_Argument : aliased constant System.Address := Godot.Handle (Light_Texture);
   begin
      Runtime.Call (Set_Light_Texture_Bind, "LightmapGIData", "set_light_texture", 1278366092,
         Runtime.Not_Null (Godot.Handle (Self)), [Light_Texture_Argument'Address], System.Null_Address);
   end Set_Light_Texture;

   Get_Light_Texture_Bind : Runtime.Method_Cache;

   function Get_Light_Texture
     (Self : Godot.LightmapGIData.LightmapGIData) return Godot.TextureLayered.TextureLayered'Class is
      Result : aliased System.Address := System.Null_Address;
   begin
      Runtime.Call (Get_Light_Texture_Bind, "LightmapGIData", "get_light_texture", 3984243839,
         Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, Result'Address);
      return Godot.TextureLayered.TextureLayered'Class (Runtime.Wrap (Result, Godot.TextureLayered.TextureLayered'Tag,
         Owned => True));
   end Get_Light_Texture;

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
      Runtime.Register_Class ("LightmapGIData", Godot.LightmapGIData.LightmapGIData'Tag, Make'Access, Counted => True);
   end Register;

begin
   Register;
end Godot.LightmapGIData;
