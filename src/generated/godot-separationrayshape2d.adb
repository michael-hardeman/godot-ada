--  GENERATED from extension_api.json by tools/generate.py. DO NOT EDIT.
--  Regenerate with: make generate

with Godot.Runtime;
with Godot.Virtuals;
with Interfaces;
with System;
with Godot.Virtuals.Resource;

package body Godot.SeparationRayShape2D is

   pragma Warnings (Off, "use clause for type*");
   use type Interfaces.Integer_64;
   use type Interfaces.Unsigned_8;
   pragma Warnings (On, "use clause for type*");

   function Make (Handle : System.Address; Counted : Boolean) return Godot.Wrapper'Class is
   begin
      return Result : Godot.SeparationRayShape2D.SeparationRayShape2D do
         Godot.Wrapper (Result).Handle := Handle;
         Godot.Wrapper (Result).Counted := Counted;
      end return;
   end Make;

   function Create return SeparationRayShape2D'Class is
   begin
      return SeparationRayShape2D'Class (Runtime.Construct_Object ("SeparationRayShape2D", SeparationRayShape2D'Tag));
   end Create;

   Set_Length_Bind : Runtime.Method_Cache;

   procedure Set_Length (Self : Godot.SeparationRayShape2D.SeparationRayShape2D; Length : Float) is
      Length_Argument : aliased constant Long_Float := Long_Float (Length);
   begin
      Runtime.Call (Set_Length_Bind, "SeparationRayShape2D", "set_length", 373806689,
         Runtime.Not_Null (Godot.Handle (Self)), [Length_Argument'Address], System.Null_Address);
   end Set_Length;

   Get_Length_Bind : Runtime.Method_Cache;

   function Get_Length (Self : Godot.SeparationRayShape2D.SeparationRayShape2D) return Float is
      Result : aliased Long_Float := 0.0;
   begin
      Runtime.Call (Get_Length_Bind, "SeparationRayShape2D", "get_length", 1740695150,
         Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, Result'Address);
      return Float (Result);
   end Get_Length;

   Set_Slide_On_Slope_Bind : Runtime.Method_Cache;

   procedure Set_Slide_On_Slope (Self : Godot.SeparationRayShape2D.SeparationRayShape2D; Active : Boolean) is
      Active_Argument : aliased constant Interfaces.Unsigned_8 := Boolean'Pos (Active);
   begin
      Runtime.Call (Set_Slide_On_Slope_Bind, "SeparationRayShape2D", "set_slide_on_slope", 2586408642,
         Runtime.Not_Null (Godot.Handle (Self)), [Active_Argument'Address], System.Null_Address);
   end Set_Slide_On_Slope;

   Get_Slide_On_Slope_Bind : Runtime.Method_Cache;

   function Get_Slide_On_Slope (Self : Godot.SeparationRayShape2D.SeparationRayShape2D) return Boolean is
      Result : aliased Interfaces.Unsigned_8 := 0;
   begin
      Runtime.Call (Get_Slide_On_Slope_Bind, "SeparationRayShape2D", "get_slide_on_slope", 36873697,
         Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, Result'Address);
      return Result /= 0;
   end Get_Slide_On_Slope;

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
      Runtime.Register_Class ("SeparationRayShape2D", Godot.SeparationRayShape2D.SeparationRayShape2D'Tag, Make'Access,
        Counted => True);
   end Register;

begin
   Register;
end Godot.SeparationRayShape2D;
