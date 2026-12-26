--  GENERATED from extension_api.json by tools/generate.py. DO NOT EDIT.
--  Regenerate with: make generate

with Godot.Image;
with Godot.Runtime;
with Godot.Virtuals;
with System;
with Godot.Virtuals.Resource;
with Godot.Virtuals.TextureLayered;

package body Godot.PlaceholderTextureLayered is

   pragma Warnings (Off, "use clause for type*");
   use type Interfaces.Integer_64;
   use type Interfaces.Unsigned_8;
   pragma Warnings (On, "use clause for type*");

   function Make (Handle : System.Address; Counted : Boolean) return Godot.Wrapper'Class is
   begin
      return Result : Godot.PlaceholderTextureLayered.PlaceholderTextureLayered do
         Godot.Wrapper (Result).Handle := Handle;
         Godot.Wrapper (Result).Counted := Counted;
      end return;
   end Make;

   Set_Size_Bind : Runtime.Method_Cache;

   procedure Set_Size (Self : Godot.PlaceholderTextureLayered.PlaceholderTextureLayered; Size : Godot.Vector2i) is
      Size_Argument : aliased constant Godot.Vector2i := Size;
   begin
      Runtime.Call (Set_Size_Bind, "PlaceholderTextureLayered", "set_size", 1130785943,
         Runtime.Not_Null (Godot.Handle (Self)), [Size_Argument'Address], System.Null_Address);
   end Set_Size;

   Get_Size_Bind : Runtime.Method_Cache;

   function Get_Size (Self : Godot.PlaceholderTextureLayered.PlaceholderTextureLayered) return Godot.Vector2i is
      Result : aliased Godot.Vector2i;
   begin
      Runtime.Call (Get_Size_Bind, "PlaceholderTextureLayered", "get_size", 3690982128,
         Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, Result'Address);
      return Result;
   end Get_Size;

   Set_Layers_Bind : Runtime.Method_Cache;

   procedure Set_Layers (Self : Godot.PlaceholderTextureLayered.PlaceholderTextureLayered; Layers : Integer) is
      Layers_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Layers);
   begin
      Runtime.Call (Set_Layers_Bind, "PlaceholderTextureLayered", "set_layers", 1286410249,
         Runtime.Not_Null (Godot.Handle (Self)), [Layers_Argument'Address], System.Null_Address);
   end Set_Layers;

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
      Runtime.Register_Class ("PlaceholderTextureLayered",
        Godot.PlaceholderTextureLayered.PlaceholderTextureLayered'Tag, Make'Access, Counted => True);
   end Register;

begin
   Register;
end Godot.PlaceholderTextureLayered;
