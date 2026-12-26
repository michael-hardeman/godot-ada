--  GENERATED from extension_api.json by tools/generate.py. DO NOT EDIT.
--  Regenerate with: make generate

with Godot.Runtime;
with Godot.Virtuals;
with Interfaces;
with System;
with Godot.Virtuals.Resource;

package body Godot.VisualShaderNodeParticleAccelerator is

   pragma Warnings (Off, "use clause for type*");
   use type Interfaces.Integer_64;
   use type Interfaces.Unsigned_8;
   pragma Warnings (On, "use clause for type*");

   function Make (Handle : System.Address; Counted : Boolean) return Godot.Wrapper'Class is
   begin
      return Result : Godot.VisualShaderNodeParticleAccelerator.VisualShaderNodeParticleAccelerator do
         Godot.Wrapper (Result).Handle := Handle;
         Godot.Wrapper (Result).Counted := Counted;
      end return;
   end Make;

   function Create return VisualShaderNodeParticleAccelerator'Class is
   begin
      return VisualShaderNodeParticleAccelerator'Class (Runtime.Construct_Object
        ("VisualShaderNodeParticleAccelerator", VisualShaderNodeParticleAccelerator'Tag));
   end Create;

   Set_Mode_Bind : Runtime.Method_Cache;

   procedure Set_Mode
     (Self       : Godot.VisualShaderNodeParticleAccelerator.VisualShaderNodeParticleAccelerator;
      Mode_Value : Godot.VisualShaderNodeParticleAccelerator.Mode) is
      Mode_Value_Argument : aliased constant Interfaces.Integer_64 :=
        Godot.VisualShaderNodeParticleAccelerator.Mode'Enum_Rep (Mode_Value);
   begin
      Runtime.Call (Set_Mode_Bind, "VisualShaderNodeParticleAccelerator", "set_mode", 3457585749,
         Runtime.Not_Null (Godot.Handle (Self)), [Mode_Value_Argument'Address], System.Null_Address);
   end Set_Mode;

   Get_Mode_Bind : Runtime.Method_Cache;

   function Get_Mode
     (Self : Godot.VisualShaderNodeParticleAccelerator.VisualShaderNodeParticleAccelerator)
     return Godot.VisualShaderNodeParticleAccelerator.Mode is
      Result : aliased Interfaces.Integer_64 := 0;
   begin
      Runtime.Call (Get_Mode_Bind, "VisualShaderNodeParticleAccelerator", "get_mode", 2660365633,
         Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, Result'Address);
      return Godot.VisualShaderNodeParticleAccelerator.Mode'Enum_Val (Result);
   end Get_Mode;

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
      Runtime.Register_Class ("VisualShaderNodeParticleAccelerator",
        Godot.VisualShaderNodeParticleAccelerator.VisualShaderNodeParticleAccelerator'Tag, Make'Access,
        Counted => True);
   end Register;

begin
   Register;
end Godot.VisualShaderNodeParticleAccelerator;
