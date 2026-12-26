--  GENERATED from extension_api.json by tools/generate.py. DO NOT EDIT.
--  Regenerate with: make generate

with Godot.RenderingDevice;
with Godot.Runtime;
with Godot.Virtuals;
with Interfaces;
with System;
with Ada.Unchecked_Deallocation;
with System.Address_To_Access_Conversions;
with Godot.Registry;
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
      return RDShaderSPIRV'Class (Runtime.Construct_Object ("RDShaderSPIRV", RDShaderSPIRV'Tag, Counted => True));
   end Create;

   Set_Stage_Bytecode_Bind : Runtime.Method_Cache;

   procedure Set_Stage_Bytecode
     (Self     : Godot.RDShaderSPIRV.RDShaderSPIRV;
      Stage    : Godot.RenderingDevice.ShaderStage;
      Bytecode : Godot.PackedByteArray) is
      Stage_Argument : aliased constant Interfaces.Integer_64 := Godot.RenderingDevice.ShaderStage'Enum_Rep (Stage);
   begin
      Runtime.Call (Set_Stage_Bytecode_Bind, "RDShaderSPIRV", "set_stage_bytecode", 3514097977, Godot.Handle (Self),
         [Stage_Argument'Address, Bytecode.Value.Native'Address], System.Null_Address);
   end Set_Stage_Bytecode;

   Get_Stage_Bytecode_Bind : Runtime.Method_Cache;

   function Get_Stage_Bytecode
     (Self  : Godot.RDShaderSPIRV.RDShaderSPIRV;
      Stage : Godot.RenderingDevice.ShaderStage) return Godot.PackedByteArray is
      Stage_Argument : aliased constant Interfaces.Integer_64 := Godot.RenderingDevice.ShaderStage'Enum_Rep (Stage);
      Result : aliased Godot.PackedByteArray;
   begin
      Runtime.Call (Get_Stage_Bytecode_Bind, "RDShaderSPIRV", "get_stage_bytecode", 3816765404, Godot.Handle (Self),
         [Stage_Argument'Address], Result.Value.Native'Address);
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
         Godot.Handle (Self), [Stage_Argument'Address, Compile_Error.Value.Native'Address], System.Null_Address);
   end Set_Stage_Compile_Error;

   Get_Stage_Compile_Error_Bind : Runtime.Method_Cache;

   function Get_Stage_Compile_Error
     (Self  : Godot.RDShaderSPIRV.RDShaderSPIRV;
      Stage : Godot.RenderingDevice.ShaderStage) return Godot.GString is
      Stage_Argument : aliased constant Interfaces.Integer_64 := Godot.RenderingDevice.ShaderStage'Enum_Rep (Stage);
      Result : aliased Godot.GString;
   begin
      Runtime.Call (Get_Stage_Compile_Error_Bind, "RDShaderSPIRV", "get_stage_compile_error", 3354920045,
         Godot.Handle (Self), [Stage_Argument'Address], Result.Value.Native'Address);
      return Result;
   end Get_Stage_Compile_Error;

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
         Class := Registry.New_Class (Name, "RDShaderSPIRV", New_Instance'Unrestricted_Access,
           Free_Instance'Unrestricted_Access, Runs_In_Editor);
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
      Runtime.Register_Class ("RDShaderSPIRV", Godot.RDShaderSPIRV.RDShaderSPIRV'Tag, Make'Access);
   end Register;

begin
   Register;
end Godot.RDShaderSPIRV;
