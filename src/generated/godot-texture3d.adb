--  GENERATED from extension_api.json by tools/generate.py. DO NOT EDIT.
--  Regenerate with: make generate

with Godot.Image;
with Godot.Runtime;
with Godot.Virtuals;
with Interfaces;
with System;
with Godot.Virtuals.Resource;
with Godot.Virtuals.Texture3D;

package body Godot.Texture3D is

   pragma Warnings (Off, "use clause for type*");
   use type Interfaces.Integer_64;
   use type Interfaces.Unsigned_8;
   pragma Warnings (On, "use clause for type*");

   function Make (Handle : System.Address; Counted : Boolean) return Godot.Wrapper'Class is
   begin
      return Result : Godot.Texture3D.Texture3D do
         Godot.Wrapper (Result).Handle := Handle;
         Godot.Wrapper (Result).Counted := Counted;
      end return;
   end Make;

   function Create return Texture3D'Class is
   begin
      return Texture3D'Class (Runtime.Construct_Object ("Texture3D", Texture3D'Tag));
   end Create;

   Get_Format_Bind : Runtime.Method_Cache;

   function Get_Format (Self : Godot.Texture3D.Texture3D) return Godot.Image.Format is
      Result : aliased Interfaces.Integer_64 := 0;
   begin
      Runtime.Call (Get_Format_Bind, "Texture3D", "get_format", 3847873762, Runtime.Not_Null (Godot.Handle (Self)),
         Runtime.NO_ARGUMENTS, Result'Address);
      return Godot.Image.Format'Enum_Val (Result);
   end Get_Format;

   Get_Width_Bind : Runtime.Method_Cache;

   function Get_Width (Self : Godot.Texture3D.Texture3D) return Integer is
      Result : aliased Interfaces.Integer_64 := 0;
   begin
      Runtime.Call (Get_Width_Bind, "Texture3D", "get_width", 3905245786, Runtime.Not_Null (Godot.Handle (Self)),
         Runtime.NO_ARGUMENTS, Result'Address);
      return Integer (Result);
   end Get_Width;

   Get_Height_Bind : Runtime.Method_Cache;

   function Get_Height (Self : Godot.Texture3D.Texture3D) return Integer is
      Result : aliased Interfaces.Integer_64 := 0;
   begin
      Runtime.Call (Get_Height_Bind, "Texture3D", "get_height", 3905245786, Runtime.Not_Null (Godot.Handle (Self)),
         Runtime.NO_ARGUMENTS, Result'Address);
      return Integer (Result);
   end Get_Height;

   Get_Depth_Bind : Runtime.Method_Cache;

   function Get_Depth (Self : Godot.Texture3D.Texture3D) return Integer is
      Result : aliased Interfaces.Integer_64 := 0;
   begin
      Runtime.Call (Get_Depth_Bind, "Texture3D", "get_depth", 3905245786, Runtime.Not_Null (Godot.Handle (Self)),
         Runtime.NO_ARGUMENTS, Result'Address);
      return Integer (Result);
   end Get_Depth;

   Has_Mipmaps_Bind : Runtime.Method_Cache;

   function Has_Mipmaps (Self : Godot.Texture3D.Texture3D) return Boolean is
      Result : aliased Interfaces.Unsigned_8 := 0;
   begin
      Runtime.Call (Has_Mipmaps_Bind, "Texture3D", "has_mipmaps", 36873697, Runtime.Not_Null (Godot.Handle (Self)),
         Runtime.NO_ARGUMENTS, Result'Address);
      return Result /= 0;
   end Has_Mipmaps;

   Get_Data_Bind : Runtime.Method_Cache;

   function Get_Data (Self : Godot.Texture3D.Texture3D) return Godot.GArray is
      Result : aliased Godot.GArray;
   begin
      Runtime.Call (Get_Data_Bind, "Texture3D", "get_data", 3995934104, Runtime.Not_Null (Godot.Handle (Self)),
         Runtime.NO_ARGUMENTS, Result.Value.Native'Address);
      return Result;
   end Get_Data;

   Create_Placeholder_Bind : Runtime.Method_Cache;

   function Create_Placeholder (Self : Godot.Texture3D.Texture3D) return Godot.Resource.Resource'Class is
      Result : aliased System.Address := System.Null_Address;
   begin
      Runtime.Call (Create_Placeholder_Bind, "Texture3D", "create_placeholder", 121922552,
         Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, Result'Address);
      return Godot.Resource.Resource'Class (Runtime.Wrap (Result, Godot.Resource.Resource'Tag, Owned => True));
   end Create_Placeholder;

   package body Extension is

      pragma Warnings (Off, "*is not modified, could be declared constant");
      Get_Format_Callback :
        access function
          (Self : in out Extended)
          return Godot.Image.Format := Get_Format;
      procedure Get_Format_Thunk
        is new Godot.Virtuals.Texture3D.Get_Format
          (Extended, Get_Format_Callback);
      Get_Width_Callback :
        access function
          (Self : in out Extended)
          return Integer := Get_Width;
      procedure Get_Width_Thunk
        is new Godot.Virtuals.Texture3D.Get_Width
          (Extended, Get_Width_Callback);
      Get_Height_Callback :
        access function
          (Self : in out Extended)
          return Integer := Get_Height;
      procedure Get_Height_Thunk
        is new Godot.Virtuals.Texture3D.Get_Height
          (Extended, Get_Height_Callback);
      Get_Depth_Callback :
        access function
          (Self : in out Extended)
          return Integer := Get_Depth;
      procedure Get_Depth_Thunk
        is new Godot.Virtuals.Texture3D.Get_Depth
          (Extended, Get_Depth_Callback);
      Has_Mipmaps_Callback :
        access function
          (Self : in out Extended)
          return Boolean := Has_Mipmaps;
      procedure Has_Mipmaps_Thunk
        is new Godot.Virtuals.Texture3D.Has_Mipmaps
          (Extended, Has_Mipmaps_Callback);
      Get_Data_Callback :
        access function
          (Self : in out Extended)
          return Godot.GArray := Get_Data;
      procedure Get_Data_Thunk
        is new Godot.Virtuals.Texture3D.Get_Data
          (Extended, Get_Data_Callback);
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
         if Get_Format /= null then
            Shared.Add_Virtual ("_get_format", Get_Format_Thunk'Unrestricted_Access);
         end if;
         if Get_Width /= null then
            Shared.Add_Virtual ("_get_width", Get_Width_Thunk'Unrestricted_Access);
         end if;
         if Get_Height /= null then
            Shared.Add_Virtual ("_get_height", Get_Height_Thunk'Unrestricted_Access);
         end if;
         if Get_Depth /= null then
            Shared.Add_Virtual ("_get_depth", Get_Depth_Thunk'Unrestricted_Access);
         end if;
         if Has_Mipmaps /= null then
            Shared.Add_Virtual ("_has_mipmaps", Has_Mipmaps_Thunk'Unrestricted_Access);
         end if;
         if Get_Data /= null then
            Shared.Add_Virtual ("_get_data", Get_Data_Thunk'Unrestricted_Access);
         end if;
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
      Runtime.Register_Class ("Texture3D", Godot.Texture3D.Texture3D'Tag, Make'Access, Counted => True);
   end Register;

begin
   Register;
end Godot.Texture3D;
