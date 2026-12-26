--  GENERATED from extension_api.json by tools/generate.py. DO NOT EDIT.
--  Regenerate with: make generate

with Godot.Runtime;
with Godot.Shader;
with Godot.Texture2D;
with Godot.Virtuals;
with Interfaces;
with System;
with Ada.Unchecked_Deallocation;
with System.Address_To_Access_Conversions;
with Godot.Registry;
with Godot.Virtuals.Material;
with Godot.Virtuals.Resource;

package body Godot.PhysicalSkyMaterial is

   pragma Warnings (Off, "use clause for type*");
   use type Interfaces.Integer_64;
   use type Interfaces.Unsigned_8;
   pragma Warnings (On, "use clause for type*");

   function Make (Handle : System.Address; Counted : Boolean) return Godot.Wrapper'Class is
   begin
      return Result : Godot.PhysicalSkyMaterial.PhysicalSkyMaterial do
         Godot.Wrapper (Result).Handle := Handle;
         Godot.Wrapper (Result).Counted := Counted;
      end return;
   end Make;

   function Create return PhysicalSkyMaterial'Class is
   begin
      return PhysicalSkyMaterial'Class (Runtime.Construct_Object ("PhysicalSkyMaterial", PhysicalSkyMaterial'Tag,
        Counted => True));
   end Create;

   Set_Rayleigh_Coefficient_Bind : Runtime.Method_Cache;

   procedure Set_Rayleigh_Coefficient (Self : Godot.PhysicalSkyMaterial.PhysicalSkyMaterial; Rayleigh : Float) is
      Rayleigh_Argument : aliased constant Long_Float := Long_Float (Rayleigh);
   begin
      Runtime.Call (Set_Rayleigh_Coefficient_Bind, "PhysicalSkyMaterial", "set_rayleigh_coefficient", 373806689,
         Godot.Handle (Self), [Rayleigh_Argument'Address], System.Null_Address);
   end Set_Rayleigh_Coefficient;

   Get_Rayleigh_Coefficient_Bind : Runtime.Method_Cache;

   function Get_Rayleigh_Coefficient (Self : Godot.PhysicalSkyMaterial.PhysicalSkyMaterial) return Float is
      Result : aliased Long_Float := 0.0;
   begin
      Runtime.Call (Get_Rayleigh_Coefficient_Bind, "PhysicalSkyMaterial", "get_rayleigh_coefficient", 1740695150,
         Godot.Handle (Self), Runtime.NO_ARGUMENTS, Result'Address);
      return Float (Result);
   end Get_Rayleigh_Coefficient;

   Set_Rayleigh_Color_Bind : Runtime.Method_Cache;

   procedure Set_Rayleigh_Color (Self : Godot.PhysicalSkyMaterial.PhysicalSkyMaterial; Color_Value : Godot.Color) is
      Color_Value_Argument : aliased constant Godot.Color := Color_Value;
   begin
      Runtime.Call (Set_Rayleigh_Color_Bind, "PhysicalSkyMaterial", "set_rayleigh_color", 2920490490,
         Godot.Handle (Self), [Color_Value_Argument'Address], System.Null_Address);
   end Set_Rayleigh_Color;

   Get_Rayleigh_Color_Bind : Runtime.Method_Cache;

   function Get_Rayleigh_Color (Self : Godot.PhysicalSkyMaterial.PhysicalSkyMaterial) return Godot.Color is
      Result : aliased Godot.Color;
   begin
      Runtime.Call (Get_Rayleigh_Color_Bind, "PhysicalSkyMaterial", "get_rayleigh_color", 3444240500,
         Godot.Handle (Self), Runtime.NO_ARGUMENTS, Result'Address);
      return Result;
   end Get_Rayleigh_Color;

   Set_Mie_Coefficient_Bind : Runtime.Method_Cache;

   procedure Set_Mie_Coefficient (Self : Godot.PhysicalSkyMaterial.PhysicalSkyMaterial; Mie : Float) is
      Mie_Argument : aliased constant Long_Float := Long_Float (Mie);
   begin
      Runtime.Call (Set_Mie_Coefficient_Bind, "PhysicalSkyMaterial", "set_mie_coefficient", 373806689,
         Godot.Handle (Self), [Mie_Argument'Address], System.Null_Address);
   end Set_Mie_Coefficient;

   Get_Mie_Coefficient_Bind : Runtime.Method_Cache;

   function Get_Mie_Coefficient (Self : Godot.PhysicalSkyMaterial.PhysicalSkyMaterial) return Float is
      Result : aliased Long_Float := 0.0;
   begin
      Runtime.Call (Get_Mie_Coefficient_Bind, "PhysicalSkyMaterial", "get_mie_coefficient", 1740695150,
         Godot.Handle (Self), Runtime.NO_ARGUMENTS, Result'Address);
      return Float (Result);
   end Get_Mie_Coefficient;

   Set_Mie_Eccentricity_Bind : Runtime.Method_Cache;

   procedure Set_Mie_Eccentricity (Self : Godot.PhysicalSkyMaterial.PhysicalSkyMaterial; Eccentricity : Float) is
      Eccentricity_Argument : aliased constant Long_Float := Long_Float (Eccentricity);
   begin
      Runtime.Call (Set_Mie_Eccentricity_Bind, "PhysicalSkyMaterial", "set_mie_eccentricity", 373806689,
         Godot.Handle (Self), [Eccentricity_Argument'Address], System.Null_Address);
   end Set_Mie_Eccentricity;

   Get_Mie_Eccentricity_Bind : Runtime.Method_Cache;

   function Get_Mie_Eccentricity (Self : Godot.PhysicalSkyMaterial.PhysicalSkyMaterial) return Float is
      Result : aliased Long_Float := 0.0;
   begin
      Runtime.Call (Get_Mie_Eccentricity_Bind, "PhysicalSkyMaterial", "get_mie_eccentricity", 1740695150,
         Godot.Handle (Self), Runtime.NO_ARGUMENTS, Result'Address);
      return Float (Result);
   end Get_Mie_Eccentricity;

   Set_Mie_Color_Bind : Runtime.Method_Cache;

   procedure Set_Mie_Color (Self : Godot.PhysicalSkyMaterial.PhysicalSkyMaterial; Color_Value : Godot.Color) is
      Color_Value_Argument : aliased constant Godot.Color := Color_Value;
   begin
      Runtime.Call (Set_Mie_Color_Bind, "PhysicalSkyMaterial", "set_mie_color", 2920490490, Godot.Handle (Self),
         [Color_Value_Argument'Address], System.Null_Address);
   end Set_Mie_Color;

   Get_Mie_Color_Bind : Runtime.Method_Cache;

   function Get_Mie_Color (Self : Godot.PhysicalSkyMaterial.PhysicalSkyMaterial) return Godot.Color is
      Result : aliased Godot.Color;
   begin
      Runtime.Call (Get_Mie_Color_Bind, "PhysicalSkyMaterial", "get_mie_color", 3444240500, Godot.Handle (Self),
         Runtime.NO_ARGUMENTS, Result'Address);
      return Result;
   end Get_Mie_Color;

   Set_Turbidity_Bind : Runtime.Method_Cache;

   procedure Set_Turbidity (Self : Godot.PhysicalSkyMaterial.PhysicalSkyMaterial; Turbidity : Float) is
      Turbidity_Argument : aliased constant Long_Float := Long_Float (Turbidity);
   begin
      Runtime.Call (Set_Turbidity_Bind, "PhysicalSkyMaterial", "set_turbidity", 373806689, Godot.Handle (Self),
         [Turbidity_Argument'Address], System.Null_Address);
   end Set_Turbidity;

   Get_Turbidity_Bind : Runtime.Method_Cache;

   function Get_Turbidity (Self : Godot.PhysicalSkyMaterial.PhysicalSkyMaterial) return Float is
      Result : aliased Long_Float := 0.0;
   begin
      Runtime.Call (Get_Turbidity_Bind, "PhysicalSkyMaterial", "get_turbidity", 1740695150, Godot.Handle (Self),
         Runtime.NO_ARGUMENTS, Result'Address);
      return Float (Result);
   end Get_Turbidity;

   Set_Sun_Disk_Scale_Bind : Runtime.Method_Cache;

   procedure Set_Sun_Disk_Scale (Self : Godot.PhysicalSkyMaterial.PhysicalSkyMaterial; Scale : Float) is
      Scale_Argument : aliased constant Long_Float := Long_Float (Scale);
   begin
      Runtime.Call (Set_Sun_Disk_Scale_Bind, "PhysicalSkyMaterial", "set_sun_disk_scale", 373806689,
         Godot.Handle (Self), [Scale_Argument'Address], System.Null_Address);
   end Set_Sun_Disk_Scale;

   Get_Sun_Disk_Scale_Bind : Runtime.Method_Cache;

   function Get_Sun_Disk_Scale (Self : Godot.PhysicalSkyMaterial.PhysicalSkyMaterial) return Float is
      Result : aliased Long_Float := 0.0;
   begin
      Runtime.Call (Get_Sun_Disk_Scale_Bind, "PhysicalSkyMaterial", "get_sun_disk_scale", 1740695150,
         Godot.Handle (Self), Runtime.NO_ARGUMENTS, Result'Address);
      return Float (Result);
   end Get_Sun_Disk_Scale;

   Set_Ground_Color_Bind : Runtime.Method_Cache;

   procedure Set_Ground_Color (Self : Godot.PhysicalSkyMaterial.PhysicalSkyMaterial; Color_Value : Godot.Color) is
      Color_Value_Argument : aliased constant Godot.Color := Color_Value;
   begin
      Runtime.Call (Set_Ground_Color_Bind, "PhysicalSkyMaterial", "set_ground_color", 2920490490, Godot.Handle (Self),
         [Color_Value_Argument'Address], System.Null_Address);
   end Set_Ground_Color;

   Get_Ground_Color_Bind : Runtime.Method_Cache;

   function Get_Ground_Color (Self : Godot.PhysicalSkyMaterial.PhysicalSkyMaterial) return Godot.Color is
      Result : aliased Godot.Color;
   begin
      Runtime.Call (Get_Ground_Color_Bind, "PhysicalSkyMaterial", "get_ground_color", 3444240500, Godot.Handle (Self),
         Runtime.NO_ARGUMENTS, Result'Address);
      return Result;
   end Get_Ground_Color;

   Set_Energy_Multiplier_Bind : Runtime.Method_Cache;

   procedure Set_Energy_Multiplier (Self : Godot.PhysicalSkyMaterial.PhysicalSkyMaterial; Multiplier : Float) is
      Multiplier_Argument : aliased constant Long_Float := Long_Float (Multiplier);
   begin
      Runtime.Call (Set_Energy_Multiplier_Bind, "PhysicalSkyMaterial", "set_energy_multiplier", 373806689,
         Godot.Handle (Self), [Multiplier_Argument'Address], System.Null_Address);
   end Set_Energy_Multiplier;

   Get_Energy_Multiplier_Bind : Runtime.Method_Cache;

   function Get_Energy_Multiplier (Self : Godot.PhysicalSkyMaterial.PhysicalSkyMaterial) return Float is
      Result : aliased Long_Float := 0.0;
   begin
      Runtime.Call (Get_Energy_Multiplier_Bind, "PhysicalSkyMaterial", "get_energy_multiplier", 1740695150,
         Godot.Handle (Self), Runtime.NO_ARGUMENTS, Result'Address);
      return Float (Result);
   end Get_Energy_Multiplier;

   Set_Use_Debanding_Bind : Runtime.Method_Cache;

   procedure Set_Use_Debanding (Self : Godot.PhysicalSkyMaterial.PhysicalSkyMaterial; Use_Debanding : Boolean) is
      Use_Debanding_Argument : aliased constant Interfaces.Unsigned_8 := Boolean'Pos (Use_Debanding);
   begin
      Runtime.Call (Set_Use_Debanding_Bind, "PhysicalSkyMaterial", "set_use_debanding", 2586408642,
         Godot.Handle (Self), [Use_Debanding_Argument'Address], System.Null_Address);
   end Set_Use_Debanding;

   Get_Use_Debanding_Bind : Runtime.Method_Cache;

   function Get_Use_Debanding (Self : Godot.PhysicalSkyMaterial.PhysicalSkyMaterial) return Boolean is
      Result : aliased Interfaces.Unsigned_8 := 0;
   begin
      Runtime.Call (Get_Use_Debanding_Bind, "PhysicalSkyMaterial", "get_use_debanding", 36873697, Godot.Handle (Self),
         Runtime.NO_ARGUMENTS, Result'Address);
      return Result /= 0;
   end Get_Use_Debanding;

   Set_Night_Sky_Bind : Runtime.Method_Cache;

   procedure Set_Night_Sky
     (Self      : Godot.PhysicalSkyMaterial.PhysicalSkyMaterial;
      Night_Sky : Godot.Texture2D.Texture2D'Class) is
      Night_Sky_Argument : aliased constant System.Address := Godot.Handle (Night_Sky);
   begin
      Runtime.Call (Set_Night_Sky_Bind, "PhysicalSkyMaterial", "set_night_sky", 4051416890, Godot.Handle (Self),
         [Night_Sky_Argument'Address], System.Null_Address);
   end Set_Night_Sky;

   Get_Night_Sky_Bind : Runtime.Method_Cache;

   function Get_Night_Sky
     (Self : Godot.PhysicalSkyMaterial.PhysicalSkyMaterial) return Godot.Texture2D.Texture2D'Class is
      Result : aliased System.Address := System.Null_Address;
   begin
      Runtime.Call (Get_Night_Sky_Bind, "PhysicalSkyMaterial", "get_night_sky", 3635182373, Godot.Handle (Self),
         Runtime.NO_ARGUMENTS, Result'Address);
      return Godot.Texture2D.Texture2D'Class (Runtime.Wrap (Result, Godot.Texture2D.Texture2D'Tag, Counted => True,
         Owned => True));
   end Get_Night_Sky;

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
         Class := Registry.New_Class (Name, "PhysicalSkyMaterial", New_Instance'Unrestricted_Access,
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
      Runtime.Register_Class ("PhysicalSkyMaterial", Godot.PhysicalSkyMaterial.PhysicalSkyMaterial'Tag, Make'Access);
   end Register;

begin
   Register;
end Godot.PhysicalSkyMaterial;
