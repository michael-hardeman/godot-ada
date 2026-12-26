--  GENERATED from extension_api.json by tools/generate.py. DO NOT EDIT.
--  Regenerate with: make generate

with Godot.Runtime;
with Godot.Shader;
with Godot.Texture3D;
with Godot.Virtuals;
with Interfaces;
with System;
with Ada.Unchecked_Deallocation;
with System.Address_To_Access_Conversions;
with Godot.Registry;
with Godot.Virtuals.Material;
with Godot.Virtuals.Resource;

package body Godot.FogMaterial is

   pragma Warnings (Off, "use clause for type*");
   use type Interfaces.Integer_64;
   use type Interfaces.Unsigned_8;
   pragma Warnings (On, "use clause for type*");

   function Make (Handle : System.Address; Counted : Boolean) return Godot.Wrapper'Class is
   begin
      return Result : Godot.FogMaterial.FogMaterial do
         Godot.Wrapper (Result).Handle := Handle;
         Godot.Wrapper (Result).Counted := Counted;
      end return;
   end Make;

   function Create return FogMaterial'Class is
   begin
      return FogMaterial'Class (Runtime.Construct_Object ("FogMaterial", FogMaterial'Tag, Counted => True));
   end Create;

   Set_Density_Bind : Runtime.Method_Cache;

   procedure Set_Density (Self : Godot.FogMaterial.FogMaterial; Density : Float) is
      Density_Argument : aliased constant Long_Float := Long_Float (Density);
   begin
      Runtime.Call (Set_Density_Bind, "FogMaterial", "set_density", 373806689, Godot.Handle (Self),
         [Density_Argument'Address], System.Null_Address);
   end Set_Density;

   Get_Density_Bind : Runtime.Method_Cache;

   function Get_Density (Self : Godot.FogMaterial.FogMaterial) return Float is
      Result : aliased Long_Float := 0.0;
   begin
      Runtime.Call (Get_Density_Bind, "FogMaterial", "get_density", 1740695150, Godot.Handle (Self),
         Runtime.NO_ARGUMENTS, Result'Address);
      return Float (Result);
   end Get_Density;

   Set_Albedo_Bind : Runtime.Method_Cache;

   procedure Set_Albedo (Self : Godot.FogMaterial.FogMaterial; Albedo : Godot.Color) is
      Albedo_Argument : aliased constant Godot.Color := Albedo;
   begin
      Runtime.Call (Set_Albedo_Bind, "FogMaterial", "set_albedo", 2920490490, Godot.Handle (Self),
         [Albedo_Argument'Address], System.Null_Address);
   end Set_Albedo;

   Get_Albedo_Bind : Runtime.Method_Cache;

   function Get_Albedo (Self : Godot.FogMaterial.FogMaterial) return Godot.Color is
      Result : aliased Godot.Color;
   begin
      Runtime.Call (Get_Albedo_Bind, "FogMaterial", "get_albedo", 3444240500, Godot.Handle (Self),
         Runtime.NO_ARGUMENTS, Result'Address);
      return Result;
   end Get_Albedo;

   Set_Emission_Bind : Runtime.Method_Cache;

   procedure Set_Emission (Self : Godot.FogMaterial.FogMaterial; Emission : Godot.Color) is
      Emission_Argument : aliased constant Godot.Color := Emission;
   begin
      Runtime.Call (Set_Emission_Bind, "FogMaterial", "set_emission", 2920490490, Godot.Handle (Self),
         [Emission_Argument'Address], System.Null_Address);
   end Set_Emission;

   Get_Emission_Bind : Runtime.Method_Cache;

   function Get_Emission (Self : Godot.FogMaterial.FogMaterial) return Godot.Color is
      Result : aliased Godot.Color;
   begin
      Runtime.Call (Get_Emission_Bind, "FogMaterial", "get_emission", 3444240500, Godot.Handle (Self),
         Runtime.NO_ARGUMENTS, Result'Address);
      return Result;
   end Get_Emission;

   Set_Height_Falloff_Bind : Runtime.Method_Cache;

   procedure Set_Height_Falloff (Self : Godot.FogMaterial.FogMaterial; Height_Falloff : Float) is
      Height_Falloff_Argument : aliased constant Long_Float := Long_Float (Height_Falloff);
   begin
      Runtime.Call (Set_Height_Falloff_Bind, "FogMaterial", "set_height_falloff", 373806689, Godot.Handle (Self),
         [Height_Falloff_Argument'Address], System.Null_Address);
   end Set_Height_Falloff;

   Get_Height_Falloff_Bind : Runtime.Method_Cache;

   function Get_Height_Falloff (Self : Godot.FogMaterial.FogMaterial) return Float is
      Result : aliased Long_Float := 0.0;
   begin
      Runtime.Call (Get_Height_Falloff_Bind, "FogMaterial", "get_height_falloff", 1740695150, Godot.Handle (Self),
         Runtime.NO_ARGUMENTS, Result'Address);
      return Float (Result);
   end Get_Height_Falloff;

   Set_Edge_Fade_Bind : Runtime.Method_Cache;

   procedure Set_Edge_Fade (Self : Godot.FogMaterial.FogMaterial; Edge_Fade : Float) is
      Edge_Fade_Argument : aliased constant Long_Float := Long_Float (Edge_Fade);
   begin
      Runtime.Call (Set_Edge_Fade_Bind, "FogMaterial", "set_edge_fade", 373806689, Godot.Handle (Self),
         [Edge_Fade_Argument'Address], System.Null_Address);
   end Set_Edge_Fade;

   Get_Edge_Fade_Bind : Runtime.Method_Cache;

   function Get_Edge_Fade (Self : Godot.FogMaterial.FogMaterial) return Float is
      Result : aliased Long_Float := 0.0;
   begin
      Runtime.Call (Get_Edge_Fade_Bind, "FogMaterial", "get_edge_fade", 1740695150, Godot.Handle (Self),
         Runtime.NO_ARGUMENTS, Result'Address);
      return Float (Result);
   end Get_Edge_Fade;

   Set_Density_Texture_Bind : Runtime.Method_Cache;

   procedure Set_Density_Texture
     (Self            : Godot.FogMaterial.FogMaterial;
      Density_Texture : Godot.Texture3D.Texture3D'Class) is
      Density_Texture_Argument : aliased constant System.Address := Godot.Handle (Density_Texture);
   begin
      Runtime.Call (Set_Density_Texture_Bind, "FogMaterial", "set_density_texture", 1188404210, Godot.Handle (Self),
         [Density_Texture_Argument'Address], System.Null_Address);
   end Set_Density_Texture;

   Get_Density_Texture_Bind : Runtime.Method_Cache;

   function Get_Density_Texture (Self : Godot.FogMaterial.FogMaterial) return Godot.Texture3D.Texture3D'Class is
      Result : aliased System.Address := System.Null_Address;
   begin
      Runtime.Call (Get_Density_Texture_Bind, "FogMaterial", "get_density_texture", 373985333, Godot.Handle (Self),
         Runtime.NO_ARGUMENTS, Result'Address);
      return Godot.Texture3D.Texture3D'Class (Runtime.Wrap (Result, Godot.Texture3D.Texture3D'Tag, Counted => True,
         Owned => True));
   end Get_Density_Texture;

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
      Get_Shader_Rid_Callback :
        access function
          (Self : in out Extended)
          return Godot.RID := Get_Shader_Rid;
      procedure Get_Shader_Rid_Thunk
        is new Godot.Virtuals.Material.Get_Shader_Rid
          (Extended, Get_Shader_Rid_Callback);
      Get_Shader_Mode_Callback :
        access function
          (Self : in out Extended)
          return Godot.Shader.Mode := Get_Shader_Mode;
      procedure Get_Shader_Mode_Thunk
        is new Godot.Virtuals.Material.Get_Shader_Mode
          (Extended, Get_Shader_Mode_Callback);
      Can_Do_Next_Pass_Callback :
        access function
          (Self : in out Extended)
          return Boolean := Can_Do_Next_Pass;
      procedure Can_Do_Next_Pass_Thunk
        is new Godot.Virtuals.Material.Can_Do_Next_Pass
          (Extended, Can_Do_Next_Pass_Callback);
      Can_Use_Render_Priority_Callback :
        access function
          (Self : in out Extended)
          return Boolean := Can_Use_Render_Priority;
      procedure Can_Use_Render_Priority_Thunk
        is new Godot.Virtuals.Material.Can_Use_Render_Priority
          (Extended, Can_Use_Render_Priority_Callback);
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
         Class := Registry.New_Class (Name, "FogMaterial", New_Instance'Unrestricted_Access,
           Free_Instance'Unrestricted_Access, Runs_In_Editor);
         if Get_Shader_Rid /= null then
            Registry.Add_Virtual (Class, "_get_shader_rid", Get_Shader_Rid_Thunk'Unrestricted_Access);
         end if;
         if Get_Shader_Mode /= null then
            Registry.Add_Virtual (Class, "_get_shader_mode", Get_Shader_Mode_Thunk'Unrestricted_Access);
         end if;
         if Can_Do_Next_Pass /= null then
            Registry.Add_Virtual (Class, "_can_do_next_pass", Can_Do_Next_Pass_Thunk'Unrestricted_Access);
         end if;
         if Can_Use_Render_Priority /= null then
            Registry.Add_Virtual (Class, "_can_use_render_priority", Can_Use_Render_Priority_Thunk'Unrestricted_Access);
         end if;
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
      Runtime.Register_Class ("FogMaterial", Godot.FogMaterial.FogMaterial'Tag, Make'Access);
   end Register;

begin
   Register;
end Godot.FogMaterial;
