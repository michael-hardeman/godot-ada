--  GENERATED from extension_api.json by tools/generate.py. DO NOT EDIT.
--  Regenerate with: make generate

with Godot.Runtime;
with Godot.Texture;
with Godot.Virtuals;
with Interfaces;
with System;
with Godot.Virtuals.Resource;

package body Godot.Shader is

   pragma Warnings (Off, "use clause for type*");
   use type Interfaces.Integer_64;
   use type Interfaces.Unsigned_8;
   pragma Warnings (On, "use clause for type*");

   function Make (Handle : System.Address; Counted : Boolean) return Godot.Wrapper'Class is
   begin
      return Result : Godot.Shader.Shader do
         Godot.Wrapper (Result).Handle := Handle;
         Godot.Wrapper (Result).Counted := Counted;
      end return;
   end Make;

   function Create return Shader'Class is
   begin
      return Shader'Class (Runtime.Construct_Object ("Shader", Shader'Tag));
   end Create;

   Get_Mode_Bind : Runtime.Method_Cache;

   function Get_Mode (Self : Godot.Shader.Shader) return Godot.Shader.Mode is
      Result : aliased Interfaces.Integer_64 := 0;
   begin
      Runtime.Call (Get_Mode_Bind, "Shader", "get_mode", 3392948163, Runtime.Not_Null (Godot.Handle (Self)),
         Runtime.NO_ARGUMENTS, Result'Address);
      return Godot.Shader.Mode'Enum_Val (Result);
   end Get_Mode;

   Set_Code_Bind : Runtime.Method_Cache;

   procedure Set_Code (Self : Godot.Shader.Shader; Code : Godot.GString) is
   begin
      Runtime.Call (Set_Code_Bind, "Shader", "set_code", 83702148, Runtime.Not_Null (Godot.Handle (Self)),
         [Code.Value.Native'Address], System.Null_Address);
   end Set_Code;

   Get_Code_Bind : Runtime.Method_Cache;

   function Get_Code (Self : Godot.Shader.Shader) return Godot.GString is
      Result : aliased Godot.GString;
   begin
      Runtime.Call (Get_Code_Bind, "Shader", "get_code", 201670096, Runtime.Not_Null (Godot.Handle (Self)),
         Runtime.NO_ARGUMENTS, Result.Value.Native'Address);
      return Result;
   end Get_Code;

   Set_Default_Texture_Parameter_Bind : Runtime.Method_Cache;

   procedure Set_Default_Texture_Parameter
     (Self          : Godot.Shader.Shader;
      Name          : Godot.StringName;
      Texture_Value : Godot.Texture.Texture'Class;
      Index         : Integer := 0) is
      Texture_Value_Argument : aliased constant System.Address := Godot.Handle (Texture_Value);
      Index_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Index);
   begin
      Runtime.Call (Set_Default_Texture_Parameter_Bind, "Shader", "set_default_texture_parameter", 3850209648,
         Runtime.Not_Null (Godot.Handle (Self)), [Name.Value.Native'Address, Texture_Value_Argument'Address,
         Index_Argument'Address], System.Null_Address);
   end Set_Default_Texture_Parameter;

   Get_Default_Texture_Parameter_Bind : Runtime.Method_Cache;

   function Get_Default_Texture_Parameter
     (Self  : Godot.Shader.Shader;
      Name  : Godot.StringName;
      Index : Integer := 0) return Godot.Texture.Texture'Class is
      Index_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Index);
      Result : aliased System.Address := System.Null_Address;
   begin
      Runtime.Call (Get_Default_Texture_Parameter_Bind, "Shader", "get_default_texture_parameter", 4213877425,
         Runtime.Not_Null (Godot.Handle (Self)), [Name.Value.Native'Address, Index_Argument'Address], Result'Address);
      return Godot.Texture.Texture'Class (Runtime.Wrap (Result, Godot.Texture.Texture'Tag, Owned => True));
   end Get_Default_Texture_Parameter;

   Get_Shader_Uniform_List_Bind : Runtime.Method_Cache;

   function Get_Shader_Uniform_List (Self : Godot.Shader.Shader; Get_Groups : Boolean := False) return Godot.GArray is
      Get_Groups_Argument : aliased constant Interfaces.Unsigned_8 := Boolean'Pos (Get_Groups);
      Result : aliased Godot.GArray;
   begin
      Runtime.Call (Get_Shader_Uniform_List_Bind, "Shader", "get_shader_uniform_list", 1230511656,
         Runtime.Not_Null (Godot.Handle (Self)), [Get_Groups_Argument'Address], Result.Value.Native'Address);
      return Result;
   end Get_Shader_Uniform_List;

   Set_Include_Path_Bind : Runtime.Method_Cache;

   procedure Set_Include_Path (Self : Godot.Shader.Shader; Path : Godot.GString) is
   begin
      Runtime.Call (Set_Include_Path_Bind, "Shader", "set_include_path", 83702148,
         Runtime.Not_Null (Godot.Handle (Self)), [Path.Value.Native'Address], System.Null_Address);
   end Set_Include_Path;

   Inspect_Native_Shader_Code_Bind : Runtime.Method_Cache;

   procedure Inspect_Native_Shader_Code (Self : Godot.Shader.Shader) is
   begin
      Runtime.Call (Inspect_Native_Shader_Code_Bind, "Shader", "inspect_native_shader_code", 3218959716,
         Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, System.Null_Address);
   end Inspect_Native_Shader_Code;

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
      Runtime.Register_Class ("Shader", Godot.Shader.Shader'Tag, Make'Access, Counted => True);
   end Register;

begin
   Register;
end Godot.Shader;
