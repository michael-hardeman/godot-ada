--  GENERATED from extension_api.json by tools/generate.py. DO NOT EDIT.
--  Regenerate with: make generate

with Godot.RDShaderSPIRV;
with Godot.Runtime;
with Godot.Virtuals;
with Interfaces;
with System;
with Godot.Virtuals.Resource;

package body Godot.RDShaderFile is

   pragma Warnings (Off, "use clause for type*");
   use type Interfaces.Integer_64;
   use type Interfaces.Unsigned_8;
   pragma Warnings (On, "use clause for type*");

   function Make (Handle : System.Address; Counted : Boolean) return Godot.Wrapper'Class is
   begin
      return Result : Godot.RDShaderFile.RDShaderFile do
         Godot.Wrapper (Result).Handle := Handle;
         Godot.Wrapper (Result).Counted := Counted;
      end return;
   end Make;

   function Create return RDShaderFile'Class is
   begin
      return RDShaderFile'Class (Runtime.Construct_Object ("RDShaderFile", RDShaderFile'Tag));
   end Create;

   Set_Bytecode_Bind : Runtime.Method_Cache;

   procedure Set_Bytecode
     (Self     : Godot.RDShaderFile.RDShaderFile;
      Bytecode : Godot.RDShaderSPIRV.RDShaderSPIRV'Class;
      Version  : Godot.StringName := "") is
      Bytecode_Argument : aliased constant System.Address := Godot.Handle (Bytecode);
   begin
      Runtime.Call (Set_Bytecode_Bind, "RDShaderFile", "set_bytecode", 1526857008,
         Runtime.Not_Null (Godot.Handle (Self)), [Bytecode_Argument'Address, Version.Value.Native'Address],
         System.Null_Address);
   end Set_Bytecode;

   Get_Spirv_Bind : Runtime.Method_Cache;

   function Get_Spirv
     (Self    : Godot.RDShaderFile.RDShaderFile;
      Version : Godot.StringName := "") return Godot.RDShaderSPIRV.RDShaderSPIRV'Class is
      Result : aliased System.Address := System.Null_Address;
   begin
      Runtime.Call (Get_Spirv_Bind, "RDShaderFile", "get_spirv", 2689310080, Runtime.Not_Null (Godot.Handle (Self)),
         [Version.Value.Native'Address], Result'Address);
      return Godot.RDShaderSPIRV.RDShaderSPIRV'Class (Runtime.Wrap (Result, Godot.RDShaderSPIRV.RDShaderSPIRV'Tag,
         Owned => True));
   end Get_Spirv;

   Get_Version_List_Bind : Runtime.Method_Cache;

   function Get_Version_List (Self : Godot.RDShaderFile.RDShaderFile) return Godot.GArray is
      Result : aliased Godot.GArray;
   begin
      Runtime.Call (Get_Version_List_Bind, "RDShaderFile", "get_version_list", 3995934104,
         Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, Result.Value.Native'Address);
      return Result;
   end Get_Version_List;

   Set_Base_Error_Bind : Runtime.Method_Cache;

   procedure Set_Base_Error (Self : Godot.RDShaderFile.RDShaderFile; Error : Godot.GString) is
   begin
      Runtime.Call (Set_Base_Error_Bind, "RDShaderFile", "set_base_error", 83702148,
         Runtime.Not_Null (Godot.Handle (Self)), [Error.Value.Native'Address], System.Null_Address);
   end Set_Base_Error;

   Get_Base_Error_Bind : Runtime.Method_Cache;

   function Get_Base_Error (Self : Godot.RDShaderFile.RDShaderFile) return Godot.GString is
      Result : aliased Godot.GString;
   begin
      Runtime.Call (Get_Base_Error_Bind, "RDShaderFile", "get_base_error", 201670096,
         Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, Result.Value.Native'Address);
      return Result;
   end Get_Base_Error;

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
      Runtime.Register_Class ("RDShaderFile", Godot.RDShaderFile.RDShaderFile'Tag, Make'Access, Counted => True);
   end Register;

begin
   Register;
end Godot.RDShaderFile;
