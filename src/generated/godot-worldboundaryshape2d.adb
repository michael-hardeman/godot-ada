--  GENERATED from extension_api.json by tools/generate.py. DO NOT EDIT.
--  Regenerate with: make generate

with Godot.Runtime;
with Godot.Virtuals;
with Interfaces;
with System;
with Godot.Virtuals.Resource;

package body Godot.WorldBoundaryShape2D is

   pragma Warnings (Off, "use clause for type*");
   use type Interfaces.Integer_64;
   use type Interfaces.Unsigned_8;
   pragma Warnings (On, "use clause for type*");

   function Make (Handle : System.Address; Counted : Boolean) return Godot.Wrapper'Class is
   begin
      return Result : Godot.WorldBoundaryShape2D.WorldBoundaryShape2D do
         Godot.Wrapper (Result).Handle := Handle;
         Godot.Wrapper (Result).Counted := Counted;
      end return;
   end Make;

   function Create return WorldBoundaryShape2D'Class is
   begin
      return WorldBoundaryShape2D'Class (Runtime.Construct_Object ("WorldBoundaryShape2D", WorldBoundaryShape2D'Tag));
   end Create;

   Set_Normal_Bind : Runtime.Method_Cache;

   procedure Set_Normal (Self : Godot.WorldBoundaryShape2D.WorldBoundaryShape2D; Normal : Godot.Vector2) is
      Normal_Argument : aliased constant Godot.Vector2 := Normal;
   begin
      Runtime.Call (Set_Normal_Bind, "WorldBoundaryShape2D", "set_normal", 743155724,
         Runtime.Not_Null (Godot.Handle (Self)), [Normal_Argument'Address], System.Null_Address);
   end Set_Normal;

   Get_Normal_Bind : Runtime.Method_Cache;

   function Get_Normal (Self : Godot.WorldBoundaryShape2D.WorldBoundaryShape2D) return Godot.Vector2 is
      Result : aliased Godot.Vector2;
   begin
      Runtime.Call (Get_Normal_Bind, "WorldBoundaryShape2D", "get_normal", 3341600327,
         Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, Result'Address);
      return Result;
   end Get_Normal;

   Set_Distance_Bind : Runtime.Method_Cache;

   procedure Set_Distance (Self : Godot.WorldBoundaryShape2D.WorldBoundaryShape2D; Distance : Float) is
      Distance_Argument : aliased constant Long_Float := Long_Float (Distance);
   begin
      Runtime.Call (Set_Distance_Bind, "WorldBoundaryShape2D", "set_distance", 373806689,
         Runtime.Not_Null (Godot.Handle (Self)), [Distance_Argument'Address], System.Null_Address);
   end Set_Distance;

   Get_Distance_Bind : Runtime.Method_Cache;

   function Get_Distance (Self : Godot.WorldBoundaryShape2D.WorldBoundaryShape2D) return Float is
      Result : aliased Long_Float := 0.0;
   begin
      Runtime.Call (Get_Distance_Bind, "WorldBoundaryShape2D", "get_distance", 1740695150,
         Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, Result'Address);
      return Float (Result);
   end Get_Distance;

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
      Runtime.Register_Class ("WorldBoundaryShape2D", Godot.WorldBoundaryShape2D.WorldBoundaryShape2D'Tag, Make'Access,
        Counted => True);
   end Register;

begin
   Register;
end Godot.WorldBoundaryShape2D;
