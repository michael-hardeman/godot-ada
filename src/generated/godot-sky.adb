--  GENERATED from extension_api.json by tools/generate.py. DO NOT EDIT.
--  Regenerate with: make generate

with Godot.Material;
with Godot.Runtime;
with Godot.Virtuals;
with Interfaces;
with System;
with Godot.Virtuals.Resource;

package body Godot.Sky is

   pragma Warnings (Off, "use clause for type*");
   use type Interfaces.Integer_64;
   use type Interfaces.Unsigned_8;
   pragma Warnings (On, "use clause for type*");

   function Make (Handle : System.Address; Counted : Boolean) return Godot.Wrapper'Class is
   begin
      return Result : Godot.Sky.Sky do
         Godot.Wrapper (Result).Handle := Handle;
         Godot.Wrapper (Result).Counted := Counted;
      end return;
   end Make;

   function Create return Sky'Class is
   begin
      return Sky'Class (Runtime.Construct_Object ("Sky", Sky'Tag));
   end Create;

   Set_Radiance_Size_Bind : Runtime.Method_Cache;

   procedure Set_Radiance_Size (Self : Godot.Sky.Sky; Size : Godot.Sky.RadianceSize) is
      Size_Argument : aliased constant Interfaces.Integer_64 := Godot.Sky.RadianceSize'Enum_Rep (Size);
   begin
      Runtime.Call (Set_Radiance_Size_Bind, "Sky", "set_radiance_size", 1512957179,
         Runtime.Not_Null (Godot.Handle (Self)), [Size_Argument'Address], System.Null_Address);
   end Set_Radiance_Size;

   Get_Radiance_Size_Bind : Runtime.Method_Cache;

   function Get_Radiance_Size (Self : Godot.Sky.Sky) return Godot.Sky.RadianceSize is
      Result : aliased Interfaces.Integer_64 := 0;
   begin
      Runtime.Call (Get_Radiance_Size_Bind, "Sky", "get_radiance_size", 2708733976,
         Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, Result'Address);
      return Godot.Sky.RadianceSize'Enum_Val (Result);
   end Get_Radiance_Size;

   Set_Process_Mode_Bind : Runtime.Method_Cache;

   procedure Set_Process_Mode (Self : Godot.Sky.Sky; Mode : Godot.Sky.ProcessMode) is
      Mode_Argument : aliased constant Interfaces.Integer_64 := Godot.Sky.ProcessMode'Enum_Rep (Mode);
   begin
      Runtime.Call (Set_Process_Mode_Bind, "Sky", "set_process_mode", 875986769,
         Runtime.Not_Null (Godot.Handle (Self)), [Mode_Argument'Address], System.Null_Address);
   end Set_Process_Mode;

   Get_Process_Mode_Bind : Runtime.Method_Cache;

   function Get_Process_Mode (Self : Godot.Sky.Sky) return Godot.Sky.ProcessMode is
      Result : aliased Interfaces.Integer_64 := 0;
   begin
      Runtime.Call (Get_Process_Mode_Bind, "Sky", "get_process_mode", 731245043,
         Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, Result'Address);
      return Godot.Sky.ProcessMode'Enum_Val (Result);
   end Get_Process_Mode;

   Set_Material_Bind : Runtime.Method_Cache;

   procedure Set_Material (Self : Godot.Sky.Sky; Material_Value : Godot.Material.Material'Class) is
      Material_Value_Argument : aliased constant System.Address := Godot.Handle (Material_Value);
   begin
      Runtime.Call (Set_Material_Bind, "Sky", "set_material", 2757459619, Runtime.Not_Null (Godot.Handle (Self)),
         [Material_Value_Argument'Address], System.Null_Address);
   end Set_Material;

   Get_Material_Bind : Runtime.Method_Cache;

   function Get_Material (Self : Godot.Sky.Sky) return Godot.Material.Material'Class is
      Result : aliased System.Address := System.Null_Address;
   begin
      Runtime.Call (Get_Material_Bind, "Sky", "get_material", 5934680, Runtime.Not_Null (Godot.Handle (Self)),
         Runtime.NO_ARGUMENTS, Result'Address);
      return Godot.Material.Material'Class (Runtime.Wrap (Result, Godot.Material.Material'Tag, Owned => True));
   end Get_Material;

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
      Runtime.Register_Class ("Sky", Godot.Sky.Sky'Tag, Make'Access, Counted => True);
   end Register;

begin
   Register;
end Godot.Sky;
