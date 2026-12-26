--  GENERATED from extension_api.json by tools/generate.py. DO NOT EDIT.
--  Regenerate with: make generate

with Godot.RenderData;
with Godot.Runtime;
with Godot.Virtuals;
with Interfaces;
with System;
with Godot.Virtuals.CompositorEffect;
with Godot.Virtuals.Resource;

package body Godot.CompositorEffect is

   pragma Warnings (Off, "use clause for type*");
   use type Interfaces.Integer_64;
   use type Interfaces.Unsigned_8;
   pragma Warnings (On, "use clause for type*");

   function Make (Handle : System.Address; Counted : Boolean) return Godot.Wrapper'Class is
   begin
      return Result : Godot.CompositorEffect.CompositorEffect do
         Godot.Wrapper (Result).Handle := Handle;
         Godot.Wrapper (Result).Counted := Counted;
      end return;
   end Make;

   function Create return CompositorEffect'Class is
   begin
      return CompositorEffect'Class (Runtime.Construct_Object ("CompositorEffect", CompositorEffect'Tag));
   end Create;

   Set_Enabled_Bind : Runtime.Method_Cache;

   procedure Set_Enabled (Self : Godot.CompositorEffect.CompositorEffect; Enabled : Boolean) is
      Enabled_Argument : aliased constant Interfaces.Unsigned_8 := Boolean'Pos (Enabled);
   begin
      Runtime.Call (Set_Enabled_Bind, "CompositorEffect", "set_enabled", 2586408642,
         Runtime.Not_Null (Godot.Handle (Self)), [Enabled_Argument'Address], System.Null_Address);
   end Set_Enabled;

   Get_Enabled_Bind : Runtime.Method_Cache;

   function Get_Enabled (Self : Godot.CompositorEffect.CompositorEffect) return Boolean is
      Result : aliased Interfaces.Unsigned_8 := 0;
   begin
      Runtime.Call (Get_Enabled_Bind, "CompositorEffect", "get_enabled", 36873697,
         Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, Result'Address);
      return Result /= 0;
   end Get_Enabled;

   Set_Effect_Callback_Type_Bind : Runtime.Method_Cache;

   procedure Set_Effect_Callback_Type
     (Self                 : Godot.CompositorEffect.CompositorEffect;
      Effect_Callback_Type : Godot.CompositorEffect.EffectCallbackType) is
      Effect_Callback_Type_Argument : aliased constant Interfaces.Integer_64 :=
        Godot.CompositorEffect.EffectCallbackType'Enum_Rep (Effect_Callback_Type);
   begin
      Runtime.Call (Set_Effect_Callback_Type_Bind, "CompositorEffect", "set_effect_callback_type", 1390728419,
         Runtime.Not_Null (Godot.Handle (Self)), [Effect_Callback_Type_Argument'Address], System.Null_Address);
   end Set_Effect_Callback_Type;

   Get_Effect_Callback_Type_Bind : Runtime.Method_Cache;

   function Get_Effect_Callback_Type
     (Self : Godot.CompositorEffect.CompositorEffect) return Godot.CompositorEffect.EffectCallbackType is
      Result : aliased Interfaces.Integer_64 := 0;
   begin
      Runtime.Call (Get_Effect_Callback_Type_Bind, "CompositorEffect", "get_effect_callback_type", 1221912590,
         Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, Result'Address);
      return Godot.CompositorEffect.EffectCallbackType'Enum_Val (Result);
   end Get_Effect_Callback_Type;

   Set_Access_Resolved_Color_Bind : Runtime.Method_Cache;

   procedure Set_Access_Resolved_Color (Self : Godot.CompositorEffect.CompositorEffect; Enable : Boolean) is
      Enable_Argument : aliased constant Interfaces.Unsigned_8 := Boolean'Pos (Enable);
   begin
      Runtime.Call (Set_Access_Resolved_Color_Bind, "CompositorEffect", "set_access_resolved_color", 2586408642,
         Runtime.Not_Null (Godot.Handle (Self)), [Enable_Argument'Address], System.Null_Address);
   end Set_Access_Resolved_Color;

   Get_Access_Resolved_Color_Bind : Runtime.Method_Cache;

   function Get_Access_Resolved_Color (Self : Godot.CompositorEffect.CompositorEffect) return Boolean is
      Result : aliased Interfaces.Unsigned_8 := 0;
   begin
      Runtime.Call (Get_Access_Resolved_Color_Bind, "CompositorEffect", "get_access_resolved_color", 36873697,
         Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, Result'Address);
      return Result /= 0;
   end Get_Access_Resolved_Color;

   Set_Access_Resolved_Depth_Bind : Runtime.Method_Cache;

   procedure Set_Access_Resolved_Depth (Self : Godot.CompositorEffect.CompositorEffect; Enable : Boolean) is
      Enable_Argument : aliased constant Interfaces.Unsigned_8 := Boolean'Pos (Enable);
   begin
      Runtime.Call (Set_Access_Resolved_Depth_Bind, "CompositorEffect", "set_access_resolved_depth", 2586408642,
         Runtime.Not_Null (Godot.Handle (Self)), [Enable_Argument'Address], System.Null_Address);
   end Set_Access_Resolved_Depth;

   Get_Access_Resolved_Depth_Bind : Runtime.Method_Cache;

   function Get_Access_Resolved_Depth (Self : Godot.CompositorEffect.CompositorEffect) return Boolean is
      Result : aliased Interfaces.Unsigned_8 := 0;
   begin
      Runtime.Call (Get_Access_Resolved_Depth_Bind, "CompositorEffect", "get_access_resolved_depth", 36873697,
         Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, Result'Address);
      return Result /= 0;
   end Get_Access_Resolved_Depth;

   Set_Needs_Motion_Vectors_Bind : Runtime.Method_Cache;

   procedure Set_Needs_Motion_Vectors (Self : Godot.CompositorEffect.CompositorEffect; Enable : Boolean) is
      Enable_Argument : aliased constant Interfaces.Unsigned_8 := Boolean'Pos (Enable);
   begin
      Runtime.Call (Set_Needs_Motion_Vectors_Bind, "CompositorEffect", "set_needs_motion_vectors", 2586408642,
         Runtime.Not_Null (Godot.Handle (Self)), [Enable_Argument'Address], System.Null_Address);
   end Set_Needs_Motion_Vectors;

   Get_Needs_Motion_Vectors_Bind : Runtime.Method_Cache;

   function Get_Needs_Motion_Vectors (Self : Godot.CompositorEffect.CompositorEffect) return Boolean is
      Result : aliased Interfaces.Unsigned_8 := 0;
   begin
      Runtime.Call (Get_Needs_Motion_Vectors_Bind, "CompositorEffect", "get_needs_motion_vectors", 36873697,
         Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, Result'Address);
      return Result /= 0;
   end Get_Needs_Motion_Vectors;

   Set_Needs_Normal_Roughness_Bind : Runtime.Method_Cache;

   procedure Set_Needs_Normal_Roughness (Self : Godot.CompositorEffect.CompositorEffect; Enable : Boolean) is
      Enable_Argument : aliased constant Interfaces.Unsigned_8 := Boolean'Pos (Enable);
   begin
      Runtime.Call (Set_Needs_Normal_Roughness_Bind, "CompositorEffect", "set_needs_normal_roughness", 2586408642,
         Runtime.Not_Null (Godot.Handle (Self)), [Enable_Argument'Address], System.Null_Address);
   end Set_Needs_Normal_Roughness;

   Get_Needs_Normal_Roughness_Bind : Runtime.Method_Cache;

   function Get_Needs_Normal_Roughness (Self : Godot.CompositorEffect.CompositorEffect) return Boolean is
      Result : aliased Interfaces.Unsigned_8 := 0;
   begin
      Runtime.Call (Get_Needs_Normal_Roughness_Bind, "CompositorEffect", "get_needs_normal_roughness", 36873697,
         Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, Result'Address);
      return Result /= 0;
   end Get_Needs_Normal_Roughness;

   Set_Needs_Separate_Specular_Bind : Runtime.Method_Cache;

   procedure Set_Needs_Separate_Specular (Self : Godot.CompositorEffect.CompositorEffect; Enable : Boolean) is
      Enable_Argument : aliased constant Interfaces.Unsigned_8 := Boolean'Pos (Enable);
   begin
      Runtime.Call (Set_Needs_Separate_Specular_Bind, "CompositorEffect", "set_needs_separate_specular", 2586408642,
         Runtime.Not_Null (Godot.Handle (Self)), [Enable_Argument'Address], System.Null_Address);
   end Set_Needs_Separate_Specular;

   Get_Needs_Separate_Specular_Bind : Runtime.Method_Cache;

   function Get_Needs_Separate_Specular (Self : Godot.CompositorEffect.CompositorEffect) return Boolean is
      Result : aliased Interfaces.Unsigned_8 := 0;
   begin
      Runtime.Call (Get_Needs_Separate_Specular_Bind, "CompositorEffect", "get_needs_separate_specular", 36873697,
         Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, Result'Address);
      return Result /= 0;
   end Get_Needs_Separate_Specular;

   package body Extension is

      pragma Warnings (Off, "*is not modified, could be declared constant");
      Render_Callback_Callback :
        access procedure
          (Self                 : in out Extended;
           Effect_Callback_Type : Integer;
           Render_Data          : Godot.RenderData.RenderData'Class) := Render_Callback;
      procedure Render_Callback_Thunk
        is new Godot.Virtuals.CompositorEffect.Render_Callback
          (Extended, Render_Callback_Callback);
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
         if Render_Callback /= null then
            Shared.Add_Virtual ("_render_callback", Render_Callback_Thunk'Unrestricted_Access);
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
      Runtime.Register_Class ("CompositorEffect", Godot.CompositorEffect.CompositorEffect'Tag, Make'Access,
        Counted => True);
   end Register;

begin
   Register;
end Godot.CompositorEffect;
