--  GENERATED from extension_api.json by tools/generate.py. DO NOT EDIT.
--  Regenerate with: make generate

with Godot.Runtime;
with Godot.Virtuals;
with Interfaces;
with System;
with Godot.Virtuals.Resource;

package body Godot.SegmentShape2D is

   pragma Warnings (Off, "use clause for type*");
   use type Interfaces.Integer_64;
   use type Interfaces.Unsigned_8;
   pragma Warnings (On, "use clause for type*");

   function Make (Handle : System.Address; Counted : Boolean) return Godot.Wrapper'Class is
   begin
      return Result : Godot.SegmentShape2D.SegmentShape2D do
         Godot.Wrapper (Result).Handle := Handle;
         Godot.Wrapper (Result).Counted := Counted;
      end return;
   end Make;

   function Create return SegmentShape2D'Class is
   begin
      return SegmentShape2D'Class (Runtime.Construct_Object ("SegmentShape2D", SegmentShape2D'Tag));
   end Create;

   Set_A_Bind : Runtime.Method_Cache;

   procedure Set_A (Self : Godot.SegmentShape2D.SegmentShape2D; A : Godot.Vector2) is
      A_Argument : aliased constant Godot.Vector2 := A;
   begin
      Runtime.Call (Set_A_Bind, "SegmentShape2D", "set_a", 743155724, Runtime.Not_Null (Godot.Handle (Self)),
         [A_Argument'Address], System.Null_Address);
   end Set_A;

   Get_A_Bind : Runtime.Method_Cache;

   function Get_A (Self : Godot.SegmentShape2D.SegmentShape2D) return Godot.Vector2 is
      Result : aliased Godot.Vector2;
   begin
      Runtime.Call (Get_A_Bind, "SegmentShape2D", "get_a", 3341600327, Runtime.Not_Null (Godot.Handle (Self)),
         Runtime.NO_ARGUMENTS, Result'Address);
      return Result;
   end Get_A;

   Set_B_Bind : Runtime.Method_Cache;

   procedure Set_B (Self : Godot.SegmentShape2D.SegmentShape2D; B : Godot.Vector2) is
      B_Argument : aliased constant Godot.Vector2 := B;
   begin
      Runtime.Call (Set_B_Bind, "SegmentShape2D", "set_b", 743155724, Runtime.Not_Null (Godot.Handle (Self)),
         [B_Argument'Address], System.Null_Address);
   end Set_B;

   Get_B_Bind : Runtime.Method_Cache;

   function Get_B (Self : Godot.SegmentShape2D.SegmentShape2D) return Godot.Vector2 is
      Result : aliased Godot.Vector2;
   begin
      Runtime.Call (Get_B_Bind, "SegmentShape2D", "get_b", 3341600327, Runtime.Not_Null (Godot.Handle (Self)),
         Runtime.NO_ARGUMENTS, Result'Address);
      return Result;
   end Get_B;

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
      Runtime.Register_Class ("SegmentShape2D", Godot.SegmentShape2D.SegmentShape2D'Tag, Make'Access, Counted => True);
   end Register;

begin
   Register;
end Godot.SegmentShape2D;
