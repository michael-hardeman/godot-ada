--  GENERATED from extension_api.json by tools/generate.py. DO NOT EDIT.
--  Regenerate with: make generate

with Godot.Runtime;
with Godot.Virtuals;
with Interfaces;
with System;
with Godot.Virtuals.Resource;

package body Godot.VisualShaderNodeParticleRandomness is

   pragma Warnings (Off, "use clause for type*");
   use type Interfaces.Integer_64;
   use type Interfaces.Unsigned_8;
   pragma Warnings (On, "use clause for type*");

   function Make (Handle : System.Address; Counted : Boolean) return Godot.Wrapper'Class is
   begin
      return Result : Godot.VisualShaderNodeParticleRandomness.VisualShaderNodeParticleRandomness do
         Godot.Wrapper (Result).Handle := Handle;
         Godot.Wrapper (Result).Counted := Counted;
      end return;
   end Make;

   function Create return VisualShaderNodeParticleRandomness'Class is
   begin
      return VisualShaderNodeParticleRandomness'Class (Runtime.Construct_Object ("VisualShaderNodeParticleRandomness",
        VisualShaderNodeParticleRandomness'Tag));
   end Create;

   Set_Op_Type_Bind : Runtime.Method_Cache;

   procedure Set_Op_Type
     (Self       : Godot.VisualShaderNodeParticleRandomness.VisualShaderNodeParticleRandomness;
      Type_Value : Godot.VisualShaderNodeParticleRandomness.OpType) is
      Type_Value_Argument : aliased constant Interfaces.Integer_64 :=
        Godot.VisualShaderNodeParticleRandomness.OpType'Enum_Rep (Type_Value);
   begin
      Runtime.Call (Set_Op_Type_Bind, "VisualShaderNodeParticleRandomness", "set_op_type", 2060089061,
         Runtime.Not_Null (Godot.Handle (Self)), [Type_Value_Argument'Address], System.Null_Address);
   end Set_Op_Type;

   Get_Op_Type_Bind : Runtime.Method_Cache;

   function Get_Op_Type
     (Self : Godot.VisualShaderNodeParticleRandomness.VisualShaderNodeParticleRandomness)
     return Godot.VisualShaderNodeParticleRandomness.OpType is
      Result : aliased Interfaces.Integer_64 := 0;
   begin
      Runtime.Call (Get_Op_Type_Bind, "VisualShaderNodeParticleRandomness", "get_op_type", 3597061078,
         Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, Result'Address);
      return Godot.VisualShaderNodeParticleRandomness.OpType'Enum_Val (Result);
   end Get_Op_Type;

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
      Runtime.Register_Class ("VisualShaderNodeParticleRandomness",
        Godot.VisualShaderNodeParticleRandomness.VisualShaderNodeParticleRandomness'Tag, Make'Access, Counted => True);
   end Register;

begin
   Register;
end Godot.VisualShaderNodeParticleRandomness;
