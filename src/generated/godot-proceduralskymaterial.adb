--  GENERATED from extension_api.json by tools/generate.py. DO NOT EDIT.
--  Regenerate with: make generate

with Godot.Runtime;
with Godot.Shader;
with Godot.Texture2D;
with Godot.Virtuals;
with Interfaces;
with System;
with Godot.Virtuals.Material;
with Godot.Virtuals.Resource;

package body Godot.ProceduralSkyMaterial is

   pragma Warnings (Off, "use clause for type*");
   use type Interfaces.Integer_64;
   use type Interfaces.Unsigned_8;
   pragma Warnings (On, "use clause for type*");

   function Make (Handle : System.Address; Counted : Boolean) return Godot.Wrapper'Class is
   begin
      return Result : Godot.ProceduralSkyMaterial.ProceduralSkyMaterial do
         Godot.Wrapper (Result).Handle := Handle;
         Godot.Wrapper (Result).Counted := Counted;
      end return;
   end Make;

   function Create return ProceduralSkyMaterial'Class is
   begin
      return ProceduralSkyMaterial'Class (Runtime.Construct_Object ("ProceduralSkyMaterial",
        ProceduralSkyMaterial'Tag));
   end Create;

   Set_Sky_Top_Color_Bind : Runtime.Method_Cache;

   procedure Set_Sky_Top_Color (Self : Godot.ProceduralSkyMaterial.ProceduralSkyMaterial; Color_Value : Godot.Color) is
      Color_Value_Argument : aliased constant Godot.Color := Color_Value;
   begin
      Runtime.Call (Set_Sky_Top_Color_Bind, "ProceduralSkyMaterial", "set_sky_top_color", 2920490490,
         Runtime.Not_Null (Godot.Handle (Self)), [Color_Value_Argument'Address], System.Null_Address);
   end Set_Sky_Top_Color;

   Get_Sky_Top_Color_Bind : Runtime.Method_Cache;

   function Get_Sky_Top_Color (Self : Godot.ProceduralSkyMaterial.ProceduralSkyMaterial) return Godot.Color is
      Result : aliased Godot.Color;
   begin
      Runtime.Call (Get_Sky_Top_Color_Bind, "ProceduralSkyMaterial", "get_sky_top_color", 3444240500,
         Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, Result'Address);
      return Result;
   end Get_Sky_Top_Color;

   Set_Sky_Horizon_Color_Bind : Runtime.Method_Cache;

   procedure Set_Sky_Horizon_Color
     (Self        : Godot.ProceduralSkyMaterial.ProceduralSkyMaterial;
      Color_Value : Godot.Color) is
      Color_Value_Argument : aliased constant Godot.Color := Color_Value;
   begin
      Runtime.Call (Set_Sky_Horizon_Color_Bind, "ProceduralSkyMaterial", "set_sky_horizon_color", 2920490490,
         Runtime.Not_Null (Godot.Handle (Self)), [Color_Value_Argument'Address], System.Null_Address);
   end Set_Sky_Horizon_Color;

   Get_Sky_Horizon_Color_Bind : Runtime.Method_Cache;

   function Get_Sky_Horizon_Color (Self : Godot.ProceduralSkyMaterial.ProceduralSkyMaterial) return Godot.Color is
      Result : aliased Godot.Color;
   begin
      Runtime.Call (Get_Sky_Horizon_Color_Bind, "ProceduralSkyMaterial", "get_sky_horizon_color", 3444240500,
         Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, Result'Address);
      return Result;
   end Get_Sky_Horizon_Color;

   Set_Sky_Curve_Bind : Runtime.Method_Cache;

   procedure Set_Sky_Curve (Self : Godot.ProceduralSkyMaterial.ProceduralSkyMaterial; Curve : Float) is
      Curve_Argument : aliased constant Long_Float := Long_Float (Curve);
   begin
      Runtime.Call (Set_Sky_Curve_Bind, "ProceduralSkyMaterial", "set_sky_curve", 373806689,
         Runtime.Not_Null (Godot.Handle (Self)), [Curve_Argument'Address], System.Null_Address);
   end Set_Sky_Curve;

   Get_Sky_Curve_Bind : Runtime.Method_Cache;

   function Get_Sky_Curve (Self : Godot.ProceduralSkyMaterial.ProceduralSkyMaterial) return Float is
      Result : aliased Long_Float := 0.0;
   begin
      Runtime.Call (Get_Sky_Curve_Bind, "ProceduralSkyMaterial", "get_sky_curve", 1740695150,
         Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, Result'Address);
      return Float (Result);
   end Get_Sky_Curve;

   Set_Sky_Energy_Multiplier_Bind : Runtime.Method_Cache;

   procedure Set_Sky_Energy_Multiplier (Self : Godot.ProceduralSkyMaterial.ProceduralSkyMaterial; Multiplier : Float) is
      Multiplier_Argument : aliased constant Long_Float := Long_Float (Multiplier);
   begin
      Runtime.Call (Set_Sky_Energy_Multiplier_Bind, "ProceduralSkyMaterial", "set_sky_energy_multiplier", 373806689,
         Runtime.Not_Null (Godot.Handle (Self)), [Multiplier_Argument'Address], System.Null_Address);
   end Set_Sky_Energy_Multiplier;

   Get_Sky_Energy_Multiplier_Bind : Runtime.Method_Cache;

   function Get_Sky_Energy_Multiplier (Self : Godot.ProceduralSkyMaterial.ProceduralSkyMaterial) return Float is
      Result : aliased Long_Float := 0.0;
   begin
      Runtime.Call (Get_Sky_Energy_Multiplier_Bind, "ProceduralSkyMaterial", "get_sky_energy_multiplier", 1740695150,
         Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, Result'Address);
      return Float (Result);
   end Get_Sky_Energy_Multiplier;

   Set_Sky_Cover_Bind : Runtime.Method_Cache;

   procedure Set_Sky_Cover
     (Self      : Godot.ProceduralSkyMaterial.ProceduralSkyMaterial;
      Sky_Cover : Godot.Texture2D.Texture2D'Class) is
      Sky_Cover_Argument : aliased constant System.Address := Godot.Handle (Sky_Cover);
   begin
      Runtime.Call (Set_Sky_Cover_Bind, "ProceduralSkyMaterial", "set_sky_cover", 4051416890,
         Runtime.Not_Null (Godot.Handle (Self)), [Sky_Cover_Argument'Address], System.Null_Address);
   end Set_Sky_Cover;

   Get_Sky_Cover_Bind : Runtime.Method_Cache;

   function Get_Sky_Cover
     (Self : Godot.ProceduralSkyMaterial.ProceduralSkyMaterial) return Godot.Texture2D.Texture2D'Class is
      Result : aliased System.Address := System.Null_Address;
   begin
      Runtime.Call (Get_Sky_Cover_Bind, "ProceduralSkyMaterial", "get_sky_cover", 3635182373,
         Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, Result'Address);
      return Godot.Texture2D.Texture2D'Class (Runtime.Wrap (Result, Godot.Texture2D.Texture2D'Tag, Owned => True));
   end Get_Sky_Cover;

   Set_Sky_Cover_Modulate_Bind : Runtime.Method_Cache;

   procedure Set_Sky_Cover_Modulate
     (Self        : Godot.ProceduralSkyMaterial.ProceduralSkyMaterial;
      Color_Value : Godot.Color) is
      Color_Value_Argument : aliased constant Godot.Color := Color_Value;
   begin
      Runtime.Call (Set_Sky_Cover_Modulate_Bind, "ProceduralSkyMaterial", "set_sky_cover_modulate", 2920490490,
         Runtime.Not_Null (Godot.Handle (Self)), [Color_Value_Argument'Address], System.Null_Address);
   end Set_Sky_Cover_Modulate;

   Get_Sky_Cover_Modulate_Bind : Runtime.Method_Cache;

   function Get_Sky_Cover_Modulate (Self : Godot.ProceduralSkyMaterial.ProceduralSkyMaterial) return Godot.Color is
      Result : aliased Godot.Color;
   begin
      Runtime.Call (Get_Sky_Cover_Modulate_Bind, "ProceduralSkyMaterial", "get_sky_cover_modulate", 3444240500,
         Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, Result'Address);
      return Result;
   end Get_Sky_Cover_Modulate;

   Set_Ground_Bottom_Color_Bind : Runtime.Method_Cache;

   procedure Set_Ground_Bottom_Color
     (Self        : Godot.ProceduralSkyMaterial.ProceduralSkyMaterial;
      Color_Value : Godot.Color) is
      Color_Value_Argument : aliased constant Godot.Color := Color_Value;
   begin
      Runtime.Call (Set_Ground_Bottom_Color_Bind, "ProceduralSkyMaterial", "set_ground_bottom_color", 2920490490,
         Runtime.Not_Null (Godot.Handle (Self)), [Color_Value_Argument'Address], System.Null_Address);
   end Set_Ground_Bottom_Color;

   Get_Ground_Bottom_Color_Bind : Runtime.Method_Cache;

   function Get_Ground_Bottom_Color (Self : Godot.ProceduralSkyMaterial.ProceduralSkyMaterial) return Godot.Color is
      Result : aliased Godot.Color;
   begin
      Runtime.Call (Get_Ground_Bottom_Color_Bind, "ProceduralSkyMaterial", "get_ground_bottom_color", 3444240500,
         Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, Result'Address);
      return Result;
   end Get_Ground_Bottom_Color;

   Set_Ground_Horizon_Color_Bind : Runtime.Method_Cache;

   procedure Set_Ground_Horizon_Color
     (Self        : Godot.ProceduralSkyMaterial.ProceduralSkyMaterial;
      Color_Value : Godot.Color) is
      Color_Value_Argument : aliased constant Godot.Color := Color_Value;
   begin
      Runtime.Call (Set_Ground_Horizon_Color_Bind, "ProceduralSkyMaterial", "set_ground_horizon_color", 2920490490,
         Runtime.Not_Null (Godot.Handle (Self)), [Color_Value_Argument'Address], System.Null_Address);
   end Set_Ground_Horizon_Color;

   Get_Ground_Horizon_Color_Bind : Runtime.Method_Cache;

   function Get_Ground_Horizon_Color (Self : Godot.ProceduralSkyMaterial.ProceduralSkyMaterial) return Godot.Color is
      Result : aliased Godot.Color;
   begin
      Runtime.Call (Get_Ground_Horizon_Color_Bind, "ProceduralSkyMaterial", "get_ground_horizon_color", 3444240500,
         Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, Result'Address);
      return Result;
   end Get_Ground_Horizon_Color;

   Set_Ground_Curve_Bind : Runtime.Method_Cache;

   procedure Set_Ground_Curve (Self : Godot.ProceduralSkyMaterial.ProceduralSkyMaterial; Curve : Float) is
      Curve_Argument : aliased constant Long_Float := Long_Float (Curve);
   begin
      Runtime.Call (Set_Ground_Curve_Bind, "ProceduralSkyMaterial", "set_ground_curve", 373806689,
         Runtime.Not_Null (Godot.Handle (Self)), [Curve_Argument'Address], System.Null_Address);
   end Set_Ground_Curve;

   Get_Ground_Curve_Bind : Runtime.Method_Cache;

   function Get_Ground_Curve (Self : Godot.ProceduralSkyMaterial.ProceduralSkyMaterial) return Float is
      Result : aliased Long_Float := 0.0;
   begin
      Runtime.Call (Get_Ground_Curve_Bind, "ProceduralSkyMaterial", "get_ground_curve", 1740695150,
         Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, Result'Address);
      return Float (Result);
   end Get_Ground_Curve;

   Set_Ground_Energy_Multiplier_Bind : Runtime.Method_Cache;

   procedure Set_Ground_Energy_Multiplier (Self : Godot.ProceduralSkyMaterial.ProceduralSkyMaterial; Energy : Float) is
      Energy_Argument : aliased constant Long_Float := Long_Float (Energy);
   begin
      Runtime.Call (Set_Ground_Energy_Multiplier_Bind, "ProceduralSkyMaterial", "set_ground_energy_multiplier",
         373806689, Runtime.Not_Null (Godot.Handle (Self)), [Energy_Argument'Address], System.Null_Address);
   end Set_Ground_Energy_Multiplier;

   Get_Ground_Energy_Multiplier_Bind : Runtime.Method_Cache;

   function Get_Ground_Energy_Multiplier (Self : Godot.ProceduralSkyMaterial.ProceduralSkyMaterial) return Float is
      Result : aliased Long_Float := 0.0;
   begin
      Runtime.Call (Get_Ground_Energy_Multiplier_Bind, "ProceduralSkyMaterial", "get_ground_energy_multiplier",
         1740695150, Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, Result'Address);
      return Float (Result);
   end Get_Ground_Energy_Multiplier;

   Set_Sun_Angle_Max_Bind : Runtime.Method_Cache;

   procedure Set_Sun_Angle_Max (Self : Godot.ProceduralSkyMaterial.ProceduralSkyMaterial; Degrees : Float) is
      Degrees_Argument : aliased constant Long_Float := Long_Float (Degrees);
   begin
      Runtime.Call (Set_Sun_Angle_Max_Bind, "ProceduralSkyMaterial", "set_sun_angle_max", 373806689,
         Runtime.Not_Null (Godot.Handle (Self)), [Degrees_Argument'Address], System.Null_Address);
   end Set_Sun_Angle_Max;

   Get_Sun_Angle_Max_Bind : Runtime.Method_Cache;

   function Get_Sun_Angle_Max (Self : Godot.ProceduralSkyMaterial.ProceduralSkyMaterial) return Float is
      Result : aliased Long_Float := 0.0;
   begin
      Runtime.Call (Get_Sun_Angle_Max_Bind, "ProceduralSkyMaterial", "get_sun_angle_max", 1740695150,
         Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, Result'Address);
      return Float (Result);
   end Get_Sun_Angle_Max;

   Set_Sun_Curve_Bind : Runtime.Method_Cache;

   procedure Set_Sun_Curve (Self : Godot.ProceduralSkyMaterial.ProceduralSkyMaterial; Curve : Float) is
      Curve_Argument : aliased constant Long_Float := Long_Float (Curve);
   begin
      Runtime.Call (Set_Sun_Curve_Bind, "ProceduralSkyMaterial", "set_sun_curve", 373806689,
         Runtime.Not_Null (Godot.Handle (Self)), [Curve_Argument'Address], System.Null_Address);
   end Set_Sun_Curve;

   Get_Sun_Curve_Bind : Runtime.Method_Cache;

   function Get_Sun_Curve (Self : Godot.ProceduralSkyMaterial.ProceduralSkyMaterial) return Float is
      Result : aliased Long_Float := 0.0;
   begin
      Runtime.Call (Get_Sun_Curve_Bind, "ProceduralSkyMaterial", "get_sun_curve", 1740695150,
         Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, Result'Address);
      return Float (Result);
   end Get_Sun_Curve;

   Set_Use_Debanding_Bind : Runtime.Method_Cache;

   procedure Set_Use_Debanding (Self : Godot.ProceduralSkyMaterial.ProceduralSkyMaterial; Use_Debanding : Boolean) is
      Use_Debanding_Argument : aliased constant Interfaces.Unsigned_8 := Boolean'Pos (Use_Debanding);
   begin
      Runtime.Call (Set_Use_Debanding_Bind, "ProceduralSkyMaterial", "set_use_debanding", 2586408642,
         Runtime.Not_Null (Godot.Handle (Self)), [Use_Debanding_Argument'Address], System.Null_Address);
   end Set_Use_Debanding;

   Get_Use_Debanding_Bind : Runtime.Method_Cache;

   function Get_Use_Debanding (Self : Godot.ProceduralSkyMaterial.ProceduralSkyMaterial) return Boolean is
      Result : aliased Interfaces.Unsigned_8 := 0;
   begin
      Runtime.Call (Get_Use_Debanding_Bind, "ProceduralSkyMaterial", "get_use_debanding", 36873697,
         Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, Result'Address);
      return Result /= 0;
   end Get_Use_Debanding;

   Set_Energy_Multiplier_Bind : Runtime.Method_Cache;

   procedure Set_Energy_Multiplier (Self : Godot.ProceduralSkyMaterial.ProceduralSkyMaterial; Multiplier : Float) is
      Multiplier_Argument : aliased constant Long_Float := Long_Float (Multiplier);
   begin
      Runtime.Call (Set_Energy_Multiplier_Bind, "ProceduralSkyMaterial", "set_energy_multiplier", 373806689,
         Runtime.Not_Null (Godot.Handle (Self)), [Multiplier_Argument'Address], System.Null_Address);
   end Set_Energy_Multiplier;

   Get_Energy_Multiplier_Bind : Runtime.Method_Cache;

   function Get_Energy_Multiplier (Self : Godot.ProceduralSkyMaterial.ProceduralSkyMaterial) return Float is
      Result : aliased Long_Float := 0.0;
   begin
      Runtime.Call (Get_Energy_Multiplier_Bind, "ProceduralSkyMaterial", "get_energy_multiplier", 1740695150,
         Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, Result'Address);
      return Float (Result);
   end Get_Energy_Multiplier;

   package body Extension is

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
         Shared.Start_Class;
         if Get_Shader_Rid /= null then
            Shared.Add_Virtual ("_get_shader_rid", Get_Shader_Rid_Thunk'Unrestricted_Access);
         end if;
         if Get_Shader_Mode /= null then
            Shared.Add_Virtual ("_get_shader_mode", Get_Shader_Mode_Thunk'Unrestricted_Access);
         end if;
         if Can_Do_Next_Pass /= null then
            Shared.Add_Virtual ("_can_do_next_pass", Can_Do_Next_Pass_Thunk'Unrestricted_Access);
         end if;
         if Can_Use_Render_Priority /= null then
            Shared.Add_Virtual ("_can_use_render_priority", Can_Use_Render_Priority_Thunk'Unrestricted_Access);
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
      Runtime.Register_Class ("ProceduralSkyMaterial", Godot.ProceduralSkyMaterial.ProceduralSkyMaterial'Tag,
        Make'Access, Counted => True);
   end Register;

begin
   Register;
end Godot.ProceduralSkyMaterial;
