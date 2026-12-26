--  GENERATED from extension_api.json by tools/generate.py. DO NOT EDIT.
--  Regenerate with: make generate

with Godot.Image;
with Godot.Runtime;
with Godot.Virtuals;
with System;
with Godot.Virtuals.Resource;
with Godot.Virtuals.TextureLayered;

package body Godot.TextureLayeredRD is

   pragma Warnings (Off, "use clause for type*");
   use type Interfaces.Integer_64;
   use type Interfaces.Unsigned_8;
   pragma Warnings (On, "use clause for type*");

   function Make (Handle : System.Address; Counted : Boolean) return Godot.Wrapper'Class is
   begin
      return Result : Godot.TextureLayeredRD.TextureLayeredRD do
         Godot.Wrapper (Result).Handle := Handle;
         Godot.Wrapper (Result).Counted := Counted;
      end return;
   end Make;

   Set_Texture_Rd_Rid_Bind : Runtime.Method_Cache;

   procedure Set_Texture_Rd_Rid (Self : Godot.TextureLayeredRD.TextureLayeredRD; Texture_Rd_Rid : Godot.RID) is
      Texture_Rd_Rid_Argument : aliased constant Godot.RID := Texture_Rd_Rid;
   begin
      Runtime.Call (Set_Texture_Rd_Rid_Bind, "TextureLayeredRD", "set_texture_rd_rid", 2722037293,
         Runtime.Not_Null (Godot.Handle (Self)), [Texture_Rd_Rid_Argument'Address], System.Null_Address);
   end Set_Texture_Rd_Rid;

   Get_Texture_Rd_Rid_Bind : Runtime.Method_Cache;

   function Get_Texture_Rd_Rid (Self : Godot.TextureLayeredRD.TextureLayeredRD) return Godot.RID is
      Result : aliased Godot.RID;
   begin
      Runtime.Call (Get_Texture_Rd_Rid_Bind, "TextureLayeredRD", "get_texture_rd_rid", 2944877500,
         Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, Result'Address);
      return Result;
   end Get_Texture_Rd_Rid;

   package body Extension is

      pragma Warnings (Off, "*is not modified, could be declared constant");
      Get_Format_Callback :
        access function
          (Self : in out Extended)
          return Godot.Image.Format := Get_Format;
      procedure Get_Format_Thunk
        is new Godot.Virtuals.TextureLayered.Get_Format
          (Extended, Get_Format_Callback);
      Get_Layered_Type_Callback :
        access function
          (Self : in out Extended)
          return Interfaces.Unsigned_32 := Get_Layered_Type;
      procedure Get_Layered_Type_Thunk
        is new Godot.Virtuals.TextureLayered.Get_Layered_Type
          (Extended, Get_Layered_Type_Callback);
      Get_Width_Callback :
        access function
          (Self : in out Extended)
          return Integer := Get_Width;
      procedure Get_Width_Thunk
        is new Godot.Virtuals.TextureLayered.Get_Width
          (Extended, Get_Width_Callback);
      Get_Height_Callback :
        access function
          (Self : in out Extended)
          return Integer := Get_Height;
      procedure Get_Height_Thunk
        is new Godot.Virtuals.TextureLayered.Get_Height
          (Extended, Get_Height_Callback);
      Get_Layers_Callback :
        access function
          (Self : in out Extended)
          return Integer := Get_Layers;
      procedure Get_Layers_Thunk
        is new Godot.Virtuals.TextureLayered.Get_Layers
          (Extended, Get_Layers_Callback);
      Has_Mipmaps_Callback :
        access function
          (Self : in out Extended)
          return Boolean := Has_Mipmaps;
      procedure Has_Mipmaps_Thunk
        is new Godot.Virtuals.TextureLayered.Has_Mipmaps
          (Extended, Has_Mipmaps_Callback);
      Get_Layer_Data_Callback :
        access function
          (Self        : in out Extended;
           Layer_Index : Integer)
          return Godot.Image.Image'Class := Get_Layer_Data;
      procedure Get_Layer_Data_Thunk
        is new Godot.Virtuals.TextureLayered.Get_Layer_Data
          (Extended, Get_Layer_Data_Callback);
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
         if Get_Layered_Type /= null then
            Shared.Add_Virtual ("_get_layered_type", Get_Layered_Type_Thunk'Unrestricted_Access);
         end if;
         if Get_Width /= null then
            Shared.Add_Virtual ("_get_width", Get_Width_Thunk'Unrestricted_Access);
         end if;
         if Get_Height /= null then
            Shared.Add_Virtual ("_get_height", Get_Height_Thunk'Unrestricted_Access);
         end if;
         if Get_Layers /= null then
            Shared.Add_Virtual ("_get_layers", Get_Layers_Thunk'Unrestricted_Access);
         end if;
         if Has_Mipmaps /= null then
            Shared.Add_Virtual ("_has_mipmaps", Has_Mipmaps_Thunk'Unrestricted_Access);
         end if;
         if Get_Layer_Data /= null then
            Shared.Add_Virtual ("_get_layer_data", Get_Layer_Data_Thunk'Unrestricted_Access);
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
      Runtime.Register_Class ("TextureLayeredRD", Godot.TextureLayeredRD.TextureLayeredRD'Tag, Make'Access,
        Counted => True);
   end Register;

begin
   Register;
end Godot.TextureLayeredRD;
