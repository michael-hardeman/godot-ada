--  GENERATED from extension_api.json by tools/generate.py. DO NOT EDIT.
--  Regenerate with: make generate

with Godot.Runtime;
with Godot.Shader;
with Godot.Virtuals;
with Interfaces;
with System;
with Godot.Virtuals.Material;
with Godot.Virtuals.Resource;

package body Godot.ShaderMaterial is

   pragma Warnings (Off, "use clause for type*");
   use type Interfaces.Integer_64;
   use type Interfaces.Unsigned_8;
   pragma Warnings (On, "use clause for type*");

   function Make (Handle : System.Address; Counted : Boolean) return Godot.Wrapper'Class is
   begin
      return Result : Godot.ShaderMaterial.ShaderMaterial do
         Godot.Wrapper (Result).Handle := Handle;
         Godot.Wrapper (Result).Counted := Counted;
      end return;
   end Make;

   function Create return ShaderMaterial'Class is
   begin
      return ShaderMaterial'Class (Runtime.Construct_Object ("ShaderMaterial", ShaderMaterial'Tag));
   end Create;

   Set_Shader_Bind : Runtime.Method_Cache;

   procedure Set_Shader (Self : Godot.ShaderMaterial.ShaderMaterial; Shader_Value : Godot.Shader.Shader'Class) is
      Shader_Value_Argument : aliased constant System.Address := Godot.Handle (Shader_Value);
   begin
      Runtime.Call (Set_Shader_Bind, "ShaderMaterial", "set_shader", 3341921675,
         Runtime.Not_Null (Godot.Handle (Self)), [Shader_Value_Argument'Address], System.Null_Address);
   end Set_Shader;

   Get_Shader_Bind : Runtime.Method_Cache;

   function Get_Shader (Self : Godot.ShaderMaterial.ShaderMaterial) return Godot.Shader.Shader'Class is
      Result : aliased System.Address := System.Null_Address;
   begin
      Runtime.Call (Get_Shader_Bind, "ShaderMaterial", "get_shader", 2078273437,
         Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, Result'Address);
      return Godot.Shader.Shader'Class (Runtime.Wrap (Result, Godot.Shader.Shader'Tag, Owned => True));
   end Get_Shader;

   Set_Shader_Parameter_Bind : Runtime.Method_Cache;

   procedure Set_Shader_Parameter
     (Self  : Godot.ShaderMaterial.ShaderMaterial;
      Param : Godot.StringName;
      Value : Godot.Variant) is
   begin
      Runtime.Call (Set_Shader_Parameter_Bind, "ShaderMaterial", "set_shader_parameter", 3776071444,
         Runtime.Not_Null (Godot.Handle (Self)), [Param.Value.Native'Address, Value.Value.Native'Address],
         System.Null_Address);
   end Set_Shader_Parameter;

   Get_Shader_Parameter_Bind : Runtime.Method_Cache;

   function Get_Shader_Parameter
     (Self  : Godot.ShaderMaterial.ShaderMaterial;
      Param : Godot.StringName) return Godot.Variant is
      Result : aliased Godot.Variant;
   begin
      Runtime.Call (Get_Shader_Parameter_Bind, "ShaderMaterial", "get_shader_parameter", 2760726917,
         Runtime.Not_Null (Godot.Handle (Self)), [Param.Value.Native'Address], Result.Value.Native'Address);
      return Result;
   end Get_Shader_Parameter;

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
      Runtime.Register_Class ("ShaderMaterial", Godot.ShaderMaterial.ShaderMaterial'Tag, Make'Access, Counted => True);
   end Register;

begin
   Register;
end Godot.ShaderMaterial;
