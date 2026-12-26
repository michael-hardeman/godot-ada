--  GENERATED from extension_api.json by tools/generate.py. DO NOT EDIT.
--  Regenerate with: make generate

with Godot.Runtime;
with Godot.Virtuals;
with Interfaces;
with System;
with Godot.Virtuals.Resource;

package body Godot.PhysicsMaterial is

   pragma Warnings (Off, "use clause for type*");
   use type Interfaces.Integer_64;
   use type Interfaces.Unsigned_8;
   pragma Warnings (On, "use clause for type*");

   function Make (Handle : System.Address; Counted : Boolean) return Godot.Wrapper'Class is
   begin
      return Result : Godot.PhysicsMaterial.PhysicsMaterial do
         Godot.Wrapper (Result).Handle := Handle;
         Godot.Wrapper (Result).Counted := Counted;
      end return;
   end Make;

   function Create return PhysicsMaterial'Class is
   begin
      return PhysicsMaterial'Class (Runtime.Construct_Object ("PhysicsMaterial", PhysicsMaterial'Tag));
   end Create;

   Set_Friction_Bind : Runtime.Method_Cache;

   procedure Set_Friction (Self : Godot.PhysicsMaterial.PhysicsMaterial; Friction : Float) is
      Friction_Argument : aliased constant Long_Float := Long_Float (Friction);
   begin
      Runtime.Call (Set_Friction_Bind, "PhysicsMaterial", "set_friction", 373806689,
         Runtime.Not_Null (Godot.Handle (Self)), [Friction_Argument'Address], System.Null_Address);
   end Set_Friction;

   Get_Friction_Bind : Runtime.Method_Cache;

   function Get_Friction (Self : Godot.PhysicsMaterial.PhysicsMaterial) return Float is
      Result : aliased Long_Float := 0.0;
   begin
      Runtime.Call (Get_Friction_Bind, "PhysicsMaterial", "get_friction", 1740695150,
         Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, Result'Address);
      return Float (Result);
   end Get_Friction;

   Set_Rough_Bind : Runtime.Method_Cache;

   procedure Set_Rough (Self : Godot.PhysicsMaterial.PhysicsMaterial; Rough : Boolean) is
      Rough_Argument : aliased constant Interfaces.Unsigned_8 := Boolean'Pos (Rough);
   begin
      Runtime.Call (Set_Rough_Bind, "PhysicsMaterial", "set_rough", 2586408642,
         Runtime.Not_Null (Godot.Handle (Self)), [Rough_Argument'Address], System.Null_Address);
   end Set_Rough;

   Is_Rough_Bind : Runtime.Method_Cache;

   function Is_Rough (Self : Godot.PhysicsMaterial.PhysicsMaterial) return Boolean is
      Result : aliased Interfaces.Unsigned_8 := 0;
   begin
      Runtime.Call (Is_Rough_Bind, "PhysicsMaterial", "is_rough", 36873697, Runtime.Not_Null (Godot.Handle (Self)),
         Runtime.NO_ARGUMENTS, Result'Address);
      return Result /= 0;
   end Is_Rough;

   Set_Bounce_Bind : Runtime.Method_Cache;

   procedure Set_Bounce (Self : Godot.PhysicsMaterial.PhysicsMaterial; Bounce : Float) is
      Bounce_Argument : aliased constant Long_Float := Long_Float (Bounce);
   begin
      Runtime.Call (Set_Bounce_Bind, "PhysicsMaterial", "set_bounce", 373806689,
         Runtime.Not_Null (Godot.Handle (Self)), [Bounce_Argument'Address], System.Null_Address);
   end Set_Bounce;

   Get_Bounce_Bind : Runtime.Method_Cache;

   function Get_Bounce (Self : Godot.PhysicsMaterial.PhysicsMaterial) return Float is
      Result : aliased Long_Float := 0.0;
   begin
      Runtime.Call (Get_Bounce_Bind, "PhysicsMaterial", "get_bounce", 1740695150,
         Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, Result'Address);
      return Float (Result);
   end Get_Bounce;

   Set_Absorbent_Bind : Runtime.Method_Cache;

   procedure Set_Absorbent (Self : Godot.PhysicsMaterial.PhysicsMaterial; Absorbent : Boolean) is
      Absorbent_Argument : aliased constant Interfaces.Unsigned_8 := Boolean'Pos (Absorbent);
   begin
      Runtime.Call (Set_Absorbent_Bind, "PhysicsMaterial", "set_absorbent", 2586408642,
         Runtime.Not_Null (Godot.Handle (Self)), [Absorbent_Argument'Address], System.Null_Address);
   end Set_Absorbent;

   Is_Absorbent_Bind : Runtime.Method_Cache;

   function Is_Absorbent (Self : Godot.PhysicsMaterial.PhysicsMaterial) return Boolean is
      Result : aliased Interfaces.Unsigned_8 := 0;
   begin
      Runtime.Call (Is_Absorbent_Bind, "PhysicsMaterial", "is_absorbent", 36873697,
         Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, Result'Address);
      return Result /= 0;
   end Is_Absorbent;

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
      Runtime.Register_Class ("PhysicsMaterial", Godot.PhysicsMaterial.PhysicsMaterial'Tag, Make'Access,
        Counted => True);
   end Register;

begin
   Register;
end Godot.PhysicsMaterial;
