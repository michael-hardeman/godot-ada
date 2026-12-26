--  GENERATED from extension_api.json by tools/generate.py. DO NOT EDIT.
--  Regenerate with: make generate

with Godot.RenderingDevice;
with Godot.Runtime;
with Godot.Virtuals;
with Interfaces;
with System;
with Godot.Virtuals.Resource;

package body Godot.RDShaderSPIRV is

   pragma Warnings (Off, "use clause for type*");
   use type Interfaces.Integer_64;
   use type Interfaces.Unsigned_8;
   pragma Warnings (On, "use clause for type*");

   function Make (Handle : System.Address; Counted : Boolean) return Godot.Wrapper'Class is
   begin
      return Result : Godot.RDShaderSPIRV.RDShaderSPIRV do
         Godot.Wrapper (Result).Handle := Handle;
         Godot.Wrapper (Result).Counted := Counted;
      end return;
   end Make;

   function Create return RDShaderSPIRV'Class is
   begin
      return RDShaderSPIRV'Class (Runtime.Construct_Object ("RDShaderSPIRV", RDShaderSPIRV'Tag));
   end Create;

   Set_Stage_Bytecode_Bind : Runtime.Method_Cache;

   procedure Set_Stage_Bytecode
     (Self     : Godot.RDShaderSPIRV.RDShaderSPIRV;
      Stage    : Godot.RenderingDevice.ShaderStage;
      Bytecode : Godot.PackedByteArray) is
      Stage_Argument : aliased constant Interfaces.Integer_64 := Godot.RenderingDevice.ShaderStage'Enum_Rep (Stage);
   begin
      Runtime.Call (Set_Stage_Bytecode_Bind, "RDShaderSPIRV", "set_stage_bytecode", 3514097977,
         Runtime.Not_Null (Godot.Handle (Self)), [Stage_Argument'Address, Bytecode.Value.Native'Address],
         System.Null_Address);
   end Set_Stage_Bytecode;

   Get_Stage_Bytecode_Bind : Runtime.Method_Cache;

   function Get_Stage_Bytecode
     (Self  : Godot.RDShaderSPIRV.RDShaderSPIRV;
      Stage : Godot.RenderingDevice.ShaderStage) return Godot.PackedByteArray is
      Stage_Argument : aliased constant Interfaces.Integer_64 := Godot.RenderingDevice.ShaderStage'Enum_Rep (Stage);
      Result : aliased Godot.PackedByteArray;
   begin
      Runtime.Call (Get_Stage_Bytecode_Bind, "RDShaderSPIRV", "get_stage_bytecode", 3816765404,
         Runtime.Not_Null (Godot.Handle (Self)), [Stage_Argument'Address], Result.Value.Native'Address);
      return Result;
   end Get_Stage_Bytecode;

   Set_Stage_Compile_Error_Bind : Runtime.Method_Cache;

   procedure Set_Stage_Compile_Error
     (Self          : Godot.RDShaderSPIRV.RDShaderSPIRV;
      Stage         : Godot.RenderingDevice.ShaderStage;
      Compile_Error : Godot.GString) is
      Stage_Argument : aliased constant Interfaces.Integer_64 := Godot.RenderingDevice.ShaderStage'Enum_Rep (Stage);
   begin
      Runtime.Call (Set_Stage_Compile_Error_Bind, "RDShaderSPIRV", "set_stage_compile_error", 620821314,
         Runtime.Not_Null (Godot.Handle (Self)), [Stage_Argument'Address, Compile_Error.Value.Native'Address],
         System.Null_Address);
   end Set_Stage_Compile_Error;

   Get_Stage_Compile_Error_Bind : Runtime.Method_Cache;

   function Get_Stage_Compile_Error
     (Self  : Godot.RDShaderSPIRV.RDShaderSPIRV;
      Stage : Godot.RenderingDevice.ShaderStage) return Godot.GString is
      Stage_Argument : aliased constant Interfaces.Integer_64 := Godot.RenderingDevice.ShaderStage'Enum_Rep (Stage);
      Result : aliased Godot.GString;
   begin
      Runtime.Call (Get_Stage_Compile_Error_Bind, "RDShaderSPIRV", "get_stage_compile_error", 3354920045,
         Runtime.Not_Null (Godot.Handle (Self)), [Stage_Argument'Address], Result.Value.Native'Address);
      return Result;
   end Get_Stage_Compile_Error;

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
      Runtime.Register_Class ("RDShaderSPIRV", Godot.RDShaderSPIRV.RDShaderSPIRV'Tag, Make'Access, Counted => True);
   end Register;

begin
   Register;
end Godot.RDShaderSPIRV;
