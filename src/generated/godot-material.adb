--  GENERATED from extension_api.json by tools/generate.py. DO NOT EDIT.
--  Regenerate with: make generate

with Godot.Runtime;
with Godot.Shader;
with Godot.Virtuals;
with Interfaces;
with System;
with Godot.Virtuals.Material;
with Godot.Virtuals.Resource;

package body Godot.Material is

   pragma Warnings (Off, "use clause for type*");
   use type Interfaces.Integer_64;
   use type Interfaces.Unsigned_8;
   pragma Warnings (On, "use clause for type*");

   function Make (Handle : System.Address; Counted : Boolean) return Godot.Wrapper'Class is
   begin
      return Result : Godot.Material.Material do
         Godot.Wrapper (Result).Handle := Handle;
         Godot.Wrapper (Result).Counted := Counted;
      end return;
   end Make;

   function Create return Material'Class is
   begin
      return Material'Class (Runtime.Construct_Object ("Material", Material'Tag));
   end Create;

   Set_Next_Pass_Bind : Runtime.Method_Cache;

   procedure Set_Next_Pass (Self : Godot.Material.Material; Next_Pass : Godot.Material.Material'Class) is
      Next_Pass_Argument : aliased constant System.Address := Godot.Handle (Next_Pass);
   begin
      Runtime.Call (Set_Next_Pass_Bind, "Material", "set_next_pass", 2757459619,
         Runtime.Not_Null (Godot.Handle (Self)), [Next_Pass_Argument'Address], System.Null_Address);
   end Set_Next_Pass;

   Get_Next_Pass_Bind : Runtime.Method_Cache;

   function Get_Next_Pass (Self : Godot.Material.Material) return Godot.Material.Material'Class is
      Result : aliased System.Address := System.Null_Address;
   begin
      Runtime.Call (Get_Next_Pass_Bind, "Material", "get_next_pass", 5934680, Runtime.Not_Null (Godot.Handle (Self)),
         Runtime.NO_ARGUMENTS, Result'Address);
      return Godot.Material.Material'Class (Runtime.Wrap (Result, Godot.Material.Material'Tag, Owned => True));
   end Get_Next_Pass;

   Set_Render_Priority_Bind : Runtime.Method_Cache;

   procedure Set_Render_Priority (Self : Godot.Material.Material; Priority : Integer) is
      Priority_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Priority);
   begin
      Runtime.Call (Set_Render_Priority_Bind, "Material", "set_render_priority", 1286410249,
         Runtime.Not_Null (Godot.Handle (Self)), [Priority_Argument'Address], System.Null_Address);
   end Set_Render_Priority;

   Get_Render_Priority_Bind : Runtime.Method_Cache;

   function Get_Render_Priority (Self : Godot.Material.Material) return Integer is
      Result : aliased Interfaces.Integer_64 := 0;
   begin
      Runtime.Call (Get_Render_Priority_Bind, "Material", "get_render_priority", 3905245786,
         Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, Result'Address);
      return Integer (Result);
   end Get_Render_Priority;

   Inspect_Native_Shader_Code_Bind : Runtime.Method_Cache;

   procedure Inspect_Native_Shader_Code (Self : Godot.Material.Material) is
   begin
      Runtime.Call (Inspect_Native_Shader_Code_Bind, "Material", "inspect_native_shader_code", 3218959716,
         Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, System.Null_Address);
   end Inspect_Native_Shader_Code;

   Create_Placeholder_Bind : Runtime.Method_Cache;

   function Create_Placeholder (Self : Godot.Material.Material) return Godot.Resource.Resource'Class is
      Result : aliased System.Address := System.Null_Address;
   begin
      Runtime.Call (Create_Placeholder_Bind, "Material", "create_placeholder", 121922552,
         Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, Result'Address);
      return Godot.Resource.Resource'Class (Runtime.Wrap (Result, Godot.Resource.Resource'Tag, Owned => True));
   end Create_Placeholder;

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
      Runtime.Register_Class ("Material", Godot.Material.Material'Tag, Make'Access, Counted => True);
   end Register;

begin
   Register;
end Godot.Material;
