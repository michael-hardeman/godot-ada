--  GENERATED from extension_api.json by tools/generate.py. DO NOT EDIT.
--  Regenerate with: make generate

with Godot.RDShaderSPIRV;
with Godot.Runtime;
with Godot.Virtuals;
with Interfaces;
with System;
with Ada.Unchecked_Deallocation;
with System.Address_To_Access_Conversions;
with Godot.Registry;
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
      return RDShaderFile'Class (Runtime.Construct_Object ("RDShaderFile", RDShaderFile'Tag, Counted => True));
   end Create;

   Set_Bytecode_Bind : Runtime.Method_Cache;

   procedure Set_Bytecode
     (Self     : Godot.RDShaderFile.RDShaderFile;
      Bytecode : Godot.RDShaderSPIRV.RDShaderSPIRV'Class;
      Version  : Godot.StringName := +"") is
      Bytecode_Argument : aliased constant System.Address := Godot.Handle (Bytecode);
   begin
      Runtime.Call (Set_Bytecode_Bind, "RDShaderFile", "set_bytecode", 1526857008, Godot.Handle (Self),
         [Bytecode_Argument'Address, Version.Value.Native'Address], System.Null_Address);
   end Set_Bytecode;

   Get_Spirv_Bind : Runtime.Method_Cache;

   function Get_Spirv
     (Self    : Godot.RDShaderFile.RDShaderFile;
      Version : Godot.StringName := +"") return Godot.RDShaderSPIRV.RDShaderSPIRV'Class is
      Result : aliased System.Address := System.Null_Address;
   begin
      Runtime.Call (Get_Spirv_Bind, "RDShaderFile", "get_spirv", 2689310080, Godot.Handle (Self),
         [Version.Value.Native'Address], Result'Address);
      return Godot.RDShaderSPIRV.RDShaderSPIRV'Class (Runtime.Wrap (Result, Godot.RDShaderSPIRV.RDShaderSPIRV'Tag,
         Counted => True, Owned => True));
   end Get_Spirv;

   Get_Version_List_Bind : Runtime.Method_Cache;

   function Get_Version_List (Self : Godot.RDShaderFile.RDShaderFile) return Godot.GArray is
      Result : aliased Godot.GArray;
   begin
      Runtime.Call (Get_Version_List_Bind, "RDShaderFile", "get_version_list", 3995934104, Godot.Handle (Self),
         Runtime.NO_ARGUMENTS, Result.Value.Native'Address);
      return Result;
   end Get_Version_List;

   Set_Base_Error_Bind : Runtime.Method_Cache;

   procedure Set_Base_Error (Self : Godot.RDShaderFile.RDShaderFile; Error : Godot.GString) is
   begin
      Runtime.Call (Set_Base_Error_Bind, "RDShaderFile", "set_base_error", 83702148, Godot.Handle (Self),
         [Error.Value.Native'Address], System.Null_Address);
   end Set_Base_Error;

   Get_Base_Error_Bind : Runtime.Method_Cache;

   function Get_Base_Error (Self : Godot.RDShaderFile.RDShaderFile) return Godot.GString is
      Result : aliased Godot.GString;
   begin
      Runtime.Call (Get_Base_Error_Bind, "RDShaderFile", "get_base_error", 201670096, Godot.Handle (Self),
         Runtime.NO_ARGUMENTS, Result.Value.Native'Address);
      return Result;
   end Get_Base_Error;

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
         Class := Registry.New_Class (Name, "RDShaderFile", New_Instance'Unrestricted_Access,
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
      Runtime.Register_Class ("RDShaderFile", Godot.RDShaderFile.RDShaderFile'Tag, Make'Access);
   end Register;

begin
   Register;
end Godot.RDShaderFile;
